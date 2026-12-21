"""Composes one language's eight 1320x2868 store screenshots, direction C.

python3 tool/store/compose.py <lang> [screen...]
python3 tool/store/compose.py --wallpaper
python3 tool/store/compose.py --sheet <lang>...
Reads store/screenshots/captures/<lang>/<capture>.png (1206x2622) with the
boxes capture.py saved beside each (<capture>.json), and captions.json;
writes store/screenshots/<lang>/NN_<screen>.png, RGB. --wallpaper writes
store/screenshots/lock_wallpaper.png, the night the simulator's lock
screen shows. --sheet puts each set's eight side by side, small, in
build/store/sheets/<lang>.png, to look at. Needs Google Chrome (headless). Procedure:
workflow/store-screenshots.md.

The phone is wider than the frame and slides so its screen's own part
(found per language from the boxes) sits right under the caption; the
garden's sky, moon and hills fill the top, Puff changes pose and place.
A caption longer than two lines each moves the scene under it down. The
phone then moves a little, or the bottom hills come in, so that no line
of the screen is cut at the bottom and the tab bar shows whole or not at
all, and none passes behind Puff on the bottom hills where a place
allows it; the top hills reach down over a line their fade would cut.
Chinese and Thai captions break only between words, keeping a clause
whole when it fits a line.
"""
import json
import os
import re
import subprocess
import sys

import numpy as np
from PIL import Image

import scene as sc

CAPS = f'{sc.APP}/store/screenshots/captures'
WORK = f'{sc.APP}/build/store/work'

W, H = 390, 2868 / (1320 / 390)  # the stage, drawn 1320 wide
SCALE = 1320 / 390
PHONE_W = 440  # wider than the stage: its sides run off the edges
TOP = 262  # a phone shown from its top
PART_AT = 306  # where a screen's part starts, under the caption and the hills
RIDGE = 236  # the top hills' crest; Puff stands 12 below it
FADE = 288, 312  # the top hills over the phone: opaque down to the first, clear from the second
FADE_H = FADE[1] - FADE[0]
GROUND = H - 130  # the bottom hills' layer's top
NEAR = 82, 7, 2.2  # their front hill under it: base, height, waves
UP, DOWN = 12, (30, 60)  # the most the phone moves to keep a line whole; down: from its top, from a part
CLEAR = 3, -1  # how far a row keeps from the frame's edge (its faint ink is not in the row), may reach into a hill
TABS = {'/', '/journal', '/insights', '/sounds'}  # the routes with the tab bar
TAB_BAR = 2370, 2513  # its top line and its labels' bottom, in capture pixels
S = .8  # the scene's scale on the stage

ORDER = ['report', 'wake', 'clip', 'sounds', 'insights', 'factors', 'lock', 'journal']

# capture: its file; part: the box placed at PART_AT (or [at] for the lock
# screen's Live Activity); hide: the box sent under the bottom hills;
# puff: (pose, place, size, flip) with place 'ridge-' or 'ground-' and a side
# or the middle: on the top hills, under the caption's two lines, or on the
# bottom hills over the phone.
SCREENS = {
    'report': dict(capture='report', puff=('happy', 'ridge-right', 86, False)),
    'wake': dict(capture='setup', part='alarm', puff=('waking', 'ground-left', 112, False)),
    'clip': dict(capture='clip', hide='delete', puff=('asleep', 'ridge-left', 80, True)),
    'sounds': dict(capture='sounds', puff=('sleepy', 'ridge-middle', 74, False)),
    'insights': dict(capture='insights_month', part='score', puff=('celebrating', 'ridge-right', 92, False)),
    'factors': dict(capture='factors', part='factors', puff=('idle', 'ridge-left', 78, True)),
    'lock': dict(capture='lock', part='activity', at=420, puff=('asleep', 'ridge-middle', 80, False)),
    'journal': dict(capture='journal', puff=('happy', 'ground-right', 104, True)),
}

# The English captures' boxes, for a capture without its own.
DEFAULT_PARTS = {
    'setup': {'alarm': [0, 1456, 1206, 1964]},
    'clip': {'sheet': [0, 1611, 1206, 2622], 'delete': [60, 2361, 1146, 2520]},
    'insights_month': {'score': [0, 760, 1206, 1400]},
    'factors': {'factors': [0, 970, 1206, 2276]},
    'lock': {'activity': [35, 2024, 1171, 2236]},  # system UI: never in the app's boxes
}

RTL = {'ar', 'he'}
HTML_LANG = {'pt': 'pt-BR', 'zh-Hant': 'zh-Hant-TW', 'zh-Hans': 'zh-Hans-CN', 'pt-PT': 'pt-PT',
             'es-MX': 'es-MX', 'fr-CA': 'fr-CA'}
# The scripts Nunito lacks take macOS's fonts, the ones the app falls back
# to on an iPhone: (CSS family, its file and face for check_captions.py).
# system-ui is the system's own cascade (SF Arabic, SF Hebrew, SF Pro).
SF = '/System/Library/Fonts'
SYSTEM_FONT = {
    'ar': ('system-ui', f'{SF}/SFArabic.ttf', 0),
    'he': ('system-ui', f'{SF}/SFHebrew.ttf', 0),
    'el': ('system-ui', f'{SF}/SFNS.ttf', 0),
    'hi': ('"Kohinoor Devanagari"', f'{SF}/Kohinoor.ttc', 0),
    'th': ('Thonburi', f'{SF}/Supplemental/Thonburi.ttc', 0),
    'ja': ('"Hiragino Sans"', f'{SF}/ヒラギノ角ゴシック W6.ttc', 0),
    'ko': ('"Apple SD Gothic Neo"', f'{SF}/AppleSDGothicNeo.ttc', 0),
    'zh-Hans': ('"PingFang SC"', '/System/Library/PrivateFrameworks/FontServices.framework/Versions/A/Resources/Reserved/PingFangUI.ttc', 0),
    'zh-Hant': ('"PingFang TC"', '/System/Library/PrivateFrameworks/FontServices.framework/Versions/A/Resources/Reserved/PingFangUI.ttc', 1),
}
NUNITO = {400: 'Regular', 600: 'SemiBold', 700: 'Bold', 800: 'ExtraBold'}


def css(lang):
    stack = ['Nunito'] + ([SYSTEM_FONT[lang][0]] if lang in SYSTEM_FONT else []) + ['sans-serif']
    faces = ''.join(f'@font-face{{font-family:Nunito;font-weight:{w};src:url("file://{sc.APP}/assets/fonts/Nunito-{n}.ttf")}}'
                    for w, n in NUNITO.items())
    return f"""{faces}
{sc.CSS}
.out{{width:1320px;height:2868px;overflow:hidden;position:relative}}
.ss{{width:{W}px;height:{H}px;position:absolute;left:0;top:0;transform-origin:0 0;transform:scale({SCALE});overflow:hidden;
  background:#1B1340;-webkit-font-smoothing:antialiased}}
.layer{{position:absolute;left:0;top:0}}
.cap{{position:absolute;left:28px;top:52px;width:290px;z-index:9;color:#fff;font-family:{','.join(stack)}}}
.cap[dir=rtl]{{left:auto;right:28px;text-align:right}}
.cap h3{{margin:0;font-size:36px;line-height:1.08;font-weight:800;letter-spacing:-.01em;text-wrap:balance}}
.cap p{{margin:10px 0 0;font-size:16px;line-height:1.3;font-weight:600;color:#CFC8F2;text-wrap:balance}}
html[lang=ko] .cap{{word-break:keep-all}}
html[lang=ja] .cap,html[lang^=zh] .cap{{word-break:auto-phrase;line-break:strict}}
.cap[dir=rtl] h3,html[lang=th] .cap h3,html[lang=hi] .cap h3{{letter-spacing:0;line-height:1.2}}"""


def mirror(x, rtl):
    return W - x if rtl else x


def top_band(seed, rtl, moon_at, mirror_x, dy, end):
    """The sky over the phone's top: stars clear of the caption, the moon and
    the garden's far hills [dy] lower than under a two-line caption, fading
    out into the screen below down to [end]."""
    r = sc.rng(seed)
    h = end
    keep = (0, 30, 330, 205 + dy) if not rtl else (60, 30, W, 205 + dy)
    fade = sc.uid('fd')
    body = (f'<defs><linearGradient id="{fade}" x1="0" y1="0" x2="0" y2="1">'
            f'<stop offset="{(h - FADE_H) / h:.3f}" stop-color="#fff"/><stop offset="1" stop-color="#fff" stop-opacity="0"/></linearGradient>'
            f'<mask id="{fade}m"><rect width="{W}" height="{h}" fill="url(#{fade})"/></mask></defs>'
            f'<g mask="url(#{fade}m)">'
            + sc.sky(W, h, top='#0E0A27', mid='#1D1546', low='#33246B', mid_at=.5)
            + sc.stars(r, 70, W, 240 + dy, S, keep_out=keep)
            + sc.moon(mirror_x(moon_at[0]), moon_at[1], moon_at[2])
            + sc.hills(r, W, h, RIDGE + dy, S * .55, seed, glow_x=mirror_x(320), layers=2, flies=False)
            + sc.fireflies(r, 5, 0, W, 215 + dy, 270 + dy, S) + '</g>')
    return f'<div class="layer" style="z-index:5">{sc.svg(W, h, body, cls="")}</div>'


def ground(seed):
    """The near hills along the bottom edge, over the phone."""
    r = sc.rng(seed + 50)
    h, y0 = 130, GROUND
    shade = sc.uid('gs')
    body = (f'<defs><linearGradient id="{shade}" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#0E0A27" stop-opacity="0"/>'
            f'<stop offset=".55" stop-color="#0E0A27" stop-opacity=".55"/></linearGradient></defs>'
            f'<rect width="{W}" height="{h}" fill="url(#{shade})"/>'
            + sc.hill(W, h, *NEAR, seed, '#2A1F5C')
            + sc.fireflies(r, 5, 0, W, 70, 100, S)
            + sc.hill(W, h, 104, 5, 2.9, seed + 2, '#160F35'))
    return f'<div class="layer" style="top:{y0:.1f}px;z-index:6">{sc.svg(W, h, body, cls="")}</div>', y0


def boxes(caps, capture):
    """The capture's part boxes: its own (capture.py), else the defaults."""
    path = f'{caps}/{capture}.json'
    own = json.load(open(path)).get('parts', {}) if os.path.exists(path) else {}
    return {**DEFAULT_PARTS.get(capture, {}), **own}, bool(own)


def rows(src, route):
    """The capture's rows of text and icons as (top, bottom, left, right) in
    capture pixels: where pixels stand out from their row's median, without
    runs under 8 px (the scenes' stars). The tab bar is one row."""
    a = np.asarray(Image.open(src).convert('L'), dtype=np.int16)[:, 40:sc.CAP_W - 40:2]
    ink = np.abs(a - np.median(a, axis=1, keepdims=True)) > 40
    runs = []
    for y in np.flatnonzero(ink.sum(axis=1) >= 6):
        if runs and y - runs[-1][1] <= 6:
            runs[-1][1] = int(y)
        else:
            runs.append([int(y), int(y)])
    out = []
    for t, b in runs:
        if b - t >= 8:
            xs = np.flatnonzero(ink[t:b + 1].any(axis=0))
            out.append((t, b, 40 + 2 * int(xs[0]), 40 + 2 * int(xs[-1])))
    if route in TABS:
        out = [r for r in out if r[1] < TAB_BAR[0]] + [(*TAB_BAR, 0, sc.CAP_W)]
    return out


def cards(src):
    """The capture's cards as (top, bottom): where both sides just inside a
    card's edges differ from the page beside them, 150 px or more."""
    a = np.asarray(Image.open(src).convert('L'), dtype=np.int16)
    col = lambda x: a[:, x:x + 10].mean(axis=1)  # noqa: E731
    on = (np.abs(col(100) - col(20)) > 6) & (np.abs(col(1096) - col(1176)) > 6)
    runs = []
    for y in np.flatnonzero(on):
        if runs and y - runs[-1][1] <= 2:
            runs[-1][1] = int(y)
        else:
            runs.append([int(y), int(y)])
    return [(t, b) for t, b in runs if b - t >= 150]


def fit(top, runs, blocks, seed, has_ground, hide, part, dy, shifts, stand=None):
    """The first of [shifts] that moves the phone so that no row is cut by
    the frame's bottom edge or the bottom hills (of [seed]) nor passes
    behind Puff standing on them in the box [stand], the [hide] box
    stays under the hills and the [part] whole above them; the bottom hills
    come in when no shift does without them. A screen that runs under the
    top hills ([part] or [hide]) has them reach down over a row their fade
    would cut and over what their opaque part leaves of a card ([blocks])
    when no row is left in it. Returns (top, bottom hills, the top hills'
    end), or None."""
    k, bezel = sc.screen_scale(PHONE_W), PHONE_W * .032
    left = W / 2 - PHONE_W / 2 + bezel

    def edge(x0, x1, g):  # the highest and lowest the bottom cover comes over x0..x1
        if not g:
            return H, H
        xs = np.arange(max(0, left + x0 * k), min(W, left + x1 * k) + 1, 2)
        tops = [GROUND + sc.hill_top(W, x, *NEAR, seed) for x in xs] or [H]
        return min(tops), max(tops)
    for g in ([True] if has_ground else [False, True]):
        cover = [(r, edge(r[2], r[3], g)) for r in runs]
        under = edge(*hide[::2], g)[1] if hide else 0
        bottom = edge(*part[::2], g)[0] if part else H
        for s in shifts:
            y = lambda c: top + s + bezel + c * k  # noqa: E731
            if any(y(r[0]) - CLEAR[g] < hi and y(r[1]) + CLEAR[g] > lo for r, (lo, hi) in cover):
                continue
            if stand and g and any(left + r[2] * k < stand[1] and left + r[3] * k > stand[0]
                                   and y(r[0]) < min(stand[3], lo) and y(r[1]) > stand[2] for r, (lo, hi) in cover):
                continue
            if hide and y(hide[1]) < under or part and y(part[3]) > bottom:
                continue
            end = FADE[1] + dy
            if part or hide:
                def cut(e):
                    o = e - FADE_H
                    return ([r[1] for r in runs if y(r[0]) < e and y(r[1]) > o]
                            + [b for t, b in blocks if y(t) < o < y(b)
                               and not any(t <= r[0] and r[1] <= b and y(r[1]) > o for r in runs)])
                while cut(end):
                    end = y(max(cut(end))) + 4 + FADE_H
                if part and end - FADE_H > y(part[1]) + 8:
                    continue
            return top + s, g, end
    return None


def stage(lang, key, i, caps, caption, dy):
    """One frame's page; [dy] is how much taller than two lines each its
    caption is set."""
    spec = SCREENS[key]
    rtl = lang in RTL
    mx = lambda x: mirror(x, rtl)  # noqa: E731
    src = f'{caps}/{spec["capture"]}.png'
    parts, own = boxes(caps, spec['capture'])
    k = sc.screen_scale(PHONE_W)
    bezel = PHONE_W * .032
    ph = sc.phone_height(PHONE_W)
    hide, part = parts.get(spec.get('hide')), parts.get(spec.get('part'))
    if part:
        top = spec.get('at', PART_AT) + dy - bezel - part[1] * k
    elif hide:  # the box's top goes under the bottom hills
        top = H - 35 - bezel - hide[1] * k
    else:
        top = TOP + dy
    top = max(H - ph, min(TOP + dy, top))
    pose, place, size, flip = spec['puff']
    where, side = place.split('-')
    notes = []
    end, has_ground = FADE[1] + dy, where == 'ground' or bool(hide)
    x = {'left': 66, 'middle': 236, 'right': 343}[side]
    feet = GROUND + 100
    stand = ((mx(x) - .37 * size, mx(x) + .37 * size, feet - .6 * size, feet)  # what of Puff's box he fills
             if where == 'ground' else None)
    if key != 'lock':  # the lock screen's wallpaper would read as rows
        meta = f'{caps}/{spec["capture"]}.json'
        route = json.load(open(meta)).get('route') if os.path.exists(meta) else None
        moves = sorted(range(0 if part else -UP, DOWN[bool(part)] + 1), key=lambda s: (abs(s), s < 0))
        args = top, rows(src, route), cards(src), 30 + i, has_ground, hide, part, dy, moves
        clear = stand and fit(*args, stand)
        placed = clear or fit(*args)
        if stand and placed and not clear:
            notes.append(f'{key}: a line of the screen passes behind Puff')
        if placed:
            top, has_ground, end = placed
        else:
            notes.append(f'{key}: no place keeps every line of the screen whole')
    out = sc.phone(src, W / 2, top, PHONE_W, z=3)
    moon_at = (354, 62, 13)  # beside the headline, clear of its box
    out += top_band(20 + i, rtl, moon_at, mx, dy, end)
    if where == 'ridge':
        out += sc.puff(pose, mx(x), RIDGE + 12 + dy, size, flip=flip != rtl, z=7)
    if has_ground:
        g, y0 = ground(30 + i)
        out += g
        if where == 'ground':
            out += sc.puff(pose, mx(x), feet, size, flip=flip != rtl, z=7)
    head, sub = caption[key]
    out += f'<div class="cap"{" dir=rtl" if rtl else ""}><h3>{head}</h3><p>{sub}</p></div>'
    if not own and spec['capture'] in DEFAULT_PARTS and key != 'lock':
        notes.append(f'{key}: no boxes beside {spec["capture"]}.png, the English ones are used')
    return out, notes


def overflow(lang, caption, work):
    """Per screen, how much taller than two lines each its caption is set,
    in stage pixels, measured in headless Chrome."""
    rtl = ' dir=rtl' if lang in RTL else ''
    blocks = ''.join(f'<div class="cap" data-key="{key}" style="position:relative;top:0"{rtl}>'
                     f'<h3>{caption[key][0]}</h3><p>{caption[key][1]}</p></div>' for key in ORDER)
    script = ('<script>document.fonts.ready.then(()=>{const r=[];'
              'const over=e=>{const lh=parseFloat(getComputedStyle(e).lineHeight);'
              'return Math.max(0,Math.round(e.getBoundingClientRect().height/lh)-2)*lh};'
              'document.querySelectorAll("[data-key]").forEach(b=>'
              'r.push(b.dataset.key+"="+(over(b.querySelector("h3"))+over(b.querySelector("p")))));'
              'document.getElementById("r").textContent="OVER["+r.join(";")+"]"})</script>')
    os.makedirs(work, exist_ok=True)
    path = f'{work}/overflow.html'
    with open(path, 'w') as f:
        f.write(f'<!DOCTYPE html><html lang="{HTML_LANG.get(lang, lang)}"><meta charset="utf-8"><style>{css(lang)}</style>'
                f'<body>{blocks}<pre id="r"></pre>{PHRASES}{script}</body></html>')
    dom = subprocess.run([sc.CHROME, '--headless=new', '--disable-gpu', '--allow-file-access-from-files',
                          f'--user-data-dir={work}/chrome', '--virtual-time-budget=5000', '--dump-dom', f'file://{path}'],
                         capture_output=True, text=True, check=True).stdout
    found = re.search(r'OVER\[(.*?)\]', dom)
    if not found:
        sys.exit(f'{lang}: the captions did not measure')
    return {k: float(v) for k, v in (kv.split('=') for kv in found.group(1).split(';'))}


# Chinese keeps each clause (up to its punctuation) on one line when it
# fits there, else breaks before a word ICU finds of two characters or
# more; Thai keeps each phrase between its spaces on one line when it fits.
PHRASES = """<script>document.fonts.ready.then(()=>{const lang=document.documentElement.lang;
const span=(e,w,fill)=>{const s=document.createElement('span');fill(s);s.style.whiteSpace='nowrap';e.append(s);
if(s.offsetWidth>w)s.style.whiteSpace=''};
document.querySelectorAll('.cap h3,.cap p').forEach(e=>{const t=e.textContent,w=e.clientWidth;
if(lang.startsWith('zh')){e.textContent='';e.style.wordBreak='keep-all';
for(const c of t.match(/[^，。、：；！？]+[，。、：；！？]*/g)||[t]){span(e,w,s=>{
for(const g of new Intl.Segmenter(lang,{granularity:'word'}).segment(c)){
if(g.index&&g.isWordLike&&[...g.segment].length>1)s.append(document.createElement('wbr'));s.append(g.segment)}});
e.append(document.createElement('wbr'))}}
else if(lang==='th'){e.textContent='';t.split(' ').forEach((p,i)=>{if(i)e.append(' ');span(e,w,s=>s.append(p))})}})})</script>"""


def page(lang, body):
    return (f'<!DOCTYPE html><html lang="{HTML_LANG.get(lang, lang)}"><meta charset="utf-8"><style>{css(lang)}</style>'
            f'<div class="out"><div class="ss">{body}</div></div>{PHRASES}</html>')


def captions():
    return json.load(open(f'{sc.S}/captions.json'))


REGIONAL = ('pt-PT', 'es-MX', 'fr-CA')


def caption_for(lang):
    """A regional listing (pt-PT, es-MX, fr-CA) takes its language's set and
    overrides only the captions it words differently."""
    all_ = captions()
    if lang in REGIONAL:
        return {**all_.get(lang.split('-')[0], {}), **all_.get(lang, {})}
    return all_.get(lang, {})


def wallpaper_check(caps):
    """Whether the lock capture shows the night wallpaper: its sky, left of
    the clock, is the wallpaper's own colour."""
    lock = f'{caps}/lock.png'
    paper = f'{sc.APP}/store/screenshots/lock_wallpaper.png'
    if not (os.path.exists(lock) and os.path.exists(paper)):
        return None
    box = (40, 900, 240, 1300)
    a = Image.open(lock).convert('RGB').crop(box).resize((1, 1), Image.BOX).getpixel((0, 0))
    b = Image.open(paper).convert('RGB').crop(box).resize((1, 1), Image.BOX).getpixel((0, 0))
    return max(abs(x - y) for x, y in zip(a, b)) < 28


def wallpaper():
    """The lock screen's wallpaper, 1206x2622: the night garden, its moon
    clear of the clock and its hills below the Live Activity."""
    w, h, s = sc.CAP_W, sc.CAP_H, 2.4
    r = sc.rng(41)
    body = (sc.sky(w, h, mid='#22184F', low='#46307B', mid_at=.6) + sc.stars(r, 260, w, 2150, s)
            + sc.moon(930, 1020, 54) + sc.hills(r, w, h, 2340, s, 41, glow_x=420))
    out = f'{sc.APP}/store/screenshots/lock_wallpaper.png'
    sc.shoot(f'<!DOCTYPE html><html><meta charset="utf-8"><style>{sc.CSS}</style>{sc.svg(w, h, body)}</html>',
             out, w, h, f'{WORK}/wallpaper')
    print(out)


def main(lang, only):
    caps = os.environ.get('CAPS') or f'{CAPS}/{lang.split("-")[0] if lang in REGIONAL else lang}'
    out = os.environ.get('OUT') or f'{sc.APP}/store/screenshots/{lang}'
    work = f'{WORK}/{lang}'
    os.makedirs(out, exist_ok=True)
    caption = caption_for(lang)
    if wallpaper_check(caps) is False:
        print(f'warning: {lang} lock: not the night wallpaper; set it and take lock again', file=sys.stderr)
    over = overflow(lang, caption, work)
    names = []
    for i, key in enumerate(ORDER):
        name = f'{i + 1:02d}_{key}.png'
        names.append(name)
        if only and key not in only:
            continue
        body, notes = stage(lang, key, i, caps, caption, over[key])
        for n in notes:
            print(f'warning: {lang} {n}', file=sys.stderr)
        sc.shoot(page(lang, body), f'{out}/{name}', 1320, 2868, work)
        print(f'{out}/{name}')
    if not only:  # a set from an older order would otherwise stay beside this one
        for f in os.listdir(out):
            if re.fullmatch(r'\d\d_\w+\.png', f) and f not in names:
                os.remove(f'{out}/{f}')


def sheet(lang):
    """The set's eight in a row, 330 px wide each."""
    names = [f'{i + 1:02d}_{key}.png' for i, key in enumerate(ORDER)]
    w, h, gap = 330, round(330 * 2868 / 1320), 8
    out = Image.new('RGB', (len(names) * (w + gap) + gap, h + 2 * gap), 'white')
    for i, name in enumerate(names):
        shot = Image.open(f'{sc.APP}/store/screenshots/{lang}/{name}')
        out.paste(shot.convert('RGB').resize((w, h), Image.LANCZOS), (gap + i * (w + gap), gap))
    path = f'{sc.APP}/build/store/sheets/{lang}.png'
    os.makedirs(os.path.dirname(path), exist_ok=True)
    out.save(path)
    print(path)


if __name__ == '__main__':
    if sys.argv[1:] == ['--wallpaper']:
        wallpaper()
    elif sys.argv[1:2] == ['--sheet']:
        for lang in sys.argv[2:]:
            sheet(lang)
    elif sys.argv[1:] and not sys.argv[1].startswith('-'):
        main(sys.argv[1], sys.argv[2:])
    else:  # no language: `--help` once made a set named so
        sys.exit(__doc__)
