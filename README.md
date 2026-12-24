# Keyboard Aksara Jawa

Papan tombol virtual **Aksara Jawa** (Unicode U+A980–U+A9DF) berbahasa Indonesia: ketuk tombol untuk menyusun teks, lalu salin. Tersedia sebagai ekstensi peramban, situs statis (web), Space Hugging Face, dan image Docker. Offline, tanpa izin khusus, tanpa pelacakan.

Panduan pemakaian dan penjelasan tiap tombol ada di halaman [Keyboard Aksara Jawa](https://alihaksarajawa.id/blog/keyboard-aksara-jawa/) milik Alih Aksara Jawa.

## Bentuk yang tersedia
| Bentuk | Lokasi |
|---|---|
| Web statis (juga alihkan Latin ke aksara) | folder `web/`, buka `web/index.html` atau jalankan server statis apa pun |
| Space Hugging Face | https://huggingface.co/spaces/iamnazzal/keyboard-aksara-jawa |
| Image Docker (`amd64`, `arm64`) | [Docker Hub](https://hub.docker.com/r/iamnazzal/keyboard-aksara-jawa): `docker run --rm -p 8080:8080 iamnazzal/keyboard-aksara-jawa` |
| Ekstensi Edge/Chrome dan Firefox | folder `extension/`, paket zip di `release/` |
| Aplikasi Android (Flutter) | folder `android-app/`; build: `cd android-app && flutter build apk --release` |
| Tema Chrome dan Firefox "Batik" | folder `theme/batik/` dan `theme/batik-firefox/` |
| Paket Dart `keyboard_aksara_jawa` (tata letak + utilitas, pub.dev) | folder `dart/`; https://pub.dev/packages/keyboard_aksara_jawa |

## Struktur
- `extension/src/` sumber popup (`popup.html/css/js`, `keys.js`, `fonts/`, `icons/`); `extension/manifest.{edge,firefox}.json`
- `tools/build.sh` membuat `extension/edge`, `extension/firefox`, dan zip di `release/`
- `tools/test.mjs` (tes unit), `tools/ui-test.mjs` (Chrome headless), `tools/theme-test.mjs`
- `theme/batik/` tema Chrome; `tools/make_theme.py`, `tools/make_icons.py`, `tools/make_store.mjs` (grafis toko)
- `store/` grafis dan teks listing
- `web/` versi web statis; `space/` isi Space Hugging Face; `Dockerfile` dan `docker/` untuk image
- `tools/web-test.mjs` tes peramban versi web

Pengujian membutuhkan Chrome dan `puppeteer-core` (`/workspace/softrank/fontedeletra/_tools/node_modules`).
