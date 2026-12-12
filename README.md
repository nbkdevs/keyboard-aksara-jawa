# keyboard-aksara-jawa

Papan tombol virtual Aksara Jawa (Unicode U+A980–U+A9DF) sebagai ekstensi popup MV3 (Edge/Chrome dan Firefox) serta tema Chrome "Batik". Offline, tanpa izin, tanpa pelacakan. Penulis: Alih Aksara Jawa. Lisensi MIT; font Noto Sans Javanese: SIL OFL 1.1 (`extension/src/fonts/OFL.txt`).

## Struktur
- `extension/src/` sumber popup (`popup.html/css/js`, `keys.js`, `fonts/`, `icons/`); `extension/manifest.{edge,firefox}.json`
- `tools/build.sh` membuat `extension/edge`, `extension/firefox`, dan zip di `release/`
- `tools/test.mjs` (tes unit), `tools/ui-test.mjs` (Chrome headless), `tools/theme-test.mjs`
- `theme/batik/` tema Chrome; `tools/make_theme.py`, `tools/make_icons.py`, `tools/make_store.mjs` (grafis toko)
- `store/` grafis dan teks listing

Pengujian membutuhkan Chrome dan `puppeteer-core` (`/workspace/softrank/fontedeletra/_tools/node_modules`).
