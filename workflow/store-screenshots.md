# Store screenshots

The eight 1320x2868 App Store and Google Play screenshots per language, in
direction C and order 1 (the Store screenshots row of `design/decisions.md`):
report, wake, clip, sounds, insights, factors, lock, journal. The header
and search image are one text-free set for every language.

| Path | Holds |
|---|---|
| `tool/store/store_main.dart` | The app with a driver, ordered by the `run.json` that `capture.py` leaves: `run` reseeds the demo for the launch's clock and walks the screens, `lock` starts a night for the lock screen. Debug builds only; no DEBUG banner |
| `tool/store/demo_nights.dart` | The demo: 33 nights over five weeks to last night, scores climbing from the 50s to the 90s, phone stages (no REM), four watch nights with REM and vitals, snoring, coughs and talking with clips on the last ten, the tags the factors compare, moods; a 7 h goal |
| `tool/store/clips.py` | The seven base clips the seed copies per sound (synthesized; `say` for the talking) |
| `tool/store/capture.py` | `setup` once, `run` for every language, `check` |
| `tool/store/simbutton.swift` | The simulator's lock and home buttons for `capture.py` (Xcode's private SimulatorKit) |
| `store/screenshots/captures/<lang>/` | Captures, 1206x2622 (iPhone 17), each app screen with its `.json`: the app's locale and the boxes of its parts |
| `tool/store/compose.py` | Captures + captions → `store/screenshots/<lang>/NN_<screen>.png`; `--wallpaper` draws `store/screenshots/lock_wallpaper.png` |
| `tool/store/captions.json` | Headline and subline per language and screen; pt-PT, es-MX and fr-CA hold only what they word differently |
| `tool/store/check_captions.py` | Two lines each, every glyph in the font, no Chinese character of the other script |
| `tool/store/fonts.sh` | The free fonts of the scripts Nunito lacks, into `build/store/fonts/` |
| `tool/store/creative.py` | `store/creative/header.png` (3840x1646) and `search.png` (3840x2560) |
| `tool/store/scene.py` | The garden, phone and Puff the images share |

## Once per simulator

1. `flutter build ios --simulator --debug -t tool/store/store_main.dart`
   from a worktree (about 11 minutes the first time, 2 after). The fake
   store grants Premium; no RevenueCat key is passed.
2. The simulator is `iPhone 17` on iOS 27.0 (`LOCAL.md`), never the
   iPhone Duo; nothing else runs on it meanwhile.
3. `SIM=<udid> python3 tool/store/capture.py setup`, with someone at
   hand: it installs fresh and adds the night wallpaper to Photos. Set it
   as the lock screen's wallpaper (Photos › Share › Use as Wallpaper);
   then, during English, allow notifications when the night starts and
   Live Activities on the lock screen. A reinstall or an erase asks
   again.

## Every language

1. `tool/store/fonts.sh` once per machine (needs the network).
2. `python3 tool/store/check_captions.py` after any caption changes.
3. `SIM=<udid> python3 tool/store/capture.py run` takes every language
   unattended and resumes where it stopped: a capture that passes the
   check is kept (`--retake` takes all again, `run de fr` only those).
   - The app is launched in each language with `-AppleLanguages` and
     `-AppleLocale`, reseeded for that launch's clock (about 23:10 through
     its `TZ`, the sun's place to match), and walks its screens by route
     and by its own taps on the app's strings, never by coordinates.
   - The lock screens come last: each needs the system's language, one
     reboot. The button helper locks; if it fails, the run asks for LOCK
     by hand and waits.
   - It ends with `check`: size, the clean status bar, no DEBUG banner,
     the app's language, the parts' boxes, and on the lock screen the
     night wallpaper, the system's language and the Live Activity
     (`build/store/capture_report.txt`).
4. `python3 tool/store/compose.py <lang>` for each language and each of
   pt-PT, es-MX, fr-CA (they use their language's captures). Look at the
   eight on a contact sheet. A warning says when a capture had no boxes
   (the English ones are used), when the lock screen lacks the night
   wallpaper, or when a script's font stands in for the fetched one.
5. `python3 tool/store/creative.py` when the header or search image
   changes.

About 2.5 minutes a language: 1.5 for the app's screens (launch, reseed,
fourteen screens) and one for the lock screen's reboot. All 33 languages
take about 85 minutes.

## Afterwards

Shut the simulator down (`xcrun simctl shutdown <udid>`), then delete the
worktree's `build/` and its `DerivedData/Runner-*` entry.
