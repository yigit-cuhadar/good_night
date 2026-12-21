"""The Night Garden pieces the store images share, as SVG and HTML strings
for headless Chrome: sky, stars, moon, hills, fireflies, the night's stage
line, a phone around a capture and Puff. Sizes scale with [s]; used by
compose.py (screenshots) and creative.py (header and search image)."""
import math
import os
import random
import subprocess

from PIL import Image

S = os.path.dirname(os.path.abspath(__file__))
APP = os.path.dirname(os.path.dirname(S))
ART = f'{S}/art'
CHROME = '/Applications/Google Chrome.app/Contents/MacOS/Google Chrome'
CAP_W, CAP_H = 1206, 2622  # iPhone 17 captures

_ids = [0]


def uid(prefix):
    _ids[0] += 1
    return f'{prefix}{_ids[0]}'


def stars(rng, n, w, y1, s, x0=0, keep_out=None):
    """[n] stars above y [y1]; none inside [keep_out] (x0, y0, x1, y1), where
    a caption sits."""
    out = []
    for i in range(n + n // 14):
        x, y = x0 + rng.random() * (w - x0), rng.random() * y1
        if keep_out and keep_out[0] < x < keep_out[2] and keep_out[1] < y < keep_out[3]:
            continue
        if i < n:
            r, o = (.6 + rng.random() * 1.5) * s, .25 + rng.random() * .7
            out.append(f'<circle cx="{x:.1f}" cy="{y:.1f}" r="{r:.2f}" fill="#FFF4D8" opacity="{o:.2f}"/>')
        else:  # a few that sparkle
            r = (2.2 + rng.random() * 1.6) * s
            out.append(f'<circle cx="{x:.1f}" cy="{y:.1f}" r="{r * 4:.1f}" fill="#FFF4D8" opacity=".06"/>'
                       f'<circle cx="{x:.1f}" cy="{y:.1f}" r="{r:.2f}" fill="#FFF8E8"/>')
    return ''.join(out)


def hill_top(w, x, base, amp, waves, phase):
    """A hill's top at x, of a hill [w] wide."""
    return (base - amp * math.sin(x / w * math.pi * waves + phase)
            - amp * .35 * math.sin(x / w * math.pi * waves * 2.7 + phase * 2))


def hill(w, h, base, amp, waves, phase, color):
    pts, steps = [], 96
    for i in range(steps + 1):
        x = w * i / steps
        pts.append(f'{x:.1f},{hill_top(w, x, base, amp, waves, phase):.1f}')
    return f'<path d="M0,{h} L{" L".join(pts)} L{w},{h} Z" fill="{color}"/>'


def moon(cx, cy, r):
    """A crescent with its halo; the halo reaches 4r."""
    m, g = uid('m'), uid('mh')
    return (f'<defs><radialGradient id="{g}"><stop offset="0" stop-color="#FFE3A8" stop-opacity=".35"/>'
            f'<stop offset="1" stop-color="#FFE3A8" stop-opacity="0"/></radialGradient></defs>'
            f'<circle cx="{cx}" cy="{cy}" r="{r * 4}" fill="url(#{g})" opacity=".55"/>'
            f'<circle cx="{cx}" cy="{cy}" r="{r * 1.7}" fill="#FFE3A8" opacity=".07"/>'
            f'<mask id="{m}"><rect x="{cx - r - 2}" y="{cy - r - 2}" width="{2 * r + 4}" height="{2 * r + 4}" fill="#fff"/>'
            f'<circle cx="{cx - r * .55}" cy="{cy - r * .25}" r="{r}" fill="#000"/></mask>'
            f'<circle cx="{cx}" cy="{cy}" r="{r}" fill="#FFE3A8" mask="url(#{m})"/>')


def fireflies(rng, n, x0, x1, y0, y1, s):
    out = []
    for _ in range(n):
        x, y = x0 + rng.random() * (x1 - x0), y0 + rng.random() * (y1 - y0)
        out.append(f'<circle cx="{x:.1f}" cy="{y:.1f}" r="{9 * s:.1f}" fill="#F4B56A" opacity=".13"/>'
                   f'<circle cx="{x:.1f}" cy="{y:.1f}" r="{2.6 * s:.2f}" fill="#FFD9A0" opacity=".95"/>')
    return ''.join(out)


NIGHT = [(0, .4), (1, 1.2), (2, 1.7), (1, .8), (2, 1.3), (1, 1.5), (0, .2), (1, 1.0), (2, .8), (1, 1.7),
         (0, .25), (1, 1.5), (2, .5), (1, 1.3), (0, .5)]  # (awake 0, light 1, deep 2; length)


def ribbon(x0, x1, y0, y1, s, seq=NIGHT, width=5, glow=.4):
    """The night's stages as one glowing stepped line, awake at the top. Its
    ends fade out, so it never reads as a frame's edge."""
    total = sum(d for _, d in seq)
    lv = lambda v: y0 + (y1 - y0) * v / 2  # noqa: E731
    r = (y1 - y0) * .16
    x = x0
    d = f'M{x0:.1f},{lv(seq[0][0]):.1f}'
    for i in range(1, len(seq)):
        x += (x1 - x0) * seq[i - 1][1] / total
        a, b = lv(seq[i - 1][0]), lv(seq[i][0])
        sg = 1 if b > a else -1
        d += (f' L{x - r:.1f},{a:.1f} Q{x:.1f},{a:.1f} {x:.1f},{a + sg * r:.1f}'
              f' L{x:.1f},{b - sg * r:.1f} Q{x:.1f},{b:.1f} {x + r:.1f},{b:.1f}')
    d += f' L{x1:.1f},{lv(seq[-1][0]):.1f}'
    g, f = uid('rg'), uid('rf')
    return (f'<defs><linearGradient id="{g}" x1="{x0}" x2="{x1}" y1="0" y2="0" gradientUnits="userSpaceOnUse">'
            '<stop offset="0" stop-color="#F4B56A" stop-opacity="0"/><stop offset=".12" stop-color="#F4B56A"/>'
            '<stop offset=".3" stop-color="#B7A8FF"/><stop offset=".7" stop-color="#8E7BF2"/>'
            '<stop offset=".88" stop-color="#B7A8FF"/><stop offset="1" stop-color="#B7A8FF" stop-opacity="0"/></linearGradient>'
            f'<filter id="{f}" x="-20%" y="-100%" width="140%" height="300%"><feGaussianBlur stdDeviation="{14 * s}"/></filter></defs>'
            f'<path d="{d}" stroke="url(#{g})" stroke-width="{width * 5 * s}" fill="none" opacity="{glow}" filter="url(#{f})" stroke-linejoin="round"/>'
            f'<path d="{d}" stroke="url(#{g})" stroke-width="{width * s}" fill="none" stroke-linecap="round" stroke-linejoin="round" opacity=".9"/>')


def sky(w, h, top='#0E0A27', mid='#261A57', low='#4B3384', mid_at=.55):
    g = uid('sky')
    return (f'<defs><linearGradient id="{g}" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="{top}"/>'
            f'<stop offset="{mid_at}" stop-color="{mid}"/><stop offset="1" stop-color="{low}"/></linearGradient></defs>'
            f'<rect width="{w}" height="{h}" fill="url(#{g})"/>')


def hills(rng, w, h, y, s, seed, glow_x=None, layers=3, flies=True):
    """The garden's hills from y down, a glow behind them at [glow_x]."""
    hg = uid('hg')
    gx = w / 2 if glow_x is None else glow_x
    out = (f'<defs><radialGradient id="{hg}"><stop offset="0" stop-color="#9C7BFF" stop-opacity=".42"/>'
           '<stop offset=".5" stop-color="#7B5CD6" stop-opacity=".16"/><stop offset="1" stop-color="#7B5CD6" stop-opacity="0"/>'
           f'</radialGradient></defs><ellipse cx="{gx}" cy="{y}" rx="{w * .42}" ry="{max(h * .2, 120 * s)}" fill="url(#{hg})"/>'
           + hill(w, h, y, 34 * s, 1.6, seed, '#3A2B72'))
    if flies:
        out += fireflies(rng, 9, 0, w, y - 30 * s, y + 80 * s, s)
    if layers > 1:
        out += hill(w, h, y + 90 * s, 26 * s, 2.2, seed + 2, '#271C55')
    if layers > 2:
        out += hill(w, h, y + 170 * s, 18 * s, 2.9, seed + 4, '#160F35')
    return out


def svg(w, h, body, cls='bg', style=''):
    return f'<svg class="{cls}" viewBox="0 0 {w} {h}" width="{w}" height="{h}" style="{style}">{body}</svg>'


def phone(src, cx, top, w, rot=0, z=3, dim=0):
    """A phone [w] wide with the capture at [src] as its screen."""
    b = w * .032
    sw = w - 2 * b
    sh = sw * CAP_H / CAP_W
    r = w * .165
    isl = sw * .3
    shade = (f'<i style="position:absolute;inset:{b:.1f}px;border-radius:{r - b:.1f}px;background:rgba(10,6,30,{dim})"></i>'
             if dim else '')
    return (f'<div class="ph" style="left:{cx - w / 2:.1f}px;top:{top:.1f}px;width:{w:.1f}px;height:{sh + 2 * b:.1f}px;'
            f'border-radius:{r:.1f}px;padding:{b:.1f}px;z-index:{z};box-shadow:0 {w * .06:.1f}px {w * .14:.1f}px rgba(3,1,14,.7),'
            f'inset 0 0 0 {max(w * .003, 1):.1f}px #4A4275;{f"transform:rotate({rot}deg);" if rot else ""}">'
            f'<img src="file://{src}" style="width:{sw:.1f}px;height:{sh:.1f}px;border-radius:{r - b:.1f}px;display:block">'
            f'<i class="isl" style="width:{isl:.1f}px;height:{isl * .29:.1f}px;top:{b + sw * .028:.1f}px;margin-left:{-isl / 2:.1f}px"></i>'
            f'{shade}</div>')


def phone_height(w):
    return (w - 2 * w * .032) * CAP_H / CAP_W + 2 * w * .032


def screen_scale(w):
    """Screen pixels per capture pixel in a phone [w] wide."""
    return (w - 2 * w * .032) / CAP_W


PUFF_FEET = .893  # the SVGs' feet, as a share of their box's height


def puff(kind, cx, feet, size, flip=False, z=6):
    """Puff of [size] standing with his feet at y [feet]."""
    t = 'transform:scaleX(-1);' if flip else ''
    return (f'<img src="file://{ART}/puff_{kind}.svg" style="position:absolute;left:{cx - size / 2:.1f}px;'
            f'top:{feet - PUFF_FEET * size:.1f}px;width:{size:.1f}px;height:{size:.1f}px;z-index:{z};{t}'
            f'filter:drop-shadow(0 {size * .06:.1f}px {size * .07:.1f}px rgba(3,1,14,.55))">')


def glow(cx, cy, rx, ry, a=.3, color='156,123,255', z=2):
    return (f'<div style="position:absolute;z-index:{z};left:{cx - rx:.1f}px;top:{cy - ry:.1f}px;width:{2 * rx:.1f}px;'
            f'height:{2 * ry:.1f}px;background:radial-gradient(50% 50% at 50% 50%,rgba({color},{a}),rgba({color},0))"></div>')


CSS = """html,body{margin:0;padding:0;background:#0E0A27}
.bg{position:absolute;left:0;top:0}
.ph{position:absolute;background:#0B0820;box-sizing:border-box}
.ph .isl{position:absolute;left:50%;background:#000;border-radius:999px}"""


def shoot(html, png, w, h, work):
    """Renders [html] at w x h to [png]: RGB, no alpha."""
    os.makedirs(work, exist_ok=True)
    path = f'{work}/{os.path.basename(png)[:-4]}.html'
    with open(path, 'w') as f:
        f.write(html)
    subprocess.run([CHROME, '--headless=new', '--disable-gpu', '--hide-scrollbars', '--allow-file-access-from-files',
                    f'--user-data-dir={work}/chrome', '--force-device-scale-factor=1', f'--window-size={w},{h}',
                    '--virtual-time-budget=4000', f'--screenshot={png}', f'file://{path}'],
                   stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, check=True)
    Image.open(png).convert('RGB').crop((0, 0, w, h)).save(png)


def rng(seed):
    return random.Random(seed)
