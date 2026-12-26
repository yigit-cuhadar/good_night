# Alarm

`forge_alarm` holds one alarm: a time, or a time with a smart window.

## How it rings

- The app rings the alarm itself, never the system's alarm (AlarmKit): it is
  awake all night for the capture, so at the set time a native timer loops its
  own tone, through the silent switch, with its own ringing screen. The owner
  accepts the cost: if iOS or the user ends the app in the night, nothing
  rings.
- iOS also posts a time-sensitive notification, "Good morning", with Snooze
  and Stop. It is silent while the tone plays; if the tone cannot start or is
  stopped, the notification sounds once instead. Focus lets it through unless
  the user turned that off for the app; critical alerts need an entitlement
  the app does not have.
- Snooze works on a locked phone. Stop unlocks and opens the app on Morning
  check-in, and the tone plays until then (the owner's choice).
- It never rings late: a ring more than 2 minutes late (a suspended process)
  does not sound and ends as stopped, keeping any earlier rang-at. A process
  started later stops an alarm that was ringing or came due more than 2
  minutes before, without a rang-at if it never rang, with it if it did; one
  that came due within those 2 minutes rings at launch.
- Android rings each time from a system alarm clock and a foreground service,
  on the alarm stream with a full-screen intent, so it rings with the app
  swiped away but not after a force stop or a reboot. Exact alarms come from
  `USE_EXACT_ALARM`, granted at install without a prompt, as the app is an
  alarm clock; Play asks for a declaration. Every service notification's small
  icon is `ic_notification`.

## Tone and loudness

- The tone starts near silence and rises over about a minute, again after each
  snooze, and at a smart wake (the owner's choice: a dawn, not a bell). It is
  bundled with the app, never downloaded (`AlarmModule.tone`).
- On iOS the media volume is the ceiling, and an app cannot raise it.
- Wired headphones take the alarm. While capture runs, its session has no
  `.allowBluetoothA2DP`, so the speaker plays it and not Bluetooth headphones;
  without capture Bluetooth takes it (not tried on a phone).
- While the alarm is alerting, capture cuts no sounds, so the tone is not kept
  as a night sound; movement and level go on. A failed mute or unmute is tried
  again on the next alarm status and minute tick, and leaving Sleep mode
  unmutes. The alarm holds the mute as its own holder, apart from a clip's
  (`spec/sound-events.md`).
- On iOS the same mute takes the session out of measurement mode, which plays
  quiet, unless that could stop the recording behind the lock
  (`spec/night-capture.md` › The session). The tone starts before that and
  never waits for it.
- Each time it starts to ring, at the set time, by smart wake or after a
  snooze, the app's playing sounds fade out over 5 seconds and stop, as the
  tone cannot be told from them (`spec/soundscapes.md` › During a night). The
  alarm takes its mute first, so the session keeps its mode as theirs goes.
- On iOS a tone that stops is started again within 10 seconds at the volume it
  had reached; on Android from the start of its rise.

## Smart wake and the target bed

- Smart wake only ever rings earlier than the set time: from Sleep mode's
  minute tick, and on resume, the app reads the open night log inside the
  window and rings when `smartWakeNow` says so. At the set time it rings
  regardless.
- The set time is asked as the latest wake ("Wake up by 07:00"), so an early
  ring reads as the deadline kept, not as sleep lost.
- The sleep goal counts to the window's start: target bed = wake − window −
  goal (`targetBedTime`), with Settings' default window. Tonight, Puff, the
  moon, the bedtime reminder, a new manual night's bed and the score's
  regularity all use this bed.
- Tonight's Bed picks a bed on a time wheel (TT): the goal becomes wake −
  window − bed, the wake staying (`SaveTargetBedTime`). While that goal is
  outside 4 to 12 hours, a line names the earliest and the latest bed for the
  wake and window, and Save is off.
- Windows are 10, 20, 30 (default) or 45 minutes, or Off, kept as a zero
  window (`AlarmSettings.off`): the alarm then rings at the wake time and the
  target bed is wake − goal.
- A low-signal phone night still uses the window. A wearable-only night has no
  smart wake: the health store delivers stages after the night.

## Night setup

- Each night starts at the wake target, switched on, with Settings' window.
  The time, window and switch changed in Night setup hold for that night only.
- An alarm more than 14 hours after Start cannot be set, as capture ends
  itself then and nothing would ring (`longestNight`): its sheet names the
  latest time that rings. A wake target already past it shows a line
  and keeps Start off until the time is moved, the alarm is turned off or the
  clock brings it within reach; it is never shortened silently.
- No wheel in the app turns back by itself: hour and minute are set one after
  the other, so only the whole time is judged. While it cannot be used, a line
  under the wheel says why and Save is off (`GnLimitLine`); on onboarding's
  page it stands over Continue, in sight on a small phone.
- With the alarm on, Start first asks for notifications if never asked, before
  the microphone. Refused, then or before, a sheet offers Turn on (the app's
  page in Settings; the night does not start) and Start anyway, which sets the
  alarm all the same. While refused and the alarm is on, the alarm card also
  ends with a line and Turn on; the permission is read again on resume.
- Start sets the alarm before capture; a capture that fails to start takes it
  back. Unreadable alarm settings are the defaults.

## Snooze

- 5 minutes by default, 5, 10 or 15 in Settings, unlimited by default or
  capped at 1, 2 or 3; at the cap only Stop is offered.
- A snooze that would end past the night's 14 hours is not offered either, on
  the screen or the notification: the alarm is set with a snooze deadline 14
  hours after Start.
- The Snooze pill uses the length the alarm was set with.

## How a stop ends the night

- Holding to end the night, Hold to stop on the ringing screen and Stop from
  the notification all end it the same way: the alarm is cancelled first, even
  when ending fails, so it cannot ring behind check-in, and the night keeps
  its set time, window, rang-at and snoozes. Hold to stop and a notification
  stop skip the short-night question. Discarding a night cancels its alarm.
- A cold launch with a stopped alarm opens Morning check-in for that night,
  not Tonight: the launch ends the running night or recovers the one a killed
  app left open, cancels the alarm and routes there unless that night is
  checked in already (`CheckInAfterAlarm`) or this takes longer than the
  splash waits (`spec/onboarding.md`). A night the app ended in the
  background and lost before it was opened had cancelled its alarm already, so
  it opens on Tonight.
