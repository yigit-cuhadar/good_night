#!/usr/bin/env python3
"""The demo nights' base clips, synthesized: snore1-3, cough1-2, talk1, noise1.

python3 tool/store/clips.py <out dir>
Writes <name>.m4a (AAC, 16 kHz mono, as the capture keeps them) for
tool/store/store_main.dart's seed, which copies one per sound event.
Nobody hears them in a screenshot; they give the clip sheet a waveform
of the right shape. Needs numpy and scipy; macOS for say and afconvert.
"""
import os
import subprocess
import sys
import tempfile

import numpy as np
from scipy.io import wavfile
from scipy.signal import butter, lfilter

RATE = 16000
rng = np.random.default_rng(7)


def lowpass(x, hz):
    b, a = butter(3, hz / (RATE / 2))
    return lfilter(b, a, x)


def bandpass(x, lo, hi):
    b, a = butter(2, [lo / (RATE / 2), hi / (RATE / 2)], btype='band')
    return lfilter(b, a, x)


def room(seconds):
    return lowpass(rng.normal(0, 1, int(seconds * RATE)), 900) * .004


def snore(seconds, period, flutter):
    t = np.arange(int(seconds * RATE)) / RATE
    x = room(seconds)
    for start in np.arange(.6 + rng.random() * .5, seconds - 1.2, period):
        i = int(start * RATE)
        n = min(int((1.1 + rng.random() * .4) * RATE), len(x) - i)
        env = np.sin(np.linspace(0, np.pi, n)) ** 1.5
        rasp = 1 + .8 * np.sin(2 * np.pi * flutter * t[i:i + n])
        body = lowpass(rng.normal(0, 1, n), 420) * rasp
        x[i:i + n] += body * env * (.5 + rng.random() * .25)
    return x


def cough(seconds):
    x = room(seconds)
    for start, gain in ((.35, 1), (.75, .6)):
        n = int(.28 * RATE)
        i = int(start * RATE)
        env = np.exp(-np.linspace(0, 6, n))
        x[i:i + n] += bandpass(rng.normal(0, 1, n), 200, 2400) * env * gain * .9
    return x


def noise(seconds):
    x = room(seconds)
    n = int(.5 * RATE)
    i = int(.5 * RATE)
    x[i:i + n] += lowpass(rng.normal(0, 1, n), 1800) * np.exp(-np.linspace(0, 9, n))
    return x


def talk(seconds, tmp):
    aiff = os.path.join(tmp, 'talk.aiff')
    subprocess.run(['say', '-r', '120', '-o', aiff,
                    'no, not the blue one... later, okay, mm... tomorrow'], check=True)
    wav = os.path.join(tmp, 'talk.wav')
    subprocess.run(['afconvert', '-f', 'WAVE', '-d', f'LEI16@{RATE}', '-c', '1', aiff, wav],
                   check=True)
    _, said = wavfile.read(wav)
    said = lowpass(said.astype(float) / 32768, 1500) * .5  # through a pillow
    x = room(seconds)
    n = min(len(said), len(x) - RATE // 2)
    x[RATE // 2:RATE // 2 + n] += said[:n]
    return x


def main():
    out = sys.argv[1]
    os.makedirs(out, exist_ok=True)
    with tempfile.TemporaryDirectory() as tmp:
        clips = {
            'snore1': snore(11, 3.6, 31),
            'snore2': snore(10, 4.1, 26),
            'snore3': snore(12, 3.3, 36),
            'cough1': cough(2.5),
            'cough2': cough(2),
            'talk1': talk(6, tmp),
            'noise1': noise(2.5),
        }
        for name, x in clips.items():
            x = x / max(1e-9, np.abs(x).max()) * .7
            wav = os.path.join(tmp, f'{name}.wav')
            wavfile.write(wav, RATE, (x * 32767).astype(np.int16))
            subprocess.run(['afconvert', '-f', 'm4af', '-d', 'aac', '-b', '32000', wav,
                            os.path.join(out, f'{name}.m4a')], check=True)
    print(f'{len(clips)} clips in {out}')


if __name__ == '__main__':
    main()
