"""Renders the text-free App Store images every language shares:
store/creative/header.png (product page header, 3840x1646),
store/creative/search.png (search results image, 3840x2560) and the
promoted subscriptions' images, 1024x1024, a yearly and a monthly one in
each direction (subscription-<direction>-<plan>.png), all RGB.

python3 tool/store/creative.py [header|search|subscription-<a|b|c>...]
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
# The app icon is a crescent: none of these shows one.
SUB = 1024


def half_moon(cx, cy, r):
    """The first quarter: the right half lit, with its halo."""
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
    seas = ''.join(f'<circle cx="{cx + dx * r:.1f}" cy="{cy + dy * r:.1f}" r="{rr * r:.1f}" fill="#E8C27E" opacity=".45"/>'
                   for dx, dy, rr in ((-.32, -.2, .22), (.18, -.38, .14), (.28, .12, .2), (-.12, .36, .13)))
    return (f'<defs><radialGradient id="{g}"><stop offset="0" stop-color="#FFE3A8" stop-opacity=".42"/>'
            f'<stop offset="1" stop-color="#FFE3A8" stop-opacity="0"/></radialGradient></defs>'
            f'<circle cx="{cx}" cy="{cy}" r="{r * 2.2}" fill="url(#{g})"/>'
            f'<circle cx="{cx}" cy="{cy}" r="{r}" fill="#FFE3A8"/>{seas}')


def ring(cx, cy, r, width, parts, colors):
    """A ring of [parts] arcs with gaps, like the app's score ring split in
    months or weeks."""
    g = sc.uid('rg')
    gap = 9  # degrees
    out = (f'<defs><linearGradient id="{g}" x1="0" y1="0" x2="1" y2="1"><stop offset="0" stop-color="{colors[0]}"/>'
           f'<stop offset="1" stop-color="{colors[1]}"/></linearGradient></defs>'
           f'<circle cx="{cx}" cy="{cy}" r="{r}" fill="none" stroke="{colors[0]}" stroke-opacity=".16" stroke-width="{width * 3}"/>')
    for i in range(parts):
        a0 = math.radians(-90 + i * 360 / parts + gap / 2)
        a1 = math.radians(-90 + (i + 1) * 360 / parts - gap / 2)
        x0, y0, x1, y1 = cx + r * math.cos(a0), cy + r * math.sin(a0), cx + r * math.cos(a1), cy + r * math.sin(a1)
        large = 1 if (a1 - a0) > math.pi else 0
        out += (f'<path d="M{x0:.1f},{y0:.1f} A{r},{r} 0 {large} 1 {x1:.1f},{y1:.1f}" fill="none" stroke="url(#{g})"'
                f' stroke-width="{width}" stroke-linecap="round"/>')
    return out


def sub_moon(plan):
    """A: the garden under the moon, Puff asleep on the hill in front of it:
    a full moon for the year, a half moon for the month."""
    r = sc.rng(51)
    body = sc.sky(SUB, SUB, mid='#2A1C5E', low='#4B3384', mid_at=.6) + sc.stars(r, 150, SUB, 700, .8)
    body += full_moon(600, 430, 235) if plan == 'yearly' else half_moon(600, 400, 150)
    body += sc.hills(r, SUB, SUB, 780, .8, 51, glow_x=640)
    return sc.svg(SUB, SUB, body) + sc.puff('asleep', 610, 812, 400)


def sub_ring(plan):
    """B: Puff asleep inside a ring: twelve golden arcs for the year, four
    lilac ones (weeks) for the month."""
    r = sc.rng(52)
    gold = plan == 'yearly'
    body = (sc.sky(SUB, SUB, top='#120C30', mid='#22184F', low='#33236A', mid_at=.5) + sc.stars(r, 120, SUB, SUB, .8)
            + ring(560, 470, 318, 40, 12 if gold else 4, ('#FFD38A', '#F4A95C') if gold else ('#C9BBFF', '#8E7BF2')))
    return (sc.svg(SUB, SUB, body) + sc.glow(560, 560, 300, 170, .3)
            + sc.puff('asleep', 560, 650, 420))


def sub_sky(plan):
    """C: H1's garden with the night's stage line; the year at dawn, warm,
    the month at night, cool."""
    r = sc.rng(53)
    dawn = plan == 'yearly'
    body = (sc.sky(SUB, SUB, top='#1A1240', mid='#7A3F7E', low='#F2A26A', mid_at=.5) if dawn
            else sc.sky(SUB, SUB, mid='#261A57', low='#4B3384'))
    body += sc.stars(r, 60 if dawn else 170, SUB, 520 if dawn else 760, .8)
    if dawn:
        g = sc.uid('sun')
        body += (f'<defs><radialGradient id="{g}"><stop offset="0" stop-color="#FFE0A0" stop-opacity=".95"/>'
                 f'<stop offset=".25" stop-color="#FFC27A" stop-opacity=".6"/><stop offset="1" stop-color="#F2A26A" stop-opacity="0"/>'
                 f'</radialGradient></defs><circle cx="640" cy="720" r="420" fill="url(#{g})"/>'
                 f'<circle cx="640" cy="735" r="120" fill="#FFD890"/>')
    seq = [(0, .4), (1, 1.2), (2, 1.4), (1, 1), (2, 1), (1, 1.3), (0, .3), (1, 1.1), (0, .4)]
    body += sc.ribbon(220, 1000, 250, 370, .8, seq, width=10, glow=.55)
    body += sc.hills(r, SUB, SUB, 760, .8, 53, glow_x=640)
    return sc.svg(SUB, SUB, body) + sc.puff('asleep', 640, 790, 420)


SUBSCRIPTION = {'a': sub_moon, 'b': sub_ring, 'c': sub_sky}
ART = {'header': header, 'search': search}


def main(names, out=OUT):
    os.makedirs(out, exist_ok=True)
    for name in names or list(ART):
        if name.startswith('subscription-'):
            for plan in ('yearly', 'monthly'):
                art = SUBSCRIPTION[name.split('-')[1]](plan)
                html = (f'<!DOCTYPE html><html><meta charset="utf-8"><style>{sc.CSS}</style>'
                        f'<div style="position:relative;overflow:hidden;width:{SUB}px;height:{SUB}px">{art}</div></html>')
                png = f'{out}/{name}-{plan}.png'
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
