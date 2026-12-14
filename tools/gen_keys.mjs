// Membuat android-app/lib/aksara_keys.dart dari extension/src/keys.js
import { createRequire } from 'node:module';
import fs from 'node:fs'; import path from 'node:path';
const require = createRequire(import.meta.url);
const root = path.resolve(path.dirname(new URL(import.meta.url).pathname), '..');
const K = require(path.join(root, 'extension/src/keys.js'));
const esc = s => Array.from(s).map(c => '\\u{' + c.codePointAt(0).toString(16).toUpperCase() + '}').join('');
const q = s => "'" + s.replace(/'/g, "\\'") + "'";
let o = '// Dihasilkan dari extension/src/keys.js (tools/gen_keys.mjs). Jangan diubah manual.\nclass Tombol {\n  const Tombol(this.nilai, this.label, this.jenis);\n  final String nilai;\n  final String label;\n  /// c = aksara, s = sandhangan, p = tanda, k = lain-lain\n  final String jenis;\n}\n\nclass Kelompok {\n  const Kelompok(this.id, this.nama, this.kolom, this.tombol);\n  final String id;\n  final String nama;\n  final int kolom;\n  final List<Tombol> tombol;\n}\n\nconst String pangkon = \'\\u{A9C0}\';\n\nconst List<Kelompok> kelompokTombol = [\n';
for (const t of K.TABS) { o += `  Kelompok(${q(t.id)}, ${q(t.nama)}, ${t.cols}, [\n`; for (const k of t.keys) o += `    Tombol('${esc(k.v)}', ${q(k.l)}, ${q(k.t)}),\n`; o += '  ]),\n'; }
o += '];\n';
fs.writeFileSync(path.join(root, 'android-app/lib/aksara_keys.dart'), o);
