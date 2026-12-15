# Health import


- `forge_health` gains sleep sessions with stages and the night's vitals,
  with its fake. The `health` plugin (14.0.0) types per platform:
  `SLEEP_IN_BED` iOS only; `SLEEP_SESSION`, `AWAKE_IN_BED` and
  `OUT_OF_BED` Android only; asleep, awake, deep, light, REM and unknown
  on both. HRV is SDNN on iOS and RMSSD on Android, so the two are not
  comparable. Untried on a device.
- The night is the longest run of sleep between 18:00 the day before and
  18:00 that day, joining pieces less than an hour apart. When several
  sources wrote the same night, the one with the most staged minutes is
  taken whole; sources are never added together.
- Stages map to awake, light (Apple's core), deep and REM; unstaged sleep
  stays "asleep".
- Health Connect only gives the 30 days before the app's first
  permission grant, unless the app also asks for
  `READ_HEALTH_DATA_HISTORY`, with the other read permissions and only
  where `FEATURE_READ_HEALTH_DATA_HISTORY` is available.
- Import runs at launch and each time the app returns to the
  foreground, one run at a time, and once right after the user connects
  (`HealthImportTrigger`); there is no background delivery in v1. Runs
  never overlap: a call during one gets a single run after it
  (`ImportHealthNights`), and Settings › Health reads its status again
  after each. It
  reads the last 30 wake days (`ImportHealthNights.days`) and only after
  the user connected Health in Settings (kept in `settings` › `health`,
  as iOS never tells). Onboarding's Health step (feature 14) connects
  through the same `ConnectHealth`.
- iOS never says whether read access was granted: read anyway, and an
  empty answer means no data. Settings › Health says Off until
  connected, then No data yet until a night has come, then Reading with
  the last read's source and time (W1 A, W2 A). On Android a refusal
  reads as Off and the sheet opens Health Connect.
- A wearable's night belongs to the day forge_health files it under: the
  local date of the wake, the next day for a wake after 18:00. Its bed
  time is the earliest in-bed time before the first sleep (an iPhone
  records it), counted as awake and as the latency; without in-bed time
  the night starts at sleep and its latency is unknown, shown as "Not
  recorded" and scored as no wait. Stretches between samples are not
  measured (a gap in the chart); unstaged sleep is drawn as a gap too,
  and a night with no light, deep or REM has no stage minutes. It is
  scored by the phone's formula (forge_sleep's `fullScore`), awakenings
  counted as for the phone (at least two minutes awake). Its awake
  minutes include the time in bed before sleep; its time awake after
  onset does not.
- An imported night is saved with its vitals (`night_vitals`). Over the
  day's night (`importOver`): an edited night is never touched (the
  owner's edit wins); a manual one is replaced; a phone night of the same
  sleep is merged: the wearable's times, stages and score, the phone's
  sounds, alarm and check-in (source merged); a phone night of other
  sleep (a nap, a mistaken Start) is left alone; a wearable night the
  store still gives unchanged (times, timeline, source) is left as it
  is, otherwise it is read again, keeping its check-in. A phone night
  ending on a day that holds a Health night merges into it the same way
  (`keepOver`, Tracked night). The same sleep is an overlap of at least
  half the shorter night. Each decision is made again inside the write's
  transaction (`NightRepository.upsert`), as are check-in and the
  report's seen flag, so an import and the end of a night never undo
  each other. A merged night keeps its phone session's start, so
  recovery at launch leaves that log alone and deletes any other log of
  the day. A log from before evening wakes moved to the next day counts
  as kept when its night is on its wake date. A night whose vitals read
  fails (other than no access, which reads as none) is written without
  vitals; each later run reads the vitals of a held wearable or merged
  night that has none while the store still gives that night (the last
  30 wake days).
- A deleted night stays deleted: the import never brings back a
  wearable's night that ended before its day's wearable or merged night
  was deleted (the tombstone's time and times), nor one of the same sleep
  as a deleted phone night; a deleted mistaken Start of other sleep, or a
  deleted manual night, does not keep the watch's night out. The rule is
  applied inside the write's transaction, as for a tracked night
  (Tracked night), so a delete during an import or a keep holds. Its
  vitals go with it. A merged night's tombstone keeps its phone
  session's start, so its log is deleted with it.
- Source labels: the report's SourceNote reads "Apple Watch · via Apple
  Health", the name being the samples' source (W3 A), and its link
  "Sources" opens a sheet of what the watch measured and, for a merged
  night, that sounds came from the phone (drawn from existing
  components; the canvas does not draw it). A Journal row names the same
  source. The report adds Lowest heart rate and Heart rate variability
  when the store has them (iOS SDNN, Android RMSSD). A wearable's night
  replays on its first report like a phone night, decided once on the
  first list that holds it. On Android the source
  is a package name until the Android pass (feature 19).
- The stage chart gets a REM lane under Awake only when the night has
  REM, in the canvas's REM colour (`stageRem`, #7DB3F2), which the studio
  does not have yet.
