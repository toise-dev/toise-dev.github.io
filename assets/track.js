(function () {
  'use strict';

  function closest(el, sel) {
    while (el && el !== document) {
      if (el.matches && el.matches(sel)) return el;
      el = el.parentNode;
    }
    return null;
  }

  function slug(text, max) {
    var s = (text || '').toLowerCase().replace(/[^a-z0-9]+/g, '-').replace(/^-+|-+$/g, '');
    return s.slice(0, max);
  }

  function title(el) {
    var t = (el.textContent || el.getAttribute('aria-label') || '').replace(/\s+/g, ' ').replace(/^\s+|\s+$/g, '');
    return t.slice(0, 80);
  }

  function send(path, t) {
    if (!window.goatcounter || typeof window.goatcounter.count !== 'function') return;
    try {
      window.goatcounter.count({ path: path, title: t, event: true });
    } catch (e) {}
  }

  function handleClick(e) {
    var el = e.target && e.target.nodeType === 1 ? e.target : null;
    if (!el) return;

    if (closest(el, '[data-goatcounter-click]')) return;

    var a = closest(el, 'a[href]');
    if (a) {
      var href = a.getAttribute('href');
      var path, hash;
      if (a.hostname && a.hostname !== location.hostname) {
        path = 'out-' + a.hostname + a.pathname.replace(/\/+$/, '');
      } else if (href.charAt(0) === '#' || (a.pathname === location.pathname && a.hash)) {
        hash = a.hash || href;
        path = 'anchor-' + hash.replace(/^#/, '');
      } else {
        path = 'nav-' + a.pathname;
      }
      send(path, title(a));
      return;
    }

    var btn = closest(el, 'button');
    if (btn) {
      var s = slug(btn.textContent.replace(/\s+/g, '') ? btn.textContent : btn.getAttribute('aria-label'), 60);
      if (s) send('button-' + s, title(btn));
    }
  }

  function handleToggle(e) {
    var el = e.target;
    if (!el || el.tagName !== 'DETAILS' || !el.open) return;
    var sum = el.querySelector('summary');
    var s = slug(sum ? sum.textContent : el.textContent, 60);
    if (s) send('open-' + s, title(sum || el));
  }

  document.addEventListener('click', handleClick, true);
  document.addEventListener('toggle', handleToggle, true);
})();