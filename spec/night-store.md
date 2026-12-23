# Night store

## The day of a night

- A night belongs to the local date of its final wake, or to the next day for
  a wake after 18:00 (`nightDay`), the same for the phone and a wearable, so
  an evening nap and the night after it are a day apart.
- The wake is the end of the last sleep: a wearable's last sleep sample, or
  the phone's last light or deep stretch (its Stop when it has no stages), so
  a day sleeper's Stop a while after waking files the night on the watch's
  day. A manual night keeps the wake day the user picks.
- The date is the one on the clock where the phone measured it, and stays so
  after a flight. A wearable's is on the clock of the phone when it reads the
  store (`spec/health-import.md`).
- One night per day. Which of two stays: `spec/tracked-night.md` › One night
  per day.

## Manual nights

- Entered as a wake day with bed and wake clock times; the defaults are today,
  the target bed (`spec/alarm.md`) and the wake target. A bed time from noon
  on is on the evening before, an earlier one on the wake day itself.
- It lasts at most 16 hours (`longestManualNight`), cannot end in the future
  and needs a free day. The sheet says so as the fields change, and the use
  cases check again on save.
- Only a manual night is edited, from the Journal. A new wake day moves it
  there if that day is free and leaves a tombstone on the old one.

## Deleting

- Every night can be deleted, from its Journal row or its report. It asks once
  and cannot be undone. A night not kept has no Delete.
- The night's row goes first, then its events and clips, their backup, its
  vitals and its log (`DeleteNightAndSounds`, `spec/sound-events.md`). Its
  tombstone keeps only the day, start, end and source, and a merged night's
  its phone session's start, as a log belongs to the deleted phone night with
  its start.
- What fails after the row is settled at the next launch: it deletes the logs
  of deleted nights before recovery and never keeps their nights again, even
  under a manual night added since (`spec/tracked-night.md`).

## Journal and file

- A month's averages are the mean score and mean time asleep of its nights;
  nights without a score are left out of the score's.
- The database file is flagged out of iOS's backup on every open, as a restore
  can clear the flag (`forge_device`'s `BackupExclusion`).
