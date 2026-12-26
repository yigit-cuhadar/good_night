# Account and backup

## What is backed up, and when

- There is no backup switch: every night and every kept clip goes to the
  server while the account exists.
- The device's own backup (iCloud, Android Auto Backup and device transfer)
  leaves out the drift database, as it holds imported HealthKit stages, the
  clips and the night logs (App Review 5.1.3(ii): no health data in iCloud);
  on Android through `android/app/src/main/res/xml/data_extraction_rules.xml`.
  The settings table is in that database: settings, too, come back from the
  server on a new phone.
- Nothing is sent, nights or settings, before the user agreed to the health
  data consent (`users/{uid}.healthConsent`); until then a guest only reads
  the cloud. Once the consent is read it is not read again for that user, and
  the next change sends all the device holds.
- `SyncBackup` runs once for each user that signs in, the launch's included,
  and reads the cloud first. After that it runs 2 s after the device's nights,
  synced settings or named mixes change and only sends. A run whose reading
  failed sends nothing, as it could send over what it did not read, and is
  tried again at the next return to the app.
- A night or deletion is sent only once the server's night of its day was read
  in the same run: another phone may have sent its own since. A run after a
  change reads only the days it is about to send. Offline they wait, never
  compared with Firestore's cache.
- A day only one side changed since they last agreed on it takes the change:
  the device's, whatever its clock says; the cloud's when its `updatedAt` is
  later, to the millisecond, else the device's goes back. A tombstone counts as
  a change: a cloud one deletes the night with its sounds, and the device's own
  then goes back once.
- On a day the two never agreed on, or both changed since, later says nothing:
  a new phone's Health import writes now what the account holds, and a
  check-in on a mistaken Start may come after the night that replaced it
  elsewhere. There what would be lost for good stays (`nightThatStays`): a
  night the phone measured or the user edited, then a wearable's with a
  check-in or tags, a plain wearable's, a manual one; of two alike the later,
  but the account's when a wearable's measurement is the same. The one that
  goes leaves its tags and check-in.
- Of two nights of other sleep (a nap, a mistaken Start) the one with more
  minutes asleep stays there, whole, as on one phone (`spec/tracked-night.md` ›
  One night per day). A deleted nap takes no other night of its day with it.
- A phone that still holds a night another one replaced takes the new one and
  drops what it holds of the old (`DropReplacedNight`). Should its own have
  changed too, by a check-in there, the same rule decides.
- A cloud night the app cannot read, as a later version may write, is never
  written over: the phone's of that day stays on the phone.
- A check-in note goes up to its first 2,000 UTF-16 units, as the rules count;
  the field takes no more.
- `cloud_copies` keeps per user what was last sent or taken, so only changes
  go. A cloud night older than the device's is sent again.
- Two phones measuring the same day under one account share the sounds' ids in
  the backup (by day, from `e000` up): the later night wins and the clips may
  mix. Not handled in v1, but removing a clip leaves another night's under the
  same id alone.

## Settings in the backup

- The user's choices sync (`spec/data-model.md`). Permission refusals,
  Health's connection, onboarding's progress and answers, tonight's tags and
  the sun's place stay on the device.
- A group the cloud changed is taken unless the device changed it too.
- Named mixes sync the same way, one by one, a deletion included. Only a run
  that reads the cloud takes one missing there as deleted; on a user new to
  the device the account's join the device's.

## First run for a user new to the device

A sign-in to another account, a new install, or a new guest after signing out:

- It reads from the server, never Firestore's offline cache, and stays due
  until everything was read once; until then nothing is sent. After a failure
  the next change or launch tries again.
- The account's settings replace the device's, as the "Use your existing
  account?" dialog says.
- Every night that stays over the cloud's is sent, and the kept clips are
  sent again. The previous user's clip backup is forgotten and left to guest
  cleanup.
- The account's profile (`users/{uid}.profile`) gives onboarding's answers,
  keeping the progress, so an account signed in from Welcome has its answers
  with its targets. The end of onboarding leaves the answers as stored, so it
  may come before this run or after it.

## Restored nights

- A cloud night on a day the device has none, or only a tombstone, is restored
  (`restored`, device only). Its report shows the summary's counts and "Listen
  to the night" for its kept clips, without the sound lane; a night with
  played sounds shows a lane of only their shaded bands and their line, or the
  played-all-night line.
- Its kept clips download with their events only when the day holds no sound
  events, those of a replaced night waiting for their backup's removal
  included; a failed download is not retried. Clips from before its session
  began are a replaced night's and stay out.
- A cloud night later than the device's live one replaces the summary only:
  the device's events and flags stay.

## Settings page

- The signed-in Account card names the sign-in method and when the last backup
  run that sent all it had to ended, "Not backed up yet" before the first. It
  is kept per user, so another account starts without one; a run before the
  consent, or one that failed, does not count.
- Export my nights shares `goodnight-export.zip`: `nights.csv`, one row per
  live night with bedtime and wake on the night's own clock and no score for
  an unscored night; and `nights.json`, each night as the backup keeps it
  (UTC times with their offsets) plus its vitals. No clips.

## Sign-in and email

- The screens are the app's own on the forge packages' cubits: the Keep your
  nights sheet (`AuthFormCubit`), the email page (`EmailAuthPage`,
  `EmailVerificationCubit`), Help and feedback (`FeedbackCubit`) and Delete
  account (`DeleteAccountCubit`).
- An Apple or Google ID that already has an account asks "Use your existing
  account?".
- Creating an account with email shows Check your email on the same page; only
  an opened link moves the flow on (onboarding to the paywall, Settings back).
  Use another email opens a sheet for the new address; Sign out instead starts
  a new guest. Leaving the page leaves the account linked and unverified.

## Deleting nights and the account

- A deletion counts for the user signed in when it was made. One made as a
  guest does not touch an account's nights: they come back to the phone, with
  their clips, at the next sign-in. One made while signed in, even offline,
  reaches the account at the next sign-in, whoever was signed in between
  (`deletedBy` in `cloud_copies`).
- Delete all nights goes through `DeleteNightAndSounds`: tombstones reach the
  backup, the clips' backup is deleted, the account and settings stay.
- Deleting an account holds the backup, the clips and the training store
  (`BackupHold`), cuts their uploads short and waits for the runs under way,
  so nothing reaches the server after the function deleted it. It waits 10 s
  at most: offline a write never ends, and the deletion then fails as offline.
- An account with Apple confirms, then signs in with Apple again, as its
  sign-in is revoked first. One whose sign-in is too old signs in again in a
  sheet.
- While a deletion runs (forge_account's `DeletionUnderway`) the router keeps
  the page, so the phone is cleared under it and a deletion that left only the
  sign-in offers Try again there.
- Once the server has deleted it, the phone is cleared too: every table, the
  night logs, the clips and what waits for the training store, so nothing goes
  to the next guest. Only the `settings` rows noting the system's microphone
  and location prompts stay, as those prompts will not show again. A night
  recording at that moment is not stopped.
- Account deleted then covers every other page, again after a relaunch, until
  Start again leads to Welcome: the `accountDeleted` row, written in the same
  transaction as the clearing.
- Account deletion and guest cleanup delete the user's cloud nights, clips and
  training-store nights. After a guest cleanup the device keeps its own.
