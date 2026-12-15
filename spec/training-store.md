# Training store


Feature 21. Picks TS1-TS5 and TR1-TR4 are in `design/decisions.md`
(owner, 2026-12-08); the rest are build calls.

- The store is a second bucket per project, `<project>-training`
  (TS1 A), with its own rules (`storage.training.rules`). A night is
  `training/{uid}/{day}/`: `segments.zip`, the segments as recorded (AAC,
  stored, not compressed again), written once, and `night.json.gz`, the
  manifest (`trainingManifest`): the night's times, stages, source and
  flags, the vitals, each sound with its model and label, and the night
  log as written (epochs, segments, events). No score, check-in, note,
  tags or alarm. Keyed by uid; the client can never read, and only the
  server deletes: account deletion and guest cleanup, through
  `forge_functions`' `otherFiles` (`functions/src/config.ts`). It is
  kept until then (TS2 B).
- Every night goes (TS5 B): wearable-only and manual nights with a
  manifest alone (the owner, 2026-12-08).
  A night or clip deleted before upload still goes (TS3 A); Delete all
  nights leaves the store alone, and only deleting the account clears
  it. Nights with Save clips off still send their segments (TS4 A).
- A tracked night's segments are packed into the training folder
  (`<application support>/training/<day>/`, out of the device's own
  backup) as it is kept, before its sounds are, which may delete files
  (`NightTrainingHold`); with a copy of its log. A night then not kept
  takes the hold back. The store takes one set of segments per day: a
  second phone night of a day whose segments wait or went up sends none.
  Until a night is uploaded, the folder holds a second copy of the clips
  the user keeps (some 25 MB a night); both calls were confirmed by the
  owner on 2026-12-08.
- `UploadTrainingNights` runs at launch once someone is signed in and
  at every return to the foreground, one run at a time, and only once
  onboarding is past the consent. It first queues every night of the
  last 30 days not queued yet. Wi-Fi only; over cellular once a
  night has waited 3 days. Each run builds a night's manifest again from
  the night as it is now and uploads it when it changed, while the store
  lets it be written again (7 days after it was created; then the night
  is closed): labels and a wearable's night merged in arrive that way.
  A deleted night keeps its last manifest, or gets one of its log alone.
  The segments go once and their file is deleted at once; a refusal
  (written already) is not tried again. A night closed with nothing
  waiting has its folder deleted by the next run, as is a folder of a
  day not queued (a leftover). Clearing the phone when the account is
  deleted deletes the whole training folder (the server deleted the
  store's copy); Delete all nights leaves it and the queue alone, so
  what waits still goes (TS3 A).
- Each sound's model and the user's label come from feature 20, which
  keeps them on the events (`EventTrainingSoundsReader`).
- A failed classification reaches training only through the log's event
  line (`unclassified`), which training reads; the manifest's `sounds`
  have no such field.

Training runs (the forge's `forge_sound_training`; the app holds
`training/config.json`, the Training workflow and two `tools/` scripts):

- The model is Google's YAMNet (weights Apache 2.0, trained on AudioSet)
  with a new head over its frozen embeddings, for `snoring`, `cough`,
  `speech` and `noise`. Exported as a Core ML sound classifier (one
  `.mlmodel`, input 15600 samples that SoundAnalysis reads as 0.975 s at
  16 kHz, Apple's label names, half-precision weights, about 7 MB) and
  as TFLite (Android, not shipped until feature 18). A clip is judged as
  the phone judges it: each label's highest confidence across windows,
  a kind from 0.6.
- Learnt from: the user's Help Puff learn answers (weight 1), and the
  phone's own labels at a quarter weight, noise and kinds at 0.9 or
  more, so the many unasked clips count without outvoting the answers.
  The gold set is never trained on.
- A clip the phone failed to classify gives no example of the model's (a
  user's label still counts); the report counts it in
  `skipped.unclassified`.
- The gold set is `gold/labels.json` in the training bucket: the nights
  chosen for it (`training/<uid>/<day>`) and a label per clip, kept out
  of the public repo since it names a uid. It only grows. Nights are
  added and labelled on the page, with the owner's token:
  `GOOGLE_ACCESS_TOKEN="$(../../tools/google_token.sh)" python -m
  forge_sound_training label --config training/config.json --store
  gs://goodnight-dev-training --add training/<uid>/<day>`, then the URL
  it prints (keys 1-4 answer, space plays). The page answers only on
  127.0.0.1 or localhost by that port, and every call carries the URL's
  per-session token, so another site open in the browser can neither
  play a clip nor write a label. Deleting the
  owner's account would take its nights out of the gold set's audio.
- The Training workflow runs every Monday at 03:00 UTC on dev and by
  hand (dev or prod), on macOS: the comparison runs both models through
  SoundAnalysis as the phone does (Apple's built-in one, or the live
  release), on the same clips: those both classified (the report counts
  the dropped). A night, label or clip that cannot be read is left out
  and counted, never stopping the run. Without a gold set or anything to
  train on it makes no model and succeeds, its summary saying why with
  the nights read and the examples they hold; no artifact is uploaded.
  Nothing it runs is fetched
  unpinned (actions by commit, the forge by commit, Python packages by
  the forge's hashed `requirements.lock`), and all of it is installed
  before it signs in. It signs in keyless (Workload Identity Federation,
  only this workflow on this repo's main, Operations) as
  `training-reader`, which may only view the training
  bucket's objects; it copies the store into the runner's temp folder
  and writes nothing back. The repo is public: its log and artifact
  (`sound-model-<project>`, 30 days) hold the two model files and the
  report, per-class precision, recall and F1 and counts, never a uid, a
  night or audio. Errors print only a safe message or their type.
- A candidate beats the live model when its macro F1 on the gold set is
  higher. Nothing ships by itself (TR4 A): after the owner approves the
  report, `tools/ship_sound_model.sh dev <run id>` uploads the
  `.mlmodel` to `models/`, sets `sound_model` for iOS (Remote Config's
  `ios` condition) and then records it in the training bucket's `live/`
  as the next run's live model. It takes only a successful scheduled or
  dispatched Training run of this repo's main, and refuses a candidate
  that did not beat, or was compared with another model than dev's live
  one. Rolled back from the console, `live/` still names the shipped
  one.
- Prod ships what the owner approved on dev (the Architect's call): the
  owner's labelled nights, the gold set, are on dev, and prod has none
  before release. `tools/ship_sound_model.sh prod <dev run id>` takes
  that dev run's artifact, with the same checks, and requires its
  candidate to be dev's live model; it uploads the same file to prod's
  `models/` and its training bucket's `live/` and sets prod's Remote
  Config. A prod Training run's comparison is not needed to ship until
  prod has a gold set.
