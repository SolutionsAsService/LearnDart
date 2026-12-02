// node _src/build.mjs   writes site/ (committed; the host runs no build). Reads content/, examples/, data/outputs.json, _src/lib/palette.json.
import fs from 'node:fs'; import path from 'node:path'; import { marked } from 'marked';
import { highlight } from './lib/highlight.mjs'; import { css } from './lib/css.mjs'; import { appJs } from './lib/appjs.mjs';
const root = path.resolve(path.dirname(new URL(import.meta.url).pathname), '..');
const rd = p => fs.readFileSync(path.join(root, p), 'utf8'); const exists = p => fs.existsSync(path.join(root, p));
const SITE = 'https://learndart.shadw.app';
const tracks = JSON.parse(rd('content/tracks.json')); const outputs = JSON.parse(rd('data/outputs.json')); const palette = JSON.parse(rd('_src/lib/palette.json'));
const esc = s => String(s).replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;').replace(/"/g, '&quot;');
const warn = []; const slugify = s => s.toLowerCase().replace(/<[^>]+>/g, '').replace(/[^a-z0-9]+/g, '-').replace(/^-|-$/g, '');

// ---- lessons ----
function parseLesson(track, slug) {
  const p = `content/${track}/${slug}.md`; if (!exists(p)) { warn.push(`missing lesson ${track}/${slug}`); return null; }
  const raw = rd(p); const m = raw.match(/^---\n([\s\S]*?)\n---\n/); if (!m) { warn.push(`${p}: no front matter`); return null; }
  const fm = {}; for (const line of m[1].split('\n')) { const kv = line.match(/^([a-z_]+):\s*(.*)$/); if (!kv) continue; try { fm[kv[1]] = JSON.parse(kv[2]); } catch { warn.push(`${p}: ${kv[1]} is not JSON`); } }
  for (const k of ['title', 'summary', 'level', 'minutes', 'order', 'sources']) if (fm[k] === undefined) warn.push(`${p}: missing ${k}`);
  return { ...fm, track, slug, body: raw.slice(m[0].length) };
}
const T = tracks.map((t, i) => ({ ...t, n: i + 1, items: t.lessons.map(s => parseLesson(t.id, s)).filter(Boolean) }));
const allLessons = T.flatMap(t => t.items.map((l, i) => ({ ...l, tn: t.n, tname: t.name, idx: i })));
const lessonUrl = l => `/${l.track}/${l.slug}`; const bySlug = new Map(allLessons.map(l => [l.slug, l]));

// ---- examples ----
const exIds = new Set(); const usedEx = new Set();
function exampleHtml(id) {
  const f = `examples/${id}.dart`; if (!exists(f)) { warn.push(`missing example ${id}`); return `<p class="warn">Missing example ${esc(id)}</p>`; }
  const code = rd(f).replace(/\s+$/, ''); const o = outputs.examples[id]; usedEx.add(id); if (!o) warn.push(`no recorded output for ${id}`);
  const name = id.split('/')[1] + '.dart'; const lines = code.split('\n').length;
  const stdin = exists(`examples/${id}.stdin`) ? `<div class="stdin"><span class="lab">stdin</span><pre>${esc(rd(`examples/${id}.stdin`).replace(/\n$/, ''))}</pre></div>` : '';
  const run = o ? `<div class="run"><div class="run-h"><span class="mono">$ dart run ${esc(name)}</span><span class="exit ${o.exit === 0 ? 'ok' : 'bad'}">exit ${o.exit}</span></div>${stdin}${o.stdout ? `<pre class="out" aria-label="Output">${esc(o.stdout.replace(/\n$/, ''))}</pre>` : '<p class="muted none">No output.</p>'}${o.stderr ? `<pre class="err" aria-label="Error output">${esc(o.stderr)}</pre>` : ''}</div>` : '';
  return `<figure class="ex" id="ex-${esc(id.replace('/', '-'))}"><figcaption><span class="mono">${esc(name)}</span><span class="muted">${lines} lines</span><button type="button" class="copy" data-copy>Copy</button></figcaption><pre class="code"><code>${highlight(code)}</code></pre>${run}</figure>`;
}
marked.use({ renderer: {
  code({ text, lang }) { const l = (lang || '').toLowerCase();
    if (l === 'dart') return `<figure class="ex snip"><figcaption><span class="mono">dart</span><button type="button" class="copy" data-copy>Copy</button></figcaption><pre class="code"><code>${highlight(text.replace(/\n$/, ''))}</code></pre></figure>`;
    if (['sh', 'shell', 'bash', 'console'].includes(l)) return `<figure class="ex snip sh"><figcaption><span class="mono">shell</span><button type="button" class="copy" data-copy>Copy</button></figcaption><pre class="code"><code>${esc(text.replace(/\n$/, ''))}</code></pre></figure>`;
    return `<pre class="plain"><code>${esc(text.replace(/\n$/, ''))}</code></pre>`; },
  heading({ tokens, depth }) { const t = this.parser.parseInline(tokens); const id = slugify(t); return `<h${depth} id="${id}">${t}${depth > 1 ? `<a class="anchor" href="#${id}" aria-label="Link to this section">#</a>` : ''}</h${depth}>`; },
  table({ header, rows }) { const cell = (c, tag) => `<${tag}${c.align ? ` style="text-align:${c.align}"` : ''}>${this.parser.parseInline(c.tokens)}</${tag}>`; return `<div class="tbl"><table><thead><tr>${header.map(c => cell(c, 'th')).join('')}</tr></thead><tbody>${rows.map(r => `<tr>${r.map(c => cell(c, 'td')).join('')}</tr>`).join('')}</tbody></table></div>`; }
} });
function renderBody(md) {
  let html = marked.parse(md, { async: false }); html = html.replace(/<p>::example ([\w\/-]+)<\/p>/g, (_, id) => exampleHtml(id));
  return html.replace(/<a href="(https?:)/g, '<a rel="noopener" href="$1');
}
const tocOf = html => [...html.matchAll(/<h2 id="([^"]+)">([\s\S]*?)<a class="anchor"/g)].map(m => [m[1], m[2].replace(/<[^>]+>/g, '')]);

// ---- layout ----
const NAV = [['/#tracks', 'Tracks'], ['/terms', 'Terms'], ['/search', 'Search'], ['/about', 'How it is made']];
const themeJs = `try{var t=localStorage.getItem('learndart-theme');if(!t||!/^(day|night|blueprint)$/.test(t))t=matchMedia('(prefers-color-scheme: dark)').matches?'night':'day';document.documentElement.dataset.theme=t}catch(e){}`;
function layout({ title, desc, path: p, body, main = true, extraHead = '', crumbs = null, jsonld = null }) {
  const url = SITE + p; const ttl = p === '/' ? 'LearnDart: learn Dart by running it' : `${title} · LearnDart`;
  return `<!doctype html><html lang="en" data-theme="night"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>${esc(ttl)}</title><meta name="description" content="${esc(desc)}"><link rel="canonical" href="${url}"><link rel="icon" href="/favicon.svg" type="image/svg+xml"><meta name="theme-color" content="#0E1117">
<meta property="og:title" content="${esc(ttl)}"><meta property="og:description" content="${esc(desc)}"><meta property="og:type" content="website"><meta property="og:url" content="${url}"><meta property="og:image" content="${SITE}/og.png"><meta name="twitter:card" content="summary_large_image">
<script>${themeJs}</script><style>${css(palette, T)}</style>${extraHead}${jsonld ? `<script type="application/ld+json">${JSON.stringify(jsonld)}</script>` : ''}</head><body>
<a class="skip" href="#main">Skip to content</a>
<header class="top"><div class="wrap bar"><a class="brand" href="/" aria-label="LearnDart, home"><svg viewBox="0 0 32 32" width="28" height="28" aria-hidden="true"><path d="M4 16 16 4l12 12-12 12z" fill="var(--t-start)"/><path d="M16 4l12 12H16z" fill="var(--t-apps)" opacity=".85"/></svg><span>Learn<b>Dart</b></span></a>
<nav class="nav" aria-label="Main"><details class="menu"><summary aria-label="Menu"><span>Menu</span></summary><div class="menu-list">${NAV.map(([h, l]) => `<a href="${h}">${l}</a>`).join('')}</div></details><div class="nav-wide">${NAV.map(([h, l]) => `<a href="${h}">${l}</a>`).join('')}</div></nav>
<div class="themes" role="group" aria-label="Theme">${[['day', 'Daylight'], ['night', 'Night'], ['blueprint', 'Blueprint']].map(([k, l]) => `<button type="button" data-theme-set="${k}" aria-pressed="false"><i class="sw sw-${k}" aria-hidden="true"></i><span>${l}</span></button>`).join('')}</div></div></header>
${main ? `<main id="main">${body}</main>` : body}
<footer class="foot"><div class="wrap"><p><b>LearnDart</b>: ${allLessons.length} lessons in ${T.length} tracks, ${[...Object.keys(outputs.examples)].length} examples, each run with ${esc((outputs.dart.match(/Dart SDK version: ([\d.]+)/) || [])[0] || 'the Dart SDK')}. <a href="/about">How it is made and what it leaves out</a>.</p><p class="muted">Dart is a trademark of Google LLC; this is an independent learning site, not affiliated with or endorsed by Google. Code in the lessons is MIT licensed. Facts come from dart.dev and api.dart.dev, cited on every lesson.</p></div></footer>
<script>${appJs()}</script></body></html>`;
}
const write = (p, s) => { const f = path.join(root, 'site', p); fs.mkdirSync(path.dirname(f), { recursive: true }); fs.writeFileSync(f, s); };
fs.rmSync(path.join(root, 'site'), { recursive: true, force: true });

// ---- hero figures, computed from the recorded outputs ----
function featured(t) {
  for (const l of t.items) for (const m of l.body.matchAll(/^::example ([\w\/-]+)$/gm)) { const o = outputs.examples[m[1]]; const line = o && o.stdout.split('\n').map(s => s.trim()).find(s => s && s.length <= 34); if (line) return { id: m[1], line }; }
  return null;
}
const nEx = Object.keys(outputs.examples).length;
const tile = t => { const f = featured(t); return `<a class="tile" href="/${t.id}/" style="--h:var(--t-${t.id})"><span class="tile-n" aria-hidden="true">${String(t.n).padStart(2, '0')}</span><span class="tile-name">${esc(t.name)}</span><span class="tile-meta">${t.items.length} lessons</span>${f ? `<span class="tile-out mono" data-ex="${esc(f.id)}"><i aria-hidden="true">›</i> ${esc(f.line)}</span>` : ''}</a>`; };
const first = allLessons[0];
const landing = `<section class="hero"><div class="wrap hero-grid"><div class="hero-copy"><p class="eyebrow">The Dart language, ${allLessons.length} lessons</p><h1>Learn Dart by <span class="run-word">running</span> it.</h1><p class="lede">Every example on this site is a real program. It was run with the Dart SDK, and the output you see is what it printed. Start from nothing, end with a command-line tool, a JSON API and a clear picture of how Dart meets Flutter.</p><p class="cta"><a class="btn primary" href="${first ? lessonUrl(first) : '/'}">Start learning<span class="long">: ${esc(first ? first.title : 'Getting started')}</span></a><a class="btn" href="#tracks">All ${T.length} tracks</a></p><ul class="facts"><li><b>${allLessons.length}</b> lessons</li><li><b>${nEx}</b> examples</li><li><b>3</b> themes</li></ul></div>
<div class="poster" role="group" aria-label="The ${T.length} tracks of LearnDart">${T.map(tile).join('')}</div></div></section>
<section class="wrap block" id="tracks"><h2>The tracks</h2><p class="lede2">Read in order, or jump to what you need. Each track has its own colour, number and badge, so you always know where you are.</p><div class="track-grid">${T.map(t => `<article class="tcard" style="--h:var(--t-${t.id})"><header><span class="badge" aria-hidden="true">${String(t.n).padStart(2, '0')}</span><h3><a href="/${t.id}/">${esc(t.name)}</a></h3></header><p>${esc(t.blurb)}</p><ol>${t.items.map(l => `<li><a href="${lessonUrl(l)}">${esc(l.title)}</a><span class="muted">${l.minutes} min</span></li>`).join('')}</ol></article>`).join('')}</div></section>
<section class="wrap block"><h2>How a lesson works</h2><div class="how"><div><p>Each lesson explains one idea in plain words, shows it in code, and then shows what the program printed. Below is a real example from the first lesson; the code, and the output under it, are recorded from an actual run.</p><ul class="plain-list"><li><b>Read</b> the idea and the common mistakes.</li><li><b>Run</b> the example yourself (every lesson says how) and change it.</li><li><b>Try</b> the three exercises at the end.</li></ul></div><div>${(() => { const f = featured(T[0] || { items: [] }); return f ? exampleHtml(f.id) : ''; })()}</div></div></section>`;
write('index.html', layout({ title: 'LearnDart', desc: `Learn the Dart language by running it: ${allLessons.length} lessons in ${T.length} tracks, every example run with the real Dart SDK and its output shown.`, path: '/', body: landing, jsonld: { '@context': 'https://schema.org', '@type': 'Course', name: 'LearnDart', description: 'Learn the Dart language by running real examples.', url: SITE + '/', provider: { '@type': 'Organization', name: 'LearnDart' } } }));

// ---- track pages and lessons ----
for (const t of T) {
  write(`${t.id}/index.html`, layout({ title: t.name, desc: `${t.blurb} ${t.items.length} lessons.`, path: `/${t.id}/`, body: `<section class="pagehead" style="--h:var(--t-${t.id})"><div class="wrap"><p class="crumbs"><a href="/">Home</a> / Track ${String(t.n).padStart(2, '0')}</p><h1><span class="badge big" aria-hidden="true">${String(t.n).padStart(2, '0')}</span>${esc(t.name)}</h1><p class="lede">${esc(t.blurb)}</p></div></section><div class="wrap block"><ol class="lesson-list">${t.items.map((l, i) => `<li style="--h:var(--t-${t.id})"><a href="${lessonUrl(l)}"><span class="ln">${i + 1}</span><span><b>${esc(l.title)}</b><span class="sum">${esc(l.summary)}</span><span class="muted">${esc(l.level)} · ${l.minutes} min</span></span></a></li>`).join('')}</ol><p class="trackbar">${T.map(x => `<a href="/${x.id}/" ${x.id === t.id ? 'aria-current="page"' : ''} style="--h:var(--t-${x.id})"><span class="badge" aria-hidden="true">${String(x.n).padStart(2, '0')}</span> ${esc(x.name)}</a>`).join('')}</p></div>` }));
  t.items.forEach((l, i) => {
    const html = renderBody(l.body); const toc = tocOf(html); const prev = t.items[i - 1], next = t.items[i + 1];
    const side = `<aside class="side"><nav aria-label="In this track"><p class="side-h">Track ${String(t.n).padStart(2, '0')}: ${esc(t.name)}</p><ol>${t.items.map(x => `<li><a href="${lessonUrl(x)}" ${x.slug === l.slug ? 'aria-current="page"' : ''}>${esc(x.title)}</a></li>`).join('')}</ol></nav>${toc.length ? `<nav aria-label="On this page"><p class="side-h">On this page</p><ol>${toc.map(([id, tx]) => `<li><a href="#${id}">${tx}</a></li>`).join('')}</ol></nav>` : ''}</aside>`;
    const see = (l.see_also || []).map(s => bySlug.get(s)).filter(Boolean);
    const foot = `${see.length ? `<section class="more"><h2>See also</h2><ul>${see.map(x => `<li><a href="${lessonUrl(x)}">${esc(x.title)}</a><span class="muted"> ${esc(x.tname)}</span></li>`).join('')}</ul></section>` : ''}<section class="more"><h2>Sources</h2><p class="muted">Pages read while writing this lesson. A claim not backed by one of them is not in the lesson.</p><ul>${(l.sources || []).map(s => `<li><a rel="noopener" href="${esc(s.url)}">${esc(s.title)}</a></li>`).join('')}</ul></section><nav class="pn" aria-label="Lesson navigation">${prev ? `<a href="${lessonUrl(prev)}"><span class="muted">Previous</span><b>${esc(prev.title)}</b></a>` : '<span></span>'}${next ? `<a class="r" href="${lessonUrl(next)}"><span class="muted">Next</span><b>${esc(next.title)}</b></a>` : `<a class="r" href="/#tracks"><span class="muted">Finished the track</span><b>Pick another track</b></a>`}</nav>`;
    write(`${t.id}/${l.slug}.html`, layout({ title: l.title, desc: l.summary, path: lessonUrl(l), jsonld: { '@context': 'https://schema.org', '@type': 'LearningResource', name: l.title, description: l.summary, educationalLevel: l.level, timeRequired: `PT${l.minutes}M`, isPartOf: { '@type': 'Course', name: 'LearnDart' }, url: SITE + lessonUrl(l) },
      body: `<section class="pagehead" style="--h:var(--t-${t.id})"><div class="wrap"><p class="crumbs"><a href="/">Home</a> / <a href="/${t.id}/">${esc(t.name)}</a> / Lesson ${i + 1}</p><h1>${esc(l.title)}</h1><p class="lede">${esc(l.summary)}</p><p class="meta"><span class="pill">${esc(l.level)}</span><span class="pill">${l.minutes} min</span>${(l.terms || []).slice(0, 5).map(x => `<span class="pill soft">${esc(x)}</span>`).join('')}</p></div></section><div class="wrap lesson" style="--h:var(--t-${t.id})">${side}<article class="prose">${html}${foot}</article></div>` }));
  });
}

// ---- terms, search, about, 404 ----
const termMap = new Map(); for (const l of allLessons) for (const term of l.terms || []) { const k = term.toLowerCase(); if (!termMap.has(k)) termMap.set(k, { term, lessons: [] }); termMap.get(k).lessons.push(l); }
const terms = [...termMap.values()].sort((a, b) => a.term.localeCompare(b.term));
write('terms.html', layout({ title: 'Terms', desc: `${terms.length} Dart terms and the lessons that explain them.`, path: '/terms', body: `<section class="pagehead"><div class="wrap"><p class="crumbs"><a href="/">Home</a> / Terms</p><h1>Terms</h1><p class="lede">${terms.length} words the lessons define, each linked to where it is explained.</p></div></section><div class="wrap block"><dl class="terms">${terms.map(x => `<div><dt id="${slugify(x.term)}">${esc(x.term)}</dt><dd>${x.lessons.map(l => `<a href="${lessonUrl(l)}">${esc(l.title)}</a>`).join(', ')}</dd></div>`).join('')}</dl></div>` }));
const index = allLessons.map(l => ({ t: l.title, s: l.summary, u: lessonUrl(l), k: l.tname, w: (l.terms || []).join(' '), h: tocOf(renderBody(l.body)).map(x => x[1]).join(' ') }));
write('search-index.json', JSON.stringify(index));
write('search.html', layout({ title: 'Search', desc: 'Search every LearnDart lesson.', path: '/search', body: `<section class="pagehead"><div class="wrap"><p class="crumbs"><a href="/">Home</a> / Search</p><h1>Search</h1><p class="lede">Titles, summaries, section headings and terms across all ${allLessons.length} lessons.</p></div></section><div class="wrap block"><form class="sform" role="search" onsubmit="return false"><label for="q" class="sr">Search the lessons</label><input id="q" type="search" placeholder="Try “null”, “stream” or “mixin”" autocomplete="off"></form><p id="sres-n" class="muted" role="status"></p><ol id="sres" class="lesson-list"></ol><noscript><p>Search needs JavaScript. Browse the <a href="/#tracks">tracks</a> or the <a href="/terms">terms</a> instead.</p></noscript></div>` }));
const nExamples = nEx; const dv = (outputs.dart.match(/Dart SDK version: ([\d.]+ \(\w+\))/) || [, 'the Dart SDK'])[1];
write('about.html', layout({ title: 'How it is made', desc: 'How LearnDart is made, what its examples guarantee and what it leaves out.', path: '/about', body: `<section class="pagehead"><div class="wrap"><p class="crumbs"><a href="/">Home</a> / How it is made</p><h1>How it is made</h1><p class="lede">What the site promises, how each promise is kept, and what it leaves out.</p></div></section><div class="wrap block"><article class="prose">
<h2>Every example is run</h2><p>The ${nExamples} programs on this site live in the repository's <code>examples/</code> folder. A script, <code>scripts/run-examples.mjs</code>, runs each one with the Dart SDK (${esc(dv)}) and writes what it printed, and its exit code, to <code>data/outputs.json</code>. The site shows that file's contents; no output is typed by hand. The same script re-runs them all when the SDK changes.</p>
<h2>Where the facts come from</h2><p>Each lesson lists the pages its author read: dart.dev, api.dart.dev, the language specification, pub.dev and the Dart repositories. A statement the author could not back with one of those pages, or with a program run here, is left out or marked as unverified.</p>
<h2>Who wrote it</h2><p>The lessons were drafted by AI model agents working from those pages and the SDK, then checked by running every example and the analyzer, and by a design review of the site. They were not each checked line by line by a person, so treat a lesson as a well-sourced guide, and follow its links when something matters.</p>
<h2>What it leaves out</h2><ul><li>Flutter code is not run here: Flutter is not installed in the build environment. The Flutter lesson explains the relationship and uses pure-Dart examples.</li><li>Programs that need a browser, a phone or a network service beyond the machine are shown as snippets, not run examples.</li><li>Speed and size claims are not made, because none was measured.</li><li>The SDK is ${esc(dv)}. Features that need a newer or older language version say so in the lesson, as the documentation states it.</li></ul>
<h2>Themes</h2><p>The site has three themes, Daylight, Night and Blueprint, chosen with the buttons in the header and remembered in your browser. Each track keeps its own hue in all three, solved so that no two track colours are closer than 30 CIE76 units and every one reads at 4.5:1 or better on its theme's ground. The colours start from dart.dev's own: logo blue #0066B4, dark ground #0E1117 and light ground #F5F5F5.</p>
<h2>Licence</h2><p>Lesson text and code are MIT licensed. Dart and Flutter are trademarks of Google LLC; this site is independent and is not affiliated with or endorsed by Google.</p></article></div>` }));
write('404.html', layout({ title: 'Page not found', desc: 'That page does not exist.', path: '/404', body: `<section class="pagehead"><div class="wrap"><h1>Page not found</h1><p class="lede">There is no page at that address. Try the <a href="/#tracks">tracks</a> or <a href="/search">search</a>.</p></div></section>` }));
write('favicon.svg', `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 32 32"><path d="M4 16 16 4l12 12-12 12z" fill="#0066B4"/><path d="M16 4l12 12H16z" fill="#13A8E0" opacity=".9"/></svg>`);
write('robots.txt', `User-agent: *\nAllow: /\nSitemap: ${SITE}/sitemap.xml\n`);
const urls = ['/', ...T.map(t => `/${t.id}/`), ...allLessons.map(lessonUrl), '/terms', '/search', '/about'];
write('sitemap.xml', `<?xml version="1.0" encoding="UTF-8"?>\n<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">\n${urls.map(u => `  <url><loc>${SITE}${u}</loc></url>`).join('\n')}\n</urlset>\n`);
write('vercel.json', JSON.stringify({ framework: null, installCommand: '', buildCommand: '', outputDirectory: '.', cleanUrls: true, fluid: true }, null, 2) + '\n');
if (exists('static/og.png')) fs.copyFileSync(path.join(root, 'static/og.png'), path.join(root, 'site/og.png'));
const unused = Object.keys(outputs.examples).filter(id => !usedEx.has(id));
console.log(`built ${urls.length} pages · ${allLessons.length} lessons · ${nEx} examples (${unused.length} not used in any lesson)`);
for (const w of warn) console.log('warn:', w); for (const u of unused) console.log('note: example not used:', u);
