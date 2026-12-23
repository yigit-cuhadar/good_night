# Tracked night

## Tonight

- Tonight shows last night's card as soon as today's night has ended, even
  before the wake target, until 18:00, and the evening card otherwise. Until
  an hour before the wake target, the evening card's last night is
  yesterday's. The card's button reads Check in until the night is checked in,
  then See my night.
- A night the app was killed in counts as ended there only from the start of
  Settings' smart window before the wake target (the target itself with the
  window off), whatever the alarm's time and checked in or not: until then
  Start sleep is there to sleep on in a new night, and its report opens from
  the Journal. The new night sets or cancels the alarm still set, and the day
  goes by One night per day. Merged with a watch's night it counts as finished
  at once: no Start sleep.
- Start sleep shows only while the phone measures (`GetMeasurement`). With the
  microphone refused, a line in its place says where the nights come from (the
  watch, with its source named, or the Journal) and offers to allow the
  microphone (`AllowMicrophone`). Tonight reads the measurement again after it
  and on every return to the app.

## Night setup and Sleep mode

- Night setup holds the alarm, the sounds and the tags and shows where to put
  the phone: on the mattress by the pillow, face down. The charger is asked
  for, never required.
- Sleep mode is dark and nearly still, and the phone may lock.

## Ending a night

- The alarm's stop or holding to end runs the analysis behind Morning
  check-in, which opens at once; then comes Night report. Letting go early
  keeps the night going.
- A session under 20 minutes (`Night.shortest`) offers to discard itself. Kept,
  it shows its times only, with no score.
- If ending fails, check-in offers the way back to Tonight and the night is
  finished at the next launch.
- A night paused by an interruption but ended normally is reported and scored
  as usual; the pause is a gap in its stages.

## Night report

- A report's first open replays its night; a tap skips it.
- It names its source and marks phone stages as estimated. "How we measure"
  explains movement and sound and says the result is an estimate, not a
  diagnosis (App Review 1.4.1).

## Nights the app was killed in

- Only such a night is interrupted: no score, as its wake is unknown, and the
  report says where it stopped. At launch it is recovered, analysed and kept
  like any other. Its sounds are classified first, so it is stored seconds
  after launch; Tonight and the Journal follow the store.
- At launch an ended log started in the last three days whose night is not
  stored and was not deleted is analysed and kept by the rules below, so a
  kill between stopping and saving, or a failed save, loses nothing.
- A night being discarded is neither: its log is marked (`<log>.discarded`)
  before capture stops, and a marked log is deleted at launch, not recovered.
  The stop waits for the night's sounds to be classified, which iOS does only
  in the foreground, so the app can be ended in between. A marked log that
  cannot be deleted stays marked, out of recovery. One whose session still
  runs (Android, the engine ended before the stop) only loses its mark: that
  night records on without its alarm, which the discard cancelled first.

## One night per day

- Over a night of the same sleep (`sameSleep`), a tracked night replaces a
  manual one, keeping its tags, and merges into a Health one
  (`spec/health-import.md`). A tracked one stays, and so does a merged one,
  unless its phone session was over before and is shorter: a mistaken Start
  the watch's night covers.
- One the watch has under half of, and less than three hours asleep
  (`Night.pieceOf`), stays the phone's, with what the user said of the watch's
  piece: merged, it would count as short as the piece, and a nap could take
  its day.
- Of two nights of other sleep (a nap, a mistaken Start) the one with more
  minutes asleep stays, whole, and the first when they are as long
  (`longerNight`, which the Health import and the backup follow too). But:
  - a session without the mattress (`lowSignal`) counts all its minutes as
    sleep, so it never stays over a night of three hours or more that was
    measured or added by hand;
  - a Health one never takes the place of an edited one, nor of one on whose
    clock it is another day's (`spec/health-import.md`).
- What the phone holds of a replaced night goes as a deleted night's does: its
  log, clips, sounds and their backup, and what waits for the training store
  (`DropReplacedNight`). Its check-in and tags are not the new night's. It
  leaves no tombstone, which would hold the new night out.
- A new night not kept still goes through check-in and report, and leaving
  that report says that the day already has one. One ended from the alarm's
  notification or recovered at launch has no such report, so nothing is said.
  Its log goes with its clips; one that stays is deleted by the next launch's
  recovery.
- Recovery follows the same rules, and never keeps a log that ended before its day's tracked, merged or
  Health night was deleted: it is that night's, or one not kept beside it. A
  night that ended after the deletion is recovered as usual, and so is one
  that ended before the deleted night began, as it came first and its save
  failed.
- Recovery never replaces a manual night written after the log ended, and
  deletes the log: a manual night overwrites the tombstone, so the log may be
  a deleted night's or one not kept, and the user's later entry wins.
