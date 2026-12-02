# Solves the nine track hues of LearnDart for each of its three themes and writes _src/lib/palette.json.
# Source of the chrome colours (fetched 2026-12-02): dart.dev brand page: logo blue #0066B4, dark ground #0E1117, light ground #F5F5F5;
# dart.dev stylesheet: primary #1967D2, accent #833EF2 (light) and #B07FFF (dark).
# Each track keeps a NAMED hue family (the first, Getting started, is Dart's own blue); the exact value is solved per theme so that
#   - every pair differs by dE (CIE76) >= 30,  - every hue is >= 4.5:1 against the theme's ground and panel (it is used as text and as marks),
# and meaning never rests on hue alone (each track also has a letter badge, a number and a label).
import math, itertools, json, random, sys, os
sys.path.insert(0, os.path.dirname(__file__)); from palette_lib import *
os.chdir(os.path.join(os.path.dirname(__file__), '..'))
FAM = [('start', 'dart blue', 250, 10), ('language', 'teal', 185, 16), ('null-safety', 'violet', 295, 16), ('classes', 'orange', 55, 14), ('collections', 'green', 140, 18),
       ('async', 'magenta', 345, 14), ('reliable', 'red', 25, 10), ('tooling', 'yellow', 98, 12), ('apps', 'sky', 222, 8)]
THEMES = {'day': ('#F5F5F5', '#FFFFFF', (30, 44)), 'night': ('#0E1117', '#161B22', (60, 80)), 'blueprint': ('#062B4F', '#0A3B6B', (66, 88))}
def lin(L, C, h):
    a = C * math.cos(math.radians(h)); b = C * math.sin(math.radians(h)); fy = (L + 16) / 116; fx = fy + a / 500; fz = fy - b / 200
    f = lambda t: t ** 3 if t ** 3 > 0.008856 else (t - 16 / 116) / 7.787
    X = 0.95047 * f(fx); Y = f(fy); Z = 1.08883 * f(fz)
    return (3.2406 * X - 1.5372 * Y - 0.4986 * Z, -0.9689 * X + 1.8758 * Y + 0.0415 * Z, 0.0557 * X - 0.2040 * Y + 1.0570 * Z)
inG = lambda L, C, h: all(-0.001 <= c <= 1.001 for c in lin(L, C, h))
def solve(bg, panel, Lr, seeds=120):
    best = (-1, None)
    for seed in range(seeds):
        random.seed(seed)
        def rnd(): return [[random.uniform(*Lr), random.uniform(24, 64), h + random.uniform(-w, w)] for k, n, h, w in FAM]
        def sc(st):
            rgb = []
            for (k, n, h0, w), (L, C, h) in zip(FAM, st):
                if not inG(L, C, h) or abs(h - h0) > w or C < 22: return -1
                rgb.append(lch2rgb(L, C, h))
            if min(min(cr(c, bg), cr(c, panel)) for c in rgb) < 4.56: return -1
            return min(dE(a, b) for a, b in itertools.combinations(rgb, 2))
        st = rnd(); cur = sc(st); tries = 0
        while cur < 0 and tries < 1500: st = rnd(); cur = sc(st); tries += 1
        if cur < 0: continue
        for it in range(9000):
            i = random.randrange(len(st)); old = st[i][:]
            st[i] = [min(Lr[1] + 6, max(Lr[0] - 6, old[0] + random.gauss(0, 3))), max(22, old[1] + random.gauss(0, 3)), old[2] + random.gauss(0, 4)]
            s = sc(st)
            if s >= cur: cur = s
            else: st[i] = old
        if cur > best[0]: best = (cur, [x[:] for x in st])
    return best
out = {'source': {'logo_blue': '#0066B4', 'dark_ground': '#0E1117', 'light_ground': '#F5F5F5', 'site_primary': '#1967D2', 'site_accent_light': '#833EF2', 'site_accent_dark': '#B07FFF'}, 'themes': {}}
for name, (bgx, px, Lr) in THEMES.items():
    cur, st = solve(hx(bgx), hx(px), Lr)
    if st is None: print('NO SOLUTION', name); sys.exit(1)
    pal = {k: hexof(lch2rgb(*s)) for (k, n, h, w), s in zip(FAM, st)}
    rg = [hx(v) for v in pal.values()]
    out['themes'][name] = {'ground': bgx, 'panel': px, 'tracks': pal, 'min_dE': round(cur, 1), 'min_contrast_ground': round(min(cr(c, hx(bgx)) for c in rg), 2), 'min_contrast_panel': round(min(cr(c, hx(px)) for c in rg), 2)}
    print(name, 'min dE', round(cur, 1), 'contrast', out['themes'][name]['min_contrast_ground'], out['themes'][name]['min_contrast_panel'], pal)
os.makedirs('_src/lib', exist_ok=True); json.dump(out, open('_src/lib/palette.json', 'w'), indent=1)
