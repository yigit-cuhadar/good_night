"""Tests of l10n_merge.py: `cd tools && python3 -m unittest test_l10n_merge`."""

import json
import tempfile
import unittest
from pathlib import Path

import l10n_merge as m


class MergeTest(unittest.TestCase):
    def setUp(self):
        self._dir = tempfile.TemporaryDirectory()
        self.l10n = Path(self._dir.name)

    def tearDown(self):
        self._dir.cleanup()

    def fragment(self, locale, name, text):
        folder = self.l10n / "fragments" / locale
        folder.mkdir(parents=True, exist_ok=True)
        (folder / f"{name}.arb").write_text(text, encoding="utf-8")

    def test_prefix_is_the_name_in_camel_case(self):
        self.assertEqual(m.prefix_of("tracked_night"), "trackedNight")
        self.assertEqual(m.prefix_of("common"), "common")

    def test_merges_fragments_by_name_keeping_their_order(self):
        self.fragment("en", "sounds", '{"soundsB": "b", "soundsA": "a"}')
        self.fragment("en", "alarm", json.dumps({
            "alarmTime": "At {time}",
            "@alarmTime": {"placeholders": {"time": {"type": "String"}}},
        }))
        self.assertEqual(m.run(self.l10n, check=False), [])
        text = (self.l10n / "app_en.arb").read_text(encoding="utf-8")
        self.assertEqual(list(json.loads(text)),
                         ["@@locale", "alarmTime", "@alarmTime", "soundsB", "soundsA"])
        self.assertTrue(text.endswith("}\n"))

    def test_the_same_fragments_give_the_same_bytes(self):
        self.fragment("en", "common", '{"commonOk": "OK"}')
        self.fragment("tr", "common", '{"commonOk": "Tamam"}')
        m.run(self.l10n, check=False)
        first = {p.name: p.read_bytes() for p in self.l10n.glob("app_*.arb")}
        self.assertEqual(m.run(self.l10n, check=True), [])
        m.run(self.l10n, check=False)
        self.assertEqual(first,
                         {p.name: p.read_bytes() for p in self.l10n.glob("app_*.arb")})
        self.assertIn("Tamam", first["app_tr.arb"].decode())

    def test_check_reports_a_stale_or_hand_edited_file(self):
        self.fragment("en", "common", '{"commonOk": "OK"}')
        m.run(self.l10n, check=False)
        (self.l10n / "app_en.arb").write_text("{}\n", encoding="utf-8")
        self.assertEqual(m.run(self.l10n, check=True),
                         ["app_en.arb does not match its fragments"])

    def test_a_locale_without_fragments_goes(self):
        self.fragment("en", "common", '{"commonOk": "OK"}')
        m.run(self.l10n, check=False)
        (self.l10n / "app_de.arb").write_text("{}\n", encoding="utf-8")
        self.assertEqual(m.run(self.l10n, check=True),
                         ["app_de.arb has no fragments folder"])
        m.run(self.l10n, check=False)
        self.assertFalse((self.l10n / "app_de.arb").exists())

    def test_refuses_a_key_outside_the_prefix(self):
        self.fragment("en", "sound", '{"soundsTitle": "Sounds"}')
        with self.assertRaisesRegex(m.MergeError, "does not start with sound"):
            m.run(self.l10n, check=False)

    def test_refuses_a_key_twice_in_one_file(self):
        self.fragment("en", "common", '{"commonOk": "OK", "commonOk": "Okay"}')
        with self.assertRaisesRegex(m.MergeError, "appears twice"):
            m.run(self.l10n, check=False)

    def test_refuses_a_key_in_two_fragments(self):
        self.fragment("en", "night", '{"nightSetupTitle": "a"}')
        self.fragment("en", "night_setup", '{"nightSetupTitle": "b"}')
        with self.assertRaisesRegex(m.MergeError, "also in another fragment"):
            m.run(self.l10n, check=False)

    def test_refuses_metadata_without_its_key(self):
        self.fragment("en", "common", '{"@commonOk": {}}')
        with self.assertRaisesRegex(m.MergeError, "without commonOk"):
            m.run(self.l10n, check=False)

    def test_refuses_a_locale_line_in_a_fragment(self):
        self.fragment("en", "common", '{"@@locale": "en"}')
        with self.assertRaisesRegex(m.MergeError, "the merge's to write"):
            m.run(self.l10n, check=False)

    def test_refuses_a_translation_of_a_key_english_lacks(self):
        self.fragment("en", "common", '{"commonOk": "OK"}')
        self.fragment("tr", "common", '{"commonOk": "Tamam", "commonNo": "Hayır"}')
        with self.assertRaisesRegex(m.MergeError, "not in en: commonNo"):
            m.run(self.l10n, check=False)

    def test_needs_the_english_template(self):
        self.fragment("tr", "common", '{"commonOk": "Tamam"}')
        with self.assertRaisesRegex(m.MergeError, "template"):
            m.run(self.l10n, check=False)

    def test_refuses_a_name_that_is_not_snake_case(self):
        self.fragment("en", "TrackedNight", '{"TrackedNightA": "a"}')
        with self.assertRaisesRegex(m.MergeError, "snake_case"):
            m.run(self.l10n, check=False)

    def test_writes_zh_tw_empty_beside_zh_and_keeps_it(self):
        self.fragment("en", "common", '{"commonOk": "OK"}')
        self.assertEqual(m.run(self.l10n, check=False), [])
        self.assertFalse((self.l10n / "app_zh_TW.arb").exists())
        self.fragment("zh", "common", '{"commonOk": "好"}')
        self.assertEqual(m.run(self.l10n, check=False), [])
        text = (self.l10n / "app_zh_TW.arb").read_text(encoding="utf-8")
        self.assertEqual(json.loads(text), {"@@locale": "zh_TW"})
        self.assertEqual(m.run(self.l10n, check=True), [])


if __name__ == "__main__":
    unittest.main()
