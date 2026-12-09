#!/usr/bin/env python3
"""Makes GoodNight's sound library and alarm tones, and publishes them.

The procedure is workflow/sounds.md; the catalog (layers, themes, alarm
tones, prompts, monthly batches) is content/sounds.json.

  python3 tools/make_sounds.py plan --batch N [--budget C] [group ...]
  python3 tools/make_sounds.py generate --batch N [group ...]   calls the API
  python3 tools/make_sounds.py generate --redo <group>_<n> ...  a take again
  python3 tools/make_sounds.py finish [--batch N] [--force] [group ...]   seam, level, encode
  python3 tools/make_sounds.py audition [--port 8765]           the page on localhost
  python3 tools/make_sounds.py pick [--auto]                    builds the release
  python3 tools/make_sounds.py publish --project goodnight-dev|goodnight-prod [--dry-run]

A group is a layer id (roof_rain, far_thunder, ...) or an alarm tone as
alarm_<id> (alarm_dawn_chime). plan and generate refuse a batch above the
budget (default 30000 credits, the Starter month) without --over-budget.

Everything made lives in ~/Library/Caches/good_night_sounds/, never in
git: raw/ (as the API sent it), finished/ (the candidates), metrics.json,
picks.json, ledger.json (every call: prompt, model, format, seconds,
credits) and release/sounds/ (what publish uploads). A raw file already in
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
import http.server
import json
import os
import shutil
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
CREDITS_PER_SECOND = 40
BUDGET = 30000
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
SYNTH_SECONDS = 30

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), '..'))
CATALOG = os.path.join(ROOT, 'content', 'sounds.json')
# GOOD_NIGHT_SOUNDS_CACHE moves it, for a trial run.
CACHE = os.environ.get('GOOD_NIGHT_SOUNDS_CACHE', os.path.expanduser('~/Library/Caches/good_night_sounds'))
PROJECTS = ('goodnight-dev', 'goodnight-prod')


# ---------------------------------------------------------------- catalog

def load_catalog(path=CATALOG):
    with open(path) as f:
        return json.load(f)


def groups_of(catalog):
    """Every layer and alarm tone as a group: {id: {kind, text, seconds, takes, batch, ...}}."""
    groups = {}
    for layer in catalog['layers']:
        groups[layer['id']] = _group(layer['id'], layer, catalog)
    for tone in catalog['alarmTones']:
        group = _group(f"alarm_{tone['id']}", {**tone, 'kind': 'alarm'}, catalog)
        group['tone'] = tone['id']
        groups[group['id']] = group
    return groups


def _group(group_id, entry, catalog):
    group = {**catalog['defaults'][entry['kind']], **entry, 'id': group_id}
    if group.get('synth'):
        group['seconds'] = SYNTH_SECONDS
        group['text'] = None
    else:
        group['text'] = f"{entry['prompt']}. {catalog['suffixes'][entry['suffix']]}"
    return group


def select(groups, names, batch=None):
    unknown = [n for n in names if n not in groups]
    if unknown:
        sys.exit(f"Unknown group: {', '.join(unknown)}. Groups: {', '.join(groups)}")
    return {k: g for k, g in groups.items()
            if (not names or k in names) and (batch is None or g['batch'] == batch)}


def takes(group):
    """The raw files a group needs: (name, n), numbered from 1."""
    return [(f"{group['id']}_{n}", n) for n in range(1, group['takes'] + 1)]


def credits(group, count=None):
    if group.get('synth'):
        return 0
    return (group['takes'] if count is None else count) * group['seconds'] * CREDITS_PER_SECOND


def raw_file(cache, name):
    """The cached raw file of a take, whatever its format, or None."""
    for ext in ('wav', 'pcm', 'mp3'):
        path = os.path.join(cache, 'raw', f'{name}.{ext}')
        if os.path.exists(path):
            return path
    return None


def cmd_plan(groups, cache=CACHE, budget=BUDGET, over_budget=False, out=sys.stdout):
    """Prints the calls and credits; returns the total, or exits above the budget."""
    print(f"{'group':<22}{'kind':<8}{'batch':>6}{'takes':>6}{'sec':>5}{'credits':>9}{'redo 1':>8}"
          f"  first ask", file=out)
    for g in groups.values():
        ask = 'synthesized' if g.get('synth') else ', '.join(CHAINS[g['kind']][0])
        print(f"{g['id']:<22}{g['kind']:<8}{g['batch']:>6}{g['takes']:>6}{g['seconds']:>5}"
              f"{credits(g):>9}{credits(g, 1):>8}  {ask}", file=out)
    paid = [g for g in groups.values() if not g.get('synth')]
    seconds = sum(g['takes'] * g['seconds'] for g in paid)
    total = sum(credits(g) for g in groups.values())
    missing = sum(credits(g, 1) for g in groups.values() for name, _ in takes(g)
                  if not raw_file(cache, name))
    print(f"\n{sum(g['takes'] for g in paid)} calls, {seconds} s, {total} credits "
          f"({CREDITS_PER_SECOND} a second); budget {budget}, left {budget - total} "
          f"({(budget - total) / CREDITS_PER_SECOND:g} s).", file=out)
    print(f"Not in the cache yet: {missing} credits.", file=out)
    if total > budget and not over_budget:
        sys.exit(f'Over the budget by {total - budget} credits: not planned (--over-budget to allow).')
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
    def __init__(self, cache):
        self.path = os.path.join(cache, 'ledger.json')
        self.lock = threading.Lock()

    def add(self, entry):
        with self.lock:
            entries = read_json(self.path, [])
            entries.append(entry)
            write_json(self.path, entries)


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


def generate_one(key, group, name, cache, ledger):
    """Generates one raw file down the group's chain; whether it was made."""
    for model, fmt in CHAINS[group['kind']]:
        entry = {
            'time': datetime.datetime.now().isoformat(timespec='seconds'),
            'group': group['id'], 'file': name, 'text': group['text'], 'model': model,
            'format': fmt, 'seconds': group['seconds'], 'loop': group['kind'] == 'loop',
            'promptInfluence': group['promptInfluence'], 'credits': 0,
        }
        for attempt in range(RETRIES):
            try:
                audio, headers = request(key, group, model, fmt)
            except urllib.error.HTTPError as e:
                detail = e.read().decode(errors='replace')[:300]
                entry.update(status=f'http {e.code}', detail=detail)
                if e.code == 401:
                    ledger.add(entry)
                    raise SystemExit('The key was refused (401).')
                if e.code in (400, 403, 422):
                    ledger.add(entry)
                    print(f'  {name}: {model} {fmt} refused ({e.code}): {detail}')
                    break
            except (urllib.error.URLError, TimeoutError) as e:
                entry.update(status='network', detail=str(e)[:300])
            else:
                ext = fmt.split('_')[0]
                path = os.path.join(cache, 'raw', f'{name}.{ext}')
                with open(path + '.part', 'wb') as f:
                    f.write(audio)
                os.replace(path + '.part', path)
                entry.update(
                    status='ok', credits=credits(group, 1), bytes=len(audio),
                    concurrency=f"{headers.get('current-concurrent-requests')}/"
                                f"{headers.get('maximum-concurrent-requests')}",
                    requestId=headers.get('request-id'))
                ledger.add(entry)
                print(f'  {name}: {model} {fmt}, {len(audio) // 1024} KiB')
                return True
            wait = 3 * 2 ** attempt
            print(f"  {name}: {entry['status']}, again in {wait} s")
            time.sleep(wait)
        else:
            ledger.add(entry)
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


def cmd_generate(groups, cache=CACHE, jobs=JOBS, budget=BUDGET, over_budget=False, redo=()):
    by_name = {name: g for g in groups.values() for name, _ in takes(g)}
    unknown = [r for r in redo if r not in by_name]
    if unknown:
        sys.exit(f"Not a take: {', '.join(unknown)} (names are <group>_<n>).")
    todo = [(g, name, n) for g in groups.values() for name, n in takes(g)
            if (not redo or name in redo) and (name in redo or not raw_file(cache, name))]
    if not todo:
        print('Everything is in the cache already.')
        return
    spend = sum(credits(g, 1) for g, _, _ in todo)
    if spend > budget and not over_budget:
        sys.exit(f'{spend} credits is over the budget of {budget} (--over-budget to allow).')
    synth = [t for t in todo if t[0].get('synth')]
    paid = [t for t in todo if not t[0].get('synth')]
    key = api_key() if paid else None
    os.makedirs(os.path.join(cache, 'raw'), exist_ok=True)
    for name in redo:
        forget(cache, name)
    made = [synthesize(g, name, n, cache) for g, name, n in synth]
    if paid:
        print(f'Generating {len(paid)} files, {spend} credits, {jobs} at a time.')
        ledger = Ledger(cache)
        with concurrent.futures.ThreadPoolExecutor(jobs) as pool:
            made += pool.map(lambda t: generate_one(key, t[0], t[1], cache, ledger), paid)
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


def trim_codec_silence(x, floor=1e-4, most=4096):
    """Drops decoder padding: digital near-silence at either end, at most `most` samples."""
    loud = np.flatnonzero(np.max(np.abs(two_d(x)), axis=1) > floor)
    if not loud.size:
        return x
    start = min(loud[0], most)
    end = max(loud[-1] + 1, len(x) - most)
    return x[start:end]


def make_loop(x, sr, fade_s=CROSSFADE_S, search_s=SEARCH_S):
    """A take that loops sample-exactly: its tail crossfaded into its head.

    The tail segment x[s:s+L] is laid over the head x[0:L], s picked within
    the search where it best matches the head; the result is x[0:s], so its
    end x[s-1] runs on into x[s], which is where its head now starts. The
    fade keeps the power constant for the overlap's correlation (equal-power
    for unrelated sound, equal-gain for matching sound).
    Returns the loop and the overlap's correlation.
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
    return y, r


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


def loop_level(x, sr, target=LOOP_LUFS, peak_db=LOOP_PEAK_DB):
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
    return y, start / sr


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


def write_json(path, data):
    tmp = path + '.tmp'
    with open(tmp, 'w') as f:
        json.dump(data, f, indent=1, sort_keys=True)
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


def finish_one(group, raw):
    """The finished audio of one raw file, its rate and what it came from."""
    x, sr = decode(raw)
    x = trim_codec_silence(x)
    source = {'source': os.path.basename(raw), 'sourceRate': sr, 'sourceChannels': int(x.shape[1])}
    if group['kind'] == 'loop':
        y, corr = make_loop(channels(x, LOOP_CHANNELS), sr)
        y = loop_level(resample_loop(y, sr, LOOP_RATE), LOOP_RATE)
        return y, LOOP_RATE, {**source, 'overlapCorrelation': round(corr, 3)}
    if group['kind'] == 'scatter':
        y, lead = trim_shot(channels(x, SHOT_CHANNELS), sr)
        y = peak_level(resample_shot(y, sr, SHOT_RATE), SHOT_PEAK_DB)
        return y, SHOT_RATE, {**source, 'leadTrimmed': round(lead, 3)}
    y, lead = trim_shot(channels(x, 1), sr)
    y = resample_shot(y[:int(ALARM_MAX_S * sr)], sr, ALARM_RATE)
    y = peak_level(fade_ends(y, ALARM_RATE, ALARM_FADE_IN_S, ALARM_FADE_OUT_S), ALARM_PEAK_DB)
    return y, ALARM_RATE, {**source, 'leadTrimmed': round(lead, 3)}


def judge(group, y, sr, extra, before):
    """Metrics of a finished file as decoded; `score` ranks it, lower is better.

    A loop's seam is measured before encoding (`before`): Vorbis's own
    coding noise would read as a spectral change on near-pure tones. The
    decoded file must keep every sample (gapless) and not jump at the wrap.
    """
    m = {**extra, **levels(y, sr)}
    if group['kind'] == 'loop':
        m.update(seam(before, sr))
        m['gapless'] = len(y) == len(before)
        m['decodedDiscontinuity'] = seam(y, sr)['discontinuity']
        m['shortDb'] = round(max(LOOP_LUFS - m['lufs'], 0), 2)
        m['pass'] = (m['seam'] <= 1 and m['gapless'] and m['seconds'] >= MIN_LOOP_S
                     and m['decodedDiscontinuity'] <= DISCONTINUITY_LIMIT)
        m['score'] = m['seam']
    else:
        # The gentler the better: the crest, and how far the first second
        # stands above the whole.
        m['startDb'] = round(rms_db(y[:sr]) - m['rmsDb'], 2)
        m['pass'] = m['seconds'] >= (10 if group['kind'] == 'alarm' else 1)
        m['score'] = round((m['crestDb'] + max(m['startDb'], 0)) / 20, 3)
    return m


def cmd_finish(groups, cache=CACHE, force=False):
    """Finishes every raw take not finished yet (all with force).

    Vorbis streams carry a random serial number, so encoding again changes
    a file's hash and so its released name: finished files are kept.
    """
    out = os.path.join(cache, 'finished')
    os.makedirs(out, exist_ok=True)
    metrics_path = os.path.join(cache, 'metrics.json')
    metrics = read_json(metrics_path, {})
    for group in groups.values():
        for name, _ in takes(group):
            raw = raw_file(cache, name)
            if not raw:
                continue
            path = os.path.join(out, finished_name(group, name))
            if not force and os.path.exists(path) and name in metrics:
                continue
            try:
                y, sr, extra = finish_one(group, raw)
                encode(y, sr, path)
                m = judge(group, *decode(path), extra, y)
                m['file'] = os.path.basename(path)
            except (ValueError, RuntimeError) as e:
                m = {'pass': False, 'score': 99, 'error': str(e), 'file': None}
            metrics[name] = m
            shown = ('seam', 'lufs', 'peakDb', 'crestDb', 'width', 'seconds', 'error')
            print(f"{'ok  ' if m['pass'] else 'FAIL'} {name}: "
                  + ', '.join(f'{k} {m[k]}' for k in shown if k in m))
    write_json(metrics_path, metrics)


# ---------------------------------------------------------------- pick

def auto_picks(groups, metrics):
    """Every take that passed; a group with a failed take stays incomplete."""
    return {g['id']: [n for name, n in takes(g) if metrics.get(name, {}).get('pass')]
            for g in groups.values()}


def file_entry(path, release):
    with open(path, 'rb') as f:
        data = f.read()
    return {'path': os.path.relpath(path, release), 'bytes': len(data),
            'sha256': hashlib.sha256(data).hexdigest()}


def released(source, folder, stem, release):
    """Copies a finished file into the release under a name carrying its hash."""
    with open(source, 'rb') as f:
        digest = hashlib.sha256(f.read()).hexdigest()
    ext = os.path.splitext(source)[1]
    target = os.path.join(release, 'sounds', folder, f'{stem}.{digest[:6]}{ext}')
    os.makedirs(os.path.dirname(target), exist_ok=True)
    shutil.copyfile(source, target)
    return file_entry(target, release)


def cmd_pick(catalog, picks, metrics, cache=CACHE, out=sys.stdout):
    """Builds release/sounds/: the picked files and catalog.json.

    A group is released when all its takes are picked; one picked again
    replaces its files, and groups not picked keep the previous release's.
    Only layers with files, themes whose ring layers all have files, and
    offers among those are in the catalog.
    """
    groups = groups_of(catalog)
    release = os.path.join(cache, 'release')
    catalog_path = os.path.join(release, 'sounds', 'catalog.json')
    previous = read_json(catalog_path, {'version': 0, 'layers': [], 'alarmTones': []})
    files = {layer['id']: layer['files'] for layer in previous['layers']}
    files.update({f"alarm_{t['id']}": [t['file']] for t in previous['alarmTones']})
    for gid, kept in sorted(picks.items()):
        group = groups.get(gid)
        if group is None:
            print(f'{gid}: not in the catalog, skipped', file=out)
            continue
        kept = sorted(set(kept))
        if not kept:
            continue
        if len(kept) != group['takes'] or any(not metrics.get(f'{gid}_{n}', {}).get('file') for n in kept):
            print(f"{gid}: {len(kept)} of {group['takes']} takes picked and finished, not released",
                  file=out)
            continue
        entries = []
        for k, n in enumerate(kept, 1):
            source = os.path.join(cache, 'finished', metrics[f'{gid}_{n}']['file'])
            if group['kind'] == 'alarm':
                entries.append(released(source, 'alarm', group['tone'], release))
            else:
                entries.append(released(source, gid, f'{gid}_{k}', release))
        files[gid] = entries
        print(f"{gid}: {', '.join(e['path'] for e in entries)}", file=out)
    layers = []
    for layer in catalog['layers']:
        if layer['id'] in files:
            entry = {'id': layer['id'], 'name': layer['name'], 'kind': layer['kind'],
                     'files': files[layer['id']]}
            if layer['kind'] == 'scatter':
                entry.update(minGapSeconds=layer['minGapSeconds'], maxGapSeconds=layer['maxGapSeconds'])
            layers.append(entry)
    published = {layer['id'] for layer in layers}
    themes = [{'id': t['id'], 'name': t['name'], 'layers': t['layers'],
               'others': [o for o in t['others'] if o in published]}
              for t in catalog['themes'] if set(t['layers']) <= published]
    tones = [{'id': t['id'], 'name': t['name'], 'file': files[f"alarm_{t['id']}"][0]}
             for t in catalog['alarmTones'] if f"alarm_{t['id']}" in files]
    if catalog['main'] not in {t['id'] for t in themes}:
        print(f"The main theme {catalog['main']} is not complete: the catalog is not written.", file=out)
        return None
    built = {'version': previous['version'] + 1, 'main': catalog['main'], 'layers': layers,
             'themes': themes, 'alarmTones': tones}
    os.makedirs(os.path.dirname(catalog_path), exist_ok=True)
    write_json(catalog_path, built)
    listed = {f['path'] for layer in layers for f in layer['files']} | {t['file']['path'] for t in tones}
    for folder, _, names in os.walk(os.path.join(release, 'sounds')):
        for name in names:
            path = os.path.relpath(os.path.join(folder, name), release)
            if name != 'catalog.json' and path not in listed:
                os.remove(os.path.join(release, path))
    print(f"Release {built['version']}: {len(layers)} layers, {len(themes)} themes "
          f"({', '.join(t['id'] for t in themes)}), {len(tones)} alarm tones, in {release}", file=out)
    return built


# ---------------------------------------------------------------- publish

def storage(method, url, token, project, data=None, headers=None):
    req = urllib.request.Request(url, data=data, method=method, headers={
        'Authorization': f'Bearer {token}', 'X-Goog-User-Project': project, **(headers or {})})
    with urllib.request.urlopen(req, timeout=120) as response:
        return response.read()


def object_url(bucket, name, media=False):
    return (f'https://storage.googleapis.com/storage/v1/b/{bucket}/o/'
            f"{urllib.parse.quote(name, safe='')}" + ('?alt=media' if media else ''))


def upload(bucket, name, data, kind, cache_control, token, project):
    boundary = uuid.uuid4().hex
    meta = json.dumps({'name': name, 'contentType': kind, 'cacheControl': cache_control})
    body = (f'--{boundary}\r\nContent-Type: application/json; charset=UTF-8\r\n\r\n{meta}\r\n'
            f'--{boundary}\r\nContent-Type: {kind}\r\n\r\n').encode() + data + f'\r\n--{boundary}--\r\n'.encode()
    storage('POST', f'https://storage.googleapis.com/upload/storage/v1/b/{bucket}/o?uploadType=multipart',
            token, project, body, {'Content-Type': f'multipart/related; boundary={boundary}'})


def cmd_publish(project, dry_run, cache=CACHE, out=sys.stdout):
    """Uploads the release to the project's Storage: new files, then the catalog."""
    release = os.path.join(cache, 'release')
    built = read_json(os.path.join(release, 'sounds', 'catalog.json'), None)
    if built is None:
        sys.exit('No release: run pick first.')
    entries = [f for layer in built['layers'] for f in layer['files']] + [t['file'] for t in built['alarmTones']]
    for entry in entries:
        if file_entry(os.path.join(release, entry['path']), release) != entry:
            sys.exit(f"{entry['path']} does not match the catalog: run pick again.")
    bucket = f'{project}.firebasestorage.app'
    kinds = {'.ogg': 'audio/ogg', '.wav': 'audio/wav'}
    if dry_run:
        for entry in entries:
            print(f"would upload gs://{bucket}/{entry['path']} ({entry['bytes']} bytes) unless there", file=out)
        print(f"would upload gs://{bucket}/sounds/catalog.json last, version the larger of "
              f"{built['version']} and the published one + 1: {len(built['layers'])} layers, "
              f"themes {', '.join(t['id'] for t in built['themes'])}, main {built['main']}, "
              f"{len(built['alarmTones'])} alarm tones", file=out)
        return
    token = forge_secret(['google_token.sh'], 'No Firebase CLI login: run `firebase login`.')
    try:
        live = json.loads(storage('GET', object_url(bucket, 'sounds/catalog.json', True), token, project))
    except urllib.error.HTTPError as e:
        if e.code != 404:
            raise
        live = {'version': 0}
    for entry in entries:
        try:
            storage('GET', object_url(bucket, entry['path']), token, project)
            print(f"there: {entry['path']}", file=out)
            continue
        except urllib.error.HTTPError as e:
            if e.code != 404:
                raise
        with open(os.path.join(release, entry['path']), 'rb') as f:
            upload(bucket, entry['path'], f.read(), kinds[os.path.splitext(entry['path'])[1]],
                   'public, max-age=31536000, immutable', token, project)
        print(f"uploaded: {entry['path']}", file=out)
    published = {**built, 'version': max(built['version'], live.get('version', 0) + 1)}
    upload(bucket, 'sounds/catalog.json', json.dumps(published, indent=1).encode(), 'application/json',
           'no-cache', token, project)
    print(f"Published catalog version {published['version']} to gs://{bucket}/sounds/.", file=out)


# ---------------------------------------------------------------- audition

def valid_picks(picks, groups):
    return isinstance(picks, dict) and all(
        k in groups and isinstance(v, list) and all(isinstance(n, int) for n in v)
        for k, v in picks.items())


def audition_handler(catalog, cache=CACHE, root=ROOT):
    groups = groups_of(catalog)
    picks_path = os.path.join(cache, 'picks.json')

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
    server = http.server.ThreadingHTTPServer(('127.0.0.1', port), audition_handler(catalog))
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
    sub.choices['generate'].add_argument('--jobs', type=int, default=JOBS)
    sub.choices['generate'].add_argument('--redo', nargs='+', default=[], metavar='GROUP_N')
    audition = sub.add_parser('audition')
    audition.add_argument('--port', type=int, default=8765)
    audition.add_argument('--no-browser', action='store_true')
    pick = sub.add_parser('pick')
    pick.add_argument('--auto', action='store_true', help='pick every take that passed')
    publish = sub.add_parser('publish')
    publish.add_argument('--project', required=True, choices=PROJECTS)
    publish.add_argument('--dry-run', action='store_true')
    args = parser.parse_args(argv)
    catalog = load_catalog()
    groups = groups_of(catalog)
    if args.command == 'plan':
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
        cmd_publish(args.project, args.dry_run)


if __name__ == '__main__':
    main(sys.argv[1:])
