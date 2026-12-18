# keyboard_aksara_jawa

Tata letak **papan tombol virtual Aksara Jawa** (Unicode blok Javanese, U+A980–U+A9DF) dan utilitas Dart untuk menyusun, menghapus, dan memeriksa teks Aksara Jawa. Pustaka murni Dart tanpa dependensi, cocok untuk aplikasi Flutter maupun Dart di baris perintah, dengan CLI bawaan.

Panduan cara [mengetik Aksara Jawa](https://alihaksarajawa.id/blog/keyboard-aksara-jawa/) dengan papan tombol virtual, menyalin, dan memeriksa hasil tempelan ada di situs Alih Aksara Jawa.

## Pasang

```sh
dart pub add keyboard_aksara_jawa
# CLI
dart pub global activate keyboard_aksara_jawa
```

## Tata letak

Lima kelompok tombol, sama seperti papan tombol virtual Keyboard Aksara Jawa:

| Kelompok | Isi | Jumlah tombol |
|---|---|---|
| `aksara` | 20 aksara pokok Hanacaraka (ha na ca ra ka … nga) | 20 |
| `murda` | aksara murda, mahaprana, ka sasak, ra agung, dan rekan (ꦏ꦳ kha, ꦥ꦳ fa, …) | 22 |
| `swara` | aksara swara dan aksara khusus | 11 |
| `sandhangan` | wulu, suku, pepet, taling, cecak, layar, cakra, pangkon, dll. | 19 |
| `angka` | angka 0–9 dan tanda baca (pada) | 26 |

Setiap tombol (`Tombol`) menyimpan `nilai` (teks yang disisipkan), `label` (nama Latin), `jenis` (`c` aksara, `s` sandhangan, `p` tanda baca, `k` lain-lain), dan `kode` (titik kode Unicode).

## Pemakaian

```dart
import 'package:keyboard_aksara_jawa/keyboard_aksara_jawa.dart';

void main() {
  // Data tata letak
  for (final k in kelompokTombol) {
    print('${k.nama}: ${k.tombol.length} tombol, ${k.kolom} kolom');
  }

  // Menyusun teks seperti menekan tombol
  var k = KeadaanTeks('');
  k = tekanTombol(k.teks, cariTombol('sa')!, kursor: k.kursor);
  k = tekanTombol(k.teks, cariTombol('ta')!, pasangan: true, kursor: k.kursor);
  k = tekanTombol(k.teks, cariTombol('ra')!, kursor: k.kursor);
  print(k.teks); // ꦱ꧀ꦠꦫ

  // Menghapus
  print(hapusSatu('ꦱꦩ꧀ꦥꦸꦤ꧀').teks);  // ꦱꦩ꧀ꦥꦸꦤ  (satu titik kode)
  print(hapusGugus('ꦱꦩ꧀ꦥꦸꦤ꧀').teks); // ꦱꦩ꧀ꦥꦸ   (satu gugus aksara)

  // Alih aksara Latin
  print(keAksara('matur nuwun')); // ꦩꦠꦸꦂ ꦤꦸꦮꦸꦤ꧀
}
```

| Fungsi | Kegunaan |
|---|---|
| `kelompokTombol`, `semuaTombol` | data tata letak |
| `cariKelompok(id)`, `cariTombol(label)` | mencari kelompok atau tombol |
| `sisip(teks, sisipan, [kursor])` | menyisipkan teks pada posisi kursor |
| `tekanTombol(teks, tombol, pasangan:, kursor:)` | menekan tombol; mode pasangan menyisipkan pangkon + aksara |
| `bentukPasangan(aksara)` | pangkon + aksara |
| `hapusSatu`, `hapusGugus` | menghapus satu titik kode atau satu gugus aksara sebelum kursor |
| `adalahAksaraJawa`, `adalahTandaGabung`, `hitungAksaraJawa`, `daftarKode` | memeriksa dan menghitung karakter |
| `keAksara(teks, murda:, swara:)` | alih aksara Latin ke Aksara Jawa |

`KeadaanTeks` menyimpan teks dan posisi kursor sebagai indeks unit UTF-16, sama seperti `TextSelection` di Flutter, sehingga mudah dipakai di `TextEditingController`.

## Baris perintah

```sh
keyboard_aksara_jawa tata                    # seluruh tata letak
keyboard_aksara_jawa tata sandhangan         # satu kelompok
keyboard_aksara_jawa ketik sa "wulu (i)"     # ꦱꦶ
keyboard_aksara_jawa ketik sa pasangan:ta ra # ꦱ꧀ꦠꦫ
keyboard_aksara_jawa alih "sugeng enjang"    # Latin -> Aksara Jawa
echo "ꦱꦩ꧀ꦥꦸꦤ꧀" | keyboard_aksara_jawa kode   # titik kode tiap karakter
keyboard_aksara_jawa hapus "ꦱꦩ꧀ꦥꦸꦤ꧀"         # hapus gugus terakhir
```

Agar aksara tampil benar di terminal, pakai font yang mendukung Aksara Jawa, misalnya Noto Sans Javanese.

## Catatan

Alih aksara hanya mengubah sistem tulisan, bukan menerjemahkan makna. Huruf **e** tanpa tanda dibaca pepet; tulis **é** atau **è** untuk taling. Hasil alih aksara adalah saran yang sebaiknya diperiksa kembali, terutama untuk nama, kata serapan, dan bunyi e.

## Tes

```sh
dart analyze
dart test
```

## Lisensi

MIT. Dibuat oleh Alih Aksara Jawa. Kontak: nbkdevs@gmail.com.
