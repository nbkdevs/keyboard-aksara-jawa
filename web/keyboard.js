(function () {
  'use strict';
  var K = self.AksaraKeys;
  var $ = function (id) { return document.getElementById(id); };
  var area = $('teks'), info = $('info'), grid = $('grid'), tabsEl = $('tabs'), pasBtn = $('pasangan');
  var pasangan = false, infoTimer = null, current = 0;
  var DRAFT = 'draf-teks';

  function say(msg) {
    info.textContent = msg;
    clearTimeout(infoTimer);
    infoTimer = setTimeout(function () { info.textContent = ''; }, 2200);
  }
  function save() { try { localStorage.setItem(DRAFT, area.value); } catch (e) { /* abaikan */ } }

  function insert(text) {
    var s = area.selectionStart, e = area.selectionEnd;
    if (typeof s !== 'number') { s = e = area.value.length; }
    area.value = area.value.slice(0, s) + text + area.value.slice(e);
    var pos = s + text.length;
    area.focus();
    area.setSelectionRange(pos, pos);
    save();
  }
  function backspace() {
    var s = area.selectionStart, e = area.selectionEnd;
    if (s === e) { if (s === 0) return; s = s - 1; }
    area.value = area.value.slice(0, s) + area.value.slice(e);
    area.focus();
    area.setSelectionRange(s, s);
    save();
  }
  function setPasangan(on) {
    pasangan = on;
    pasBtn.setAttribute('aria-pressed', String(on));
    pasBtn.textContent = 'Pasangan: ' + (on ? 'aktif' : 'mati');
  }

  function press(key) {
    if (pasangan && key.t === 'c') {
      insert(K.PANGKON + key.v);
      setPasangan(false);
      return;
    }
    insert(key.v);
  }

  function render() {
    var tab = K.TABS[current];
    grid.style.gridTemplateColumns = 'repeat(' + tab.cols + ', 1fr)';
    grid.textContent = '';
    tab.keys.forEach(function (key) {
      var b = document.createElement('button');
      b.type = 'button';
      b.className = 'key ' + key.t;
      var cp = Array.from(key.v).map(function (c) { return 'U+' + c.codePointAt(0).toString(16).toUpperCase(); }).join(' ');
      b.title = key.l + ' (' + cp + ')';
      b.setAttribute('aria-label', key.l);
      var g = document.createElement('span'); g.className = 'g';
      g.textContent = key.t === 's' ? '\u25CC' + key.v : key.v;
      var l = document.createElement('span'); l.className = 'l'; l.textContent = key.l;
      b.appendChild(g); b.appendChild(l);
      b.addEventListener('click', function () { press(key); });
      grid.appendChild(b);
    });
    Array.prototype.forEach.call(tabsEl.children, function (t, i) {
      t.setAttribute('aria-selected', String(i === current));
    });
  }

  K.TABS.forEach(function (tab, i) {
    var t = document.createElement('button');
    t.type = 'button'; t.className = 'tab'; t.setAttribute('role', 'tab');
    t.textContent = tab.nama;
    t.addEventListener('click', function () { current = i; render(); });
    tabsEl.appendChild(t);
  });

  function copy() {
    var text = area.value;
    if (!text) { say('Belum ada teks untuk disalin.'); return; }
    var done = function () { say('Tersalin ke papan klip.'); };
    var fallback = function () {
      area.focus(); area.select();
      try { document.execCommand('copy') ? done() : say('Gagal menyalin. Salin manual (Ctrl+C).'); }
      catch (e) { say('Gagal menyalin. Salin manual (Ctrl+C).'); }
    };
    if (navigator.clipboard && navigator.clipboard.writeText) navigator.clipboard.writeText(text).then(done, fallback);
    else fallback();
  }

  $('salin').addEventListener('click', copy);
  $('hapus').addEventListener('click', backspace);
  $('spasi').addEventListener('click', function () { insert(' '); });
  $('baris').addEventListener('click', function () { insert('\n'); });
  $('bersih').addEventListener('click', function () { area.value = ''; save(); area.focus(); say('Teks dibersihkan.'); });
  pasBtn.addEventListener('click', function () { setPasangan(!pasangan); });
  area.addEventListener('input', save);

  try { area.value = localStorage.getItem(DRAFT) || ''; } catch (e) { /* abaikan */ }
  render();
})();
