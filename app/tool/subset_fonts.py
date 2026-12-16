"""Subset bundled fonts to the Unicode ranges the app needs (keeps all OpenType layout features for shaping).
Originals live in /workspace/autism-app/fonts-src; output goes to app/assets/fonts. Usage: python3 tool/subset_fonts.py"""
import os, subprocess
SRC = '/workspace/autism-app/fonts-src'
DST = os.path.join(os.path.dirname(__file__), '..', 'assets', 'fonts')
LATIN = 'U+0020-007E,U+00A0-00FF,U+0131,U+0152-0153,U+02C6,U+02DA,U+02DC,U+2000-206F,U+20AC,U+2122,U+2190-2193,U+2212,U+2215,U+25CC,U+FEFF,U+FFFD'
ARABIC = 'U+0600-06FF,U+0750-077F,U+08A0-08FF,U+FB50-FDFF,U+FE70-FEFF,U+200C-200F,U+0020-0040,U+005B-0060,U+007B-007E,U+00A0,U+00AB,U+00BB,U+2010-2027,U+25CC'
DEVA = 'U+0900-097F,U+A8E0-A8FF,U+1CD0-1CFF,U+200C-200D,U+20B9,U+0020-0040,U+005B-0060,U+007B-007E,U+00A0,U+2010-2027,U+25CC'
JOBS = {
  'NotoSans-Regular.ttf': LATIN, 'NotoSans-Bold.ttf': LATIN,
  'NotoNastaliqUrdu-Regular.ttf': ARABIC, 'NotoNastaliqUrdu-Bold.ttf': ARABIC,
  'NotoNaskhArabic-Regular.ttf': ARABIC, 'NotoNaskhArabic-Bold.ttf': ARABIC,
  'NotoSansDevanagari-Regular.ttf': DEVA, 'NotoSansDevanagari-Bold.ttf': DEVA,
  'Amiri-Regular.ttf': 'U+0600-06FF,U+FB50-FDFF,U+FE70-FEFF,U+0020,U+25CC',
}
for f, u in JOBS.items():
    subprocess.check_call(['pyftsubset', os.path.join(SRC, f), '--unicodes=' + u, "--layout-features=*", '--no-hinting',
                           '--desubroutinize', '--drop-tables+=DSIG', '--name-IDs=*', '--output-file=' + os.path.join(DST, f)])
    if f.startswith('NotoNastaliqUrdu'):
        # Nastaliq descenders reach -1.38 em but the font only reserves -0.596 em, so lines collide.
        # Rebalance the vertical metrics: 1.6 em above + 1.2 em below the baseline (2.8 em line).
        from fontTools.ttLib import TTFont
        out = os.path.join(DST, f); t = TTFont(out)
        t['hhea'].ascent = t['OS/2'].sTypoAscender = 1600
        t['hhea'].descent = t['OS/2'].sTypoDescender = -1200
        t['hhea'].lineGap = t['OS/2'].sTypoLineGap = 0
        t['OS/2'].usWinAscent, t['OS/2'].usWinDescent = 1900, 1400
        t.save(out)
    print(f, os.path.getsize(os.path.join(SRC, f)), '->', os.path.getsize(os.path.join(DST, f)))
