import { createRequire } from 'node:module'; import { execSync } from 'node:child_process'; import { serve } from './serve.mjs';
const req = createRequire(import.meta.url); let pw; try { pw = req('playwright'); } catch { pw = createRequire(execSync('npm root -g').toString().trim() + '/')('playwright'); }
await serve(4211); const b = await pw.chromium.launch({ args: ['--no-sandbox'] }); const p = await b.newPage({ viewport: { width: Number(process.argv[3] || 390), height: 800 } });
await p.goto('http://localhost:4211' + process.argv[2]); await p.waitForTimeout(400);
console.log(await p.evaluate(() => { const W = document.documentElement.clientWidth, o = []; for (const e of document.querySelectorAll('body *')) { const r = e.getBoundingClientRect(); if (r.right > W + 1) o.push(e.tagName + '.' + String(e.className?.baseVal ?? e.className).slice(0, 30) + ' ' + Math.round(r.left) + '-' + Math.round(r.right)); } return [document.documentElement.scrollWidth, W, ...o.slice(0, 8)]; }));
await b.close(); process.exit(0);
