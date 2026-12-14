import 'package:flutter_test/flutter_test.dart';
import 'package:keyboard_aksara_jawa_app/alih_aksara.dart';
import 'package:keyboard_aksara_jawa_app/aksara_keys.dart';

void main() {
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
  test('murda, swara, angka', () {
    expect(keAksara('Surabaya', murda: true).runes.first, 0xA9AF);
    expect(keAksara('ibu', swara: true).runes.first, 0xA986);
    expect(keAksara('2026.'), '꧒꧐꧒꧖꧉');
  });
  test('data tombol lengkap dan dalam blok Jawa', () {
    expect(kelompokTombol.length, 5);
    expect(kelompokTombol.first.tombol.length, 20);
    for (final k in kelompokTombol) {
      for (final t in k.tombol) {
        for (final r in t.nilai.runes) {
          expect(r >= 0xA980 && r <= 0xA9DF, true, reason: t.label);
        }
      }
    }
  });
}
