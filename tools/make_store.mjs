// Composes store graphics (needs store/raw from ui-test.mjs). Output flattened to RGB by tools/flatten.py.
import { createRequire } from 'node:module';
import fs from 'node:fs'; import path from 'node:path';
const puppeteer = createRequire('/workspace/softrank/fontedeletra/_tools/')('puppeteer-core');
const root = path.resolve(path.dirname(new URL(import.meta.url).pathname), '..');
const raw = n => 'file://' + path.join(root, 'store/raw', n + '.png');
const bg = 'file://' + path.join(root, 'theme/batik/images/theme_ntp_background.png');
const font = 'file://' + path.join(root, 'extension/src/fonts/NotoSansJavanese-Regular.ttf');
const logo = 'file://' + path.join(root, 'store/logo-300x300.png');
const css = `
@font-face{font-family:AJ;src:url('${font}')}
*{box-sizing:border-box}body{margin:0;width:1280px;height:800px;background:#2b1a0e url('${bg}');font-family:system-ui,'Segoe UI',Roboto,Arial,sans-serif;color:#fbf3e2;position:relative;overflow:hidden}
.l{position:absolute;left:56px;top:150px;width:490px}
.l img{width:84px;height:84px;border-radius:18px;margin-bottom:26px}
h1{font-size:46px;line-height:1.12;margin:0 0 18px;color:#f3d891}
p{font-size:23px;line-height:1.4;margin:0;color:#f5e2b4}
.aj{font-family:AJ;font-size:40px;color:#e8c168;margin-top:26px;line-height:1.6}
.w{position:absolute;left:580px;right:24px;top:50px;display:flex;gap:22px;align-items:flex-start;justify-content:flex-end}.p{height:690px;border-radius:18px;box-shadow:0 18px 40px rgba(0,0,0,.55);border:3px solid #c8962e}
`;
const shots = {
  'edge-1': ['Ketik Aksara Jawa dengan sekali ketuk', 'Papan tombol virtual: ketuk aksara dan sandhangan, lalu salin hasilnya.', 'ꦲꦤꦕꦫꦏ', 'popup-aksara', 'popup-sandhangan'],
  'edge-2': ['Pasangan, angka, dan tanda baca', 'Aktifkan mode pasangan, susun angka Jawa, dan sisipkan tanda baca tradisional.', 'ꦱꦼꦒꦱ꧀ꦱꦼꦒꦼꦃ', 'popup-pasangan', 'popup-angka'],
  'edge-3': ['Berjalan offline, tanpa data', 'Tidak butuh izin khusus dan tidak mengirim apa pun ke internet.', 'ꦲꦸꦫꦶꦥ꧀', 'popup-murda', 'popup-swara'],
  'amo-1': ['Papan tombol Aksara Jawa', 'Susun teks Aksara Jawa (Unicode) hanya dengan mengetuk tombol.', 'ꦲꦤꦕꦫꦏ', 'popup-aksara', 'popup-murda'],
  'amo-2': ['Lengkap: swara, murda, sandhangan', 'Semua tanda Aksara Jawa Unicode U+A980–U+A9DF dalam lima kelompok tombol.', 'ꦱꦸꦱꦸꦄꦤ꧀', 'popup-swara', 'popup-sandhangan'],
  'amo-3': ['Pasangan satu ketukan', 'Aktifkan mode pasangan, ketuk aksara, dan pangkon disisipkan otomatis.', 'ꦥꦱꦁꦒꦤ꧀', 'popup-pasangan', 'popup-angka'],
};
const b = await puppeteer.launch({ executablePath: '/usr/bin/google-chrome', headless: true, pipe: true, args: ['--no-sandbox'] });
const pg = await b.newPage(); await pg.setViewport({ width: 1280, height: 800 });
const sd = path.join(root, 'store'); fs.mkdirSync(sd, { recursive: true });
for (const [k, [h, s, aj, a, c]] of Object.entries(shots)) {
  const html = `<style>${css}</style><body><div class=l><img src="${logo}"><h1>${h}</h1><p>${s}</p><div class=aj>${aj}</div></div>
  <div class=w><img class=p src="${raw(a)}"><img class=p src="${raw(c)}"></div>`;
  fs.writeFileSync('/tmp/shot.html', html);
  await pg.goto('file:///tmp/shot.html'); await pg.evaluate(() => document.fonts.ready); await new Promise(r => setTimeout(r, 300));
  const [store, n] = k.split('-');
  await pg.screenshot({ path: path.join(sd, `${store}-screenshot-${n}-1280x800.png`) });
}
// popup width at height 724: aspect makes ~ 295px; two fit (600..895, 940..1235)
// CWS theme screenshot (faux browser with theme) + promo tile
const th = f => 'file://' + path.join(root, 'theme/batik/images', f);
const win = `<style>*{box-sizing:border-box}body{margin:0;width:1280px;height:800px;background:#e9dfcb;font-family:system-ui,Arial,sans-serif;position:relative;overflow:hidden}
.fr{position:absolute;inset:0 0 auto 0;height:96px;background:#3b2314 url('${th('theme_frame.png')}')}
.tab{position:absolute;left:24px;top:20px;width:230px;height:46px;border-radius:12px 12px 0 0;background:#fbf3e2;padding:13px 16px;font-size:14px;color:#2b1a0e}
.tab2{position:absolute;left:256px;top:26px;width:200px;height:40px;border-radius:12px 12px 0 0;background:#4a2c17 url('${th('theme_tab_background.png')}');padding:11px 16px;font-size:14px;color:#f5e2b4}
.tb{position:absolute;top:66px;left:0;right:0;height:56px;background:#fbf3e2 url('${th('theme_toolbar.png')}');border-bottom:2px solid #c8962e}
.om{position:absolute;left:150px;right:150px;top:10px;height:36px;border-radius:18px;background:#fffaf0;border:1px solid #e2cfa6;padding:8px 16px;font-size:14px;color:#6b4226}
.ntp{position:absolute;top:122px;left:0;right:0;bottom:0;background:#2b1a0e url('${th('theme_ntp_background.png')}') center/cover}
.ntp b{position:absolute;left:0;right:0;top:230px;text-align:center;font-size:84px;color:#e8c168;font-family:Georgia,serif;letter-spacing:2px}
.ntp i{position:absolute;left:0;right:0;top:340px;text-align:center;font-style:normal;font-size:24px;color:#f5e2b4}
.sb{position:absolute;left:340px;right:340px;top:400px;height:48px;border-radius:24px;background:#fffaf0}</style>
<div class=fr></div><div class=tab>Tab baru</div><div class=tab2>Batik</div><div class=tb><div class=om>Telusuri atau ketik URL</div></div>
<div class=ntp><b>Batik</b><i>Cokelat soga, emas, dan pola kawung</i><div class=sb></div></div>`;
fs.writeFileSync('/tmp/win.html', win);
await pg.goto('file:///tmp/win.html'); await new Promise(r => setTimeout(r, 300));
await pg.screenshot({ path: path.join(sd, 'cws-theme-screenshot-1280x800.png') });
const tile = `<style>*{box-sizing:border-box}body{margin:0;width:440px;height:280px;background:#2b1a0e url('${th('theme_ntp_background.png')}') center/cover;font-family:system-ui,Arial,sans-serif;position:relative;overflow:hidden}
.c{position:absolute;inset:36px 36px;border:2px solid #c8962e;border-radius:14px;background:rgba(43,26,14,.82);text-align:center;padding-top:36px}
b{display:block;font:700 56px Georgia,serif;color:#e8c168}i{display:block;font-style:normal;font-size:17px;color:#f5e2b4;margin-top:8px}</style><div class=c><b>Batik</b><i>Tema Chrome cokelat &amp; emas</i></div>`;
fs.writeFileSync('/tmp/tile.html', tile);
await pg.setViewport({ width: 440, height: 280 }); await pg.goto('file:///tmp/tile.html'); await new Promise(r => setTimeout(r, 300));
await pg.screenshot({ path: path.join(sd, 'cws-promo-tile-440x280.png') });
await b.close();
