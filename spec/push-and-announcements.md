# Push and announcements

Announcements from the panel, through `forge_messaging` and the functions
`sendAnnouncement`, `sendScheduledAnnouncement` (a Cloud Tasks queue) and
`cancelAnnouncement`.

## Who gets one

- Topics are `announcements_<language>` and, once the entitlement is known,
  `_free` or `_premium`. The language is that of the app's strings
  (`currentLocale`); the device leaves the other languages' topics.
- The app never asks for notifications for them: `AnnouncementsFollower` reads
  the access at launch and on every resume and follows once the alarm's or the
  reminder's ask allowed it, and again when the language or the entitlement
  changes. A follow that failed, or found no APNs token yet, is tried at the
  next resume.
- FCM auto-init is off in `Info.plist` and the manifest until the first
  follow, so an install that never allowed notifications has no push token.
- A new language is added to `announcementsConfig` in
  `functions/src/config.ts` and the three functions deployed.

## Showing one

- They are normal, audible pushes. Android has a channel of its own,
  `announcements` (high importance, the manifest's FCM default).
- One arriving with the app in front shows as local notification 300. Ids in
  use: bedtime 100 to 113, trial 200, Android's services 7301 to 7303.
- iOS's `AppDelegate` must stay the notification centre's delegate: it
  forwards every event to each plugin, and each answers only its own
  (`forge_alarm`, `flutter_local_notifications`, `firebase_messaging`).

## Tapping one

- A link can open Journal, Insights, Sounds, Settings or the Sounds tab with
  one catalog theme picked (`/sounds?theme=<id>`, downloaded first when
  missing). No link, an unknown path and the paywall go to Tonight: the router
  shows the paywall only to a user without the entitlement, who sees it
  already. The rules are `announcementDestination`
  (`lib/app/announcement_taps.dart`).
- A tap that launched the app waits for the splash to end, then is decided
  once. It is dropped, never deferred, while the user is known not to be
  entitled or any open page is onboarding, the paywall, Account deleted,
  Delete account, Night setup, Sleep mode or Morning check-in: a night ends in
  the check-in and report the user came for.
- The reminders' taps open the app as it is.

## Device records

- Every install, guests included, writes `users/{uid}/devices/{installId}`
  (`DevicesModule`): at launch, after each sign-in and on a new token, when
  something changed or a day passed.
- Every sign-out first clears this install's token from that user's record,
  best effort within 3 s. Deleting the account or guest cleanup deletes the
  records with the user document.

## The panel's page

- It sends to the app's languages and to Everyone, Free or Premium. The sound
  themes it offers are read once per panel session: reload the panel after
  publishing a catalog.
