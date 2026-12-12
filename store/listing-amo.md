# Listing Firefox Add-ons / AMO (bahasa Indonesia)

- **Berkas unggah:** `release/keyboard-aksara-jawa-firefox-1.0.0.zip` (gecko id `keyboard-aksara-jawa@alihaksarajawa.id`, min Firefox 109.0, data_collection: none)
- **Nama:** Keyboard Aksara Jawa
- **Ringkasan (≤250 karakter):** Papan tombol virtual Aksara Jawa (Unicode U+A980–U+A9DF): ketuk tombol untuk menyusun teks Hanacaraka, lalu salin dengan satu klik. Offline, tanpa izin, tanpa pelacakan.
- **Kategori:** Alat bantu (Other) / Bahasa & Kamus — pilih "Alat Bantu Bahasa" jika tersedia; tambahan: Produktivitas
- **Tag:** aksara jawa, hanacaraka, keyboard, unicode
- **Homepage:** https://alihaksarajawa.id/
- **URL dukungan:** https://alihaksarajawa.id/
- **Email dukungan:** nbkdevs@gmail.com
- **Kebijakan privasi / EULA:** dikosongkan (tanpa pengumpulan data); pernyataan privasi di bawah dapat dipakai bila diminta.
- **Lisensi:** MIT
- **Tangkapan layar (1280×800):** `store/amo-screenshot-1-1280x800.png`, `store/amo-screenshot-2-1280x800.png`, `store/amo-screenshot-3-1280x800.png`
- **Ikon:** otomatis dari manifest (`icons/icon-128.png`; logo 300×300 di `store/logo-300x300.png`)

## Deskripsi lengkap
Keyboard Aksara Jawa adalah papan tombol virtual untuk menulis Aksara Jawa (Hanacaraka) langsung dari bilah alat peramban. Ketuk tombol untuk menyusun teks, lalu tekan Salin dan tempelkan ke dokumen, pesan, atau media sosial.

Fitur:
• 20 aksara nglegena dalam urutan Hanacaraka (ha na ca ra ka … ma ga ba tha nga).
• Aksara murda, mahaprana, rekan (kha, gha, fa, za, dza, sya, va), serta aksara swara.
• Sandhangan lengkap: wulu, suku, pepet, taling, taling tarung, tarung, cecak, layar, wignyan, panyangga, cakra, keret, pengkal, dan pangkon.
• Mode Pasangan: aktifkan, ketuk aksara, dan pangkon disisipkan otomatis.
• Angka Jawa 0–9 dan tanda baca tradisional (pada lingsa, pada lungsi, adeg-adeg, dan lainnya).
• Sisip di posisi kursor, hapus satu karakter, spasi, baris baru, dan tombol Salin.
• Font Aksara Jawa sudah disertakan, sehingga aksara tampil benar tanpa memasang apa pun.
• Berjalan sepenuhnya offline. Tidak ada izin khusus, tidak ada pelacakan, tidak ada iklan.

Hasil berupa teks Unicode (blok U+A980–U+A9DF) yang dapat dipakai di aplikasi mana pun yang mendukung Aksara Jawa. Sebaiknya periksa kembali hasil tulisan Anda, terutama untuk teks resmi.

Penulis: Alih Aksara Jawa.

## Justifikasi izin
Ekstensi tidak meminta izin apa pun (permissions: []). Tidak ada host permission, content script, atau background script. Tombol Salin memakai navigator.clipboard.writeText dari klik pengguna di dalam popup sendiri, yang tidak membutuhkan izin.

## Pernyataan privasi
Ekstensi ini tidak mengumpulkan, menyimpan di server, atau mengirim data apa pun. Teks yang Anda ketik hanya berada di jendela popup dan, sebagai draf, di penyimpanan lokal peramban Anda sendiri (tidak pernah meninggalkan perangkat). Tidak ada jaringan, analitik, iklan, atau pelacak. Ekstensi tidak meminta izin apa pun.

## Catatan untuk peninjau
1. Klik ikon ekstensi di bilah alat; popup papan tombol terbuka.
2. Di tab "Aksara", ketuk ha, na, ca, ra, ka; kolom teks menampilkan ꦲꦤꦕꦫꦏ.
3. Buka tab "Sandhangan", ketuk "taling tarung (o)"; tanda disisipkan di posisi kursor.
4. Aktifkan "Pasangan: mati" (menjadi aktif), ketuk "ka"; tersisip pangkon + ka (U+A9C0 U+A98F), mode kembali mati.
5. Ketuk "Salin"; muncul "Tersalin ke papan klip." dan teks dapat ditempel di mana saja.
6. Tidak ada login, akun, atau jaringan. Font Noto Sans Javanese (SIL OFL 1.1) disertakan di fonts/ agar aksara tampil.
Kode sumber tidak diminifikasi atau diobfuskasi; tidak ada langkah build selain menyalin berkas (tools/build.sh).
Tidak ada kode sumber tergenerasi; berkas unggah sama dengan folder extension/firefox (tanpa bundler).
