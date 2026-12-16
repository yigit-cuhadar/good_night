# Store screenshots

Simulator captures of GoodNight with demo nights, per language, for the
App Store and Google Play screenshots. The directions and the order are
drawn in `design/canvas/store-screenshots.html`; composing the finished
1320x2868 screenshots waits on the owner's pick.

| Path | Holds |
|---|---|
| `tool/store/store_main.dart` | The app with a driver, ordered by the `run.json` that `capture.py` leaves: `seed` fills a fresh install (fake-store Premium, onboarding done, the demo), `shots` opens each screen and waits while it is taken. Debug builds only; no DEBUG banner. |
| `tool/store/demo_nights.dart` | The demo: 33 nights over five weeks to last night, scores climbing from the 50s to the 90s, phone stages (no REM), four watch nights with REM and vitals, snoring, coughs and talking with clips on the last ten, tags the factors compare, moods; a 7 h 30 min goal |
| `tool/store/clips.py` | The seven base clips the seed copies per sound (synthesized; `say` for the talking) |
| `tool/store/capture.py` | One language: simulator language, reboot, clean status bar, fresh install, seed, every screen |
| `store/screenshots/captures/<lang>/` | The captures, 1206x2622 (iPhone 17) |

## Once

1. `flutter build ios --simulator --debug -t tool/store/store_main.dart`
   from a worktree (about 15 minutes the first time). The fake store
   grants Premium; no RevenueCat key is passed.
2. The simulator is `iPhone 17` on iOS 27.0 (`LOCAL.md`), never the
   iPhone Duo; nothing else runs on it meanwhile.

## Per language

1. `SIM=<udid> python3 tool/store/capture.py <lang> <locale>` (`en en_US`,
   `de de_DE`, `ja ja_JP`, … the locales of `spec/languages.md`). It
   prints each screen as it lands: `tonight`, `report`, `report_lower`,
   `report_tags`, `night_sounds`, `clip`, `setup`, `sounds`,
   `sounds_rain`, `insights_week`, `insights_month`, `factors`,
   `journal`, `sleep`.
   - The app's clock is set to about 23:10 through its own `TZ`, with
     the place for the nights' sun at a matching longitude, so the
     evening scenes, the nights' times and Sleep mode's clock agree in
     every language whenever it runs. iOS's own status bar and lock
     screen keep the override: 9:41, with the date "Sat Jan 1".
   - Each screen is reached by a route or by the driver's own taps and
     scrolls (texts from the app's strings, widgets by type), never by
     coordinates, so longer languages need nothing else.
   - `sleep` starts a night. iOS asks once per install to send
     notifications: tap Allow (the simulator tool, or by hand); the
     driver waits up to two minutes for Sleep mode.
   - `<lang> <locale> clip,factors` retakes those screens on the
     installed app without a reset; `sleep` needs a fresh install.
2. `lock`: with the night running, press the simulator's LOCK button.
   The first time iOS asks on the lock screen to allow Live Activities:
   Allow. Then `xcrun simctl io <udid> screenshot
   store/screenshots/captures/<lang>/lock.png`.
3. Look at every capture on a contact sheet: no dialog, tip or snackbar,
   nothing clipped, the language right.

About twelve minutes a language (a reboot, a two-minute seed, three
minutes of screens, three taps), nearly all of it waiting: run them one
after another.

## Afterwards

Shut the simulator down (`xcrun simctl shutdown <udid>`), then delete the
worktree's `build/` and its `DerivedData/Runner-*` entry.
