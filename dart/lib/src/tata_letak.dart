/// Satu tombol pada papan tombol virtual Aksara Jawa.
class Tombol {
  /// Membuat tombol. [jenis]: `c` aksara, `s` sandhangan, `p` tanda baca, `k` lain-lain.
  const Tombol(this.nilai, this.label, this.jenis);

  /// Teks yang disisipkan tombol ini (satu atau dua titik kode Unicode).
  final String nilai;

  /// Label Latin tombol, misalnya `ha`, `wulu (i)`.
  final String label;

  /// Jenis tombol: `c` aksara (bisa menjadi pasangan), `s` sandhangan,
  /// `p` tanda baca, `k` lain-lain (swara, angka).
  final String jenis;

  /// Kode titik Unicode dari [nilai], misalnya `U+A9B2` atau `U+A98F U+A9B3`.
  String get kode => nilai.runes
      .map((r) => 'U+${r.toRadixString(16).toUpperCase().padLeft(4, '0')}')
      .join(' ');

  /// Benar bila tombol ini adalah aksara yang dapat dijadikan pasangan.
  bool get bisaPasangan => jenis == 'c';

  @override
  String toString() => 'Tombol($label, $kode)';
}

/// Satu kelompok (tab) tombol.
class KelompokTombol {
  /// Membuat kelompok tombol.
  const KelompokTombol(this.id, this.nama, this.kolom, this.tombol);

  /// Pengenal kelompok, misalnya `aksara`.
  final String id;

  /// Nama kelompok yang ditampilkan, misalnya `Murda & Rekan`.
  final String nama;

  /// Jumlah kolom yang disarankan untuk menampilkan kelompok ini.
  final int kolom;

  /// Daftar tombol dalam kelompok.
  final List<Tombol> tombol;
}

/// Pangkon (U+A9C0), tanda pemati vokal yang juga membentuk pasangan.
const String pangkon = '\u{A9C0}';

/// Tata letak lengkap papan tombol virtual Aksara Jawa: lima kelompok.
const List<KelompokTombol> kelompokTombol = [
  KelompokTombol('aksara', 'Aksara', 5, [
    Tombol('\u{A9B2}', 'ha', 'c'),
    Tombol('\u{A9A4}', 'na', 'c'),
    Tombol('\u{A995}', 'ca', 'c'),
    Tombol('\u{A9AB}', 'ra', 'c'),
    Tombol('\u{A98F}', 'ka', 'c'),
    Tombol('\u{A9A2}', 'da', 'c'),
    Tombol('\u{A9A0}', 'ta', 'c'),
    Tombol('\u{A9B1}', 'sa', 'c'),
    Tombol('\u{A9AE}', 'wa', 'c'),
    Tombol('\u{A9AD}', 'la', 'c'),
    Tombol('\u{A9A5}', 'pa', 'c'),
    Tombol('\u{A99D}', 'dha', 'c'),
    Tombol('\u{A997}', 'ja', 'c'),
    Tombol('\u{A9AA}', 'ya', 'c'),
    Tombol('\u{A99A}', 'nya', 'c'),
    Tombol('\u{A9A9}', 'ma', 'c'),
    Tombol('\u{A992}', 'ga', 'c'),
    Tombol('\u{A9A7}', 'ba', 'c'),
    Tombol('\u{A99B}', 'tha', 'c'),
    Tombol('\u{A994}', 'nga', 'c'),
  ]),
  KelompokTombol('murda', 'Murda & Rekan', 5, [
    Tombol('\u{A99F}', 'Na', 'c'),
    Tombol('\u{A991}', 'Ka', 'c'),
    Tombol('\u{A9A1}', 'Ta', 'c'),
    Tombol('\u{A9AF}', 'Sa', 'c'),
    Tombol('\u{A9A6}', 'Pa', 'c'),
    Tombol('\u{A993}', 'Ga', 'c'),
    Tombol('\u{A9A8}', 'Ba', 'c'),
    Tombol('\u{A998}', 'Nya', 'c'),
    Tombol('\u{A99C}', 'Tha mahaprana', 'c'),
    Tombol('\u{A99E}', 'Dda mahaprana', 'c'),
    Tombol('\u{A9A3}', 'Dha mahaprana', 'c'),
    Tombol('\u{A9B0}', 'Sa mahaprana', 'c'),
    Tombol('\u{A999}', 'Ja mahaprana', 'c'),
    Tombol('\u{A990}', 'Ka sasak', 'c'),
    Tombol('\u{A9AC}', 'Ra agung', 'c'),
    Tombol('\u{A98F}\u{A9B3}', 'kha', 'c'),
    Tombol('\u{A992}\u{A9B3}', 'gha', 'c'),
    Tombol('\u{A9A5}\u{A9B3}', 'fa', 'c'),
    Tombol('\u{A997}\u{A9B3}', 'za', 'c'),
    Tombol('\u{A9A2}\u{A9B3}', 'dza', 'c'),
    Tombol('\u{A9B1}\u{A9B3}', 'sya', 'c'),
    Tombol('\u{A9AE}\u{A9B3}', 'va', 'c'),
  ]),
  KelompokTombol('swara', 'Swara', 4, [
    Tombol('\u{A984}', 'a', 'k'),
    Tombol('\u{A986}', 'i', 'k'),
    Tombol('\u{A988}', 'u', 'k'),
    Tombol('\u{A98C}', 'é', 'k'),
    Tombol('\u{A98E}', 'o', 'k'),
    Tombol('\u{A985}', 'i kawi', 'k'),
    Tombol('\u{A987}', 'ī', 'k'),
    Tombol('\u{A98D}', 'ai', 'k'),
    Tombol('\u{A989}', 'pa cerek', 'k'),
    Tombol('\u{A98A}', 'nga lelet', 'k'),
    Tombol('\u{A98B}', 'nga lelet raswadi', 'k'),
  ]),
  KelompokTombol('sandhangan', 'Sandhangan', 4, [
    Tombol('\u{A9B6}', 'wulu (i)', 's'),
    Tombol('\u{A9B8}', 'suku (u)', 's'),
    Tombol('\u{A9BC}', 'pepet (ê)', 's'),
    Tombol('\u{A9BA}', 'taling (é)', 's'),
    Tombol('\u{A9BA}\u{A9B4}', 'taling tarung (o)', 's'),
    Tombol('\u{A9B4}', 'tarung (â)', 's'),
    Tombol('\u{A981}', 'cecak (ng)', 's'),
    Tombol('\u{A982}', 'layar (r)', 's'),
    Tombol('\u{A983}', 'wignyan (h)', 's'),
    Tombol('\u{A980}', 'panyangga', 's'),
    Tombol('\u{A9BF}', 'cakra (ra)', 's'),
    Tombol('\u{A9BD}', 'keret (re)', 's'),
    Tombol('\u{A9BE}', 'pengkal (ya)', 's'),
    Tombol('\u{A9B7}', 'wulu melik', 's'),
    Tombol('\u{A9B9}', 'suku mendut', 's'),
    Tombol('\u{A9B5}', 'tolong', 's'),
    Tombol('\u{A9BB}', 'dirga mure', 's'),
    Tombol('\u{A9B3}', 'cecak telu', 's'),
    Tombol('\u{A9C0}', 'pangkon', 's'),
  ]),
  KelompokTombol('angka', 'Angka & Tanda', 5, [
    Tombol('\u{A9D0}', '0', 'k'),
    Tombol('\u{A9D1}', '1', 'k'),
    Tombol('\u{A9D2}', '2', 'k'),
    Tombol('\u{A9D3}', '3', 'k'),
    Tombol('\u{A9D4}', '4', 'k'),
    Tombol('\u{A9D5}', '5', 'k'),
    Tombol('\u{A9D6}', '6', 'k'),
    Tombol('\u{A9D7}', '7', 'k'),
    Tombol('\u{A9D8}', '8', 'k'),
    Tombol('\u{A9D9}', '9', 'k'),
    Tombol('\u{A9C8}', 'pada lingsa', 'p'),
    Tombol('\u{A9C9}', 'pada lungsi', 'p'),
    Tombol('\u{A9CB}', 'adeg-adeg', 'p'),
    Tombol('\u{A9CA}', 'pada adeg', 'p'),
    Tombol('\u{A9CF}', 'pangrangkep', 'p'),
    Tombol('\u{A9C1}', 'rerenggan kiri', 'p'),
    Tombol('\u{A9C2}', 'rerenggan kanan', 'p'),
    Tombol('\u{A9C3}', 'pada andap', 'p'),
    Tombol('\u{A9C4}', 'pada madya', 'p'),
    Tombol('\u{A9C5}', 'pada luhur', 'p'),
    Tombol('\u{A9C6}', 'pada windu', 'p'),
    Tombol('\u{A9C7}', 'pada pangkat', 'p'),
    Tombol('\u{A9CC}', 'pada piseleh', 'p'),
    Tombol('\u{A9CD}', 'piseleh terbalik', 'p'),
    Tombol('\u{A9DE}', 'pada tirta tumetes', 'p'),
    Tombol('\u{A9DF}', 'pada isen-isen', 'p'),
  ]),
];

/// Mencari kelompok berdasarkan [id] (`aksara`, `murda`, `swara`,
/// `sandhangan`, `angka`). Mengembalikan `null` bila tidak ada.
KelompokTombol? cariKelompok(String id) {
  for (final k in kelompokTombol) {
    if (k.id == id) return k;
  }
  return null;
}

/// Mencari tombol berdasarkan [label] (tidak peka huruf besar/kecil).
/// Mengembalikan `null` bila tidak ada.
Tombol? cariTombol(String label) {
  final l = label.trim().toLowerCase();
  for (final k in kelompokTombol) {
    for (final t in k.tombol) {
      if (t.label.toLowerCase() == l) return t;
    }
  }
  return null;
}

/// Semua tombol dari semua kelompok, sesuai urutan tata letak.
List<Tombol> get semuaTombol =>
    [for (final k in kelompokTombol) ...k.tombol];
