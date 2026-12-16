# Store screenshots

The eight 1320x2868 App Store and Google Play screenshots of each of the
app's 33 languages, in direction C and order 1 (the Store screenshots row
of `design/decisions.md`): report, wake, clip, sounds, insights, factors,
lock, journal. The es-MX, fr-CA and pt-PT listings compose their own from
their language's captures. The header and search image are one text-free
set for every language.

| Path | Holds |
|---|---|
| `tool/store/store_main.dart` | The app with a driver, ordered by the `run.json` that `capture.py` leaves: `run` reseeds the demo for the launch's clock and walks the screens, `lock` starts a night for the lock screen. Debug builds only; `debugAllowBannerOverride` keeps the DEBUG banner off |
| `tool/store/demo_nights.dart` | The demo: 33 nights over five weeks to last night, scores climbing from the 50s to the 90s, phone stages (no REM), four watch nights with REM and vitals, snoring, coughs and talking with clips on the last ten, the tags the factors compare, moods; a 7 h goal |
| `tool/store/clips.py` | The seven base clips the seed copies per sound (synthesized; `say` for the talking) |
| `tool/store/capture.py` | `setup` once, `run` for every language, `check` |
| `tool/store/simbutton.swift` | The simulator's lock and home buttons for `capture.py` (Xcode's private SimulatorKit) |
| `store/screenshots/captures/<lang>/` | Captures, 1206x2622 (iPhone 17); each app screen with its `.json` (the app's locale, the boxes of its parts); the app's output as `*.log` |
| `tool/store/compose.py` | Captures + captions → `store/screenshots/<lang>/NN_<screen>.png`; `--wallpaper` draws `store/screenshots/lock_wallpaper.png` |
| `tool/store/captions.json` | Headline and subline per language and screen; pt-PT, es-MX and fr-CA hold only what they word differently |
| `tool/store/check_captions.py` | Two lines each, no word alone on a second line, every glyph in the font, no Chinese character of the other script |
| `tool/store/creative.py` | `store/creative/header.png` (3840x1646), `search.png` (3840x2560) and the promoted subscriptions' 1024x1024 images, one direction of `design/canvas/subscription-images.html` at a time (`subscription-a`) |
| `tool/store/scene.py` | The garden, phone and Puff the images share |

Captions are set in Nunito; the scripts it lacks take macOS's fonts, the
ones the app falls back to on an iPhone (`compose.SYSTEM_FONT`). Headlines
and sublines are balanced (`text-wrap: balance`).

## Not yet run

`capture.py` was rewritten for the unattended run and has never run as a
whole; nor has `simbutton.swift` pressed a button (it compiles and finds
SimulatorKit's symbols), nor the system language's change by reboot. The
captures in `captures/en/` come from the old driver: they have no `.json`
(compose falls back to `DEFAULT_PARTS`, the English boxes) and the lock
screen has iOS's own wallpaper. First, in this order:

1. Build and `setup` (below), then `capture.py run en --no-lock`: watch
   one language's app screens go through and see their `.json` written.
2. `capture.py run en`: does the helper lock the screen? Does the reboot
   keep the status bar override and the Live Activity? If the helper
   fails, the run asks for LOCK by hand: Device › Lock in Simulator.
3. `capture.py run de ar ja`, then compose them and look; then the rest.

Traps:
- The demo's times are instants seeded in the launch's `TZ`: shots in
  another `TZ` show other times. Each launch reseeds; clips are named by
  the night's day so a reseed finds them.
- iOS's notification prompt covers the sleep screen until it is
  answered once; the driver taps through the app's own tracked-night
  warning.
- `status_bar --time` takes only text such as `9:41` (an ISO date is
  refused on iOS 27), so the lock screen's date reads Sat Jan 1.
  `--operatorName ''` keeps "Carrier" out.
- The checks of the lock screen (wallpaper colour, its date against
  English, the Live Activity's dark card) and of the green battery are
  thresholds tuned on English captures only.
- The clip sheet reads "1 of 6" beside "Delete 25 sounds": the six are
  the night's rows, the 25 the sounds the open row (a snoring episode)
  groups. Not a capture fault; the clip shot hides the button anyway.
- One simulator at a time, shared with every other session: nobody else
  may build or run on it during a run.

## Once per simulator

1. `flutter build ios --simulator --debug -t tool/store/store_main.dart`
   from a worktree (about 11 minutes the first time, 2 after). The fake
   store grants Premium; no RevenueCat key is passed.
2. The simulator is `iPhone 17` on iOS 27.0 (`LOCAL.md`), never the
   iPhone Duo.
3. `SIM=<udid> python3 tool/store/capture.py setup`, with someone at
   hand: it installs fresh and adds the night wallpaper to Photos. Set it
   as the lock screen's wallpaper (Photos › Share › Use as Wallpaper);
   then, during English, allow notifications when the night starts and
   Live Activities on the lock screen. A reinstall or an erase asks
   again.

## Every run

1. `python3 tool/store/check_captions.py` after any caption changes.
2. `SIM=<udid> python3 tool/store/capture.py run` takes all 33 languages
   unattended and resumes where it stopped: a capture that passes the
   check is kept (`--retake` takes all again, `run de fr` only those).
   - The app is launched in each language with `-AppleLanguages` and
     `-AppleLocale`, reseeded for that launch's clock (about 23:10 through
     its `TZ`, the sun's place to match), and walks its screens by route
     and by its own taps on the app's strings, never by coordinates.
   - The lock screens come last: each needs the system's language, one
     reboot.
   - It ends with `check` (`build/store/capture_report.txt`): size, the
     clean status bar, no DEBUG banner, the app's language, the parts'
     boxes, the lock screen's wallpaper, language and Live Activity, and
     the suspect lines of the app's output.
3. The bug hunt: look at every raw capture of every language, all
   fifteen, not only the composed eight, and read the report's log lines.
   Look for text clipped, overlapping or left in English; wrong plurals,
   dates, times or units; a layout in ar or he not mirrored; missing or
   implausible data. Each bug is fixed in its own PR of the app before
   its shots are retaken, and the report of the run to the owner lists it.
4. `python3 tool/store/compose.py <lang>` for each language and each of
   pt-PT, es-MX, fr-CA, and look at each set's eight on a contact sheet.
   A warning says when a capture had no boxes or the lock screen lacks
   the night wallpaper.
5. `python3 tool/store/creative.py` when the header or search image
   changes.

About 2.5 minutes a language (estimated): 1.5 for the app's screens and
one for the lock screen's reboot, about 85 minutes for all 33.

## Afterwards

Shut the simulator down (`xcrun simctl shutdown <udid>`), then delete the
worktree's `build/` and its `DerivedData/Runner-*` entry.
