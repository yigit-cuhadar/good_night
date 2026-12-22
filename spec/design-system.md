# Design system

The components are in `lib/core/` and catalogued in `widgetbook/`; picks are in
`design/decisions.md`. This file holds what neither shows.

## Components

- No screen uses `forge_ui` widgets; the app imports it only for
  `KeyboardDismissal`, which draws nothing.
- The app icon has one source, `design/app_icon.svg`. iOS takes PNGs rendered
  from it without alpha, as the App Store requires. Android takes the same
  geometry as an adaptive icon of vectors, the crescent alone being the
  monochrome layer, so it has no PNGs; Android draws its own splash from that
  icon on `night_ground`.
- Puff is one widget driven by a named state (`PuffState`). Screens pass the
  state; none draws the mascot itself.
- A keyboard moves only the page, sheet or dialog whose field it is for
  (`OwnKeyboard`). Pages get this from the theme's page transitions, the rest
  from `presentGnSheet` and `presentGnDialog`, so a route raised another way
  has to bring its own.
- `presentGnSheet` opens on the nearest navigator: raised inside a tab, a sheet
  leaves the tab bar in sight and usable, but a keyboard for it would shrink
  the tab behind. So a tab asks for text in a dialog, which opens over
  everything, or on a page of its own.
- Every scene under a top bar, and every onboarding step, has `TopBarFade`, so
  that Back, Settings and the music button read over the sun or moon.
- A page's bottom controls sit in `GnBottomControls` (`BottomActions` and
  `AskPanel` have it), or a snackbar covers them.
- A snackbar with an action leaves with the widget that raised it, but for a
  removal's: its Undo works from the next page, so it may not need the page's
  open cubit. While a screen reader is on, one with an action stays until
  used, dismissed or, past its four seconds, followed by another.

## Sky and Puff

- They keep separate clocks: the sky follows the day's real sun, Puff the
  user's targets. The rules are `sunPhaseAt` and `scenePhaseAt`
  (`lib/core/scene/scene_phase.dart`) and `puffAt`
  (`lib/features/tonight/presentation/tonight_moment.dart`).
- Without a sun (no place, polar day or night) the sky falls back to the
  targets. In Sleep mode it is night until first light or the real sunrise,
  even if the night starts before sunset.
- Where the place comes from is in `spec/sun-times.md`. A zone without a place
  has no sun, and its moon is lit as seen from the north, as is a scene given
  no moon.
- The target bed is the computed one (`WatchTargetBedTime`, `spec/alarm.md`);
  both it and the wake are the defaults until onboarding stores the user's.

## The moon

- One painter draws the moon and the sun in every scene. The moon is the
  night's real phase from `forge_sun`, never thinner than 12 % lit, so that a
  crescent shows at new moon; a replay shows the replayed night's.
- It crosses its arc from the target bed time to the wake target, in Sleep
  mode to the alarm, and waits low on the left before bed.
