#!/usr/bin/env python3
"""Turns a logo JPG/PNG (rounded square with a white mark on a coloured gradient) into app branding assets.
Usage: python3 tool/make_icons.py /workspace/autism-app/logo/logo-option-b.jpg
Outputs (assets/branding/): logo_full.png (transparent corners), logo_mark.png (white mark only, transparent),
icon_1024.png (full-bleed square for iOS / legacy Android), adaptive_fg.png, adaptive_bg.png.
Also copies transparent versions to /workspace/autism-app/logo/."""
import sys, os
from PIL import Image, ImageDraw, ImageFilter, ImageChops
src = sys.argv[1] if len(sys.argv) > 1 else '/workspace/autism-app/logo/logo-option-b.jpg'
H = os.path.dirname(os.path.abspath(__file__))
OUT = os.path.join(H, '..', 'assets', 'branding'); os.makedirs(OUT, exist_ok=True)
LOGO_DIR = '/workspace/autism-app/logo'
im = Image.open(src).convert('RGB')
W, Hh = im.size
px = im.load()
def is_bg_white(p): return min(p) > 235 and max(p) - min(p) < 20
# 1) find rounded-square bbox: non-white pixels
mask_nonwhite = Image.new('L', im.size, 0); mp = mask_nonwhite.load()
for y in range(Hh):
    for x in range(W):
        if not is_bg_white(px[x, y]): mp[x, y] = 255
bbox = mask_nonwhite.getbbox()
sq = im.crop(bbox)
sw, sh = sq.size
# outer white background reachable from image border -> transparent (logo_full)
outer = Image.new('L', im.size, 0)
wm = Image.new('L', im.size, 0); wp = wm.load()
for y in range(Hh):
    for x in range(W):
        wp[x, y] = 255 if min(px[x, y]) > 200 else 0
filled = wm.copy(); ImageDraw.floodfill(filled, (0, 0), 128)
fp = filled.load()
alpha = Image.new('L', im.size, 255); ap = alpha.load()
for y in range(Hh):
    for x in range(W):
        if fp[x, y] == 128: ap[x, y] = 0
alpha = alpha.filter(ImageFilter.GaussianBlur(1))
full = im.copy(); full.putalpha(alpha); full = full.crop(bbox)
full.save(os.path.join(OUT, 'logo_full.png')); full.save(os.path.join(LOGO_DIR, 'logo-b-transparent.png'))
# 2) mark = pixels inside square not reachable from square edge through coloured (non-white) pixels
inset = int(min(sw, sh) * 0.12)
core = sq.crop((inset, inset, sw - inset, sh - inset)); cw, ch = core.size; cp = core.load()
m = Image.new('L', core.size, 0); mpp = m.load()
for y in range(ch):
    for x in range(cw):
        mpp[x, y] = 255 if min(cp[x, y]) > 200 else 0
f2 = m.copy()
for seed in [(0, 0), (cw - 1, 0), (0, ch - 1), (cw - 1, ch - 1)]:
    if f2.getpixel(seed) == 0: ImageDraw.floodfill(f2, seed, 128)
f2p = f2.load()
ma = Image.new('L', core.size, 0); map_ = ma.load()
for y in range(ch):
    for x in range(cw):
        if f2p[x, y] != 128: map_[x, y] = 255
ma = ma.filter(ImageFilter.GaussianBlur(1.2))
mark = core.copy(); mark.putalpha(ma)
mb = ma.point(lambda v: 255 if v > 20 else 0).getbbox(); mark = mark.crop(mb)
mark.save(os.path.join(OUT, 'logo_mark.png')); mark.save(os.path.join(LOGO_DIR, 'logo-b-mark-transparent.png'))
# 3) gradient background sampled from the square's diagonal corners (inside the rounding)
c1 = sq.getpixel((int(sw * 0.18), int(sh * 0.18))); c2 = sq.getpixel((int(sw * 0.82), int(sh * 0.82)))
def gradient(size):
    g = Image.new('RGB', (size, size)); gp = g.load()
    for y in range(size):
        for x in range(size):
            t = (x + y) / (2 * (size - 1))
            gp[x, y] = tuple(int(c1[i] + (c2[i] - c1[i]) * t) for i in range(3))
    return g
def place(bg, mk, frac):
    S = bg.size[0]; mk = mk.copy(); r = frac * S / max(mk.size)
    mk = mk.resize((int(mk.size[0] * r), int(mk.size[1] * r)), Image.LANCZOS)
    bg.paste(mk, ((S - mk.size[0]) // 2, (S - mk.size[1]) // 2), mk); return bg
g1024 = gradient(1024)
place(g1024.copy(), mark, 0.62).save(os.path.join(OUT, 'icon_1024.png'))
g1024.save(os.path.join(OUT, 'adaptive_bg.png'))
fg = Image.new('RGBA', (1024, 1024), (0, 0, 0, 0)); place(fg, mark, 0.50).save(os.path.join(OUT, 'adaptive_fg.png'))
print('bbox', bbox, 'colors', c1, c2, 'mark', mark.size)
