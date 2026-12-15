# Reminders


The bedtime reminder, picked in `design/canvas/reminders.html` and drawn
in the studio (Settings, Bedtime reminder · lock screen, onboarding's
Bedtime nudge and Plan summary). Its copy is in
`content/notifications.txt`.

- One local notification each evening, a lead time before the target
  bed time: 15, 30, 45 or 60 minutes, 30 by default. Target bed = wake
  target − smart window − sleep goal (the goal counts to the window's
  start, `spec/alarm.md`); with the window Off, wake − goal. Wake
  07:00, window 30 minutes, goal 8 h: bed 22:30, reminder 22:00.
- The next 14 evenings are planned as one-off notifications, each with
  its own bed time and goal in the text, and planned again whenever the
  wake target, window, goal, lead time, switch or permission changes
  and when the app opens. Every day; no day picks. Not time-sensitive,
  so Focus holds it back. A tap opens the app on Tonight.
- Once a night is running, that evening's reminder is cancelled.
- Reminders are cancelled by their own ids, never with
  `forge_notifications`' `cancelAll`: it would also take a ringing
  alarm's notification.
- On by default whenever notifications are allowed: the switch stores
  nothing until the user flips it, and until then the reminder is on
  exactly when notifications are allowed. A flip is kept either way,
  whatever the permission.
- Onboarding: with notifications already allowed at the alarm step, the
  reminder step is skipped, the reminder is on and the plan summary
  lists "Bedtime reminder at 22:00". Otherwise the step asks; refused
  on the step, its panel points to Settings › Notifications, where the
  row is.
- Notifications refused at the alarm step (iOS asks only once): the
  reminder step shows a "Notifications are off" panel straight away,
  "You turned them off at the alarm. Turn them on in iOS Settings and
  the nudge comes at 22:00." with Turn on, which opens the app's page in
  iOS Settings, and Not now. When the app is back and notifications are
  allowed, the reminder is on and the step moves on; Not now moves on
  with it off.
- Tonight has no Bedtime sheet: its card shows the computed bed time
  (`spec/alarm.md`) and nothing on it sets the bed time or the
  reminder.
- Settings: a Notifications section after Alarm and before Apple Health
  (SO A) with one row, "Bedtime
  reminder" and the reminder's clock time (22:00), or Off. It opens a
  sheet with the switch row ("At 22:00") and the lead times, each with
  that evening's time; a lead time picks on a tap and closes the sheet,
  and the lead times are dimmed while the switch is off (decided).
- Notifications refused: under the row "Notifications are off: the
  reminder can't show." with Turn on, which opens the app's page in iOS
  Settings. Turning the switch on keeps it on and opens a "Notifications
  are off" sheet with Turn on and Not now. Once notifications are
  allowed, the evenings are planned and the line goes.
- Built (feature 17): the window is Settings' default window, never one
  night's chip. An evening's bed falls on that day from noon on, else on
  the next (00:30 belongs to the evening before); each evening keeps its
  notification id, 100 + its day modulo 14, so planning again replaces
  it. "Once a night is running" leaves out every reminder before that
  night could end itself (14 hours after Start), so a night started in
  the evening takes tonight's, and last night's takes none of today's.
  Planned at launch, on every resume (after following the time zone),
  on each change of the switch, the lead time, the default window or
  the targets, and from Sleep mode when a night is found running, ends or is
  discarded. Unreadable reminder or alarm settings are the defaults; an
  unknown permission leaves the planned ones as they are.
- The permission is `forge_notifications`' (iOS and Android); the
  alarm's own asks note themselves in the same "asked" marker. Refused
  means asked and not allowed; the line shows only while the reminder is
  not turned off. Turning the switch on when never asked asks the system
  first, with no explaining step of the app's. A tap opens the app as it
  was (a cold start on Tonight); there is no tap route.
- Android: channel `bedtime` ("Bedtime reminder", default importance),
  small icon `res/drawable/ic_notification.xml` (a crescent). The
  manifest declares `USE_EXACT_ALARM`, granted at install, so
  `forge_notifications` schedules the reminders exactly; no prompt.
