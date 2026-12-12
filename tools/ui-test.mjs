// Headless Chrome test of the built extension popup (+ raw popup screenshots in store/raw).
import { createRequire } from 'node:module';
const puppeteer = createRequire('/workspace/softrank/fontedeletra/_tools/')('puppeteer-core');
import path from 'node:path'; import fs from 'node:fs';
const root = path.resolve(path.dirname(new URL(import.meta.url).pathname), '..');
const raw = path.join(root, 'store/raw'); fs.mkdirSync(raw, { recursive: true });
const browser = await puppeteer.launch({ executablePath: '/usr/bin/google-chrome', headless: true, pipe: true, enableExtensions: true, args: ['--no-sandbox', '--lang=id'] });
const ext = await browser.installExtension(path.join(root, 'extension/edge'));
const id = typeof ext === 'string' ? ext : ext.id;
const page = await browser.newPage();
const errors = []; const reqs = [];
page.on('console', m => { if (m.type() === 'error') errors.push(m.text()); });
page.on('pageerror', e => errors.push(String(e)));
page.on('request', r => reqs.push(r.url()));
await page.setViewport({ width: 380, height: 640, deviceScaleFactor: 2 });
await page.goto(`chrome-extension://${id}/popup.html`);
let bad = 0; const ok = (n, c) => { console.log((c ? 'ok   ' : 'FAIL ') + n); if (!c) { bad++; process.exitCode = 1; } };
const val = () => page.$eval('#teks', e => e.value);
const keyBy = async (label) => { const hs = await page.$$('.key'); for (const h of hs) if (await h.evaluate((e, l) => e.getAttribute('aria-label') === l, label)) return h; throw new Error('no key ' + label); };
const tab = async (name) => { await page.$$eval('.tab', (ts, n) => ts.find(t => t.textContent === n).click(), name); };

await document_fontcheck();
async function document_fontcheck() {
  const loaded = await page.evaluate(async () => { await document.fonts.ready; return document.fonts.check("26px AksaraJawa", "\uA9B2"); });
  ok('font Aksara Jawa bawaan termuat', loaded);
  const w = await page.evaluate(() => { const c = document.createElement('canvas').getContext('2d'); c.font = '26px AksaraJawa'; const a = c.measureText('\uA9B2').width; c.font = '26px monospace'; return [a, c.measureText('\uA9B2').width]; });
  ok('glyph ꦲ punya lebar nyata (bukan kotak tofu)', w[0] > 10);
}
ok('5 tab', (await page.$$('.tab')).length === 5);
ok('20 tombol aksara', (await page.$$('.key')).length === 20);
for (const l of ['ha', 'na', 'ca', 'ra', 'ka']) await (await keyBy(l)).click();
ok('ketik hanacaraka ꦲꦤꦕꦫꦏ', (await val()) === 'ꦲꦤꦕꦫꦏ');
await page.click('#hapus'); ok('hapus 1 karakter', (await val()) === 'ꦲꦤꦕꦫ');
await tab('Sandhangan'); await (await keyBy('taling tarung (o)')).click();
ok('taling tarung disisipkan', (await val()) === 'ꦲꦤꦕꦫ\uA9BA\uA9B4');
await page.click('#bersih'); ok('bersihkan', (await val()) === '');
await tab('Aksara'); await page.click('#pasangan');
ok('pasangan aktif', (await page.$eval('#pasangan', e => e.getAttribute('aria-pressed'))) === 'true');
await (await keyBy('ka')).click();
ok('pasangan = pangkon + ka', (await val()) === '\uA9C0\uA98F');
ok('pasangan mati lagi (sekali pakai)', (await page.$eval('#pasangan', e => e.getAttribute('aria-pressed'))) === 'false');
await page.click('#bersih');
// sisip di tengah (caret)
await page.type('#teks', 'ab'); await page.$eval('#teks', e => e.setSelectionRange(1, 1));
await (await keyBy('ha')).click(); ok('sisip pada posisi kursor', (await val()) === 'a\uA9B2b');
await page.click('#bersih');
await tab('Angka & Tanda'); await (await keyBy('2')).click(); await (await keyBy('0')).click();
await (await keyBy('2')).click(); await (await keyBy('6')).click(); ok('angka ꧒꧐꧒꧖', (await val()) === '꧒꧐꧒꧖');
await tab('Murda & Rekan'); await (await keyBy('kha')).click(); ok('rekan kha = ka + cecak telu', (await val()).endsWith('\uA98F\uA9B3'));
await page.click('#bersih');
// copy
const ctx = browser.defaultBrowserContext();
try { await ctx.overridePermissions(`chrome-extension://${id}`, ['clipboard-read', 'clipboard-write']); } catch (e) {}
await tab('Aksara'); for (const l of ['ha', 'na']) await (await keyBy(l)).click();
await page.click('#salin'); await new Promise(r => setTimeout(r, 400));
const info = await page.$eval('#info', e => e.textContent);
ok('salin: pesan sukses', info.startsWith('Tersalin'));
try { const clip = await page.evaluate(() => navigator.clipboard.readText()); ok('isi papan klip = ꦲꦤ', clip === 'ꦲꦤ'); } catch (e) { console.log('skip  baca klip:', e.message); }
// screenshots
async function shot(name, setup) { await setup(); await page.evaluate(() => { document.getElementById('info').textContent = ''; }); const body = await page.$('body'); await body.screenshot({ path: path.join(raw, name + '.png') }); }
await page.click('#bersih');
await shot('popup-aksara', async () => { await page.type('#teks', ' '); await page.click('#bersih'); for (const l of ['ha','na','ca','ra','ka']) await (await keyBy(l)).click(); await page.click('#spasi'); for (const l of ['da','ta','sa','wa','la']) await (await keyBy(l)).click(); await page.$eval('#teks', e => e.blur()); });
await shot('popup-sandhangan', async () => { await tab('Sandhangan'); });
await shot('popup-swara', async () => { await tab('Swara'); });
await shot('popup-angka', async () => { await tab('Angka & Tanda'); });
await shot('popup-murda', async () => { await tab('Murda & Rekan'); });
// pasangan state shot
await shot('popup-pasangan', async () => { await tab('Aksara'); await page.click('#pasangan'); });
ok('tanpa error konsol', errors.length === 0); if (errors.length) console.log(errors);
ok('tanpa permintaan jaringan (hanya chrome-extension://)', reqs.every(u => u.startsWith('chrome-extension://') || u.startsWith('data:')));
await browser.close();
console.log(bad ? `${bad} GAGAL` : 'semua tes UI lulus');
