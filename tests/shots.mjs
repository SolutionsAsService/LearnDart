// node tests/shots.mjs   screenshots of the built site into design/panel/shots/ (also used by the panel)
import { createRequire } from 'node:module'; import { execSync } from 'node:child_process'; import { serve } from './serve.mjs';
const req = createRequire(import.meta.url); let pw; try { pw = req('playwright'); } catch { pw = createRequire(execSync('npm root -g').toString().trim() + '/')('playwright'); }
await serve(4201); const b = await pw.chromium.launch({ args: ['--no-sandbox'] });
const shots = [['landing-1280', '/', 1280, 800, 'night'], ['landing-375', '/', 375, 812, 'night'], ['landing-day-1280', '/', 1280, 800, 'day'], ['landing-blueprint-1280', '/', 1280, 800, 'blueprint'], ['lesson-1280', '/classes/mixins-and-extensions', 1280, 900, 'night'], ['lesson-375', '/classes/mixins-and-extensions', 375, 812, 'night'], ['lesson-day-1280', '/null-safety/nullable-types', 1280, 900, 'day'], ['track-1280', '/async/', 1280, 800, 'night'], ['terms-375', '/terms', 375, 812, 'blueprint']];
for (const [n, u, w, h, th] of shots) { const p = await b.newPage({ viewport: { width: w, height: h } }); await p.addInitScript(t => localStorage.setItem('learndart-theme', t), th); await p.goto('http://localhost:4201' + u); await p.waitForTimeout(500); await p.screenshot({ path: `design/panel/shots/${n}.png` }); await p.close(); }
await b.close(); process.exit(0);
