import { createRequire } from 'node:module';
import fs from 'node:fs'; import path from 'node:path'; import { execSync } from 'node:child_process';
const puppeteer = createRequire('/workspace/softrank/fontedeletra/_tools/')('puppeteer-core');
const root = path.resolve(path.dirname(new URL(import.meta.url).pathname), '..');
const dir = path.join(root, 'theme/batik'); let bad = 0;
const ok = (n, c) => { console.log((c ? 'ok   ' : 'FAIL ') + n); if (!c) { bad++; process.exitCode = 1; } };
const m = JSON.parse(fs.readFileSync(path.join(dir, 'manifest.json'), 'utf8'));
ok('MV3, name Batik, version', m.manifest_version === 3 && m.name === 'Batik' && /^\d+\.\d+\.\d+$/.test(m.version));
ok('deskripsi <=132 & tanpa situs', m.description.length <= 132 && !/alihaksarajawa|http/i.test(m.description));
ok('tanpa permissions/script', !m.permissions && !m.background && !m.content_scripts);
for (const [k, v] of Object.entries(m.theme.images)) ok(`gambar ${k} ada`, fs.existsSync(path.join(dir, v)));
for (const [k, v] of Object.entries(m.theme.colors)) ok(`warna ${k} RGB valid`, v.length === 3 && v.every(x => Number.isInteger(x) && x >= 0 && x <= 255));
const zl = execSync(`python3 -c "import zipfile;print(' '.join(zipfile.ZipFile('${root}/release/batik-chrome-theme-1.0.0.zip').namelist()))"`).toString();
ok('zip: manifest.json di akar', zl.trim().split(' ').includes('manifest.json'));
const b = await puppeteer.launch({ executablePath: '/usr/bin/google-chrome', headless: true, pipe: true, enableExtensions: true, args: ['--no-sandbox'] });
try { const e = await b.installExtension(dir); ok('tema dimuat di Chrome (id ' + (typeof e === 'string' ? e : e.id) + ')', true); } catch (e) { ok('tema dimuat: ' + e.message, false); }
await b.close(); console.log(bad ? 'GAGAL' : 'tes tema lulus');
