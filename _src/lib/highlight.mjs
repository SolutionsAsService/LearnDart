// A small Dart tokenizer for the site's code blocks: comments, strings (with ${} interpolation left whole), numbers, keywords, built-in types, annotations.
const KW = new Set('abstract as assert async await base break case catch class const continue covariant default deferred do dynamic else enum export extends extension external factory false final finally for Function get hide if implements import in interface is late library mixin new null of on operator part required rethrow return sealed set show static super switch sync this throw true try typedef var void when while with yield'.split(' '));
const TYPES = new Set('int double num String bool List Map Set Iterable Future Stream Object Null Never Record Type Duration DateTime Exception Error StateError ArgumentError FormatException RegExp Uri File Directory Stdin Platform Symbol Runes Function Comparable Iterator'.split(' '));
const esc = s => s.replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;');
export function highlight(src) {
  let out = '', i = 0; const n = src.length; const span = (c, t) => `<span class="${c}">${esc(t)}</span>`;
  while (i < n) {
    const c = src[i], two = src.slice(i, i + 2);
    if (two === '//') { let j = src.indexOf('\n', i); if (j < 0) j = n; out += span('t-c', src.slice(i, j)); i = j; continue; }
    if (two === '/*') { let j = src.indexOf('*/', i + 2); j = j < 0 ? n : j + 2; out += span('t-c', src.slice(i, j)); i = j; continue; }
    if (c === '"' || c === "'" || (c === 'r' && (src[i + 1] === '"' || src[i + 1] === "'"))) {
      let start = i, raw = false; if (c === 'r') { raw = true; i++; }
      const q = src[i]; const triple = src.slice(i, i + 3) === q.repeat(3); const close = triple ? q.repeat(3) : q; i += close.length;
      while (i < n) { if (!raw && src[i] === '\\') { i += 2; continue; } if (src.startsWith(close, i)) { i += close.length; break; } if (!triple && src[i] === '\n') break; i++; }
      out += span('t-s', src.slice(start, i)); continue;
    }
    if (c === '@' && /[A-Za-z_]/.test(src[i + 1] || '')) { let j = i + 1; while (/[\w.]/.test(src[j] || '')) j++; out += span('t-a', src.slice(i, j)); i = j; continue; }
    if (/[0-9]/.test(c) || (c === '.' && /[0-9]/.test(src[i + 1] || '') && !/[\w)\]]/.test(src[i - 1] || ''))) { const m = /^(0[xX][0-9a-fA-F_]+|\d[\d_]*(\.\d[\d_]*)?([eE][+-]?\d+)?)/.exec(src.slice(i)) || [c]; out += span('t-n', m[0]); i += m[0].length; continue; }
    if (/[A-Za-z_$]/.test(c)) { let j = i; while (/[\w$]/.test(src[j] || '')) j++; const w = src.slice(i, j);
      const next = src.slice(j).match(/^\s*\(/);
      if (KW.has(w)) out += span('t-k', w); else if (TYPES.has(w) || /^[A-Z][A-Za-z0-9]*$/.test(w)) out += span('t-t', w); else if (next) out += span('t-f', w); else out += esc(w); i = j; continue; }
    out += esc(c); i++;
  }
  return out;
}
