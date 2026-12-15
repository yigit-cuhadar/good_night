# Design system


- Feature 2's canvas drew three directions, each with its mascot, on
  Tonight in the evening and in the morning, on Night report and on one
  onboarding step. The owner picked Night Garden with Puff; it becomes the
  studio and the theme.
- The app icon (the App icon row of `design/decisions.md`) has one
  source, `design/app_icon.svg`. iOS takes PNGs rendered from it,
  without alpha as the App Store requires; Android takes the same
  geometry as an adaptive icon of vectors (sky, crescent, and the
  crescent alone as the monochrome layer of themed icons), so it has no
  PNGs. Android 12 and later draw their own splash: that icon on
  `night_ground`.
- The mascot is one widget driven by a named state and blends between
  states: idle, sleepy, asleep, waking, happy, concerned, celebrating.
  Screens pass the state; none draws the mascot itself.
- The living scene takes the time of day, and on Tonight last night's
  score, and moves between dusk, night, dawn and day.
- Every scene under a top bar has a soft dark fade along its top (TB C,
  `TopBarFade`): the deep ground at 75% fading to nothing 28 px below
  the bar's buttons, sized from the safe area, so Back, Settings and
  the music button read over the sun or moon. It sits in `SceneHeader`
  and on every onboarding step, above the scene and under the page.
- Base components come before any screen: buttons, cards, sheets, the tab
  bar, text styles, the score ring, the stage chart, pickers for time and
  duration. Each has its studio card and Widgetbook use cases. The studio
  draws 28 of them and four screens built from them (Tonight evening and
  morning, Night report, one onboarding step).
- Feature 3 replaces the template's Home and Settings with Tonight and
  Settings in the app's components, and the app's Widgetbook drops
  `forge_ui`. Feature 16 rebuilds the link sheet, email sign-up and its
  verification, signing in to an existing account (SI3 A), feedback and
  account deletion on the packages' cubits, so no forge screen is left.
  The app keeps `forge_ui` only for `KeyboardDismissal`, which draws
  nothing.
- Until feature 7, Tonight shows the scene and Puff for the time of day
  over an empty state, and Journal, Insights and Sounds show their empty
  states (studio › Kabuk).
- The sky and Puff keep separate clocks (`design/decisions.md`, Sky).
  The sky follows the real sun of the day: dusk from half an hour before
  sunset, night from civil dusk, first light from an hour before waking
  or civil dawn (whichever is earlier), dawn from sunrise, day an hour
  later; without a sun (no place, polar day or night) it falls back to
  the targets: dusk from 13 hours before waking (18:00 for a 07:00
  wake; D2b A) to bed, night until an hour before
  waking, dawn for four hours (one before waking to three after). In
  Sleep mode the sky is night until first light or the real sunrise,
  even if the night starts before sunset. Puff follows the targets only: idle
  until an hour before bed (its evening, too, starts 13 hours before
  waking), sleepy until an hour before waking, waking
  for three hours after.
- One painter draws the moon and the sun in every scene (Tonight, Sleep
  mode and the ring, check-in, the report and its replay). The moon is
  the night's real phase from `forge_sun`, never thinner than 12% lit, so
  a crescent shows at new moon; the replay shows the replayed night's.
  It crosses an arc from the target bed time (`spec/alarm.md`) to
  the next wake target, in
  Sleep mode to the alarm; before bed it waits low on the left.
- The place is the one feature 22 finds (`spec/sun-times.md`): an
  approximate fix while location is allowed, else the time zone's main
  city (`forge_sun`'s `zonePlace`); a zone it cannot place has no sun
  and its moon is lit as seen from the north, as is a scene given no
  moon. The wake target is followed through
  `WatchSleepTargets`, the defaults until onboarding stores the sleeper's
  own (feature 14); the scenes' bed is the target bed time, from
  `WatchTargetBedTime`.
