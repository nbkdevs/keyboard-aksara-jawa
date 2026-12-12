// Data tombol papan tombol Aksara Jawa (Unicode U+A980–U+A9DF).
// Setiap tombol: v = teks yang disisipkan (urutan titik kode), l = label Latin, t = jenis.
(function (root) {
  'use strict';
  var C = String.fromCodePoint;
  function k(v, l, t) { return { v: v, l: l, t: t || 'k' }; }
  var REKAN = '\uA9B3';

  var TABS = [
    {
      id: 'aksara', nama: 'Aksara', cols: 5,
      keys: [
        k('\uA9B2', 'ha', 'c'), k('\uA9A4', 'na', 'c'), k('\uA995', 'ca', 'c'), k('\uA9AB', 'ra', 'c'), k('\uA98F', 'ka', 'c'),
        k('\uA9A2', 'da', 'c'), k('\uA9A0', 'ta', 'c'), k('\uA9B1', 'sa', 'c'), k('\uA9AE', 'wa', 'c'), k('\uA9AD', 'la', 'c'),
        k('\uA9A5', 'pa', 'c'), k('\uA99D', 'dha', 'c'), k('\uA997', 'ja', 'c'), k('\uA9AA', 'ya', 'c'), k('\uA99A', 'nya', 'c'),
        k('\uA9A9', 'ma', 'c'), k('\uA992', 'ga', 'c'), k('\uA9A7', 'ba', 'c'), k('\uA99B', 'tha', 'c'), k('\uA994', 'nga', 'c')
      ]
    },
    {
      id: 'murda', nama: 'Murda & Rekan', cols: 5,
      keys: [
        k('\uA99F', 'Na', 'c'), k('\uA991', 'Ka', 'c'), k('\uA9A1', 'Ta', 'c'), k('\uA9AF', 'Sa', 'c'), k('\uA9A6', 'Pa', 'c'),
        k('\uA993', 'Ga', 'c'), k('\uA9A8', 'Ba', 'c'), k('\uA998', 'Nya', 'c'), k('\uA99C', 'Tha mahaprana', 'c'), k('\uA99E', 'Dda mahaprana', 'c'),
        k('\uA9A3', 'Dha mahaprana', 'c'), k('\uA9B0', 'Sa mahaprana', 'c'), k('\uA999', 'Ja mahaprana', 'c'), k('\uA990', 'Ka sasak', 'c'), k('\uA9AC', 'Ra agung', 'c'),
        k('\uA98F' + REKAN, 'kha', 'c'), k('\uA992' + REKAN, 'gha', 'c'), k('\uA9A5' + REKAN, 'fa', 'c'), k('\uA997' + REKAN, 'za', 'c'), k('\uA9A2' + REKAN, 'dza', 'c'),
        k('\uA9B1' + REKAN, 'sya', 'c'), k('\uA9AE' + REKAN, 'va', 'c')
      ]
    },
    {
      id: 'swara', nama: 'Swara', cols: 4,
      keys: [
        k('\uA984', 'a'), k('\uA986', 'i'), k('\uA988', 'u'), k('\uA98C', 'é'),
        k('\uA98E', 'o'), k('\uA985', 'i kawi'), k('\uA987', 'ī'), k('\uA98D', 'ai'),
        k('\uA989', 'pa cerek'), k('\uA98A', 'nga lelet'), k('\uA98B', 'nga lelet raswadi')
      ]
    },
    {
      id: 'sandhangan', nama: 'Sandhangan', cols: 4,
      keys: [
        k('\uA9B6', 'wulu (i)', 's'), k('\uA9B8', 'suku (u)', 's'), k('\uA9BC', 'pepet (ê)', 's'), k('\uA9BA', 'taling (é)', 's'),
        k('\uA9BA\uA9B4', 'taling tarung (o)', 's'), k('\uA9B4', 'tarung (â)', 's'), k('\uA981', 'cecak (ng)', 's'), k('\uA982', 'layar (r)', 's'),
        k('\uA983', 'wignyan (h)', 's'), k('\uA980', 'panyangga', 's'), k('\uA9BF', 'cakra (ra)', 's'), k('\uA9BD', 'keret (re)', 's'),
        k('\uA9BE', 'pengkal (ya)', 's'), k('\uA9B7', 'wulu melik', 's'), k('\uA9B9', 'suku mendut', 's'), k('\uA9B5', 'tolong', 's'),
        k('\uA9BB', 'dirga mure', 's'), k('\uA9B3', 'cecak telu', 's'), k('\uA9C0', 'pangkon', 's')
      ]
    },
    {
      id: 'angka', nama: 'Angka & Tanda', cols: 5,
      keys: [
        k('\uA9D0', '0'), k('\uA9D1', '1'), k('\uA9D2', '2'), k('\uA9D3', '3'), k('\uA9D4', '4'),
        k('\uA9D5', '5'), k('\uA9D6', '6'), k('\uA9D7', '7'), k('\uA9D8', '8'), k('\uA9D9', '9'),
        k('\uA9C8', 'pada lingsa', 'p'), k('\uA9C9', 'pada lungsi', 'p'), k('\uA9CB', 'adeg-adeg', 'p'), k('\uA9CA', 'pada adeg', 'p'), k('\uA9CF', 'pangrangkep', 'p'),
        k('\uA9C1', 'rerenggan kiri', 'p'), k('\uA9C2', 'rerenggan kanan', 'p'), k('\uA9C3', 'pada andap', 'p'), k('\uA9C4', 'pada madya', 'p'), k('\uA9C5', 'pada luhur', 'p'),
        k('\uA9C6', 'pada windu', 'p'), k('\uA9C7', 'pada pangkat', 'p'), k('\uA9CC', 'pada piseleh', 'p'), k('\uA9CD', 'piseleh terbalik', 'p'), k('\uA9DE', 'pada tirta tumetes', 'p'),
        k('\uA9DF', 'pada isen-isen', 'p')
      ]
    }
  ];

  var API = { TABS: TABS, PANGKON: '\uA9C0', REKAN: REKAN, RANGE: [0xA980, 0xA9DF] };
  if (typeof module !== 'undefined' && module.exports) module.exports = API;
  else root.AksaraKeys = API;
})(typeof self !== 'undefined' ? self : this);
