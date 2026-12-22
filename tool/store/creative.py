"""Renders the text-free App Store images every language shares:
store/creative/header.png (product page header, 3840x1646),
store/creative/search.png (search results image, 3840x2560) and the
promoted subscriptions' images, store/creative/subscription_yearly.png and
subscription_monthly.png (1024x1024), all RGB.

python3 tool/store/creative.py [header|search|subscription]
The phone shows store/screenshots/captures/en/report.png. Needs Google Chrome
(headless). The picks are in design/decisions.md › Store creative; the
options are drawn in design/canvas/store-creative.html.
"""
import math
import os
import sys

import scene as sc

OUT = f'{sc.APP}/store/creative'
WORK = f'{sc.APP}/build/store/work/creative'
REPORT = f'{sc.APP}/store/screenshots/captures/en/report.png'

# name: (width, height, Apple's art safe area x, y, w, h)
SIZE = {'header': (3840, 1646, (1097, 493, 1646, 661)),
        'search': (3840, 2560, (836, 765, 2168, 1030))}


def header():
    """H1: the garden, Puff asleep on the hill under the moon, the night's
    stages as a line in the sky. Puff and the moon stay in the safe area's
    upper part, clear of the icon, name and button laid over its foot."""
    w, h, _ = SIZE['header']
    s = 2.2
    r = sc.rng(3)
    body = (sc.sky(w, h) + sc.stars(r, 560, w, 1050, s)
            + sc.moon(1520, 600, 84)
            + sc.ribbon(1260, 2700, 270, 420, s)
            + sc.hills(r, w, h, 990, s, 3, glow_x=2250))
    return sc.svg(w, h, body) + sc.glow(2250, 890, 560, 240, .34) + sc.puff('asleep', 2250, 975, 520)


def search():
    """S2: Puff asleep, the night's stages flowing from him into the report.
    The report and the moon stay whole in the iPhone's view (about the safe
    area's width at 3:2)."""
    w, h, _ = SIZE['search']
    s = 2.6
    r = sc.rng(13)
    seq = [(0, .3), (1, 1), (2, 1.4), (1, .7), (2, 1), (1, 1.2), (0, .2), (1, 1), (2, .6), (1, 1.1), (0, .3)]
    body = (sc.sky(w, h) + sc.stars(r, 760, w, 1800, s)
            + sc.moon(1180, 900, 80)
            + sc.ribbon(1330, 1880, 1010, 1170, s, seq, width=6, glow=.5)
            + sc.hills(r, w, h, 1860, s, 13, glow_x=1300))
    return (sc.svg(w, h, body) + sc.glow(1290, 1640, 650, 290, .34)
            + sc.puff('asleep', 1290, 1800, 680, z=5)
            + sc.phone(REPORT, 2330, 640, 1060, rot=4, z=4))


# Promoted subscriptions (Apple: 1024x1024, flattened, square corners, no
# screenshot, not the app icon, little or no text). They are seen at about
# 64 px with the app icon over the lower left corner, so that corner holds
# nothing that matters and the two plans differ in shape and colour alone.
# The app icon is a crescent: the moons here are a full one and a half one.
SUB = 1024


def half_moon(cx, cy, r):
    """The first quarter: the right half lit, the rest faint, with its halo."""
    m, g = sc.uid('hm'), sc.uid('hmh')
    return (f'<defs><radialGradient id="{g}"><stop offset="0" stop-color="#FFE3A8" stop-opacity=".32"/>'
            f'<stop offset="1" stop-color="#FFE3A8" stop-opacity="0"/></radialGradient>'
            f'<mask id="{m}"><rect x="{cx}" y="{cy - r - 2}" width="{r + 2}" height="{2 * r + 4}" fill="#fff"/></mask></defs>'
            f'<circle cx="{cx}" cy="{cy}" r="{r * 3.4}" fill="url(#{g})"/>'
            f'<circle cx="{cx}" cy="{cy}" r="{r}" fill="#FFE3A8" opacity=".1"/>'
            f'<circle cx="{cx}" cy="{cy}" r="{r}" fill="#FFE3A8" mask="url(#{m})"/>')


def full_moon(cx, cy, r):
    """The full moon with its halo and soft seas."""
    g = sc.uid('fm')
    seas = ''.join(f'<circle cx="{cx + dx * r:.1f}" cy="{cy + dy * r:.1f}" r="{rr * r:.1f}" fill="#E8C27E" opacity=".32"/>'
                   for dx, dy, rr in ((-.32, -.2, .22), (.18, -.38, .14), (.28, .12, .2), (-.12, .36, .13)))
    return (f'<defs><radialGradient id="{g}"><stop offset="0" stop-color="#FFE3A8" stop-opacity=".42"/>'
            f'<stop offset="1" stop-color="#FFE3A8" stop-opacity="0"/></radialGradient></defs>'
            f'<circle cx="{cx}" cy="{cy}" r="{r * 2.2}" fill="url(#{g})"/>'
            f'<circle cx="{cx}" cy="{cy}" r="{r}" fill="#FFE3A8"/>{seas}')


def subscription(plan):
    """The garden under the moon, no Puff: the full moon for the year, the
    first quarter, as large, for the month."""
    r = sc.rng(51)
    body = sc.sky(SUB, SUB, mid='#2A1C5E', low='#4B3384', mid_at=.6) + sc.stars(r, 170, SUB, 760, .8)
    body += full_moon(560, 420, 255) if plan == 'yearly' else half_moon(560, 420, 255)
    body += sc.hills(r, SUB, SUB, 800, .8, 51, glow_x=600)
    return sc.svg(SUB, SUB, body)


ART = {'header': header, 'search': search}


def main(names, out=OUT):
    os.makedirs(out, exist_ok=True)
    for name in names or list(ART):
        if name == 'subscription':
            for plan in ('yearly', 'monthly'):
                art = subscription(plan)
                html = (f'<!DOCTYPE html><html><meta charset="utf-8"><style>{sc.CSS}</style>'
                        f'<div style="position:relative;overflow:hidden;width:{SUB}px;height:{SUB}px">{art}</div></html>')
                png = f'{out}/subscription_{plan}.png'
                sc.shoot(html, png, SUB, SUB, WORK)
                print(png)
            continue
        w, h, _ = SIZE[name]
        html = (f'<!DOCTYPE html><html><meta charset="utf-8"><style>{sc.CSS}</style>'
                f'<div style="position:relative;overflow:hidden;width:{w}px;height:{h}px">{ART[name]()}</div></html>')
        sc.shoot(html, f'{out}/{name}.png', w, h, WORK)
        print(f'{out}/{name}.png')


if __name__ == '__main__':
    main(sys.argv[1:])
