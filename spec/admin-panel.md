# Admin panel

## The panel

- A Flutter web build of this repo, `lib/main_admin.dart`, on `forge_admin`.
  English only, plain literals, with its own composition root
  (`lib/admin/admin_bootstrap.dart`) that shares no registrations with the
  app. Release builds use prod, debug and profile dev; a banner names the
  project, in the error colours on prod.
- Only a user with the `admin` custom claim gets past sign-in (email and
  password). The forge's `tools/set_admin.sh` grants it.
- Hosting target `admin`, deployed with `tools/deploy_admin.sh <dev|prod>`:
  dev on its default site (`goodnight-dev.web.app`), prod on
  `goodnight-admin.web.app`, as prod's default site holds the legal pages.
- The claim opens only what the security rules name (`spec/data-model.md`):
  `feedback`, `devices`, `announcements` and `dashboard`. Everything else of a
  user's comes through admin-only callables, so no rule lets a browser read
  it.

## Users

- `forge_admin`'s section on `forge_functions`' callables. Deleting a user is
  the same deletion as `deleteAccount`, training store included.
- The activity column is the last night kept; a user's page adds the nights
  kept and the last night's source, read from `users/{uid}/nights`
  (`functions/src/users/extras.ts`).
- Premium can be granted (1 week, 1 month, 1 year or Lifetime), revoked, and
  synced from RevenueCat.

## Support inbox

- Over `users/{uid}/feedback`. Replies go through `sendSupportReply` from the
  support Gmail, with its app password as the Functions secret
  `SUPPORT_GMAIL_APP_PASSWORD`.

## Sounds and model

- The app's own page (`lib/admin/sounds/`), on two admin-only callables of the
  app's own (`functions/src/sounds/`), `soundsOverview` and `soundModelReset`.
- It shows Remote Config's `sound_model` (default and conditional values), the
  models in Storage's `models/` with the live one marked, the users' label
  answers per model and asked kind, and the published catalog. The published
  `sounds/catalog.json` has no batch and no alarm tones, so the page shows
  neither.
- Its one write is "Go back to Apple's model": it empties `sound_model` in
  every value after a confirm naming the live id, onto the template version
  the page loaded. A template changed since is refused and the page offers
  Reload. It leaves the training bucket's `live/` as it is
  (`spec/training-store.md`). Releasing a model is
  `tools/ship_sound_model.sh`'s alone.
- The answers are counted on the server over the `sounds` collection group,
  which needs the collection-group index on `label`.

## App settings

- Edits the app gate's six Remote Config keys (`spec/app-gate.md`) and nothing
  else; `sound_model` stays on Sounds and model. The keys are listed in
  `lib/admin/app_settings_keys.dart` and in `appSettingsConfig`
  (`functions/src/config.ts`), kept in step by `admin_wiring_test` and
  `config.test.ts`.

## The Dashboard page

- `forge_admin`'s page on `forge_functions`' dashboard functions
  (`dashboardConfig`), over the Google Analytics and Crashlytics BigQuery
  exports of both projects. The nightly refresh runs at 06:00 UTC, after the
  Analytics export.
- One RevenueCat project serves both Firebase projects, so only prod takes its
  overview and counts production events; dev counts sandbox and production
  events and takes no overview.
- The paywall test card counts `paywall_view` and `paywall_purchase` by their
  `paywall` parameter, and purchases by `plan`. Its text still says the arm
  comes from Remote Config and the winner from Firebase A/B Testing: in
  GoodNight the arm comes from the Offering and RevenueCat Experiments reads
  the winner. The text is `forge_admin`'s.
- Night numbers come from `night_kept`: a night is one user's day with the
  event, counted once, with the source of the day's last event, as the event
  fires again when a day's source changes. Nights with Health data are
  `health` or `merged`.

## Events the app logs

Each goes through its feature's events interface over `Telemetry`, so all
follow the analytics consent.

| Event | When |
|---|---|
| `onboarding_complete` | the paywall stage first marks onboarding done |
| `paywall_view` | once per paywall shown, with `context` (`onboarding` or `ended`) and `paywall`, the variant, once the plans show. A first load that fails logs it without the variant, and the plans showing later log it again with it |
| `paywall_purchase` | a purchase makes the user entitled; with `paywall` and `plan` (`yearly` or `monthly`) |
| `night_kept` | a write stores a night with a `source` (`phone`, `health`, `merged`, `manual`) its day did not hold. Never on an edit, a re-import, a restore or a check-in |
| `first_night` | the first of those that is not manual, once per install (the `firstNight` setting) |
