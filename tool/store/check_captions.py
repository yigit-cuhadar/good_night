"""Checks every language's store captions against the screenshots' layout.

python3 tool/store/check_captions.py [lang...]
Sets each caption as compose.py does (same fonts, width and wrapping, its
Chinese and Thai breaks too) in headless Chrome and fails when a language
lacks a caption of a screen in compose.ORDER, a headline or a subline takes
more than two lines or leaves a short word alone on its last (under
SHORT of the widest other line), Nunito and the language's macOS font have
no glyph for a character, or a Chinese or Japanese caption holds a character
of the other script (simplified in zh-Hant or ja, traditional in zh-Hans).
Exits 1 on a failure.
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
SHORT = .4  # a word alone on the last line, against the widest other line
LANGS = ['en', 'ar', 'ca', 'cs', 'da', 'de', 'el', 'es', 'fi', 'fr', 'he', 'hi', 'hr', 'hu', 'id', 'it', 'ja', 'ko',
         'ms', 'nb', 'nl', 'pl', 'pt', 'ro', 'ru', 'sk', 'sv', 'th', 'tr', 'uk', 'vi', 'zh-Hans', 'zh-Hant',
         'pt-PT', 'es-MX', 'fr-CA']

# Simplified forms and their traditional ones, for the words such captions use.
S2T = dict(zip('觉时间录声闹钟统计记个这们么会从让听说话动过还后发现学帮锁点趋势览线长质习惯压运层渐关开门问题体应价数据设选择简单轻响梦场风种为结视脑饮压惯边夜务转经历',
               '覺時間錄聲鬧鐘統計記個這們麼會從讓聽說話動過還後發現學幫鎖點趨勢覽線長質習慣壓運層漸關開門問題體應價數據設選擇簡單輕響夢場風種為結視腦飲壓慣邊夜務轉經歷'))
S2T = {k: v for k, v in S2T.items() if k != v}
JAPANESE_TOO = set('体数学声会点')  # simplified forms Japanese writes as well


def page(lang, caption):
    rtl = ' dir=rtl' if lang in compose.RTL else ''
    blocks = ''.join(
        f'<div data-key="{key}" style="position:relative;width:{compose.W}px;margin-bottom:8px">'
        f'<div class="cap" style="position:relative;top:0;left:28px"{rtl}><h3>{html.escape(caption[key][0])}</h3>'
        f'<p>{html.escape(caption[key][1])}</p></div></div>'
        for key in compose.ORDER)
    script = '''<script>document.fonts.ready.then(()=>{const r=[];
const lines=e=>Math.round(e.getBoundingClientRect().height/parseFloat(getComputedStyle(e).lineHeight));
// A word alone on the last line, when the text is set in words (not CJK or
// Thai): "its width:the widest other line's", else "-".
const last=e=>{const t=e.firstChild;if(!(t instanceof Text)||e.childNodes.length>1)return '-';const s=t.data,rg=document.createRange(),ws=[];let at=0;
for(const w of s.split(' ')){const i=s.indexOf(w,at);at=i+w.length;if(!w)continue;rg.setStart(t,i);rg.setEnd(t,at);
const b=rg.getClientRects()[0];ws.push({top:Math.round(b.top),left:b.left,right:b.right})}
const bottom=Math.max(...ws.map(w=>w.top)),end=ws.filter(w=>w.top===bottom);if(ws.length<2||end.length>1)return '-';
const lines={};ws.filter(w=>w.top!==bottom).forEach(w=>{const l=lines[w.top]||(lines[w.top]={l:w.left,r:w.right});l.l=Math.min(l.l,w.left);l.r=Math.max(l.r,w.right)});
return Math.round(end[0].right-end[0].left)+':'+Math.round(Math.max(...Object.values(lines).map(l=>l.r-l.l)))};
document.querySelectorAll('[data-key]').forEach(b=>{const h=b.querySelector('h3'),p=b.querySelector('p');
r.push([b.dataset.key,lines(h),lines(p),lines(h)>1?last(h):'-',lines(p)>1?last(p):'-'].join(' '))});
document.getElementById('r').textContent='RESULT['+r.join(';')+']'})</script>'''
    return (f'<!DOCTYPE html><html lang="{compose.HTML_LANG.get(lang, lang)}"><meta charset="utf-8">'
            f'<style>{compose.css(lang)}</style><body style="background:#1B1340">{blocks}<pre id="r"></pre>{compose.PHRASES}{script}</body></html>')


def fonts_of(lang):
    fonts = [TTFont(f'{sc.APP}/assets/fonts/Nunito-ExtraBold.ttf')]
    if lang in compose.SYSTEM_FONT:
        _, path, face = compose.SYSTEM_FONT[lang]
        fonts.append(TTFont(path, fontNumber=face))
    return fonts


def glyph_gaps(lang, text, fonts):
    """Characters no font of [lang] draws (spaces and marks aside)."""
    cmaps = [f.getBestCmap() for f in fonts]
    gaps = set()
    for ch in text:
        if ch.isspace() or ord(ch) in (0x200C, 0x200D):
            continue
        if not any(ord(ch) in c for c in cmaps):
            gaps.add(ch)
    return gaps


def main(langs):
    captions = compose.captions()
    work = f'{compose.WORK}/check'
    os.makedirs(work, exist_ok=True)
    failures = []
    for lang in langs or LANGS:
        caption = compose.caption_for(lang)
        missing = [k for k in compose.ORDER if k not in caption]
        if lang not in captions and lang not in compose.REGIONAL:
            failures.append(f'{lang}: no captions')
            continue
        if missing:
            failures.append(f'{lang}: no caption for {", ".join(missing)}')
            continue
        path = f'{work}/{lang}.html'
        with open(path, 'w') as f:
            f.write(page(lang, caption))
        dom = subprocess.run([sc.CHROME, '--headless=new', '--disable-gpu', '--allow-file-access-from-files',
                              f'--user-data-dir={work}/chrome-{os.getpid()}', '--virtual-time-budget=5000', '--dump-dom',
                              f'file://{path}'], capture_output=True, text=True, check=True).stdout
        found = re.search(r'RESULT\[(.*?)\]', dom)
        if not found:
            failures.append(f'{lang}: the page did not measure')
            continue
        for row in found.group(1).split(';'):
            key, head, sub, head_last, sub_last = row.split()
            if int(head) > LINES or int(sub) > LINES:
                failures.append(f'{lang} {key}: headline {head} lines, subline {sub}: {caption[key][0]} / {caption[key][1]}')
            for line, alone in (('headline', head_last), ('subline', sub_last)):
                if alone == '-' or lang == 'th':  # Thai's spaces part phrases, not words
                    continue
                word, widest = map(int, alone.split(':'))
                if word < SHORT * widest:
                    failures.append(f'{lang} {key}: a short word alone on the {line}\'s last line ({word} of {widest} px): '
                                    f'{caption[key][line[0] == "s"]}')
        fonts = fonts_of(lang)
        text = ''.join(''.join(caption[k]) for k in compose.ORDER)
        gaps = glyph_gaps(lang, text, fonts)
        if gaps:
            failures.append(f'{lang}: no glyph for {"".join(sorted(gaps))}')
        wrong = {'zh-Hant': set(S2T), 'ja': set(S2T) - JAPANESE_TOO, 'zh-Hans': set(S2T.values())}.get(lang, set())
        if wrong & set(text):
            failures.append(f'{lang}: other script\'s characters {"".join(sorted(wrong & set(text)))}')
    print('\n'.join(failures))
    print(f'{len(failures)} failures' if failures else f'All captions fit in {LINES} lines.')
    return 1 if failures else 0


if __name__ == '__main__':
    sys.exit(main(sys.argv[1:]))
