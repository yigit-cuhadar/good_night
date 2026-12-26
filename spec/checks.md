# Checks left

What no one has seen work yet, by where it can be checked. Delete a line once
it passes; a failure becomes an item under `SPEC.md` › Open.

## The night-level proof

What #208 and the forge's #266 wait for, before any other check: the present
commits are untested on a phone. It needs a release build against prod of
`main` merged into `night-level` (209 is that at 5ab64ed5) and the app's log
attached. Every test begins alike: Start sleep, Alarm tonight on, Wake up by 3
minutes ahead, smart window Off, Start, the phone's volume the same throughout.
The owner notes how loud each ring is and does not swipe the app away. At the
second ring they snooze once more and unlock, and the night's files are copied
before Hold to stop. Then they skip the check-in and delete the night at the
report's bottom, which brings Start sleep back, so all can be done in one day.

1. No sounds: lock after 10 seconds, Snooze from the lock screen, wait for the
   second ring.
2. A sound without a timer: lock after 10 seconds, pause it on its card, play
   it again after 15. The alarm fades it out in about 5 seconds, the snooze is
   silent, the second ring is as loud as the first. The card is not left
   paused.
3. Locked within a second of Start, then a call of 20 seconds, never unlocked:
   the alarm rings. It may be quiet, as nothing was proven yet.
4. With wired headphones, if there are any: a sound, lock after 10 seconds,
   take them out after 30. Sound and alarm come from the speaker.
5. A whole normal night, the app first closed and opened from its icon so that
   the log is detached. In the morning its files are copied and read, and how
   long the app took to finish the night is noted: iOS allows a launch some 10
   seconds.

In the night log of each: every "Audio session set to" is followed by the
microphone running on through it and reads `Speaker`, with `options 9` in
measurement mode; plausible levels, no -120; no missed epoch, `gap` or jump in
the epochs, no "The audio engine stopped" and no silence played (3 may have
the call's).

## On the owner's iPhone

**A whole night** (phone on the bed, alarm set, then in the morning)
- The alarm a few minutes ahead, phone locked and silenced, in Focus: Dawn
  chime rings rising, snoozes and stops from its notification into Morning
  check-in; smart wake rings early in the window.
- The Live Activity: Snooze and Stop pressed on it while it rings and on the
  notification; Stop alone at the snooze limit; past 8 hours from Start it is
  gone and returns only when the app opens; under Sleep Focus.
- Night setup's 14-hour line, in the sheet too with Save off, and Start off
  past it.
- Notifications refused: the alarm card's line and Start's sheet, both gone
  after allowing them in iOS Settings and coming back.
- The night scene, Sleep mode and the ring at a real night hour: the risen sun
  at the ring is not hidden by the dimmed scene or the buttons.
- Sounds: the quiet noise clips deleted after the morning pass; playback the
  morning after; a clip played during a night is not cut into it.
- The training upload on Wi-Fi.
- The battery an eight-hour night uses, plugged and unplugged.
- The sounds' Live Activity beside a recording night with the alarm on: both
  show; Pause, then Play from the lock screen after a long pause (minutes,
  the phone locked) starts the sounds again; the night's log of the sounds
  has the pause.
- The sounds' Live Activity with no night recording: Pause, lock the phone,
  wait some minutes (the app suspended, its audio session given up), Play
  from the lock screen starts them again, then Stop.
- Stop on a sounds' card left by a killed app removes it at once (the
  Runner's own `SoundsActions.end()`; on the simulator Dart's clear hid it).
- The alarm on a locked phone rings as loud during a night as without one, and
  whether Bluetooth headphones take it when capture is not running.

**Health and Apple Watch**
- A watch night in the Journal and its report (REM lane, Sources, vitals),
  Insights' Stages with REM and its source name, and a tracked night merged
  with the watch's night of the same day.
- Onboarding's from-Health card: averages and source, the bars, editing a
  time, Watch left out, the targets in Settings' Sleep section.
- The workout chip in the report.

**Onboarding**
- A profile build: the opening's smoothness; Snoring, Cough and Talking
  lighting as they are heard in the listening step.
- The tour films' smoothness; the music bed with the silent switch on, stopped
  when the app hides or the phone locks and back on return, fades and loop
  point unheard, the microphone opening cleanly after it and the bed back
  after the listening step, other apps' audio resuming.
- The live level and its dB against the room; the resting level the plan step
  shows is the listening step's (once seen 24 dB, then 13 dB).
- Haptics: ticks, the tour's rings and landings, the chips, the wheels and
  mood slider, the plan's rows; none with the Haptics switch off
  (`forge_haptics`' library notes have the list).
- The nudge: Turn on, allowing in iOS Settings and coming back moves on.
- Which Settings page Tonight's "Allow the microphone" link opens.

**Accounts**
- Sign in with Apple and Continue with Google link the guest (same uid,
  profile in place); an ID with an account asks "Use your existing account?"
  and its profile stays; an ID with no account from Welcome's "I already have
  an account" goes on with the questions and the consent.

**Reminders, sun, insights**
- A bedtime reminder a few minutes ahead arrives locked, the alarm's Snooze
  and Stop still work beside it; tonight's goes once a night runs; its time
  follows a new goal or wake; the line goes after allowing notifications.
- The trial reminder arrives.
- Tonight's morning light line before and after sunrise, the microphone banner
  once refused, first light from a real place.
- Insights on real nights, the Month view's "Days are … than on …" line.

**Soundscapes**
- A theme plays on locked with the silent switch on; a 15-minute timer fades
  over 30 s; loops take their crossfade without a click; thunder never repeats
  back to back; First mix changes the bed at once and its pick is the Sounds
  tab's after onboarding.
- Beside a recording: sounds started before and during a night both keep it
  recording with a sane noise level and no sound events while they play;
  cutting resumes after the timer's fade; ending the night leaves them playing.
- Night setup's mixer sheet (the grabber and title band drag it closed or
  back open; the chips, orbs and controls never move it), Sleep mode's
  control with the time left, the report's shaded lane the next morning.
- By ear, sounds playing when Start is pressed (after their first second), and
  sounds started during a night, are as loud as without one, and again once it
  ends. In the night log "The microphone ran on through the change" follows
  every "Audio session set to" and reads `Speaker`, with `options 9` in
  measurement mode, also when the timer ends and when Play is pressed with the
  phone locked, and there is no "The audio engine stopped", no "only zeros"
  and no `gap` line.
- Headphones taken out while sounds play beside a night: they go on from the
  speaker, not the earpiece.
- A call during a locked night: the epochs go on or leave a `gap`, none is
  without a movement for the whole call, and the alarm still rings.
- On a locked phone the alarm rings, is snoozed from the lock screen and rings
  again, after a night without sounds and after one whose timer ended locked.
- The alarm ringing over playing sounds, at its time, by smart wake and again
  after a snooze: they fade out in about 5 seconds, the tone alone goes on at
  its level, their Live Activity goes and the night's stays. They stay silent
  through the snooze. On both platforms. On iOS also sounds paused on the lock
  screen before the ring and played there in the snooze: they stop at the next
  ring.
- By ear, a scatter sound's gaps at frequency 1 and 5; by hand, tap against
  drag and the pinch; the tab's frame rate; the crossfade between scenes.
- The library offline: a first launch (the line, "Gathering the night's
  sounds" after 2 s, Try again, the retry when the connection returns); a
  theme change's failure snackbar and a dragged orb springing back; a snackbar
  above Night setup's mixer sheet; all night in airplane mode, locked; a
  catalog update (the saved mix plays in airplane mode on the next launch, the
  new files land behind, the launch after plays them and the old are gone);
  Play pressed with files missing and the page left.

**Push and App Check**
- An announcement to English, Everyone: the locked phone with a sound, a
  banner in front, its tap opening each screen (Journal, Insights, Sounds,
  Settings, a theme), from a cold start too; during a night, a ringing alarm
  and check-in a tap stays where it is. Free and Premium reach only theirs.
- A profile build's requests verified in dev's App Check without a token.
- A downloaded sound model replaces the built-in one.

## On the iOS simulator

A debug build may fail because Flutter writes `.iOS("15.0")` into
`ios/Flutter/ephemeral/Packages/FlutterGeneratedPluginSwiftPackage/Package.swift`
while `forge_night_capture` needs 26.0: set it there after each config step.

- The main tabs with Premium free of Dart errors in a log that carries them
  (the simulator's unified log did not).
- The email path of the sign-in step (a throwaway address, the owner's yes):
  same uid at the paywall; an existing account's profile unchanged; offline,
  Try again; a relaunch at the paywall returns to it.
- With seeded nights: Insights' Factors card (progress from three nights, bars
  from five each way, the Score and Time asleep switch, a tapped row's
  sentence), a night not kept showing no Edit.
- The icons in All sounds.
- The review prompt (`spec/review-prompt.md`): the question, the thanks, the
  store's prompt, Write to us reaching the inbox with source `rating`, the
  `review_prompt` event, and each of its rules.
- The app gate, with dev's Remote Config: Try again busy, then the app back;
  Update opening the store page; Later and the scrim closing the sheet for
  that version; each held moment (night, ringing alarm, check-in); a lapsed
  user sees the gate, not the paywall.
- The paywall: the mute carried onto it, Cancel, Pending and No network, the
  billing-issue line; the shield's win-back in English, whose purchase sets
  the reminder two days before the month ends.
- A win-back's free month in a few languages: Settings' "Free until" row
  and the reminder's "free period" words fit, nowhere a trial.
- The Sounds ring's names on two lines, at standard and largest text, clear
  of the orbs beside: Greek (Κουκουβάγια, Ανεμιστήρας, Καμπάνα σημαδούρας),
  Hebrew, Hindi, Thai, Japanese, and Finnish "Kaukainen junan vihellys".
- Sign out empties the device's token in the panel.
- The Dashboard's events in DebugView; a registered App Check debug token's
  requests verified.
- The update sheet's line at body size and the review dialog's muted ✕.
- The sounds' Live Activity, played from the Sounds tab, Night setup and
  Sleep mode, never from onboarding or the paywall: the name, the countdown
  (none for All night); Pause (time left standing), Play and Stop from the
  lock screen without opening the app; the Dynamic Island's regions; a tap
  opens Sounds, during a night Sleep mode stays; the timer's end removes it;
  one left from an ended app is removed at launch.
- The night's and the sounds' Live Activities mirrored in Arabic and Hebrew,
  on the lock screen and in the expanded Dynamic Island (mark on the right,
  text right-aligned), with the phone in that language and with it picked in
  Settings › Language on an English phone; an English pick on an Arabic
  phone runs left to right.
- A night with a few loud sounds, discarded, the app sent to the back at once
  and ended: the next launch shows no night of it, on Tonight or in the
  Journal, and the night folder holds none of its files
  (`spec/tracked-night.md`).
- Three nights ended on one day, each kept with Keep it: some seconds, then
  three minutes, then some seconds. The Journal shows the second one after it,
  and only leaving the third's report says "Not kept"
  (`spec/tracked-night.md` › One night per day). A phone that moves may count
  three minutes as none asleep: then the first stays.
- A tracked night of two hours or more with a clip, a Health sample over its
  first 45 minutes, then one of a 65-minute nap that day: after each import
  the tracked night and its clip are still there. A sample over the whole
  night then merges with it, the clip kept.
- The launch as a guest, signed in, and after a kill during a night, which is
  recovered.
- After a kill in a night past midnight and before the smart window: Start
  sleep on Tonight, the night's report from the Journal, a new night started;
  without one, last night's card at the window's first minute.
- A guest's Health sample on a day the account has tracked, then sign-in,
  online and with the network off until a relaunch: the tracked night, its
  sounds and its clips are there, on the phone and in Firestore.
- A check-in is in Firestore within seconds, with the mood; one made offline
  before a kill is there after the next launch online.
- Delete account offline says so after about 20 seconds and leaves the app
  usable; online, the user's `clips/` and `training/` are empty a minute
  later.
- Two installs of one account, a night replaced on the first: the second shows
  the new night at its next launch and none of the old one's clips; the new
  one's may be missing, as `SPEC.md` says under Clips in the backup.
- A note pasted at 2,100 characters stops at 2,000 and is backed up, a
  Japanese word typed at the limit too.

## On the Android emulator

- The push on channel `announcements` with the crescent icon, in the
  background and in front.
- Back does nothing on a gate page and closes the update sheet.

## On an Android phone (the owner has none yet)

- Eight hours of capture with the screen off; the alarm and its notification;
  Health Connect; haptics with touch feedback off; a release build's backup
  size; the maker's battery saver leaving the capture service alone; the
  alarm's 14-hour snooze deadline and deep Doze.

## In the admin panel (Chrome, dev)

- Publish `maintenance` on and off and a version key from App settings, then
  its history; a sent announcement; the Dashboard with data (Refresh now, a
  custom range); the paywall test card; a user deleted; the stale refusal of
  going back to Apple's model.
