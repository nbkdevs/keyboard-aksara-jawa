// Unit tests (node tools/test.mjs): key data, manifests, build output.
import assert from 'node:assert/strict';
import fs from 'node:fs';
import path from 'node:path';
import { createRequire } from 'node:module';
import { execSync } from 'node:child_process';
const require = createRequire(import.meta.url);
const root = path.resolve(path.dirname(new URL(import.meta.url).pathname), '..');
const K = require(path.join(root, 'extension/src/keys.js'));
let n = 0; const t = (name, fn) => { fn(); n++; console.log('ok   ' + name); };

t('semua kode dalam U+A980–U+A9DF (atau nukta sama)', () => {
  for (const tab of K.TABS) for (const k of tab.keys) for (const c of k.v) {
    const cp = c.codePointAt(0); assert.ok(cp >= 0xA980 && cp <= 0xA9DF, `${k.l} U+${cp.toString(16)}`);
  }
});
t('20 aksara nglegena urutan hanacaraka', () => {
  const a = K.TABS[0]; assert.equal(a.keys.length, 20);
  assert.equal(a.keys.map(k => k.v).join(''), 'ꦲꦤꦕꦫꦏꦢꦠꦱꦮꦭꦥꦝꦗꦪꦚꦩꦒꦧꦛꦔ');
  assert.deepEqual(a.keys.map(k => k.l), 'ha na ca ra ka da ta sa wa la pa dha ja ya nya ma ga ba tha nga'.split(' '));
});
t('label unik per tab & tidak kosong', () => {
  for (const tab of K.TABS) { const s = new Set(tab.keys.map(k => k.l)); assert.equal(s.size, tab.keys.length, tab.id); assert.ok(tab.keys.every(k => k.l && k.v)); }
});
t('10 angka A9D0–A9D9', () => {
  const d = K.TABS.find(x => x.id === 'angka').keys.slice(0, 10).map(k => k.v.codePointAt(0));
  assert.deepEqual(d, Array.from({ length: 10 }, (_, i) => 0xA9D0 + i));
});
t('taling tarung = U+A9BA U+A9B4', () => {
  const s = K.TABS.find(x => x.id === 'sandhangan').keys.find(k => k.l.startsWith('taling tarung'));
  assert.equal(s.v, '\uA9BA\uA9B4');
});
t('pangkon', () => assert.equal(K.PANGKON, '\uA9C0'));

for (const f of ['edge', 'firefox']) {
  const m = JSON.parse(fs.readFileSync(path.join(root, `extension/manifest.${f}.json`), 'utf8'));
  t(`manifest ${f}: MV3, permissions [], tanpa host/jaringan`, () => {
    assert.equal(m.manifest_version, 3); assert.deepEqual(m.permissions, []);
    assert.ok(!m.host_permissions && !m.optional_permissions && !m.content_scripts && !m.background && !m.homepage_url && !m.externally_connectable);
    assert.equal(m.author, 'Alih Aksara Jawa'); assert.equal(m.name, 'Keyboard Aksara Jawa');
    assert.ok(m.description.length <= 132, 'deskripsi <=132');
    assert.ok(!/alihaksarajawa|http|\.id\b/i.test(m.description), 'deskripsi tanpa situs');
  });
  t(`manifest ${f}: ikon ada`, () => { for (const s of [16, 32, 48, 128]) assert.ok(fs.existsSync(path.join(root, 'extension/src', m.icons[s]))); });
  if (f === 'firefox') t('gecko id/min/data_collection', () => {
    const g = m.browser_specific_settings.gecko;
    assert.equal(g.id, 'keyboard-aksara-jawa@alihaksarajawa.id'); assert.equal(g.strict_min_version, '109.0');
    assert.deepEqual(g.data_collection_permissions.required, ['none']);
  });
  else t('edge: tanpa gecko', () => assert.ok(!m.browser_specific_settings));
}
t('kode sumber tanpa panggilan jaringan', () => {
  for (const f of ['popup.js', 'keys.js', 'popup.html', 'popup.css']) {
    const s = fs.readFileSync(path.join(root, 'extension/src', f), 'utf8');
    assert.ok(!/fetch\(|XMLHttpRequest|WebSocket|sendBeacon|https?:\/\//i.test(s), f);
  }
});
t('HTML tanpa skrip inline', () => {
  const h = fs.readFileSync(path.join(root, 'extension/src/popup.html'), 'utf8');
  assert.ok(!/<script(?![^>]*src)/.test(h) && !/\son\w+=/.test(h));
});
execSync(path.join(root, 'tools/build.sh'), { stdio: 'ignore' });
for (const [z, must, mustNot] of [['edge-chrome', 'manifest_version', 'browser_specific_settings'], ['firefox', 'browser_specific_settings', null]]) {
  t(`zip ${z} berisi file lengkap`, () => {
    const zp = path.join(root, `release/keyboard-aksara-jawa-${z}-1.0.0.zip`);
    const list = execSync(`python3 -c "import zipfile,sys;print('\\n'.join(zipfile.ZipFile(sys.argv[1]).namelist()))" ${zp}`).toString().split('\n');
    for (const f of ['manifest.json', 'popup.html', 'popup.js', 'popup.css', 'keys.js', 'fonts/NotoSansJavanese-Regular.ttf', 'icons/icon-16.png', 'icons/icon-32.png', 'icons/icon-48.png', 'icons/icon-128.png']) assert.ok(list.includes(f), f);
    const mj = execSync(`python3 -c "import zipfile,sys;print(zipfile.ZipFile(sys.argv[1]).read('manifest.json').decode())" ${zp}`).toString();
    assert.ok(mj.includes(must)); if (mustNot) assert.ok(!mj.includes(mustNot));
  });
}
console.log(`\n${n} tes lulus`);
