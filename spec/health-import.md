# Health import

Wearable nights from Apple Health and Health Connect, through `forge_health`.
Nothing is written to either.

## When it runs

- Only after the user connected Health, in Settings or in onboarding
  (`ConnectHealth`). The connection is kept in `settings` › `health`, as iOS
  never tells.
- At launch, at each return to the foreground and right after connecting
  (`HealthImportTrigger`); there is no background delivery. Runs never
  overlap: a call during one gets a single run after it (`ImportHealthNights`).
- It reads the last 30 wake days (`ImportHealthNights.days`). Health Connect
  gives only the 30 days before the app's first permission grant, unless the
  app also asks for `READ_HEALTH_DATA_HISTORY`, which it does not.

## Permission and status

- iOS never says whether read access was granted: read anyway, and an empty
  answer means no data. Settings › Health says Off until connected, then No
  data yet until a night has come, then Reading with the last read's source
  and time.
- On Android a refusal reads as Off and the sheet opens Health Connect.

## How a night is read

- A night is the longest run of sleep between 18:00 the day before and 18:00
  that day, joining pieces less than an hour apart. When several sources wrote
  the same night, the one with the most staged minutes is taken whole; sources
  are never added together. Its day is `nightDay`'s (`spec/night-store.md`).
- The `health` plugin's types differ: `SLEEP_IN_BED` is iOS only;
  `SLEEP_SESSION`, `AWAKE_IN_BED` and `OUT_OF_BED` are Android only.
- Stages map to awake, light (Apple's core), deep and REM. Unstaged sleep
  stays "asleep" and is drawn as a gap, as are stretches between samples. A
  night without light, deep or REM has no stage minutes.
- Bed time is the earliest in-bed time before the first sleep, counted as
  awake and as the latency. Without it the night starts at sleep and its
  latency is unknown: shown as "Not recorded" and scored as no wait.
- Awake minutes include the time in bed before sleep; time awake after onset
  does not. Awakenings count as for the phone, and the score is the phone's
  formula (`spec/sleep-analysis.md`).
- HRV is SDNN on iOS and RMSSD on Android: the two are not comparable.
- A night whose vitals cannot be read is written without them, and each later
  run reads the vitals of a held night that has none while the store still
  gives that night. No access to the vitals reads as none.

## Over a night the day already has

The same sleep is an overlap of at least half the shorter night (`sameSleep`).
Each decision is made again inside the write's transaction
(`NightRepository.upsert`), as are check-in and the report's seen flag, so an
import and the end of a night never undo each other (`importOver`):

- An edited night is never touched: the owner's edit wins.
- A manual night of the same sleep is replaced, keeping its tags.
- A phone night of the same sleep is merged: the wearable's times, stages and
  score, the phone's sounds, alarm and check-in. Not while the store has under
  half of it and less than three hours asleep, the watch taken off or still
  sending: the phone's stays, and merges once the rest is there. From three
  hours it is the night, the phone's session running on after a forgotten
  Stop.
- Of two of other sleep the longer stays, whole (`spec/tracked-night.md` › One
  night per day).
- A wearable night the store still gives unchanged is left as it is; a changed
  one is read again, keeping its check-in and what the phone heard. So is a
  longer one of other sleep the store gives in its place, when the first may
  have been a piece of the same night, read before the watch had sent the
  rest (`_mayBeOf`).
- A phone night ending on a day that holds a Health night merges the same way
  (`keepOver`). A merged night keeps its phone session's start, so recovery at
  launch leaves that log alone and deletes any other log of the day.

A night the day before or after holds is skipped (`_heldBeside`). The store's
nights are filed by the phone's time zone of now, so after a flight a past one
falls on a neighbour's day; a tracked night keeps the day it had where it was
slept. One first read after the flight takes no day of a night that, on that
night's clock, was another's.

A deleted night stays deleted, on the days beside its own too. The import never brings back a wearable's night
that ended before its day's wearable or merged night was deleted, nor one of
the same sleep as a deleted phone night. A deleted mistaken Start of other
sleep, or a deleted manual night, does not keep the watch's night out.

## In the report

- The source reads "Apple Watch · via Apple Health", the name being the
  samples' source; on Android that name is a package name. "Sources" opens
  what the watch measured and, for a merged night, that the sounds came from
  the phone.
- The REM lane shows only when the night has REM. Lowest heart rate and heart
  rate variability show when the store has them.
- A wearable's night replays on its first report as a phone night does.
