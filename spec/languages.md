# Languages


The owner's picks (2026-12-11), feature 24:

- The nine languages en, tr, es, de, fr, pt, it, ja, ko; since
  2026-12-14 also GetWorkout's fifteen others: zh-Hant, pl, nl, ar, he,
  id, vi, th, sv, da, nb, cs, ro, uk, hu, agents' translations in the
  address GetWorkout uses (pl ty, nl je, zh-Hant 你 in Taiwan usage, ar
  neutral or masculine singular, he the infinitive, sv/da/nb du, cs ty,
  ro tu, uk ти, hu te, id kamu, vi bạn, th คุณ); since 2026-12-15 the
  nine others App Store has: ru ты, zh-Hans 你 in mainland usage, fi
  sinä, el εσύ, hr ti, sk ty, ms anda, hi आप (everyday Hindi, common
  English loanwords kept, Latin digits), ca tu. The app follows the phone's language, English when it has none of
  them, and Settings › Language picks one.
- Agents translate; a native review stays open (Open › Waits on the
  owner). The store listings have 39 locales, every one App Store has: the app's 33 and en-GB,
  en-AU, en-CA, es-MX (Play es-419), fr-CA and pt-PT. The
  privacy policy and terms stay English. The admin panel stays English.
- The sound catalog's 29 layer and 7 theme names are localized now: an
  `l10n.<code>` name beside each English one, English when one is
  missing.
- Built (slice 0): `workflow/l10n.md` is the procedure. The language
  picked is a device setting (`language`), not synced: a new phone
  follows its own language until one is picked there. Settings has a
  Language section after Haptics, one row with the language in use
  written in itself, opening a page: Phone's language (with the one it
  gives now under it), then each language the app has strings for,
  marked when picked (Choice rows, LG1 A); a tap picks at once and the
  app changes language.
  All have strings (agents' translations, 2026-12-11 and 2026-12-14). French and
  Portuguese plurals use `one`, never `=1` beside it: gen-l10n reads
  both as the same case, and their `one` covers 0.
- A short date ends a sentence in no language: German, French and
  Portuguese shorten months with a period ("10. Jan."), so their
  sentences put it earlier.
- Times follow the phone's 12- or 24-hour clock in each language's form;
  dates in English are written the British way (Sat 12 Dec), as the
  studio draws them; weeks start on Monday in every language.
- Traditional Chinese is code `zh-Hant` (the setting, `l10n.zh-Hant`,
  topic `announcements_zh-Hant`) and runs as locale `zh_TW`, so dates
  and Material's texts are Traditional; its strings are `zh`'s.
  Simplified Chinese is code `zh-Hans`, its fragments `zh_Hans/`, and
  runs as locale `zh_Hans`. The app's locales leave bare `zh` out; a
  Chinese phone gets the script it writes, by its region when it names
  none (Taiwan, Hong Kong and Macau: Traditional), and `MaterialApp`
  resolves the phone's languages the same way (`resolvePhoneLocale`,
  `lib/core/l10n/l10n.dart`).
- Where a language's plural `one` covers more than 1 (hr, ru, uk: 21,
  31; hi: 0), `one` carries the count: gen-l10n reads `=1` as `one`, so
  an `=1` text without it would show for 21 too.
- Nunito has no Greek, Devanagari or Chinese letters: those, as Arabic,
  Hebrew, Thai, Japanese and Korean, are drawn in the system's font.
- Arabic and Hebrew are right to left: layout is by start and end, back
  arrows and chevrons mirror, and a list row swipes toward its start.
  Charts, the sound lane, the mood slider and the sound ring's sliders
  run left to right in every language, as they are painted; a painted
  label takes its own text's direction. A time reads hours then minutes
  left to right in the wheel too, an onward arrow points toward the
  end (`context.onwardArrow`), and Arabic writes Latin digits, as its
  apps mostly do and as the wheels and charts print them.
- A night's title is capitalized, as a title, where the language writes
  weekdays lowercase ("Fredagsnatt").
- iOS lists the languages with strings in `CFBundleLocalizations` and
  takes the permission texts from `<code>.lproj/InfoPlist.strings`;
  `NSHealthUpdateUsageDescription` is there only because App Store
  Connect refuses a HealthKit build without it, though the app never
  writes to Apple Health. `NSLocationAlwaysAndWhenInUseUsageDescription`
  is there only because geolocator's iOS plugin references the Always
  request (ITMS-90683 on build 157): the app asks while in use only, so
  iOS never shows it. A string rather than the plugin's
  `BYPASS_PERMISSION_LOCATION_ALWAYS`, which Swift Package Manager reads
  from each build's environment and a build without it would undo.
