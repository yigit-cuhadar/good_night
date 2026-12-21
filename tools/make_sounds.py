#!/usr/bin/env python3
"""Makes GoodNight's sound library and alarm tones; publishes the library.

The procedure is workflow/sounds.md; the catalog (layers, themes, alarm
tones, prompts, monthly batches) is content/sounds.json.

  python3 tools/make_sounds.py plan --batch N [--budget C] [group ...]
  python3 tools/make_sounds.py generate --batch N [group ...]   calls the API
  python3 tools/make_sounds.py generate --redo <group>_<n> ...  a take again
  python3 tools/make_sounds.py finish [--batch N] [--force] [group ...]   seam, level, encode
  python3 tools/make_sounds.py audition [--port 8765]           the page on localhost
  python3 tools/make_sounds.py pick [--auto]                    builds the release
  python3 tools/make_sounds.py publish --project goodnight-dev|goodnight-prod
                                       [--dry-run] [--remove layer ...]

pick puts the alarm tones into the app's assets/alarm/ (bundled: an alarm
never waits on a download) and the layers into the release; publish
uploads the release to Storage's sounds/ after reading the live catalog,
and records what it published in content/sounds_published.json; prod
takes only the catalog last published to dev. Without a release (a lost
cache) publish republishes the live catalog with content/sounds.json's
names and settings, uploading no sound.

A group is a layer id (roof_rain, far_thunder, ...) or an alarm tone as
alarm_<id> (alarm_dawn_chime). plan and generate refuse a batch above the
budget (default 30000 credits, the Starter month) without --over-budget,
counting what the ledger says this calendar month cost.

Everything made lives in ~/Library/Caches/good_night_sounds/, never in
git: raw/ (as the API sent it), finished/ (the candidates), metrics.json,
picks.json, ledger.json (every attempt of every call: prompt, model,
format, seconds, what it cost or may have cost) and release/sounds/ (what publish uploads). A raw file already in
the cache is never generated again, so a rerun costs nothing.

Keys are read inside this process and never printed or stored: the
ElevenLabs key from the forge's `tools/secret.sh get ELEVENLABS_API_KEY`,
the Storage token from the forge's `tools/google_token.sh` (the Firebase
CLI's login; never gcloud).

Needs numpy, scipy and soundfile (`python3 -m pip install --user
soundfile`: libsndfile reads WAV and MP3 and writes OGG Vorbis). No ffmpeg.
Tests: `cd tools && python3 -m unittest test_make_sounds`.
"""

import argparse
import concurrent.futures
import datetime
import hashlib
import http.client
import http.server
import json
import os
import shutil
import ssl
import subprocess
import sys
import threading
import time
import urllib.error
import urllib.parse
import urllib.request
import uuid
import webbrowser

import numpy as np
from scipy import signal

# Finished format. Channels None keeps a truly stereo source stereo; 1
# folds to mono. One setting per kind, so an engine limit is one edit.
LOOP_RATE = 44100
LOOP_CHANNELS = None
SHOT_RATE = 44100
SHOT_CHANNELS = 1
ALARM_RATE = 44100
OGG_QUALITY = 0.5

# Loudness: integrated LUFS (BS.1770) for loops; a mono file is measured as
# played on both speakers, as the engine plays it. Peaks are true peaks.
LOOP_LUFS = -24.0
LOOP_PEAK_DB = -3.0
SHOT_PEAK_DB = -6.0
# A scatter layer's shots are matched to each other by loudness (the
# engine varies their volume itself); one too peaky stops at the ceiling.
SHOT_LUFS = -26.0
ALARM_PEAK_DB = -1.0

# The seam: the tail is crossfaded into the head over CROSSFADE_S, at the
# offset within SEARCH_S whose overlap best matches the head.
CROSSFADE_S = 2.0
SEARCH_S = 1.0
# A take fails when either measure is above its limit: the jump across the
# wrap over the take's typical sample step, and how unusual the spectrum
# around the wrap is over every other point of the take.
DISCONTINUITY_LIMIT = 4.0
SPECTRAL_LIMIT = 1.6
SPECTRAL_FLOOR_DB = 1.0
MIN_LOOP_S = 20.0
# Shorter than this after trimming is a glitch, not a sound.
MIN_SHOT_S = 0.15
MIN_ALARM_S = 10.0
# L and R differ when the side signal is above this fraction of the mid.
STEREO_MIN_WIDTH = 0.02

# Shots and alarm tones: silence trimmed below these levels under the peak.
ATTACK_DB = -40.0
RELEASE_DB = -50.0
PRE_ROLL_S = 0.01
SHOT_FADE_S = 0.05
# forge_alarm loops the tone and, on iOS, uses it as the notification
# sound only as WAV under 30 s: so a WAV that ends on a fade.
ALARM_MAX_S = 29.0
ALARM_FADE_IN_S = 0.3
ALARM_FADE_OUT_S = 1.5

API = 'https://api.elevenlabs.io/v1/sound-generation'
# Measured, not documented (ElevenLabs' pages disagree: 11, 20, 40): batch 1
# was 669 s of sound effects and the account's character_count rose by
# 6,690, all of it Sound Effects in /v1/usage/character-stats (2026-12-09).
CREDITS_PER_SECOND = 10
# Starter's month: 40,000 credits, about 4,000 s of sound effects.
BUDGET = 40000
# Starter allows 4 sound-effects calls at once.
JOBS = 4
RETRIES = 5
# Tried in order; a refusal (400, 403, 422) moves to the next. Starter has
# no MP3 at 192 kbps; WAV at 48 kHz is documented for non-looping sounds,
# so a loop may be refused it. PCM comes headerless: 16-bit mono.
PCM_RATE, PCM_CHANNELS = 48000, 1
CHAINS = {
    'loop': [('eleven_text_to_sound_v2', f) for f in ('wav_48000', 'pcm_48000', 'mp3_44100_128')],
    'scatter': [(m, f) for m in ('eleven_text_to_sound_v3', 'eleven_text_to_sound_v2')
                for f in ('wav_48000', 'pcm_48000', 'mp3_44100_128')],
}
CHAINS['alarm'] = CHAINS['scatter']
MODELS = {'v2': 'eleven_text_to_sound_v2', 'v3': 'eleven_text_to_sound_v3'}
CATALOG_OBJECT = 'sounds/catalog.json'
# A theme the app draws no scene for brings a still picture.
SCENE_TYPES = {'.png': 'image/png', '.webp': 'image/webp'}
SCENE_MAX_BYTES = 600 * 1024
SYNTH_SECONDS = 30

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), '..'))
CATALOG = os.path.join(ROOT, 'content', 'sounds.json')
# GOOD_NIGHT_SOUNDS_CACHE moves it, for a trial run.
CACHE = os.environ.get('GOOD_NIGHT_SOUNDS_CACHE', os.path.expanduser('~/Library/Caches/good_night_sounds'))
PROJECTS = ('goodnight-dev', 'goodnight-prod')
# The app's languages besides English (`name`), as `l10n` names them.
LANGUAGES = ('tr', 'es', 'de', 'fr', 'pt', 'it', 'ja', 'ko', 'zh-Hant', 'pl', 'nl',
             'ar', 'he', 'id', 'vi', 'th', 'sv', 'da', 'nb', 'cs', 'ro', 'uk', 'hu',
             'ru', 'zh-Hans', 'fi', 'el', 'hr', 'sk', 'ms', 'hi', 'ca')


# ---------------------------------------------------------------- catalog

def load_catalog(path=CATALOG):
    with open(path) as f:
        catalog = json.load(f)
    try:
        validate(catalog)
    except ValueError as e:
        sys.exit(f'{path}: {e}')
    return catalog


def validate(catalog):
    """Raises unless every layer belongs to exactly one theme, in its ring or its inactive,
    and every `l10n` names a layer or theme in the app's languages.

    A layer marked `trial` belongs to none: it is made and auditioned, never released.
    """
    for entry in catalog['layers'] + catalog['themes']:
        l10n = entry.get('l10n', {})
        if not isinstance(l10n, dict):
            raise ValueError(f"{entry['id']}: l10n is not an object")
        for code, name in l10n.items():
            if code not in LANGUAGES:
                raise ValueError(f"{entry['id']}: {code} is not one of the app's other languages")
            if not isinstance(name, str) or not name.strip():
                raise ValueError(f"{entry['id']}: its {code} name is empty")
    ids = [layer['id'] for layer in catalog['layers']]
    trials = {layer['id'] for layer in catalog['layers'] if layer.get('trial')}
    owners = {}
    for theme in catalog['themes']:
        ring, inactive = set(theme['layers']), set(theme['inactive'])
        if ring & inactive:
            raise ValueError(f"{theme['id']} has {', '.join(sorted(ring & inactive))} both on and off")
        for layer in ring | inactive:
            if layer not in ids:
                raise ValueError(f"{theme['id']} names {layer}, which is not a layer")
            if layer in trials:
                raise ValueError(f"{theme['id']} names {layer}, which is a trial")
            if layer in owners:
                raise ValueError(f"{layer} belongs to both {owners[layer]} and {theme['id']}")
            owners[layer] = theme['id']
    unowned = [i for i in ids if i not in owners and i not in trials]
    if unowned:
        raise ValueError(f"{', '.join(unowned)} belong to no theme")
    if catalog['main'] not in {t['id'] for t in catalog['themes']}:
        raise ValueError(f"the main theme {catalog['main']} is not a theme")


def groups_of(catalog):
    """Every layer and alarm tone as a group: {id: {kind, text, seconds, candidates, takes, ...}}.

    `candidates` is how many generate makes (files <id>_1..N), `takes`
    how many a release aims to keep.
    """
    groups = {}
    for layer in catalog['layers']:
        groups[layer['id']] = _group(layer['id'], layer, catalog)
    for tone in catalog['alarmTones']:
        group = _group(f"alarm_{tone['id']}", {**tone, 'kind': 'alarm'}, catalog)
        group['tone'] = tone['id']
        groups[group['id']] = group
    return groups


def _group(group_id, entry, catalog):
    group = {'gainDb': 0, **catalog['defaults'][entry['kind']], **entry, 'id': group_id}
    group.setdefault('candidates', group['takes'])
    if group.get('synth'):
        group['seconds'] = SYNTH_SECONDS
        group['text'] = None
    else:
        group['text'] = f"{entry['prompt']}. {catalog['suffixes'][entry['suffix']]}".strip()
    return group


def select(groups, names, batch=None):
    unknown = [n for n in names if n not in groups]
    if unknown:
        sys.exit(f"Unknown group: {', '.join(unknown)}. Groups: {', '.join(groups)}")
    return {k: g for k, g in groups.items()
            if (not names or k in names) and (batch is None or g['batch'] == batch)}


def candidates(group):
    """The raw files a group needs: (name, n), numbered from 1."""
    return [(f"{group['id']}_{n}", n) for n in range(1, group['candidates'] + 1)]


def credits(group, count=None):
    if group.get('synth'):
        return 0
    return (group['candidates'] if count is None else count) * group['seconds'] * CREDITS_PER_SECOND


def chain(group):
    """The models and formats a group's call tries, its own model first."""
    default = CHAINS[group['kind']]
    model = MODELS.get(group.get('model'), group.get('model'))
    if not model:
        return default
    formats = list(dict.fromkeys(f for _, f in default))
    others = [m for m in dict.fromkeys(m for m, _ in default) if m != model]
    return [(m, f) for m in [model, *others] for f in formats]


def raw_file(cache, name):
    """The cached raw file of a take, whatever its format, or None."""
    for ext in ('wav', 'pcm', 'mp3'):
        path = os.path.join(cache, 'raw', f'{name}.{ext}')
        if os.path.exists(path):
            return path
    return None


def cmd_plan(groups, cache=CACHE, budget=BUDGET, over_budget=False, out=sys.stdout):
    """Prints the calls and credits; returns the total, or exits above the budget."""
    print(f"{'group':<22}{'kind':<8}{'batch':>6}{'cand':>5}{'keep':>5}{'sec':>5}{'credits':>9}"
          f"{'one more':>9}  first ask", file=out)
    for g in groups.values():
        ask = 'synthesized' if g.get('synth') else ', '.join(chain(g)[0])
        print(f"{g['id']:<22}{g['kind']:<8}{g['batch']:>6}{g['candidates']:>5}{g['takes']:>5}{g['seconds']:>5}"
              f"{credits(g):>9}{credits(g, 1):>9}  {ask}", file=out)
    paid = [g for g in groups.values() if not g.get('synth')]
    seconds = sum(g['candidates'] * g['seconds'] for g in paid)
    total = sum(credits(g) for g in groups.values())
    missing = sum(credits(g, 1) for g in groups.values() for name, _ in candidates(g)
                  if not raw_file(cache, name))
    print(f"\n{sum(g['candidates'] for g in paid)} calls, {seconds} s, {total} credits "
          f"({CREDITS_PER_SECOND} a second); budget {budget}, left {budget - total} "
          f"({(budget - total) / CREDITS_PER_SECOND:g} s).", file=out)
    spent = Ledger(cache).month_spent()
    print(f"Not in the cache yet: {missing} credits; spent this month: {spent}.", file=out)
    if spent + missing > budget and not over_budget:
        sys.exit(f'Over the budget by {spent + missing - budget} credits: not planned '
                 f'(--over-budget to allow).')
    return total


# ---------------------------------------------------------------- generate

def forge_root():
    path = ROOT
    while path != os.path.dirname(path):
        if os.path.exists(os.path.join(path, 'tools', 'secret.sh')):
            return path
        path = os.path.dirname(path)
    sys.exit('The forge (tools/secret.sh) was not found above this repo.')


def forge_secret(args, missing):
    """The output of a forge tool that prints a secret; never printed here."""
    got = subprocess.run([os.path.join(forge_root(), 'tools', args[0]), *args[1:]],
                         capture_output=True, text=True)
    if got.returncode != 0 or not got.stdout.strip():
        sys.exit(missing)
    return got.stdout.strip()


def api_key():
    return forge_secret(['secret.sh', 'get', 'ELEVENLABS_API_KEY'],
                        'No ElevenLabs key: run `tools/secret.sh set ELEVENLABS_API_KEY` in the forge.')


class Ledger:
    """Every attempt of every call, as it happens.

    `credits` is what an answered call cost; `maybeCredits` what a call
    that failed after it was sent (a timeout, a dropped connection) may
    have cost. The budget counts both.
    """

    def __init__(self, cache):
        self.path = os.path.join(cache, 'ledger.json')
        self.lock = threading.Lock()

    def add(self, entry):
        with self.lock:
            entries = read_json(self.path, [])
            entries.append(entry)
            write_json(self.path, entries)

    def month_spent(self, now=None):
        """Credits spent or maybe spent in the calendar month of `now`.

        Counted from each call's seconds at today's rate: entries written
        before the rate was measured stored 40 a second.
        """
        month = (now or datetime.datetime.now()).strftime('%Y-%m')
        return sum(e['seconds'] * CREDITS_PER_SECOND for e in read_json(self.path, [])
                   if e['time'].startswith(month) and (e.get('credits') or e.get('maybeCredits')))


def request(key, group, model, fmt):
    """One call; the audio bytes and the response headers."""
    body = {
        'text': group['text'],
        'duration_seconds': group['seconds'],
        'prompt_influence': group['promptInfluence'],
        'loop': group['kind'] == 'loop',
        'model_id': model,
    }
    req = urllib.request.Request(
        f'{API}?output_format={fmt}', data=json.dumps(body).encode(), method='POST',
        headers={'xi-api-key': key, 'Content-Type': 'application/json'})
    with urllib.request.urlopen(req, timeout=180) as response:
        return response.read(), response.headers


SUBSCRIPTION = 'https://api.elevenlabs.io/v1/user/subscription'
# Only sounds made under an active paid plan carry a commercial licence,
# and the licence follows the plan in effect when a sound is made.
PAID_STATUSES = {'active'}


def account(key):
    """The account's subscription: tier, status, character_count, character_limit, ..."""
    req = urllib.request.Request(SUBSCRIPTION, headers={'xi-api-key': key})
    with urllib.request.urlopen(req, timeout=30) as response:
        return json.load(response)


def account_line(sub):
    left = sub['character_limit'] - sub['character_count']
    reset = datetime.datetime.fromtimestamp(sub['next_character_count_reset_unix']).date().isoformat()
    return f"ElevenLabs: tier {sub['tier']} ({sub['status']}), {left} credits left, reset {reset}."


def check_account(sub, need):
    """Exits unless the plan is paid and active and has the credits; no flag overrides it."""
    if sub['tier'] == 'free' or sub['status'] not in PAID_STATUSES:
        sys.exit(f"Not generating: the account is on tier {sub['tier']} with status {sub['status']}, "
                 'and sounds made without an active paid plan have no commercial licence.')
    left = sub['character_limit'] - sub['character_count']
    if left < need:
        sys.exit(f'Not generating: {left} credits left on the account, {need} needed.')


def api_error(e):
    """The API's own words for an HTTP error: its status code and message."""
    body = e.read().decode(errors='replace')
    try:
        detail = json.loads(body).get('detail', body)
    except (ValueError, AttributeError):
        detail = body
    if isinstance(detail, dict):
        detail = ': '.join(str(detail[k]) for k in ('status', 'message') if k in detail) or json.dumps(detail)
    return str(detail)[:300]


# Errors after which the call may have run and been billed: retried, and
# counted as maybe spent.
SENT_ERRORS = (TimeoutError, ConnectionError, http.client.HTTPException, ssl.SSLError)


def generate_one(key, group, name, cache, ledger, tier):
    """Generates one raw file down the group's chain; whether it was made."""
    for model, fmt in chain(group):
        for attempt in range(1, RETRIES + 1):
            entry = {
                'time': datetime.datetime.now().isoformat(timespec='seconds'),
                'group': group['id'], 'file': name, 'text': group['text'], 'model': model,
                'format': fmt, 'seconds': group['seconds'], 'loop': group['kind'] == 'loop',
                'promptInfluence': group['promptInfluence'], 'attempt': attempt, 'tier': tier,
                'credits': 0, 'maybeCredits': 0,
            }
            try:
                audio, headers = request(key, group, model, fmt)
            except urllib.error.HTTPError as e:
                entry.update(status=f'http {e.code}', detail=api_error(e))
                ledger.add(entry)
                if e.code == 401:
                    raise SystemExit(f"ElevenLabs answered 401: {entry['detail']}")
                if e.code in (400, 403, 422):
                    print(f"  {name}: {model} {fmt} refused ({e.code}): {entry['detail']}")
                    break
            except urllib.error.URLError as e:
                if isinstance(e.reason, SENT_ERRORS):
                    entry['maybeCredits'] = credits(group, 1)
                entry.update(status='network', detail=str(e.reason)[:300])
                ledger.add(entry)
            except SENT_ERRORS as e:
                entry.update(status='network', detail=repr(e)[:300], maybeCredits=credits(group, 1))
                ledger.add(entry)
            else:
                entry.update(
                    status='ok', credits=credits(group, 1), bytes=len(audio),
                    concurrency=f"{headers.get('current-concurrent-requests')}/"
                                f"{headers.get('maximum-concurrent-requests')}",
                    requestId=headers.get('request-id'))
                ledger.add(entry)
                path = os.path.join(cache, 'raw', f"{name}.{fmt.split('_')[0]}")
                try:
                    with open(path + '.part', 'wb') as f:
                        f.write(audio)
                    os.replace(path + '.part', path)
                except OSError as e:
                    print(f'  {name}: made but not saved: {e}')
                    return False
                print(f'  {name}: {model} {fmt}, {len(audio) // 1024} KiB')
                return True
            if attempt < RETRIES:
                wait = 3 * 2 ** (attempt - 1)
                print(f"  {name}: {entry['status']}, again in {wait} s")
                time.sleep(wait)
        else:
            print(f'  {name}: gave up after {RETRIES} tries')
            return False
    return False


def synthesize(group, name, n, cache):
    """A noise layer's take from tools/synth_sounds.py, as a raw WAV."""
    import soundfile as sf
    import synth_sounds
    x = synth_sounds.take(group['id'], n - 1, LOOP_RATE, SYNTH_SECONDS)
    sf.write(os.path.join(cache, 'raw', f'{name}.wav'), x, LOOP_RATE, subtype='FLOAT')
    print(f'  {name}: synthesized')
    return True


def forget(cache, name):
    """Removes a take from the cache, so generate makes it again."""
    for folder in ('raw', 'finished'):
        for ext in ('wav', 'pcm', 'mp3', 'ogg'):
            path = os.path.join(cache, folder, f'{name}.{ext}')
            if os.path.exists(path):
                os.remove(path)
    metrics_path = os.path.join(cache, 'metrics.json')
    metrics = read_json(metrics_path, {})
    if metrics.pop(name, None) is not None:
        write_json(metrics_path, metrics)


def cmd_generate(groups, cache=CACHE, jobs=JOBS, budget=BUDGET, over_budget=False, redo=(),
                 key=None):
    if not 1 <= jobs <= JOBS:
        sys.exit(f'--jobs is 1 to {JOBS}, the plan\'s concurrency.')
    by_name = {name: g for g in groups.values() for name, _ in candidates(g)}
    unknown = [r for r in redo if r not in by_name]
    if unknown:
        sys.exit(f"Not a take: {', '.join(unknown)} (names are <group>_<n>).")
    todo = [(g, name, n) for g in groups.values() for name, n in candidates(g)
            if (not redo or name in redo) and (name in redo or not raw_file(cache, name))]
    if not todo:
        print('Everything is in the cache already.')
        return
    ledger = Ledger(cache)
    spend, spent = sum(credits(g, 1) for g, _, _ in todo), ledger.month_spent()
    if spent + spend > budget and not over_budget:
        sys.exit(f'{spent} credits spent this month and {spend} to spend is over the budget '
                 f'of {budget} (--over-budget to allow).')
    synth = [t for t in todo if t[0].get('synth')]
    paid = [t for t in todo if not t[0].get('synth')]
    key = key or (api_key() if paid else None)
    tier = None
    if paid:
        sub = account(key)
        print(account_line(sub))
        check_account(sub, spend)
        tier = sub['tier']
    os.makedirs(os.path.join(cache, 'raw'), exist_ok=True)
    for name in redo:
        forget(cache, name)
    made = [synthesize(g, name, n, cache) for g, name, n in synth]
    if paid:
        print(f'Generating {len(paid)} files, {spend} credits, {jobs} at a time '
              f'({spent} spent this month).')
        with concurrent.futures.ThreadPoolExecutor(jobs) as pool:
            made += pool.map(lambda t: generate_one(key, t[0], t[1], cache, ledger, tier), paid)
        print(f'The ledger is {ledger.path}.')
    print(f'Made {sum(made)} of {len(todo)}.')
    if not all(made):
        sys.exit(1)


# ---------------------------------------------------------------- maths

def db(x):
    return 20 * np.log10(max(float(x), 1e-12))


def two_d(x):
    return x[:, None] if x.ndim == 1 else x


def _k_weighting(sr):
    """BS.1770's two K-weighting biquads at any sample rate (libebur128's form)."""
    k = np.tan(np.pi * 1681.974450955533 / sr)
    q = 0.7071752369554196
    vh = 10 ** (3.999843853973347 / 20)
    vb = vh ** 0.4996667741545416
    a0 = 1 + k / q + k * k
    shelf = ([(vh + vb * k / q + k * k) / a0, 2 * (k * k - vh) / a0, (vh - vb * k / q + k * k) / a0],
             [1, 2 * (k * k - 1) / a0, (1 - k / q + k * k) / a0])
    k = np.tan(np.pi * 38.13547087602444 / sr)
    q = 0.5003270373238773
    a0 = 1 + k / q + k * k
    high_pass = ([1, -2, 1], [1, 2 * (k * k - 1) / a0, (1 - k / q + k * k) / a0])
    return shelf, high_pass


def lufs(x, sr):
    """Integrated loudness (BS.1770-4, gated); mono counts as both speakers."""
    x = two_d(x)
    shelf, high_pass = _k_weighting(sr)
    y = signal.lfilter(*high_pass, signal.lfilter(*shelf, x, axis=0), axis=0)
    block, step = int(0.4 * sr), int(0.1 * sr)
    if len(y) < block:
        return -70.0
    power = np.cumsum(np.concatenate([np.zeros((1, y.shape[1])), y ** 2]), axis=0)
    starts = np.arange(0, len(y) - block + 1, step)
    z = ((power[starts + block] - power[starts]) / block).sum(axis=1)
    if x.shape[1] == 1:
        z = z * 2
    loud = -0.691 + 10 * np.log10(np.maximum(z, 1e-20))
    z = z[loud > -70]
    if not z.size:
        return -70.0
    relative = -0.691 + 10 * np.log10(z.mean()) - 10
    z = z[-0.691 + 10 * np.log10(z) > relative]
    return float(-0.691 + 10 * np.log10(z.mean()))


def true_peak_db(x):
    """The peak after 4x oversampling, in dBFS."""
    return db(np.max(np.abs(signal.resample_poly(two_d(x), 4, 1, axis=0))))


def rms_db(x):
    return db(np.sqrt(np.mean(np.asarray(x) ** 2)))


def stereo_width(x):
    """The side signal's RMS over the mid's; 0 for mono."""
    x = two_d(x)
    if x.shape[1] < 2:
        return 0.0
    mid, side = (x[:, 0] + x[:, 1]) / 2, (x[:, 0] - x[:, 1]) / 2
    return float(np.sqrt(np.mean(side ** 2)) / max(np.sqrt(np.mean(mid ** 2)), 1e-12))


def channels(x, wanted):
    """x with `wanted` channels; None keeps two only when L and R differ."""
    x = two_d(x)
    if x.shape[1] > 1 and (wanted == 1 or (wanted is None and stereo_width(x) < STEREO_MIN_WIDTH)):
        return x.mean(axis=1, keepdims=True)
    return x[:, :2]


def make_loop(x, sr, fade_s=CROSSFADE_S, search_s=SEARCH_S):
    """A take that loops sample-exactly: its tail crossfaded into its head.

    The tail segment x[s:s+L] is laid over the head x[0:L], s picked within
    the search where it best matches the head; the result is x[0:s], so its
    end x[s-1] runs on into x[s], which is where its head now starts. The
    fade keeps the power constant for the overlap's correlation (equal-power
    for unrelated sound, equal-gain for matching sound).
    """
    x = two_d(np.asarray(x, dtype=np.float64))
    n, fade, search = len(x), int(fade_s * sr), int(search_s * sr)
    if n < 2 * fade + search:
        raise ValueError('take too short for its crossfade')
    mono = x.mean(axis=1)
    head = mono[:fade]
    lo = n - fade - search
    region = mono[lo:]
    dots = signal.fftconvolve(region, head[::-1], mode='valid')
    energy = np.cumsum(np.concatenate([[0.0], region ** 2]))
    norms = np.sqrt((energy[fade:] - energy[:-fade]) * np.sum(head ** 2))
    corr = dots / np.maximum(norms, 1e-12)
    best = int(np.argmax(corr))
    s, r = lo + best, float(max(corr[best], 0.0))
    t = (np.arange(fade) / fade)[:, None]
    fade_in, fade_out = np.sin(np.pi / 2 * t), np.cos(np.pi / 2 * t)
    norm = np.sqrt(fade_in ** 2 + fade_out ** 2 + 2 * r * fade_in * fade_out)
    y = x[:s].copy()
    y[:fade] = (x[:fade] * fade_in + x[s:s + fade] * fade_out) / norm
    return y


def resample_loop(x, sr, rate):
    """Resamples a loop as one period, so its wrap stays continuous."""
    if sr == rate:
        return x
    return signal.resample(x, int(round(len(x) * rate / sr)), axis=0)


def resample_shot(x, sr, rate):
    if sr == rate:
        return x
    g = np.gcd(sr, rate)
    return signal.resample_poly(x, rate // g, sr // g, axis=0)


def _log_spectra(frames, floor):
    window = np.hanning(frames.shape[-1])
    return 20 * np.log10(np.maximum(np.abs(np.fft.rfft(frames * window, axis=-1)), floor))


def seam(x, sr):
    """How the wrap of a loop compares with the rest of it.

    discontinuity: the jump from the last sample to the first over the
    take's RMS sample step. spectral: for the wrap and for every other frame
    boundary of the take, the log spectrum of the frame straddling the
    boundary against its two neighbours', and the two neighbours against
    each other; the wrap's value over the median of the others (1 is
    ordinary). score: the larger of both over its limit; above 1 fails.
    """
    x = two_d(np.asarray(x, dtype=np.float64))
    mono = x.mean(axis=1)
    step = np.sqrt(np.mean(np.diff(np.concatenate([mono, mono[:1]])) ** 2))
    discontinuity = float(np.max(np.abs(x[0] - x[-1])) / max(step, 1e-12))
    frame = 1 << int(round(np.log2(sr * 0.046)))
    n = len(mono)
    bounds = np.arange(0, n - frame, frame)
    idx = np.arange(frame)
    take = lambda starts: mono[(starts[:, None] + idx[None, :]) % n]
    # Bins more than 80 dB under the take's loudest are one floor: inaudible
    # detail must not count.
    floor = np.max(np.abs(np.fft.rfft(take(bounds) * np.hanning(frame), axis=-1))) * 1e-4
    before, after = _log_spectra(take(bounds - frame), floor), _log_spectra(take(bounds), floor)
    straddle = _log_spectra(take(bounds - frame // 2), floor)
    adjacent = np.mean(np.abs(before - after), axis=1)
    middle = np.mean(np.abs(straddle - (before + after) / 2), axis=1)
    # A difference under 1 dB is inaudible however steady the rest is.
    typical = lambda d: max(np.median(d[1:]), SPECTRAL_FLOOR_DB)
    spectral = float(max(adjacent[0] / typical(adjacent), middle[0] / typical(middle)))
    score = max(discontinuity / DISCONTINUITY_LIMIT, spectral / SPECTRAL_LIMIT)
    return {'discontinuity': round(discontinuity, 3), 'spectral': round(spectral, 3),
            'seam': round(score, 3)}


def level(x, sr, target, peak_db):
    """x at the target loudness, or quieter if its peak would pass peak_db."""
    gain_db = min(target - lufs(x, sr), peak_db - true_peak_db(x))
    return x * 10 ** (gain_db / 20)


def peak_level(x, peak_db):
    return x * 10 ** ((peak_db - true_peak_db(x)) / 20)


def trim_shot(x, sr, fade_s=SHOT_FADE_S):
    """Cuts the silence before the attack and after the release; fades the end to zero."""
    x = two_d(np.asarray(x, dtype=np.float64))
    level = np.max(np.abs(x), axis=1)
    top = level.max()
    if top <= 0:
        raise ValueError('silent shot')
    start = max(int(np.flatnonzero(level > top * 10 ** (ATTACK_DB / 20))[0]) - int(PRE_ROLL_S * sr), 0)
    end = int(np.flatnonzero(level > top * 10 ** (RELEASE_DB / 20))[-1]) + 1
    fade = int(fade_s * sr)
    end = min(end + fade, len(x))
    y = x[start:end].copy()
    y[:int(0.003 * sr)] *= np.linspace(0, 1, int(0.003 * sr))[:, None]
    y[-fade:] *= np.linspace(1, 0, fade)[:, None]
    return y


def fade_ends(x, sr, fade_in_s, fade_out_s):
    y = x.copy()
    a, b = int(fade_in_s * sr), int(fade_out_s * sr)
    y[:a] *= np.sin(np.pi / 2 * np.linspace(0, 1, a))[:, None] ** 2
    y[-b:] *= np.cos(np.pi / 2 * np.linspace(0, 1, b))[:, None] ** 2
    return y


def levels(x, sr):
    return {'lufs': round(lufs(x, sr), 2), 'rmsDb': round(rms_db(x), 2),
            'peakDb': round(true_peak_db(x), 2), 'crestDb': round(true_peak_db(x) - rms_db(x), 2),
            'width': round(stereo_width(x), 3), 'channels': int(two_d(x).shape[1]),
            'seconds': round(len(x) / sr, 3)}


# ---------------------------------------------------------------- finish

def read_json(path, default):
    if not os.path.exists(path):
        return default
    with open(path) as f:
        return json.load(f)


def write_json(path, data, sort_keys=True):
    tmp = path + '.tmp'
    with open(tmp, 'w') as f:
        json.dump(data, f, indent=1, sort_keys=sort_keys)
        f.write('\n')
    os.replace(tmp, path)


def finished_name(group, name):
    return f"{name}.{'wav' if group['kind'] == 'alarm' else 'ogg'}"


def decode(path):
    import soundfile as sf
    if path.endswith('.pcm'):
        x = np.fromfile(path, dtype='<i2').astype(np.float64) / 32768
        return x.reshape(-1, PCM_CHANNELS), PCM_RATE
    return sf.read(path, always_2d=True, dtype='float64')


def encode(x, sr, path):
    import soundfile as sf
    if path.endswith('.wav'):
        sf.write(path, x, sr, subtype='PCM_16')
    else:
        sf.write(path, x, sr, format='OGG', subtype='VORBIS', compression_level=1 - OGG_QUALITY)


def encode_under(x, sr, path, peak_db):
    """Encodes x so the decoded file's true peak stays under peak_db; the decoded file.

    Vorbis's coding noise can lift a peak a little past the level set
    before encoding: then the gain drops by the excess and it is encoded
    again.
    """
    for _ in range(4):
        encode(x, sr, path)
        y, decoded_sr = decode(path)
        over = true_peak_db(y) - peak_db
        if over <= 0:
            return y, decoded_sr
        x = x * 10 ** (-(over + 0.05) / 20)
    raise ValueError(f'peak stays {over:.2f} dB over {peak_db} dBFS after encoding')


def finish_one(group, raw):
    """The finished audio of one raw file, its rate and its peak ceiling."""
    x, sr = decode(raw)
    if group['kind'] == 'loop':
        y = make_loop(channels(x, LOOP_CHANNELS), sr)
        y = level(resample_loop(y, sr, LOOP_RATE), LOOP_RATE, LOOP_LUFS + group['gainDb'], LOOP_PEAK_DB)
        return y, LOOP_RATE, LOOP_PEAK_DB
    if group['kind'] == 'scatter':
        y = trim_shot(channels(x, SHOT_CHANNELS), sr)
        y = level(resample_shot(y, sr, SHOT_RATE), SHOT_RATE, SHOT_LUFS + group['gainDb'], SHOT_PEAK_DB)
        return y, SHOT_RATE, SHOT_PEAK_DB
    y = trim_shot(channels(x, 1), sr)
    y = resample_shot(y[:int(ALARM_MAX_S * sr)], sr, ALARM_RATE)
    y = peak_level(fade_ends(y, ALARM_RATE, ALARM_FADE_IN_S, ALARM_FADE_OUT_S), ALARM_PEAK_DB)
    return y, ALARM_RATE, ALARM_PEAK_DB


def judge(group, y, sr, before):
    """Metrics of a finished file as decoded.

    A loop's seam is measured before encoding (`before`): Vorbis's own
    coding noise would read as a spectral change on near-pure tones. The
    decoded file must keep every sample (gapless) and not jump at the wrap.
    """
    m = levels(y, sr)
    if group['kind'] == 'loop':
        m.update(seam(before, sr))
        m['gapless'] = len(y) == len(before)
        m['decodedDiscontinuity'] = seam(y, sr)['discontinuity']
        m['pass'] = (m['seam'] <= 1 and m['gapless'] and m['seconds'] >= MIN_LOOP_S
                     and m['decodedDiscontinuity'] <= DISCONTINUITY_LIMIT)
    else:
        # How far the first second stands above the whole: a gentle start is low.
        m['startDb'] = round(rms_db(y[:sr]) - m['rmsDb'], 2)
        m['pass'] = m['seconds'] >= (MIN_ALARM_S if group['kind'] == 'alarm' else MIN_SHOT_S)
    return m


def keep_or_replace(path, new, released, name, renamed):
    """Keeps the old file when the new one decodes the same; notes a released one that changes."""
    if os.path.exists(path) and np.array_equal(decode(path)[0], decode(new)[0]):
        os.remove(new)
        return
    if os.path.exists(path) and sha256_of(path) in released:
        renamed.append(name)
    os.replace(new, path)


def cmd_finish(groups, cache=CACHE, force=False, out=sys.stdout):
    """Finishes every raw take not finished yet (all with force).

    Vorbis streams carry a random serial number, so encoding again changes a file's
    hash and so its released name: a take finished again whose audio
    comes out the same keeps its old file, and one whose audio changed
    while it is in the release is named, as its next pick renames it.
    """
    finished = os.path.join(cache, 'finished')
    os.makedirs(finished, exist_ok=True)
    metrics_path = os.path.join(cache, 'metrics.json')
    metrics = read_json(metrics_path, {})
    released = {f['sha256'] for f in release_entries(
        read_json(os.path.join(cache, 'release', 'sounds', 'catalog.json'), {'layers': [], 'themes': []}))}
    renamed = []

    def show(name, m):
        shown = ('seam', 'lufs', 'peakDb', 'crestDb', 'width', 'seconds', 'error')
        print(f"{'ok  ' if m['pass'] else 'FAIL'} {name}: "
              + ', '.join(f'{k} {m[k]}' for k in shown if k in m), file=out)

    for group in groups.values():
        for name, _ in candidates(group):
            raw = raw_file(cache, name)
            if not raw:
                continue
            path = os.path.join(finished, finished_name(group, name))
            if not force and os.path.exists(path) and name in metrics:
                continue
            new = path + '.new' + os.path.splitext(path)[1]
            try:
                y, sr, peak_db = finish_one(group, raw)
                m = judge(group, *encode_under(y, sr, new, peak_db), y)
                m['file'] = os.path.basename(path)
                keep_or_replace(path, new, released, name, renamed)
            except (ValueError, RuntimeError) as e:
                if os.path.exists(new):
                    os.remove(new)
                m = {'pass': False, 'error': str(e), 'file': None}
            m['source'] = os.path.basename(raw)
            metrics[name] = m
            show(name, m)
    write_json(metrics_path, metrics)
    if renamed:
        print(f"Released takes whose audio changed, renamed by their next pick: {', '.join(renamed)}",
              file=out)


# ---------------------------------------------------------------- pick

# The fewest kept takes a group is released with.
MIN_KEPT = {'loop': 1, 'scatter': 2, 'alarm': 1}


def auto_picks(groups, metrics):
    """The best candidates that passed, up to each group's `takes`, best first.

    Loops rank by their seam, shots and tones by how gently they start.
    """
    picks = {}
    for g in groups.values():
        passed = [(m.get('seam', m.get('startDb', 0)), n) for name, n in candidates(g)
                  if (m := metrics.get(name, {})).get('pass')]
        picks[g['id']] = [n for _, n in sorted(passed)[:g['takes']]]
    return picks


def sha256_of(path):
    with open(path, 'rb') as f:
        return hashlib.sha256(f.read()).hexdigest()


def file_entry(path, release):
    return {'path': os.path.relpath(path, release), 'bytes': os.path.getsize(path),
            'sha256': sha256_of(path)}


def assemble(catalog, files, scenes):
    """The published catalog's content from the layers that have files.

    Only layers with files, and themes whose ring layers all have files
    (with their scene from `scenes`, if any) and the inactive layers among
    those; layers and themes in the order of content/sounds.json.
    """
    layers = []
    for layer in catalog['layers']:
        if layer['id'] in files and not layer.get('trial'):
            entry = {'id': layer['id'], 'name': layer['name'], **_l10n(layer),
                     'kind': layer['kind'], 'files': files[layer['id']]}
            if layer['kind'] == 'scatter':
                entry.update(minGapSeconds=layer['minGapSeconds'], maxGapSeconds=layer['maxGapSeconds'])
            layers.append(entry)
    have = {layer['id'] for layer in layers}
    themes = [{'id': t['id'], 'name': t['name'], **_l10n(t), 'layers': t['layers'],
               'inactive': [i for i in t['inactive'] if i in have],
               **({'scene': scenes[t['id']]} if t['id'] in scenes else {})}
              for t in catalog['themes'] if set(t['layers']) <= have]
    return {'main': catalog['main'], 'layers': layers, 'themes': themes}


def _l10n(entry):
    """An entry's names in other languages, when it has any."""
    return {'l10n': entry['l10n']} if entry.get('l10n') else {}


def scene_entry(theme, root):
    """A theme's scene picture as released, its source; exits on a bad one."""
    source = os.path.join(root, theme['scene'])
    ext = os.path.splitext(source)[1].lower()
    if ext not in SCENE_TYPES or not os.path.isfile(source):
        sys.exit(f"{theme['id']}: the scene {theme['scene']} is not a PNG or WebP file in the repo.")
    size = os.path.getsize(source)
    if not 0 < size < SCENE_MAX_BYTES:
        sys.exit(f"{theme['id']}: the scene is {size} bytes; it must be under {SCENE_MAX_BYTES}.")
    digest = sha256_of(source)
    return {'path': f"sounds/scenes/{theme['id']}.{digest[:6]}{ext}", 'bytes': size, 'sha256': digest}, source


def scenes_of(built):
    return {t['id']: t['scene'] for t in built['themes'] if 'scene' in t}


def release_entries(built):
    """Every file a catalog names: the layers' and the scenes'."""
    return [f for layer in built['layers'] for f in layer['files']] + list(scenes_of(built).values())


def content_sha(built):
    """The catalog's content without its version, as a SHA-256; a theme's ring in its order."""
    content = {k: v for k, v in built.items() if k != 'version'}
    content['themes'] = [{**t, 'layers': list(t['layers'].items())} for t in built.get('themes', [])]
    return hashlib.sha256(json.dumps(content, sort_keys=True).encode()).hexdigest()


def cmd_pick(catalog, picks, metrics, cache=CACHE, root=ROOT, out=sys.stdout):
    """Builds release/sounds/ (the layers' files and catalog.json) and the alarm tones.

    A group is released with the takes its picks keep, in pick order (a
    loop at least 1, a scatter layer at least 2, an alarm tone exactly 1);
    one picked again replaces its files, and groups not picked keep the
    previous release's. A file is named by its candidate number and its
    content's hash, so the same take keeps its name whatever else is kept.
    Trial layers are never released.
    Alarm tones go into the app's assets/alarm/, not the release. Nothing
    is copied unless the main theme is complete; the version moves only
    when the catalog's content changes.
    """
    groups = groups_of(catalog)
    release = os.path.join(cache, 'release')
    catalog_path = os.path.join(release, 'sounds', 'catalog.json')
    previous = read_json(catalog_path, {'version': 0, 'layers': []})
    files = {layer['id']: layer['files'] for layer in previous['layers']}
    copies = []
    for gid, kept in sorted(picks.items()):
        group = groups.get(gid)
        if group is None:
            print(f'{gid}: not in the catalog, skipped', file=out)
            continue
        kept = list(dict.fromkeys(kept))
        if not kept:
            continue
        if group.get('trial'):
            print(f'{gid}: a trial layer, not released', file=out)
            continue
        least = MIN_KEPT[group['kind']]
        unfinished = [n for n in kept if not metrics.get(f'{gid}_{n}', {}).get('file')]
        if unfinished or len(kept) < least or (group['kind'] == 'alarm' and len(kept) > 1):
            print(f"{gid}: {len(kept)} kept, {len(unfinished)} of them not finished; it needs "
                  f"{'exactly' if group['kind'] == 'alarm' else 'at least'} {least}: not released", file=out)
            continue
        entries = []
        for n in kept:
            name = f'{gid}_{n}'
            source = os.path.join(cache, 'finished', metrics[name]['file'])
            if group['kind'] == 'alarm':
                copies.append((source, os.path.join(root, 'assets', 'alarm', f"{group['tone']}.wav")))
                continue
            digest = sha256_of(source)
            path = f'sounds/{gid}/{gid}_{n}.{digest[:6]}{os.path.splitext(source)[1]}'
            copies.append((source, os.path.join(release, path)))
            entries.append({'path': path, 'bytes': os.path.getsize(source), 'sha256': digest})
        if entries:
            files[gid] = entries
    scenes = {}
    for theme in catalog['themes']:
        if 'scene' in theme:
            entry, source = scene_entry(theme, root)
            scenes[theme['id']] = entry
            copies.append((source, os.path.join(release, entry['path'])))
    built = assemble(catalog, files, scenes)
    if catalog['main'] not in {t['id'] for t in built['themes']}:
        print(f"The main theme {catalog['main']} is not complete: nothing is released.", file=out)
        return None
    published = {t['id'] for t in built['themes']}
    copies = [(s_, t_) for s_, t_ in copies
              if '/sounds/scenes/' not in t_.replace(os.sep, '/')
              or os.path.basename(t_).split('.')[0] in published]
    for source, target in copies:
        os.makedirs(os.path.dirname(target), exist_ok=True)
        shutil.copyfile(source, target)
        print(target, file=out)
    changed = content_sha(built) != content_sha(previous) if previous['layers'] else True
    built['version'] = previous['version'] + 1 if changed else previous['version']
    os.makedirs(os.path.dirname(catalog_path), exist_ok=True)
    # Unsorted: a ring is in the order the app plays it.
    write_json(catalog_path, built, sort_keys=False)
    listed = {f['path'] for f in release_entries(built)}
    for folder, _, names in os.walk(os.path.join(release, 'sounds')):
        for name in names:
            path = os.path.relpath(os.path.join(folder, name), release)
            if name != 'catalog.json' and path not in listed:
                os.remove(os.path.join(release, path))
    print(f"Release {built['version']}{'' if changed else ' (unchanged)'}: {len(built['layers'])} layers, "
          f"{len(built['themes'])} themes ({', '.join(t['id'] for t in built['themes'])}), in {release}",
          file=out)
    return built


# ---------------------------------------------------------------- publish

class Storage:
    """The project's Firebase Storage bucket, through the Firebase CLI's login."""

    def __init__(self, project):
        self.project = project
        self.bucket = f'{project}.firebasestorage.app'
        self.token = forge_secret(['google_token.sh'], 'No Firebase CLI login: run `firebase login`.')

    def _call(self, method, url, data=None, headers=None):
        req = urllib.request.Request(url, data=data, method=method, headers={
            'Authorization': f'Bearer {self.token}', 'X-Goog-User-Project': self.project, **(headers or {})})
        with urllib.request.urlopen(req, timeout=120) as response:
            return response.read()

    def _object(self, name, media=False):
        return (f'https://storage.googleapis.com/storage/v1/b/{self.bucket}/o/'
                f"{urllib.parse.quote(name, safe='')}" + ('?alt=media' if media else ''))

    def catalog(self):
        """The live catalog, or None."""
        try:
            return json.loads(self._call('GET', self._object(CATALOG_OBJECT, True)))
        except urllib.error.HTTPError as e:
            if e.code == 404:
                return None
            raise

    def exists(self, name):
        try:
            self._call('GET', self._object(name))
            return True
        except urllib.error.HTTPError as e:
            if e.code == 404:
                return False
            raise

    def upload(self, name, data, kind, cache_control):
        boundary = uuid.uuid4().hex
        meta = json.dumps({'name': name, 'contentType': kind, 'cacheControl': cache_control})
        body = (f'--{boundary}\r\nContent-Type: application/json; charset=UTF-8\r\n\r\n{meta}\r\n'
                f'--{boundary}\r\nContent-Type: {kind}\r\n\r\n').encode() + data + \
            f'\r\n--{boundary}--\r\n'.encode()
        self._call('POST', f'https://storage.googleapis.com/upload/storage/v1/b/{self.bucket}/o'
                   '?uploadType=multipart', body, {'Content-Type': f'multipart/related; boundary={boundary}'})


def seed_mismatch(catalog, live, built, root):
    """What content/sounds.json changed that a catalog seeded from the live one cannot carry without takes."""
    problems = []
    released = [layer for layer in catalog['layers'] if not layer.get('trial')]
    for kind, wanted in (('layers', released), ('themes', catalog['themes'])):
        want, have = [e['id'] for e in wanted], {e['id'] for e in live[kind]}
        out = {e['id'] for e in built[kind]}
        problems += [f'{i} is in content/sounds.json, not live' for i in want if i not in have]
        problems += [f'{i} is live, not in content/sounds.json' for i in sorted(have - set(want))]
        problems += [f'{i} is live, but its files are not all in Storage'
                     for i in want if i in have and i not in out]
    live_kinds = {layer['id']: layer['kind'] for layer in live['layers']}
    problems += [f"{layer['id']} is {live_kinds[layer['id']]} live, {layer['kind']} in content/sounds.json"
                 for layer in built['layers'] if live_kinds[layer['id']] != layer['kind']]
    scenes = scenes_of(built)
    for theme in catalog['themes']:
        want = scene_entry(theme, root)[0]['sha256'] if 'scene' in theme else None
        if want != scenes.get(theme['id'], {}).get('sha256'):
            problems.append(f"{theme['id']}: its scene is not the live one")
    return problems


def differences(old, new, path=''):
    """Every value two catalogs differ in, a line each; layers and themes are matched by id.

    Order counts where the app reads it: the lists of layers and themes and
    a theme's ring.
    """
    def order(old_ids, new_ids):
        shared = [[i for i in a if i in b] for a, b in ((old_ids, new_ids), (new_ids, old_ids))]
        return [f'{path} order: {shared[0]} -> {shared[1]}'] if shared[0] != shared[1] else []

    if isinstance(old, list) and isinstance(new, list) and all(
            isinstance(e, dict) and 'id' in e for e in old + new):
        lines = order([e['id'] for e in old], [e['id'] for e in new])
        return lines + differences({e['id']: e for e in old}, {e['id']: e for e in new}, path)
    if isinstance(old, dict) and isinstance(new, dict):
        ring = path.startswith('themes.') and path.endswith('.layers') and path.count('.') == 2
        return (order(list(old), list(new)) if ring else []) + [
            line for k in dict.fromkeys([*old, *new])
            for line in differences(old.get(k), new.get(k), f'{path}.{k}' if path else k)]
    if old == new:
        return []
    show = lambda v: 'absent' if v is None else json.dumps(v, ensure_ascii=False)
    return [f'{path}: {show(old)} -> {show(new)}']


def cmd_publish(catalog, project, dry_run, storage, remove=(), cache=CACHE, root=ROOT, out=sys.stdout):
    """Publishes the release to the project: new files first, the catalog last.

    The live catalog is read first: its layers missing from the local
    release are carried when their files are in Storage; a layer or theme
    it has and the new one lacks is refused unless `remove` names the layer.
    With no local release (a lost cache) the live catalog is the release:
    its files with what content/sounds.json says of them, refused unless
    the two have the same layers, themes, kinds and scenes. A dry run
    prints every difference from the live catalog.
    Prod takes only what dev was last given.
    """
    release = os.path.join(cache, 'release')
    local = read_json(os.path.join(release, 'sounds', 'catalog.json'), None)
    seeded = local is None
    if seeded:
        if remove:
            sys.exit('--remove needs a release: without one only names and settings change.')
        local = {'version': 0, 'layers': [], 'themes': []}
    local_files = release_entries(local)
    for entry in local_files:
        path = os.path.join(release, entry['path'])
        if not os.path.exists(path) or file_entry(path, release) != entry:
            sys.exit(f"{entry['path']} does not match the release: run pick again.")
    live = storage.catalog()
    if seeded and live is None:
        sys.exit('No release and no live catalog: run pick first.')
    if seeded:
        print(f'No local release: the catalog live in {project} with the names and settings of '
              'content/sounds.json; only the catalog is uploaded.', file=out)
    files = {layer['id']: layer['files'] for layer in local['layers']}
    known = {layer['id'] for layer in catalog['layers']}
    for layer in (live or {}).get('layers', []):
        if layer['id'] not in files and layer['id'] in known and layer['id'] not in remove and all(
                storage.exists(f['path']) for f in layer['files']):
            files[layer['id']] = layer['files']
            print(f"carried from the live catalog: {layer['id']}", file=out)
    scenes = scenes_of(live) if live else {}
    scenes = {t: e for t, e in scenes.items() if storage.exists(e['path'])}
    scenes.update(scenes_of(local))
    built = assemble(catalog, files, scenes)
    if seeded:
        problems = seed_mismatch(catalog, live, built, root)
        if problems:
            sys.exit('Not published without a release, as it needs new takes: ' + '; '.join(problems) + '.')
    if catalog['main'] not in {t['id'] for t in built['themes']}:
        sys.exit(f"The main theme {catalog['main']} is not complete: not published.")
    if live:
        have = {layer['id'] for layer in built['layers']}
        dropped = [layer['id'] for layer in live['layers'] if layer['id'] not in have]
        rings = {t['id']: set(t['layers']) for t in live['themes']}
        lost = [t for t in rings if t not in {b['id'] for b in built['themes']} and not rings[t] & set(remove)]
        unnamed = [d for d in dropped if d not in remove]
        if unnamed or lost:
            sys.exit(f"The live catalog has {', '.join(unnamed + lost)}, which this one drops: "
                     f"name the layers with --remove to drop them.")
    sha = content_sha(built)
    if live and content_sha(live) == sha:
        print(f"{project} has this catalog already (version {live['version']}).", file=out)
        return None
    records_path = os.path.join(root, 'content', 'sounds_published.json')
    records = read_json(records_path, {})
    if project == 'goodnight-prod' and records.get('goodnight-dev', {}).get('sha256') != sha:
        sys.exit('This catalog is not the one last published to goodnight-dev: publish it there first.')
    built['version'] = max(local['version'], (live or {}).get('version', 0)) + 1
    uploads = [f for f in release_entries(built) if f in local_files]
    if dry_run:
        if live:
            print(f'differences from the live catalog (version {live["version"]}):', file=out)
            for line in differences(live, built):
                print(f'  {line}', file=out)
        for entry in uploads:
            print(f"would upload {entry['path']} ({entry['bytes']} bytes) unless there", file=out)
        print(f"would upload {CATALOG_OBJECT} last, version {built['version']}: "
              f"{len(built['layers'])} layers, themes {', '.join(t['id'] for t in built['themes'])}", file=out)
        return built
    for entry in uploads:
        if storage.exists(entry['path']):
            continue
        with open(os.path.join(release, entry['path']), 'rb') as f:
            kind = SCENE_TYPES.get(os.path.splitext(entry['path'])[1], 'audio/ogg')
            storage.upload(entry['path'], f.read(), kind, 'public, max-age=31536000, immutable')
        print(f"uploaded {entry['path']}", file=out)
    storage.upload(CATALOG_OBJECT, json.dumps(built, indent=1).encode(), 'application/json', 'no-cache')
    records[project] = {'version': built['version'], 'sha256': sha,
                        'date': datetime.date.today().isoformat()}
    write_json(records_path, records)
    os.makedirs(cache, exist_ok=True)
    write_json(os.path.join(cache, 'published.json'), records)
    print(f"Published version {built['version']} to gs://{project}.firebasestorage.app/sounds/; "
          f"recorded in content/sounds_published.json.", file=out)
    return built


# ---------------------------------------------------------------- audition

def valid_picks(picks, groups):
    return isinstance(picks, dict) and all(
        k in groups and isinstance(v, list) and all(isinstance(n, int) for n in v)
        for k, v in picks.items())


def audition_handler(catalog, port, cache=CACHE, root=ROOT):
    groups = groups_of(catalog)
    picks_path = os.path.join(cache, 'picks.json')
    hosts = {f'127.0.0.1:{port}', f'localhost:{port}'}

    class Handler(http.server.BaseHTTPRequestHandler):
        def log_message(self, *args):
            pass

        def send(self, code, body, kind):
            self.send_response(code)
            self.send_header('Content-Type', kind)
            self.send_header('Content-Length', str(len(body)))
            self.send_header('Cache-Control', 'no-store')
            self.end_headers()
            self.wfile.write(body)

        def do_GET(self):
            path = self.path.split('?')[0]
            if path in ('/', '/index.html'):
                with open(os.path.join(root, 'design', 'sound_audition.html'), 'rb') as f:
                    return self.send(200, f.read(), 'text/html; charset=utf-8')
            if path == '/api/state':
                state = {'groups': groups, 'themes': catalog['themes'], 'main': catalog['main'],
                         'metrics': read_json(os.path.join(cache, 'metrics.json'), {}),
                         'picks': read_json(picks_path, {})}
                return self.send(200, json.dumps(state).encode(), 'application/json')
            if path.startswith('/cache/'):
                file = os.path.join(cache, 'finished', os.path.basename(urllib.parse.unquote(path)))
                if os.path.isfile(file):
                    kind = 'audio/wav' if file.endswith('.wav') else 'audio/ogg'
                    with open(file, 'rb') as f:
                        return self.send(200, f.read(), kind)
            self.send(404, b'not found', 'text/plain')

        def do_POST(self):
            if self.path != '/api/picks':
                return self.send(404, b'not found', 'text/plain')
            origin = self.headers.get('Origin')
            if (self.headers.get('Host') not in hosts
                    or (origin is not None and origin not in {f'http://{h}' for h in hosts})
                    or (self.headers.get('Content-Type') or '').split(';')[0].strip() != 'application/json'):
                return self.send(403, b'only from this page', 'text/plain')
            try:
                picks = json.loads(self.rfile.read(int(self.headers['Content-Length'])))
            except (ValueError, TypeError):
                picks = None
            if not valid_picks(picks, groups):
                return self.send(400, b'bad picks', 'text/plain')
            write_json(picks_path, picks)
            self.send(200, json.dumps({'saved': picks_path}).encode(), 'application/json')

    return Handler


def cmd_audition(catalog, port, browser=True):
    server = http.server.ThreadingHTTPServer(('127.0.0.1', port), audition_handler(catalog, port))
    url = f'http://127.0.0.1:{port}/'
    print(f'Audition at {url} (Ctrl-C stops it). Picks are saved to {CACHE}/picks.json.')
    if browser:
        webbrowser.open(url)
    try:
        server.serve_forever()
    except KeyboardInterrupt:
        pass


# ---------------------------------------------------------------- main

def main(argv):
    parser = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    sub = parser.add_subparsers(dest='command', required=True)
    for name in ('plan', 'generate', 'finish'):
        p = sub.add_parser(name)
        p.add_argument('groups', nargs='*')
        p.add_argument('--batch', type=int)
    for name in ('plan', 'generate'):
        sub.choices[name].add_argument('--budget', type=int, default=BUDGET)
        sub.choices[name].add_argument('--over-budget', action='store_true')
    sub.choices['finish'].add_argument('--force', action='store_true', help='finish finished takes again')
    sub.choices['generate'].add_argument('--jobs', type=int, default=JOBS, choices=range(1, JOBS + 1))
    sub.choices['generate'].add_argument('--redo', nargs='+', default=[], metavar='GROUP_N')
    audition = sub.add_parser('audition')
    audition.add_argument('--port', type=int, default=8765)
    audition.add_argument('--no-browser', action='store_true')
    pick = sub.add_parser('pick')
    pick.add_argument('--auto', action='store_true', help="keep the best passing candidates, up to each group's takes")
    publish = sub.add_parser('publish')
    publish.add_argument('--project', required=True, choices=PROJECTS)
    publish.add_argument('--dry-run', action='store_true')
    publish.add_argument('--remove', nargs='+', default=[], metavar='LAYER',
                         help='layers the live catalog has that this one may drop')
    args = parser.parse_args(argv)
    catalog = load_catalog()
    groups = groups_of(catalog)
    if args.command == 'plan':
        secret = os.path.join(forge_root(), 'tools', 'secret.sh')
        if subprocess.run([secret, 'has', 'ELEVENLABS_API_KEY'], capture_output=True).returncode == 0:
            try:
                print(account_line(account(api_key())))
            except (OSError, ValueError, KeyError) as e:
                print(f'ElevenLabs account not read: {type(e).__name__}')
        cmd_plan(select(groups, args.groups, args.batch), budget=args.budget, over_budget=args.over_budget)
    elif args.command == 'generate':
        if args.batch is None and not args.groups and not args.redo:
            sys.exit('Name a --batch, groups or --redo takes.')
        cmd_generate(select(groups, args.groups, args.batch), budget=args.budget,
                     over_budget=args.over_budget, jobs=args.jobs, redo=args.redo)
    elif args.command == 'finish':
        cmd_finish(select(groups, args.groups, args.batch), force=args.force)
    elif args.command == 'audition':
        cmd_audition(catalog, args.port, not args.no_browser)
    elif args.command == 'pick':
        metrics = read_json(os.path.join(CACHE, 'metrics.json'), {})
        picks_path = os.path.join(CACHE, 'picks.json')
        if args.auto:
            picks = auto_picks(groups, metrics)
            write_json(picks_path, picks)
        else:
            picks = read_json(picks_path, None)
            if picks is None:
                sys.exit(f'No picks at {picks_path}: save them in the audition page, or use --auto.')
        if cmd_pick(catalog, picks, metrics) is None:
            sys.exit(1)
    else:
        cmd_publish(catalog, args.project, args.dry_run, Storage(args.project), remove=args.remove)


if __name__ == '__main__':
    main(sys.argv[1:])
