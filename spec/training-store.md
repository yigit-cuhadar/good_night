# Training store

The copy of every night that trains the sound model and the phone's stage
estimate. Who may read it and how it is set up per project:
`spec/release.md`.

## What goes in

- A second bucket per project, `<project>-training`, with its own rules
  (`storage.training.rules`). A night is `training/{uid}/{day}/`:
  - `segments.zip`, the segments as recorded, written once;
  - `night.json.gz`, the manifest (`trainingManifest`): the night's times,
    stages, source and flags, the vitals without wrist temperature, each sound
    with its model and label, and the night log as written. No score,
    check-in, user's note, tags or alarm settings, nor the source's name,
    which can hold the user's ("Anna's Apple Watch").
- The log's `note` lines (iOS) go with it (the owner's choice): when the app
  came to the front and left it, interruptions, when it played a sound of its
  own, from which the alarm's time can be told, the microphone's modes and
  stops, the kind of audio route, the volume and iOS's error texts, which are
  in the phone's language. They hold no name, id or text of the user's. The
  consent and `legal/privacy.html` say so: a new kind of note must fit those
  words, or they change first.
- Every night goes, wearable-only and manual ones with a manifest alone. A
  night or clip deleted before upload still goes, and a night with Save clips
  off still sends its segments (the owner's choices). The consent, the Save
  clips row and the Night sounds banner say so.
- A client can never read it. Only the server deletes, with the account or in
  guest cleanup (`otherFiles` in `functions/src/config.ts`). Delete all nights
  leaves it, and what still waits, alone.

## Before the upload

- A tracked night's segments are packed into
  `<application support>/training/<day>/` with a copy of its log as it is
  kept, before its sounds are, which may delete files (`NightTrainingHold`). A
  night then not kept takes the hold back.
- The store takes one set of segments per day. A night that replaces another
  of its day drops what waits of it and packs its own; when the other's
  segments went up already, only its log and manifest go.
- Until the upload, the folder holds a second copy of the clips the user keeps,
  some 25 MB a night.

## Uploading

- `UploadTrainingNights` runs at launch once someone is signed in and at every
  return to the foreground, one run at a time, and only once onboarding is
  past the consent. It first queues every night of the last 30 days not queued
  yet. Nothing goes for an account being deleted
  (`spec/account-and-backup.md`).
- Wi-Fi only; over cellular once a night has waited 3 days.
- Each run builds a night's manifest again and uploads it when it changed, for
  7 days after it was created, so labels and a wearable's night merged in
  arrive; then the night is closed. A deleted night keeps its last manifest,
  or gets one of its log alone.
- The segments go once and their file is deleted at once. A refusal means they
  were written already and is not tried again.
- The next run deletes the folder of a closed night with nothing waiting, and
  of a day not queued. Clearing the phone on account deletion deletes the
  whole training folder.

## The model

Training is the forge's `forge_sound_training`; the app holds
`training/config.json`, the Training workflow and the `tools/` scripts.

- Google's YAMNet (Apache 2.0) with a new head over its frozen embeddings, for
  `snoring`, `cough`, `speech` and `noise`, exported as a Core ML sound
  classifier and as TFLite, which Android does not use yet. A clip is judged
  as the phone judges it: each label's highest confidence across windows, a
  kind from 0.6.
- It learns from the user's Help Puff learn answers at weight 1 and from the
  phone's own labels at a quarter (noise, and kinds at 0.9 or more), so that
  the many unasked clips do not outvote the answers.
- A clip the phone failed to classify gives no example of the model's, though
  a user's label still counts. Training reads the failure from the log's event
  line; the manifest's `sounds` have no such field.

## The gold set

- `gold/labels.json` in the training bucket: the nights chosen for it and a
  label per clip, kept out of the public repo as it names a uid. It is never
  trained on and only grows. Deleting the owner's account would take its
  nights' audio.
- Nights are added and labelled on a local page, with the owner's token:
  `GOOGLE_ACCESS_TOKEN="$(../../tools/google_token.sh)" python -m
  forge_sound_training label --config training/config.json --store
  gs://goodnight-dev-training --add training/<uid>/<day>`, then the URL it
  prints (keys 1-4 answer, space plays). The page answers only on localhost
  and every call carries the URL's token, so another open site can neither
  play a clip nor write a label.

## Training runs

- The workflow runs weekly on dev, and by hand on dev or prod. It is on macOS
  because it compares both models through SoundAnalysis, as the phone does, on
  the clips both classified.
- What cannot be read is left out and counted, never stopping the run. Without
  a gold set or anything to train on it makes no model and succeeds, its
  summary saying why.
- The repo is public, so the log and the artifact hold only the model files
  and the report's figures, never a uid, a night or audio, and errors print
  only a safe message or their type.
- Nothing it runs is fetched unpinned (actions and the forge by commit, Python
  packages by hash), and all of it is installed before it signs in, keyless,
  as a reader of the training bucket. It writes nothing back.

## Shipping a model

- A candidate beats the live model when its macro F1 on the gold set is
  higher. Nothing ships by itself: the owner approves the report first.
- `tools/ship_sound_model.sh dev <run id>` uploads the `.mlmodel` to
  `models/`, sets `sound_model` for iOS and then records it in the training
  bucket's `live/` as the next run's live model. It takes only a successful
  Training run of this repo's main, and refuses a candidate that did not beat
  the live one or was compared with another model than dev's live one.
- `tools/ship_sound_model.sh prod <dev run id>` ships what is live on dev, as
  the gold set is on dev and prod has none; a prod run's comparison is not
  needed.
- After a rollback in the console or the panel, `live/` still names the
  shipped model.
