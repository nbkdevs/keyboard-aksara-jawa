import 'package:keyboard_aksara_jawa/keyboard_aksara_jawa.dart';
import 'package:test/test.dart';

void main() {
  group('tata letak', () {
    test('lima kelompok dan 20 aksara pokok', () {
      expect(kelompokTombol.length, 5);
      expect(kelompokTombol.map((k) => k.id),
          ['aksara', 'murda', 'swara', 'sandhangan', 'angka']);
      expect(cariKelompok('aksara')!.tombol.length, 20);
      expect(cariKelompok('aksara')!.tombol.map((t) => t.label).join(' '),
          'ha na ca ra ka da ta sa wa la pa dha ja ya nya ma ga ba tha nga');
      expect(cariKelompok('tidak-ada'), isNull);
    });

    test('semua tombol berada di blok Unicode Javanese', () {
      for (final t in semuaTombol) {
        for (final r in t.nilai.runes) {
          expect(adalahAksaraJawa(r), isTrue, reason: t.label);
        }
      }
      expect(semuaTombol.length, 20 + 22 + 11 + 19 + 26);
    });

    test('cariTombol dan kode', () {
      expect(cariTombol('ha')!.nilai, '\u{A9B2}');
      expect(cariTombol('WULU (I)')!.kode, 'U+A9B6');
      expect(cariTombol('kha')!.kode, 'U+A98F U+A9B3');
      expect(cariTombol('taling tarung (o)')!.nilai, '\u{A9BA}\u{A9B4}');
      expect(cariTombol('xyz'), isNull);
      expect(cariTombol('pangkon')!.bisaPasangan, isFalse);
      expect(cariTombol('ka')!.bisaPasangan, isTrue);
    });
  });

  group('penyunting', () {
    test('sisip di kursor', () {
      expect(sisip('', 'ꦲ').teks, 'ꦲ');
      final k = sisip('ꦲꦤ', 'ꦕ', 1);
      expect(k.teks, 'ꦲꦕꦤ');
      expect(k.kursor, 2);
      expect(() => KeadaanTeks('ꦲ', 5), throwsRangeError);
    });

    test('tekanTombol dan pasangan', () {
      var k = KeadaanTeks('');
      k = tekanTombol(k.teks, cariTombol('sa')!);
      k = tekanTombol(k.teks, cariTombol('ta')!, pasangan: true);
      k = tekanTombol(k.teks, cariTombol('ra')!);
      expect(k.teks, 'ꦱ꧀ꦠꦫ');
      // pasangan diabaikan untuk sandhangan
      k = tekanTombol('ꦏ', cariTombol('wulu (i)')!, pasangan: true);
      expect(k.teks, 'ꦏꦶ');
      expect(bentukPasangan('ꦠ'), '꧀ꦠ');
    });

    test('hapusSatu menghapus satu titik kode', () {
      expect(hapusSatu('ꦱꦩ꧀ꦥꦸꦤ꧀').teks, 'ꦱꦩ꧀ꦥꦸꦤ');
      expect(hapusSatu('').teks, '');
      expect(hapusSatu('ꦲꦤꦕ', 2).teks, 'ꦲꦕ');
    });

    test('hapusGugus menghapus aksara beserta sandhangan', () {
      expect(hapusGugus('ꦱꦩ꧀ꦥꦸꦤ꧀').teks, 'ꦱꦩ꧀ꦥꦸ');
      expect(hapusGugus('ꦏꦺꦴ').teks, '');
      expect(hapusGugus('ꦏ꦳ꦶ').teks, '');
      expect(hapusGugus('ꦏꦿꦶ').teks, '');
      expect(hapusGugus('ꦱ꧀ꦠꦿ').teks, 'ꦱ');
      expect(hapusGugus('ꦱ꧀').teks, '');
      expect(hapusGugus('ꦱ꧀ꦠꦫ').teks, 'ꦱ꧀ꦠ');
      expect(hapusGugus('ꦥ꦳ꦠ꧀ꦮ').teks, 'ꦥ꦳ꦠ');
      expect(hapusGugus('ꦥ꦳ꦠ').teks, 'ꦥ꦳');
      expect(hapusGugus('abc').teks, 'ab');
      expect(hapusGugus('ꦱ ').teks, 'ꦱ');
      expect(hapusGugus('ꦱ꧈').teks, 'ꦱ');
      expect(hapusGugus('꧒꧐').teks, '꧒');
      expect(hapusGugus('').teks, '');
    });

    test('hitung dan daftar kode', () {
      expect(hitungAksaraJawa('ꦲꦤ abc'), 2);
      expect(daftarKode('ꦲ a'), ['U+A9B2', 'U+0020', 'U+0061']);
      expect(adalahTandaGabung(0xA9C0), isTrue);
      expect(adalahTandaGabung(0xA9B2), isFalse);
    });
  });

  group('alih aksara', () {
    const kasus = {
      'hanacaraka': 'ꦲꦤꦕꦫꦏ',
      'matur nuwun': 'ꦩꦠꦸꦂ ꦤꦸꦮꦸꦤ꧀',
      'sampun': 'ꦱꦩ꧀ꦥꦸꦤ꧀',
      'mangkat': 'ꦩꦁꦏꦠ꧀',
      'nggih': 'ꦔ꧀ꦒꦶꦃ',
      'kraton': 'ꦏꦿꦠꦺꦴꦤ꧀',
      'sastra': 'ꦱꦱ꧀ꦠꦿ',
      'karya': 'ꦏꦂꦪ',
      'yogyakarta': 'ꦪꦺꦴꦒꦾꦏꦂꦠ',
      'kréta': 'ꦏꦿꦺꦠ',
      'sugeng': 'ꦱꦸꦒꦼꦁ',
      'fatwa': 'ꦥ꦳ꦠ꧀ꦮ',
    };
    kasus.forEach((lat, jw) {
      test('keAksara $lat', () => expect(keAksara(lat), jw));
    });
    test('opsi murda, swara, angka', () {
      expect(keAksara('Surabaya', murda: true).runes.first, 0xA9AF);
      expect(keAksara('ibu', swara: true).runes.first, 0xA986);
      expect(keAksara('2026.'), '꧒꧐꧒꧖꧉');
    });
    test('menyusun dari tombol sama dengan alih aksara', () {
      var k = KeadaanTeks('');
      for (final l in ['ma', 'suku (u)', 'layar (r)']) {
        k = tekanTombol(k.teks, cariTombol(l)!);
      }
      k = sisip(k.teks, ' ');
      for (final l in ['na', 'suku (u)', 'wa', 'suku (u)', 'na', 'pangkon']) {
        k = tekanTombol(k.teks, cariTombol(l)!);
      }
      expect(k.teks, keAksara('mur nuwun'));
    });
  });
}
