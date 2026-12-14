#!/usr/bin/env python3
"""Merges the app's string fragments into the ARB files gen-l10n reads.

  python3 tools/l10n_merge.py           writes lib/l10n/app_<locale>.arb
  python3 tools/l10n_merge.py --check   fails if they differ from the fragments

Then `flutter gen-l10n`. The convention is workflow/l10n.md.

Each locale is a folder, lib/l10n/fragments/<locale>/, of fragments named
<name>.arb; every key of a fragment starts with <name> in camelCase
(tracked_night.arb: trackedNightTitle), its `@key` metadata beside it.
The output, app_<locale>.arb, is "@@locale" and then every fragment's
entries in file-name order, each fragment's in its own order: the same
fragments always give the same bytes. en is the template: another
locale's keys must all be en's, and its missing keys only get a note
(gen-l10n falls back to English for them).

Fails on a key outside its fragment's prefix, a key twice (in one file or
across fragments), metadata without its key, and a fragment that is not
one JSON object of strings. An app_<locale>.arb without a fragments
folder is removed (--check: reported), but for REGIONAL's: gen-l10n needs
app_zh_TW.arb beside app_zh.arb, and the tool writes it, empty, whenever
zh has fragments (Traditional Chinese runs as zh_TW; its text is zh's).

Tests: `cd tools && python3 -m unittest test_l10n_merge`.
"""

import argparse
import json
import re
import sys
from pathlib import Path

TEMPLATE = "en"
# Regional locales the app runs in with no keys of their own, by language.
REGIONAL = {"zh_TW": "zh"}
_NAME = re.compile(r"^[a-z][a-z0-9]*(_[a-z0-9]+)*$")


class MergeError(Exception):
    pass


def prefix_of(name):
    """tracked_night -> trackedNight."""
    first, *rest = name.split("_")
    return first + "".join(part[:1].upper() + part[1:] for part in rest)


def _owns(prefix, key):
    """Whether [key] is [prefix] followed by a capital or a digit."""
    if not key.startswith(prefix) or len(key) == len(prefix):
        return False
    after = key[len(prefix)]
    return after.isupper() or after.isdigit()


def _pairs_once(path):
    def hook(pairs):
        seen = set()
        for key, _ in pairs:
            if key in seen:
                raise MergeError(f"{path}: {key} appears twice")
            seen.add(key)
        return dict(pairs)

    return hook


def read_fragment(path):
    """The fragment's entries in file order, checked against its name."""
    name = path.stem
    if not _NAME.match(name):
        raise MergeError(f"{path}: name it in snake_case, as a feature folder")
    try:
        entries = json.loads(path.read_text(encoding="utf-8"),
                             object_pairs_hook=_pairs_once(path))
    except json.JSONDecodeError as error:
        raise MergeError(f"{path}: not JSON ({error})") from error
    if not isinstance(entries, dict):
        raise MergeError(f"{path}: not one JSON object")
    prefix = prefix_of(name)
    for key, value in entries.items():
        if key.startswith("@@"):
            raise MergeError(f"{path}: {key} is the merge's to write")
        if key.startswith("@"):
            if key[1:] not in entries:
                raise MergeError(f"{path}: {key} without {key[1:]}")
            if not isinstance(value, dict):
                raise MergeError(f"{path}: {key} is not an object")
            continue
        if not _owns(prefix, key):
            raise MergeError(f"{path}: {key} does not start with {prefix}")
        if not isinstance(value, str):
            raise MergeError(f"{path}: {key} is not a string")
    return entries


def merge_locale(folder, locale):
    """app_<locale>.arb's entries from the fragments in [folder]."""
    merged = {"@@locale": locale}
    for path in sorted(folder.glob("*.arb")):
        for key, value in read_fragment(path).items():
            if key in merged:
                raise MergeError(f"{path}: {key} is also in another fragment")
            merged[key] = value
    return merged


def merge(l10n):
    """Every app_<locale>.arb's text, by file name, from l10n/fragments."""
    fragments = l10n / "fragments"
    locales = sorted(p.name for p in fragments.iterdir() if p.is_dir())
    if TEMPLATE not in locales:
        raise MergeError(f"{fragments}/{TEMPLATE} is missing: it is the template")
    merged = {locale: merge_locale(fragments / locale, locale)
              for locale in locales}
    template = {k for k in merged[TEMPLATE] if not k.startswith("@")}
    for locale, entries in merged.items():
        if locale == TEMPLATE:
            continue
        keys = {k for k in entries if not k.startswith("@")}
        extra = sorted(keys - template)
        if extra:
            raise MergeError(f"{locale}: not in {TEMPLATE}: {', '.join(extra)}")
        missing = len(template - keys)
        if missing:
            print(f"note: {locale} lacks {missing} key(s); English shows for them",
                  file=sys.stderr)
    for regional, language in REGIONAL.items():
        if language in merged:
            merged[regional] = {"@@locale": regional}
    return {f"app_{locale}.arb": json.dumps(entries, ensure_ascii=False, indent=2) + "\n"
            for locale, entries in merged.items()}


def run(l10n, check):
    """Writes or checks the merged files; returns the problems found."""
    wanted = merge(l10n)
    present = {p.name for p in l10n.glob("app_*.arb")}
    problems = []
    for name in sorted(present - wanted.keys()):
        if check:
            problems.append(f"{name} has no fragments folder")
        else:
            (l10n / name).unlink()
    for name, text in wanted.items():
        path = l10n / name
        current = path.read_text(encoding="utf-8") if path.exists() else None
        if current == text:
            continue
        if check:
            problems.append(f"{name} does not match its fragments")
        else:
            path.write_text(text, encoding="utf-8")
    return problems


def main():
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--check", action="store_true",
                        help="change nothing; fail if a merged file is stale")
    args = parser.parse_args()
    l10n = Path(__file__).resolve().parent.parent / "lib" / "l10n"
    try:
        problems = run(l10n, args.check)
    except MergeError as error:
        sys.exit(f"l10n_merge: {error}")
    if problems:
        sys.exit("l10n_merge: " + "; ".join(problems) +
                 ". Run python3 tools/l10n_merge.py, then flutter gen-l10n.")


if __name__ == "__main__":
    main()
