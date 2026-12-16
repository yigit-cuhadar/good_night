"""Renders the text-free App Store images every language shares:
store/creative/header.png (product page header, 3840x1646) and
store/creative/search.png (search results image, 3840x2560), RGB.

python3 tool/store/creative.py [header|search]
The phone shows store/screenshots/captures/en/report.png. Needs Google Chrome
(headless). The picks are in design/decisions.md › Store creative; the
options are drawn in design/canvas/store-creative.html.
"""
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


ART = {'header': header, 'search': search}


def main(names):
    os.makedirs(OUT, exist_ok=True)
    for name in names or list(ART):
        w, h, _ = SIZE[name]
        html = (f'<!DOCTYPE html><html><meta charset="utf-8"><style>{sc.CSS}</style>'
                f'<div style="position:relative;overflow:hidden;width:{w}px;height:{h}px">{ART[name]()}</div></html>')
        sc.shoot(html, f'{OUT}/{name}.png', w, h, WORK)
        print(f'{OUT}/{name}.png')


if __name__ == '__main__':
    main(sys.argv[1:])
