#!/usr/bin/env python3
"""Store screenshot captures of one language on the iOS simulator.

SIM=<udid> python3 tool/store/capture.py <lang> <locale> [shot,...]
  e.g. SIM=6A8B... python3 tool/store/capture.py en en_US

Needs the debug build of tool/store/store_main.dart
(workflow/store-screenshots.md). Sets the simulator's language, reboots
it with a clean status bar, installs the app fresh, seeds the demo nights
and takes each screen the app's driver opens, as
store/screenshots/captures/<lang>/<shot>.png. The app runs on a clock set
to about 23:10 (its own TZ, with a matching place for the sun), so every
language shows the same evening scenes whenever it is captured. With
shots named, only those are taken and the simulator is not reset.
"""
import datetime
import json
import os
import subprocess
import sys
import time

BUNDLE = 'com.goodnightsleep.app'
APP_DIR = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
BUILD = f'{APP_DIR}/build/ios/iphonesimulator/Runner.app'
CLIPS = f'{APP_DIR}/build/store/clips'
SIM = os.environ.get('SIM') or sys.exit('set SIM to the simulator UDID (LOCAL.md)')
LANG, LOCALE = sys.argv[1], sys.argv[2]
ONLY = sys.argv[3] if len(sys.argv) > 3 else ''
OUT = f'{APP_DIR}/store/screenshots/captures/{LANG}'
EVENING = 23 * 60 + 10


def sh(*args, env=None, check=True):
    return subprocess.run(args, check=check, capture_output=True, text=True, env=env).stdout.strip()


def clock():
    """The TZ and place that put the app's clock at about 23:10 now."""
    now = datetime.datetime.now(datetime.timezone.utc)
    minutes = (EVENING - (now.hour * 60 + now.minute)) % 1440
    if minutes > 14 * 60:
        minutes -= 1440
    minutes = round(minutes / 15) * 15
    sign = '-' if minutes >= 0 else '+'  # POSIX TZ counts west of UTC
    tz = f'GNT{sign}{abs(minutes) // 60}:{abs(minutes) % 60:02d}'
    return tz, f'40.0,{minutes / 4:.1f}'


def reset():
    sh('xcrun', 'simctl', 'boot', SIM, check=False)
    sh('xcrun', 'simctl', 'bootstatus', SIM)
    sh('xcrun', 'simctl', 'uninstall', SIM, BUNDLE, check=False)
    sh('xcrun', 'simctl', 'keychain', SIM, 'reset')
    sh('xcrun', 'simctl', 'spawn', SIM, 'defaults', 'write', '-g', 'AppleLanguages', '-array', LANG)
    sh('xcrun', 'simctl', 'spawn', SIM, 'defaults', 'write', '-g', 'AppleLocale', '-string', LOCALE)
    sh('xcrun', 'simctl', 'shutdown', SIM)
    sh('xcrun', 'simctl', 'boot', SIM)
    sh('xcrun', 'simctl', 'bootstatus', SIM)
    sh('xcrun', 'simctl', 'status_bar', SIM, 'override', '--time', '9:41', '--operatorName', '', '--batteryState',
       'charged', '--batteryLevel', '100', '--cellularMode', 'active', '--cellularBars', '4',
       '--wifiBars', '3')
    sh('xcrun', 'simctl', 'install', SIM, BUILD)
    for service in ('microphone', 'location'):
        sh('xcrun', 'simctl', 'privacy', SIM, 'grant', service, BUNDLE)


def container():
    return sh('xcrun', 'simctl', 'get_app_container', SIM, BUNDLE, 'data')


def launch(mode, tz, place, shots_dir):
    """Leaves the run's orders for the app's driver and starts it on TZ."""
    sh('xcrun', 'simctl', 'terminate', SIM, BUNDLE, check=False)
    os.makedirs(shots_dir, exist_ok=True)
    with open(f'{shots_dir}/run.json', 'w') as f:
        json.dump({'mode': mode, 'place': place, 'shots': ONLY}, f)
    sh('xcrun', 'simctl', 'launch', SIM, BUNDLE, env=dict(os.environ, SIMCTL_CHILD_TZ=tz))


def follow(shots_dir, take):
    """Answers the app's `<name>.wait` files until it says done or failed."""
    deadline = time.time() + 600
    while time.time() < deadline:
        names = sorted(f for f in os.listdir(shots_dir) if f.endswith('.wait')) \
            if os.path.isdir(shots_dir) else []
        for f in names:
            name = f[:-5]
            if name in ('done', 'failed', 'seeded'):
                os.remove(os.path.join(shots_dir, f))
                return name
            if take:
                path = f'{OUT}/{name}.png'
                sh('xcrun', 'simctl', 'io', SIM, 'screenshot', path)
                print(f'  {name}')
            os.remove(os.path.join(shots_dir, f))
        time.sleep(.4)
    return 'timeout'


def main():
    os.makedirs(OUT, exist_ok=True)
    tz, place = clock()
    print(f'{LANG}: app clock {tz}, place {place}')
    if not ONLY:
        reset()
    data = container()
    support = f'{data}/Library/Application Support'
    shots_dir = f'{support}/store_shots'
    if not ONLY:
        base = f'{support}/nights/store_base'
        os.makedirs(base, exist_ok=True)
        if not os.path.isdir(CLIPS):
            sh('python3', f'{APP_DIR}/tool/store/clips.py', CLIPS)
        for f in os.listdir(CLIPS):
            sh('cp', f'{CLIPS}/{f}', base)
        launch('seed', tz, place, shots_dir)
        print('seed:', follow(shots_dir, take=False))
    launch('shots', tz, place, shots_dir)
    print('shots:', follow(shots_dir, take=True))


if __name__ == '__main__':
    main()
