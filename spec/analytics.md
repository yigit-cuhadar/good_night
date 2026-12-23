# Analytics

Firebase Analytics with the BigQuery export, reported in the admin panel's
Dashboard (`spec/admin-panel.md`). When it collects: SPEC › Decisions ›
Analytics. The catalogue is `lib/features/analytics/domain/analytics.dart`;
every feature logs through it, so everything is dropped while collection is
off. Custom dimensions and metrics are registered from
`analytics/definitions.json` with the forge's `tools/ga_definitions.py`:
every parameter but `onboarding_step`'s `index`, left out on purpose, as it
only repeats the order of `step` and BigQuery has it.

## What is never sent

- Of the user's sleep, only where each night came from (`source` on
  `night_kept`, `report_open` and `night_delete`: phone, health store, both,
  or by hand; the owner's call, SPEC › Night results in analytics) and the
  results of a night the phone measured (`night_kept`, below). Never a value
  read from Apple Health or Health Connect or derived from it (times,
  stages, score, heart rate), a merged night's values included, though the
  phone measured it too (the privacy policy promises it); nor that Health
  found a watch: for `onboarding_step` Watch counts as Your sleep so far and
  a move that logs the step last logged logs nothing, so a walk through
  Watch, Back and a resume on it included, logs the same as one without it.
  Never recordings or what a clip holds; sex,
  age, any onboarding answer (reasons, factors, the watch); tags, mood,
  notes; bed or wake targets; the dates of nights; names or emails.
  `Analytics.nightKept` is the one place a night's values are read, and its
  test holds the rule.
- Values are codes, never free text; flags are the strings `"true"` and
  `"false"`.
- Logging never delays or fails a night: no call is awaited before capture,
  the alarm or a save, and none throws.

## Screen views

The SDK's own screen reporting is off on both platforms
(`FirebaseAutomaticScreenReportingEnabled`,
`google_analytics_automatic_screen_reporting_enabled`): it would log a view
named after FlutterViewController or MainActivity. forge_analytics'
`ScreenViews` logs one each time another named route comes in front, tab
switches included; the names are set with `namedScreen` in
`lib/app/router.dart`: `tonight`, `journal`, `insights`, `sounds`,
`onboarding`, `onboarding_email`, `paywall`, `night_setup`, `sleep_mode`,
`night_report`, `night_sounds`, `check_in`, `settings`, `settings_email`,
`feedback`, `feedback_rating`, `language`, `account_delete`,
`account_deleted`, `start_failed`. The splash and the debug pages log none,
nor does a dialog or sheet without a route.

## Events

| Event | Parameters | When |
|---|---|---|
| `onboarding_step` | `step` (the step, snake_case; Watch is `sleep_so_far`; `trial` for the trial step before the paywall), `index` (its place in the whole flow, counted without Watch) | each resume at launch, and each move, Back included, to a step other than the one last logged; the trial step once each time it shows. An account made from Welcome never logs sign-in: Your plan leads on past it |
| `onboarding_complete` | | the paywall stage first marks onboarding done |
| `permission_result` | `permission` (`microphone`, `notifications`, `health`, `location`), `result` (`allowed`, `refused`, `not_now`, `unknown`), `where` (`onboarding`, `night_setup`, `tonight`, `settings`) | the system asked (never asked before), or Not now was tapped; see below |
| `sign_up`, `login` | `method` | forge_analytics' `AccountAnalytics`: a guest links an account; another account is signed in to |
| `sign_out` | | Settings' Sign out, before signing out |
| `account_delete` | | forge_account, once the account is deleted |
| `paywall_view` | `context` (`onboarding`, `ended`), `paywall` (`timeline`, `shield`), `offer` of the plan selected (`trial`, `win_back`, `none`) | once per paywall, once the plans show to a user not entitled (after the trial step when it shows); with RevenueCat's paywall impression |
| `paywall_load_fail` | `context` | once per paywall whose plans could not be loaded |
| `paywall_purchase` | `paywall`, `plan` (`yearly`, `monthly`), `context`, `offer` | a purchase made the user entitled, or a pending one was approved while the paywall was open |
| `paywall_purchase_fail` | `reason` (forge_purchases' `PurchaseMiss.code`), `paywall`, `plan`, `context`, `offer` | a purchase ended without the entitlement, a cancel and a pending one included |
| `paywall_restore` | `result` (`restored`, `nothing`, `failed`), `context` | a restore ended; a cancelled one logs nothing |
| `night_start` | `alarm`, `smart_wake` | Night setup's Start started the night |
| `night_start_fail` | `reason` (a capture failure's reason, `alarm_` and an alarm failure's, `permission`, `network` or `other`) | Start failed |
| `night_end` | `how` (`hold`, `alarm_screen`, `alarm_notification`, `limit`, `ended_away`), `result` (`kept`, `not_kept`, `failed`), `snoozes` | a night ended, once ending did; below |
| `night_recovered` | `kind` (`killed`, `unsaved`) | a night kept at launch: one a killed app left open, or an ended one whose save never ran |
| `night_kept` | `source` (`phone`, `health`, `merged`, `manual`); for `phone` only: `score`, `sleep_min`, `onset_min`, `awake_min`, `deep_pct`, `snores`, `sounds` | a write stores a night with a source its day did not hold. Never on an edit, a re-import, a restore or a check-in |
| `first_night` | | the first night the phone measured; below |
| `report_open` | `source`, `first` | the report shows a night; `first` when it replays (its first showing, or a night not kept) |
| `check_in` | `answered` | the morning check-in is kept: answered, or skipped |
| `night_delete` | `source`, `where` (`journal`, `report`) | a night is deleted |
| `sound_play` | `theme` (the catalog theme's id the mix started from), `custom` (it holds another theme's layer), `where` (`sounds`, `night_setup`, `sleep_mode`), `timer` (minutes, or `all_night`) | the mixer's play starts the sounds |
| `mix_save` | `theme`, `custom` | the mixer's Save mix keeps a named mix |
| `insights_span` | `span` (`week`, `month`) | another span is picked |
| `sound_label` | | a report's sound question is answered |
| `setting_change` | `setting`, `option` | a pick in Settings is saved: `alarm_window` (minutes, `off`), `snooze` (minutes), `snooze_limit` (a count, `unlimited`), `reminder` (`on`, `off`), `reminder_lead` (minutes), `haptics` (`on`, `off`), `language` (the code, `automatic`) |
| `data_export` | | Export my nights finished |
| `notification_tap` | `kind` (`announcement`, `bedtime`, `trial`) | a notification of the app is tapped |
| `review_prompt` | | the review prompt shows |
| `review_answer` | `answer` (`liked`, `write_to_us`, `closed`) | the prompt is answered or closed |
| `feedback_send` | `from` (`settings`, `rating`) | a feedback message is sent |

- `permission_result` is logged where the system asks: the onboarding steps
  Listening (microphone), Smart wake (notifications, when never asked),
  Bedtime nudge (Allow; Not now once refused at the alarm), Health and
  Location (each with Not now); Night setup's notifications and its Start's
  first microphone ask; Tonight's and Settings' microphone banner; Settings'
  Health, location and reminder switch. A settings page opened instead of a
  prompt logs nothing. Apple Health never says what was allowed: `unknown`.
  The Health store is asked at each connect, so a connect to a store already
  answered logs too.
- `night_end`'s `how`: `hold` is Sleep mode's hold to end (a short night kept
  or discarded included; discarded is `not_kept`); `alarm_screen` the
  ringing screen's stop; `alarm_notification` the alarm stopped from its
  notification while Sleep mode is open; `limit` a capture that ended at its
  14 hours, found by Sleep mode; `ended_away` a night ended at launch, its
  alarm stopped while the app was away. A check-in's retry after a failed
  end logs nothing more.
- `night_kept`'s figures are those the report shows: the score when the
  night is scored, its stage figures when it has stages (neither low signal
  nor short), `deep_pct` as Insights counts the deep share, and the sounds
  and snoring groups of the report's Sounds card; each is left out when the
  night lacks it.
- `first_night` fires once per install (the `firstNight` setting) for the
  first phone night, or the first night tracked into a Health night (kept
  `merged` over `health`): the first night the phone measured. Never for a
  Health import or a manual night.
- `sound_play` never says `first_mix`: onboarding's First mix plays through
  the music bed, not the mixer's play.

## User properties

| Property | Values | Set |
|---|---|---|
| `account` | `guest`, or the sign-in method | forge_analytics' `AccountAnalytics` |
| `premium` | `trial`, `premium`, `lapsed` (not entitled once onboarding was done), `none` | as the entitlement or onboarding's stage changes |
| `paywall_arm` | `timeline`, `shield` | when a paywall's plans show: only the paywall loads the offering |
| `phone_measure` | `on`, `off` | what measures the nights, read at start, as onboarding moves and on resume |
| `reminder` | `on`, `off` | the bedtime reminder as it rings: its switch and notifications |
| `app_language` | the language code shown | at start, on a pick and on resume |

`AnalyticsSession` keeps all but `account` and `paywall_arm`, each set only
when it changes.

## Dashboard

`dashboardConfig.funnel` (`functions/src/config.ts`), mirrored in
`lib/admin/admin_bootstrap.dart`: `sign_up`, `paywall_view`,
`onboarding_complete`, `night_start`, `first_night`, `report_open`. The
paywall test counts `paywall_view` and `paywall_purchase` by `paywall` and
`plan`: those names stay.
