"""Original score + SFX for the Grow Awareness promo, synthesised from scratch with numpy/scipy.
No samples, loops or third-party recordings are used. Run: python compose.py <out_dir>"""
import sys, numpy as np
from scipy.signal import butter, sosfilt, fftconvolve
from scipy.io import wavfile

SR = 48000
DUR = 160.0
BPM = 72
BEAT = 60 / BPM
BAR = 4 * BEAT
rng = np.random.default_rng(7)

def midi(n): return 440.0 * 2 ** ((n - 69) / 12)
def t_(d): return np.arange(int(d * SR)) / SR
def lp(x, f, o=2): return sosfilt(butter(o, f, 'low', fs=SR, output='sos'), x)
def hp(x, f, o=2): return sosfilt(butter(o, f, 'high', fs=SR, output='sos'), x)
def bp(x, lo, hi, o=2): return sosfilt(butter(o, [lo, hi], 'band', fs=SR, output='sos'), x)

def piano(f, d=3.5, vel=0.6):
    t = t_(d)
    y = np.zeros_like(t)
    for k, a in enumerate([1, .55, .32, .2, .12, .07, .04], 1):
        fk = f * k * np.sqrt(1 + 0.0004 * k * k)
        y += a * np.sin(2 * np.pi * fk * t) * np.exp(-t * (1.2 + 0.9 * k) * (f / 440) ** .3)
    att = np.minimum(1, t / 0.004)
    hammer = lp(rng.standard_normal(len(t)), 2500) * np.exp(-t * 60) * 0.05
    return (y * att + hammer) * vel

def pad(f, d, bright=1800, det=(-7, 0, 6), att=1.5, rel=2.0):
    t = t_(d)
    y = np.zeros_like(t)
    for c in det:
        fc = f * 2 ** (c / 1200)
        ph = (fc * t + rng.random()) % 1
        y += 2 * ph - 1
    y = lp(y / len(det), bright, 2)
    env = np.minimum(1, t / att) * np.minimum(1, np.maximum(0, (d - t) / rel))
    return y * env

def strings(f, d, att=1.2, rel=1.8):
    t = t_(d)
    vib = 1 + 0.0035 * np.sin(2 * np.pi * 5.2 * t) * np.minimum(1, t / 1.5)
    ph = np.cumsum(f * vib) / SR
    y = sum((2 * ((ph * m + o) % 1) - 1) / m for m, o in [(1, 0), (1.003, .3), (0.997, .6)])
    y = lp(y, 2600, 2)
    env = np.minimum(1, t / att) * np.minimum(1, np.maximum(0, (d - t) / rel))
    return y * env * 0.5

def sine(f, d, att=0.02, dec=1.5):
    t = t_(d)
    return np.sin(2 * np.pi * f * t) * np.minimum(1, t / att) * np.exp(-t / dec)

N = int(DUR * SR)
L = {k: np.zeros(N) for k in ['piano', 'pad', 'str', 'bass', 'bell']}
def add(buf, x, at):
    i = int(at * SR)
    if i < 0: x = x[-i:]; i = 0
    if i >= N: return
    x = x[:N - i]
    L[buf][i:i + len(x)] += x

# Chords (D major family): D, A/C#, Bm, G ; later Em, A, F#m
CH = {
 'D':  [50, 57, 62, 66, 69], 'A':  [45, 57, 61, 64, 69], 'Bm': [47, 54, 59, 62, 66],
 'G':  [43, 55, 59, 62, 67], 'Em': [40, 55, 59, 64, 67], 'F#m':[42, 57, 61, 66, 69],
 'Asus':[45, 57, 62, 64, 69], 'Gmaj7':[43, 55, 59, 62, 66],
}
prog = ['D', 'A', 'Bm', 'G'] * 3 + ['Em', 'G', 'D', 'A'] + ['Bm', 'G', 'D', 'A'] + \
       ['Gmaj7', 'D', 'Em', 'Asus'] + ['D', 'A', 'Bm', 'G'] + ['G', 'A', 'Bm', 'G'] + ['D', 'A', 'G', 'D'] + ['D']*4
# intensity per bar (0..1) shaped to the narration arc
def intensity(time):
    pts = [(0, .25), (14, .35), (22, .45), (52, .55), (70, .65), (100, .7), (112, .5), (122, .45),
           (130, .6), (140, .85), (150, .9), (154, .55), (160, .3)]
    xs, ys = zip(*pts)
    return float(np.interp(time, xs, ys))

bar = 0
time = 0.0
while time < DUR - 0.5:
    c = CH[prog[bar % len(prog)]]
    I = intensity(time)
    # piano arpeggio (8th notes), gentle
    patt = [2, 3, 4, 3, 2, 3, 4, 3] if bar % 2 == 0 else [2, 4, 3, 4, 2, 3, 4, 2]
    for i, idx in enumerate(patt):
        n = c[idx] + 12
        v = (0.22 + 0.25 * I) * (1.0 if i % 4 == 0 else 0.75) * (0.9 + 0.2 * rng.random())
        add('piano', piano(midi(n), 3.0, v), time + i * BEAT / 2 + rng.normal(0, 0.006))
    # melody touches in brighter sections
    if I > 0.55 and bar % 2 == 1:
        add('piano', piano(midi(c[4] + 24), 3.5, 0.18 + 0.15 * I), time + 2 * BEAT)
    # bass
    add('piano', piano(midi(c[0]), 4.0, 0.18 + 0.2 * I), time)
    if I > 0.5:
        add('bass', sine(midi(c[0] - 12), BAR, 0.05, 2.5) * (0.35 * I), time)
    # pads
    for n in c[1:4]:
        add('pad', pad(midi(n), BAR + 2.0, bright=900 + 1600 * I) * (0.06 + 0.07 * I), time - 0.5)
    if time > 20:
        for n in c[2:5]:
            add('str', strings(midi(n + (12 if I > 0.8 else 0)), BAR + 1.5) * (0.04 + 0.12 * max(0, I - 0.35)), time - 0.3)
    bar += 1
    time += BAR

# soft final chord on the end card
for n in CH['D']:
    add('pad', pad(midi(n), 9, bright=1400, att=0.8, rel=4) * 0.08, 152.6)
    add('piano', piano(midi(n + 12), 7, 0.25), 152.6)

def reverb(x, secs=2.8, wet=0.35, seed=1):
    r = np.random.default_rng(seed)
    t = t_(secs)
    ir = r.standard_normal(len(t)) * np.exp(-t * 6.9 / secs)
    ir = lp(ir, 6000)
    ir /= np.sqrt(np.sum(ir ** 2))
    return (1 - wet) * x + wet * fftconvolve(x, ir)[:len(x)]

mixL = np.zeros(N); mixR = np.zeros(N)
pans = {'piano': .45, 'pad': .5, 'str': .6, 'bass': .5, 'bell': .4}
for k, x in L.items():
    p = pans[k]
    a = reverb(x, wet=0.4 if k != 'bass' else 0.1, seed=1)
    b = reverb(x, wet=0.4 if k != 'bass' else 0.1, seed=2)
    mixL += a * np.cos(p * np.pi / 2); mixR += b * np.sin(p * np.pi / 2)
mix = np.stack([mixL, mixR], 1)
mix = hp(mix.T, 35).T
# fade in / out
f = np.ones(N); fi = int(2.5 * SR); f[:fi] = np.linspace(0, 1, fi) ** 2
fo = int(4 * SR); f[-fo:] = np.linspace(1, 0, fo) ** 1.5
mix *= f[:, None]
mix = mix / np.max(np.abs(mix)) * 0.7
out = sys.argv[1]
wavfile.write(f'{out}/music_score.wav', SR, (mix * 32767).astype(np.int16))

# ---- SFX ----
def save(name, x):
    x = x / np.max(np.abs(x)) * 0.8
    st = np.stack([x, x], 1) if x.ndim == 1 else x
    wavfile.write(f'{out}/sfx_{name}.wav', SR, (st * 32767).astype(np.int16))

t = t_(1.2)
noise = rng.standard_normal(len(t))
sweep = np.zeros_like(t)
# whoosh: band-passed noise with moving centre
for i, s in enumerate(range(0, len(t), 2400)):
    seg = noise[s:s + 2400]
    fc = 300 + 3500 * np.sin(np.pi * s / len(t)) ** 2
    sweep[s:s + len(seg)] = bp(seg, fc * 0.6, min(fc * 1.6, 20000))
env = np.sin(np.pi * t / t[-1]) ** 2
save('whoosh', reverb(sweep * env, 1.2, 0.3))

def bell(f, d=3.0):
    t = t_(d)
    return sum(a * np.sin(2 * np.pi * f * m * t) * np.exp(-t * (2 + 3 * m)) for m, a in [(1, 1), (2.76, .4), (5.4, .2), (8.9, .08)])
ch = np.zeros(int(3.5 * SR))
for i, n in enumerate([74, 78, 81, 86]):
    b = bell(midi(n)) * (0.9 - i * 0.1)
    s = int(i * 0.09 * SR); ch[s:s + len(b)] += b[:len(ch) - s]
save('chime', reverb(ch, 2.5, 0.45))

t = t_(0.25)
tap = np.sin(2 * np.pi * 1200 * t * (1 - t)) * np.exp(-t * 40) + 0.3 * lp(rng.standard_normal(len(t)), 4000) * np.exp(-t * 120)
save('tap', tap)

t = t_(3.0)
riser = bp(rng.standard_normal(len(t)), 800, 6000) * (t / t[-1]) ** 2 * 0.5 + sum(np.sin(2 * np.pi * midi(n) * t * (1 + 0.02 * t)) for n in [62, 69, 74]) * (t / t[-1]) ** 3 * 0.3
save('riser', reverb(riser * np.minimum(1, (t[-1] - t) / 0.05), 2.0, 0.4))

t = t_(0.6)
pop = np.sin(2 * np.pi * (500 + 700 * t) * t) * np.exp(-t * 18)
save('pop', reverb(pop, 0.8, 0.25))
print('ok')
