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
| `store/screenshots/captures/<lang>/` | Raw captures, 1206x2622 (iPhone 17), fifteen per language; each app screen with its `.json` (the app's locale, route, day and clock, the boxes of its parts); the app's output as `*.log`. On branch `store-assets`, but the logs |
| `tool/store/compose.py` | Captures + captions → `store/screenshots/<lang>/NN_<screen>.png`, 1320x2868 RGB; `--wallpaper` draws `store/screenshots/lock_wallpaper.png`, `--sheet` a set's eight side by side |
| `tool/store/captions.json` | Headline and subline per language and screen; pt-PT, es-MX and fr-CA hold only what they word differently |
| `tool/store/check_captions.py` | Two lines each; no short word alone on the last line (under 40 % of the widest line above); every glyph in the font; no Chinese character of the other script; Chinese and Thai set with the composer's breaks |
| `tool/store/creative.py` | `store/creative/header.png` (3840x1646), `search.png` (3840x2560), `subscription_yearly.png` and `subscription_monthly.png` (1024x1024) |
| `tool/store/scene.py` | The garden, phone and Puff the images share |
| `store/custom_product_pages.json` | The three custom product pages, each with its order of the eight |
| `tool/store/upload.sh` | The composed sets to App Store Connect: the version's locales, or a custom product page's |

Captions are set in Nunito; the scripts it lacks take macOS's fonts, the
ones the app falls back to on an iPhone (`compose.SYSTEM_FONT`). Headlines
and sublines are balanced (`text-wrap: balance`); Chinese breaks only
between words and Thai only at its spaces, a clause kept on one line
when it fits there.

## Where the pictures live

`store/screenshots/` (the captures, the composed sets and
`lock_wallpaper.png`, some 390 MB) is a git worktree of branch
`store-assets`, inside a checkout that ignores it. The branch holds only
the folder's content, at its root, and never merges.

- Into a checkout without them, before anything writes there (a capture
  or a compose would make a plain folder in its place):

      git fetch origin store-assets
      git worktree add store/screenshots store-assets
      git -C store/screenshots pull --ff-only

- To bring them up to date later, the `pull` alone. It refuses to
  overwrite a picture changed here and not committed.
- After a capture or a compose, look at what changed, then save it:

      git -C store/screenshots status -sb
      git -C store/screenshots add -A
      git -C store/screenshots commit -m "<what changed>"
      git -C store/screenshots push

  - The status must open with `## store-assets...origin/store-assets`.
    Any other branch there means a plain folder, where these commands
    would commit and push the app's own repo: stop.
  - ` D` is a picture a failed retake deleted (`--retake` deletes before
    it shoots), and `add -A` would delete it from the branch. Bring it
    back with `git -C store/screenshots restore <file>`, unless it is
    meant to go.
  - A push behind origin is refused: `git -C store/screenshots pull
    --rebase`, then push again. The rebase stops at a picture both
    changed and leaves origin's in the folder; `add -A` there would drop
    the one made here. To keep that one ("theirs" in a rebase is the
    commit made here):

        git -C store/screenshots checkout --theirs <file>
        git -C store/screenshots add <file>
        GIT_EDITOR=true git -C store/screenshots rebase --continue

    `git -C store/screenshots rebase --abort` goes back to before the
    pull.
- The branch's own `.gitignore` keeps out the app's `*.log`, which print
  its App Check debug token (the repo is public), and the lock frames
  `capture.py` refused.
- One checkout has the folder at a time, so no two copies drift apart.
  To take it over, find it with `git worktree list` and remove it there
  first: `git worktree remove <that checkout>/store/screenshots`, which
  refuses while a picture there is not committed (the logs go with it).
- Do the same before removing a checkout that has the folder. Git does
  not look inside it then: `git worktree remove` of the checkout deletes
  its uncommitted pictures without a word. The branch then still counts
  as used there (`prunable` in `git worktree list`) and cannot be added
  elsewhere until `git worktree prune`.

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
- The demo's nights are the same on every day: each is made from its
  place counted back from the newest (tags, scores, sounds, clips, the
  winter's daylight), never from its date or weekday, so a retake on
  another day changes only the dates and a language retaken alone
  still matches the others. The Journal is the exception: it groups the
  nights by calendar month, so its month average moves with the day
  (6 h 27 min on the 20th, 6 h 26 min on the 21st) and in a month's
  first days the frame opens on a short new month with the month
  before's header near the top. Take every language's `journal` within
  the same days, not in the first days of a month.
- The app asks for a rating over Tonight the third day it is opened on
  one install (once per version), in a dialog that leaves the route as
  it is. The driver fails a shot under that dialog; the launch after it
  no longer shows it and takes the screens that are missing.
- iOS's notification prompt covers the sleep screen until answered once,
  and Start spins meanwhile.
- `status_bar --time` takes `9:41`, and of ISO dates only the form
  `2000-01-01T09:41:00.000+0300`, which moves the hour by the year's
  offset and changes nothing on the lock screen. With `9:41` the lock
  screen's date reads Sat Jan 1.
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
  and then goes home. The lock mode goes to Night setup until it is
  there and starts its night, three tries, logging the texts on the
  screen when one fails. A discard that does not answer in a minute ends
  the launch instead, since it could still discard the next try's night;
  `capture.py` launches the app again. It discards its own night after the shot, for
  which `capture.py` unlocks first (the app does not end a night behind
  the lock).
- The driver discards a night through Sleep mode's cubit, as the app
  does. Calling the use case under an open Sleep mode leaves the cubit
  asleep: at the next resume it ends the night and keeps it (a check-in
  page, a night of minutes in the Journal).
- iOS asks about Live Activities on the lock screen at the first one
  (Allow) and once more a few nights later (Always Allow). The lock
  shot waits up to ten minutes for the answer and `check` fails a
  capture with the question on it.
- iOS's own hints on the lock screen (Swipe up to open with the home
  indicator bouncing under it, a Control Centre glyph in the corner,
  the left one in ar and he) fade in and out every few seconds, for
  minutes at the first lock after a boot. The shot and `check` share
  one test (`lock_problems`): nothing brighter than the wallpaper
  between the Live Activity and the home indicator, whatever the
  language. The shot takes the first two clean frames running; with
  none in 150 seconds it keeps no `lock.png` (the last frame is
  `lock.refused.png`) and tries again, three times in all, without a
  reboot. `lock.failed.png` is the screen when the app never got to
  its night. Neither is saved.
- A raw lock capture's clock and date can be the real ones: iOS shows
  `status_bar --time 9:41` there only where the language's time format
  reads `9:41` (not ar, ko and others with a marker), and ar_SA's own
  calendar dates it. No store frame shows them: `compose.py` puts the
  clock and date under the caption and the hills, as the picked
  drawing does, and nothing tests them. The Live Activity's times
  follow the language's own clock, as the wake frame's do.
- A night's Live Activity can be missing on the lock screen (seen on
  a loaded machine): the driver shows it again before it says `lock`,
  as the app does when it comes to the front, and the host brings the
  app to the front once and locks again when none came in 40 seconds.
- Sleep mode has a dark card where the lock screen has its Live
  Activity: a frame counts as the lock screen only with the
  wallpaper's sky on it, and a simulator that did not lock ends the
  try at once.
- iOS asking about Live Activities during `run` ends the lock screens
  after ten minutes: nobody is there to answer, and every language
  after it would wait as long.
- Every `simctl` call has a time limit. The driver writes `alive`
  every five seconds; the host gives a launch up after 90 seconds
  without it.
- Sleep mode shows the time: the launch's clock starts at 23:03 and
  the driver waits for 23:05 before it starts the night, so every
  language reads 11:05 PM in its own format; `check` refuses another
  minute (`clock` in `sleep.json`) and the next run takes that screen
  alone, on a clock started at 23:04. The driver fails the shot when
  five seconds of the minute or fewer are left, the capture coming a
  moment after the minute is written down.
- The cards above Insights' Factors differ in height with the
  language: the driver puts the Factors card as high as the list
  goes, then lower until the list's top edge cuts no text while the
  card stays whole. In de, el and ms the list ends before such a place
  and a line of the sleep-debt card stays cut at the top; `compose.py`
  slides that part under the caption and the top hills reach down over
  that line.
- A caption of three lines moves its scene down by the extra line.
  `compose.py` then moves the phone a little, or brings in the bottom
  hills, so that the frame's edge and the hills cut no line of the
  screen, the tab bar shows whole or not at all, and no line passes
  behind Puff on the bottom hills where a place allows it. Lines are
  found as ink, so a faint one (grey on a card) counts only where it
  stands out; the frame's edge keeps 3 px from each.
- Each app capture's `.json` carries the route the screen was on, the
  one its shot wanted and the app's day: `check` refuses onboarding or
  the paywall under a screen's name, and a screen of another day than
  the language's others (the app's day turns at 09:03 UTC, 09:04 for
  a launch of Sleep mode alone), which the next run takes again. A
  capture whose `.json` lacks any of them fails.
- A night the driver discarded can come back at a later launch as a
  kept night of a few minutes, on top of the Journal: each run deletes
  the nights that are not the demo's.
- The simulator's capture shows the Dynamic Island only while iOS
  animates it (some screens of a run, not the same ones each time);
  `compose.py` draws its own over every screen.
- The clip sheet reads "1 of 6" beside "Delete 25 sounds": the six are
  the night's rows, the 25 the sounds the open row (a snoring episode)
  groups. The clip shot hides the button.
- The lock screen's wallpaper colour, its date against English and
  the green battery are thresholds tuned on English captures; the
  hints' test and the Live Activity's dark card hold in all 33.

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
   `run en --lock-only --retake`). A
   reinstall or an erase asks again.

## Every run

1. `python3 tool/store/check_captions.py` after any caption change.
2. `SIM=<udid> python3 tool/store/capture.py run` takes all 33 languages
   unattended (two minutes a language for the app's screens, 66
   minutes for the 33, measured; some three minutes for a lock screen,
   near three hours in all, not measured since the lock shot lost its
   wait for the minute) and resumes
   where it stopped: a capture that passes the check is kept (`--retake`
   takes all again, `run de fr` only those). One language's failure
   does not end the run, which puts the simulator in English when it
   starts and again after the lock screens (exit 1 when that failed)
   and ends with the report; the last line names the languages
   that need work, and running the same command again takes only what
   they lack.
   `run ja --lock-only --retake` takes ja's lock screen alone again
   (`check ja --lock-only` checks only it).
   - The app is launched in each language with `-AppleLanguages` and
     `-AppleLocale`, reseeded for that launch's clock (23:03 through
     its `TZ`, the sun's place to match), and walks its screens by route
     and by its own taps on the app's strings, never by coordinates.
   - The lock screens come last: each needs the system's language, one
     reboot.
   - It ends with `check` (`build/store/capture_report.txt`): size, the
     clean status bar, no DEBUG ribbon, the app's language, the parts'
     boxes, each screen's route and day, the lock screen's wallpaper,
     language and Live Activity, and the suspect lines of the
     app's output (of this run: a language's old logs go when it
     launches). Without `lock_wallpaper.png` or `en/lock.png` the
     wallpaper or the language of the lock screens cannot be tested:
     `check` says so and fails.
3. The bug hunt, the owner's wish: look at every raw capture of every
   language, all fifteen, not only the eight composed, and read the
   report's log lines. Look for text clipped, overlapping or left in
   English; wrong plurals, dates, times or units; a layout in ar or he not
   mirrored; missing or implausible data. A bug found:
   - is fixed in its own PR to `main` from its own worktree, with its
     test, merged before anything else;
   - `main` is merged into `store-shots`, the driver build is made again
     and the languages it touched are retaken (`--retake` with them);
   - a new build of `main` replaces the build on version 1.0.0 (the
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
   the night wallpaper (neither may stay), when no place keeps every
   line of a screen whole, and when a line passes behind Puff.
5. Commit the captures and the composed sets to `store-assets` and push
   it (Where the pictures live). Mark the PR of `store-shots` ready,
   with its description true, so the tools and this procedure merge;
   no picture is in it.

## Upload, from `main` once merged

In the checkout of `main`, first bring the pictures up to date:
`git -C store/screenshots pull --ff-only`, or take the folder over from
the checkout that composed them (Where the pictures live). `upload.sh`
refuses a folder that is not the worktree of `store-assets`, has changes
or is not level with origin.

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
- The three custom product pages, once the owner approves their
  screenshots, take the same eight per locale in the
  order of their `screenshots` in `store/custom_product_pages.json`:

      for p in "Snoring" "Sleep sounds and white noise" "Smart alarm"; do
        APP_ID=<app id> tool/store/upload.sh --page "$p" all
      done

  (`--dry-run` first, as above). Then each page is submitted; its
  keywords wait for a live version.
- Then the Sending 1.0.0 to App Review item of `SPEC.md` goes on.

## Ask the owner

Each as a question with options, when it comes up (the forge's rules on
working with the user):
- Before an upload to the version: the contact sheets of every set that
  changed, and the captions whose meaning moved to fit.
- Before the custom product pages' upload: their screenshots, of which the
  owner has approved none yet.
- Google Play takes screenshots no longer than twice their width:
  1320x2868 is too tall for it. A Play set (a shorter phone crop or a
  9:16 composition) and its feature graphic are not drawn yet.

## Afterwards

Clear the status bar (`xcrun simctl status_bar <udid> clear`; every run
sets it again), shut the simulator down (`xcrun simctl shutdown <udid>`),
then delete the worktree's `build/` and its `DerivedData/Runner-*` entry.
Before removing the worktree itself, run `git worktree remove
store/screenshots` in it: removing it with the folder inside deletes
uncommitted pictures silently.
