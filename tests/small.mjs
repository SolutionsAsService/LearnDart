import { createRequire } from 'node:module'; import { execSync } from 'node:child_process'; import { serve } from './serve.mjs';
const req = createRequire(import.meta.url); let pw; try { pw = req('playwright'); } catch { pw = createRequire(execSync('npm root -g').toString().trim() + '/')('playwright'); }
await serve(4212); const b = await pw.chromium.launch({ args: ['--no-sandbox'] }); const p = await b.newPage({ viewport: { width: 390, height: 800 } });
await p.goto('http://localhost:4212' + process.argv[2]); await p.waitForTimeout(400);
console.log(await p.evaluate(() => [...document.querySelectorAll('a,button')].map(e => [e, e.getBoundingClientRect()]).filter(([e, r]) => r.width && (r.width < 44 || r.height < 44)).map(([e, r]) => e.tagName + ' ' + Math.round(r.width) + 'x' + Math.round(r.height) + ' ' + e.textContent.trim().slice(0, 30) + ' ' + e.getAttribute('href'))));
await b.close(); process.exit(0);
