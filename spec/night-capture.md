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
- An interruption (a call, another app's audio) pauses it and marks a gap; it
  resumes after. At launch an unfinished log is recovered and flagged
  interrupted.
- On iOS it records in measurement mode, which plays the app's own sounds far
  below their level. So while capture's sounds are muted for one
  (`setSoundsMuted`: the soundscape, a clip, the alarm) the session is in the
  default mode, and goes back 3 s after the last one. A holder of the mute
  must therefore be playing from the speaker.
- The recording comes before the loudness, as an app whose recording stops is
  suspended and its alarm with it. A refused default mode leaves the night in
  measurement mode. With the phone locked the mode changes only if the
  recording ran on through the last change (every Start makes one): else a
  locked phone keeps the mode it has, so an alarm rings quietly, and after
  sounds that ended nothing is cut until the app is opened.
- Epochs with the app's own sounds are marked `playing`: their levels stay out
  of the noise floor and the night's mean noise.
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
