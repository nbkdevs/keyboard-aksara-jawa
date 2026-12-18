import 'tata_letak.dart';

/// Titik kode pertama blok Unicode Javanese (U+A980).
const int awalBlokJawa = 0xA980;

/// Titik kode terakhir blok Unicode Javanese (U+A9DF).
const int akhirBlokJawa = 0xA9DF;

/// Benar bila [titikKode] berada di blok Unicode Javanese (U+A980–U+A9DF).
bool adalahAksaraJawa(int titikKode) =>
    titikKode >= awalBlokJawa && titikKode <= akhirBlokJawa;

// Tanda yang menempel pada aksara sebelumnya: panyangga, cecak, layar,
// wignyan, cecak telu, tarung, tolong, wulu, wulu melik, suku, suku mendut,
// pepet, keret, pengkal, cakra, pangkon.
const Set<int> _tandaGabung = {
  0xA980, 0xA981, 0xA982, 0xA983, //
  0xA9B3, 0xA9B4, 0xA9B5, 0xA9B6, 0xA9B7, 0xA9B8, 0xA9B9,
  0xA9BC, 0xA9BD, 0xA9BE, 0xA9BF, 0xA9C0,
};
// Tanda vokal yang ditulis di depan aksara tetapi diketik sesudahnya: taling, dirga mure.
const Set<int> _tandaDepan = {0xA9BA, 0xA9BB};

bool _gabung(int r) => _tandaGabung.contains(r) || _tandaDepan.contains(r);

/// Benar bila [titikKode] adalah sandhangan atau tanda yang melekat pada aksara.
bool adalahTandaGabung(int titikKode) => _gabung(titikKode);

/// Keadaan teks yang sedang disusun: isi [teks] dan posisi kursor [kursor]
/// (indeks unit UTF-16, sama seperti `TextSelection` di Flutter).
class KeadaanTeks {
  /// Membuat keadaan teks. Bila [kursor] tidak diberikan, kursor di akhir teks.
  KeadaanTeks(this.teks, [int? kursor]) : kursor = kursor ?? teks.length {
    if (this.kursor < 0 || this.kursor > teks.length) {
      throw RangeError.range(this.kursor, 0, teks.length, 'kursor');
    }
  }

  /// Isi teks.
  final String teks;

  /// Posisi kursor sebagai indeks unit UTF-16 dalam [teks].
  final int kursor;

  @override
  String toString() =>
      '${teks.substring(0, kursor)}|$kursor|${teks.substring(kursor)}';

  @override
  bool operator ==(Object other) =>
      other is KeadaanTeks && other.teks == teks && other.kursor == kursor;

  @override
  int get hashCode => Object.hash(teks, kursor);
}

/// Menyisipkan [sisipan] pada posisi [kursor] (bawaan: akhir teks).
KeadaanTeks sisip(String teks, String sisipan, [int? kursor]) {
  final k = KeadaanTeks(teks, kursor);
  return KeadaanTeks(
    teks.substring(0, k.kursor) + sisipan + teks.substring(k.kursor),
    k.kursor + sisipan.length,
  );
}

/// Menekan [tombol]: menyisipkan nilainya pada [kursor]. Bila [pasangan]
/// aktif dan tombol adalah aksara, pangkon disisipkan lebih dulu sehingga
/// aksara itu menjadi pasangan (aksara + ꧀ + aksara).
KeadaanTeks tekanTombol(String teks, Tombol tombol,
    {bool pasangan = false, int? kursor}) {
  final s = pasangan && tombol.bisaPasangan ? pangkon + tombol.nilai : tombol.nilai;
  return sisip(teks, s, kursor);
}

/// Membuat bentuk pasangan dari [aksara], yaitu pangkon + aksara.
String bentukPasangan(String aksara) => pangkon + aksara;

/// Menghapus satu titik kode sebelum [kursor] (bawaan: akhir teks).
/// Bila kursor di awal, teks tidak berubah.
KeadaanTeks hapusSatu(String teks, [int? kursor]) {
  final k = KeadaanTeks(teks, kursor);
  if (k.kursor == 0) return k;
  final depan = String.fromCharCodes(teks.substring(0, k.kursor).runes.toList()..removeLast());
  return KeadaanTeks(depan + teks.substring(k.kursor), depan.length);
}

/// Menghapus satu gugus aksara sebelum [kursor]: aksara dasar beserta semua
/// sandhangan/tanda yang melekat padanya. Bila gugus itu adalah pasangan
/// (didahului pangkon), pangkon di depannya ikut terhapus. Karakter lain (spasi, angka, tanda baca,
/// huruf Latin) dihapus satu per satu.
KeadaanTeks hapusGugus(String teks, [int? kursor]) {
  final k = KeadaanTeks(teks, kursor);
  if (k.kursor == 0) return k;
  final runes = teks.substring(0, k.kursor).runes.toList();
  var i = runes.length;

  bool dasar(int r) => adalahAksaraJawa(r) && !_gabung(r) && !_tandaBaca(r);

  // 1. buang tanda gabung di belakang gugus
  final tandaDiBelakang = _gabung(runes[i - 1]);
  while (i > 0 && _gabung(runes[i - 1])) {
    i--;
  }
  // 2. buang aksara dasar (atau satu karakter lain)
  if (i > 0 && (tandaDiBelakang ? dasar(runes[i - 1]) : true)) {
    i--;
  }
  // 3. bila aksara ini pasangan, buang juga pangkon di depannya
  if (i > 0 && i < runes.length && runes[i - 1] == 0xA9C0 && dasar(runes[i])) {
    i--;
  }
  final depan = String.fromCharCodes(runes.sublist(0, i));
  return KeadaanTeks(depan + teks.substring(k.kursor), depan.length);
}

bool _tandaBaca(int r) =>
    (r >= 0xA9C1 && r <= 0xA9CD) || r == 0xA9CF || r == 0xA9DE || r == 0xA9DF ||
    (r >= 0xA9D0 && r <= 0xA9D9);

/// Menghitung jumlah titik kode Aksara Jawa dalam [teks].
int hitungAksaraJawa(String teks) =>
    teks.runes.where(adalahAksaraJawa).length;

/// Daftar titik kode [teks] dalam bentuk `U+XXXX`.
List<String> daftarKode(String teks) => teks.runes
    .map((r) => 'U+${r.toRadixString(16).toUpperCase().padLeft(4, '0')}')
    .toList();
