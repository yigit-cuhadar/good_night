"""Tests of make_sounds.py's offline parts: `cd tools && python3 -m unittest`."""

import datetime
import http.client
import io
import json
import os
import tempfile
import threading
import unittest
import urllib.error
import urllib.request
from unittest import mock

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
        y = ms.level(x, SR, ms.LOOP_LUFS, ms.LOOP_PEAK_DB)
        self.assertAlmostEqual(ms.lufs(y, SR), ms.LOOP_LUFS, delta=0.05)
        self.assertLessEqual(ms.true_peak_db(y), ms.LOOP_PEAK_DB + 0.01)

    def test_a_spiky_loop_stops_at_the_peak(self):
        x = np.random.default_rng(3).standard_normal(SR * 10) * 0.001
        x[SR] = 0.9
        y = ms.level(x, SR, ms.LOOP_LUFS, ms.LOOP_PEAK_DB)
        self.assertAlmostEqual(ms.true_peak_db(y), ms.LOOP_PEAK_DB, delta=0.01)
        self.assertLess(ms.lufs(y, SR), ms.LOOP_LUFS)


class SeamTest(unittest.TestCase):
    def assert_seamless(self, x):
        raw = ms.seam(x, SR)
        self.assertGreater(raw['seam'], 1, 'the raw wrap should fail')
        y = ms.make_loop(x, SR)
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
        y = ms.make_loop(x, SR)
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
        t = np.arange(SR) / SR
        burst = np.cos(2 * np.pi * 200 * t) * np.exp(-t / 0.15)
        x = np.concatenate([np.zeros(SR // 2), burst, np.zeros(SR)])
        y = ms.trim_shot(x, SR)
        # Starts the pre-roll before the attack: the burst's peak is at its start.
        self.assertEqual(int(np.argmax(np.abs(y[:, 0]))), int(ms.PRE_ROLL_S * SR))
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
        self.assertEqual(total, 1209 * ms.CREDITS_PER_SECOND)
        self.assertIn('12090 credits (10 a second)', out.getvalue())

    def test_candidates_default_to_the_takes_kept(self):
        self.assertEqual((self.groups['crickets']['candidates'], self.groups['crickets']['takes']), (11, 1))
        self.assertEqual((self.groups['eave_drips']['candidates'], self.groups['eave_drips']['takes']), (6, 6))
        self.assertEqual([n for _, n in ms.candidates(self.groups['roof_rain'])], [1, 2, 3, 4, 5, 6, 7])
        chimes = self.groups['wind_chimes']
        self.assertEqual((chimes['candidates'], chimes['takes'], chimes['promptInfluence']), (48, 10, 0.3))
        self.assertEqual(self.groups['eave_drips']['promptInfluence'], 0.5)
        self.assertEqual(self.groups['crickets']['text'], 'Distant crickets on a quiet summer night.')

    def test_a_layers_model_goes_first_and_the_rest_stay_behind_it(self):
        loop = dict(self.groups['crickets'])
        self.assertEqual(ms.chain(loop), ms.CHAINS['loop'])
        loop['model'] = 'v3'
        self.assertEqual(ms.chain(loop)[:3], [('eleven_text_to_sound_v3', f) for f in
                                              ('wav_48000', 'pcm_48000', 'mp3_44100_128')])
        self.assertEqual(ms.chain(loop)[3:], ms.CHAINS['loop'])
        shot = dict(self.groups['eave_drips'], model='eleven_text_to_sound_v2')
        self.assertEqual([m for m, _ in ms.chain(shot)][::3],
                         ['eleven_text_to_sound_v2', 'eleven_text_to_sound_v3'])

    def test_noise_is_made_quieter_than_the_other_loops(self):
        self.assertEqual({g['id']: g['gainDb'] for g in self.groups.values() if g['gainDb']},
                         {'brown_noise': -4, 'pink_noise': -4, 'white_noise': -4})

    def test_a_batch_over_the_budget_is_refused(self):
        with tempfile.TemporaryDirectory() as cache, self.assertRaises(SystemExit):
            ms.cmd_plan(ms.select(self.groups, [], 1), cache=cache, budget=1000, out=io.StringIO())

    def test_every_layer_belongs_to_exactly_one_theme(self):
        ms.validate(self.catalog)
        owned = [i for t in self.catalog['themes'] for i in [*t['layers'], *t['inactive']]]
        self.assertEqual(sorted(owned), sorted(layer['id'] for layer in self.catalog['layers']
                                               if not layer.get('trial')))
        still = next(t for t in self.catalog['themes'] if t['id'] == 'still_room')
        self.assertEqual((still['layers'], still['inactive']),
                         ({'brown_noise': 0.8}, ['pink_noise', 'white_noise', 'room_fan']))

    def broken(self, change):
        catalog = json.loads(json.dumps(self.catalog))
        themes = {t['id']: t for t in catalog['themes']}
        change(themes)
        with self.assertRaises(ValueError) as error:
            ms.validate(catalog)
        return str(error.exception)

    def test_a_layer_in_two_themes_or_in_none_or_on_and_off_is_refused(self):
        self.assertIn('both still_room and storm',
                      self.broken(lambda t: t['storm']['inactive'].append('pink_noise')))
        self.assertIn('pink_noise belong to no theme',
                      self.broken(lambda t: t['still_room']['inactive'].remove('pink_noise')))
        self.assertIn('both on and off',
                      self.broken(lambda t: t['still_room']['inactive'].append('brown_noise')))
        self.assertIn('not a layer', self.broken(lambda t: t['storm']['inactive'].append('snow')))
        self.catalog['layers'].append(TRIAL)
        ms.validate(self.catalog)
        self.assertIn('tide_pool, which is a trial',
                      self.broken(lambda t: t['storm']['inactive'].append('tide_pool')))

    def test_names_in_other_languages_are_the_apps_and_not_empty(self):
        self.catalog['themes'][0]['l10n'] = {'tr': 'Gece bahçesi', 'ja': '夜の庭'}
        ms.validate(self.catalog)
        self.assertIn('en is not one of', self.broken(lambda t: t['storm'].update(l10n={'en': 'Storm'})))
        self.assertIn('its de name is empty', self.broken(lambda t: t['storm'].update(l10n={'de': ' '})))
        self.assertIn('not an object', self.broken(lambda t: t['storm'].update(l10n=['Sturm'])))

    def test_the_published_catalog_names_in_other_languages_only_when_it_has_them(self):
        catalog = json.loads(json.dumps(self.catalog))
        for entry in catalog['layers'] + catalog['themes']:
            entry.pop('l10n', None)
        storm = next(t for t in catalog['themes'] if t['id'] == 'storm')
        storm['l10n'] = {'de': 'Gewitter'}
        thunder = next(layer for layer in catalog['layers'] if layer['id'] == 'near_thunder')
        thunder['l10n'] = {'de': 'Naher Donner'}
        files = {layer['id']: [] for layer in catalog['layers']}
        built = ms.assemble(catalog, files, {})
        themes = {t['id']: t for t in built['themes']}
        layers = {layer['id']: layer for layer in built['layers']}
        self.assertEqual(themes['storm']['l10n'], {'de': 'Gewitter'})
        self.assertEqual(layers['near_thunder']['l10n'], {'de': 'Naher Donner'})
        self.assertNotIn('l10n', themes['night_garden'])
        self.assertNotIn('l10n', layers['crickets'])


class EncodeTest(unittest.TestCase):
    def test_the_decoded_ogg_keeps_its_true_peak_under_the_ceiling(self):
        x = ms.level(brown(np.random.default_rng(10), 6), SR, ms.LOOP_LUFS, ms.LOOP_PEAK_DB)
        with tempfile.TemporaryDirectory() as tmp:
            y, sr = ms.encode_under(x, SR, os.path.join(tmp, 'a.ogg'), ms.LOOP_PEAK_DB)
        self.assertEqual(sr, SR)
        self.assertLessEqual(ms.true_peak_db(y), ms.LOOP_PEAK_DB)
        self.assertEqual(len(y), len(x))


def http_error(code, body):
    return urllib.error.HTTPError(ms.API, code, 'error', {}, io.BytesIO(json.dumps(body).encode()))


class Headers(dict):
    pass


class GenerateTest(unittest.TestCase):
    """generate with a mocked request: no network, no key."""

    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory()
        self.cache = self.tmp.name
        self.groups = ms.groups_of(ms.load_catalog())
        self.calls = []
        self.answers = []
        sleep = mock.patch.object(ms.time, 'sleep')
        sleep.start()
        self.addCleanup(sleep.stop)
        self.sub = {'tier': 'starter', 'status': 'active', 'character_count': 1000,
                    'character_limit': 40000, 'next_character_count_reset_unix': 1799272932}
        acct = mock.patch.object(ms, 'account', side_effect=lambda key: dict(self.sub))
        acct.start()
        self.addCleanup(acct.stop)
        request = mock.patch.object(ms, 'request', side_effect=self.request)
        request.start()
        self.addCleanup(request.stop)
        self.lock = threading.Lock()

    def tearDown(self):
        self.tmp.cleanup()

    def request(self, key, group, model, fmt):
        with self.lock:
            self.calls.append((group['id'], model, fmt))
            answer = self.answers.pop(0) if self.answers else b'RIFFaudio'
        if isinstance(answer, BaseException):
            raise answer
        return answer, Headers({'request-id': 'r1'})

    def generate(self, names, **kw):
        groups = ms.select(self.groups, names)
        with mock.patch('sys.stdout', io.StringIO()):
            ms.cmd_generate(groups, cache=self.cache, key='test-key', jobs=1, **kw)

    def ledger(self):
        return ms.read_json(os.path.join(self.cache, 'ledger.json'), [])

    def test_a_refused_format_falls_back_in_order_and_costs_nothing(self):
        self.answers = [http_error(422, {'detail': {'status': 'invalid', 'message': 'loop wav'}}),
                        http_error(400, {'detail': 'no pcm'})]
        self.generate(['alarm_dawn_chime'])
        self.assertEqual([c[1:] for c in self.calls], [
            ('eleven_text_to_sound_v3', 'wav_48000'), ('eleven_text_to_sound_v3', 'pcm_48000'),
            ('eleven_text_to_sound_v3', 'mp3_44100_128')])
        ledger = self.ledger()
        self.assertEqual([e['status'] for e in ledger], ['http 422', 'http 400', 'ok'])
        self.assertEqual(ledger[0]['detail'], 'invalid: loop wav')
        self.assertEqual([e['credits'] + e['maybeCredits'] for e in ledger], [0, 0, 250])
        self.assertNotIn('detail', ledger[2])
        self.assertTrue(os.path.exists(os.path.join(self.cache, 'raw', 'alarm_dawn_chime_1.mp3')))

    def test_loops_ask_v2_wav_then_pcm_then_mp3(self):
        self.assertEqual(ms.CHAINS['loop'], [('eleven_text_to_sound_v2', f) for f in
                                             ('wav_48000', 'pcm_48000', 'mp3_44100_128')])

    def test_a_dropped_connection_is_retried_and_counted_as_maybe_billed(self):
        self.answers = [http.client.RemoteDisconnected('gone'), ConnectionResetError(),
                        http.client.IncompleteRead(b''), http_error(429, {'detail': 'busy'})]
        self.generate(['alarm_dawn_chime'])
        ledger = self.ledger()
        self.assertEqual([e['attempt'] for e in ledger], [1, 2, 3, 4, 5])
        self.assertEqual([e['maybeCredits'] for e in ledger], [250, 250, 250, 0, 0])
        self.assertEqual([e['credits'] for e in ledger], [0, 0, 0, 0, 250])
        self.assertEqual(len({c[1:] for c in self.calls}), 1, 'retried, not fallen back')

    def test_a_timeout_inside_urlopen_is_maybe_billed_a_refused_connection_is_not(self):
        self.answers = [urllib.error.URLError(TimeoutError('timed out')),
                        urllib.error.URLError(OSError('no route'))]
        self.generate(['alarm_dawn_chime'])
        self.assertEqual([e['maybeCredits'] for e in self.ledger()], [250, 0, 0])

    def test_a_401_stops_with_the_apis_words(self):
        self.answers = [http_error(401, {'detail': {'status': 'quota_exceeded', 'message': 'no credits left'}})]
        with self.assertRaises(SystemExit) as stop:
            self.generate(['alarm_dawn_chime'])
        self.assertIn('quota_exceeded: no credits left', str(stop.exception.code))
        self.assertNotIn('test-key', json.dumps(self.ledger()))

    def test_a_failed_disk_write_still_records_the_spend(self):
        raw = os.path.join(self.cache, 'raw')
        os.makedirs(raw)
        os.chmod(raw, 0o500)
        try:
            with self.assertRaises(SystemExit):
                self.generate(['alarm_dawn_chime'])
        finally:
            os.chmod(raw, 0o700)
        self.assertEqual([(e['status'], e['credits']) for e in self.ledger()], [('ok', 250)])

    def test_the_cache_costs_nothing(self):
        self.generate(['eave_drips'])
        self.assertEqual(len(self.calls), 6)
        self.generate(['eave_drips'])
        self.assertEqual(len(self.calls), 6)

    def test_redo_makes_only_the_named_takes_again(self):
        self.generate(['eave_drips'])
        finished = os.path.join(self.cache, 'finished')
        os.makedirs(finished)
        for n in (2, 3):
            open(os.path.join(finished, f'eave_drips_{n}.ogg'), 'w').close()
        ms.write_json(os.path.join(self.cache, 'metrics.json'), {'eave_drips_2': {}, 'eave_drips_3': {}})
        self.generate(['eave_drips'], redo=['eave_drips_2'])
        self.assertEqual(len(self.calls), 7)
        self.assertFalse(os.path.exists(os.path.join(finished, 'eave_drips_2.ogg')))
        self.assertTrue(os.path.exists(os.path.join(finished, 'eave_drips_3.ogg')))
        self.assertEqual(list(ms.read_json(os.path.join(self.cache, 'metrics.json'), {})), ['eave_drips_3'])

    def test_forget_leaves_other_takes(self):
        raw = os.path.join(self.cache, 'raw')
        os.makedirs(raw)
        for name in ('roof_rain_1.mp3', 'roof_rain_2.wav', 'roof_rain_10.wav'):
            open(os.path.join(raw, name), 'w').close()
        ms.forget(self.cache, 'roof_rain_1')
        self.assertEqual(sorted(os.listdir(raw)), ['roof_rain_10.wav', 'roof_rain_2.wav'])

    def test_the_budget_counts_this_months_ledger(self):
        now = datetime.datetime.now()
        last_month = (now.replace(day=1) - datetime.timedelta(days=1)).isoformat(timespec='seconds')
        today = now.isoformat(timespec='seconds')
        # Spends count at today's rate from their seconds, whatever rate they stored.
        ms.write_json(os.path.join(self.cache, 'ledger.json'), [
            {'time': today, 'seconds': 3970, 'credits': 39700, 'maybeCredits': 0},
            {'time': today, 'seconds': 10, 'credits': 0, 'maybeCredits': 400},
            {'time': today, 'seconds': 25, 'credits': 0, 'maybeCredits': 0},
            {'time': last_month, 'seconds': 3990, 'credits': 39900, 'maybeCredits': 0}])
        self.assertEqual(ms.Ledger(self.cache).month_spent(), 39800)
        with self.assertRaises(SystemExit) as stop:
            self.generate(['eave_drips'])
        self.assertIn('39800 credits spent this month and 240', str(stop.exception.code))
        self.assertEqual(self.calls, [])
        with self.assertRaises(SystemExit):
            ms.cmd_plan(ms.select(self.groups, ['eave_drips']), cache=self.cache, out=io.StringIO())
        self.generate(['eave_drips'], over_budget=True)
        self.assertEqual(len(self.calls), 6)

    def test_a_free_or_inactive_plan_generates_nothing(self):
        for tier, status in (('free', 'free'), ('starter', 'past_due')):
            self.sub.update(tier=tier, status=status)
            with self.assertRaises(SystemExit) as stop:
                self.generate(['eave_drips'], over_budget=True)
            self.assertIn('no commercial licence', str(stop.exception.code))
        self.assertEqual(self.calls, [])
        self.assertFalse(os.path.exists(os.path.join(self.cache, 'raw')))

    def test_too_few_credits_on_the_account_generates_nothing(self):
        self.sub['character_count'] = 39800
        with self.assertRaises(SystemExit) as stop:
            self.generate(['eave_drips'], over_budget=True)
        self.assertIn('200 credits left on the account, 240 needed', str(stop.exception.code))
        self.assertEqual(self.calls, [])

    def test_a_paid_plan_generates_and_every_entry_names_its_tier(self):
        self.answers = [http_error(422, {'detail': 'no'})]
        self.generate(['eave_drips'])
        self.assertEqual(len(self.calls), 7)
        self.assertEqual({e['tier'] for e in self.ledger()}, {'starter'})

    def test_synthesized_layers_need_no_account(self):
        self.sub.update(tier='free', status='free')
        self.generate(['brown_noise'])
        self.assertEqual(sorted(os.listdir(os.path.join(self.cache, 'raw'))),
                         ['brown_noise_1.wav', 'brown_noise_2.wav'])

    def test_jobs_are_capped_at_the_plans_concurrency(self):
        with self.assertRaises(SystemExit):
            ms.cmd_generate(self.groups, cache=self.cache, jobs=5, key='k')


class Release(unittest.TestCase):
    """A cache with finished candidates (fake bytes) and a repo root."""

    def setUp(self):
        self.catalog = ms.load_catalog()
        self.groups = ms.groups_of(self.catalog)
        self.tmp = tempfile.TemporaryDirectory()
        self.cache = os.path.join(self.tmp.name, 'cache')
        self.root = os.path.join(self.tmp.name, 'app')
        os.makedirs(os.path.join(self.cache, 'finished'))
        os.makedirs(os.path.join(self.root, 'content'))
        self.metrics = {}

    def tearDown(self):
        self.tmp.cleanup()

    def finish(self, *gids, passing=True, tag=''):
        for gid in gids:
            group = self.groups[gid]
            for name, _ in ms.candidates(group):
                file = ms.finished_name(group, name)
                with open(os.path.join(self.cache, 'finished', file), 'wb') as f:
                    f.write(f'{name}-{passing}{tag}'.encode())
                self.metrics[name] = {'file': file, 'pass': passing}

    def pick(self, picks=None):
        picks = ms.auto_picks(self.groups, self.metrics) if picks is None else picks
        return ms.cmd_pick(self.catalog, picks, self.metrics, cache=self.cache, root=self.root,
                           out=io.StringIO())

    def path(self, *parts):
        return os.path.join(self.cache, 'release', *parts)


GARDEN = ('garden_pad', 'crickets', 'garden_fountain', 'wind_chimes')
TRIAL = {'id': 'tide_pool', 'name': 'Tide pool', 'kind': 'loop', 'batch': 1, 'suffix': 'none',
         'prompt': 'A tide pool', 'trial': True}


class PickTest(Release):
    def test_releases_complete_rings_with_the_inactive_layers_made_so_far(self):
        self.finish(*GARDEN, 'brown_noise', 'pink_noise', 'white_noise', 'alarm_dawn_chime')
        self.finish('roof_rain', passing=False)
        built = self.pick()
        self.assertEqual(built['version'], 1)
        self.assertEqual(set(built), {'version', 'main', 'layers', 'themes'})
        self.assertEqual([t['id'] for t in built['themes']], ['night_garden', 'still_room'])
        garden, still = built['themes']
        self.assertEqual(garden['inactive'], [])
        self.assertNotIn('others', garden)
        # room_fan comes with batch 2: left out until then.
        self.assertEqual((still['layers'], still['inactive']),
                         ({'brown_noise': 0.8}, ['pink_noise', 'white_noise']))
        self.assertEqual({layer['id'] for layer in built['layers']},
                         {*GARDEN, 'brown_noise', 'pink_noise', 'white_noise'})
        chimes = next(layer for layer in built['layers'] if layer['id'] == 'wind_chimes')
        self.assertEqual((chimes['kind'], chimes['minGapSeconds'], chimes['maxGapSeconds']), ('scatter', 25, 70))
        self.assertEqual(len(chimes['files']), 10)
        first = chimes['files'][0]
        self.assertRegex(first['path'], r'^sounds/wind_chimes/wind_chimes_1\.[0-9a-f]{6}\.ogg$')
        self.assertTrue(first['sha256'].startswith(first['path'].split('.')[-2]))
        self.assertEqual(ms.file_entry(self.path(first['path']), self.path()), first)
        self.assertEqual(ms.read_json(self.path('sounds', 'catalog.json'), None), built)

    def test_alarm_tones_go_into_the_apps_assets_not_the_release(self):
        self.finish(*GARDEN, 'alarm_dawn_chime')
        self.pick()
        with open(os.path.join(self.root, 'assets', 'alarm', 'dawn_chime.wav'), 'rb') as f:
            self.assertEqual(f.read(), b'alarm_dawn_chime_1-True')
        self.assertFalse(os.path.exists(self.path('sounds', 'alarm')))

    def test_without_the_main_theme_nothing_is_copied(self):
        self.finish('roof_rain', 'alarm_dawn_chime')
        self.assertIsNone(self.pick())
        self.assertFalse(os.path.exists(self.path()))
        self.assertFalse(os.path.exists(os.path.join(self.root, 'assets')))

    def test_the_version_moves_only_when_the_content_changes(self):
        self.finish(*GARDEN)
        self.assertEqual(self.pick()['version'], 1)
        self.assertEqual(self.pick()['version'], 1)
        old = next(layer for layer in self.pick()['layers'] if layer['id'] == 'crickets')['files'][0]['path']
        self.finish('crickets', tag='redone')
        second = self.pick({'crickets': [1, 2, 3]})
        self.assertEqual(second['version'], 2)
        self.assertEqual(len(second['layers']), 4)
        self.assertFalse(os.path.exists(self.path(old)))


    def test_any_kept_takes_go_out_in_pick_order_under_their_own_names(self):
        self.finish(*GARDEN)
        first = self.pick({**ms.auto_picks(self.groups, self.metrics), 'crickets': [3, 1, 2]})
        files = next(layer for layer in first['layers'] if layer['id'] == 'crickets')['files']
        self.assertEqual([f['path'].split('.')[0] for f in files],
                         [f'sounds/crickets/crickets_{n}' for n in (3, 1, 2)])
        second = self.pick({'crickets': [7, 2]})
        kept = next(layer for layer in second['layers'] if layer['id'] == 'crickets')['files']
        self.assertEqual(kept[1], files[2], 'take 2 keeps its released name')
        self.assertEqual(kept[0]['path'].split('.')[0], 'sounds/crickets/crickets_7')
        self.assertEqual(set(first) ^ set(second), set())
        self.assertEqual({layer['id']: set(layer) for layer in first['layers']},
                         {layer['id']: set(layer) for layer in second['layers']})

    def test_too_few_kept_and_trial_layers_are_not_released(self):
        self.catalog['layers'].append(TRIAL)
        self.groups = ms.groups_of(self.catalog)
        self.finish(*GARDEN, 'tide_pool')
        out = io.StringIO()
        built = ms.cmd_pick(self.catalog, {**ms.auto_picks(self.groups, self.metrics), 'eave_drips': [1]},
                            self.metrics, cache=self.cache, root=self.root, out=out)
        self.assertNotIn('tide_pool', {layer['id'] for layer in built['layers']})
        self.assertIn('tide_pool: a trial layer, not released', out.getvalue())
        self.assertIn('eave_drips: 1 kept, 1 of them not finished', out.getvalue())
        self.finish('eave_drips')
        out = io.StringIO()
        ms.cmd_pick(self.catalog, {'eave_drips': [4]}, self.metrics, cache=self.cache, root=self.root, out=out)
        self.assertIn('eave_drips: 1 kept, 0 of them not finished; it needs at least 2', out.getvalue())

    def test_auto_keeps_the_best_passing_up_to_the_target(self):
        self.finish('roof_rain', 'eave_drips')
        for n, seam in enumerate((0.9, 0.2, 0.5, 0.1, 0.3, 0.8, 0.4), 1):
            self.metrics[f'roof_rain_{n}']['seam'] = seam
        self.metrics['roof_rain_4']['pass'] = False
        for n, start in enumerate((3, -1, 2, -4, 0, 1), 1):
            self.metrics[f'eave_drips_{n}']['startDb'] = start
        picks = ms.auto_picks(self.groups, self.metrics)
        self.assertEqual(picks['roof_rain'], [2, 5, 7, 3])
        self.assertEqual(picks['eave_drips'], [4, 2, 5, 6, 3, 1])


class FinishTest(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory()
        self.cache = self.tmp.name
        self.groups = ms.groups_of(ms.load_catalog())
        os.makedirs(os.path.join(self.cache, 'raw'))
        rng = np.random.default_rng(20)
        t = np.arange(SR) / SR
        for n, gain in ((1, 0.5), (2, 0.05)):
            burst = np.cos(2 * np.pi * 300 * t) * np.exp(-t / 0.3) * gain
            burst += rng.standard_normal(len(t)) * 0.002 * gain
            ms.encode(np.concatenate([np.zeros(SR // 4), burst, np.zeros(SR // 2)]), SR,
                      os.path.join(self.cache, 'raw', f'eave_drips_{n}.wav'))
        ms.encode(brown(rng, 25), SR, os.path.join(self.cache, 'raw', 'brown_noise_1.wav'))

    def tearDown(self):
        self.tmp.cleanup()

    def finish(self, *gids, force=False):
        out = io.StringIO()
        ms.cmd_finish(ms.select(self.groups, list(gids)), cache=self.cache, force=force, out=out)
        return ms.read_json(os.path.join(self.cache, 'metrics.json'), {}), out.getvalue()

    def test_a_layers_shots_come_out_equally_loud_under_the_ceiling(self):
        metrics, _ = self.finish('eave_drips')
        loud, quiet = metrics['eave_drips_1'], metrics['eave_drips_2']
        self.assertAlmostEqual(loud['lufs'], quiet['lufs'], delta=0.3)
        self.assertAlmostEqual(loud['lufs'], ms.SHOT_LUFS, delta=0.3)
        self.assertLessEqual(max(loud['peakDb'], quiet['peakDb']), ms.SHOT_PEAK_DB)

    def test_noise_lands_its_gain_below_the_loops_target(self):
        metrics, _ = self.finish('brown_noise')
        self.assertAlmostEqual(metrics['brown_noise_1']['lufs'], ms.LOOP_LUFS - 4, delta=0.3)

    def test_finishing_again_keeps_a_file_whose_audio_is_the_same(self):
        self.finish('eave_drips')
        path = os.path.join(self.cache, 'finished', 'eave_drips_1.ogg')
        before = ms.sha256_of(path)
        _, out = self.finish('eave_drips', force=True)
        self.assertEqual(ms.sha256_of(path), before)
        self.assertEqual(sorted(os.listdir(os.path.join(self.cache, 'finished'))),
                         ['eave_drips_1.ogg', 'eave_drips_2.ogg'])
        self.assertNotIn('renamed', out)

    def test_a_released_take_whose_audio_changes_is_named(self):
        self.finish('eave_drips')
        path = os.path.join(self.cache, 'finished', 'eave_drips_1.ogg')
        release = os.path.join(self.cache, 'release', 'sounds')
        os.makedirs(release)
        ms.write_json(os.path.join(release, 'catalog.json'), {'layers': [{'files': [
            {'path': 'x', 'bytes': 1, 'sha256': ms.sha256_of(path)}]}], 'themes': []})
        self.groups['eave_drips']['gainDb'] = -3
        _, out = self.finish('eave_drips', force=True)
        self.assertIn('renamed by their next pick: eave_drips_1\n', out)


class SceneTest(Release):
    def scene(self, theme, size, ext='.png'):
        folder = os.path.join(self.root, 'content', 'scenes')
        os.makedirs(folder, exist_ok=True)
        with open(os.path.join(folder, theme + ext), 'wb') as f:
            f.write(b'p' * size)
        for t in self.catalog['themes']:
            if t['id'] == theme:
                t['scene'] = f'content/scenes/{theme}{ext}'

    def test_a_scene_is_released_with_its_theme_and_uploaded_before_the_catalog(self):
        self.scene('night_garden', 1000)
        self.scene('storm', 1000, '.webp')
        self.finish(*GARDEN)
        built = self.pick()
        scene = built['themes'][0]['scene']
        self.assertRegex(scene['path'], r'^sounds/scenes/night_garden\.[0-9a-f]{6}\.png$')
        self.assertEqual(ms.file_entry(self.path(scene['path']), self.path()), scene)
        self.assertEqual(os.listdir(self.path('sounds', 'scenes')), [os.path.basename(scene['path'])])
        dev = FakeStorage()
        ms.cmd_publish(self.catalog, 'goodnight-dev', False, dev, cache=self.cache, root=self.root,
                       out=io.StringIO())
        self.assertLess(dev.uploads.index(scene['path']), dev.uploads.index(ms.CATALOG_OBJECT))

    def test_a_scene_too_big_or_missing_stops_the_pick(self):
        self.finish(*GARDEN)
        self.scene('night_garden', ms.SCENE_MAX_BYTES)
        with self.assertRaises(SystemExit):
            self.pick()
        self.catalog['themes'][0]['scene'] = 'content/scenes/none.png'
        with self.assertRaises(SystemExit):
            self.pick()
        self.assertFalse(os.path.exists(self.path()))


class FakeStorage:
    def __init__(self, live=None, objects=()):
        self.live = live
        self.objects = dict.fromkeys(objects, b'')
        self.uploads = []

    def catalog(self):
        return self.live

    def exists(self, name):
        return name in self.objects

    def upload(self, name, data, kind, cache_control):
        self.uploads.append(name)
        self.objects[name] = data
        if name == ms.CATALOG_OBJECT:
            self.live = json.loads(data)


class PublishTest(Release):
    def publish(self, project, storage, dry_run=False, remove=()):
        return ms.cmd_publish(self.catalog, project, dry_run, storage, remove=remove, cache=self.cache,
                              root=self.root, out=io.StringIO())

    def records(self):
        return ms.read_json(os.path.join(self.root, 'content', 'sounds_published.json'), {})

    def test_uploads_new_files_then_the_catalog_and_records_it(self):
        self.finish(*GARDEN)
        self.pick()
        dev = FakeStorage(objects=['sounds/garden_pad/x.ogg'])
        built = self.publish('goodnight-dev', dev)
        self.assertEqual(len(dev.uploads), 3 + 1 + 2 + 10 + 1)
        self.assertEqual(dev.uploads[-1], ms.CATALOG_OBJECT)
        self.assertEqual(built['version'], 2)
        record = self.records()['goodnight-dev']
        self.assertEqual((record['version'], record['sha256']), (2, ms.content_sha(built)))
        self.assertEqual(record['date'], datetime.date.today().isoformat())
        self.assertIsNone(self.publish('goodnight-dev', dev), 'nothing changed')

    def test_a_dry_run_uploads_nothing(self):
        self.finish(*GARDEN)
        self.pick()
        dev = FakeStorage()
        self.assertEqual(self.publish('goodnight-dev', dev, dry_run=True)['version'], 2)
        self.assertEqual(dev.uploads, [])
        self.assertEqual(self.records(), {})

    def test_the_next_version_follows_the_live_one(self):
        self.finish(*GARDEN)
        self.pick()
        dev = FakeStorage(live={'version': 7, 'main': 'night_garden', 'layers': [], 'themes': []})
        self.assertEqual(self.publish('goodnight-dev', dev)['version'], 8)

    def live_with(self, *gids):
        """A live catalog of these layers, their files in Storage."""
        files = {gid: [{'path': f'sounds/{gid}/{gid}_1.abcdef.ogg', 'bytes': 1, 'sha256': 'ab'}]
                 for gid in gids}
        live = {'version': 4, **ms.assemble(self.catalog, files, {})}
        return FakeStorage(live=live, objects=[f['path'] for fs in files.values() for f in fs])

    def test_a_lost_cache_carries_the_live_layers(self):
        dev = self.live_with(*GARDEN, 'roof_rain', 'fireplace', 'eave_drips', 'far_thunder', 'slow_waves')
        self.finish(*GARDEN, tag='again')
        self.pick()
        built = self.publish('goodnight-dev', dev)
        self.assertEqual(built['version'], 5)
        self.assertIn('rainy_cabin', [t['id'] for t in built['themes']])
        self.assertIn('slow_waves', [layer['id'] for layer in built['layers']])

    def test_dropping_a_live_inactive_layer_needs_its_name(self):
        dev = self.live_with(*GARDEN, 'brown_noise', 'pink_noise')
        self.assertEqual(dev.live['themes'][1]['inactive'], ['pink_noise'])
        del dev.objects['sounds/pink_noise/pink_noise_1.abcdef.ogg']
        self.finish(*GARDEN, 'brown_noise')
        self.pick()
        with self.assertRaises(SystemExit) as stop:
            self.publish('goodnight-dev', dev)
        self.assertIn('pink_noise', str(stop.exception.code))
        built = self.publish('goodnight-dev', dev, remove=['pink_noise'])
        self.assertEqual(built['themes'][1]['inactive'], [])

    def test_a_lost_cache_carries_live_inactive_layers(self):
        dev = self.live_with(*GARDEN, 'brown_noise', 'pink_noise', 'white_noise')
        self.finish(*GARDEN, 'brown_noise', tag='again')
        self.pick()
        built = self.publish('goodnight-dev', dev)
        self.assertEqual(built['themes'][1]['inactive'], ['pink_noise', 'white_noise'])

    def test_dropping_a_live_layer_needs_its_name(self):
        dev = self.live_with(*GARDEN, 'slow_waves')
        del dev.objects['sounds/slow_waves/slow_waves_1.abcdef.ogg']
        self.finish(*GARDEN)
        self.pick()
        with self.assertRaises(SystemExit) as stop:
            self.publish('goodnight-dev', dev)
        self.assertIn('slow_waves', str(stop.exception.code))
        self.assertEqual(dev.uploads, [])
        built = self.publish('goodnight-dev', dev, remove=['slow_waves'])
        self.assertNotIn('slow_waves', [layer['id'] for layer in built['layers']])

    def test_prod_takes_only_what_dev_was_given(self):
        self.finish(*GARDEN)
        self.pick()
        prod = FakeStorage()
        with self.assertRaises(SystemExit):
            self.publish('goodnight-prod', prod)
        self.publish('goodnight-dev', FakeStorage())
        self.assertEqual(self.publish('goodnight-prod', prod)['version'], 2)
        self.finish('crickets', tag='redone')
        self.pick({'crickets': [1, 2, 3]})
        with self.assertRaises(SystemExit):
            self.publish('goodnight-prod', prod)


class SeededPublishTest(Release):
    """No local release: the live catalog is published again with content/sounds.json's names."""

    publish, records, live_with = PublishTest.publish, PublishTest.records, PublishTest.live_with

    def setUp(self):
        super().setUp()
        self.dev = self.live_with(*[layer['id'] for layer in self.catalog['layers']])
        self.chimes = next(layer for layer in self.catalog['layers'] if layer['id'] == 'wind_chimes')
        self.live_chimes = next(layer for layer in self.dev.live['layers'] if layer['id'] == 'wind_chimes')
        self.live_chimes['l10n'] = {**self.live_chimes['l10n'], 'ja': 'old'}

    def dry_run(self, storage):
        out = io.StringIO()
        ms.cmd_publish(self.catalog, 'goodnight-dev', True, storage, cache=self.cache, root=self.root, out=out)
        lines = out.getvalue().splitlines()
        start = lines.index('differences from the live catalog (version 4):')
        return [line.strip() for line in lines[start + 1:] if line.startswith('  ')]

    def refused(self, storage, message, remove=()):
        with self.assertRaises(SystemExit) as stop:
            self.publish('goodnight-dev', storage, remove=remove)
        self.assertIn(message, str(stop.exception.code))
        self.assertEqual(storage.uploads, [])
        self.assertEqual(self.records(), {})

    def test_a_name_change_publishes_only_the_catalog_with_that_difference(self):
        files = {layer['id']: layer['files'] for layer in self.dev.live['layers']}
        self.assertEqual(self.dry_run(self.dev), [
            'version: 4 -> 5', f"layers.wind_chimes.l10n.ja: \"old\" -> \"{self.chimes['l10n']['ja']}\""])
        self.assertEqual(self.dev.uploads, [])
        built = self.publish('goodnight-dev', self.dev)
        self.assertEqual(self.dev.uploads, [ms.CATALOG_OBJECT], 'no sound is uploaded')
        self.assertEqual({layer['id']: layer['files'] for layer in built['layers']}, files)
        self.assertEqual(self.records()['goodnight-dev']['version'], 5)
        self.assertFalse(os.path.exists(self.path()), 'no release is made')

    def test_a_reordered_ring_alone_is_a_change_and_shown(self):
        self.live_chimes['l10n'] = self.chimes['l10n']
        garden = self.catalog['themes'][0]
        ring = list(garden['layers'])
        garden['layers'] = dict(reversed(garden['layers'].items()))
        self.assertEqual(self.dry_run(self.dev), [
            'version: 4 -> 5', f'themes.night_garden.layers order: {ring} -> {ring[::-1]}'])
        self.assertIsNotNone(self.publish('goodnight-dev', self.dev))
        self.assertEqual(list(self.dev.live['themes'][0]['layers']), ring[::-1])

    def test_a_layer_only_live_is_refused(self):
        self.catalog['layers'] = [layer for layer in self.catalog['layers'] if layer['id'] != 'owl']
        self.catalog['themes'][4]['inactive'].remove('owl')
        self.refused(self.dev, 'owl is live, not in content/sounds.json')

    def test_a_layer_only_in_content_is_refused(self):
        self.dev.live['layers'] = [layer for layer in self.dev.live['layers'] if layer['id'] != 'owl']
        self.refused(self.dev, 'owl is in content/sounds.json, not live')

    def test_a_theme_on_one_side_only_is_refused(self):
        self.dev.live['themes'].append({'id': 'old_theme', 'name': 'Old', 'layers': {}, 'inactive': []})
        self.refused(self.dev, 'old_theme is live, not in content/sounds.json')
        self.dev.live['themes'] = [t for t in self.dev.live['themes'] if t['id'] not in ('old_theme', 'storm')]
        self.refused(self.dev, 'storm is in content/sounds.json, not live')

    def test_a_live_layer_without_its_files_is_refused(self):
        del self.dev.objects['sounds/owl/owl_1.abcdef.ogg']
        self.refused(self.dev, 'owl is live, but its files are not all in Storage')

    def test_a_changed_kind_is_refused(self):
        self.chimes['kind'] = 'loop'
        self.refused(self.dev, 'wind_chimes is scatter live, loop in content/sounds.json')

    def test_a_scene_other_than_the_live_one_is_refused(self):
        os.makedirs(os.path.join(self.root, 'content', 'scenes'))
        with open(os.path.join(self.root, 'content', 'scenes', 'storm.png'), 'wb') as f:
            f.write(b'p' * 100)
        storm = next(t for t in self.catalog['themes'] if t['id'] == 'storm')
        storm['scene'] = 'content/scenes/storm.png'
        self.refused(self.dev, 'storm: its scene is not the live one')
        scene, _ = ms.scene_entry(storm, self.root)
        live_storm = next(t for t in self.dev.live['themes'] if t['id'] == 'storm')
        live_storm['scene'] = {**scene, 'path': 'sounds/scenes/storm.aaaaaa.png', 'sha256': 'aa'}
        self.dev.objects[live_storm['scene']['path']] = b''
        self.refused(self.dev, 'storm: its scene is not the live one')
        live_storm['scene'] = scene
        self.dev.objects[scene['path']] = b''
        self.assertEqual(self.dry_run(self.dev)[0], 'version: 4 -> 5')

    def test_remove_is_refused(self):
        self.refused(self.dev, '--remove needs a release', remove=['owl'])

    def test_no_live_catalog_is_refused(self):
        self.refused(FakeStorage(), 'No release and no live catalog')

    def test_an_unreadable_storage_uploads_nothing(self):
        class Down(FakeStorage):
            def catalog(self):
                raise http_error(403, {})
        down = Down(objects=self.dev.objects)
        with self.assertRaises(urllib.error.HTTPError):
            self.publish('goodnight-dev', down)
        self.assertEqual(down.uploads, [])

    def test_prod_takes_only_what_dev_was_given(self):
        prod = FakeStorage(live=json.loads(json.dumps(self.dev.live)), objects=self.dev.objects)
        with self.assertRaises(SystemExit) as stop:
            self.publish('goodnight-prod', prod)
        self.assertIn('publish it there first', str(stop.exception.code))
        self.publish('goodnight-dev', self.dev)
        self.assertEqual(self.publish('goodnight-prod', prod)['version'], 5)
        self.assertEqual(prod.uploads, [ms.CATALOG_OBJECT])


class DifferencesTest(unittest.TestCase):
    def test_added_and_removed_values_and_order_where_the_app_reads_it(self):
        old = {'version': 1, 'main': 't',
               'layers': [{'id': 'a', 'name': 'A', 'l10n': {'ja': 'x'}}, {'id': 'b', 'name': 'B'}],
               'themes': [{'id': 't', 'layers': {'a': 1, 'b': 0.5}, 'inactive': []}]}
        new = {'version': 1, 'main': 't',
               'layers': [{'name': 'B', 'id': 'b'}, {'id': 'a', 'name': 'A'}, {'id': 'c', 'name': 'C'}],
               'themes': [{'id': 't', 'layers': {'b': 0.5, 'a': 1}, 'inactive': []}]}
        self.assertEqual(ms.differences(old, new), [
            "layers order: ['a', 'b'] -> ['b', 'a']",
            'layers.a.l10n: {"ja": "x"} -> absent',
            'layers.c: absent -> {"id": "c", "name": "C"}',
            "themes.t.layers order: ['a', 'b'] -> ['b', 'a']",
        ])
        self.assertNotEqual(ms.content_sha(old), ms.content_sha({**old, 'themes': new['themes']}))


class AuditionTest(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory()
        catalog = ms.load_catalog()
        self.server = ms.http.server.ThreadingHTTPServer(('127.0.0.1', 0), None)
        port = self.server.server_address[1]
        self.server.RequestHandlerClass = ms.audition_handler(catalog, port, cache=self.tmp.name)
        threading.Thread(target=self.server.serve_forever, daemon=True).start()
        self.url = f'http://127.0.0.1:{port}/api/picks'

    def tearDown(self):
        self.server.shutdown()
        self.server.server_close()
        self.tmp.cleanup()

    def post(self, headers):
        req = urllib.request.Request(self.url, data=b'{"crickets": [1, 2, 3]}', method='POST', headers=headers)
        try:
            with urllib.request.urlopen(req) as response:
                return response.status
        except urllib.error.HTTPError as e:
            return e.code

    def test_saves_picks_only_as_json_from_its_own_page(self):
        origin = self.url.rsplit('/api', 1)[0]
        self.assertEqual(self.post({'Content-Type': 'text/plain', 'Origin': origin}), 403)
        self.assertEqual(self.post({'Content-Type': 'application/json', 'Origin': 'http://evil.test'}), 403)
        self.assertEqual(self.post({'Content-Type': 'application/json', 'Origin': origin}), 200)
        self.assertEqual(ms.read_json(os.path.join(self.tmp.name, 'picks.json'), None), {'crickets': [1, 2, 3]})


if __name__ == '__main__':
    unittest.main()
