"""Composes one language's eight 1320x2868 store screenshots, direction C.

python3 tool/store/compose.py <lang> [screen...]
python3 tool/store/compose.py --wallpaper
Reads store/screenshots/captures/<lang>/<capture>.png (1206x2622) with the
boxes capture.py saved beside each (<capture>.json), and captions.json;
writes store/screenshots/<lang>/NN_<screen>.png, RGB. --wallpaper writes
store/screenshots/lock_wallpaper.png, the night the simulator's lock
screen shows. Needs Google Chrome (headless). Procedure:
workflow/store-screenshots.md.

The phone is wider than the frame and slides so its screen's own part
(found per language from the boxes) sits right under the caption; the
garden's sky, moon and hills fill the top, Puff changes pose and place.
"""
import json
import os
import re
import sys

from PIL import Image

import scene as sc

CAPS = f'{sc.APP}/store/screenshots/captures'
WORK = f'{sc.APP}/build/store/work'
FONTS = f'{sc.APP}/build/store/fonts'  # tool/store/fonts.sh

W, H = 390, 2868 / (1320 / 390)  # the stage, drawn 1320 wide
SCALE = 1320 / 390
PHONE_W = 440  # wider than the stage: its sides run off the edges
TOP = 262  # a phone shown from its top
PART_AT = 306  # where a screen's part starts, under the caption and the hills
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
# Free fonts for the scripts Nunito lacks (fetched by tool/store/fonts.sh),
# each with the system font that stands in until they are there. Separate
# Chinese and Japanese fonts keep each region's own glyph forms.
SCRIPT_FONT = {
    'el': ('Noto Sans', ['NotoSans[wdth,wght].ttf'], 'Helvetica Neue'),
    'ar': ('Baloo Bhaijaan 2', ['BalooBhaijaan2[wght].ttf'], 'Geeza Pro'),
    'he': ('Rubik', ['Rubik[wght].ttf'], 'Arial Hebrew'),
    'hi': ('Baloo 2', ['Baloo2[wght].ttf'], 'Kohinoor Devanagari'),
    'th': ('Mitr', ['Mitr-Medium.ttf', 'Mitr-SemiBold.ttf'], 'Thonburi'),
    'ja': ('M PLUS Rounded 1c', ['MPLUSRounded1c-Medium.ttf', 'MPLUSRounded1c-ExtraBold.ttf'], 'Hiragino Maru Gothic ProN'),
    'ko': ('Noto Sans KR', ['NotoSansKR[wght].ttf'], 'Apple SD Gothic Neo'),
    'zh-Hans': ('Noto Sans SC', ['NotoSansSC[wght].ttf'], 'PingFang SC'),
    'zh-Hant': ('Noto Sans TC', ['NotoSansTC[wght].ttf'], 'PingFang TC'),
}
NUNITO = {400: 'Regular', 600: 'SemiBold', 700: 'Bold', 800: 'ExtraBold'}


def script_font(lang):
    """(family, @font-face rules, missing files) for [lang]'s script."""
    if lang not in SCRIPT_FONT:
        return None, '', []
    family, files, _ = SCRIPT_FONT[lang]
    missing = [f for f in files if not os.path.exists(f'{FONTS}/{f}')]
    rules = ''
    for f in files:
        weight = '100 900' if '[' in f else {'Medium': 500, 'SemiBold': 600, 'Bold': 700, 'ExtraBold': 800}[
            re.search(r'-(\w+)\.ttf', f).group(1)]
        rules += f'@font-face{{font-family:"{family}";font-weight:{weight};src:url("file://{FONTS}/{f}")}}'
    return family, rules, missing


def css(lang):
    family, rules, _ = script_font(lang)
    stack = ['Nunito'] + ([f'"{family}"', f'"{SCRIPT_FONT[lang][2]}"'] if family else []) + ['sans-serif']
    faces = ''.join(f'@font-face{{font-family:Nunito;font-weight:{w};src:url("file://{sc.APP}/assets/fonts/Nunito-{n}.ttf")}}'
                    for w, n in NUNITO.items())
    return f"""{faces}{rules}
{sc.CSS}
.out{{width:1320px;height:2868px;overflow:hidden;position:relative}}
.ss{{width:{W}px;height:{H}px;position:absolute;left:0;top:0;transform-origin:0 0;transform:scale({SCALE});overflow:hidden;
  background:#1B1340;font-family:{','.join(stack)};-webkit-font-smoothing:antialiased}}
.layer{{position:absolute;left:0;top:0}}
.cap{{position:absolute;left:28px;top:52px;width:290px;z-index:9;color:#fff}}
.cap[dir=rtl]{{left:auto;right:28px;text-align:right}}
.cap h3{{margin:0;font-size:36px;line-height:1.08;font-weight:800;letter-spacing:-.01em}}
.cap p{{margin:10px 0 0;font-size:16px;line-height:1.3;font-weight:600;color:#CFC8F2}}
html[lang=ko] .cap{{word-break:keep-all}}
html[lang=ja] .cap,html[lang^=zh] .cap{{word-break:auto-phrase;line-break:strict}}
.cap[dir=rtl] h3,html[lang=th] .cap h3,html[lang=hi] .cap h3{{letter-spacing:0;line-height:1.2}}"""


def mirror(x, rtl):
    return W - x if rtl else x


def top_band(seed, rtl, moon_at, mirror_x):
    """The sky over the phone's top: stars clear of the caption, the moon and
    the garden's far hills, fading out into the screen below."""
    r = sc.rng(seed)
    h = 312
    keep = (0, 30, 330, 205) if not rtl else (60, 30, W, 205)
    fade = sc.uid('fd')
    body = (f'<defs><linearGradient id="{fade}" x1="0" y1="0" x2="0" y2="1">'
            f'<stop offset="{288 / h:.3f}" stop-color="#fff"/><stop offset="1" stop-color="#fff" stop-opacity="0"/></linearGradient>'
            f'<mask id="{fade}m"><rect width="{W}" height="{h}" fill="url(#{fade})"/></mask></defs>'
            f'<g mask="url(#{fade}m)">'
            + sc.sky(W, h, top='#0E0A27', mid='#1D1546', low='#33246B', mid_at=.5)
            + sc.stars(r, 70, W, 240, S, keep_out=keep)
            + sc.moon(mirror_x(moon_at[0]), moon_at[1], moon_at[2])
            + sc.hills(r, W, h, 236, S * .55, seed, glow_x=mirror_x(320), layers=2, flies=False)
            + sc.fireflies(r, 5, 0, W, 215, 270, S) + '</g>')
    return f'<div class="layer" style="z-index:5">{sc.svg(W, h, body, cls="")}</div>'


def ground(seed):
    """The near hills along the bottom edge, over the phone."""
    r = sc.rng(seed + 50)
    h, y0 = 130, H - 130
    shade = sc.uid('gs')
    body = (f'<defs><linearGradient id="{shade}" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#0E0A27" stop-opacity="0"/>'
            f'<stop offset=".55" stop-color="#0E0A27" stop-opacity=".55"/></linearGradient></defs>'
            f'<rect width="{W}" height="{h}" fill="url(#{shade})"/>'
            + sc.hill(W, h, 82, 7, 2.2, seed, '#2A1F5C')
            + sc.fireflies(r, 5, 0, W, 70, 100, S)
            + sc.hill(W, h, 104, 5, 2.9, seed + 2, '#160F35'))
    return f'<div class="layer" style="top:{y0:.1f}px;z-index:6">{sc.svg(W, h, body, cls="")}</div>', y0


def boxes(caps, capture):
    """The capture's part boxes: its own (capture.py), else the defaults."""
    path = f'{caps}/{capture}.json'
    own = json.load(open(path)).get('parts', {}) if os.path.exists(path) else {}
    return {**DEFAULT_PARTS.get(capture, {}), **own}, bool(own)


def stage(lang, key, i, caps, caption):
    spec = SCREENS[key]
    rtl = lang in RTL
    mx = lambda x: mirror(x, rtl)  # noqa: E731
    src = f'{caps}/{spec["capture"]}.png'
    parts, own = boxes(caps, spec['capture'])
    k = sc.screen_scale(PHONE_W)
    bezel = PHONE_W * .032
    ph = sc.phone_height(PHONE_W)
    if 'part' in spec:
        top = spec.get('at', PART_AT) - bezel - parts[spec['part']][1] * k
    elif 'hide' in spec:  # the box's top goes under the bottom hills
        top = H - 35 - bezel - parts[spec['hide']][1] * k
    else:
        top = TOP
    top = max(H - ph, min(TOP, top))
    pose, place, size, flip = spec['puff']
    html = sc.phone(src, W / 2, top, PHONE_W, z=3)
    where, side = place.split('-')
    x = {'left': 66, 'middle': 236, 'right': 343}[side]
    moon_at = (354, 62, 13)  # beside the headline, clear of its box
    html += top_band(20 + i, rtl, moon_at, mx)
    if where == 'ridge':
        html += sc.puff(pose, mx(x), 248, size, flip=flip != rtl, z=7)
    if where == 'ground' or 'hide' in spec:
        g, y0 = ground(30 + i)
        html += g
        if where == 'ground':
            html += sc.puff(pose, mx(x), y0 + 100, size, flip=flip != rtl, z=7)
    head, sub = caption[key]
    html += f'<div class="cap"{" dir=rtl" if rtl else ""}><h3>{head}</h3><p>{sub}</p></div>'
    notes = []
    if not own and spec['capture'] in DEFAULT_PARTS and key != 'lock':
        notes.append(f'{key}: no boxes beside {spec["capture"]}.png, the English ones are used')
    return html, notes


def page(lang, body):
    return (f'<!DOCTYPE html><html lang="{HTML_LANG.get(lang, lang)}"><meta charset="utf-8"><style>{css(lang)}</style>'
            f'<div class="out"><div class="ss">{body}</div></div></html>')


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
    _, _, missing = script_font(lang)
    if missing:
        print(f'warning: {lang} drawn in {SCRIPT_FONT[lang][2]}, a stand-in: run tool/store/fonts.sh for '
              + ', '.join(missing), file=sys.stderr)
    if wallpaper_check(caps) is False:
        print(f'warning: {lang} lock: not the night wallpaper; set it and take lock again', file=sys.stderr)
    names = []
    for i, key in enumerate(ORDER):
        name = f'{i + 1:02d}_{key}.png'
        names.append(name)
        if only and key not in only:
            continue
        body, notes = stage(lang, key, i, caps, caption)
        for n in notes:
            print(f'warning: {lang} {n}', file=sys.stderr)
        sc.shoot(page(lang, body), f'{out}/{name}', 1320, 2868, work)
        print(f'{out}/{name}')
    if not only:  # a set from an older order would otherwise stay beside this one
        for f in os.listdir(out):
            if re.fullmatch(r'\d\d_\w+\.png', f) and f not in names:
                os.remove(f'{out}/{f}')


if __name__ == '__main__':
    if sys.argv[1:] == ['--wallpaper']:
        wallpaper()
    else:
        main(sys.argv[1], sys.argv[2:])
