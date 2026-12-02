// The site stylesheet, generated from the solved palette so the three themes and nine track hues stay in step with scripts/palette.py.
export function css(palette, T) {
  const th = palette.themes;
  const THEME = {
    day: { bg: '#F5F5F5', panel: '#FFFFFF', panel2: '#EDF1F5', text: '#0E1117', text2: '#33404D', muted: '#56626F', line: '#D3DAE2', code: '#EEF2F6', codeText: '#0E1117', accent: '#0066B4', accentInk: '#FFFFFF', scheme: 'light', tk: '#8A1F6B', ts: '#13602B', tn: '#9A4A00', tt: '#0B5CA8', tf: '#5A2FA0', tc: '#5B6773', ta: '#9A3A00' },
    night: { bg: '#0E1117', panel: '#161B22', panel2: '#1D242D', text: '#E6EDF3', text2: '#B7C2CE', muted: '#93A0AE', line: '#2B3440', code: '#0B0F14', codeText: '#E6EDF3', accent: '#4FB4F2', accentInk: '#06121C', scheme: 'dark', tk: '#FF7B9C', ts: '#8FE388', tn: '#FFB86B', tt: '#6CC5FF', tf: '#C3A6FF', tc: '#8794A3', ta: '#F2CC60' },
    blueprint: { bg: '#062B4F', panel: '#0A3B6B', panel2: '#0E4A83', text: '#EAF4FF', text2: '#C2DAF3', muted: '#A5C4E3', line: '#2A5C93', code: '#041E38', codeText: '#EAF4FF', accent: '#7DD3FF', accentInk: '#04223D', scheme: 'dark', tk: '#FFA3C0', ts: '#A7F0A0', tn: '#FFCF8A', tt: '#8FD8FF', tf: '#D7C2FF', tc: '#9DBBDB', ta: '#FFE08A' }
  };
  const vars = k => { const t = THEME[k]; return `--bg:${t.bg};--panel:${t.panel};--panel2:${t.panel2};--text:${t.text};--text2:${t.text2};--muted:${t.muted};--line:${t.line};--code:${t.code};--code-text:${t.codeText};--accent:${t.accent};--accent-ink:${t.accentInk};--tk:${t.tk};--ts:${t.ts};--tn:${t.tn};--tt:${t.tt};--tf:${t.tf};--tc:${t.tc};--ta:${t.ta};color-scheme:${t.scheme};${Object.entries(th[k].tracks).map(([id, hex]) => `--t-${id}:${hex}`).join(';')}`; };
  return `
:root,:root[data-theme=night]{${vars('night')}}
:root[data-theme=day]{${vars('day')}}
:root[data-theme=blueprint]{${vars('blueprint')}}
@media (prefers-color-scheme: light){:root:not([data-theme]){${vars('day')}}}
*{box-sizing:border-box}html{-webkit-text-size-adjust:100%;scroll-padding-top:5rem}
body{margin:0;background:var(--bg);color:var(--text);font:400 1rem/1.62 system-ui,-apple-system,"Segoe UI",Roboto,"Helvetica Neue",Arial,sans-serif;min-height:100svh}
body[data-theme]{}
:root[data-theme=blueprint] body{background-image:linear-gradient(var(--line) 1px,transparent 1px),linear-gradient(90deg,var(--line) 1px,transparent 1px);background-size:32px 32px;background-position:-1px -1px;background-attachment:local}
:root[data-theme=blueprint] body{background-image:linear-gradient(rgba(125,211,255,.07) 1px,transparent 1px),linear-gradient(90deg,rgba(125,211,255,.07) 1px,transparent 1px)}
.mono,code,pre,kbd{font-family:ui-monospace,SFMono-Regular,"SF Mono",Menlo,Consolas,"Roboto Mono","Liberation Mono",monospace}
.wrap{width:100%;max-width:76rem;margin:0 auto;padding:0 1rem}
h1,h2,h3{font-family:system-ui,-apple-system,"Segoe UI",Roboto,"Helvetica Neue",Arial,sans-serif;line-height:1.12;margin:0;letter-spacing:-.01em;text-wrap:balance}
a{color:var(--accent);text-underline-offset:.18em}a:hover{text-decoration-thickness:2px}
:focus-visible{outline:3px solid var(--accent);outline-offset:3px;border-radius:4px}
.skip{position:absolute;left:-999px;top:0;background:var(--accent);color:var(--accent-ink);padding:.75rem 1rem;z-index:50}.skip:focus{left:.5rem;top:.5rem}
.sr{position:absolute;width:1px;height:1px;overflow:hidden;clip:rect(0 0 0 0)}
.muted{color:var(--muted)}.mono{font-size:.9375rem}
/* header */
.top{position:sticky;top:0;z-index:20;background:var(--bg);border-bottom:1px solid var(--line)}
.bar{display:flex;align-items:center;gap:.4rem .75rem;min-height:3.5rem;flex-wrap:nowrap;padding-top:.25rem;padding-bottom:.25rem}
.brand{display:inline-flex;align-items:center;gap:.4rem;min-height:44px;color:var(--text);text-decoration:none;font-size:1.1rem;font-weight:500;white-space:nowrap}@media (min-width:640px){.brand{font-size:1.25rem;gap:.5rem}}.brand b{color:var(--accent);font-weight:700}
.nav{margin-left:auto;display:flex;align-items:center}.nav-wide{display:none;gap:.25rem}.nav-wide a,.menu-list a{display:inline-flex;align-items:center;min-height:44px;padding:0 .75rem;color:var(--text2);text-decoration:none;border-radius:8px}
.menu{position:relative}.menu summary{list-style:none;display:inline-flex;align-items:center;min-height:44px;min-width:44px;padding:0 .7rem;border:1px solid var(--line);border-radius:10px;cursor:pointer;color:var(--text);background:var(--panel)}.menu summary::-webkit-details-marker{display:none}
.menu-list{position:absolute;right:0;top:calc(100% + .35rem);min-width:13rem;background:var(--panel);border:1px solid var(--line);border-radius:12px;padding:.35rem;display:grid;box-shadow:0 12px 30px rgba(0,0,0,.28)}
.themes{display:flex;gap:.1rem;padding:.15rem;border:1px solid var(--line);border-radius:12px;background:var(--panel)}
.themes button{display:inline-flex;align-items:center;gap:.4rem;min-height:44px;min-width:44px;justify-content:center;padding:0 .6rem;border:0;border-radius:9px;background:transparent;color:var(--text2);font:inherit;font-size:.9375rem;cursor:pointer}
.themes button[aria-pressed=true]{background:var(--accent);color:var(--accent-ink);font-weight:600}.themes button .tl{position:absolute;width:1px;height:1px;overflow:hidden;clip:rect(0 0 0 0)}.themes button{position:relative}.ck{display:none;font-size:.9375rem}.themes button[aria-pressed=true] .ck{display:inline}.themes.in-menu{margin:.35rem;border:0;background:var(--panel2);display:grid}.themes.in-menu button{justify-content:flex-start;gap:.6rem}.themes.in-menu button .tl{position:static;width:auto;height:auto;overflow:visible;clip:auto}
.sw{width:16px;height:16px;border-radius:50%;border:2px solid currentColor;display:inline-block}.sw-day{background:#F5F5F5}.sw-night{background:#0E1117}.sw-blueprint{background:#0A3B6B}
@media (hover:hover){.nav-wide a:hover,.menu-list a:hover{background:var(--panel2);color:var(--text)}.themes button:hover{background:var(--panel2)}.themes button[aria-pressed=true]:hover{background:var(--accent)}}
@media (min-width:640px){.themes button .tl{position:static;width:auto;height:auto;overflow:visible;clip:auto}}
.themes:not(.in-menu){display:none}.searchlink{display:inline-flex;align-items:center;min-height:44px;padding:0 .75rem;color:var(--text2);text-decoration:none;border-radius:8px}
@media (min-width:640px){.themes:not(.in-menu){display:flex}.themes.in-menu{display:none}}
@media (min-width:900px){.searchlink{display:none}}
@media (min-width:900px){.menu{display:none}.nav-wide{display:flex}}
/* hero */
.hero{border-bottom:1px solid var(--line);padding:.9rem 0 1.1rem}
.hero-grid{display:grid;gap:.8rem;align-items:center}
.eyebrow{margin:0 0 .3rem;font-size:.9375rem;color:var(--muted);letter-spacing:.04em;text-transform:uppercase;font-weight:600}
.hero h1{font-size:clamp(2rem,9vw,3.3rem);font-weight:700;line-height:1.04}
.run-word{color:var(--t-start);background:linear-gradient(transparent 68%,color-mix(in srgb,var(--t-start) 30%,transparent) 68%)}
.lede{font-size:clamp(1.0625rem,2.4vw,1.25rem);color:var(--text2);margin:.85rem 0 0;max-width:38rem;line-height:1.5}
.hero .lede{display:none}
.cta{display:flex;flex-wrap:wrap;gap:.5rem;margin:.8rem 0 0}.btn .long{display:none}@media (min-width:640px){.btn .long{display:inline}}
.btn{display:inline-flex;align-items:center;min-height:48px;padding:0 1.1rem;border-radius:12px;border:1.5px solid var(--line);background:var(--panel);color:var(--text);text-decoration:none;font-weight:600}
.btn.primary{background:var(--accent);color:var(--accent-ink);border-color:var(--accent)}
@media (hover:hover){.btn:hover{border-color:var(--accent)}.btn.primary:hover{filter:brightness(1.08)}}
.facts{display:flex;gap:.9rem 1.1rem;flex-wrap:wrap;list-style:none;padding:0;margin:.7rem 0 0;color:var(--text2);font-size:.9375rem}.facts b{font-size:1.25rem;color:var(--text);margin-right:.25rem;font-family:system-ui,sans-serif}
.poster{display:grid;grid-template-columns:repeat(3,minmax(0,1fr));gap:.5rem}
.tile{--h:var(--t-start);position:relative;display:flex;flex-direction:column;gap:.15rem;min-height:5.2rem;padding:.45rem .55rem;border-radius:14px;background:var(--panel);border:1.5px solid color-mix(in srgb,var(--h) 55%,var(--line));text-decoration:none;color:var(--text);overflow:hidden}
.tile::before{content:"";position:absolute;inset:0 0 auto 0;height:6px;background:var(--h)}
.tile-n{margin-top:.2rem;font-family:ui-monospace,SFMono-Regular,Menlo,Consolas,monospace;font-weight:700;font-size:1.05rem;color:var(--h)}
.tile-name{font-weight:600;line-height:1.15;font-size:.9375rem}.tile-meta{font-size:.9375rem;color:var(--muted)}
@media (hover:hover){.tile:hover{background:var(--panel2);border-color:var(--h)}}
.prov{display:block;margin:.6rem 0 0;color:var(--muted);font-size:.9375rem}.hero>.wrap{display:flex;flex-direction:column}.hero-grid{display:contents}.hero-copy{order:1}.poster{order:2;margin-top:.8rem}.demo{order:3;display:block;margin:1.1rem 0 0;border:1.5px solid var(--t-start);border-radius:16px;overflow:hidden;background:var(--code)}.demo figcaption{display:flex;flex-direction:column;gap:.1rem;padding:.55rem .9rem;background:var(--panel2);border-bottom:1px solid var(--line)}.demo-h{font-weight:700;font-size:1.05rem}.demo figcaption .muted{font-size:.9375rem}.demo .code{font-size:.875rem;white-space:pre-wrap;overflow-wrap:anywhere}.demo-run{background:var(--panel);border-top:1px solid var(--line)}
@media (min-width:900px){
 .hero>.wrap{display:block}.hero-grid{display:grid}.poster{margin-top:1.2rem}.demo{margin:0;order:0}.demo .code{white-space:pre;overflow-wrap:normal}.hero{padding:1.6rem 0 1.8rem}.hero-grid{grid-template-columns:minmax(0,4fr) minmax(0,7fr);gap:1.8rem;align-items:start}.hero .lede{display:block}
 .facts{display:none}.cta{margin-top:1rem}.prov{display:block;margin:.9rem 0 0;color:var(--muted);font-size:.9375rem;max-width:34rem}
 .demo{display:block;margin:0;border:1.5px solid var(--t-start);border-radius:16px;overflow:hidden;background:var(--code)}
 .demo figcaption{display:flex;flex-direction:column;gap:.1rem;padding:.55rem 1rem;background:var(--panel2);border-bottom:1px solid var(--line)}.demo-h{font-weight:700;font-size:1.1rem}.demo figcaption .muted{font-size:.9375rem}
 .demo-panes{display:grid;grid-template-columns:minmax(0,1.9fr) minmax(0,1fr)}.demo .code{border-right:1px solid var(--line);font-size:.875rem;padding:.9rem .8rem;white-space:pre;overflow-x:auto}.demo-run{background:var(--panel);display:flex;flex-direction:column}.demo-run .out{flex:1}
 .poster{grid-template-columns:repeat(9,minmax(0,1fr));gap:.5rem;margin-top:1.2rem}.tile{min-height:6.4rem;padding:.55rem .6rem}.tile-n{font-size:1.15rem}.tile-name{font-size:.9375rem}
}
@media (max-width:1100px) and (min-width:900px){.hero-grid{grid-template-columns:minmax(0,1fr)}.poster{grid-template-columns:repeat(5,minmax(0,1fr))}.demo-panes{grid-template-columns:1fr}.demo .code{border-right:0;border-bottom:1px solid var(--line)}}
@media (min-width:640px) and (max-width:899px){.hero .lede{display:block}.tile{min-height:7.2rem}}
/* sections */
.block{padding:2.5rem 1rem}.block h2{font-size:clamp(1.6rem,4vw,2.3rem)}.lede2{color:var(--text2);max-width:40rem;margin:.6rem 0 1.5rem}
.track-grid{display:grid;gap:1rem;grid-template-columns:repeat(auto-fill,minmax(min(100%,19rem),1fr))}
.tcard{--h:var(--t-start);padding:1rem 1.1rem 1.1rem;border-radius:16px;background:var(--panel);border:1px solid var(--line);border-top:6px solid var(--h)}
.tcard header{display:flex;align-items:center;gap:.6rem}.tcard h3{font-size:1.25rem}.tcard h3 a{display:inline-flex;align-items:center;min-height:44px;color:var(--text);text-decoration:none}.tcard p{color:var(--text2);margin:.5rem 0}
.tcard ol{margin:.25rem 0 0;padding:0;list-style:none}.tcard li{display:flex;justify-content:space-between;gap:.5rem;align-items:center;border-top:1px solid var(--line)}.tcard li a{display:flex;align-items:center;min-height:44px;flex:1;color:var(--text);text-decoration:none}.tcard li .muted{font-size:.9375rem;white-space:nowrap}
@media (hover:hover){.tcard li a:hover{color:var(--h);text-decoration:underline}}
.badge{display:inline-grid;place-items:center;min-width:2.1rem;height:2.1rem;padding:0 .35rem;border-radius:9px;background:var(--h);color:var(--bg);font-family:ui-monospace,SFMono-Regular,Menlo,Consolas,monospace;font-weight:700;font-size:.9375rem}
.badge.big{min-width:3rem;height:3rem;font-size:1.2rem;margin-right:.7rem;vertical-align:.12em}
.how{display:grid;grid-template-columns:minmax(0,1fr);gap:1.5rem;margin-top:1.25rem}.how>div:first-child p{color:var(--text2)}.plain-list{padding-left:1.1rem;color:var(--text2)}.plain-list li{margin:.35rem 0}
@media (min-width:900px){.how{grid-template-columns:minmax(0,4fr) minmax(0,7fr)}}
/* page heads and lists */
.pagehead{--h:var(--t-start);padding:1.6rem 0 1.4rem;border-bottom:1px solid var(--line);background:linear-gradient(180deg,color-mix(in srgb,var(--h) 14%,transparent),transparent)}
.pagehead h1{font-size:clamp(1.9rem,6vw,3rem);font-weight:700}.crumbs{margin:0 0 .6rem;color:var(--muted);font-size:.9375rem}.crumbs a{display:inline-flex;align-items:center;min-height:44px;min-width:44px}.foot a{display:inline-flex;align-items:center;min-height:44px}
.meta{display:flex;flex-wrap:wrap;gap:.4rem;margin:.9rem 0 0;padding:0}.pill{display:inline-block;padding:.2rem .65rem;border-radius:99px;background:var(--h);color:var(--bg);font-size:.9375rem;font-weight:600}.termsline{margin:.8rem 0 0}.termsline p{margin:0;font-size:.9375rem}.termsline ul{list-style:none;margin:0;padding:0;display:flex;flex-wrap:wrap;gap:.25rem .5rem}.termsline a{display:inline-flex;align-items:center;min-height:44px;padding:0 .8rem;border:1px solid var(--line);border-radius:99px;color:var(--text2);text-decoration:none;background:var(--panel)}.pill.soft{background:var(--panel);color:var(--text2);border:1px solid var(--line);font-weight:500}
.lesson-list{list-style:none;margin:0;padding:0;display:grid;gap:.75rem}.lesson-list li a{display:flex;gap:1rem;padding:1rem;border:1px solid var(--line);border-left:6px solid var(--h,var(--t-start));border-radius:14px;background:var(--panel);text-decoration:none;color:var(--text);min-height:44px}
.lesson-list .ln{font-family:ui-monospace,SFMono-Regular,Menlo,Consolas,monospace;font-weight:700;font-size:1.4rem;color:var(--h,var(--t-start));min-width:1.6rem}.lesson-list b{display:block;font-size:1.1rem}.lesson-list .sum{display:block;color:var(--text2);margin:.2rem 0}
@media (hover:hover){.lesson-list li a:hover{background:var(--panel2)}}
.trackbar{display:flex;flex-wrap:wrap;gap:.5rem;margin:2rem 0 0}.trackbar a{--h:var(--t-start);display:inline-flex;align-items:center;gap:.5rem;min-height:44px;padding:0 .8rem 0 .5rem;border:1px solid var(--line);border-radius:12px;color:var(--text2);text-decoration:none;background:var(--panel)}.trackbar a[aria-current]{border-color:var(--h);color:var(--text)}
/* lesson */
.lesson{display:grid;gap:1.5rem;padding-top:1.5rem;padding-bottom:3rem}
.side{display:none}
@media (min-width:1000px){.lesson{grid-template-columns:15.5rem minmax(0,1fr);gap:2.5rem}.side{display:block;position:sticky;top:5rem;align-self:start;max-height:calc(100svh - 6rem);overflow:auto}}
.side-h{font-size:.9375rem;font-weight:700;color:var(--muted);margin:0 0 .3rem;text-transform:uppercase;letter-spacing:.04em}.side nav{margin-bottom:1.4rem}.side ol{list-style:none;padding:0;margin:0}.side a{display:flex;align-items:center;min-height:44px;padding:0 .6rem;border-left:3px solid var(--line);color:var(--text2);text-decoration:none;font-size:.9375rem}.side a[aria-current]{border-left-color:var(--h);color:var(--text);font-weight:600}
@media (hover:hover){.side a:hover{color:var(--text);border-left-color:var(--h)}}
.prose{min-width:0;max-width:38rem;font-size:1.0625rem;line-height:1.7}.prose p,.prose li{text-wrap:pretty}.tile-name,.tcard h3,.lede{text-wrap:balance}.facts,.out,.run-h,.tile-meta,.tcard li .muted{font-variant-numeric:tabular-nums}.prose p,.prose li{overflow-wrap:break-word}.prose h2{font-size:1.65rem;margin:2.4rem 0 .8rem}.prose h3{font-size:1.2rem;margin:1.6rem 0 .5rem}
.anchor{margin-left:.4rem;color:var(--muted);text-decoration:none;opacity:0}.prose h2:focus-within .anchor,.prose h2 .anchor:focus{opacity:1}@media (hover:hover){.prose h2:hover .anchor{opacity:1}}
.prose :not(pre)>code{background:var(--code);padding:.08em .35em;border-radius:5px;font-size:.92em;border:1px solid var(--line)}
.prose ul,.prose ol{padding-left:1.4rem}.prose li{margin:.3rem 0}.prose blockquote{margin:1rem 0;padding:.4rem 1rem;border-left:4px solid var(--h,var(--accent));background:var(--panel);border-radius:0 10px 10px 0;color:var(--text2)}
.tbl{overflow-x:auto;margin:1rem 0}.tbl table{border-collapse:collapse;min-width:100%;font-size:.9375rem}.tbl th,.tbl td{border:1px solid var(--line);padding:.5rem .7rem;text-align:left;vertical-align:top}.tbl th{background:var(--panel2)}
.ex{margin:1.2rem 0;border:1px solid var(--line);border-radius:14px;overflow:hidden;background:var(--code)}
.ex figcaption{display:flex;align-items:center;gap:.7rem;padding:0 .4rem 0 .9rem;min-height:44px;background:var(--panel2);border-bottom:1px solid var(--line);color:var(--text2)}.ex figcaption .muted{font-size:.9375rem}
.copy{margin-left:auto;min-height:44px;min-width:44px;padding:0 .8rem;border:0;background:transparent;color:var(--accent);font:inherit;font-weight:600;cursor:pointer;border-radius:8px}@media (hover:hover){.copy:hover{background:var(--panel)}}
pre{margin:0}.code{margin:0;padding:.9rem 1rem;overflow-x:auto;color:var(--code-text);font-size:.9375rem;line-height:1.6;tab-size:2}.code code{background:none;border:0;padding:0;font-size:inherit}
pre.plain{background:var(--code);padding:.9rem 1rem;border-radius:12px;overflow-x:auto;border:1px solid var(--line)}
.t-c{color:var(--tc);font-style:italic}.t-s{color:var(--ts)}.t-n{color:var(--tn)}.t-k{color:var(--tk);font-weight:600}.t-t{color:var(--tt)}.t-f{color:var(--tf)}.t-a{color:var(--ta)}
.run{border-top:1px dashed var(--line);background:var(--panel)}.run-h{flex-wrap:wrap;display:flex;justify-content:space-between;align-items:center;gap:.5rem;padding:.35rem .9rem;color:var(--muted);font-size:.9375rem;border-bottom:1px solid var(--line)}
.exit{white-space:nowrap;padding:.05rem .5rem;border-radius:99px;font-weight:700;font-size:.9375rem;border:1.5px solid currentColor}.exit.ok{color:var(--ts)}.exit.bad{color:var(--tk)}
.out{border-left:4px solid var(--ts)}.run-h .out-lab{font-weight:700;color:var(--text);margin-right:.6rem;letter-spacing:.04em;text-transform:uppercase;font-size:.9375rem}.out,.err,.stdin pre{padding:.7rem .9rem;overflow-x:auto;font-size:.9375rem;line-height:1.55;white-space:pre}.out{color:var(--text)}.err{color:var(--tk);border-top:1px dashed var(--line)}.run .none{margin:.5rem .9rem}.stdin{display:flex;gap:.5rem;padding:.3rem .9rem 0;color:var(--muted);font-size:.9375rem}.stdin .lab{padding-top:.7rem}
.more{margin-top:2.2rem;padding-top:1rem;border-top:1px solid var(--line)}.more h2{font-size:1.2rem;margin:0 0 .5rem}.more ul{padding-left:1.1rem}.more li{margin:.3rem 0}.more li a{display:inline-flex;align-items:center;min-height:44px}
.pn{display:grid;gap:.75rem;margin-top:2rem}.pn a{display:grid;padding:.9rem 1rem;border:1px solid var(--line);border-radius:14px;text-decoration:none;color:var(--text);background:var(--panel);min-height:44px}.pn a.r{text-align:right}.pn b{font-size:1.05rem}
@media (min-width:640px){.pn{grid-template-columns:1fr 1fr}}
.warn{color:var(--tk)}
/* terms, search, forms */
.terms{display:grid;gap:.5rem;margin:0}.terms>div{display:grid;gap:.15rem;padding:.7rem 1rem;border:1px solid var(--line);border-radius:12px;background:var(--panel)}.terms dt{font-weight:700}.terms dd{margin:0;color:var(--text2)}.terms dd a{display:inline-flex;align-items:center;min-height:44px;min-width:44px;margin-right:.5rem}
@media (min-width:760px){.terms{grid-template-columns:1fr 1fr}}
.sform input{width:100%;min-height:52px;padding:0 1rem;border-radius:12px;border:2px solid var(--line);background:var(--panel);color:var(--text);font:inherit;font-size:1.125rem}.sform input:focus{border-color:var(--accent)}
/* footer */
.foot{border-top:1px solid var(--line);padding:1.6rem 0 2.4rem;color:var(--text2);font-size:.9375rem;margin-top:1rem}.foot p{margin:.4rem 0;max-width:52rem}
@media (prefers-reduced-motion:reduce){*{animation:none!important;transition:none!important;scroll-behavior:auto!important}}
@media (forced-colors:active){.badge,.pill,.tile::before{forced-color-adjust:none}.btn,.tile,.tcard{border:1px solid CanvasText}}
.prov-note{margin-top:1.4rem;font-size:.9375rem}
`;
}
