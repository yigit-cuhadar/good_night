#!/usr/bin/env python3
"""Store screenshot captures on the iOS simulator, every language unattended.

SIM=<udid> python3 tool/store/capture.py setup [--no-lock]
SIM=<udid> python3 tool/store/capture.py run [lang...] [--retake] [--no-lock | --lock-only]
SIM=<udid> python3 tool/store/capture.py check [lang...] [--lock-only]

setup: once per simulator (it needs someone at hand): boots it, sets the
clean status bar, installs the debug build of tool/store/store_main.dart
fresh, grants microphone and location, puts the base clips in the app and
the night wallpaper on the lock screen (one reboot), then takes English,
during which iOS asks once for notifications (--no-lock leaves the lock
screen out).
run: for each language (all 33 by default) whose captures are missing or
wrong, launches the app in that language (launch arguments, no reboot, no
reinstall), reseeds the demo nights for the launch's clock and takes the
app's screens; then, grouped at the end, sets each language as the
system's for its lock screen (one reboot each). It resumes where it
stopped: a capture that passes the check is kept. A lock screen that
fails or is refused is tried three times; --lock-only takes only the lock
screens (with --retake, again). One language's failure does not end the
run. Ends with check, whose last line names the languages that need work.
The app's output goes to captures/<lang>/*.log, the driver's lines and
the framework's errors to *.app.log.
check: size, the clean status bar, no DEBUG banner, the app's language, the parts' boxes,
the lock screen's wallpaper, language and Live Activity, and lists the
suspect lines of the app's output (exceptions, overflows). Writes
build/store/capture_report.txt and exits 1 when something is wrong.

Captures go to store/screenshots/captures/<lang>/<shot>.png, each app
screen with <shot>.json (its locale and the boxes compose.py places).
The app runs on a clock set to about 23:10 (its own TZ, with a matching
place for the sun), so every language shows the same evening.
Procedure: workflow/store-screenshots.md.
"""
import datetime
import json
import os
import re
import shutil
import subprocess
import sys
import time

from PIL import Image, ImageChops

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import compose  # noqa: E402

BUNDLE = 'com.goodnightsleep.app'
APP_DIR = compose.sc.APP
BUILD = f'{APP_DIR}/build/ios/iphonesimulator/Runner.app'
CLIPS = f'{APP_DIR}/build/store/clips'
TOOL = f'{APP_DIR}/build/store/simtool'
LOCK_TRIES = 3
HINT_BAND = (0, 2300, 1206, 2575)
HINT_CORNERS = ((900, 130, 1100, 230), (106, 130, 306, 230))
CAPS = f'{APP_DIR}/store/screenshots/captures'
REPORT = f'{APP_DIR}/build/store/capture_report.txt'
WALLPAPER = f'{APP_DIR}/store/screenshots/lock_wallpaper.png'
EVENING = 23 * 60 + 10

# The app's languages: (AppleLanguages, AppleLocale).
LOCALES = {
    'en': ('en', 'en_US'), 'ar': ('ar', 'ar_SA'), 'ca': ('ca', 'ca_ES'), 'cs': ('cs', 'cs_CZ'),
    'da': ('da', 'da_DK'), 'de': ('de', 'de_DE'), 'el': ('el', 'el_GR'), 'es': ('es', 'es_ES'),
    'fi': ('fi', 'fi_FI'), 'fr': ('fr', 'fr_FR'), 'he': ('he', 'he_IL'), 'hi': ('hi', 'hi_IN'),
    'hr': ('hr', 'hr_HR'), 'hu': ('hu', 'hu_HU'), 'id': ('id', 'id_ID'), 'it': ('it', 'it_IT'),
    'ja': ('ja', 'ja_JP'), 'ko': ('ko', 'ko_KR'), 'ms': ('ms', 'ms_MY'), 'nb': ('nb', 'nb_NO'),
    'nl': ('nl', 'nl_NL'), 'pl': ('pl', 'pl_PL'), 'pt': ('pt-BR', 'pt_BR'), 'ro': ('ro', 'ro_RO'),
    'ru': ('ru', 'ru_RU'), 'sk': ('sk', 'sk_SK'), 'sv': ('sv', 'sv_SE'), 'th': ('th', 'th_TH'),
    'tr': ('tr', 'tr_TR'), 'uk': ('uk', 'uk_UA'), 'vi': ('vi', 'vi_VN'),
    'zh-Hans': ('zh-Hans', 'zh_CN'), 'zh-Hant': ('zh-Hant', 'zh_TW'),
}
# AppLocalizations.localeName each language may report.
LOCALE_NAMES = {'zh-Hant': ('zh_TW', 'zh_Hant', 'zh'), 'zh-Hans': ('zh_Hans', 'zh_CN'), 'pt': ('pt', 'pt_BR')}
SHOTS = ['tonight', 'report', 'report_lower', 'report_tags', 'night_sounds', 'clip', 'setup', 'sounds_rain',
         'sounds', 'insights_week', 'insights_month', 'factors', 'journal', 'sleep']
PARTS = {'setup': ['alarm'], 'clip': ['sheet', 'delete'], 'insights_month': ['score'], 'factors': ['factors']}

SIM = os.environ.get('SIM', '')


def sh(*args, env=None, check=True):
    return subprocess.run(args, check=check, capture_output=True, text=True, env=env).stdout.strip()


def log(line):
    print(f'{datetime.datetime.now():%H:%M:%S} {line}', flush=True)


# --------------------------------------------------------------- simulator

def boot():
    sh('xcrun', 'simctl', 'boot', SIM, check=False)
    sh('xcrun', 'simctl', 'bootstatus', SIM)
    sh('xcrun', 'simctl', 'status_bar', SIM, 'override', '--time', '9:41', '--operatorName', '',
       '--batteryState', 'charged', '--batteryLevel', '100', '--cellularMode', 'active',
       '--cellularBars', '4', '--wifiBars', '3')


def system_language(lang):
    """The simulator's own language, for the lock screen: a reboot, unless
    it is the language already."""
    apple, locale = LOCALES[lang]
    read = ('xcrun', 'simctl', 'spawn', SIM, 'defaults', 'read', '-g')
    if (sh(*read, 'AppleLocale', check=False) == locale
            and re.sub(r'[\s"()]', '', sh(*read, 'AppleLanguages', check=False)) == apple):
        return boot()
    sh('xcrun', 'simctl', 'spawn', SIM, 'defaults', 'write', '-g', 'AppleLanguages', '-array', apple)
    sh('xcrun', 'simctl', 'spawn', SIM, 'defaults', 'write', '-g', 'AppleLocale', '-string', locale)
    sh('xcrun', 'simctl', 'shutdown', SIM, check=False)
    boot()


def container():
    return sh('xcrun', 'simctl', 'get_app_container', SIM, BUNDLE, 'data', check=False)


def shots_dir():
    return f'{container()}/Library/Application Support/store_shots'


def screenshot(path):
    sh('xcrun', 'simctl', 'io', SIM, 'screenshot', path)


def clock():
    """The TZ and place that put the app's clock at about 23:10 now."""
    now = datetime.datetime.now(datetime.timezone.utc)
    minutes = (EVENING - (now.hour * 60 + now.minute)) % 1440
    if minutes > 14 * 60:
        minutes -= 1440
    minutes = round(minutes / 15) * 15
    sign = '-' if minutes >= 0 else '+'  # POSIX TZ counts west of UTC
    return f'GNT{sign}{abs(minutes) // 60}:{abs(minutes) % 60:02d}', f'40.0,{minutes / 4:.1f}'


def launch(mode, lang, log, shots=()):
    """Leaves the run's orders for the app's driver and starts it in [lang]
    on its evening clock, its output going to [log]."""
    sh('xcrun', 'simctl', 'terminate', SIM, BUNDLE, check=False)
    tz, place = clock()
    folder = shots_dir()
    os.makedirs(folder, exist_ok=True)
    for f in os.listdir(folder):
        if f.endswith('.wait'):
            os.remove(f'{folder}/{f}')
    for stale in (log, f'{folder}/app.log'):
        if os.path.exists(stale):
            os.remove(stale)
    with open(f'{folder}/run.json', 'w') as f:
        json.dump({'mode': mode, 'place': place, 'shots': ','.join(shots)}, f)
    apple, locale = LOCALES[lang]
    sh('xcrun', 'simctl', 'launch', f'--stdout={log}', f'--stderr={log}', SIM, BUNDLE, '-AppleLanguages', f'({apple})', '-AppleLocale', locale,
       env=dict(os.environ, SIMCTL_CHILD_TZ=tz))
    return folder


def simtool(*args):
    """Runs tool/store/simtool.m inside the simulator (built on first use):
    `lock`, or `wallpaper <png>`. False when it failed."""
    source = f'{APP_DIR}/tool/store/simtool'
    if not os.path.exists(TOOL) or os.path.getmtime(TOOL) < os.path.getmtime(f'{source}.m'):
        os.makedirs(os.path.dirname(TOOL), exist_ok=True)
        sh('xcrun', '--sdk', 'iphonesimulator', 'clang', '-arch', 'arm64', '-target', 'arm64-apple-ios17.0-simulator',
           '-fobjc-arc', f'{source}.m', '-framework', 'UIKit', '-framework', 'Foundation',
           f'-Wl,-sectcreate,__TEXT,__entitlements,{source}.entitlements', '-o', TOOL)
        sh('codesign', '-f', '-s', '-', TOOL)
    done = subprocess.run(['xcrun', 'simctl', 'spawn', SIM, TOOL, *args], capture_output=True, text=True)
    if done.returncode:
        log(f'simtool {args[0]}: {(done.stderr or done.stdout).strip()[:200]}')
    return done.returncode == 0


def night_wallpaper():
    """Puts the night wallpaper on the lock screen: Photos' Use as Wallpaper
    is empty on this simulator, so it is written as a legacy wallpaper, of
    which iOS makes a poster when it boots without a poster store."""
    if not os.path.exists(WALLPAPER):
        compose.wallpaper()
    if not simtool('wallpaper', WALLPAPER):
        sys.exit('the night wallpaper could not be set')
    time.sleep(2)
    data = container().split('/Containers/')[0]  # the device's data folder
    if not os.path.isdir(f'{data}/Library/SpringBoard'):
        sys.exit(f'no SpringBoard folder in {data}')
    sh('xcrun', 'simctl', 'shutdown', SIM)
    shutil.rmtree(f'{data}/Library/Application Support/PRBPosterExtensionDataStore', ignore_errors=True)
    boot()
    time.sleep(20)  # PosterBoard makes the poster after the boot


def keep_log(folder, to):
    """The driver's own log (its lines and the framework's errors) beside
    the app's output."""
    if os.path.exists(f'{folder}/app.log'):
        shutil.copy(f'{folder}/app.log', to)


def follow(folder, out, on_wait=None, quiet=150):
    """Answers the app's `<name>.wait` files until it says done or failed:
    each screen is taken to out/<name>.png with its boxes beside it. Gives
    up after [quiet] seconds without a word from the app."""
    last = time.time()
    while time.time() - last < quiet:
        for f in sorted(os.listdir(folder)) if os.path.isdir(folder) else []:
            if not f.endswith('.wait'):
                continue
            name, path = f[:-5], f'{folder}/{f}'
            if name in ('done', 'failed'):
                os.remove(path)
                return name
            if on_wait and on_wait(name, path):
                last = time.time()
                continue
            try:
                info = open(path).read()
                json.loads(info)
            except (OSError, ValueError):  # the app is still writing it
                continue
            screenshot(f'{out}/{name}.png')
            with open(f'{out}/{name}.json', 'w') as j:
                j.write(info)
            os.remove(path)
            last = time.time()
            log(f'  {name}')
        time.sleep(.2)
    return 'timeout'


# ------------------------------------------------------------------- check

def green_battery(im):
    """The status bar's override shows a charged, green battery."""
    strip = im.crop((0, 0, im.width, 150)).convert('RGB')
    return sum(1 for r, g, b in strip.getdata() if g > 170 and r < 140 and b < 140) > 40


def debug_banner(im):
    """Flutter's DEBUG ribbon: red across the top right corner."""
    corner = im.crop((im.width - 260, 0, im.width, 260)).convert('RGB')
    return sum(1 for r, g, b in corner.getdata() if r > 120 and g < 70 and b < 70 and r > 2 * g) > 600


def live_activity(im):
    """The night's Live Activity is a dark card low on the lock screen."""
    card = im.convert('RGB').crop(compose.DEFAULT_PARTS['lock']['activity']).resize((1, 1), Image.BOX).getpixel((0, 0))
    return sum(card) <= 200


def live_activity_asked(im):
    """iOS asks whether to allow Live Activities (at the first one, and once
    more later): the card then reaches up, black over the wallpaper, which
    is dimmed under a Live Activity but stays purple."""
    left, top, right, _ = compose.DEFAULT_PARTS['lock']['activity']
    above = im.convert('RGB').crop((left + 25, top - 164, right - 25, top - 34)).resize((1, 1), Image.BOX).getpixel((0, 0))
    return sum(above) < 70


def lock_hints(im):
    """iOS's own hints on the lock screen, which come and go: Swipe up to
    open at the bottom, under which the home indicator bounces, and a
    Control Centre glyph under the status bar. Between the Live Activity
    and the home indicator's place a clean lock screen has only the
    wallpaper, the same in every language (734 pixels over 60, none over
    100), so anything brighter is a hint, whatever its text's width or
    place and however faded; the glyph is in the corner under the status
    bar, the left one in a right-to-left language."""
    rgb = im.convert('RGB')

    def bright(box, over):
        return sum(1 for p in rgb.crop(box).getdata() if min(p) > over)
    return (bright(HINT_BAND, 100) > 50 or bright(HINT_BAND, 60) > 850
            or any(bright(corner, 150) > 200 for corner in HINT_CORNERS))


def lock_problems(im):
    """What keeps a frame of the lock screen from being the capture; the
    wait for the frame and check share it."""
    if not live_activity(im):
        return ['no Live Activity where it belongs']
    if live_activity_asked(im):
        return ['iOS asks about Live Activities']
    return ["iOS's hints on the lock screen"] if lock_hints(im) else []


def problems(lang, shot):
    out = f'{CAPS}/{lang}'
    png = f'{out}/{shot}.png'
    if not os.path.exists(png):
        return ['missing']
    found = []
    im = Image.open(png)
    if im.size != (compose.sc.CAP_W, compose.sc.CAP_H):
        found.append(f'size {im.size[0]}x{im.size[1]}')
    if shot != 'lock' and not green_battery(im):  # the lock screen hides its status bar
        found.append('status bar not overridden')
    if debug_banner(im):
        found.append('DEBUG banner')
    if shot == 'lock':
        sleep = f'{out}/sleep.png'
        if os.path.exists(sleep) and not ImageChops.difference(im.convert('RGB'), Image.open(sleep).convert('RGB')).getbbox():
            found.append('the app, not the lock screen')
        if compose.wallpaper_check(out) is False:
            found.append('not the night wallpaper')
        en = f'{CAPS}/en/lock.png'
        if lang != 'en' and os.path.exists(en):
            date = (300, 250, 906, 345)
            diff = ImageChops.difference(im.convert('RGB').crop(date), Image.open(en).convert('RGB').crop(date))
            if max(max(b) for b in diff.getextrema()) < 40:
                found.append('the lock screen is in English')
        return found + lock_problems(im)
    side = f'{out}/{shot}.json'
    if not os.path.exists(side):
        return found + ['no boxes beside it']
    try:
        info = json.load(open(side))
    except ValueError:
        return found + ['its boxes cannot be read']
    names = LOCALE_NAMES.get(lang, (lang,))
    if info.get('locale') not in names:
        found.append(f'app in {info.get("locale")}, not {lang}')
    for part in PARTS.get(shot, []):
        if part not in info.get('parts', {}):
            found.append(f'no box for {part}')
    return found


# Lines in the app's output that a clean run never prints.
SUSPECT = re.compile(r'EXCEPTION CAUGHT|Unhandled Exception|overflowed by|Another exception|'
                     r'Missing message|Assertion failed|\bE/flutter|\[ERROR', re.I)


def log_lines(lang):
    """The suspect lines of [lang]'s app output, for the report."""
    out = f'{CAPS}/{lang}'
    found = []
    for f in sorted(os.listdir(out)) if os.path.isdir(out) else []:
        if f.endswith('.log'):
            found += [f'{f}: {line.strip()[:160]}' for line in open(f'{out}/{f}', errors='replace')
                      if SUSPECT.search(line)]
    return found


def check(langs, shots=None):
    lines, bad = [], 0
    for lang in langs:
        issues = [f'{shot}: {", ".join(p)}' for shot in shots or SHOTS + ['lock'] if (p := problems(lang, shot))]
        if not shots and (logged := log_lines(lang)):
            issues.append(f'{len(logged)} suspect log lines:\n    ' + '\n    '.join(logged[:20]))
        bad += bool(issues)
        lines.append(f'{lang}: ' + ('ok' if not issues else '; '.join(issues)))
    os.makedirs(os.path.dirname(REPORT), exist_ok=True)
    with open(REPORT, 'w') as f:
        f.write('\n'.join(lines) + '\n')
    print('\n'.join(lines))
    if bad:
        print(f'{bad} of {len(langs)} languages need work ({REPORT}):')
        print(' '.join(line.split(':')[0] for line in lines if not line.endswith(': ok')))
    else:
        print('Every capture is in order.')
    return 1 if bad else 0


# --------------------------------------------------------------------- run

def app_screens(lang, retake):
    out = f'{CAPS}/{lang}'
    os.makedirs(out, exist_ok=True)
    for attempt in range(2):
        if retake:  # so a run that fails leaves no old capture passing for a new one
            for f in [f'{out}/{s}.{ext}' for s in SHOTS for ext in ('png', 'json')]:
                if os.path.exists(f):
                    os.remove(f)
        todo = [s for s in SHOTS if problems(lang, s)]
        if not todo:
            return True
        log(f'{lang}: {len(todo)} screens' + (' again' if attempt else ''))
        folder = launch('run', lang, f'{out}/run-{attempt + 1}.log', () if len(todo) == len(SHOTS) else todo)
        result = follow(folder, out)
        keep_log(folder, f'{out}/run-{attempt + 1}.app.log')
        if result != 'done':
            log(f'{lang}: the app said {result}')
        retake = False
    return not [s for s in SHOTS if problems(lang, s)]


def lock_screen(lang, retake):
    out = f'{CAPS}/{lang}'
    os.makedirs(out, exist_ok=True)
    png = f'{out}/lock.png'
    if not retake and not problems(lang, 'lock'):
        return True
    if os.path.exists(png):
        os.remove(png)
    for attempt in range(LOCK_TRIES):
        log(f'{lang}: lock screen' + (' again' if attempt else ''))
        try:
            lock_shot(lang, out, png)
        except (subprocess.CalledProcessError, OSError) as error:
            log(f'{lang}: {error}')
        if not problems(lang, 'lock'):
            for f in ('refused', 'failed'):
                if os.path.exists(f'{out}/lock.{f}.png'):
                    os.remove(f'{out}/lock.{f}.png')
            return True
        log(f'{lang}: lock: {", ".join(problems(lang, "lock"))}')
        if os.path.exists(png):  # kept for a look, never as the capture
            os.replace(png, f'{out}/lock.refused.png')
    return False


def lock_shot(lang, out, png):
    """One try at the lock screen: the app starts a night, the simulator
    is locked, and the first frame that stays in order is the capture. No
    frame is kept when none was."""
    system_language(lang)
    folder = launch('lock', lang, f'{out}/lock.log')
    frame = f'{out}/.lock_frame.png'

    def at_lock(name, path):
        if name != 'lock':
            return False
        if not simtool('lock'):
            log('  press LOCK on the simulator')
        start, good, asked, last, was = time.time(), 0, False, None, None
        # Until two frames running are in order and alike where iOS's
        # hints fade in and out: the Live Activity comes a moment after
        # the lock, and the hints come and go every few seconds for a
        # minute or more. Ten minutes while iOS asks about Live Activities.
        while good < 2 and time.time() - start < (600 if asked else 150):
            time.sleep(1.5)
            screenshot(frame)
            now = Image.open(frame).convert('RGB')
            last = lock_problems(now)
            if last == ['iOS asks about Live Activities'] and not asked:
                log('  allow Live Activities on the lock screen')
                asked = True
            places = [now.crop(box).tobytes() for box in (HINT_BAND, *HINT_CORNERS)]
            good = 0 if last else good + 1 if places == was else 1
            was = places
        if good == 2:
            os.replace(frame, png)
        else:
            os.replace(frame, f'{out}/lock.refused.png')
            log(f'  no frame in order: {", ".join(last) or "the hints never stood still"}')
        sh('xcrun', 'simctl', 'launch', SIM, BUNDLE)  # unlocks: the app cannot end its night behind the lock
        os.remove(path)
        log('  lock')
        return True

    result = follow(folder, out, on_wait=at_lock, quiet=330)
    keep_log(folder, f'{out}/lock.app.log')
    if result != 'done':
        screenshot(f'{out}/lock.failed.png')
        log(f'{lang}: the app said {result}')


def setup(lock):
    boot()
    sh('xcrun', 'simctl', 'uninstall', SIM, BUNDLE, check=False)
    sh('xcrun', 'simctl', 'install', SIM, BUILD)
    for service in ('microphone', 'location'):
        sh('xcrun', 'simctl', 'privacy', SIM, 'grant', service, BUNDLE)
    if not os.path.isdir(CLIPS):
        sh('python3', f'{APP_DIR}/tool/store/clips.py', CLIPS)
    base = f'{container()}/Library/Application Support/nights/store_base'
    os.makedirs(base, exist_ok=True)
    for f in os.listdir(CLIPS):
        shutil.copy(f'{CLIPS}/{f}', base)
    night_wallpaper()
    log('English: allow notifications when the night starts, and Live Activities on the lock screen.')
    app_screens('en', retake=True)
    if lock:
        lock_screen('en', retake=True)
        system_language('en')
    return check(['en'])


def run(langs, retake, app, lock):
    boot()
    if not container():
        sys.exit('the app is not installed: run setup first')
    start = time.time()
    for take, on in ((app_screens, app), (lock_screen, lock)):
        for lang in langs if on else []:
            try:  # one language's trouble does not end the run
                take(lang, retake)
            except Exception as error:
                log(f'{lang}: {type(error).__name__}: {error}')
    if lock:
        system_language('en')
    log(f'{(time.time() - start) / 60:.0f} min')
    return check(langs, None if app and lock else ['lock'] if lock else SHOTS)


def main(argv):
    if not argv or argv[0] not in ('setup', 'run', 'check'):
        sys.exit(__doc__)
    flags = {a for a in argv[1:] if a.startswith('--')}
    langs = [a for a in argv[1:] if not a.startswith('--')] or list(LOCALES)
    unknown = [lang for lang in langs if lang not in LOCALES]
    if unknown:
        sys.exit(f'unknown languages: {", ".join(unknown)}')
    lock_only = '--lock-only' in flags
    if argv[0] == 'check':
        return check(langs, ['lock'] if lock_only else None)
    if not SIM:
        sys.exit('set SIM to the simulator UDID (LOCAL.md)')
    if argv[0] == 'setup':
        return setup('--no-lock' not in flags)
    return run(langs, '--retake' in flags, not lock_only, '--no-lock' not in flags)


if __name__ == '__main__':
    sys.exit(main(sys.argv[1:]))
