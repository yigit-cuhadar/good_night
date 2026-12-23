# Languages

Adding a language and writing strings: `workflow/l10n.md`.

## Which languages

- 33, every App Store language, following the phone and English when it has
  none of them. Settings › Language picks one; the pick stays on this device,
  so a new phone follows its own language until one is picked there.
- The privacy policy, terms and admin panel stay English. The App Store
  listings have 50 locales: the app's 33, en-GB, en-AU, en-CA, es-MX (Play
  es-419), fr-CA and pt-PT, and 11 store-only ones the app is not translated
  into (bn-BD, gu-IN, kn-IN, ml-IN, mr-IN, or-IN, pa-IN, ta-IN, te-IN, ur-PK,
  sl-SI): their descriptions say the app is in English (and Hindi), and they
  use the English screenshots. Play has none of these 11.

## How the user is addressed

| Language | Address |
|---|---|
| pl, cs, sk, ru, uk | ty, ty, ty, ты, ти |
| nl; sv, da, nb | je; du |
| ro, ca; hu | tu; te |
| hr; fi; el | ti; sinä; εσύ |
| zh-Hant, zh-Hans | 你, in Taiwan and mainland usage |
| ar; he | neutral or masculine singular; the infinitive |
| id; ms; vi; th | kamu; anda; bạn; คุณ |
| hi | आप: everyday Hindi, common English loanwords, Latin digits |

## Chinese

- Traditional is code `zh-Hant` (the setting, `l10n.zh-Hant`, the push topic)
  but runs as locale `zh_TW`, so that dates and Material's texts are
  Traditional; its strings are `zh`'s. Simplified is `zh-Hans`, fragments
  `zh_Hans/`, locale `zh_Hans`.
- The app's locales leave bare `zh` out. A Chinese phone gets the script it
  writes, or by its region when it names none (Taiwan, Hong Kong and Macau:
  Traditional); `MaterialApp` resolves the same way (`resolvePhoneLocale`,
  `lib/core/l10n/l10n.dart`).

## Grammar traps

- `gen-l10n` reads `=1` and `one` as one case. French and Portuguese plurals
  use `one` alone, which also covers 0. Where `one` covers more than 1 (hr,
  ru, uk: 21, 31; hi: 0) it must carry the count.
- German, French and Portuguese shorten months with a period ("10. Jan."), so
  no sentence ends on a short date.
- Times follow the phone's 12- or 24-hour clock, English dates are British
  (Sat 12 Dec) and weeks start on Monday in every language.
- A night's title is capitalized as a title where weekdays are lowercase
  ("Fredagsnatt").

## Right to left and fonts

- Arabic and Hebrew mirror the layout, back arrows, chevrons and row swipes.
  Charts, the sound lane, the sliders, times and a clip's waveform with
  its previous, play and next run left to right in every language; a
  painted label takes its own text's direction.
- Arabic is written with Latin digits, as the wheels and charts print them.
- Nunito has no Greek, Devanagari, Chinese, Arabic, Hebrew, Thai, Japanese or
  Korean letters: those are drawn in the system's font.

## Label length

- No room is sized for the English label. A column of names measures them
  (`lib/core/widgets/text_fit.dart`: the stage chart's and the sound lane's
  lane names on their shared axis, the factor rows' names); captions side by
  side shrink together until their longest word fits (`gnWordFit`); a line
  beside a figure goes under it when it does not fit (`GnFigure`); a row of
  chips stays equal while its longest label fits at nine tenths of its size,
  else each chip is as wide as its label (`GnChipRow`). A button's label
  wraps (`GnButton`).
- The measurements follow the phone's text size and Bold Text, as `Text`
  does; one that leaves them out cuts the very labels it sized.
- `GnCardHead`, `GnFigure`, `GnFactorBars`, `GnSoundLane` and the Sounds
  card's counts read their width in a `LayoutBuilder`, which throws under a
  parent that asks intrinsic sizes (`IntrinsicHeight`, as Night setup's and
  the check-in's columns). `GnChipRow` stands in Night setup's alarm card,
  so it lays its chips out itself.
- `gnFormatDuration` and `gnFormatMinutes` join each number to its unit with
  a no-break space, so a test compares with `'7\u00A0h'`. Japanese and
  Korean write no space there, and a line can still end between the two.

## iOS permission texts

They are in `<code>.lproj/InfoPlist.strings`. Two exist only because Apple
refuses a build without them, and iOS never shows them:

- `NSHealthUpdateUsageDescription`: App Store Connect wants it for HealthKit,
  though the app never writes there.
- `NSLocationAlwaysAndWhenInUseUsageDescription`: geolocator's plugin
  references the Always request (ITMS-90683). Keep the string rather than
  `BYPASS_PERMISSION_LOCATION_ALWAYS`, which Swift Package Manager reads from
  each build's environment, so a build without it would undo it.
