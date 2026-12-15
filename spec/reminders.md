# Reminders

The bedtime reminder. Its copy is in `content/notifications.txt`.

## What is planned

- One local notification each evening, 15, 30 (default), 45 or 60 minutes
  before the target bed (`spec/alarm.md`), which uses Settings' default
  window, never one night's chip. Every day, with no day picks. It is not
  time-sensitive, so Focus holds it back.
- The next 14 evenings are planned as one-off notifications, each with its own
  bed time and goal in the text (`planBedtimeReminders`). An evening's bed
  falls on that day from noon on, else on the next: 00:30 belongs to the
  evening before. Each evening keeps its id, 100 + its day modulo 14, so that
  planning again replaces it.
- They are planned again at launch, on every resume after following the time
  zone, on a change of the switch, lead time, window, targets or language, and
  when a night is found running, ends or is discarded.
- A running night leaves out every reminder before it could end itself, 14
  hours after Start: tonight's, and none of the next evening's.
- Unreadable reminder or alarm settings are the defaults; an unknown
  permission or targets leave the planned ones as they are.
- Cancel them by their own ids, never with `forge_notifications`' `cancelAll`,
  which would also take a ringing alarm's notification.
- Android schedules them exactly, without a prompt, through `USE_EXACT_ALARM`.

## On or off

- The switch stores nothing until the user flips it; until then the reminder
  is on exactly while notifications are allowed. A flip is kept whatever the
  permission.
- Turning it on when never asked asks the system at once. Refused, it stays on
  and a "Notifications are off" sheet offers Turn on.

## Notifications refused

- Refused means asked and not allowed; the alarm's asks set the same "asked"
  marker. iOS asks only once, so Turn on opens the app's page in the system
  settings.
- In Settings a line under the reminder's row says it cannot show, unless the
  reminder is turned off.
- In onboarding, a refusal at the alarm step opens the nudge on a
  "Notifications are off" panel with Turn on and Not now. Back with
  notifications allowed, the reminder is on and the step moves on; Not now
  moves on with it off. With them already allowed the step is skipped and the
  reminder is on.
