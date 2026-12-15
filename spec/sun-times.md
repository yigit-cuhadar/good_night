# Sun times


- Sunrise and sunset are computed on the phone from an approximate
  location (NOAA's formula, a `forge_sun` package); no service is called.
- The location is asked for, approximate only (owner's call), on its own
  onboarding screen whose animated vignette shows first what it is used
  for: the real sky in the scenes, the morning light, the seasons in
  Insights. Refused, the time zone gives an estimate; Settings asks
  again.
- The location is read when the app opens, kept on the device and never
  sent; only the day's sunrise, sunset, civil dawn and civil dusk are
  stored with a night.
- Without location, sunrise and sunset come from the time zone: the
  coordinates of the zone's main city in the time zone database's own
  list (`zone.tab`, tzdb 2026f), bundled in `forge_sun` (the owner's
  call); a UTC offset alone puts Lisbon's sunrise more than half an hour early.
  Estimated times are written "about 08:13". Old names (Asia/Calcutta)
  follow the database's links; a zone with no city (UTC) gives no times,
  forgets the place kept, and the scenes keep the user's own times.
- A day's sun is the one around that date's local noon, so the date
  line's UTC+13 and UTC+14 zones get their own day.
- The place is looked for when the app opens and each time it comes
  back: with location allowed a fresh approximate fix, else the last fix
  while location stays allowed, else the time zone. The place found is
  kept, and a night saved (tracked, manual or imported from Health)
  takes its day's sunrise, sunset, civil dawn and civil dusk from it; a
  merged night keeps the phone night's, and a manual night edited on its
  own day keeps its own.
- Settings › Sun and sky asks again while location is not allowed:
  the system's prompt while it still shows, else the app's page in the
  system settings, or the location settings when location services are
  off. Android's checks never say location is refused for good, and
  iOS's say a restricted one (parental controls, device management) is
  still to ask: the app notes a request the system answered refused, and
  the next ask still requests first (the user may have set it to ask
  again: iOS's Ask Next Time, Android's Ask every time; a request that
  may prompt again clears the note) and opens the settings only when
  the system still refuses. An access that cannot be read gives the
  time zone's place and no banner. The microphone asks the same way
  once refused; it counts as refused only after the
  app asked for it, and the system still prompts until the first answer
  on iOS and two refusals in a row on Android, which the app counts
  itself, as the capture plugin cannot tell; a grant the system reports,
  in its settings too, starts the count again.
  A refused microphone's banner sits under Night sounds' label, above
  Save clips.
- Refused notifications put a banner above Alarm (L3′ A): "Notifications
  are off: Snooze and Stop only in the app." with Turn on, which opens
  the app's page in the system settings, as the alarm card's line in
  Night setup does; the alarm still rings in the app. The bedtime
  reminder's own line stays under its row.
- The scenes follow the sun of the place found (G9 B; `spec/design-system.md`). Check-in opens on dawn (the owner's call: the
  handover stays as it is).
- The location step's vignette shows no clock times before location is
  allowed (the owner's call); once allowed, the times are the real ones.
  Its year and today's day length come from the place found, the time
  zone's estimate before the ask (L1 A); the clock times show only for a
  fix, never for the estimate. Allowed, the app's sky is looked for
  again and the flow moves on at once; refused (or location services
  off), the panel names the time zone's city, the last part of the
  zone's name ("America/New_York" is New York), and Continue moves on;
  a zone without a city leaves the city and the times out of the note.
  With location allowed already when onboarding loads, the step is
  skipped, as R5 B skips the nudge (the owner's call); an unreadable
  access shows it. Already refused (or location services off) when the
  step opens, on a resumed onboarding or after Back, it opens on the
  refusal's note and Continue, as Allow location would only open the
  settings. Allowed, the step moves on at once and the app's sky finds
  the fix behind it, as a fix can take up to 20 s.
- The morning line shows from waking until noon. In polar day or night
  the line is hidden and the scenes fall back to the user's own times.
- Approximate location only: on iOS reduced accuracy
  (`NSLocationDefaultAccuracyReduced`) and while using; on Android
  `ACCESS_COARSE_LOCATION` only.
- Insights words day length as what happened, never as a cause.
- Day length in Insights (G7 A, G8 A) is the Bed and wake card's
  daylight form, "Bed, wake and the sun", shown when a counted night of
  the period kept its day's sunrise and sunset; otherwise the card stays
  Bed and wake with its targets. Each column takes its night's own day,
  the wake date: that day's sunrise below and that evening's sunset
  above (the evening before the night differs by minutes); a day
  without them is drawn on the line between its neighbours. The scale
  stretches past 15:00-11:00 to every sunset and sunrise. The paler
  twilight band runs on to civil dusk and from civil dawn (TW A) on the
  nights that kept them; a night kept before v10 has none, and nothing
  is backfilled. The title's
  day length and the edge times are the period's newest night with sun
  (today's on the newest period). Waking against sunrise is the mean
  over those nights, rounded to 5 minutes ("around sunrise" at 0); the
  month adds the newest day's length against the oldest's, "than on 6
  November".
