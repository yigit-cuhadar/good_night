#!/usr/bin/env python3
"""Synthesizes the sound layers that are not generated (workflow/sounds.md).

White, pink and brown noise are layers of the library themselves:
tools/make_sounds.py takes them through take() at 44.1 kHz and finishes
and releases them like the generated ones. The other sketches are the
app's bundled stand-ins, written by this script into assets/sounds until
the app downloads its library.

Every loop take is seamless: noise is shaped in the frequency domain (an
inverse FFT is periodic), modulations have whole cycles per take, and notes
and one-shot clicks wrap around the take's end. Layers are matched to one
loudness (RMS) with peaks under -3 dBFS, written as mono 16-bit WAV and
encoded to FLAC with macOS's afconvert.

Usage: python3 tools/synth_sounds.py [layer ...]   (default: every layer)
Needs numpy and scipy; macOS for afconvert.
"""

import os
import subprocess
import sys
import tempfile

import numpy as np
from scipy.io import wavfile

OUT = os.path.join(os.path.dirname(__file__), '..', 'assets', 'sounds')
LOOP_RMS_DB = -24.0
SHOT_PEAK_DB = -6.0
PEAK_DB = -3.0


def shaped_noise(rng, n, sr, gain):
    """Noise of n samples whose amplitude spectrum is gain(f); periodic."""
    f = np.fft.rfftfreq(n, 1 / sr)
    spectrum = gain(np.maximum(f, 1.0)) * np.exp(2j * np.pi * rng.random(f.size))
    spectrum[0] = 0
    x = np.fft.irfft(spectrum, n)
    return x / np.max(np.abs(x))


def band(lo, hi, tilt=0.0):
    """A soft band-pass from lo to hi Hz, tilted by f**tilt."""
    return lambda f: (f ** tilt) / np.sqrt(1 + (lo / f) ** 4) / np.sqrt(1 + (f / hi) ** 4)


def periodic(n, cycles, rng, depth):
    """A slow envelope with whole cycles per take, between 1-depth and 1."""
    t = np.arange(n) / n
    env = np.zeros(n)
    for c in cycles:
        env += np.sin(2 * np.pi * c * t + rng.random() * 2 * np.pi)
    env = (env - env.min()) / (env.max() - env.min())
    return 1 - depth + depth * env


def wrap_add(x, start, burst):
    """Adds burst into x at start, wrapping around the end."""
    idx = (start + np.arange(burst.size)) % x.size
    np.add.at(x, idx, burst)


def clicks(rng, n, sr, count, length, decay, tone=None):
    x = np.zeros(n)
    for _ in range(count):
        m = int(sr * length * (0.5 + rng.random()))
        t = np.arange(m) / sr
        burst = rng.standard_normal(m) if tone is None else np.sin(2 * np.pi * tone * (0.8 + 0.4 * rng.random()) * t)
        wrap_add(x, rng.integers(n), burst * np.exp(-t / decay) * (0.3 + 0.7 * rng.random()))
    return x


def note(sr, freq, seconds, partials, decay):
    t = np.arange(int(sr * seconds)) / sr
    tone = sum(a * np.sin(2 * np.pi * freq * k * t) for k, a in partials)
    attack = np.minimum(1, t / 0.01)
    return tone * attack * np.exp(-t / decay)


def melody(rng, n, sr, scale, count, partials, decay, seconds):
    x = np.zeros(n)
    slots = np.sort(rng.choice(np.arange(count * 2), count, replace=False))
    for s in slots:
        freq = scale[rng.integers(len(scale))]
        wrap_add(x, int(s * n / (count * 2)), note(sr, freq, seconds, partials, decay) * (0.6 + 0.4 * rng.random()))
    return x


def loudness(x, rms_db):
    x = x * (10 ** (rms_db / 20) / np.sqrt(np.mean(x ** 2)))
    peak = 10 ** (PEAK_DB / 20)
    return x * min(1.0, peak / np.max(np.abs(x)))


def peak(x, peak_db):
    return x * (10 ** (peak_db / 20) / np.max(np.abs(x)))


# Each loop: (sample rate, seconds per take, takes, sketch(rng, n, sr)).
LOOPS = {
    'white_noise': (22050, 30, 2, lambda r, n, sr: shaped_noise(r, n, sr, lambda f: np.ones_like(f))),
    'pink_noise': (22050, 30, 2, lambda r, n, sr: shaped_noise(r, n, sr, lambda f: f ** -0.5)),
    'brown_noise': (22050, 30, 2, lambda r, n, sr: shaped_noise(r, n, sr, lambda f: 1 / np.maximum(f, 20))),
    'light_rain': (16000, 10, 2, lambda r, n, sr:
        shaped_noise(r, n, sr, band(600, 6000, -0.3)) + 0.5 * clicks(r, n, sr, 120, 0.01, 0.002)),
    'heavy_rain': (16000, 10, 2, lambda r, n, sr:
        shaped_noise(r, n, sr, band(250, 7000, -0.2)) + 0.6 * clicks(r, n, sr, 400, 0.01, 0.003)),
    'wind': (16000, 10, 2, lambda r, n, sr:
        shaped_noise(r, n, sr, band(150, 900, -0.5)) * periodic(n, [1, 2, 3], r, 0.8)),
    'fireplace': (16000, 10, 2, lambda r, n, sr:
        0.6 * shaped_noise(r, n, sr, band(40, 500, -1)) + clicks(r, n, sr, 60, 0.02, 0.004)),
    'ocean': (16000, 10, 2, lambda r, n, sr:
        shaped_noise(r, n, sr, band(80, 1500, -0.5)) * periodic(n, [2], r, 0.9)),
    'stream': (16000, 10, 2, lambda r, n, sr:
        shaped_noise(r, n, sr, band(700, 4000)) * periodic(n, [7, 11, 13, 17], r, 0.5)),
    'night_forest': (16000, 10, 2, lambda r, n, sr:
        0.4 * shaped_noise(r, n, sr, band(200, 3000, -0.5))
        + 0.3 * clicks(r, n, sr, 40, 0.15, 0.05, tone=4400) * periodic(n, [5], r, 1)),
    'fan': (16000, 10, 2, lambda r, n, sr:
        shaped_noise(r, n, sr, band(60, 2500, -0.7))
        + 0.15 * sum(np.sin(2 * np.pi * 100 * k * np.arange(n) / sr) / k for k in (1, 2, 3))),
    'soft_piano': (16000, 10, 2, lambda r, n, sr: melody(
        r, n, sr, [261.6, 293.7, 329.6, 392.0, 440.0, 523.3], 6,
        [(1, 1), (2, 0.4), (3, 0.15), (4, 0.05)], 0.9, 4)),
    'kalimba': (16000, 10, 2, lambda r, n, sr: melody(
        r, n, sr, [523.3, 587.3, 659.3, 784.0, 880.0, 1046.5], 8,
        [(1, 1), (5.4, 0.2), (8.9, 0.05)], 0.35, 2)),
}


def thunder(r, sr):
    seconds = 2.5 + 2 * r.random()
    n = int(sr * seconds)
    t = np.arange(n) / sr
    rumble = shaped_noise(r, n, sr, band(25, 300, -1)) * np.exp(-t / (0.6 + r.random()))
    crack = shaped_noise(r, n, sr, band(300, 4000)) * np.exp(-t / 0.08) * r.random()
    fade = np.minimum(1, (seconds - t) / 0.3)
    return (rumble + crack) * np.minimum(1, t / 0.02) * fade


def owl(r, sr):
    hoots = []
    base = 360 + 60 * r.random()
    for i in range(2 + r.integers(2)):
        t = np.arange(int(sr * 0.45)) / sr
        freq = base * (1 - 0.06 * t / t[-1]) * (1 + 0.01 * np.sin(2 * np.pi * 6 * t))
        hoot = np.sin(2 * np.pi * np.cumsum(freq) / sr) * np.sin(np.pi * t / t[-1]) ** 2
        hoots += [hoot, np.zeros(int(sr * (0.15 + 0.25 * r.random())))]
    return np.concatenate(hoots)


SCATTERS = {
    'thunder': (16000, 12, thunder),
    'owl': (16000, 4, owl),
}


def encode(x, sr, path):
    with tempfile.TemporaryDirectory() as tmp:
        wav = os.path.join(tmp, 'take.wav')
        wavfile.write(wav, sr, np.round(x * 32767).astype(np.int16))
        subprocess.run(['afconvert', '-f', 'flac', '-d', 'flac', wav, path], check=True)


def take(name, k, sr=None, seconds=None):
    """Take k (from 0) of a loop layer; at its own rate and length by default."""
    rate, length, _, sketch = LOOPS[name]
    sr, seconds = sr or rate, seconds or length
    rng = np.random.default_rng([ord(c) for c in name] + [k])
    return loudness(sketch(rng, sr * seconds, sr), LOOP_RMS_DB)


def main(names):
    for name, (sr, seconds, takes, sketch) in LOOPS.items():
        if names and name not in names:
            continue
        for k in range(takes):
            encode(take(name, k), sr, os.path.join(OUT, f'{name}_{k + 1}.flac'))
    for name, (sr, count, shot) in SCATTERS.items():
        if names and name not in names:
            continue
        for k in range(count):
            rng = np.random.default_rng([ord(c) for c in name] + [k])
            encode(peak(shot(rng, sr), SHOT_PEAK_DB), sr, os.path.join(OUT, f'{name}_{k + 1}.flac'))


if __name__ == '__main__':
    main(set(sys.argv[1:]))
