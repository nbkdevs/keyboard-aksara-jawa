// Alih aksara Latin -> Aksara Jawa (Unicode U+A980-U+A9DF), port Dart dari pustaka
// alih-aksara-jawa milik Alih Aksara Jawa (aturan yang sama dengan aplikasi Android).

const String _pangkon = '\u{A9C0}';
const String _cecak = '\u{A981}';
const String _layar = '\u{A982}';
const String _wignyan = '\u{A983}';
const String _pengkal = '\u{A9BE}';
const String _cakra = '\u{A9BF}';
const String _keret = '\u{A9BD}';
const String _rekan = '\u{A9B3}';

const Map<String, String> _cons = {
  'h': '\u{A9B2}', 'n': '\u{A9A4}', 'c': '\u{A995}', 'r': '\u{A9AB}', 'k': '\u{A98F}',
  'd': '\u{A9A2}', 't': '\u{A9A0}', 's': '\u{A9B1}', 'w': '\u{A9AE}', 'l': '\u{A9AD}',
  'p': '\u{A9A5}', 'dh': '\u{A99D}', 'j': '\u{A997}', 'y': '\u{A9AA}', 'ny': '\u{A99A}',
  'm': '\u{A9A9}', 'g': '\u{A992}', 'b': '\u{A9A7}', 'th': '\u{A99B}', 'ng': '\u{A994}',
};
const Map<String, String> _murda = {
  'n': '\u{A99F}', 'k': '\u{A991}', 't': '\u{A9A1}', 's': '\u{A9AF}',
  'p': '\u{A9A6}', 'g': '\u{A993}', 'b': '\u{A9A8}', 'ny': '\u{A998}',
};
const Map<String, String> _rekanMap = {
  'kh': 'k', 'f': 'p', 'z': 'j', 'v': 'w', 'sy': 's', 'dz': 'd', 'gh': 'g',
};
const Map<String, String> _vokal = {
  'a': '', 'i': '\u{A9B6}', 'u': '\u{A9B8}', 'é': '\u{A9BA}', 'è': '\u{A9BA}',
  'o': '\u{A9BA}\u{A9B4}', 'e': '\u{A9BC}', 'ê': '\u{A9BC}',
};
const Map<String, String> _swara = {
  'a': '\u{A984}', 'i': '\u{A986}', 'u': '\u{A988}', 'é': '\u{A98C}', 'è': '\u{A98C}', 'o': '\u{A98E}',
};
const List<String> _digraf = ['ng', 'ny', 'dh', 'th', 'kh', 'sy', 'dz', 'gh'];
const String _vokalHuruf = 'aiueoéèê';

class _Tok {
  _Tok(this.t, this.s, {this.cap = false});
  final String t; // c, v, o
  final String s;
  final bool cap;
}

List<_Tok> _tokenisasi(String kata) {
  final out = <_Tok>[];
  final runes = kata.runes.map(String.fromCharCode).toList();
  var i = 0;
  while (i < runes.length) {
    final ch = runes[i];
    final low = ch.toLowerCase();
    final two = i + 1 < runes.length ? (ch + runes[i + 1]).toLowerCase() : '';
    if (two.isNotEmpty && _digraf.contains(two)) {
      out.add(_Tok('c', two, cap: ch != low));
      i += 2;
      continue;
    }
    if (_vokalHuruf.contains(low)) {
      out.add(_Tok('v', low));
      i++;
      continue;
    }
    if (_cons.containsKey(low) || _rekanMap.containsKey(low)) {
      out.add(_Tok('c', low, cap: ch != low));
      i++;
      continue;
    }
    out.add(_Tok('o', ch));
    i++;
  }
  return out;
}

String _huruf(_Tok tk, bool murda) {
  final s = tk.s;
  if (_rekanMap.containsKey(s)) return _cons[_rekanMap[s]]! + _rekan;
  if (murda && tk.cap && _murda.containsKey(s)) return _murda[s]!;
  return _cons[s]!;
}

String _lain(String ch) {
  final c = ch.codeUnitAt(0);
  if (ch.length == 1 && c >= 48 && c <= 57) return String.fromCharCode(0xA9D0 + c - 48);
  if (ch == ',') return '\u{A9C8}';
  if (ch == '.') return '\u{A9C9}';
  return ch;
}

String _kata(String kata, bool murda, bool swara) {
  final toks = _tokenisasi(kata);
  final out = StringBuffer();
  var prevVokal = false;
  for (var i = 0; i < toks.length; i++) {
    final tk = toks[i];
    if (tk.t == 'o') {
      out.write(_lain(tk.s));
      prevVokal = false;
      continue;
    }
    if (tk.t == 'v') {
      if (swara && i == 0 && _swara.containsKey(tk.s)) {
        out.write(_swara[tk.s]);
      } else {
        out.write(_cons['h']! + _vokal[tk.s]!);
      }
      prevVokal = true;
      continue;
    }
    final nx = i + 1 < toks.length ? toks[i + 1] : null;
    final nx2 = i + 2 < toks.length ? toks[i + 2] : null;
    if (nx != null && nx.t == 'v') {
      out.write(_huruf(tk, murda) + _vokal[nx.s]!);
      i++;
      prevVokal = true;
      continue;
    }
    if (nx != null && nx.t == 'c' && nx2 != null && nx2.t == 'v' && tk.s != 'r' && tk.s != 'y') {
      if (nx.s == 'y' && tk.s != 'ng') {
        out.write(_huruf(tk, murda) + _pengkal + _vokal[nx2.s]!);
        i += 2;
        prevVokal = true;
        continue;
      }
      if (nx.s == 'r' && tk.s != 'ng') {
        if (nx2.s == 'e' || nx2.s == 'ê') {
          out.write(_huruf(tk, murda) + _keret);
        } else {
          out.write(_huruf(tk, murda) + _cakra + _vokal[nx2.s]!);
        }
        i += 2;
        prevVokal = true;
        continue;
      }
    }
    if (prevVokal && tk.s == 'ng') {
      out.write(_cecak);
    } else if (prevVokal && tk.s == 'r') {
      out.write(_layar);
    } else if (prevVokal && tk.s == 'h') {
      out.write(_wignyan);
    } else {
      out.write(_huruf(tk, murda) + _pangkon);
    }
    prevVokal = false;
  }
  return out.toString();
}

/// Mengalihkan teks Latin [teks] ke Aksara Jawa.
///
/// - [murda]: huruf kapital N, K, T, S, P, G, B (dan NY) memakai aksara murda.
/// - [swara]: vokal di awal kata memakai aksara swara.
///
/// Huruf **e** tanpa tanda dibaca pepet; tulis **é** atau **è** untuk taling.
/// Hasil adalah saran alih aksara; periksa kembali untuk keperluan penting.
String keAksara(String teks, {bool murda = false, bool swara = false}) {
  final re = RegExp(r'[^\s]+');
  return teks.replaceAllMapped(re, (m) {
    final w = m[0]!;
    final mm = RegExp(r'^([^A-Za-zÀ-ÿ0-9]*)(.*?)([^A-Za-zÀ-ÿ0-9]*)$', dotAll: true).firstMatch(w)!;
    String peta(String s) => s.runes.map((r) => _lain(String.fromCharCode(r))).join();
    return peta(mm[1]!) + _kata(mm[2]!, murda, swara) + peta(mm[3]!);
  });
}
