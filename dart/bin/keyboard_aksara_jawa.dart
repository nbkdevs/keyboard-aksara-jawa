import 'dart:convert';
import 'dart:io';

import 'package:keyboard_aksara_jawa/keyboard_aksara_jawa.dart';

const _bantuan = '''
keyboard_aksara_jawa: papan tombol virtual Aksara Jawa dan utilitas teks Aksara Jawa.

Pemakaian:
  keyboard_aksara_jawa tata [kelompok]     tampilkan tata letak tombol (aksara, murda, swara, sandhangan, angka)
  keyboard_aksara_jawa ketik <label>...   susun teks dari label tombol, mis. ketik sa "wulu (i)"
                                          awalan "pasangan:" membuat aksara menjadi pasangan
  keyboard_aksara_jawa alih [--murda] [--swara] <teks>
                                          alihkan teks Latin ke Aksara Jawa
  keyboard_aksara_jawa kode <teks>        tampilkan titik kode Unicode tiap karakter
  keyboard_aksara_jawa hapus [--satu] <teks>
                                          hapus gugus aksara terakhir (--satu: satu titik kode)
  keyboard_aksara_jawa --versi            tampilkan versi
  keyboard_aksara_jawa --bantuan          tampilkan bantuan ini

Label tombol memakai nama seperti pada tata letak: ha, nya, wulu (i), pangkon, dst.
''';

String _tampil(Tombol t) => t.jenis == 's' ? '\u25CC${t.nilai}' : t.nilai;

void _tata(List<String> args) {
  final kelompok = args.isEmpty ? kelompokTombol : [cariKelompok(args.first)];
  if (kelompok.any((k) => k == null)) {
    stderr.writeln('Kelompok tidak dikenal: ${args.first}. Pilihan: ${kelompokTombol.map((k) => k.id).join(', ')}');
    exitCode = 2;
    return;
  }
  for (final k in kelompok.cast<KelompokTombol>()) {
    stdout.writeln('[${k.id}] ${k.nama}');
    final baris = <String>[];
    for (final t in k.tombol) {
      baris.add('${_tampil(t)} ${t.label}');
      if (baris.length == k.kolom) {
        stdout.writeln('  ${baris.join('   ')}');
        baris.clear();
      }
    }
    if (baris.isNotEmpty) stdout.writeln('  ${baris.join('   ')}');
  }
}

void _ketik(List<String> args) {
  var k = KeadaanTeks('');
  for (final a in args) {
    var label = a;
    var pasangan = false;
    if (label.toLowerCase().startsWith('pasangan:')) {
      pasangan = true;
      label = label.substring('pasangan:'.length);
    }
    if (label == 'spasi' || label == ' ') {
      k = sisip(k.teks, ' ', k.kursor);
      continue;
    }
    final t = cariTombol(label);
    if (t == null) {
      stderr.writeln('Tombol tidak dikenal: $label');
      exitCode = 2;
      return;
    }
    if (pasangan && !t.bisaPasangan) {
      stderr.writeln('Pasangan hanya untuk tombol aksara: $label');
      exitCode = 2;
      return;
    }
    k = tekanTombol(k.teks, t, pasangan: pasangan, kursor: k.kursor);
  }
  stdout.writeln(k.teks);
}

Future<String> _teksArgumen(List<String> args) async {
  if (args.isNotEmpty) return args.join(' ');
  if (stdin.hasTerminal) return '';
  return (await stdin.transform(utf8.decoder).join()).replaceFirst(RegExp(r'\n$'), '');
}

Future<void> main(List<String> args) async {
  if (args.isEmpty || args.first == '--bantuan' || args.first == '-h' || args.first == 'bantuan') {
    stdout.write(_bantuan);
    return;
  }
  if (args.first == '--versi' || args.first == '-v') {
    stdout.writeln(versiPaket);
    return;
  }
  final perintah = args.first;
  final sisa = args.sublist(1);
  switch (perintah) {
    case 'tata':
      _tata(sisa);
    case 'ketik':
      if (sisa.isEmpty) {
        stderr.writeln('Berikan minimal satu label tombol. Lihat: keyboard_aksara_jawa tata');
        exitCode = 2;
        return;
      }
      _ketik(sisa);
    case 'alih':
      final murda = sisa.remove('--murda');
      final swara = sisa.remove('--swara');
      stdout.writeln(keAksara(await _teksArgumen(sisa), murda: murda, swara: swara));
    case 'kode':
      final t = await _teksArgumen(sisa);
      for (final r in t.runes) {
        final ch = String.fromCharCode(r);
        final kode = 'U+${r.toRadixString(16).toUpperCase().padLeft(4, '0')}';
        String jenis;
        if (ch == ' ') {
          jenis = 'spasi';
        } else if (!adalahAksaraJawa(r)) {
          jenis = 'bukan Aksara Jawa';
        } else if (adalahTandaGabung(r)) {
          jenis = 'tanda gabung';
        } else {
          jenis = 'Aksara Jawa';
        }
        stdout.writeln('$kode  ${ch == ' ' ? '(spasi)' : ch}  $jenis');
      }
      stdout.writeln('Jumlah titik kode Aksara Jawa: ${hitungAksaraJawa(t)}');
    case 'hapus':
      final satu = sisa.remove('--satu');
      final t = await _teksArgumen(sisa);
      stdout.writeln((satu ? hapusSatu(t) : hapusGugus(t)).teks);
    default:
      stderr.writeln('Perintah tidak dikenal: $perintah');
      stderr.write(_bantuan);
      exitCode = 2;
  }
}
