# Night store


- A night belongs to the local date of its final wake, or the next day
  for a wake after 18:00 (`nightDay`), the same for the phone and a
  wearable, so an evening nap and the night after it are a day apart.
  The wake is the end of the last sleep: a wearable's last sleep sample,
  the phone's last light or deep stretch (its Stop when it has no
  stages), so a day sleeper's Stop a while after waking files the night
  on the watch's day. A
  manual night keeps the wake day the user picks. One night per day; a
  second sleep the same day is ignored in v1.
- Editing a tracked night trims its start or end and recomputes it from
  the kept epochs. The owner's edit wins over any later import.
- Deleting a night deletes its epochs, events, clips and vitals, and a
  tracked night's log with its sound files. Its tombstone keeps only the
  day, start and end and source; a log belongs to the deleted phone
  night with its start. The row goes first; what fails after it is
  settled at the next launch, which deletes the logs of deleted nights
  before recovery and never keeps their nights again, even under a
  manual night added since (`spec/tracked-night.md`), and after
  recovery deletes the sound events of every day without a phone or
  merged night (`spec/sound-events.md`).
- A manual night is entered as its wake day and its bed and wake clock
  times (defaults: today, the target bed time of `spec/alarm.md`
  and the wake target). A bed time from noon on
  is on the evening before the wake day, an earlier one on the wake day
  itself, so a bed after that morning's wake is refused. A night lasts at
  most 16 hours and cannot end in the future; the sheet shows these as
  the fields change, and the use cases check again on save.
- Only a manual night is edited from the Journal; a new wake day moves
  it there if that day is free.
- Every night can be deleted: by swipe on its Journal row, and from its
  report (a manual night also from its sheet). Deleting asks once, in a
  dialog, and cannot be undone; the report then closes. A night not kept
  has no Delete, and a stored night is never running or finishing.
- A Journal month's averages are its nights' mean score and mean time
  asleep, rounded; nights without a score are left out of the score's.
  A tracked night's row opens its report.
- The database file (`good_night.sqlite`) is created if new and flagged
  out of iOS backup on every open, as a restore can clear the flag,
  through forge_device's `BackupExclusion`: a few lines of platform
  channel in a package every app has, rather than a third-party plugin.
