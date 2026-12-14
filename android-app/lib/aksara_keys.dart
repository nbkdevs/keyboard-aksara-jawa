// Dihasilkan dari extension/src/keys.js (tools/gen_keys.mjs). Jangan diubah manual.
class Tombol {
  const Tombol(this.nilai, this.label, this.jenis);
  final String nilai;
  final String label;
  /// c = aksara, s = sandhangan, p = tanda, k = lain-lain
  final String jenis;
}

class Kelompok {
  const Kelompok(this.id, this.nama, this.kolom, this.tombol);
  final String id;
  final String nama;
  final int kolom;
  final List<Tombol> tombol;
}

const String pangkon = '\u{A9C0}';

const List<Kelompok> kelompokTombol = [
  Kelompok('aksara', 'Aksara', 5, [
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
  Kelompok('murda', 'Murda & Rekan', 5, [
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
  Kelompok('swara', 'Swara', 4, [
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
  Kelompok('sandhangan', 'Sandhangan', 4, [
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
  Kelompok('angka', 'Angka & Tanda', 5, [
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
