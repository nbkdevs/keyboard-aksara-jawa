/// Tata letak papan tombol virtual Aksara Jawa (Unicode U+A980–U+A9DF) dan
/// utilitas untuk menyusun, menghapus, dan menganalisis teks Aksara Jawa.
///
/// ```dart
/// import 'package:keyboard_aksara_jawa/keyboard_aksara_jawa.dart';
///
/// void main() {
///   var k = KeadaanTeks('');
///   k = tekanTombol(k.teks, cariTombol('sa')!);
///   k = tekanTombol(k.teks, cariTombol('wulu (i)')!);
///   print(k.teks); // ꦱꦶ
///   print(keAksara('matur nuwun')); // ꦩꦠꦸꦂ ꦤꦸꦮꦸꦤ꧀
/// }
/// ```
library;

export 'src/tata_letak.dart';
export 'src/penyunting.dart';
export 'src/alih_aksara.dart' show keAksara;

/// Versi paket.
const String versiPaket = '1.0.0';
