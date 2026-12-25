'use strict';
/* Every link and picture inside this repository must exist, and the README must name the version the change log lists first. */
const fs = require('fs'), path = require('path');
const root = path.resolve(__dirname, '../..'), bad = [], files = [];
(function walk(dir) {
  for (const e of fs.readdirSync(dir, { withFileTypes: true })) {
    if (e.name === '.git') continue;
    const p = path.join(dir, e.name);
    if (e.isDirectory()) walk(p); else if (/\.(md|html)$/.test(e.name)) files.push(p);
  }
})(root);
let links = 0;
for (const f of files) {
  const text = fs.readFileSync(f, 'utf8').replace(/```[\s\S]*?```|`[^`\n]*`|<!--[\s\S]*?-->/g, '');
  const found = f.endsWith('.md') ? [...text.matchAll(/\]\(([^)\s]+)\)/g), ...text.matchAll(/(?:href|src)="([^"]+)"/g)] : [...text.matchAll(/(?:href|src)="([^"]+)"/g)];
  for (const [, raw] of found) {
    if (/^(https?:|mailto:|data:|#)/.test(raw) || raw.startsWith('../../releases')) continue;
    let rel = decodeURIComponent(raw.split(/[?#]/)[0]);
    if (!rel) continue;
    const site = path.join(root, 'docs');
    const to = rel.startsWith('/outlinedesk/') ? path.join(site, rel.slice('/outlinedesk/'.length)) : rel.startsWith('/') ? path.join(root, rel) : path.resolve(path.dirname(f), rel);
    links++;
    if (!fs.existsSync(to)) bad.push(path.relative(root, f) + ' links to ' + raw + ', which is not there');
  }
}
const version = (/^## \[?(\d+\.\d+\.\d+)/m.exec(fs.readFileSync(path.join(root, 'CHANGELOG.md'), 'utf8')) || [])[1];
if (!version || !fs.readFileSync(path.join(root, 'README.md'), 'utf8').includes('Outlinedesk-Setup-' + version + '.exe')) bad.push('README.md does not name version ' + version + ', the newest one in CHANGELOG.md');
console.log(files.length + ' pages, ' + links + ' links, version ' + version);
if (bad.length) { console.error(bad.join('\n')); process.exit(1); }
