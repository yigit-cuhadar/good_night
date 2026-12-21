# Live Activity

Tonight's alarm, and the sounds playing, on the lock screen and in the
Dynamic Island, iOS only, on `forge_live_activity`. Code:
`lib/features/night_activity/`, `lib/features/sounds_activity/` and the
widget extension `ios/NightActivity/`.

- Two activities, ids `night` and `sounds`, shown side by side and never
  merged. One `ActivityConfiguration` draws both, picking the views by id;
  an id renamed in Dart is renamed in `ForgeLiveActivityAttributes.swift`.

## When it shows

- Only a night with the alarm on has one (the owner's choice). Sleep mode
  keeps it (`NightLockScreenCubit`): it appears with the night's first alarm
  status, follows the alarm and goes when the night ends or is discarded or
  the alarm has stopped.
- At launch one left from a night that no longer runs is removed.
- Each return to the front shows it again, so one swiped away or ended by iOS
  comes back. A failed call is logged once and not retried until then.

## What it shows

- The night, the snooze with its countdown, or the ringing alarm with Snooze
  and Stop; Stop alone once Sleep mode offers no snooze.
- Nothing can update it while the app does not run, so its stale date is the
  alarm time, or a snooze's end: past it, it draws Good morning by itself.
  Countdowns are the system's (`Text(timerInterval:)`), never updates.
- Every word comes from the app in its language, inside the JSON; the
  extension holds none. A key renamed in `ios_night_lock_screen.dart` is
  renamed in `NightActivityContent.swift` too.
- It is laid out in the direction of that language (`rtl` in the JSON), not
  the phone's: the extension declares no localizations, so iOS runs it left
  to right, and the app may run in a language picked in Settings.
- It draws in SF Rounded, not Nunito: the app's Nunito files share one
  PostScript name.

## Snooze and Stop

- They are `LiveActivityIntent`s compiled into both targets and run in the
  app's process. Snooze does not open the app; Stop does, unlocking. The
  Runner shows the outcome at once, then Sleep mode's own snooze and stop
  apply it, so each does what the notification's button does
  (`spec/alarm.md`), which stays beside it.
- A press counts only on the ring it was made on: the alarm rings now and this
  ring began before the press. Presses older than a minute are dropped
  (`IosNightLockScreen.pressMaxAge`), as the app runs while the alarm rings
  and an older one was kept from an app that had ended. A dropped press shows
  the true state again.

## Opening the app

- A tap opens `goodnight://night`, taken by `forge_live_activity`; during a
  night the app is on Sleep mode.
- `FlutterDeepLinkingEnabled` is false: it stops a URL no plugin took from
  reaching the router, and changes nothing for Google sign-in, whose plugin
  takes its own first.

## iOS's limits

- An activity lives 8 hours, then up to 4 more on the lock screen, ended. None
  starts from the background, so past 8 hours a night's activity is gone until
  the app comes to the front.
- There are no push updates (`pushType: nil`): the app updates it while it
  runs, which it does all night for the capture.

## Sounds

- `SoundsLockScreenCubit` follows the one player for the app's run, on iOS
  only, wherever sounds were played but the music bed (onboarding's and the
  paywall's, told by `MusicBedPlaying`). Kept through the timer's fade, gone
  once stopped. No stale date: the app runs while sounds play. Presses are
  applied one after another, so Stop after Play stops what Play started.
- The player has no pause: Pause stops the sounds and keeps the activity,
  paused, with the time the timer had left; Play plays the mix the app
  keeps now (the Sounds page's, changed meanwhile or not) for that time.
  Meanwhile the Sounds page shows them stopped. A paused card stays until
  Stop on it, until sounds play again (on it or in the app, which it then
  shows), or until iOS ends it.
- The buttons are `AudioPlaybackIntent`s too, so Play may start audio from
  the background. Stop ends the activity in the Runner at once, then Dart
  stops the sounds. An app ended while paused gets no Flutter for a press:
  Play does nothing, and the next launch removes the activity.
- The title follows the Sounds page's rule (`mixTitle`). The mix playing is
  a named mix only once it equals one as saved (`nameSoundMix`, in memory
  from the named mixes' stream; the one kept as picked, read then, among
  several alike), so a pinch not yet saved shows its theme until the named
  mixes change. A theme's own mix that a named mix copies shows that name.
- A tap opens `goodnight://sounds`, the app's only reader of the plugin's
  taps: the Sounds tab where an announcement's Sounds link would go, so
  Sleep mode and Night setup stay.
