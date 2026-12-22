# Account and backup

## What is backed up, and when

- There is no backup switch: every night and every kept clip goes to the
  server while the account exists.
- Nothing is sent, nights or settings, before the user agreed to the health
  data consent (`users/{uid}.healthConsent`); until then a guest only reads
  the cloud. Once the consent is read it is not read again for that user, and
  the next change sends all the device holds.
- `SyncBackup` runs once for each user that signs in, the launch's included,
  and reads the cloud first. After that it runs 2 s after the device's nights,
  synced settings or named mixes change and only sends.
- The later `updatedAt`, to the millisecond, wins, a tombstone included. A
  cloud tombstone later than a live night deletes the night with its sounds; a
  newer one of the device goes back once.
- `cloud_copies` keeps per user what was last sent or taken, so only changes
  go. A cloud night older than the device's is sent again.
- Two phones measuring the same day under one account share the sounds' ids in
  the backup (by day, from `e000` up): the later night wins and the clips may
  mix. Not handled in v1.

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

- The account's settings replace the device's, as the "Use your existing
  account?" dialog says.
- Every night the cloud does not hold later is sent, and the kept clips are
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
  events; a failed download is not retried.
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

- Delete all nights goes through `DeleteNightAndSounds`: tombstones reach the
  backup, the clips' backup is deleted, the account and settings stay.
- Deleting an account holds the backup (`BackupHold`) and waits for a run
  under way, so nothing reaches the server after the function deleted it. The
  clips' backup sends nothing for a held user either.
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
