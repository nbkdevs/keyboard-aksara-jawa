import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'aksara_keys.dart';
import 'alih_aksara.dart';

void main() => runApp(const KeyboardAksaraJawaApp());

const _coklat = Color(0xFF4A2C17);
const _coklat2 = Color(0xFF6B4226);
const _emas = Color(0xFFC8962E);
const _krem = Color(0xFFFBF3E2);
const _kartu = Color(0xFFFFFAF0);
const _garis = Color(0xFFE2CFA6);

const _fontJawa = TextStyle(fontFamily: 'AksaraJawa', color: Color(0xFF2B1A0E));

final ButtonStyle _kecil = ButtonStyle(
  padding: WidgetStateProperty.all(const EdgeInsets.symmetric(horizontal: 4)),
  minimumSize: WidgetStateProperty.all(const Size(0, 42)),
);

class KeyboardAksaraJawaApp extends StatelessWidget {
  const KeyboardAksaraJawaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Keyboard Aksara Jawa',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: _coklat, primary: _coklat, secondary: _emas, surface: _krem),
        scaffoldBackgroundColor: _krem,
        chipTheme: const ChipThemeData(
          selectedColor: _coklat,
          secondarySelectedColor: _coklat,
          checkmarkColor: Color(0xFFFFF3D6),
          labelStyle: TextStyle(color: _coklat),
          secondaryLabelStyle: TextStyle(color: Color(0xFFFFF3D6)),
          side: BorderSide(color: _garis),
        ),
      ),
      home: const HalamanUtama(),
    );
  }
}

class HalamanUtama extends StatefulWidget {
  const HalamanUtama({super.key});

  @override
  State<HalamanUtama> createState() => _HalamanUtamaState();
}

class _HalamanUtamaState extends State<HalamanUtama> {
  final _teks = TextEditingController();
  final _latin = TextEditingController();
  int _tab = 0;
  bool _pasangan = false;
  bool _murda = false;
  bool _swara = false;
  static const _kunciDraf = 'draf-teks';

  @override
  void initState() {
    super.initState();
    SharedPreferences.getInstance().then((p) {
      final d = p.getString(_kunciDraf);
      if (d != null && mounted && _teks.text.isEmpty) setState(() => _teks.text = d);
    });
    _teks.addListener(_simpan);
  }

  @override
  void dispose() {
    _teks.dispose();
    _latin.dispose();
    super.dispose();
  }

  Future<void> _simpan() async {
    final p = await SharedPreferences.getInstance();
    await p.setString(_kunciDraf, _teks.text);
  }

  void _sisip(String s) {
    final v = _teks.value;
    final sel = v.selection;
    final a = sel.isValid ? sel.start : v.text.length;
    final b = sel.isValid ? sel.end : v.text.length;
    final baru = v.text.replaceRange(a, b, s);
    _teks.value = TextEditingValue(text: baru, selection: TextSelection.collapsed(offset: a + s.length));
  }

  void _hapus() {
    final v = _teks.value;
    final sel = v.selection;
    var a = sel.isValid ? sel.start : v.text.length;
    final b = sel.isValid ? sel.end : v.text.length;
    if (a == b) {
      if (a == 0) return;
      // hapus satu titik kode (bukan satu unit UTF-16)
      final runes = v.text.substring(0, a).runes.toList();
      runes.removeLast();
      final depan = String.fromCharCodes(runes);
      _teks.value = TextEditingValue(
        text: depan + v.text.substring(b),
        selection: TextSelection.collapsed(offset: depan.length),
      );
      return;
    }
    _teks.value = TextEditingValue(
      text: v.text.replaceRange(a, b, ''),
      selection: TextSelection.collapsed(offset: a),
    );
  }

  void _tekan(Tombol t) {
    if (_pasangan && t.jenis == 'c') {
      _sisip(pangkon + t.nilai);
      setState(() => _pasangan = false);
      return;
    }
    _sisip(t.nilai);
  }

  void _pesan(String s) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(s), duration: const Duration(seconds: 2)));
  }

  Future<void> _salin() async {
    if (_teks.text.isEmpty) {
      _pesan('Belum ada teks untuk disalin.');
      return;
    }
    await Clipboard.setData(ClipboardData(text: _teks.text));
    if (mounted) _pesan('Tersalin ke papan klip.');
  }

  void _alihkan() {
    final t = _latin.text;
    if (t.trim().isEmpty) return;
    final hasil = keAksara(t, murda: _murda, swara: _swara);
    final depan = _teks.text;
    _sisip((depan.isNotEmpty && !depan.endsWith(' ') && !depan.endsWith('\n') ? ' ' : '') + hasil);
  }

  @override
  Widget build(BuildContext context) {
    final kel = kelompokTombol[_tab];
    return Scaffold(
      appBar: AppBar(
        backgroundColor: _coklat,
        foregroundColor: const Color(0xFFFFF3D6),
        title: const Row(children: [
          Text('ꦲ', style: TextStyle(fontFamily: 'AksaraJawa', fontSize: 26, color: Color(0xFFE8C168))),
          SizedBox(width: 10),
          Text('Keyboard Aksara Jawa', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
        ]),
        actions: [
          IconButton(
            tooltip: 'Tentang',
            icon: const Icon(Icons.info_outline),
            onPressed: () => showAboutDialog(
              context: context,
              applicationName: 'Keyboard Aksara Jawa',
              applicationVersion: '1.0.0',
              applicationLegalese: 'Oleh Alih Aksara Jawa. Font Noto Sans Javanese (SIL OFL 1.1).',
              children: const [
                SizedBox(height: 12),
                Text('Ketuk tombol untuk menyusun teks Aksara Jawa (Unicode U+A980–U+A9DF), lalu salin. Aplikasi bekerja offline dan tidak mengumpulkan data.'),
              ],
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(12),
          children: [
            TextField(
              controller: _teks,
              minLines: 3,
              maxLines: 6,
              style: _fontJawa.copyWith(fontSize: 26, height: 1.8),
              decoration: InputDecoration(
                hintText: 'Ketuk tombol di bawah…',
                hintStyle: _fontJawa.copyWith(fontSize: 22, color: _coklat2.withValues(alpha: 0.5)),
                filled: true,
                fillColor: _kartu,
                enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: _garis, width: 2)),
                focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: _emas, width: 2)),
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(46)),
                onPressed: _salin,
                child: const Text('Salin', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
              ),
            ),
            const SizedBox(height: 6),
            Row(children: [
              Expanded(flex: 2, child: OutlinedButton(style: _kecil, onPressed: _hapus, child: const Icon(Icons.backspace_outlined, size: 20, semanticLabel: 'Hapus'))),
              const SizedBox(width: 6),
              Expanded(flex: 3, child: OutlinedButton(style: _kecil, onPressed: () => _sisip(' '), child: const Text('Spasi'))),
              const SizedBox(width: 6),
              Expanded(flex: 2, child: OutlinedButton(style: _kecil, onPressed: () => _sisip('\n'), child: const Icon(Icons.keyboard_return, size: 20, semanticLabel: 'Baris baru'))),
              const SizedBox(width: 6),
              Expanded(flex: 4, child: TextButton(style: _kecil, onPressed: () => _teks.clear(), child: const Text('Bersihkan'))),
            ]),
            const SizedBox(height: 4),
            Row(children: [
              FilterChip(
                label: Text('Pasangan: ${_pasangan ? 'aktif' : 'mati'}', style: TextStyle(color: _pasangan ? const Color(0xFFFFF3D6) : _coklat)),
                selected: _pasangan,
                onSelected: (v) => setState(() => _pasangan = v),
              ),
            ]),
            const SizedBox(height: 8),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(children: [
                for (var i = 0; i < kelompokTombol.length; i++)
                  Padding(
                    padding: const EdgeInsets.only(right: 6),
                    child: ChoiceChip(
                      label: Text(kelompokTombol[i].nama, style: TextStyle(color: i == _tab ? const Color(0xFFFFF3D6) : _coklat)),
                      selected: i == _tab,
                      onSelected: (_) => setState(() => _tab = i),
                    ),
                  ),
              ]),
            ),
            const SizedBox(height: 8),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: kel.kolom,
              mainAxisSpacing: 6,
              crossAxisSpacing: 6,
              childAspectRatio: kel.kolom >= 5 ? 0.82 : 0.78,
              children: [for (final t in kel.tombol) _KunciTombol(tombol: t, onTap: () => _tekan(t))],
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(border: Border.all(color: _garis), borderRadius: BorderRadius.circular(12)),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text('Atau ketik Latin lalu alihkan', style: TextStyle(fontWeight: FontWeight.w600, color: _coklat)),
                const SizedBox(height: 6),
                Row(children: [
                  Expanded(
                    child: TextField(
                      controller: _latin,
                      decoration: const InputDecoration(hintText: 'mis. matur nuwun', isDense: true, border: OutlineInputBorder()),
                      onSubmitted: (_) => _alihkan(),
                    ),
                  ),
                  const SizedBox(width: 8),
                  FilledButton.tonal(onPressed: _alihkan, child: const Text('Alihkan')),
                ]),
                Wrap(spacing: 12, children: [
                  Row(mainAxisSize: MainAxisSize.min, children: [
                    Checkbox(value: _murda, onChanged: (v) => setState(() => _murda = v ?? false)),
                    const Text('murda untuk huruf kapital'),
                  ]),
                  Row(mainAxisSize: MainAxisSize.min, children: [
                    Checkbox(value: _swara, onChanged: (v) => setState(() => _swara = v ?? false)),
                    const Text('swara untuk vokal awal'),
                  ]),
                ]),
                const Text('Huruf e dibaca pepet; tulis é atau è untuk taling.', style: TextStyle(fontSize: 12, color: _coklat2)),
              ]),
            ),
            const SizedBox(height: 10),
            const Text(
              'Hasil berupa teks Unicode (U+A980–U+A9DF). Jika aksara tampil sebagai kotak di aplikasi tujuan, pasang font Aksara Jawa di perangkat itu. Periksa kembali hasil sebelum dipakai.',
              style: TextStyle(fontSize: 11.5, color: _coklat2),
            ),
          ],
        ),
      ),
    );
  }
}

class _KunciTombol extends StatelessWidget {
  const _KunciTombol({required this.tombol, required this.onTap});
  final Tombol tombol;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final glyph = tombol.jenis == 's' ? '\u25CC${tombol.nilai}' : tombol.nilai;
    return Material(
      color: _kartu,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10), side: const BorderSide(color: _garis)),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: onTap,
        child: Semantics(
          button: true,
          label: tombol.label,
          excludeSemantics: true,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 4),
            child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              Expanded(child: FittedBox(fit: BoxFit.scaleDown, child: Padding(padding: const EdgeInsets.symmetric(vertical: 6), child: Text(glyph, style: _fontJawa.copyWith(fontSize: tombol.jenis == 'c' ? 28 : 26, height: 1.5), textAlign: TextAlign.center)))),
              Text(tombol.label, style: const TextStyle(fontSize: 10.5, color: _coklat2, height: 1.1), textAlign: TextAlign.center, maxLines: 2, overflow: TextOverflow.ellipsis),
            ]),
          ),
        ),
      ),
    );
  }
}
