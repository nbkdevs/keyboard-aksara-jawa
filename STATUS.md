# STATUS keyboard-aksara-jawa
Hari 1 (12 Des 2026): aset dibangun dan diuji lokal; BELUM diterbitkan/di-push.
- release/keyboard-aksara-jawa-edge-chrome-1.0.0.zip, release/keyboard-aksara-jawa-firefox-1.0.0.zip, release/batik-chrome-theme-1.0.0.zip
- store/: grafis + listing-edge.md, listing-amo.md, listing-cws.md

| Platform | URL | Link | Status |
|---|---|---|---|

Hari 2–4 (14 Des 2026):
| Platform | URL | Link | Status |
|---|---|---|---|
| Docker Hub | https://hub.docker.com/r/iamnazzal/keyboard-aksara-jawa | README + OCI image.url = halaman keyboard | Live |
| HF Space | https://huggingface.co/spaces/iamnazzal/keyboard-aksara-jawa | README (rel nofollow, diverifikasi) | Live |
| GitHub | https://github.com/nbkdevs/keyboard-aksara-jawa | homepage = halaman keyboard | Live |
| CWS tema Batik | https://chromewebstore.google.com/detail/dnklmkihfgenmcmpbpofaldkdfglgika | Homepage field | Live |
| Mozilla ekstensi | https://addons.mozilla.org/en-US/addon/keyboard-aksara-jawa/ | support URL | Pending Review |
| Amazon (11 pasar) | - | developer website | Kit siap, butuh peramban (store/listing-amazon.md) |
| AMO tema | - | homepage | Kit siap, butuh peramban (store/listing-amo-theme.md) |
| Edge | - | privacy policy URL | Menunggu retry (store/listing-edge.md) |

## 14 Des 2026, 3:10 PM PKT: pengajuan peramban
- Firefox AMO tema "Batik" (baris 16): Awaiting Review (Pending Review). https://addons.mozilla.org/en-US/firefox/addon/batik-aksara-jawa/ . Homepage dan support: https://alihaksarajawa.id/. Lisensi CC BY 4.0 (AMO tidak menyediakan MIT untuk tema). Tanpa tag.
- Amazon Appstore "Keyboard Aksara Jawa" (baris 5–15, 11 pasar): dikirim 14 Des 2026 3:10 PM PKT. App ID amzn1.devportal.mobileapp.e448ba31af7c48df8027fcc75d9c8b3c. Semua 11 baris Pending Review; Item URL "ASIN pending" (satu pengajuan untuk semua pasar). Kolom situs/dukungan: https://alihaksarajawa.id/. Listing bahasa Inggris (konsol tidak menyediakan bahasa Indonesia); kategori Education.
- Edge Add-ons (baris 2): masih tertunda.
- Edge Add-ons (baris 2, sisa Hari 1): DIKIRIM 17 Des 2026 ~11:10 PKT lewat peramban box (Partner Center kini terbuka dan sudah masuk). Status "In review" (Microsoft: hingga 7 hari kerja). Product ID f86913ce-165f-4659-92db-560827a24ea2, Store ID 0RDCKBZ6WVRS, CRX ID gmbepbleocngenbjaahmppinnhlcjana. Kebijakan privasi: https://alihaksarajawa.id/kebijakan-privasi/ (satu-satunya tautan situs publik); situs/dukungan: https://alihaksarajawa.id/blog/keyboard-aksara-jawa/ (tidak publik). Deskripsi bahasa Indonesia tanpa URL; bahasa listing English (United States) karena dasbor tidak mengizinkan menambah bahasa. Sheet baris 2: Item URL "Store ID 0RDCKBZ6WVRS (belum publik)", Status Pending Review.

## 18 Des 2026 (Hari 7)
- Paket Dart `keyboard_aksara_jawa` 1.0.0 (folder dart/): LIVE di pub.dev https://pub.dev/packages/keyboard_aksara_jawa (baris 42). README "mengetik Aksara Jawa" + homepage → /blog/keyboard-aksara-jawa/, rel="ugc" (Nofollow). dart analyze bersih, 22 tes lulus.
- Edge Add-ons (baris 2): LIVE https://microsoftedge.microsoft.com/addons/detail/keyboard-aksara-jawa/gmbepbleocngenbjaahmppinnhlcjana . "privacy policy" → /kebijakan-privasi/ (noopener noreferrer, Dofollow); nama pengembang "NBK Apps" → /blog/keyboard-aksara-jawa/ tanpa rel (Dofollow).
- Amazon 1.0.1 (perbaikan crash): masih belum diunggah; konsol Amazon perlu kata sandi Nazzal.

## 19 Des 2026 (Sabtu, Hari 8)
- Bitbucket mirror nbkdevs/keyboard-aksara-jawa (baris 48): belum dibuat, butuh peramban (impor dari GitHub, lalu ganti README hanya di Bitbucket dengan day8/mirrors/bitbucket/README.md: "papan tombol Jawa" → /blog/keyboard-aksara-jawa/). Kit: ../day8/bitbucket.md.
- Peerlist proyek 'Keyboard Aksara Jawa' (baris 50): belum dibuat, butuh peramban. Teks + grafis: ../day8/peerlist.md, ../day8/peerlist/. Website = beranda (URL polos).
- Amazon 1.0.1: masih belum diunggah (konsol Amazon perlu kata sandi Nazzal); aplikasi belum tampil publik di pasar yang dicek.
