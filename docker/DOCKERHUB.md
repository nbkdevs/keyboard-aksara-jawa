# Keyboard Aksara Jawa (situs statis)

Image kecil berbasis nginx yang menyajikan **papan tombol Jawa** virtual: papan tombol Aksara Jawa (Unicode U+A980–U+A9DF) berbahasa Indonesia, lengkap dengan alih aksara Latin ke aksara dan font Noto Sans Javanese bawaan. Cocok untuk dijalankan di jaringan lokal, kelas, atau perpustakaan tanpa akses internet.

Panduan pemakaian: [papan tombol Jawa](https://alihaksarajawa.id/blog/keyboard-aksara-jawa/) di Alih Aksara Jawa.

## Jalankan

```bash
docker run --rm -p 8080:8080 iamnazzal/keyboard-aksara-jawa:latest
```

Buka http://localhost:8080 di peramban. Image berjalan sebagai pengguna non-root (nginx-unprivileged) dan tersedia untuk `linux/amd64` dan `linux/arm64`.

## Fitur
- Lima kelompok tombol: aksara pokok, murda dan rekan, swara, sandhangan, angka dan tanda baca
- Mode pasangan satu ketukan dan tombol salin
- Ketik Latin lalu alihkan ke aksara (opsi murda dan swara)
- Semua aset ada di dalam image; tidak ada pelacakan dan tidak ada permintaan ke luar

## Tag
- `latest`, `1.0.0`

Kode sumber dan lisensi MIT: https://github.com/nbkdevs/keyboard-aksara-jawa . Font Noto Sans Javanese memakai SIL OFL 1.1.
