"""Checks every language's store captions against the screenshots' layout.

python3 tool/store/check_captions.py [lang...]
Sets each caption as compose.py does (same fonts, width and wrapping) in
headless Chrome and fails when a language lacks a caption of a screen in
compose.ORDER, a headline or a subline takes more than two lines, its font
has no glyph for a character, or a Chinese or Japanese caption holds a
character of the other script (simplified in zh-Hant or ja, traditional in
zh-Hans). A language whose own font is not fetched yet (tool/store/fonts.sh)
is measured in its stand-in and says so. Exits 1 on a failure.
"""
import html
import os
import re
import subprocess
import sys

from fontTools.ttLib import TTFont

import compose
import scene as sc

LINES = 2
LANGS = ['en', 'ar', 'ca', 'cs', 'da', 'de', 'el', 'es', 'fi', 'fr', 'he', 'hi', 'hr', 'hu', 'id', 'it', 'ja', 'ko',
         'ms', 'nb', 'nl', 'pl', 'pt', 'ro', 'ru', 'sk', 'sv', 'th', 'tr', 'uk', 'vi', 'zh-Hans', 'zh-Hant',
         'pt-PT', 'es-MX', 'fr-CA']

# Simplified forms and their traditional ones, for the words such captions use.
S2T = dict(zip('觉时间录声闹钟统计记个这们么会从让听说话动过还后发现学帮锁点趋势览线长质习惯压运层渐关开门问题体应价数据设选择简单轻响梦场风种为结视脑饮压惯边夜务转经历',
               '覺時間錄聲鬧鐘統計記個這們麼會從讓聽說話動過還後發現學幫鎖點趨勢覽線長質習慣壓運層漸關開門問題體應價數據設選擇簡單輕響夢場風種為結視腦飲壓慣邊夜務轉經歷'))
S2T = {k: v for k, v in S2T.items() if k != v}


def page(lang, caption):
    rtl = ' dir=rtl' if lang in compose.RTL else ''
    blocks = ''.join(
        f'<div data-key="{key}" style="position:relative;width:{compose.W}px;margin-bottom:8px">'
        f'<div class="cap" style="position:relative;top:0;left:28px"{rtl}><h3>{html.escape(caption[key][0])}</h3>'
        f'<p>{html.escape(caption[key][1])}</p></div></div>'
        for key in compose.ORDER)
    script = '''<script>document.fonts.ready.then(()=>{const r=[];
const lines=e=>Math.round(e.getBoundingClientRect().height/parseFloat(getComputedStyle(e).lineHeight));
document.querySelectorAll('[data-key]').forEach(b=>r.push(b.dataset.key+' '+lines(b.querySelector('h3'))+' '+lines(b.querySelector('p'))));
document.getElementById('r').textContent='RESULT['+r.join(';')+']'})</script>'''
    return (f'<!DOCTYPE html><html lang="{compose.HTML_LANG.get(lang, lang)}"><meta charset="utf-8">'
            f'<style>{compose.css(lang)}</style><body style="background:#1B1340">{blocks}<pre id="r"></pre>{script}</body></html>')


def fonts_of(lang):
    paths = [f'{sc.APP}/assets/fonts/Nunito-ExtraBold.ttf']
    if lang in compose.SCRIPT_FONT:
        family, files, _ = compose.SCRIPT_FONT[lang]
        paths += [f'{compose.FONTS}/{f}' for f in files if os.path.exists(f'{compose.FONTS}/{f}')]
    return [TTFont(p, fontNumber=0) for p in paths]


def glyph_gaps(lang, text, fonts):
    """Characters no font of [lang] draws (spaces and marks aside)."""
    cmaps = [f.getBestCmap() for f in fonts]
    script_fetched = len(fonts) > 1 or lang not in compose.SCRIPT_FONT
    gaps = set()
    for ch in text:
        if ch.isspace() or ord(ch) in (0x200C, 0x200D):
            continue
        if not any(ord(ch) in c for c in cmaps) and script_fetched:
            gaps.add(ch)
    return gaps


def main(langs):
    captions = compose.captions()
    work = f'{compose.WORK}/check'
    os.makedirs(work, exist_ok=True)
    failures, notes = [], []
    for lang in langs or LANGS:
        caption = compose.caption_for(lang)
        missing = [k for k in compose.ORDER if k not in caption]
        if lang not in captions and lang not in compose.REGIONAL:
            failures.append(f'{lang}: no captions')
            continue
        if missing:
            failures.append(f'{lang}: no caption for {", ".join(missing)}')
            continue
        _, _, absent = compose.script_font(lang)
        if absent:
            notes.append(f'{lang}: measured in {compose.SCRIPT_FONT[lang][2]}, its font is not fetched')
        path = f'{work}/{lang}.html'
        with open(path, 'w') as f:
            f.write(page(lang, caption))
        dom = subprocess.run([sc.CHROME, '--headless=new', '--disable-gpu', '--allow-file-access-from-files',
                              f'--user-data-dir={work}/chrome', '--virtual-time-budget=5000', '--dump-dom',
                              f'file://{path}'], capture_output=True, text=True, check=True).stdout
        found = re.search(r'RESULT\[(.*?)\]', dom)
        if not found:
            failures.append(f'{lang}: the page did not measure')
            continue
        for row in found.group(1).split(';'):
            key, head, sub = row.split()
            if int(head) > LINES or int(sub) > LINES:
                failures.append(f'{lang} {key}: headline {head} lines, subline {sub}: {caption[key][0]} / {caption[key][1]}')
        fonts = fonts_of(lang)
        text = ''.join(''.join(caption[k]) for k in compose.ORDER)
        gaps = glyph_gaps(lang, text, fonts)
        if gaps:
            failures.append(f'{lang}: no glyph for {"".join(sorted(gaps))}')
        wrong = {'zh-Hant': set(S2T), 'ja': set(S2T), 'zh-Hans': set(S2T.values())}.get(lang, set())
        if wrong & set(text):
            failures.append(f'{lang}: other script\'s characters {"".join(sorted(wrong & set(text)))}')
    print('\n'.join(notes + failures) or '')
    print(f'{len(failures)} failures' if failures else f'All captions fit in {LINES} lines.')
    return 1 if failures else 0


if __name__ == '__main__':
    sys.exit(main(sys.argv[1:]))
