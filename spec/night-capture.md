# Night capture

`forge_night_capture` owns one session at a time and knows nothing about
scores. Its output is the night log (`<application support>/nights`), the
interface to `forge_sleep`.

## The session

- It is native and runs without the Flutter engine. It ends itself after 14
  hours.
- Every 30 seconds it makes an epoch: activity (the sum of high-passed
  acceleration magnitude), movement count, mean and peak sound level. Epochs
  are appended to the log every minute, so a kill loses at most that. Swift
  and Kotlin compute them from one recorded fixture with the same expected
  output, so the two cannot drift.
- An interruption (a call, another app's audio) pauses it; it resumes after.
  On iOS the epochs go on meanwhile with their movement, which is all the
  stages use, and only those the app was suspended in are a gap; on Android
  the whole pause is. At launch an unfinished log is recovered and flagged
  interrupted.
- On iOS it records in measurement mode, which plays the app's own sounds far
  below their level. So while capture's sounds are muted for one
  (`setSoundsMuted`: the soundscape, a clip, the alarm) the session is in the
  default mode, and goes back 3 s after the last one. A holder of the mute
  must therefore be playing from the speaker.
- The session allows no Bluetooth output: at Start, sounds playing on AirPods
  or other Bluetooth headphones move to the phone's speaker, where they play
  at their full level.
- The recording comes before the loudness, as an app whose recording stops is
  suspended and its alarm with it. With the phone locked the mode changes only
  in a direction the recording ran on through before, on the same audio route
  and with no interruption since. Start, and opening the app with nothing
  playing, try both: to the default mode and back, about 3 seconds in all, so
  sounds playing at Start are silent or quiet for about two of them. Locked
  within the first second or two of that, or after an interruption, or on a
  route on which it failed twice, the phone keeps the mode it has: an alarm,
  or sounds played from the lock screen, are then quiet until the app is
  opened, and after sounds that ended the night records and cuts on in the
  default mode, with a noise floor of its own. A night without sounds is in
  measurement mode whenever it is locked. A change iOS refuses is tried again
  within 30 seconds, then every minute.
- A recording that iOS stops is built again at once, five times in a row at
  most, then every 30 seconds. One that runs without a sound arriving is left
  alone, as iOS may refuse a new one behind the lock, unless a change of mode
  did it; when such a change brings nothing but zeros it is built again only
  in front.
- The way to the default mode sets the mode alone, 0.3 seconds of silence for
  a waiting sound where the whole category takes 0.9. It drops
  `defaultToSpeaker`, which the way back sets again with the category, so in
  measurement mode the option is there: an alarm activates the session before
  its mute changes the mode.
- When iOS refuses to start the microphone again behind the lock, silence plays
  until it is back or the app is opened, so the app lives, tries every 30
  seconds and rings its alarm. Only then, and not in an interruption: App
  Review refuses apps that play silence to stay alive (2.5.4).
- Epochs with the app's own sounds are marked `playing`, and those without the
  microphone have the level -120: both stay out of the noise floor and the
  night's mean noise.
- What happened to the audio is in the night log's `note` lines, 500 at most:
  every mode tried, whether the recording ran on through it, what it missed,
  routes, interruptions and the silence.
- When a night ends, the audio session is put back as the night found it.

## Sounds of the night

- Overnight the microphone only cuts segments, as iOS's classifier fails while
  the app records (`SPEC.md`). Audio 15 dB over the night's noise floor opens
  one after 0.2 s, with 1 s of pre-roll; it closes after 2 s of quiet or at
  15 s. A night keeps at most 2,000 (`Segmenter.limit`).
- Once the session stops and the microphone is off, every segment is
  classified (snoring, cough, speech, or noise below 0.6) and becomes an event
  that keeps its file as its clip. A recovered night's segments are classified
  the same way. iOS classifies only in the foreground: a night that ended in
  the background is classified when the app is next active.
- There is no absolute level floor: what the list shows is the app's choice
  (`spec/sound-events.md`).
- The segments are packed for the training store before anything can delete
  them (`spec/training-store.md`).

## Android

- A `microphone` foreground service, started from the visible app. Started
  from the background, `start` throws `audioUnavailable`, which Night setup
  shows as "Could not start the night. Try again.". No service can start from
  boot.
- Its notification sits in a quiet channel (`CaptureModule.notification`).
  Android hides it until notifications are allowed; Night setup asks for them
  only with the alarm on, and the night records either way.
- No wake lock: the recording keeps the CPU awake. Add a partial wake lock
  only if a phone shows capture stalling without one: Play's vitals count 2 h
  or more of it in 24 h as excessive, and an app with more than 5 % of such
  sessions over 28 days may lose Play's discovery surfaces.
- Not tried yet: makers' battery savers, which may kill the service.
- There is no classifier on Android yet. `soundLabels` is empty,
  `setSoundModel` is ignored, and every event is written with
  `"unclassified":true` and `"model":"none"`, so the app shows every sound as
  noise and training takes no example of the phone's from it. The training run
  produces a TFLite model, not shipped (`spec/training-store.md`).
- The night folder is outside Android's backup and device transfer
  (`data_extraction_rules.xml`).
