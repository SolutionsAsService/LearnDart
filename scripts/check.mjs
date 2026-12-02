// node scripts/check.mjs    deploy files, pages, internal links, palette, figures, examples. Exits 1 on any failure. Run after `node _src/build.mjs`.
import fs from 'node:fs'; import path from 'node:path';
const root = path.resolve(path.dirname(new URL(import.meta.url).pathname), '..'); const rd = p => fs.readFileSync(path.join(root, p), 'utf8'); const ex = p => fs.existsSync(path.join(root, p));
let fails = 0; const ok = (c, m) => { if (!c) { fails++; console.log('FAIL', m); } else if (process.argv.includes('-v')) console.log('ok  ', m); };
const j = p => JSON.parse(rd(p));
// deploy files
const v = j('vercel.json'), vi = j('site/vercel.json'), f = j('fluid.json');
ok(v.framework === null && v.installCommand === '' && v.buildCommand === '' && v.outputDirectory === 'site' && v.cleanUrls === true && v.fluid === true, 'root vercel.json');
ok(vi.framework === null && vi.outputDirectory === '.' && vi.cleanUrls === true && vi.fluid === true, 'site/vercel.json');
ok(f.project === 'learndart' && f.static_dir === 'site' && JSON.stringify(f.routes) === JSON.stringify([{ pattern: '/', target: 'static' }]) && Object.keys(f).length === 3, 'fluid.json: exact shape');
ok(/url=site\//.test(rd('index.html')), 'root index.html redirects to site/');
ok(rd('.vercelignore').split('\n').filter(Boolean).every(l => l.startsWith('/')), '.vercelignore anchored at the root');
// pages
const tracks = j('content/tracks.json'); const outputs = j('data/outputs.json');
const pages = []; const walk = d => { for (const e of fs.readdirSync(path.join(root, d), { withFileTypes: true })) e.isDirectory() ? walk(path.join(d, e.name)) : e.name.endsWith('.html') && pages.push(path.join(d, e.name)); }; walk('site');
for (const t of tracks) { ok(ex(`site/${t.id}/index.html`), `track page ${t.id}`); for (const s of t.lessons) { ok(ex(`site/${t.id}/${s}.html`), `lesson ${t.id}/${s}`); ok(ex(`content/${t.id}/${s}.md`), `content ${t.id}/${s}`); } }
// internal links and ids
const known = new Set(pages.map(p => '/' + p.replace(/^site\//, '').replace(/index\.html$/, '').replace(/\.html$/, '')).map(u => u.length > 1 && !u.endsWith('/') ? u : u));
let linkFails = 0;
for (const p of pages) { const h = rd(p).replace(/<script[\s\S]*?<\/script>|<style[\s\S]*?<\/style>/g, ''); const pageUrl = '/' + p.replace(/^site\//, '').replace(/index\.html$/, '').replace(/\.html$/, ''); const ids = new Set([...h.matchAll(/ id="([^"]+)"/g)].map(m => m[1]));
  for (const m of h.matchAll(/href="([^"#?][^"]*|#[^"]+)"/g)) { const href = m[1]; if (/^(https?:|mailto:)/.test(href)) continue;
    if (href.startsWith('#')) { if (!ids.has(href.slice(1))) { linkFails++; console.log('  dead anchor', p, href); } continue; }
    let [u, hash] = href.split('#'); if (u && !u.startsWith('/')) u = new URL(u, 'http://x' + pageUrl).pathname; if (!(known.has(u) || known.has(u.replace(/\/$/, '')) || ex('site' + u) || /\.(svg|png|xml|txt|json)$/.test(u) && ex('site' + u))) { linkFails++; console.log('  dead link', p, href); }
    if (hash && known.has(u)) { const tp = u === '/' ? 'site/index.html' : ex('site' + u + '.html') ? 'site' + u + '.html' : 'site' + u + 'index.html'; if (ex(tp) && !new RegExp(` id="${hash}"`).test(rd(tp))) { linkFails++; console.log('  dead target anchor', p, href); } } } }
ok(linkFails === 0, `internal links and anchors (${pages.length} pages)`);
// each page: one h1, canonical, og:image absolute on the shadw.app address, lang
for (const p of pages) { const h = rd(p); const n = (h.match(/<h1[ >]/g) || []).length; ok(n === 1, `${p}: one h1 (${n})`); ok(/<html lang="en"/.test(h) && /rel="canonical" href="https:\/\/learndart\.shadw\.app\//.test(h) && /property="og:image" content="https:\/\/learndart\.shadw\.app\/og\.jpg"/.test(h), `${p}: lang, canonical, absolute og:image`); }
ok(ex('site/og.jpg'), 'og.jpg present');
// examples: every example is used by a lesson, ran, and exit 0 unless the lesson says otherwise
const used = new Set(); for (const t of tracks) for (const s of t.lessons) if (ex(`content/${t.id}/${s}.md`)) for (const m of rd(`content/${t.id}/${s}.md`).matchAll(/^::example ([\w\/-]+)$/gm)) used.add(m[1]);
for (const id of used) { ok(ex(`examples/${id}.dart`), `example file ${id}`); ok(!!outputs.examples[id], `recorded output ${id}`); }
for (const [id, o] of Object.entries(outputs.examples)) ok(ex(`examples/${id}.dart`), `output has a file: ${id}`);
const nonzero = Object.entries(outputs.examples).filter(([, o]) => o.exit !== 0).map(([id]) => id); ok(nonzero.length === 0, `every example exits 0 (${nonzero.join(', ') || 'none'})`);
const unusedEx = Object.keys(outputs.examples).filter(id => !used.has(id)); ok(unusedEx.length === 0, `every example is used by a lesson (${unusedEx.length} unused: ${unusedEx.slice(0, 4).join(', ')})`);
// palette
const pal = j('_src/lib/palette.json'); const hx = h => [1, 3, 5].map(i => parseInt(h.slice(i, i + 2), 16) / 255);
const lin = c => c <= 0.04045 ? c / 12.92 : ((c + 0.055) / 1.055) ** 2.4; const lum = c => { const [r, g, b] = c.map(lin); return 0.2126 * r + 0.7152 * g + 0.0722 * b; }; const cr = (a, b) => { let x = lum(a), y = lum(b); if (x < y) [x, y] = [y, x]; return (x + 0.05) / (y + 0.05); };
const lab = c => { const [r, g, b] = c.map(lin); const X = (0.4124 * r + 0.3576 * g + 0.1805 * b) / 0.95047, Y = 0.2126 * r + 0.7152 * g + 0.0722 * b, Z = (0.0193 * r + 0.1192 * g + 0.9505 * b) / 1.08883; const f = t => t > 0.008856 ? Math.cbrt(t) : 7.787 * t + 16 / 116; return [116 * f(Y) - 16, 500 * (f(X) - f(Y)), 200 * (f(Y) - f(Z))]; };
for (const [name, t] of Object.entries(pal.themes)) { const hs = Object.values(t.tracks).map(hx); let min = 999; for (let i = 0; i < hs.length; i++) for (let k = i + 1; k < hs.length; k++) { const a = lab(hs[i]), b = lab(hs[k]); min = Math.min(min, Math.hypot(a[0] - b[0], a[1] - b[1], a[2] - b[2])); }
  ok(min >= 30, `${name}: min pairwise dE ${min.toFixed(1)} >= 30`); const c = Math.min(...hs.map(h => Math.min(cr(h, hx(t.ground)), cr(h, hx(t.panel))))); ok(c >= 4.5, `${name}: track hues >= 4.5:1 on ground and panel (${c.toFixed(2)})`); }
// figures on the landing are the recorded values (the hero demo is order_demo and its recorded output)
const demoOut = outputs.examples['async/order_demo'].stdout.replace(/\n$/, ''); ok(rd('site/index.html').includes(demoOut.split('\n').map(l => l.replace(/&/g, '&amp;').replace(/</g, '&lt;')).join('\n')), 'landing hero output equals data/outputs.json (async/order_demo)');
ok(rd('site/index.html').includes('scheduleMicrotask') && rd('examples/async/order_demo.dart').includes('scheduleMicrotask'), 'landing hero shows the real source file');
const idx = rd('site/index.html'); for (const m of idx.matchAll(/data-ex="([^"]+)"><i[^>]*>›<\/i> ([^<]*)</g)) { const o = outputs.examples[m[1]]; const line = m[2].replace(/&amp;/g, '&').replace(/&lt;/g, '<').replace(/&gt;/g, '>').replace(/&quot;/g, '"'); ok(o && o.stdout.split('\n').map(s => s.trim()).includes(line), `landing output line is recorded: ${m[1]}`); }
const nLess = tracks.reduce((a, t) => a + t.lessons.length, 0); ok(new RegExp(`${Object.keys(outputs.examples).length} examples`).test(idx) && new RegExp(`${nLess} lessons`).test(idx), 'landing counts equal the data');
console.log(fails ? `${fails} failed` : 'all checks passed'); process.exit(fails ? 1 : 0);
