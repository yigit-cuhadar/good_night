# Sound events

How capture cuts and classifies the sounds is in `spec/night-capture.md`; this
file is what the app keeps, shows, plays and asks.

## What the list shows

- Snoring, cough, speech, and loud noise without a kind. Quiet noise (peak
  under −50 dBFS, `listedNoisePeak`) is no row; it stays an event, on the lane
  and in the analysis (the owner's choice).
- Events of a kind less than 2 minutes apart are one row, whatever lies
  between (`groupSounds`). A row shows its span and its sounds' summed length
  and plays its best clip: highest confidence, then highest peak. Counts are
  rows.
- Snoring is told in minutes, never as a count: one snore spans several
  segments.
- A night with deleted clips lists only the rows with a clip left, plus "N
  more sounds"; its lane still shows every event.

## The report's Sounds card

- It is a wearable night's (suggests the phone), quiet, heard, or counts only
  (a restored night, `spec/account-and-backup.md`).
- With the app's own sounds playing it says so: played all night (one line, no
  lane; within a minute at each end and between spans), or a lane shaded where
  they played (`Night.soundsPlayed`). While they play no segment is cut
  (`spec/soundscapes.md`), and Night setup's Sounds card warns when they will
  play all night.

## Keeping events and clips

- A clip stays until the user deletes it, its night or the account: there is
  no retention setting (the owner's choice). Settings' "Save clips" switch
  stops new clips only; the events are still noted and saved clips stay.
- Quiet noise's clips are deleted once the morning pass has classified the
  night, and are never backed up (the owner's choice: they are most of a
  night's clips). They are first kept marked deleted, so that the backup never
  sees them, then their files go (`dropDeletedClips`); leftovers go at the
  next launch (`SettleClips`).
- Events are kept when the night is saved, before the night itself. Their ids
  are `e000` and up in log order, and a kind the app does not know is a loud
  noise. A day that still holds a deleted night's events numbers the new
  night's after them, as the backup's paths are by day and id and an id must
  never name two clips.
- A night that is not saved loses its log and clips whatever the switch says;
  one merged into a wearable's night keeps them.

## Deleting

- Deleting a row deletes all its clips with one Undo, then the backup's; the
  training store keeps its copy of the segments until the account is deleted
  (the owner's choice).
- A deleted clip is purged (file, then backup) when its Undo snackbar ends.
  Its backup is removed even if the upload was never recorded, since a failed
  Firestore write can leave the file in Storage. Launch purges any left and
  retries pending backups once a user is signed in.
- Deleting a night deletes its events and clips right after it, then their
  backup, then its log (`DeleteNightAndSounds`). An event that had a clip
  stays, without its file and in no night, until its backup is removed.
- A backup run removes every deleted night's events from the backup, since an
  upload may have reached it unnoted; with nobody signed in they wait.
- Recovery ends by deleting the events of every day without a phone or merged
  night the same way, leaving their files to the night's log. It and deleting
  wait for a night being kept (`NightSoundsLock`, held from its sounds to its
  save), so that night never loses its own.

## Playing clips

- All play at one loudness; the files stay raw for training (the owner's
  choice). The gain is applied at playback (`AudioClipPlayer.loudnessGain`):
  at most +36 dB, never past a −1 dBFS peak.
- `flutter_soloud` plays them, as it takes volumes over 1, and leaves the iOS
  audio session alone. With no night running, asked of capture and not read
  from the session's category, the player sets a playback session.
- While a night runs a clip plays through the night's session and mutes its
  sound cutting until it pauses, ends, stops or fails, so it is not kept as a
  night sound and plays at full level (`spec/night-capture.md` › The session).
- Muting is held per holder in capture's repository: cutting stays muted while
  any holder (the alarm, a clip, the soundscape) holds it, so a clip ending
  never unmutes a ringing alarm. Holds last one session: starting, stopping or
  recovering a night drops them once it succeeds; one that fails keeps them.

## Help Puff learn

- The report asks about the three sounds its model is least sure of
  (`soundQuestions`): one per listed row with a kind, its playable sound of
  lowest confidence. Answered ones still count, so a night asks three at most,
  ever. Noise records no confidence and is never asked about. An unanswered
  one is asked again at the next opening, and a night not kept asks nothing.
- The answer is the event's `label`: the kind the user says it was, `noise`
  for something else. It goes with the clip's backup: answering makes the
  event due again, and an upload that raced a newer answer leaves it due.

## Models

- Every event records its `model`: `apple-sound-v1` for iOS's built-in
  classifier, else the downloaded model's id.
- A model ships without an app update through Remote Config's `sound_model`
  (`{"id","path","sha256"}`, empty for none) and its file in Storage's
  `models/`: a Core ML sound classifier whose labels are Apple's (`snoring`,
  `cough`, `speech`). The value is for iOS only, as Android does not classify
  yet.
- Each launch applies the value fetched at the one before, downloads a new
  release and checks its SHA-256. Capture gives the kept model to the plugin
  before every start, stop and recovery, so the next morning pass uses it. One
  that fails to load falls back to Apple's, recorded as such; emptying the
  value goes back to Apple's.
- A sound whose file failed to classify is noise whose log line carries
  `"unclassified":true`; the app's event has no such field.
