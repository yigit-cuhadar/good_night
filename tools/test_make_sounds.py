"""Tests of make_sounds.py's offline parts: `cd tools && python3 -m unittest`."""

import io
import json
import os
import tempfile
import unittest

import numpy as np

import make_sounds as ms

SR = 48000


def brown(rng, seconds):
    """Brown-ish noise: a wrap of it jumps, as a real take's does."""
    x = np.cumsum(rng.standard_normal(SR * seconds))
    x -= np.convolve(x, np.ones(4801) / 4801, 'same')
    return 0.5 * x / np.abs(x).max()


def tones(seconds):
    t = np.arange(SR * seconds) / SR
    return 0.3 * np.sin(2 * np.pi * 440.3 * t) + 0.2 * np.sin(2 * np.pi * 661 * t)


def windowed_rms_db(x, window):
    x = ms.two_d(x).mean(axis=1)
    n = len(x) // window
    return 10 * np.log10(np.mean(x[:n * window].reshape(n, window) ** 2, axis=1))


class LoudnessTest(unittest.TestCase):
    def test_a_full_scale_997_hz_sine_on_one_channel_reads_minus_3_lufs(self):
        t = np.arange(SR * 5) / SR
        x = np.stack([np.sin(2 * np.pi * 997 * t), np.zeros_like(t)], axis=1)
        self.assertAlmostEqual(ms.lufs(x, SR), -3.01, delta=0.05)

    def test_mono_reads_as_both_speakers(self):
        x = np.random.default_rng(1).standard_normal(SR * 3) * 0.1
        self.assertAlmostEqual(ms.lufs(x, SR), ms.lufs(np.stack([x, x], axis=1), SR), delta=0.01)

    def test_a_loop_lands_on_the_target_under_the_peak(self):
        x = np.random.default_rng(2).standard_normal(SR * 10) * 0.02
        y = ms.loop_level(x, SR)
        self.assertAlmostEqual(ms.lufs(y, SR), ms.LOOP_LUFS, delta=0.05)
        self.assertLessEqual(ms.true_peak_db(y), ms.LOOP_PEAK_DB + 0.01)

    def test_a_spiky_loop_stops_at_the_peak(self):
        x = np.random.default_rng(3).standard_normal(SR * 10) * 0.001
        x[SR] = 0.9
        y = ms.loop_level(x, SR)
        self.assertAlmostEqual(ms.true_peak_db(y), ms.LOOP_PEAK_DB, delta=0.01)
        self.assertLess(ms.lufs(y, SR), ms.LOOP_LUFS)


class SeamTest(unittest.TestCase):
    def assert_seamless(self, x):
        raw = ms.seam(x, SR)
        self.assertGreater(raw['seam'], 1, 'the raw wrap should fail')
        y, _ = ms.make_loop(x, SR)
        self.assertLessEqual(ms.seam(y, SR)['seam'], 1)
        resampled = ms.resample_loop(y, SR, 44100)
        self.assertLessEqual(ms.seam(resampled, 44100)['seam'], 1)
        expected = len(x) - (ms.CROSSFADE_S + ms.SEARCH_S) * SR
        self.assertTrue(expected <= len(y) <= len(x) - ms.CROSSFADE_S * SR)
        return y

    def test_noise_wraps_continuously(self):
        y = self.assert_seamless(brown(np.random.default_rng(4), 12))
        self.assertLess(ms.seam(y, SR)['discontinuity'], 2)

    def test_a_tone_wraps_continuously_without_a_level_bump(self):
        y = self.assert_seamless(tones(12))
        # Played round twice, its level stays even through the crossfade
        # and the wrap.
        levels = windowed_rms_db(np.concatenate([y, y]), SR // 20)
        self.assertLess(levels.max() - levels.min(), 1.0)

    def test_a_stereo_take_keeps_both_channels_through_the_seam(self):
        rng = np.random.default_rng(5)
        x = np.stack([brown(rng, 10), brown(rng, 10)], axis=1)
        y, _ = ms.make_loop(x, SR)
        self.assertEqual(y.shape[1], 2)
        self.assertLessEqual(ms.seam(y, SR)['seam'], 1)

    def test_a_splice_of_two_sounds_fails(self):
        rng = np.random.default_rng(6)
        x = np.concatenate([rng.standard_normal(SR * 6) * 0.1, brown(rng, 6) * 0.3])
        self.assertGreater(ms.seam(x, SR)['seam'], 1)


class ChannelsTest(unittest.TestCase):
    def test_equal_channels_fold_to_mono(self):
        x = np.random.default_rng(7).standard_normal(SR)
        self.assertEqual(ms.channels(np.stack([x, x], axis=1), None).shape[1], 1)

    def test_different_channels_stay_stereo_unless_mono_is_forced(self):
        rng = np.random.default_rng(8)
        x = np.stack([rng.standard_normal(SR), rng.standard_normal(SR)], axis=1)
        self.assertEqual(ms.channels(x, None).shape[1], 2)
        self.assertEqual(ms.channels(x, 1).shape[1], 1)


class ShotTest(unittest.TestCase):
    def test_trims_the_silence_and_ends_on_zero(self):
        rng = np.random.default_rng(9)
        t = np.arange(SR) / SR
        burst = rng.standard_normal(SR) * np.exp(-t / 0.15)
        x = np.concatenate([np.zeros(SR // 2), burst, np.zeros(SR)])
        y, lead = ms.trim_shot(x, SR)
        self.assertAlmostEqual(lead, 0.5 - ms.PRE_ROLL_S, delta=0.002)
        self.assertLess(len(y), 1.2 * SR)
        self.assertEqual(y[-1, 0], 0)
        self.assertEqual(y[0, 0], 0)
        y = ms.peak_level(y, ms.SHOT_PEAK_DB)
        self.assertAlmostEqual(ms.true_peak_db(y), ms.SHOT_PEAK_DB, delta=0.01)


class CatalogTest(unittest.TestCase):
    def setUp(self):
        self.catalog = ms.load_catalog()
        self.groups = ms.groups_of(self.catalog)

    def test_batch_1_fits_the_starter_month(self):
        out = io.StringIO()
        with tempfile.TemporaryDirectory() as cache:
            total = ms.cmd_plan(ms.select(self.groups, [], 1), cache=cache, out=out)
        self.assertEqual(total, 669 * ms.CREDITS_PER_SECOND)
        self.assertIn('26760 credits', out.getvalue())

    def test_a_batch_over_the_budget_is_refused(self):
        with tempfile.TemporaryDirectory() as cache, self.assertRaises(SystemExit):
            ms.cmd_plan(ms.select(self.groups, [], 1), cache=cache, budget=1000, out=io.StringIO())

    def test_themes_name_known_layers_and_offer_at_most_six_others(self):
        ids = {layer['id'] for layer in self.catalog['layers']}
        for theme in self.catalog['themes']:
            self.assertLessEqual(set(theme['layers']), ids, theme['id'])
            self.assertLessEqual(set(theme['others']), ids, theme['id'])
            self.assertFalse(set(theme['others']) & set(theme['layers']), theme['id'])
            self.assertLessEqual(len(theme['others']), 6)
        self.assertIn(self.catalog['main'], {t['id'] for t in self.catalog['themes']})


class PickTest(unittest.TestCase):
    """pick builds the release from finished candidates (fake bytes here)."""

    def setUp(self):
        self.catalog = ms.load_catalog()
        self.groups = ms.groups_of(self.catalog)
        self.tmp = tempfile.TemporaryDirectory()
        self.cache = self.tmp.name
        os.makedirs(os.path.join(self.cache, 'finished'))
        self.metrics = {}

    def tearDown(self):
        self.tmp.cleanup()

    def finish(self, gid, passing=True):
        group = self.groups[gid]
        for name, n in ms.takes(group):
            file = ms.finished_name(group, name)
            with open(os.path.join(self.cache, 'finished', file), 'wb') as f:
                f.write(f'{name}-{passing}'.encode())
            self.metrics[name] = {'file': file, 'pass': passing, 'score': 0.5}

    def pick(self, picks):
        return ms.cmd_pick(self.catalog, picks, self.metrics, cache=self.cache, out=io.StringIO())

    def test_releases_the_main_theme_with_hashed_names_and_filtered_offers(self):
        for gid in ('garden_pad', 'crickets', 'leaf_breeze', 'wind_chimes', 'pink_noise', 'alarm_dawn_chime'):
            self.finish(gid)
        self.finish('roof_rain', passing=False)
        built = self.pick(ms.auto_picks(self.groups, self.metrics))
        self.assertEqual(built['version'], 1)
        self.assertEqual(built['main'], 'night_garden')
        self.assertEqual([t['id'] for t in built['themes']], ['night_garden'])
        self.assertEqual(built['themes'][0]['others'], ['pink_noise'])
        self.assertEqual({layer['id'] for layer in built['layers']},
                         {'garden_pad', 'crickets', 'leaf_breeze', 'wind_chimes', 'pink_noise'})
        chimes = next(layer for layer in built['layers'] if layer['id'] == 'wind_chimes')
        self.assertEqual((chimes['kind'], chimes['minGapSeconds'], chimes['maxGapSeconds']), ('scatter', 25, 70))
        self.assertEqual(len(chimes['files']), 8)
        first = chimes['files'][0]
        self.assertRegex(first['path'], r'^sounds/wind_chimes/wind_chimes_1\.[0-9a-f]{6}\.ogg$')
        self.assertTrue(first['sha256'].startswith(first['path'].split('.')[-2]))
        self.assertEqual(built['alarmTones'][0]['id'], 'dawn_chime')
        self.assertRegex(built['alarmTones'][0]['file']['path'], r'^sounds/alarm/dawn_chime\.[0-9a-f]{6}\.wav$')
        with open(os.path.join(self.cache, 'release', 'sounds', 'catalog.json')) as f:
            self.assertEqual(json.load(f), built)

    def test_without_the_main_theme_nothing_is_written(self):
        self.finish('roof_rain')
        self.assertIsNone(self.pick({'roof_rain': [1, 2, 3]}))

    def test_a_later_pick_keeps_earlier_layers_and_drops_replaced_files(self):
        for gid in ('garden_pad', 'crickets', 'leaf_breeze', 'wind_chimes'):
            self.finish(gid)
        first = self.pick(ms.auto_picks(self.groups, self.metrics))
        old = next(layer for layer in first['layers'] if layer['id'] == 'crickets')['files'][0]['path']
        with open(os.path.join(self.cache, 'finished', 'crickets_1.ogg'), 'wb') as f:
            f.write(b'redone')
        second = self.pick({'crickets': [1, 2, 3]})
        self.assertEqual(second['version'], 2)
        self.assertEqual(len(second['layers']), 4)
        self.assertFalse(os.path.exists(os.path.join(self.cache, 'release', old)))

    def test_publish_dry_run_lists_files_then_the_catalog(self):
        for gid in ('garden_pad', 'crickets', 'leaf_breeze', 'wind_chimes'):
            self.finish(gid)
        self.pick(ms.auto_picks(self.groups, self.metrics))
        out = io.StringIO()
        ms.cmd_publish('goodnight-dev', True, cache=self.cache, out=out)
        lines = out.getvalue().splitlines()
        self.assertEqual(len(lines), 3 * 3 + 8 + 1)
        self.assertIn('gs://goodnight-dev.firebasestorage.app/sounds/catalog.json last', lines[-1])


if __name__ == '__main__':
    unittest.main()
