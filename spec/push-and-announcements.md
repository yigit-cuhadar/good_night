# Push and announcements


The owner's picks (2026-12-11), features 27 and 28, on
`forge_messaging` and `forge_admin`'s Announcements:

- Normal, audible pushes, as GetWorkout's. One topic per language;
  audiences Everyone, without the entitlement and with it.
- No ask of its own: the app follows the topics once the existing asks
  (the alarm's, the reminder's) allowed notifications.
- A tap can open Tonight, Journal, Insights, Sounds, Settings, the
  paywall or one chosen sound theme, and never opens over Sleep mode,
  Night setup, a ringing alarm or check-in.
- Android: a channel of its own, `announcements`.
- Every install, guests included, writes `users/{uid}/devices/{installId}`;
  the admin user page lists them; signing out clears the push token.
- iOS needs the APNs auth key in both Firebase projects; it is uploaded
  (Operations).

Built (features 27 and 28), as GetWorkout's:

- Topics: `announcements_<language>` and, once the entitlement is known
  (forge_purchases, the router's `EntitlementGate`), `_free` without it or
  `_premium` with it, the audience names forge_functions fixes. The
  language is the app's strings' now (`currentLocale`), so a phone in a
  language without strings yet follows English; the device leaves the
  other languages' topics the app has strings for.
- `AnnouncementsFollower` reads the notification access at launch and on
  every resume (an iOS or Android permission dialog ends in one, as does
  a change in the phone's settings) and follows once allowed, again when a
  language is picked, the phone's changed or the entitlement changes. A
  follow that failed or found no APNs token yet (`Ok(false)`) is tried at
  the next resume. It never asks. FCM auto-init is off in `Info.plist` and
  the manifest until the first follow, so an install that never allowed
  notifications has no push token.
- Android: channel `announcements` ("News from GoodNight", high
  importance: sound and a banner, like iOS's), created at start beside
  `bedtime` (`LocalNotifications`' `otherChannels`) and FCM's default in
  the manifest, with the crescent icon. A push arriving with the app in
  front shows as local notification 300 on it (ids in use: bedtime
  100-113, trial 200, Android's services 7301-7303).
- iOS: `aps-environment` (development; distribution signing makes it
  production) and the `remote-notification` background mode. The
  AppDelegate keeps the notification centre's delegate: firebase_messaging
  does not replace a FlutterAppDelegate, which forwards every event to
  each plugin, and each answers only its own (forge_alarm's Snooze and
  Stop, flutter_local_notifications' reminders and announcements in
  front, firebase_messaging's pushes).
- Taps, a push's or one shown in front, reach `NotificationTaps`
  (`AnnouncementTaps`, `lib/app/announcement_taps.dart`); the reminders'
  taps (`bedtime`, `trial`) still open the app as it is. A tap that
  launched the app waits for the splash to end, then is decided once, on
  the pages open: dropped, never deferred, while the user is known not to
  be entitled or any open page is onboarding, the paywall, Account
  deleted, Delete account, Night setup, Sleep mode (the ringing alarm is
  in it) or Morning check-in; dropping is leaner than holding a tap for
  the end of a night, which ends in check-in and the report the user came
  for. Otherwise the link opens Journal, Insights or Sounds (gone to),
  Settings (pushed, unless open) or the Sounds tab with one catalog theme
  picked (`/sounds?theme=<id>`, as a tap on its chip: downloaded first
  when it is not on the device, then the id leaves the location so the
  same link works again); no link, Tonight, an unknown path and the
  paywall go to Tonight: the router shows the paywall only to a user
  without the entitlement, who sees it already.
- Device records: forge_messaging's `DevicesModule` for every signed-in
  user, guests included, at launch, after each sign-in or switch and on a
  new token, written when something changed or a day passed; every
  sign-out first clears this install's token from that user's record
  (best effort, 3 s). Rules accept exactly forge_messaging's fields;
  admins read them. Deleting an account or a guest's cleanup deletes them
  with the user document (`recursiveDelete`), so `functions/` needed no
  change for them.
- Panel: People › Announcements (forge_admin's), to the languages the app
  has strings for, audiences Everyone, Free and Premium, opening Tonight
  by default or Journal, Insights, Sounds, Settings, the paywall or a
  sound theme picked from the published catalog (read once per panel
  session through `soundsOverview`; reload the panel after publishing a
  catalog). Functions `sendAnnouncement`, `sendScheduledAnnouncement` (a
  Cloud Tasks queue) and `cancelAnnouncement` take `announcementsConfig`
  (the app's languages; a new language is added there and the three
  functions deployed).
