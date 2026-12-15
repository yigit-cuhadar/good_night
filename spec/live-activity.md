# Live Activity


The owner's picks (2026-12-11), feature 33, iOS only for now, on
`forge_live_activity`; drawn in the studio first:

- Static content, dark: the alarm time and the smart window. After the
  alarm time it reads Good morning; it ends when the night ends.
- Only a night with the alarm on has one (owner, 2026-12-11): a night
  without an alarm shows no Live Activity.
- A snooze countdown where it fits; Snooze and Stop while the alarm
  rings. A tap opens Sleep mode. While it rings, the Live Activity and
  the time-sensitive notification (`spec/alarm.md`) both carry
  Snooze and Stop (owner, 2026-12-11).
- Dynamic Island, compact: the moon and the alarm time.
- Looks: studio › NightLiveActivity and Night · Live Activity (L1 A,
  `design/decisions.md`).

Built (`lib/features/night_activity/`, the `NightActivity` widget
extension in `ios/NightActivity/`, bundle id
`com.goodnightsleep.app.NightActivity`, iOS 26 as the app):

- Sleep mode keeps it (`NightLockScreenCubit`, following `SleepCubit`):
  shown from the first alarm status of a night with the alarm on,
  updated as the alarm is scheduled, rings, is snoozed and rings again,
  removed when the night ends (check-in opens) or is discarded; a night
  without an alarm, or one whose alarm stopped, shows none. At launch
  one left from a night that no longer runs (the app was ended in it)
  is removed (`NightActivityModule`). Each return to the front shows it
  again, unchanged content too, so one swiped away or ended by iOS comes
  back; a failed call is logged once and not retried until then.
- What it shows: the night ("Wake up by 07:00", "Smart from 06:30",
  without the second line when the window is off); snoozed ("Snoozed",
  "Rings again at", the countdown); ringing ("Good morning", "Wake up by
  07:00 · rang at 06:38", Snooze and Stop, or Stop alone once Sleep
  mode offers no snooze: the snooze limit or the night's 14 hours). The
  stale date is the alarm time for the night and the snooze's end for a
  snooze: past it, with the app unable to update it, it draws Good
  morning with the sun and "Tap to end your night". The Dynamic Island's
  compact view is the moon and the alarm time (the countdown in amber
  while snoozed, the alarm and its time in amber while ringing); minimal
  is the moon; expanded is the lock screen's card. Countdowns are the
  system's (`Text(timerInterval:)`), never updates.
- Every word is the app's (`night_activity.arb`), written in its
  language with its formatters as it is shown and passed in the JSON;
  the extension holds none. The intents' own titles ("Snooze alarm",
  "Stop alarm"), which iOS does not show on the buttons, are English.
  The extension draws in SF Rounded, not Nunito: the app's Nunito files
  share one PostScript name.
- Snooze and Stop are `LiveActivityIntent`s compiled into both targets;
  they run in the app's process. Snooze runs without opening the app;
  Stop opens it (`openAppWhenRun`, unlocking), as the notification's
  Stop does. The Runner shows the press at once (snoozed with its
  countdown, or Good morning without buttons after Stop); the app then
  applies it through Sleep mode's own Snooze and stop, so it does what
  the notification's does: Stop ends the night into Morning check-in.
  A press counts only on the ring it was made on: the alarm rings now
  and this ring began before the press (a ring after a snooze begins at
  the snooze's end); Snooze also only while Sleep mode offers it.
  Presses older than a minute are dropped (`IosNightLockScreen.pressMaxAge`):
  the app runs while the alarm rings, so an older one was kept from an
  app that had ended. A dropped press shows the true state again. The
  time-sensitive notification keeps its own Snooze and Stop.
- A tap opens the app, which during a night is on Sleep mode
  (`goodnight://night`, the `goodnight` scheme in `CFBundleURLTypes`
  beside Google sign-in's, taken by forge_live_activity). Flutter deep
  linking is off (`FlutterDeepLinkingEnabled` false), which changes
  nothing for Google sign-in: plugins get a URL before Flutter's deep
  linking, and the flag only stops a URL no plugin took from reaching
  the router; Google sign-in's plugin takes its own through its scene
  delegate.
- iOS's limits, which the package does not lift: an activity lives 8
  hours (then up to 4 more on the lock screen, ended); none is started
  from the background, so past 8 hours a night's activity is gone until
  the app comes to the front (a snooze's countdown shows only on an
  activity still within them). No push updates (`pushType: nil`): the
  app updates it only while it runs, which it does all night for the
  capture, and a ringing alarm keeps it running. forge_live_activity
  guarantees one activity, a press kept across launches until Dart
  listens (taken oldest first, each with its time) and a tap kept until
  taken.
