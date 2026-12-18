// Contoh pemakaian keyboard_aksara_jawa.
import 'package:keyboard_aksara_jawa/keyboard_aksara_jawa.dart';

void main() {
  // Tampilkan 20 aksara pokok.
  final aksara = cariKelompok('aksara')!;
  print(aksara.tombol.map((t) => '${t.nilai} ${t.label}').join('  '));

  // Susun "ꦱ꧀ꦠꦿ" (stra) dengan menekan tombol satu per satu.
  var k = KeadaanTeks('');
  k = tekanTombol(k.teks, cariTombol('sa')!, kursor: k.kursor);
  k = tekanTombol(k.teks, cariTombol('ta')!, pasangan: true, kursor: k.kursor);
  k = tekanTombol(k.teks, cariTombol('cakra (ra)')!, kursor: k.kursor);
  print(k.teks); // ꦱ꧀ꦠꦿ

  // Hapus satu gugus aksara.
  print(hapusGugus(k.teks).teks); // (kosong)

  // Alihkan teks Latin.
  print(keAksara('matur nuwun')); // ꦩꦠꦸꦂ ꦤꦸꦮꦸꦤ꧀
}
