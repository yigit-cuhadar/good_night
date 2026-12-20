# Store screenshots

From a capture on the simulator to the screenshots on App Store Connect's
version 1.0.0, in all 33 app languages. Read it whole before starting;
nothing here depends on an earlier session.

## The owner's picks

All in `design/decisions.md`, each drawn on its canvas:

| Pick | Canvas | Made by |
|---|---|---|
| Screenshots: direction C, order 1 (report, wake, clip, sounds, insights, factors, lock, journal); the lock screen on a night wallpaper; the clip shot without its red delete button | `design/canvas/store-screenshots.html` | `compose.py` |
| Product page header H1 and search image S2, text-free, one set for every language | `design/canvas/store-creative.html` | `creative.py header search` |
| Subscription images: A without Puff, a full moon (yearly), a half moon (monthly); already uploaded | `design/canvas/subscription-images.html` | `creative.py subscription` |

No DEBUG ribbon in any image: `store_main.dart` sets
`debugAllowBannerOverride` off and `capture.py check` fails a capture
with the ribbon.

## Languages

Screenshots in all 33 app languages (`spec/languages.md`). The es-MX,
fr-CA and pt-PT listings get their own eight, composed from their
language's captures with their own captions where `captions.json` words
them differently; en-GB, en-AU and en-CA take the English eight. The 11
store-only locales (bn-BD, gu-IN, kn-IN, ml-IN, mr-IN, or-IN, pa-IN, sl-SI,
ta-IN, te-IN, ur-PK) get their own text and the English eight.

## Files

| Path | Holds |
|---|---|
| `tool/store/store_main.dart` | The app with a driver, ordered by the `run.json` that `capture.py` leaves: `run` reseeds the demo for the launch's clock and walks the screens, `lock` starts a night for the lock screen. Debug builds only |
| `tool/store/demo_nights.dart` | The demo: 33 nights over five weeks to last night, scores climbing from the 50s to the 90s, phone stages (no REM), four watch nights with REM and vitals, snoring, coughs and talking with clips on the last ten, the tags the factors compare, moods; a 7 h goal |
| `tool/store/clips.py` | The seven base clips the seed copies per sound (synthesized; `say` for the talking) |
| `tool/store/capture.py` | `setup` once, `run` for every language, `check` |
| `tool/store/simtool.m` | Run inside the simulator by `capture.py`: locks the screen and writes the lock screen's wallpaper (private SpringBoard calls; their entitlements are in `simtool.entitlements`) |
| `store/screenshots/captures/<lang>/` | Raw captures, 1206x2622 (iPhone 17), fifteen per language; each app screen with its `.json` (the app's locale, the boxes of its parts); the app's output as `*.log` |
| `tool/store/compose.py` | Captures + captions → `store/screenshots/<lang>/NN_<screen>.png`, 1320x2868 RGB; `--wallpaper` draws `store/screenshots/lock_wallpaper.png`, `--sheet` a set's eight side by side |
| `tool/store/captions.json` | Headline and subline per language and screen; pt-PT, es-MX and fr-CA hold only what they word differently |
| `tool/store/check_captions.py` | Two lines each, no word alone on a second line, every glyph in the font, no Chinese character of the other script |
| `tool/store/creative.py` | `store/creative/header.png` (3840x1646), `search.png` (3840x2560), `subscription_yearly.png` and `subscription_monthly.png` (1024x1024) |
| `tool/store/scene.py` | The garden, phone and Puff the images share |
| `store/custom_product_pages.json` | The three custom product pages, each with its order of the eight |
| `tool/store/upload.sh` | The composed sets to App Store Connect: the version's locales, or a custom product page's |

Captions are set in Nunito; the scripts it lacks take macOS's fonts, the
ones the app falls back to on an iPhone (`compose.SYSTEM_FONT`). Headlines
and sublines are balanced (`text-wrap: balance`).

## Not yet run

Run on `main` of 2026-12-20 (named mixes, the night sounds sheet, the
sounds Live Activity, the trial step): `capture.py run en` takes
English's fifteen with nobody at hand once setup's two prompts are
answered (the fourteen app screens in two minutes, the lock screen with
its two reboots in two more), and `check en` passes. Not yet run: any
other language, so neither the system language's change for the lock
screen nor its date in another language. The fifteen in `captures/en/`
are not committed yet.

Next: `capture.py run de ar ja`; compose them and look; then all.

## Traps

- One simulator at a time on this machine, shared with every session
  (the forge's machine limits): no other build or simulator run during a
  capture, and never the iPhone Duo.
- The driver is a guest with Premium from the fake store, onboarding
  marked done. Main sends a guest without a known entitlement to
  onboarding's steps: if a capture shows onboarding or the paywall, the
  fake store's entitlement came late.
- The demo's times are instants seeded in the launch's `TZ`; each launch
  reseeds, and the clips are named by the night's day so a reseed finds
  them.
- iOS's notification prompt covers the sleep screen until answered once,
  and Start spins meanwhile.
- `status_bar --time` takes only text such as `9:41` (an ISO date is
  refused on iOS 27), so the lock screen's date reads Sat Jan 1.
  `--operatorName ''` keeps "Carrier" out.
- Dart's output reaches neither stdout nor stderr on iOS, and the app
  hands the framework's errors to Crashlytics: the driver writes its own
  lines, exceptions and overflows to `run-N.app.log`, which `check`
  reads beside `run-N.log`. What the app logs through `Log` (`guard`'s
  failures) is in neither.
- The fake store keeps its subscription and the app the theme picked
  last over a relaunch: the driver buys only when not entitled, picks
  Night garden before Night setup and takes Rainy cabin before Night
  garden, so its chip reads downloaded in every language.
- Photos' Use as Wallpaper opens an empty sheet on this simulator and
  Settings has no Wallpaper page. `simtool wallpaper` writes the image
  as the legacy wallpaper, and iOS makes a poster of it when it boots
  without its poster store (`PRBPosterExtensionDataStore`), which setup
  deletes. `simctl` has no lock button: `simtool lock` asks SpringBoard.
  A helper spawned in the simulator gets its entitlements from its
  `__TEXT,__entitlements` section; one signed with them is refused.
- After a reboot the app stays on its splash for some twenty seconds
  and then goes home, or to `/sleep`: a night the run's sleep shot
  discarded can be running again after the reboot. The lock mode
  discards and goes to Night setup until it is there, and discards its
  own night after the shot, for which `capture.py` unlocks first (the
  app does not end a night behind the lock).
- iOS asks about Live Activities on the lock screen at the first one
  (Allow) and once more a few nights later (Always Allow). The lock
  shot waits up to ten minutes for the answer and `check` fails a
  capture with the question on it, or with iOS's own hints (Swipe up
  to open, a Control Centre glyph), which come and go: the shot waits
  for a moment without them.
- A night the driver discarded can come back at a later launch as a
  kept night of a few minutes, on top of the Journal: each run deletes
  the nights that are not the demo's.
- The simulator's capture shows the Dynamic Island only while iOS
  animates it (some screens of a run, not the same ones each time);
  `compose.py` draws its own over every screen.
- The clip sheet reads "1 of 6" beside "Delete 25 sounds": the six are
  the night's rows, the 25 the sounds the open row (a snoring episode)
  groups. The clip shot hides the button.
- The checks of the lock screen (wallpaper colour, its date against
  English, the Live Activity's dark card) and of the green battery are
  thresholds tuned on English captures only.

## Once per simulator

1. In a worktree of branch `store-shots` (`apps/good_night_store-shots`),
   merged with `main` first:
   `flutter build ios --simulator --debug -t tool/store/store_main.dart`
   (about 11 minutes the first time, 2 after). The fake store grants
   Premium; no RevenueCat key is passed.
2. The simulator is `iPhone 17` on iOS 27.0 (`LOCAL.md`).
3. `SIM=<udid> python3 tool/store/capture.py setup`, with someone at
   hand (`--no-lock` leaves the lock screen out): it installs fresh and
   puts the night wallpaper on the lock screen, replacing the
   simulator's own wallpapers. Then, during English, allow notifications
   when the night starts and Live Activities on the lock screen (the
   lock shot waits for the answer; iOS asks a second time a few lock
   shots later, so take English's lock screen until it no longer does:
   `rm store/screenshots/captures/en/lock.png`, then `run en`). A
   reinstall or an erase asks again.

## Every run

1. `python3 tool/store/check_captions.py` after any caption change.
2. `SIM=<udid> python3 tool/store/capture.py run` takes all 33 languages
   unattended (about 2.5 minutes each, 85 in all, estimated) and resumes
   where it stopped: a capture that passes the check is kept (`--retake`
   takes all again, `run de fr` only those).
   - The app is launched in each language with `-AppleLanguages` and
     `-AppleLocale`, reseeded for that launch's clock (about 23:10 through
     its `TZ`, the sun's place to match), and walks its screens by route
     and by its own taps on the app's strings, never by coordinates.
   - The lock screens come last: each needs the system's language, one
     reboot.
   - It ends with `check` (`build/store/capture_report.txt`): size, the
     clean status bar, no DEBUG ribbon, the app's language, the parts'
     boxes, the lock screen's wallpaper, language and Live Activity, and
     the suspect lines of the app's output.
3. The bug hunt, the owner's wish: look at every raw capture of every
   language, all fifteen, not only the eight composed, and read the
   report's log lines. Look for text clipped, overlapping or left in
   English; wrong plurals, dates, times or units; a layout in ar or he not
   mirrored; missing or implausible data. A bug found:
   - is fixed in its own PR to `main` from its own worktree, with its
     test, merged before anything else;
   - `main` is merged into `store-shots`, the driver build is made again
     and the languages it touched are retaken (`--retake` with them);
   - a new build of `main` replaces build 178 on version 1.0.0 (the
     forge's `tools/ios_upload.sh`, GoodNight's own RevenueCat key,
     `spec/release.md`), and `SPEC.md`'s TestFlight line follows;
   - the report of the run to the owner lists it. Something odd but not
     a bug goes under `SPEC.md` › Seen while capturing, not looked into.
4. Compose every set, then look at each one's eight side by side
   (`compose.py --sheet` writes `build/store/sheets/<set>.png`):

       sets="en ar ca cs da de el es fi fr he hi hr hu id it ja ko ms nb nl pl pt ro ru sk sv th tr uk vi zh-Hans zh-Hant es-MX fr-CA pt-PT"
       for s in $sets; do python3 tool/store/compose.py $s; done
       python3 tool/store/compose.py --sheet $sets

   A warning says when a capture had no boxes or the lock screen lacks
   the night wallpaper; neither may stay.
5. Commit the captures and the composed sets on `store-shots`; mark its
   PR ready, with its description true, so it merges.

## Upload, from `main` once merged

`tool/store/upload.sh` sends every set to each App Store locale that
shows it, with the forge's `tools/asc_screenshots.py`, retrying a dropped
connection; each locale's iPhone set (6.9-inch, `APP_IPHONE_67`) is
replaced in order. en goes to en-US, en-GB, en-AU, en-CA and the 11
store-only locales; ar, de, es, fr, nl and pt to ar-SA, de-DE, es-ES,
fr-FR, nl-NL and pt-BR; nb to no; es-MX, fr-CA, pt-PT and the 25 others
to their own code: 50 locales. The app id is in `LOCAL.md`. Look first,
then upload:

    APP_ID=<app id> tool/store/upload.sh --dry-run all
    APP_ID=<app id> tool/store/upload.sh all

Then:
- The header and search image (`store/creative/`) are uploaded (website,
  2026-12-17) to the Asset Library and set on version 1.0.0's product page
  in English (U.S.) (every other locale uses it), Prepare for Submission; they go to App Review with
  1.0.0. A changed image goes in again on the website, the same way.
- The three custom product pages take the same eight per locale in the
  order of their `screenshots` in `store/custom_product_pages.json`:

      for p in "Snoring" "Sleep sounds and white noise" "Smart alarm"; do
        APP_ID=<app id> tool/store/upload.sh --page "$p" all
      done

  (`--dry-run` first, as above). Then each page is submitted; its
  keywords wait for a live version.
- Then the Sending 1.0.0 to App Review item of `SPEC.md` goes on from
  its step 2.

## Ask the owner

Each as a question with options, when it comes up (the forge's rules on
working with the user):
- Before the upload: the contact sheets of every set, and the captions
  whose meaning moved to fit (the lock shot in ca, cs, el, hr, ru, sk, tr
  and uk says the alarm is always in view; el report, fi journal and
  insights, id clip).
- Google Play takes screenshots no longer than twice their width:
  1320x2868 is too tall for it. A Play set (a shorter phone crop or a
  9:16 composition) and its feature graphic are not drawn yet.

## Afterwards

Shut the simulator down (`xcrun simctl shutdown <udid>`), then delete the
worktree's `build/` and its `DerivedData/Runner-*` entry.
