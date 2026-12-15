# Sound events


- Kinds shown: snoring, cough, speech, and loud noise without a kind.
- A clip stays until the user deletes it, with its row or with its
  night; there is no retention setting and no starring (owner's call).
  Quiet noise's clips, in no row, are deleted once the morning pass has
  classified the night and are never backed up (owner's call, 2026-12-06:
  every clip kept is about 11 KB a second, some 25 MB a night, and quiet
  noise was 347 of the first night's 589 stretches); the event stays.
  They are kept marked deleted, so the backup never sees them, then
  their files go (`dropDeletedClips`); a file a failure or the app's end
  leaves is dropped at the next launch, still unseen by the backup.
  Launch deletes the clips of quiet noise kept before, and their backup,
  like a deleted clip, since an upload of one may have started
  (`SettleClips`). Settings' one "Save clips" switch stops
  new clips; the events are still noted and the clips already saved
  stay.
- Deleting a row (swipe, or Delete in the clip sheet) deletes all its
  clips at once, with one Undo in a snackbar; it deletes the phone's
  copies and the backup. The sheet's button and the snackbar count the
  sounds when there is more than one ("Delete 7 sounds", "7 sounds
  deleted"). The training store keeps its copy of those segments
  (owner's call); deleting the account removes it. A night whose clips
  were deleted lists only the rows with a clip left, plus "N more
  sounds" counting its other rows (with or without a clip, as S5x
  drew); its lane still shows every event.
- Deleting a night (Journal or report) deletes its events and clip files
  right after it, then the clips' backup, then its log, through
  `DeleteNightAndSounds`;
  an event that had a clip stays, without its file and in no night,
  until its backup is removed; then it goes. Recovery ends by deleting
  the same way the events of every day without a phone or merged night (a night
  deleted while its events could not be), leaving their files to the
  night's log, and only after keeping its nights; it waits for a night
  being kept (`NightSoundsLock`, held from its sounds to its save), so a
  night being kept never loses its own; deleting waits for it too.
  With someone signed in, a backup run removes every deleted night's
  events from the backup, since an upload may have reached it
  unnoted; with nobody signed in they wait. Feature 10, which keeps a phone night's
  sounds with a wearable night, changes that rule. A failure there does not fail the deleted night; a file it
  leaves is purged at the next launch.
- Snoring is shown in minutes, never as a count of segments: one snore
  spans several.
- The list groups sounds: events of a kind less than 2 minutes apart
  (one's end to the next's start) are one row, whatever lies between;
  each kind is grouped on its own and rows are in order of their start
  (`groupSounds`). A row shows its time span and its sounds' summed
  length, and plays its best clip (highest confidence, then highest
  peak) (owner's call). Quiet noise (peak under -50 dBFS,
  `listedNoisePeak`) is no row; it stays an event, on the lane and in
  the analysis (owner's call). The kind filter picks among the rows; the
  list's and the card's counts are rows. Each event keeps the
  classifier's confidence for this (device only, not in the backup).
- The list's subtitle names a night begun in the six days before today,
  or today, by its weekday ("Tuesday night · 20 sounds"), as S5x drew;
  an older one by its date ("Tuesday 24 Nov · 1 clip"). A kind chip
  with no row says so under the chips in the quiet card's words ("No
  coughing heard."), or "No cough clips left." when its rows lost
  their clips. A clip that cannot load or play shows "Could not play
  this clip." in place of its times, a field's error line; previous
  and next still move on. The studio draws neither state, so both are
  built from the app's existing ones.
- Clips play at one loudness, raised by at most +36 dB and never past a
  -1 dBFS peak; the files stay raw for training (owner's call). The
  loudness is the mean power of the waveform's 10 ms peaks, read from
  the waveform the sheet already draws; the gain is applied at playback
  (`AudioClipPlayer.loudnessGain`, target -20 dBFS of that measure).
- A restored night (no epochs) shows the summary's counts and its kept
  clips, with no lane and no explanation. A wearable-only night shows a card
  suggesting the phone, for its sounds.
- While a soundscape plays, segment cutting waits and movement goes on; it
  starts when the sounds fade out. With sounds playing all night,
  Night setup's Sounds card says the night's sounds will not be
  listened for.
- Events are kept when the night is saved, before the night itself;
  their ids are `e000` and up in log order (five digits allowed), and a
  kind the app does not know is a loud noise. A day that still holds a
  deleted night's events, their backup to be removed, numbers the new
  night's after them: the backup's paths are by day and id, so an id
  never names two clips. Writing a night's events again takes the ones
  it held as a deleted night's. With Save clips off the
  clip files are deleted at once; a night that is not saved (the day
  has a tracked or merged night already) loses its log and clip files
  whatever the switch says. One merged into a wearable's night keeps
  them.
- A deleted clip is purged (file, then backup) when its Undo snackbar
  ends; its backup is removed even if the upload was never recorded,
  since a failed Firestore write can leave the file in Storage; on iOS, launch purges any left and retries pending backups once
  a user is signed in.
- The card's states: wearable (suggest the phone), quiet, heard (lane,
  counts, Listen), counts only (a restored night), and the soundscape
  states: played all night (one line, no lane), within a minute at each
  end and between spans; and on a timer, the lane shaded where the
  sounds played (`Night.soundsPlayed`) with "Shaded: your sounds were
  playing, 23:10 – 23:55." under it.
- Clips play with `flutter_soloud` (as `forge_soundscape` does), which
  takes volumes over 1, and their waveform comes from `just_waveform`,
  in the app; they move to a forge package when a second app needs clip
  playback (the owner's call). `flutter_soloud` leaves the iOS audio
  session alone. With no night running (asked of capture, not read from
  the session's category) the player sets a playback session in default
  mode through `audio_session`. While a night runs it plays
  through the night's session and mutes its sound cutting until the clip
  ends, stops or fails, so the clip is not kept as a night sound.
- Muting sound cutting is held per holder in capture's repository: it
  stays muted while any holder (the alarm, a clip) holds it, so a clip
  ending never unmutes a ringing alarm. Holds last one session: starting,
  stopping or recovering a night drops them once it succeeds (a native
  session starts unmuted), so a hold never released does not mute the
  next night; one that fails keeps them, so their release still unmutes.
- The report asks about the sounds its model is least sure of
  (`soundQuestions`): of each listed row with a kind, its playable sound
  of lowest confidence; of those the three least sure, least sure first,
  and of them the ones not answered. Answered ones still count, so a
  night asks three at most, ever. Noise records no confidence and is
  never asked about. The answer is the event's `label`: the kind the user
  says it was, `noise` for none of them. The report asks in its Help
  Puff learn card under Sounds (L1 A, L2 A): one row per question with
  ▶ for its clip and "Was this snoring?" / "a cough?" / "talking?"; Yes
  labels it that kind, No asks what it was (the other two kinds or
  Something else, which is `noise`). Not answering skips it, so the next
  opening asks it again; an answered row says thanks and the card goes
  two seconds after the last answer. A night not kept has no card. The
  clip backup sends the model and the label with a kept clip's event;
  answering makes the event due again, and an upload that raced a newer
  answer leaves it due.
- Every event records its model (`model`): `apple-sound-v1` for iOS's
  built-in classifier, else the downloaded model's id; null for sounds
  kept before (v12). A model is released without an app update through
  Remote Config's `sound_model` (`forge_remote_model`'s
  `{"id","path","sha256"}`, empty for none) and its file in Storage at
  `models/<file>`, readable by any signed-in user (`storage.rules`):
  a Core ML sound classifier (`.mlmodel`) whose labels are Apple's
  (`snoring`, `cough`, `speech`). Each launch applies the value fetched
  at the one before, downloads a new release into the cache folder and
  checks its SHA-256; capture gives the kept model to the plugin before
  every start, stop and recovery, so the next morning pass uses it; one
  that fails to load falls back to Apple's, recorded as such. Emptying
  the value goes back to the built-in model. A value for iOS only
  (Remote Config's platform condition) until Android classifies
  (feature 18). Uploading a release is feature 21's
  (`tools/ship_sound_model.sh`).
- A sound whose file failed to classify is noise whose log event line
  carries `"unclassified":true` (forge v0.102.2); the app reads it as
  noise and keeps no such field on its events.
- Each project's default Storage bucket is in `europe-west1`
  (`<project>.firebasestorage.app`, created 2026-12-06); `storage.rules`
  is deployed to dev, to prod with the release. `rules_test/` checks
  both rules files on the emulator in CI.
