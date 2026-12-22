# Data model

## On the device

SQLite (`lib/core/database/app_database.dart`) is the source of truth.

- `nights`: one per `day`, the local date of the final wake.
  - Times: start and end with their UTC offsets; a merged night's phone start.
  - Source (phone, health, merged, manual) and the wearable source's name.
  - Figures: minutes asleep and awake, latency, awakenings, efficiency,
    minutes per stage (REM a wearable's only), the stage timeline, the score
    with its parts and `scoreVersion`.
  - Alarm: set time, window, rang at, snoozes.
  - Check-in: mood (1-5), note, factor tags.
  - Sounds: snoring minutes, coughs, talking, mean noise; when the app's own
    sounds played.
  - The day's sunrise, sunset, civil dawn and civil dusk; null in polar day or
    night or with no place known.
  - Flags: partial, edited, interrupted, low signal; report seen and restored
    (both device only).
  - `updatedAt`, `deleted`.
- `sound_events`: per night, time, kind (snoring, cough, speech, noise),
  length, peak level, the classifier's confidence and model, the user's label,
  the clip file and whether it was deleted or backed up, and `nightDeleted`
  for the events of a deleted night kept until their backup is removed. Device
  only, but for what the backup and the training store take.
- `night_vitals`: per night, what the health store gave: mean and lowest heart
  rate, HRV, breathing rate, oxygen, wrist temperature. Device only.
- `training_uploads`: the nights queued for the training store, one per day:
  when queued, whether its segments wait or went up, when its manifest first
  went up and the hash of the last one. Kept once done, so a day is never
  queued twice. Device only.
- `named_mixes`: the user's named mixes: id (20 letters or digits), name,
  theme, layers with volume and frequency, made at.
- `cloud_copies`: what the device and the backup last agreed on, for one user,
  whether its first reading of the backup is still due, when its last full
  backup ended, and who made each deletion held when the user changed. Device
  only.
- `settings`: one row per group, its value JSON.

| `settings` key | Holds |
|---|---|
| `targets` (synced) | sleep goal and wake time; no bed, which is computed (`spec/alarm.md`) |
| `alarm` (synced) | snooze, snooze limit, smart window |
| `sounds` (synced) | Save clips |
| `reminder` (synced) | the bedtime reminder's switch and lead time |
| `haptics` (synced) | the Haptics switch |
| `soundscape` (synced) | the mix to open on: `theme`, `layers` with volume and frequency, `named` (the named mix it is, if any), `timerMinutes` (0 for all night) |
| `health` | whether Health is connected, and its last read |
| `sun`, `location` | the place the sun is taken from; a refused location request |
| `microphone` | refusals since it was last granted |
| `onboarding`, `profilePending` | progress and answers; a profile still to be sent |
| `language` | the language picked; null follows the phone |
| `soundCatalog`, `nightSounds` | the sound catalog settled on; when the sounds played in the last night |
| `tonightTags`, `firstNight` | tonight's tags; that `first_night` was logged |
| `accountDeleted` | that Account deleted still shows |

Files, outside the device's own backup: the night logs with their 30-second
epochs, the clips, and what waits for the training store (`training/<day>/`).

## Firestore, per user

The owner reads and writes their own documents; `firestore.rules` checks the
fields and sizes. No client deletes any of them but a named mix.

- `users/{uid}`: `settings.analyticsConsent`; `healthConsent` (version and
  server time), which is never removed once stored; `profile`, only beside the
  consent (sleep goal, target bed and wake, onboarding's answers, sex and
  birth year optional).
- `users/{uid}/nights/{day}`: the `nights` row, id `yyyy-mm-dd`, without the
  device-only flags. No epochs or vitals. A tombstone keeps its source, start,
  end and `updatedAt`.
- `users/{uid}/nights/{day}/sounds/{id}`: an event whose clip is kept, with
  `deleted`, and its `model` and `label` when set.
- `users/{uid}/settings/{group}`: a synced group, its JSON in `value`;
  `soundscape` in fields of its own.
- `users/{uid}/mixes/{id}`: a `named_mixes` row: `name`, `theme`, `layers`,
  `createdAt`. The owner deletes it with the mix.
- `users/{uid}/feedback/{id}`: `forge_support`'s message. The owner only
  creates; an admin reads all and changes only the status. Its
  `replies/{requestId}` are written by `sendSupportReply` and read by admins.
- `users/{uid}/devices/{installId}`: the install's model, platform, OS and app
  version, `lastSeenAt` and, once it has one, its push token. Written by the
  app, read by admins only.

A rules evaluation may use at most 1,000 expressions, so the rules limit the
number of items in a list without checking each one.

## Firestore, written by the server only

- `entitlements/{uid}`: the Premium record (`premium`, `expiresAt`,
  `productId`), rewritten from RevenueCat's API by `revenueCatWebhook` after
  each event and by the panel's grant, revoke and sync. The owner may read it;
  the app does not and nothing gates on it, as the store is the entitlement's
  one source. Deleting the account deletes it; guest cleanup keeps a guest
  that has one.
- `revenueEvents/{id}`: each RevenueCat event received, counted by the
  Dashboard. No client reads it. Deleting the account clears its `appUserId`.
- `dashboard/{id}`: the Dashboard's reports, read by admins.
  `dashboardRevenue/{day}`: their revenue inputs; no client reads it.
- `announcements/{requestId}`: each announcement sent or scheduled, read by
  admins.

## Cloud Storage

- `users/{uid}/clips/{day}/{id}`: the clip of that sound, for its owner only.
- `models/` and `sounds/`: the sound models and the sound library; any
  signed-in user reads, no client writes.
- The training bucket, `<project>-training`
  (`storage.training.rules`): the owner only creates, and only the server
  reads and deletes. `training/{uid}/{day}/segments.zip` is written once;
  `night.json.gz`, its manifest, can be written again for 7 days after its
  creation.

## Sync

Last write wins per night by `updatedAt`, and a deleted night keeps a
tombstone. Guests sync too, once the consent is given
(`spec/account-and-backup.md`); only a linked account gets its nights back on
another install. A night restored from the cloud has its summary and its kept
clips, without epochs.
