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
fails or is refused is tried three times; --lock-only takes only the
lock screens (with --retake, again). One language's failure does not end
the run, but iOS asking about Live Activities ends the lock screens:
nobody is there to answer. It starts by putting the simulator in
English, does so again after the lock screens (exit 1 when that failed)
and ends with check, whose last line names the languages that need work.
The app's output goes to captures/<lang>/*.log, the driver's lines and
the framework's errors to *.app.log.
check: size, the clean status bar, no DEBUG banner, the app's language,
the screen's route and day, the parts' boxes, the lock screen's
wallpaper, language and Live Activity, and lists the suspect
lines of the app's output (exceptions, overflows). Writes
build/store/capture_report.txt and exits 1 when something is wrong.

Captures go to store/screenshots/captures/<lang>/<shot>.png, each app
screen with <shot>.json (its locale, route, day and clock, and the boxes
compose.py places). A lock screen's clock and date may be the real ones:
no store frame shows them.
The app runs on a clock set to 23:03 (its own TZ, with a matching place
for the sun), so every language shows the same evening, and Sleep mode
the same 23:05.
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
QUIET, MOST = 90, 1500  # seconds a launch may stay silent, and may take of the app's own time
HINT_BAND = (0, 2300, 1206, 2575)
HINT_CORNERS = ((900, 130, 1100, 230), (106, 130, 306, 230))
SKY = (40, 900, 240, 1300)  # compose.wallpaper_check's box: the lock screen's sky, the app's dark ground
FLAGS = {'setup': {'--no-lock'}, 'run': {'--retake', '--no-lock', '--lock-only'}, 'check': {'--lock-only'}}
CAPS = f'{APP_DIR}/store/screenshots/captures'
REPORT = f'{APP_DIR}/build/store/capture_report.txt'
WALLPAPER = f'{APP_DIR}/store/screenshots/lock_wallpaper.png'
SLEEP_CLOCK = '23:05'  # what Sleep mode's clock reads in every language: the driver waits for it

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


class Asked(Exception):
    """iOS asks about Live Activities and nobody answered."""


def sh(*args, env=None, check=True, timeout=30):
    """A stuck simctl raises TimeoutExpired rather than hang the run."""
    return subprocess.run(args, check=check, capture_output=True, text=True, env=env, timeout=timeout).stdout.strip()


def log(line):
    print(f'{datetime.datetime.now():%H:%M:%S} {line}', flush=True)


# --------------------------------------------------------------- simulator

def boot():
    sh('xcrun', 'simctl', 'boot', SIM, check=False, timeout=180)
    sh('xcrun', 'simctl', 'bootstatus', SIM, timeout=180)
    sh('xcrun', 'simctl', 'status_bar', SIM, 'override', '--time', '9:41', '--operatorName', '',
       '--batteryState', 'charged', '--batteryLevel', '100', '--cellularMode', 'active',
       '--cellularBars', '4', '--wifiBars', '3')


def system_language(lang):
    """The simulator's own language, for the lock screen: a reboot, unless
    it is so already."""
    apple, locale = LOCALES[lang]
    boot()  # defaults are read and written on a booted simulator
    defaults = ('xcrun', 'simctl', 'spawn', SIM, 'defaults')
    # A driver that switched the clock to 24 hours and was killed left its
    # switch behind: with it every language's times read 24-hour.
    forced = sh(*defaults, 'read', '-g', 'AppleICUForce24HourTime', check=False)
    if (not forced and sh(*defaults, 'read', '-g', 'AppleLocale', check=False) == locale
            and re.sub(r'[\s"()]', '', sh(*defaults, 'read', '-g', 'AppleLanguages', check=False)) == apple):
        return
    if forced:
        sh(*defaults, 'delete', '-g', 'AppleICUForce24HourTime', check=False)
    sh(*defaults, 'write', '-g', 'AppleLanguages', '-array', apple)
    sh(*defaults, 'write', '-g', 'AppleLocale', '-string', locale)
    sh('xcrun', 'simctl', 'shutdown', SIM, check=False, timeout=180)
    boot()


def english():
    """Puts the simulator back in English and says whether it did; a
    failure is said, not raised, so the run still ends with its report."""
    try:
        system_language('en')
        return True
    except (subprocess.SubprocessError, OSError) as error:
        log(f'the simulator is NOT back in English: {error}')
        return False


def container():
    return sh('xcrun', 'simctl', 'get_app_container', SIM, BUNDLE, 'data', check=False)


def shots_dir():
    return f'{container()}/Library/Application Support/store_shots'


def screenshot(path):
    sh('xcrun', 'simctl', 'io', SIM, 'screenshot', path, timeout=60)


def clock(evening):
    """The TZ and place that put the app's clock at [evening] (minutes of
    the day) now."""
    now = datetime.datetime.now(datetime.timezone.utc)
    minutes = (evening - (now.hour * 60 + now.minute)) % 1440
    if minutes > 14 * 60:
        minutes -= 1440
    sign = '-' if minutes >= 0 else '+'  # POSIX TZ counts west of UTC
    return f'GNT{sign}{abs(minutes) // 60}:{abs(minutes) % 60:02d}', f'40.0,{minutes / 4:.1f}'


def launch(mode, lang, log, shots=()):
    """Leaves the run's orders for the app's driver and starts it in [lang]
    on its evening clock, about 23:03, its output going to [log]."""
    sh('xcrun', 'simctl', 'terminate', SIM, BUNDLE, check=False, timeout=90)
    # 23:03 leaves the thirteen screens before it their two minutes until
    # Sleep mode's 23:05 (and its minute more); a launch for that screen
    # alone starts at 23:04.
    tz, place = clock(23 * 60 + (4 if list(shots) == ['sleep'] else 3))
    folder = shots_dir()
    os.makedirs(folder, exist_ok=True)
    for f in os.listdir(folder):
        if f.endswith('.wait'):
            os.remove(f'{folder}/{f}')
    for stale in (log, f'{folder}/app.log', f'{folder}/alive'):
        if os.path.exists(stale):
            os.remove(stale)
    with open(f'{folder}/run.json', 'w') as f:
        json.dump({'mode': mode, 'place': place, 'shots': ','.join(shots)}, f)
    apple, locale = LOCALES[lang]
    sh('xcrun', 'simctl', 'launch', f'--stdout={log}', f'--stderr={log}', SIM, BUNDLE, '-AppleLanguages', f'({apple})', '-AppleLocale', locale,
       env=dict(os.environ, SIMCTL_CHILD_TZ=tz), timeout=90)
    return folder


def simtool(*args):
    """Runs tool/store/simtool.m inside the simulator (built on first use):
    `lock`, or `wallpaper <png>`. False when it failed."""
    source = f'{APP_DIR}/tool/store/simtool'
    if not os.path.exists(TOOL) or os.path.getmtime(TOOL) < os.path.getmtime(f'{source}.m'):
        os.makedirs(os.path.dirname(TOOL), exist_ok=True)
        sh('xcrun', '--sdk', 'iphonesimulator', 'clang', '-arch', 'arm64', '-target', 'arm64-apple-ios17.0-simulator',
           '-fobjc-arc', f'{source}.m', '-framework', 'UIKit', '-framework', 'Foundation',
           f'-Wl,-sectcreate,__TEXT,__entitlements,{source}.entitlements', '-o', TOOL, timeout=180)
        sh('codesign', '-f', '-s', '-', TOOL)
    try:
        done = subprocess.run(['xcrun', 'simctl', 'spawn', SIM, TOOL, *args], capture_output=True, text=True, timeout=60)
    except subprocess.TimeoutExpired:
        log(f'simtool {args[0]}: no answer')
        return False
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
    sh('xcrun', 'simctl', 'shutdown', SIM, timeout=180)
    shutil.rmtree(f'{data}/Library/Application Support/PRBPosterExtensionDataStore', ignore_errors=True)
    boot()
    time.sleep(20)  # PosterBoard makes the poster after the boot


def keep_log(folder, to):
    """The driver's own log (its lines and the framework's errors) beside
    the app's output."""
    if os.path.exists(f'{folder}/app.log'):
        shutil.copy(f'{folder}/app.log', to)


def follow(folder, out, on_wait=None):
    """Answers the app's `<name>.wait` files until it says done or failed:
    each screen is taken to out/<name>.png with its boxes beside it. Gives
    up after QUIET seconds without a word from the app, whose driver
    writes `alive` every few seconds while it works, and after MOST
    seconds of the app's own time in any case."""
    last = start = time.time()
    while time.time() - last < QUIET and time.time() - start < MOST:
        if os.path.exists(f'{folder}/alive'):
            last = max(last, os.path.getmtime(f'{folder}/alive'))
        for f in sorted(os.listdir(folder)) if os.path.isdir(folder) else []:
            if not f.endswith('.wait'):
                continue
            name, path = f[:-5], f'{folder}/{f}'
            if name in ('done', 'failed'):
                os.remove(path)
                return name
            if on_wait:
                began = time.time()
                if on_wait(name, path):
                    last = time.time()
                    start += last - began  # the host's time, not the app's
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


def on_lock_screen(im):
    """The lock screen shows the wallpaper's sky where the app's Sleep
    mode, which also has a dark card low on the screen, is near black."""
    return sum(im.convert('RGB').crop(SKY).resize((1, 1), Image.BOX).getpixel((0, 0))) > 50


def lock_problems(im):
    """What keeps a frame of the lock screen from being the capture; the
    wait for the frame and check share it."""
    if not on_lock_screen(im):
        return ['the app, not the lock screen']
    if not live_activity(im):
        return ['no Live Activity where it belongs']
    if live_activity_asked(im):
        return ['iOS asks about Live Activities']
    return ["iOS's hints on the lock screen"] if lock_hints(im) else []


def days(lang):
    """The app's day on each of [lang]'s screens whose capture says it."""
    found = {}
    for shot in SHOTS:
        try:
            day = json.load(open(f'{CAPS}/{lang}/{shot}.json')).get('day')
        except (OSError, ValueError):
            continue
        if day:
            found[shot] = day
    return found


def problems(lang, shot):
    out = f'{CAPS}/{lang}'
    png = f'{out}/{shot}.png'
    if not os.path.exists(png):
        return ['missing']
    found = []
    try:
        im = Image.open(png)
        im.load()
    except OSError:
        return ['cannot be read']
    if im.size != (compose.sc.CAP_W, compose.sc.CAP_H):
        found.append(f'size {im.size[0]}x{im.size[1]}')
    if shot != 'lock' and not green_battery(im):  # the lock screen hides its status bar
        found.append('status bar not overridden')
    if debug_banner(im):
        found.append('DEBUG banner')
    if shot == 'lock':
        # Both tests are left out when their other picture is missing,
        # which check says (untested).
        if compose.wallpaper_check(out) is False:
            found.append('not the night wallpaper')
        try:
            en = Image.open(f'{CAPS}/en/lock.png').convert('RGB') if lang != 'en' else None
        except OSError:
            en = None
        if en:
            date = (300, 250, 906, 345)
            diff = ImageChops.difference(im.convert('RGB').crop(date), en.crop(date))
            if max(max(b) for b in diff.getextrema()) < 40:
                found.append('the lock screen is in English')
        return found + lock_problems(im)
    try:
        info = json.load(open(f'{out}/{shot}.json'))
    except OSError:
        return found + ['no json beside it']
    except ValueError:
        return found + ['its json cannot be read']
    names = LOCALE_NAMES.get(lang, (lang,))
    if info.get('locale') not in names:
        found.append(f'app in {info.get("locale")}, not {lang}')
    if not info.get('wanted') or info.get('route') != info['wanted']:
        found.append(f'shows {info.get("route")}, not {info.get("wanted")}')
    if shot == 'sleep' and info.get('clock') != SLEEP_CLOCK:
        found.append(f'its clock reads {info.get("clock")}, not {SLEEP_CLOCK}')
    known = days(lang)
    if shot not in known:
        found.append('no day in its json')
    elif known[shot] != max(known.values()):
        found.append(f'of {known[shot]}, others of {max(known.values())}')
    for part in PARTS.get(shot, []):
        if part not in info.get('parts', {}):
            found.append(f'no box for {part}')
    return found


# Lines in the app's output that a clean run never prints.
SUSPECT = re.compile(r'EXCEPTION CAUGHT|Unhandled Exception|overflowed by|Another exception|'
                     r'Missing message|Assertion failed|\bE/flutter|\[ERROR', re.I)


def log_lines(lang, of):
    """The suspect lines of [lang]'s app output, for the report: of its
    `run-` logs or its `lock` ones."""
    out = f'{CAPS}/{lang}'
    found = []
    for f in sorted(os.listdir(out)) if os.path.isdir(out) else []:
        if f.startswith(of) and f.endswith('.log'):
            found += [f'{f}: {line.strip()[:160]}' for line in open(f'{out}/{f}', errors='replace')
                      if SUSPECT.search(line)]
    return found


def check(langs, shots=None):
    lines, bad = [], 0
    for lang in langs:
        issues = [f'{shot}: {", ".join(p)}' for shot in shots or SHOTS + ['lock'] if (p := problems(lang, shot))]
        logged = ([] if shots == ['lock'] else log_lines(lang, 'run-')) + ([] if shots == SHOTS else log_lines(lang, 'lock'))
        if logged:
            issues.append(f'{len(logged)} suspect log lines:\n    ' + '\n    '.join(logged[:20]))
        bad += bool(issues)
        lines.append(f'{lang}: ' + ('ok' if not issues else '; '.join(issues)))
    untested = []
    if shots != SHOTS:
        if not os.path.exists(f'{os.path.dirname(CAPS)}/lock_wallpaper.png'):
            untested.append('No lock_wallpaper.png: no lock screen was tested for the night wallpaper.')
        if not os.path.exists(f'{CAPS}/en/lock.png'):
            untested.append('No en/lock.png: no lock screen was tested for being in English.')
    lines += untested
    os.makedirs(os.path.dirname(REPORT), exist_ok=True)
    with open(REPORT, 'w') as f:
        f.write('\n'.join(lines) + '\n')
    print('\n'.join(lines))
    if bad:
        print(f'{bad} of {len(langs)} languages need work ({REPORT}):')
        print(' '.join(line.split(':')[0] for line in lines[:len(langs)] if not line.endswith(': ok')))
    elif not untested:
        print('Every capture is in order.')
    return 1 if bad or untested else 0


# --------------------------------------------------------------------- run

def forget(out, *starts):
    """Removes a language's files of an earlier run, so that neither an
    old capture nor an old log's lines pass for the new run's."""
    for f in os.listdir(out):
        if f.startswith(starts):
            os.remove(f'{out}/{f}')


def app_screens(lang, retake):
    out = f'{CAPS}/{lang}'
    os.makedirs(out, exist_ok=True)
    if retake:
        forget(out, *[f'{shot}.' for shot in SHOTS])
    for attempt in range(2):
        # A screen of another day than the others is among them.
        todo = [s for s in SHOTS if problems(lang, s)]
        if not todo:
            return True
        if not attempt:
            forget(out, 'run-')
        log(f'{lang}: {len(todo)} screens' + (' again' if attempt else ''))
        folder = launch('run', lang, f'{out}/run-{attempt + 1}.log', () if len(todo) == len(SHOTS) else todo)
        result = follow(folder, out)
        keep_log(folder, f'{out}/run-{attempt + 1}.app.log')
        if result != 'done':
            log(f'{lang}: the app said {result}')
    return not [s for s in SHOTS if problems(lang, s)]


def lock_screen(lang, retake):
    """False when the lock screen could not be taken; raises Asked when
    iOS asked about Live Activities and nobody answered."""
    out = f'{CAPS}/{lang}'
    os.makedirs(out, exist_ok=True)
    png = f'{out}/lock.png'
    if not retake and not problems(lang, 'lock'):
        return True
    forget(out, 'lock.')
    for tries in range(LOCK_TRIES):
        log(f'{lang}: lock screen' + (' again' if tries else ''))
        try:
            verdict = lock_shot(lang, out, png)
        except (subprocess.SubprocessError, OSError) as error:
            verdict = None
            log(f'{lang}: {error}')
        found = problems(lang, 'lock')
        if not found:
            forget(out, 'lock.refused', 'lock.failed')
            return True
        log(f'{lang}: lock: {", ".join(found)}')
        if os.path.exists(png):  # kept for a look, never as the capture
            os.replace(png, f'{out}/lock.refused.png')
        if verdict == 'asked':
            raise Asked(lang)
    return False


def lock_shot(lang, out, png):
    """One try at the lock screen: the app starts a night, the simulator
    is locked, and the first frame that stays in order is the capture. No
    frame is kept when none was. Says `ok`, `refused`, `not locked` or
    `asked` (iOS's question about Live Activities stayed); None when the
    app never got to its night."""
    system_language(lang)
    folder = launch('lock', lang, f'{out}/lock.log')
    frame = f'{out}/.lock_frame.png'
    said = []

    def refuse(why):
        if os.path.exists(frame):
            os.replace(frame, f'{out}/lock.refused.png')
        log(f'  {why}')

    def take():
        if not simtool('lock') and not simtool('lock'):
            refuse('the simulator did not lock')
            return 'not locked'
        start, good, asked, last, was, again = time.time(), 0, False, None, None, False
        locked = start
        # Until two frames running are in order and alike where iOS's
        # hints fade in and out: the Live Activity comes a moment after
        # the lock, and the hints come and go every few seconds for a
        # minute or more. Ten minutes while iOS asks about Live Activities.
        while good < 2 and time.time() - start < (600 if asked else 150):
            time.sleep(1.5)
            at = time.time()
            screenshot(frame)
            now = Image.open(frame).convert('RGB')
            last = lock_problems(now)
            if last == ['the app, not the lock screen']:
                if at - locked > 20:  # the lock was asked for and did not come
                    refuse('the simulator did not lock')
                    return 'not locked'
                continue
            if last == ['no Live Activity where it belongs'] and at - start > 40 and not again:
                # The app shows its Live Activity again when it comes to
                # the front: once, for one that never came or was cleared.
                log('  no Live Activity: the app to the front and the lock again')
                sh('xcrun', 'simctl', 'launch', SIM, BUNDLE, timeout=90)
                time.sleep(4)
                again = simtool('lock') or simtool('lock')
                if not again:
                    refuse('the simulator did not lock')
                    return 'not locked'
                locked = time.time()
                continue
            if last == ['iOS asks about Live Activities'] and not asked:
                log('  allow Live Activities on the lock screen')
                asked = True
            places = [now.crop(box).tobytes() for box in (HINT_BAND, *HINT_CORNERS)]
            good = 0 if last else good + 1 if places == was else 1
            was = places
        if good < 2:
            refuse(f'no frame in order: {", ".join(last) or "the hints never stood still"}')
            return 'asked' if last == ['iOS asks about Live Activities'] else 'refused'
        os.replace(frame, png)
        return 'ok'

    def at_lock(name, path):
        if name != 'lock':
            return False
        try:
            said.append(take())
        finally:
            sh('xcrun', 'simctl', 'launch', SIM, BUNDLE, timeout=90)  # unlocks: the app cannot end its night behind the lock
            os.remove(path)
        log('  lock')
        return True

    result = follow(folder, out, on_wait=at_lock)
    keep_log(folder, f'{out}/lock.app.log')
    if result != 'done':
        screenshot(f'{out}/lock.failed.png')
        log(f'{lang}: the app said {result}')
    return said[-1] if said else None


ASKED = ('iOS asks about Live Activities and nobody answered: the lock screens stop here. '
         'Answer it on the simulator (the procedure, Once per simulator), then run again.')


def setup(lock):
    boot()
    sh('xcrun', 'simctl', 'uninstall', SIM, BUNDLE, check=False, timeout=120)
    sh('xcrun', 'simctl', 'install', SIM, BUILD, timeout=300)
    for service in ('microphone', 'location'):
        sh('xcrun', 'simctl', 'privacy', SIM, 'grant', service, BUNDLE)
    if not os.path.isdir(CLIPS):
        sh('python3', f'{APP_DIR}/tool/store/clips.py', CLIPS, timeout=600)
    base = f'{container()}/Library/Application Support/nights/store_base'
    os.makedirs(base, exist_ok=True)
    for f in os.listdir(CLIPS):
        shutil.copy(f'{CLIPS}/{f}', base)
    night_wallpaper()
    log('English: allow notifications when the night starts, and Live Activities on the lock screen.')
    return run(['en'], True, True, lock)


def run(langs, retake, app, lock):
    system_language('en')  # a run that was killed leaves its last language
    if not container():
        sys.exit('the app is not installed: run setup first')
    start, stopped, reset = time.time(), False, True
    try:
        try:
            for lang in langs if app else []:
                try:  # one language's trouble does not end the run
                    app_screens(lang, retake)
                except Exception as error:
                    log(f'{lang}: {type(error).__name__}: {error}')
            for lang in langs if lock else []:
                try:
                    lock_screen(lang, retake)
                except Asked:
                    log(ASKED)
                    break
                except Exception as error:
                    log(f'{lang}: {type(error).__name__}: {error}')
        except KeyboardInterrupt:
            log('interrupted')
            stopped = True
        if lock:
            reset = english()
        log(f'{(time.time() - start) / 60:.0f} min')
    finally:  # whatever happened, the report
        bad = check(langs, None if app and lock else ['lock'] if lock else SHOTS)
    return 1 if stopped or not reset else bad


def main(argv):
    if not argv or argv[0] not in ('setup', 'run', 'check'):
        sys.exit(__doc__)
    flags = {a for a in argv[1:] if a.startswith('--')}
    if flags - FLAGS[argv[0]]:
        sys.exit(f'{argv[0]} takes no {", ".join(sorted(flags - FLAGS[argv[0]]))}')
    if {'--no-lock', '--lock-only'} <= flags:
        sys.exit('--no-lock and --lock-only leave nothing to take')
    langs = [a for a in argv[1:] if not a.startswith('--')]
    if argv[0] == 'setup' and langs:
        sys.exit('setup takes no languages: it takes English')
    langs = langs or list(LOCALES)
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
