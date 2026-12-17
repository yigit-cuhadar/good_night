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
ta-IN, te-IN, ur-PK) get text only: the App Store shows them en-US's
screenshots.

## Files

| Path | Holds |
|---|---|
| `tool/store/store_main.dart` | The app with a driver, ordered by the `run.json` that `capture.py` leaves: `run` reseeds the demo for the launch's clock and walks the screens, `lock` starts a night for the lock screen. Debug builds only |
| `tool/store/demo_nights.dart` | The demo: 33 nights over five weeks to last night, scores climbing from the 50s to the 90s, phone stages (no REM), four watch nights with REM and vitals, snoring, coughs and talking with clips on the last ten, the tags the factors compare, moods; a 7 h goal |
| `tool/store/clips.py` | The seven base clips the seed copies per sound (synthesized; `say` for the talking) |
| `tool/store/capture.py` | `setup` once, `run` for every language, `check` |
| `tool/store/simbutton.swift` | The simulator's lock and home buttons for `capture.py` (Xcode's private SimulatorKit) |
| `store/screenshots/captures/<lang>/` | Raw captures, 1206x2622 (iPhone 17), fifteen per language; each app screen with its `.json` (the app's locale, the boxes of its parts); the app's output as `*.log` |
| `tool/store/compose.py` | Captures + captions → `store/screenshots/<lang>/NN_<screen>.png`, 1320x2868 RGB; `--wallpaper` draws `store/screenshots/lock_wallpaper.png` |
| `tool/store/captions.json` | Headline and subline per language and screen; pt-PT, es-MX and fr-CA hold only what they word differently |
| `tool/store/check_captions.py` | Two lines each, no word alone on a second line, every glyph in the font, no Chinese character of the other script |
| `tool/store/creative.py` | `store/creative/header.png` (3840x1646), `search.png` (3840x2560), `subscription_yearly.png` and `subscription_monthly.png` (1024x1024) |
| `tool/store/scene.py` | The garden, phone and Puff the images share |
| `store/custom_product_pages.json` | The three custom product pages and the shots each leads with |

Captions are set in Nunito; the scripts it lacks take macOS's fonts, the
ones the app falls back to on an iPhone (`compose.SYSTEM_FONT`). Headlines
and sublines are balanced (`text-wrap: balance`).

## Not yet run

`capture.py` was rewritten for the unattended run and has never run as a
whole; nor has `simbutton.swift` pressed a button (it compiles and finds
SimulatorKit's symbols), nor the system language's change by reboot. The
captures in `captures/en/` come from the old driver: they have no `.json`
(compose falls back to `DEFAULT_PARTS`, the English boxes) and their lock
screen has iOS's own wallpaper. So, first, in this order:

1. Build and `setup` (Once per simulator), then
   `capture.py run en --no-lock`: watch one language's screens go through
   and their `.json` and `run-1.log` appear.
2. `capture.py run en`: does the helper lock the screen? Does the reboot
   keep the status bar override and the Live Activity? If the helper
   fails, the run asks for LOCK by hand (Simulator › Device › Lock).
3. `capture.py run de ar ja`; compose them and look; then all.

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
- Every launch logs "guard: TimeoutException after 0:00:20" (already in
  `SPEC.md` › Seen while capturing, not looked into): not a new bug.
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
   hand: it installs fresh and adds the night wallpaper to Photos. Set it
   as the lock screen's wallpaper (Photos › Share › Use as Wallpaper);
   then, during English, allow notifications when the night starts and
   Live Activities on the lock screen. A reinstall or an erase asks
   again.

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
4. Compose every set and look at each one's eight on a contact sheet:
   `for l in en ar ca cs da de el es fi fr he hi hr hu id it ja ko ms nb nl pl pt ro ru sk sv th tr uk vi zh-Hans zh-Hant pt-PT es-MX fr-CA; do python3 tool/store/compose.py $l; done`.
   A warning says when a capture had no boxes or the lock screen lacks
   the night wallpaper; neither may stay.
5. Commit the captures and the composed sets on `store-shots`; mark its
   PR ready, with its description true, so it merges.

## Upload, from `main` once merged

From the forge's root, for each set, to App Store Connect's editable
version (1.0.0); the eight replace that locale's iPhone set in order:

    tools/asc_screenshots.py <app id> APP_IPHONE_67 <locale> apps/good_night/store/screenshots/<set>/*.png

The app id is App Store Connect's (`GET /v1/apps?filter[bundleId]=com.goodnightsleep.app`;
note it in `LOCAL.md`). If the API refuses 1320x2868 for that display
type, take the 6.9-inch type it names. Sets and locales:

| Set | Locales |
|---|---|
| `en` | en-US, en-GB, en-AU, en-CA |
| `ar`, `de`, `es`, `fr`, `nl`, `pt` | ar-SA, de-DE, es-ES, fr-FR, nl-NL, pt-BR |
| `nb` | no |
| `es-MX`, `fr-CA`, `pt-PT` | the same |
| the other 24 | their own code (ca, cs, da, el, fi, he, hi, hr, hu, id, it, ja, ko, ms, pl, ro, ru, sk, sv, th, tr, uk, vi, zh-Hans, zh-Hant) |

Then:
- The header and search image (`store/creative/`) go in as their own
  submission (`SPEC.md` › App Store Connect, what is left). No tool
  uploads them yet: if the App Store Connect API takes them, the upload
  goes into the forge's `tools/` first; else the owner does it on the
  website.
- The three custom product pages (`store/custom_product_pages.json`)
  take the same eight per locale, led by their own shots, then the rest
  in order 1: Snoring 01, 03, then 02, 04-08; Sleep sounds 04, then 01-03,
  05-08; Smart alarm 02, 07, 01, then 03-06, 08. `asc_screenshots.py`
  uploads only to the version: a custom page needs it extended (its
  localizations' screenshot sets) in a forge PR.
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
