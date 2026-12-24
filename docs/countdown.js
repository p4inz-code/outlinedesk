/* Home page countdown to the official release. No network, nothing stored. Without scripts the date still shows. */
(function () {
  'use strict';
  var box = document.getElementById('count');
  if (!box) return;
  var at = Date.parse(box.getAttribute('data-at'));
  var grid = box.querySelector('.count-grid'), lab = box.querySelector('.count-lab');
  var parts = ['d', 'h', 'm', 's'].map(function (k) { return box.querySelector('[data-unit="' + k + '"]'); });
  var timer = 0;
  function tick() {
    var left = Math.floor((at - Date.now()) / 1000);
    if (!(left > 0)) {
      grid.hidden = true; lab.textContent = '1 January 2027 is here. Download Outlinedesk.';
      if (timer) clearInterval(timer);
      return false;
    }
    var v = [Math.floor(left / 86400), Math.floor(left / 3600) % 24, Math.floor(left / 60) % 60, left % 60];
    parts.forEach(function (el, i) { el.textContent = (i && v[i] < 10 ? '0' : '') + v[i]; });
    grid.hidden = false;
    return true;
  }
  if (tick()) timer = setInterval(tick, 1000);
}());
