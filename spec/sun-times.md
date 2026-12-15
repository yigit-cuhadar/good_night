# Sun times

Sunrise and sunset are computed on the phone (`forge_sun`); no service is
called.

## The place

- The location is approximate only, by the owner's choice: reduced accuracy
  and while in use on iOS, `ACCESS_COARSE_LOCATION` alone on Android. It stays
  on the device; only a day's sunrise, sunset, civil dawn and civil dusk go
  with a night.
- It is looked for at launch and at each return to the app: with location
  allowed a fresh fix, else the last fix while location stays allowed, else
  the time zone's main city from the bundled time zone database. A UTC offset
  alone would put Lisbon's sunrise more than half an hour early. Estimated
  times are written "about 08:13".
- A zone with no city (UTC) gives no times, forgets the place kept, and the
  scenes fall back to the user's targets.
- A day's sun is the one around that date's local noon, so that the UTC+13 and
  UTC+14 zones get their own day.

## What uses it

- A saved night, tracked, manual or imported, takes its day's sun from the
  place kept. A merged night keeps the phone night's; a manual night edited on
  its own day keeps its own.
- The scenes follow it (`spec/design-system.md`), but Check-in always opens on
  dawn. Insights' day length is in `spec/insights-and-factors.md`.
- Tonight's morning light line shows from waking until noon, and not in polar
  day or night.

## Asking for location

- While it is not allowed, Settings › Sun and sky asks again: the system's
  prompt while it still shows, else the app's page in the system settings, or
  the location settings when location services are off.
- Android never says location is refused for good, and iOS says a restricted
  one is still to ask. So the app notes a request the system answered refused.
  The next ask still requests first, as the user may have set it to ask again
  (a request that may prompt clears the note), and opens the settings only
  when the system still refuses.
- An access that cannot be read gives the time zone's place and no banner.

## The onboarding step

- It shows what the location is for, with the year and today's day length from
  the time zone's estimate. Clock times show only for a real fix, never for
  the estimate (the owner's choice).
- Allowed, the step moves on at once and the fix is found behind it, as one
  can take up to 20 s. Refused, or with location services off, it names the
  time zone's city, with Continue; a zone without a city leaves the city and
  the times out.
- With location allowed already it is skipped; an unreadable access shows it.
  Already refused when it opens, it opens on the refusal's note, as Allow
  would only open the settings.

## Refused microphone and notifications

Settings shows a banner for each, beside the location's:

- The microphone asks the way location does once refused. It counts as refused
  only after the app asked; the system still prompts until the first answer on
  iOS and two refusals in a row on Android, which the app counts itself, as
  the capture plugin cannot tell. A grant starts the count again.
- Refused notifications: Snooze and Stop work only in the app, and the alarm
  still rings there. The bedtime reminder's own line stays under its row.
