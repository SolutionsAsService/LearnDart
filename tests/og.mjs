import { createRequire } from 'node:module'; import { execSync } from 'node:child_process'; import { serve } from './serve.mjs';
const req = createRequire(import.meta.url); let pw; try { pw = req('playwright'); } catch { pw = createRequire(execSync('npm root -g').toString().trim() + '/')('playwright'); }
await serve(4202); const b = await pw.chromium.launch({ args: ['--no-sandbox'] }); const p = await b.newPage({ viewport: { width: 1200, height: 630 } });
await p.addInitScript(() => localStorage.setItem('learndart-theme', 'night')); await p.goto('http://localhost:4202/'); await p.waitForTimeout(600);
await p.screenshot({ path: 'static/og.jpg', type: 'jpeg', quality: 80 }); await b.close(); process.exit(0);
