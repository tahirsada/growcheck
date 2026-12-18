"""Builds the app icon set from the icon artwork.

Usage: python3 tool/make_icons.py design/brand/icon_source.png assets/branding
Then: dart run flutter_launcher_icons
"""
import sys

import numpy as np
from PIL import Image

src, out = sys.argv[1], sys.argv[2]
im = np.asarray(Image.open(src).convert('RGB')).astype(np.float32)
bg = np.array([254, 250, 243], np.float32)
d = np.sqrt(((im - bg) ** 2).sum(-1))
a = np.clip((d - 10) / 30, 0, 1)  # soft edge
# un-premultiply colour against the cream background
af = np.maximum(a, 1e-3)[..., None]
rgb = np.clip((im - bg * (1 - af)) / af, 0, 255)
rgba = np.dstack([rgb, a * 255]).astype(np.uint8)
art = Image.fromarray(rgba, 'RGBA')
bb = Image.fromarray((a > 0.05).astype(np.uint8) * 255).getbbox()
art = art.crop(bb)
W, H = art.size
CREAM = (254, 250, 243, 255)

def place(canvas, width, cx=512, cy=512):
    s = width / W
    r = art.resize((round(W * s), round(H * s)), Image.LANCZOS)
    canvas.alpha_composite(r, (round(cx - r.width / 2), round(cy - r.height / 2)))
    return canvas

# iOS / legacy icon: opaque cream, artwork ~84% wide
place(Image.new('RGBA', (1024, 1024), CREAM), 860, cy=530).convert('RGB').save(f'{out}/icon_1024.png')
# adaptive foreground: flutter_launcher_icons adds a 16% inset, which brings this inside the safe zone
fg = place(Image.new("RGBA", (1024, 1024), (0, 0, 0, 0)), 900, cy=525)
fg.save(f'{out}/adaptive_fg.png')
Image.new('RGB', (1024, 1024), CREAM[:3]).save(f'{out}/adaptive_bg.png')
Image.merge('RGBA', (*Image.new('RGB', fg.size, 'white').split(), fg.getchannel('A'))).save(f'{out}/adaptive_mono.png')
# in-app logo: transparent, padded crop
pad = 12
logo = Image.new('RGBA', (W + 2 * pad, H + 2 * pad), (0, 0, 0, 0)); logo.alpha_composite(art, (pad, pad))
logo.thumbnail((560, 560), Image.LANCZOS); logo.save(f'{out}/logo_full.png')
