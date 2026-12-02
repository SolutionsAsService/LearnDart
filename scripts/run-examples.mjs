// node scripts/run-examples.mjs [--dart /path/to/dart] [id ...]
// Runs every examples/<track>/<name>.dart with the real Dart SDK and records stdout, stderr and the exit code in
// data/outputs.json. If examples/<track>/pubspec.yaml exists the track is a package: `dart pub get` runs once, then each file runs from there.
// An optional examples/<track>/<name>.stdin is piped to the program. Nothing in data/outputs.json is typed by hand.
import fs from 'node:fs'; import path from 'node:path'; import { spawnSync } from 'node:child_process';
const root = path.resolve(path.dirname(new URL(import.meta.url).pathname), '..');
const args = process.argv.slice(2); let dart = process.env.DART || 'dart';
const di = args.indexOf('--dart'); if (di >= 0) { dart = args[di + 1]; args.splice(di, 2); }
const outFile = path.join(root, 'data/outputs.json');
const out = fs.existsSync(outFile) ? JSON.parse(fs.readFileSync(outFile, 'utf8')) : { dart: '', examples: {} };
out.dart = (spawnSync(dart, ['--version'], { encoding: 'utf8' }).stdout || spawnSync(dart, ['--version'], { encoding: 'utf8' }).stderr).trim();
const exRoot = path.join(root, 'examples'); const pulled = new Set(); const ids = [];
for (const track of fs.readdirSync(exRoot)) { const td = path.join(exRoot, track); if (!fs.statSync(td).isDirectory()) continue;
  for (const f of fs.readdirSync(td).filter(f => f.endsWith('.dart'))) ids.push(`${track}/${f.slice(0, -5)}`); }
for (const id of ids.sort()) {
  if (args.length && !args.includes(id)) continue;
  const [track, name] = id.split('/'); const td = path.join(exRoot, track); const pkg = fs.existsSync(path.join(td, 'pubspec.yaml'));
  if (pkg && !pulled.has(track)) { pulled.add(track); const r = spawnSync(dart, ['pub', 'get'], { cwd: td, encoding: 'utf8', timeout: 120000 }); if (r.status !== 0) console.log('pub get failed in', track, r.stderr); }
  const stdinFile = path.join(td, name + '.stdin'); const input = fs.existsSync(stdinFile) ? fs.readFileSync(stdinFile, 'utf8') : '';
  const t0 = Date.now(); const r = spawnSync(dart, ['run', pkg ? path.join(td, name + '.dart') : path.join(td, name + '.dart')], { cwd: pkg ? td : root, encoding: 'utf8', input, timeout: 30000 });
  out.examples[id] = { stdout: r.stdout, stderr: (r.stderr || '').split('\n').filter(l => !/^(Building package executable|Built )/.test(l)).join('\n').trim(), exit: r.status, ms: Date.now() - t0 };
  console.log((r.status === 0 ? 'ok   ' : 'EXIT ' + r.status + ' ') + id);
}
for (const id of Object.keys(out.examples)) if (!ids.includes(id)) delete out.examples[id];
fs.writeFileSync(outFile, JSON.stringify(out, null, 1) + '\n');
