# GoodNight

The app's state. Any agent, in any tool, resumes from here: read Now and
Open, then only the sections they point to.

## Now

Updated 2026-12-15. Keep this block and Open true with every change.

- **State**: features 1 to 3, 6 and 7 are done: the owner picked Night
  Garden with Puff the cloud sheep and approved the studio. Both
  Firebase projects run on Blaze in `europe-west1` with functions
  deployed. On the iOS simulator and the Android emulator, against
  `goodnight-dev`, a guest starts, links email, sends feedback and
  deletes the account; on iOS the owner linked Apple and Google with
  their own accounts. Deleting an Apple account, which revokes Sign in
  with Apple, is not checked yet (Open › Waits on the owner).
  Feature 3's design system and four-tab shell run on the simulator and
  smoothly on the owner's iPhone. Feature 4's capture ran a full night
  on the owner's iPhone (2026-12-06, seven and a half hours, locked on
  the bed): epochs, sound segments and their morning classification.
  Feature 5's `forge_sleep` is merged; its constants wait for the
  owner's noted nights. Feature 6 is done: nights persist on the device
  and the Journal lists them by month; a manual night is added, edited
  and deleted (by swipe or from its sheet) on the simulator. Feature 7
  is done: Night setup, Sleep mode, the short-night dialog, check-in,
  replay and the report run on the simulator, the owner tracked a full
  night on the iPhone, and on 2026-12-07 a night killed after two
  minutes was recovered at launch and reported as interrupted (Partial,
  its stopped-at line, Why, no score); Tonight and the Journal show it
  once recovery has saved it.
- **Next**:
  1. Feature 5: tune `forge_sleep` on five exported, noted nights
     (Feature notes › Sleep analysis).
  2. Feature 8, the alarm the app rings itself with a rising tone
     (`forge_alarm`, forge v0.93.0), is merged and checked on the
     simulator. It rings the catalog's one tone, Dawn chime, which
     replaced the draft. Left: its device check, where Dawn chime's
     rise is heard (Open › An agent can do now).
  3. Feature 9 is merged and checked on the simulator; on the owner's
     iPhone clips are loud enough and play with the ringer switch off. Left: the rest of its
     device check (Open › An agent can do now).
  4. Feature 10, Health import, is merged and checked on the simulator
     (2026-12-07) without data. Left: its device check with the owner's
     watch nights (Open › An agent can do now).
  5. Onboarding, sounds and trial are picked and in the studio
     (`design/decisions.md`); they are built with features 13 to 15.
     Onboarding's haptic map (H9 B, H4′ A) is coded as moments, with
     Settings' Haptics switch, and every step plays its own; the device
     checks wait for the owner's iPhone (Open › An agent can do now). Feature 14's build
     decisions are picked too (`design/decisions.md`, Onboarding build;
     Feature notes › Onboarding). Feature 14's slice 1 (the stored
     targets) is merged; its shell (state, steps as stubs, the router's
     gate) is checked on the simulator and in PR #33; the steps are built
     next, one file each. Slices 5, the questions and consent, and 8,
     Smart wake, and 9, the listening demo, are checked on the
     simulator, and 5's, 6's and 9's Android parts on the emulator
     (2026-12-10); the tour steps (Welcome's opening, both tour films, the
     music bed and its button in the flow, the moments played as
     haptics) are checked on the simulator too and wait for the owner's
     iPhone; slice 6, the Health step, is checked on the simulator
     without history, and its from-Health card waits for the owner's
     iPhone; slice 12, sign-in, is checked on the simulator and waits for
     the owner's iPhone; slice 10, the nudge and the plan (PS1 A
     included), and TB C's fade behind the top bar are checked on the
     simulator (Open › An agent can do now).
  6. Feature 22, sun times, is merged and checked on the simulator
     (2026-12-07): the v7 to v8 migration on existing data, the refused
     notifications' banner above Alarm (L3′ A), Sun and sky estimated
     from the time zone with its banner, and Allow location through
     iOS's prompt to "From your location" with that place's times.
     Left: its device check (the morning light line, the microphone
     banner, first light from a real place). The onboarding step
     (feature 14's slice 11) is checked on the simulator, refusal
     included (2026-12-10). Day length in Insights (G7 A, G8 A), with the twilight band
     from each night's civil dawn and dusk (TW A, the v9 to v10
     migration), is checked on the simulator (2026-12-08): the
     migration on existing data, and a week of nights with the band only
     on those kept after it. Left: a month's day-length line on real
     nights (Open › An agent can do now).
  7. Insights, factors and Health's settings are picked and in the
     studio (`design/decisions.md`). Feature 11's Insights screens are
     merged and checked on the simulator (2026-12-07); left: their device
     check. Feature 12's tags and factors are merged and checked on the
     simulator (2026-12-07); left: the Factors card, the workout chip
     and a not-kept night, on the iPhone or with seeded nights (Open ›
     An agent can do now).
  8. Feature 17, the bedtime reminder, is merged and checked on the
     simulator; left: its device check (Open › An agent can do now).
  9. Feature 15, the paywall and entitlement on the fake store (P1-P4 A
     included), is merged and checked on the simulator (2026-12-07);
     left: what the simulator did not show (Open › An agent can do now).
  10. Feature 16 (AD1-AD4) is merged (PR #68) and checked on the
     simulator (2026-12-08): backup, export, Delete all nights, the
     phone's clearing and Account deleted, the account screens the owner
     approved and the sign-in page for an existing account (SI3 A);
     left: Apple and Google on the owner's iPhone (Open › An agent can do
     now).
  11. Feature 20, sound labels and model updates, is merged (PR #69) and
     checked on the simulator (2026-12-08): the Help Puff learn card end
     to end, and a model release end to end (a test Create ML classifier
     in dev's `models/` set through dev's Remote Config `sound_model`; the
     next night's events recorded its id; emptying the value went back to
     `apple-sound-v1`). Left: its device check (Open › An agent can do
     now).
  12. Feature 13, soundscapes, is on `feat/soundscapes` with its PR
     open, checked on the simulator (2026-12-08). Built with stand-in
     layers: the Sounds tab, the mixer and its timer sheet, the First mix
     step, the music bed as Night garden, Night setup's Sounds card,
     Sleep mode's sound control and the report's soundscape states (NS A,
     SM A, TP A), with drift v14, the sounds played backed up with the
     night (SB B) and shown on a restored night (RS A), and the saved mix
     backed up (MX B), and each theme's scene behind the ring (TS A),
     Still room's and Night train's own and each layer's own icon
     included (SR A, NT A, the icon picks, 2026-12-10).
     Left: the scenes' crossfade, its device check and the
     generated library (Open › An agent can do now, › Waits on the
     owner). The library's tool is built (`tools/make_sounds.py`,
     `workflow/sounds.md`): batches published to Storage's `sounds/`,
     not bundled; all three batches are published to dev (catalog
     version 5, seven themes, 2026-12-09). The
     app side, downloading the library (DL1-DL8) with All sounds and My
     mix (AS1-AS6′), is merged (PR #117) and its simulator checks are
     done online and with no catalog published (2026-12-10); left:
     offline and its device checks (Open › An agent can do now). The level control
     (SL1 A, SL2 A, SL3 B, PR #118) and a scatter sound's frequency
     (FQ1 A, FQ2 C, FQ3 A) are checked on the simulator in First mix
     (2026-12-09) and in the Sounds tab and Night setup's sheet
     (2026-12-10). Left: tap against drag by hand, the pinch's feel and
     the gaps by ear on the iPhone.
  13. Feature 21: the upload half is merged (PR #70) and checked on the
     simulator. The training half (TR1-TR4) is built: the forge's
     `forge_sound_training`, the Training workflow, the gold-set page
     and `tools/ship_sound_model.sh` (Feature notes › Training store).
     The keyless access is made on dev and the Training workflow ran
     green there with no gold set (2026-12-08). Left: the gold set from
     the owner's nights, a run with it and shipping (Open › An agent can
     do now).
  14. Feature 18: `forge_night_capture` records nights on Android, and
     the app starts, recovers and settles nights there as on iOS
     (Feature notes › Night capture); the emulator check passed, with
     sounds after a call fixed in forge v0.104.1. Left: the eight-hour
     night on the test phone (Open › Waits on the owner).
  15. Feature 19: `forge_alarm` rings on Android 14 and later (forge
     v0.105.0, an alarm clock of the system and a foreground service),
     checked on the emulator (2026-12-09, Feature notes › Alarm). Its
     notification, the night's and the sounds' show the crescent
     `ic_notification` (forge v0.107.0, emulator 2026-12-09). Left: the
     phone (Open › Waits on the owner).
  16. Feature 23, the admin panel (Feature notes › Admin panel): slice
     1 (the panel, Users, Support inbox, hosting, rules) is built on
     forge v0.110.0 and checked in Chrome against dev (2026-12-10): an
     admin's sign-in, the sign-ups, a user's page with its nights, and a
     thread arriving live and closed; the panel is on
     `goodnight-dev.web.app`. Slice 2 (Sounds and model) is checked in
     Chrome against dev (2026-12-10). Slice 3: the app logs its events,
     and the Dashboard is deployed to dev; the BigQuery exports are
     linked (2026-12-10) and it shows "No data yet" until the first
     daily export. Left: replies (the support Gmail's app password,
     Open › Waits on the owner), the Dashboard with data, and prod
     (Open › An agent can do now).
  17. Features 24 to 33, the owner's picks of 2026-12-11 (Decisions,
     Features). Feature 24's slice 0 is merged: strings in
     `lib/l10n/fragments` (`workflow/l10n.md`), Settings › Language,
     intl formatters and the forge packages' text on keys, English only.
     Its strings are extracted and translated into the eight other
     languages by agents (2026-12-11), the catalog's names are published
     (version 6) and Turkish, German and Japanese are checked on the
     simulator. GetWorkout's fifteen other languages followed
     (2026-12-14, Feature notes › Languages): strings, permission texts
     and the catalog's names (version 7, dev and prod), Arabic and Hebrew
     right to left. The nine others of App Store's set followed
     (2026-12-15): ru, zh-Hans, fi, el, hr, sk, ms, hi and ca, with
     their App Store listings entered (39 locales) and the catalog's
     names (version 8, dev and prod). Left: the other
     languages on the main screens, the native review and the store
     screenshots (Open › An agent can do now, › Waits on the
     owner). Feature 32, App Check, is set up in
     monitoring on both projects (Feature notes › RevenueCat, offers and
     App Check); left: registering debug tokens and its device check
     (Open › An agent can do now).
     Features 25 to 33's rules, functions (all but `sendSupportReply`),
     Cloud Tasks grants and the panel are deployed to dev on forge
     v0.113.0 (2026-12-11); prod gets them, and their secrets, at
     release. Features 27 and 28, push, announcements and the device
     registry (Feature notes › Push and announcements): a device listed
     and a scheduled announcement cancelled on dev; left: a real
     announcement, the push on the owner's iPhone and the emulator (Open ›
     An agent can do now).
     Features 25 (the review prompt) and 26 (the app gate), the Language
     page's Choice rows (LG1 A) and the panel's App settings (part of
     29): App settings and the gate's maintenance and update screens are
     checked; left: the review prompt, the gate's held moments and
     Android's back (Open › An agent can do now). Features 29's Premium and
     revenue parts, 30's server side and 31's win-back offer are built
     (Feature notes › RevenueCat, offers and App Check). The RevenueCat
     project exists with its apps, `premium` entitlement and two
     offerings, and its sandbox webhook reaches dev; the panel's Premium
     actions and the timeline paywall's win-back on the fake store are
     checked (2026-12-11); left: a sandbox purchase, the offers and
     products still missing in App Store Connect (Apple id `6846035734`)
     and Play, and Customer Center (Open › An agent can do now, › Waits
     on the owner).
     Feature 33, the night's Live Activity, is built and checked on the
     simulator (2026-12-11); left: Google sign-in and the owner's
     iPhone (Open › An agent can do now).
- **Branches**: no feature PR is open. main is pinned at forge v0.118.0
  (`a84a923`, forge_ui right to left and an overrides-only regional ARB
  file such as `app_zh_TW.arb`); `functions/` uses `forge_functions`
  v0.118.0, which changes nothing since v0.113.0 deployed to dev; the
  Training workflow
  installs `forge_sound_training` at v0.107.0 (`b54988d`, its
  `FORGE_REF`).
- **Waits on the owner**: the support Gmail's app password (feature
  23, deferred by the owner), a native review of the
  translations (feature 24), recorded nights, a night on their iPhone
  (Live Activity and push), a legal review of mandatory consent, deleting an Apple account (feature 1), the design picks of
  later batches, an Android test phone, RevenueCat Pro, RevenueCat's
  Play service account key, the published legal pages' review, and App
  Store Connect's review password and server notification URL (Open ›
  Waits on the owner).
- **Waits outside**: Play's closed test (Open › Waits outside).
- **Store content**: the listings of 30 store locales are written
  (`store/app_store_<locale>.txt`, `store/google_play_<locale>.txt`) and
  entered in App Store Connect's version 1.0 (2026-12-15, the forge's
  asc_listing tool); the screenshots are picked (`design/decisions.md`,
  Store screenshots) and not made yet (Open › An agent can do now).
  The rest of App Store Connect is set for version 1.0.0 (Operations);
  the owner's steps there are in Open › Waits on the owner.

## Product

GoodNight measures a night's sleep, with the phone on the bed or from a
wearable through Apple Health and Health Connect, and explains it in the
morning: a score, stages, the sounds of the night and, over weeks, trends
and what moves them. A drawn mascot and living scenes carry the app. For
people aged 16 and over who want to understand and improve their sleep. Core loop: in the
evening set the alarm and the sounds and start the night; in the morning
wake in a light phase, check in and read the report.

## Decisions

- Name: GoodNight, the owner's choice; repo `good_night`, bundle id and
  Android application id `com.goodnightsleep.app`, as another team holds
  `com.goodnight.app`. The home-screen name is GoodNight on both
  platforms. The store name is "GoodNight: Sleep Tracker" on both stores
  ("GoodNight" alone is taken); on the App Store each non-English locale
  puts its own search term after "GoodNight:" ("GoodNight: Uyku Takibi")
  and drops that term from its keywords (owner, 2026-12-15: the goal is
  reaching and being downloaded by as many people as possible). The
  subtitle is "Smart alarm & snore recorder" in its locale's words.
- Platforms: iOS and Android, both in v1 and both stores. Each feature is
  built and checked on iOS first. iOS is iPhone only (owner, 2026-12-15):
  no iPad screenshots to make; iPads run it as an iPhone app.
- Minimum OS: iOS 26, chosen for AlarmKit, which the alarm no longer
  uses (Feature notes › Alarm; lowering it is open); Android 14, where Health Connect is part
  of the system and the foreground service rules are the ones the test
  phone has. One code path each; widen after v1.
- Focus: measurement and analysis. Content for falling asleep is only the
  layered sounds; stories, breathing and an AI coach come after v1.
- Sources: the phone's own measurement (microphone and accelerometer) and
  the health store. For one night the wearable's stages win and the
  phone's sound events are kept, because the wearable measures with heart
  rate and the phone estimates from movement.
- Phone stages are an estimate: awake, light and deep, never REM. They are
  labelled as estimated and "How we measure" explains the method (App
  Review 1.4.1). No diagnosis: snoring is reported, apnea is never named.
- Phone measurement needs the microphone on both platforms: recording is
  what keeps the app alive all night on iOS, and one rule is simpler than
  two.
- Nothing is written to the health store in v1: estimated stages would
  pollute it (App Review 5.1.3).
- Local data: SQLite (drift) on the device is the source of truth; the
  cloud copy is a backup layered over it.
- Cloud: every night's summary goes to Firestore and every clip the user
  keeps, with its event, to the user's own Cloud Storage, on iOS and
  Android alike and always: there is no backup switch, and only deleting
  the account takes them off the server (AB, owner, 2026-12-07,
  `design/decisions.md`). A new phone gets them back through the
  account. Every night also goes to a training store in `europe-west1`
  (feature 21): its sound segments, epochs, events, the user's labels
  and, for a wearable night, the health store's stages and vitals, the
  ground truth for the phone's estimates. It is a second Storage bucket
  in each project, kept until the account is deleted, with no time
  limit (TS1 A, TS2 B, owner, 2026-12-08, `design/decisions.md`; Feature
  notes › Training store). Nothing else leaves the device. The device's own backup (iCloud, Android Auto Backup and
  device transfer) leaves out the drift database (it holds imported
  HealthKit stages), the clips and the night logs on both platforms (App
  Review 5.1.3(ii): no health data in iCloud); on Android through
  `android/app/src/main/res/xml/data_extraction_rules.xml`. The settings
  table is in the database and is left out with it: settings go to the
  server with feature 16 and come back with the nights on a new phone
  (owner, 2026-12-07).
- Consent: health data is a special category under GDPR. The owner
  chose one mandatory consent in onboarding that covers measurement,
  import and the training store; without it the app cannot be used. The
  risk was put to the owner: GDPR may hold consent invalid when it is a
  condition for something the service does not need, App Review 5.1.1
  and 5.1.3 ask permission for health research, and a partner's voice
  can be recorded. On 2026-12-07 the owner kept it single and mandatory,
  measurement, import, the training store and analytics all required:
  they accept the risk of rejection under App Review 5.1.1(ii) and (iv)
  until the legal review (Open › Waits on the owner); the requirement is
  one switch, so it can become optional. The consent is one "Agree and
  continue" button, no checkbox, and the same button agrees to usage
  analytics and crash reports: also the owner's call, against the same
  advice. They are linked to a random ID (the uid), never the user's
  name, and never carry a sleep value; the consent says so, and claims
  nothing about screens, which the app does not log (owner, 2026-12-08). No copy says a night or its sound stays on the phone, and none
  advertises what is sent (owner's call); the consent names the training
  store in one line, since consent must be informed, and the privacy
  policy says the rest.
- Sound kinds are found after the night, on the phone: overnight the
  microphone only cuts loud segments by level, and once it is off they
  are classified. iOS's built-in classifier fails with SoundAnalysis
  error 2 while the app records (Apple's forums show the same on iOS 17
  and 18: GPU work from the background), and works once recording stops.
  Apple's built-in model is the first; each event records the model
  that labelled it.
- The app learns from every night: the Night report asks about the clips
  its model is least sure of, every night feeds the training store, a
  larger model is trained on the server and distilled into one small
  model for both platforms, and a model ships, without an app update,
  only when it beats the current one on a fixed gold set of the owner's
  labelled nights (features 20 and 21). The same data tunes the phone's
  stage estimate against wearable nights.
- Accounts: the app starts with a guest (`AuthModule(guestStart: true)`)
  so onboarding needs no sign-up; just before the paywall an account is
  required (Apple on iOS, email, Google), linked to the guest so the uid
  stays and the trial is bought by the account. The owner's call, kept
  on 2026-12-07 against the risk of rejection under App Review 5.1.1(v):
  nights are backed up to the account, the account-based feature that
  guideline asks of a required sign-in.
- No Apple Music or Spotify: sounds are the app's own.
- Monetization: subscription only, monthly and yearly through RevenueCat
  (`forge_purchases`). Onboarding ends in the paywall and a trial must be
  started to use the app; there is no free tier. Yearly has a 7-day free
  trial, monthly none, and both paywalls are A/B tested on RevenueCat
  Experiments, which needs RevenueCat Pro (P4 A: the trial is what makes
  starting easy, the test picks the paywall that converts). Prices:
  $39.99 a year and $7.99 a month, GetWorkout's (owner, 2026-12-11).
  RevenueCat is connected now (owner, 2026-12-11; feature 30), its store
  products in the App Store Connect app.
- Languages: en, tr, es, de, fr, pt, it, ja, ko (owner, 2026-12-11), and
  since 2026-12-14 GetWorkout's others, zh-Hant, pl, nl, ar, he, id, vi,
  th, sv, da, nb, cs, ro, uk, hu, and since 2026-12-15 ru, zh-Hans,
  fi, el, hr, sk, ms, hi and ca with their store listings, filling every
  App Store language (owner, 2026-12-15): the app follows the phone's language and Settings ›
  Language picks one; agents translate and a native review waits (Open ›
  Waits on the owner). The privacy policy and terms stay English. Feature
  24, Feature notes › Languages.
- Region: `europe-west1` for Firestore and functions, as the other apps.
- Cloud Functions: yes (Blaze plan), for account deletion, the nightly
  guest cleanup and `revenueCatWebhook`, which keeps `entitlements/{uid}`
  and `revenueEvents` for the admin panel (owner, 2026-12-11): the panel
  shows revenue, refunds and Premium, while nothing in the app gates on
  that record, so the store stays the one source of the entitlement.
- Notifications: local ones (the bedtime and trial reminders, the
  alarm) and remote push for announcements through `forge_messaging`, as
  GetWorkout (owner, 2026-12-11): the panel reaches users without a
  release. No new permission ask: a push follows once the existing asks
  allowed notifications (feature 27).
- Review prompt: `forge_review` with the app's own question first, asked
  only after a good morning report or a few opened days (owner,
  2026-12-11): the store hears from people who like the app, and the
  others reach feedback instead (feature 25).
- App gate: maintenance, required and recommended updates from Remote
  Config through `forge_app_gate`, held back during a night (owner,
  2026-12-11): a broken version can be stopped without cutting into a
  night or a ringing alarm (feature 26).
- Device registry: every install, guests included, in
  `users/{uid}/devices/{installId}` (owner, 2026-12-11): push needs its
  token and support sees a user's devices (feature 28).
- Admin panel: brought to GetWorkout's level, with Sync from RevenueCat
  and a refunds and billing-issues card built in the forge for both apps
  (owner, 2026-12-11): one panel runs both apps' operations (feature 29).
- Store offers: a win-back offer for lapsed subscribers on the paywall
  (iOS 18 and later) and one month free on the cancel path in Customer
  Center; no offer for leaving the paywall (owner, 2026-12-11): it wins
  back leaving users without teaching new ones to wait for a discount
  (feature 31).
- App Check: on both projects, monitoring only, enforced per product
  after release; Play Integrity at the first Play upload (owner,
  2026-12-11): enforcing before nearly every real request is verified
  would lock users out (feature 32).
- Live Activity for the night on iOS (owner, 2026-12-11): the alarm on
  the lock screen and the Dynamic Island, and Snooze and Stop there while
  it rings (feature 33). Android has the night's notification already.
- Sound models ship through Remote Config (`sound_model`) and Storage
  (`forge_remote_model`), not Firebase ML's downloader: free on the
  existing project and format-free, where Firebase ML takes only
  TFLite and iOS classifies with Core ML.
- Sounds: generated with ElevenLabs under a paid plan (Starter or above:
  sounds made during a paid subscription keep their commercial licence
  after it ends; those made outside one or with Beta features cannot be
  used commercially) and downloaded from Storage's `sounds/`
  (`forge_remote_assets`), not bundled: the app stays small and a
  monthly batch reaches every user without a release. Files are kept on
  the device and play offline; only the alarm tones are bundled, so an
  alarm rings whatever was downloaded.
- UI: the app has its own design system from the start and no screen uses
  `forge_ui` widgets, by the owner's choice; this departs from the forge's
  "forge_ui before the design phase". The direction is picked from
  drawings right after the scaffold and every screen is drawn in the
  studio before it is built, under the forge's `workflow/design.md`. The
  screens forge packages ship (sign-in, email verification, link account,
  notification permission, account deletion, feedback) are rebuilt in the
  app on those packages' cubits. The studio lists no Forge components:
  every component, buttons and sheets included, is GoodNight's own.
- Mascot and scenes are drawn in code (painters and fragment shaders), not
  Rive or Lottie: an agent can make every state and nothing is bought. The
  mascot sits behind one widget with named states, so a Rive file could
  replace it later.
- Navigation: four tabs, Tonight, Journal, Insights and Sounds; Settings
  opens from Tonight.
- Shared code, written in the forge: `forge_night_capture` (the overnight
  session, native on both platforms), `forge_sleep` (stages, metrics and
  score in pure Dart), `forge_alarm`, `forge_soundscape`, and sleep reads
  added to `forge_health`. Puff and the scene are GoodNight's own and live
  in the app: their painters and blends are tied to these drawings, and no
  part was generic enough for a package (settled at feature 3). Line icons
  render through `flutter_svg`.

## Features

Ordered by dependency. 2, 4 and 5 are independent of each other and start
together; the package halves of 8, 10 and 13 can be pulled forward. Demo
after each group: foundation (1-3), the night (4-9), understanding
(10-12), the door (13-16), Android (17-19). 20 and 21 were added later
and are in v1: 20 follows 9, and 21 follows 20 and 14.

- [x] 1. Scaffold and services — none — the app runs on the iOS simulator
  and the Android emulator against the dev project; a guest starts, links
  email, Apple and Google, sends feedback and deletes the account; the
  minimum OS versions are set.
- [x] 2. Design direction — canvas, studio — the owner has picked the
  mascot, the living scene and the look from drawings of Tonight, Night
  report and one onboarding step; the studio holds the mascot's states and
  the base components.
- [x] 3. Design system in code — the four-tab shell — theme, base
  components, the mascot with its states and the living scene are in
  Widgetbook and run smoothly on the owner's iPhone; Tonight shows the
  mascot in its scene.
- [x] 4. Night capture on iOS — a debug screen — a night started on the
  owner's iPhone survives eight hours locked, writes its log every minute,
  and the log can be exported.
- [ ] 5. Sleep analysis — none — an exported night log yields stages,
  metrics and a score; unit tests pin every formula; on five of the
  owner's nights, sleep onset and final wake fall within 15 minutes of
  what the owner noted.
- [x] 6. Night store and Journal — Journal, add night, edit night — nights
  persist; a manual night can be added, edited and deleted; Journal shows
  them by month.
- [x] 7. The tracked night — Tonight, Night setup, Sleep mode, Morning
  check-in, Night report — a night is started from Tonight, ended in the
  morning, checked in and reported with score, stages and metrics; an
  interrupted session still gives a report that says so.
- [ ] 8. Alarm — alarm in Night setup, the ringing alarm — a set alarm
  rings with the phone locked and silenced; snooze and stop work; the
  smart window rings early in light sleep and never later than the set
  time.
- [ ] 9. Sound events and clips — the sound part of Night report, clip
  settings — snoring, coughing and talking sit on the night's timeline
  with playable clips; a clip stays until it is deleted.
- [ ] 10. Health import — Health in Settings, source labels — a wearable's
  night appears in the morning with stages and vitals; with a phone night
  for the same day, stages come from the wearable and sounds from the
  phone.
- [ ] 11. Insights — Insights — week and month views show score, duration
  against the goal, regularity, sleep debt and stage shares from three
  nights on.
- [ ] 12. Factors — tags in Night setup and Night report, factors in
  Insights — tags are set per night; a factor with enough nights shows its
  average difference.
- [ ] 13. Soundscapes — Sounds, the mixer, sounds in Night setup and Sleep
  mode — a theme plays with the phone locked; layers are added, removed
  and balanced; thunder never repeats back to back; the timer fades out;
  the v1 library is generated and loops without a seam.
- [ ] 14. Onboarding — the onboarding flow — a new install goes through
  tour, questions, consent and permissions to a plan summary; every
  permission can be refused without breaking the app.
- [ ] 15. Paywall and entitlement — paywall, Subscription in Settings —
  without an entitlement only onboarding, sign-in and the paywall open; a
  trial starts, restores and survives a reinstall.
- [ ] 16. Account and backup — link account, sign-in, feedback, account
  deletion, Account and Data & privacy in Settings, all in the app's own
  components — a guest links an account; summaries return on a second
  install; export and delete-everything work; rules tests cover the model.
- [ ] 17. Reminders — Notifications in Settings — the bedtime reminder
  fires at the chosen lead time and stops when turned off.
- [ ] 18. Night capture on Android — none new — the tracked night survives
  eight hours with the screen off on the test phone.
- [ ] 19. Android pass — every screen — every flow is checked on the
  emulator, and capture, alarm and Health Connect on the phone.
- [ ] 20. Sound labels and model updates — the label question in Night
  report — the report asks about the one to three clips the model is
  least sure of; a downloaded model replaces the built-in one without an
  app update; every event records its model.
- [ ] 21. Training store and training — none new — every night uploads
  its segments, epochs, events, labels and wearable stages after the
  morning pass and then deletes the segments; a training run compares
  the candidate models on the gold set and ships the winner through 20.
- [ ] 22. Sun times — the location ask in onboarding and Settings, the
  morning light line, day length in Insights — with location allowed, the
  scenes' dusk and dawn follow the real sunset and sunrise, the morning
  suggests daylight after sunrise, and Insights sets day length beside
  sleep; refused, nothing breaks.

- [ ] 23. Admin panel — a Flutter web panel, not in the app — an admin
  signs in on dev's and prod's panel sites, finds a user and deletes them,
  answers feedback by email, sees the sound catalog, the live sound model
  and the users' label answers and can go back to Apple's model, and reads
  installs, the onboarding funnel, nights and crashes on the Dashboard.

24 to 33 were added on 2026-12-11 (the owner's picks, Decisions). 24
comes first: its slice 0, the strings' groundwork, then the strings
extracted in parallel slices (`workflow/l10n.md`), then the
translations. 25 to 28 build on forge packages GetWorkout uses; 29 needs
30; 31 needs 30 and the store products.

- [ ] 24. Languages — Settings › Language, every screen, the permission
  texts — the app follows the phone among its 33 languages (Decisions),
  English for any other; Settings picks one; every string,
  notification, time, date and duration and the sound catalog's 29 layer
  and 7 theme names show in the language picked.
- [ ] 25. Review prompt — the app's question, the store's prompt, the
  feedback form — the question comes at the moments of Feature notes ›
  Review prompt and never at the times it lists; yes opens the store's
  prompt, no the feedback form with source `rating`.
- [ ] 26. App gate — maintenance, required update, recommended update,
  in the app's own components — each shows from Remote Config, a
  required update blocks the app, and none shows during a night, a
  ringing alarm or check-in, coming as they end.
- [ ] 27. Push and announcements — the tapped push's screen; the
  panel's Announcements — an announcement sent from the panel to one
  language and audience reaches a phone with notifications allowed,
  sounds, and its tap opens the screen it names, never over a night.
- [ ] 28. Device registry — the admin user page's devices — every
  install, guests included, writes its device; the panel lists a user's
  devices; signing out clears the push token.
- [ ] 29. Admin panel at GetWorkout's level — Announcements, App
  settings, Premium on Users, the Dashboard's revenue and paywall test,
  Sync from RevenueCat, refunds and billing issues — an admin sends an
  announcement, changes a Remote Config value, grants and revokes
  Premium, syncs a user from RevenueCat and reads revenue, refunds and
  the paywall test.
- [ ] 30. RevenueCat — none new — the app buys through RevenueCat's
  project (entitlement `premium`, offerings, keys) and
  `revenueCatWebhook` writes `entitlements/{uid}` and `revenueEvents` on
  dev and prod.
- [ ] 31. Store offers — the paywall's win-back offer, Customer Center's
  cancel path — a lapsed subscriber on iOS 18 or later sees the win-back
  offer on the paywall; cancelling in Customer Center offers one month
  free.
- [ ] 32. App Check — none — both projects verify the app's requests in
  monitoring, and the share verified shows per product.
- [ ] 33. Live Activity — the night's lock screen and Dynamic Island
  (iOS) — a tracked night shows its alarm time and smart window, turns to
  Good morning after the alarm time, counts down a snooze, offers Snooze
  and Stop while it rings, opens Sleep mode on a tap and ends with the
  night.

After v1: sleep stories and breathing, an AI coach, dream
journal, naps, widgets, a watch app, writing to the health store, older
OS versions.

## Open

### An agent can do now

- Before App Review: a build from a `main` with all 33 languages (the
  nine of 2026-12-15 and later) goes on version 1.0.0 with both
  subscriptions; build 158 has nine languages, opens no legal page and
  still runs on iPad. Check on the simulator that the paywall's Terms
  and Privacy, Settings' Privacy policy, the consent step's policy
  button and the email sign-in's terms line open the pages in the
  browser (not checked yet: the simulator was busy with the store
  screenshots), and the nine languages of 2026-12-15 on the main
  screens for clipped text, Hindi and Simplified Chinese first (not
  checked yet, for the same reason).
- App Store discovery (owner, 2026-12-15): three custom product pages
  tied to search keywords (snoring, sleep sounds and white noise, smart
  alarm), from the store screenshots once they exist; no in-app events;
  no pre-order. The featuring nomination "GoodNight launch" (App Launch,
  iPhone) is a draft with 15 January 2027 as its date: set the real date
  and submit it once the build is in review.
- After App Review approves the subscriptions: the yearly plan's
  win-back offer `goodnight_yearly_winback` (one month free, at least a
  month paid, lapsed 1 to 12 months, every territory; owner,
  2026-12-15); App Store Connect refuses offers on unapproved
  subscriptions.
- The store screenshots (`design/decisions.md`, Store screenshots): eight
  1320x2868 per store locale, captured from the app on the iOS simulator
  in each of the 33 app languages (a regional locale uses its language's)
  with demo nights, composed on the Night garden scene with Puff and the
  benefit captions in each language, no enlarged callout (owner,
  2026-12-15), then uploaded to App Store Connect
  (the forge's asc_screenshots tool) and kept for Play. GetWorkout's
  store screenshots procedure and its tool/store scripts are the model.
- Smart wake's film in the studio (`design/studio.html`, SleepWave and
  Onboarding · Smart wake) still draws the night act at 11.28 s with
  its stop before the show; the app plays 8 s and one movement
  (Feature notes › Onboarding). Redraw it once the owner has seen the
  new timing on a phone; the film, Not now on Health and location and
  Allow location moving on at once are checked on the simulator.
- The owner's onboarding pass picks (the Onboarding pass row of
  `design/decisions.md`): Welcome's calming wave opening (O19 B, PR
  #103), the listening step on the earlier ring with the level alone
  (L5 A) and the plan step's answer-to-result rows (P2 A) are built and
  passed the simulator check on both phone sizes. With forge v0.106.0
  (LC) iOS lights Snoring, Cough and Talking as they are heard; Android
  lights only Noise. Left: on the owner's iPhone, a profile-mode check
  of the opening and the kinds lighting (the simulator's microphone
  heard no sound played on the Mac).
- Feature 18's emulator check (Feature notes › Night capture), against
  `goodnight-dev`, done on 2026-12-08 except two points: Start sleep
  from the visible app shows the "Tracking your night" notification in
  the Night channel and a log whose start line has
  `"platform":"android"`; with the screen locked the log gets two epochs
  a minute; Hold to end writes the stop and end lines and the report
  reads the log; a night killed mid-way is recovered at the next launch
  and reported Partial, stopped at its last epoch, with its sounds; a
  call leaves a gap line and capture resumes after it. After that call
  the sounds were timed inside the gap: forge's Android capture now
  puts its audio clock back on the wall clock when hearing resumes
  (forge v0.104.1, pinned): on the emulator the sounds after a call
  start where hearing resumed. Left: a start from the background
  refused (no path to it from the UI). The emulator hears the Mac's
  microphone only after `adb emu avd hostmicon`, and after a call it
  hears a full-scale tone.
- Feature 8's in-app alarm (Feature notes › Alarm): `forge_alarm` rings
  its own rising tone through the capture's audio session with a
  time-sensitive notification (Snooze, Stop) in place of AlarmKit; the
  AlarmKit extension, App Intent and alarms permission go. Checked on
  the simulator (2026-12-06 and 2026-12-07) with the draft tone: it
  rings, snoozes, a snooze limit of 1 offers only Hold to stop, and it
  stops into check-in. The tone is now the catalog's Dawn chime
  (`assets/alarm/dawn_chime.wav`); an agent on the simulator cannot hear
  it, so whether it rings rising is judged on the iPhone. Left for the
  owner's iPhone: a night with the alarm a few minutes ahead, the phone
  locked and silenced, in Focus; it rings Dawn chime rising, snoozes and stops from
  the notification into Morning check-in; smart wake rings early in the
  window; Night setup's 14-hour line, the wheel settling back and Start
  off past it; with notifications
  refused in Settings, the alarm card's line and Start's sheet, and that
  both go after turning them on and coming back.
- Feature 10, Health import (Feature notes › Health import), is merged
  and checked on the simulator (2026-12-07): the v6 to v7 migration on
  existing nights, Settings' order (SO A), the Apple Health sheet,
  Connect and iOS's ask (on iOS 27 it adds a step for how much history
  to share: the past 30 days or all), No data yet, and Open the Health
  app opening Health. The iOS 27 simulator's Health app stays black, so
  no samples could be added there. The first device build registers
  HealthKit on the App ID (`-allowProvisioningUpdates`, as Sign in with
  Apple was). On the owner's iPhone and Apple Watch: a real night in the
  Journal and its report (REM lane, Sources, vitals), Insights' Stages
  with REM, its source name, and a tracked night merged with the
  watch's night of the same day.
- Tonight without phone measurement (WT A; Feature notes › Tracked
  night) is checked on the simulator from a clean install (2026-12-08):
  with Apple Watch answered and the microphone refused in the listening
  demo, Tonight shows "Apple Watch · via Apple Health" and the note in
  place of Start sleep; Allow the microphone opens iOS Settings (its
  first page on the simulator, not the app's); allowing it there brings
  Start sleep back. iOS ends the app when a permission changes in
  Settings, so the return is a relaunch and the foreground check runs
  only on Android. With Phone only and the microphone refused, the
  Journal note with no source line. The same install wrote the profile
  to `users/{uid}` with no `profilePending` row left. On the Android
  emulator (2026-12-08) Tonight shows "Your watch · via Health Connect";
  the link asks for the microphone twice, then opens the app's App info;
  allowing it there brings Start sleep back on return, in the same
  process. Left: on the owner's iPhone, which Settings page the link
  opens.
- A night's time axis (`gnNightAxis`) drops the middle label when its
  nearest 10 minutes fall outside the night (#57): checked on the
  simulator (2026-12-07), a one-minute night's replay and Sounds card
  read only 21:32 · 21:33. The Stages chart has no short night on
  screen, so its case stays unit-tested.
- Whether the minimum iOS can drop below 26 now that AlarmKit is gone
  (Decisions): a question for the owner with the release.
- Feature 14's slice 5, the questions and consent (What brings you
  here, What affects your sleep, Sex, Age, Your sleep data, Your sleep
  so far without Health, Watch), is checked on the simulator
  (2026-12-07, a clean install against `goodnight-dev`), and on the
  Android emulator (2026-12-10, a clean install): the Watch step's
  "A watch or band" and "GoodNight reads it from Health Connect.";
  after Watch the profile in dev's `users/{uid}` (`wearable` true, the
  reasons and factors picked) and no `profilePending` row left in the
  app's database. Your sleep data named Apple Health on Android; it
  names Health Connect there now, seen on the emulator (2026-12-10).
  Not built: the privacy policy link
  (inert until its address, Waits on the owner). The profile write's
  retry (Feature notes › Onboarding) is unit-tested (a failed write
  cannot be forced on a device).
- Feature 14's slice 6, the Health step and Your sleep so far from
  Health (the averages card, its wheel sheets, the last 14 nights, the
  no-history banner over the wheels), is checked on the simulator
  without history (2026-12-07, a clean install): the Apple Health step
  and its three lines, Allow with iOS 27's added screen for how much
  history to share, and the "No sleep history from Apple Health yet"
  banner over the wheels. The iOS 27 simulator's Health app stays black
  and the app gets no seeding path or HealthKit write access, so the
  from-Health card is checked only on the owner's iPhone with Apple
  Watch nights: the card's averages
  and source, the bars, editing a time, Watch left out, and the targets
  in Settings' Sleep section. On the Android emulator (2026-12-10) the
  step names Health Connect, Allow opens Health Connect's own
  onboarding, and its Go back moves on to the wheels with "No sleep
  history from Health Connect yet" and no offer to install it. Health
  Connect cannot be missing on Android 14 and later (minSdk 34); on
  the emulator, disabling its controller made the system's permission
  controller crash and leave the app, which stayed on the step and
  asked again once it was back.
- Feature 14's slice 12, sign-in (Keep your nights) and the end of the
  steps, is checked on the simulator (2026-12-07, a clean install):
  Sign in with Apple (ink) and Continue with Google (secondary) as the
  main buttons, then the email and "I already have an account" text
  buttons (SI1 B); Continue with Google opens iOS's sheet and Cancel
  returns quietly to the step. No account was created. Left for the
  owner's iPhone, with their own Apple ID and Google account: Sign in
  with Apple and Continue with Google linking the guest (same uid, its
  `users/{uid}` profile in place), an ID that already has an account
  asking "Use your existing account?" and signing in to it, its profile
  unchanged; and SI2 A, an ID with no account from Welcome's "I already
  have an account" going on with the questions and the consent. The
  email path creates real accounts in `goodnight-dev`, so its check
  needs the owner's yes and a throwaway address, deleted from Settings
  after: creating an account reaches the paywall placeholder with the
  same uid; signing in to one leaves its profile unchanged; offline, the
  failure's Try again; a relaunch at the paywall returns to it. No email
  verification page shows after creating an account (feature 16).
- Feature 14's slice 1 built the stored targets,
  their watch moving the target bed and the reminder at once, the
  computed bed in scores (D2a B) and the evening counted from the wake
  (Feature notes › Design system, › Sleep analysis and › Alarm).
  Built in slice 7: the tour films (the O13 A opening, the O14 A night
  tour, the O15 vignette) as `lib/core/scene` widgets with their
  Widgetbook cases, and a chip for every sound of the night in the
  report's replay (SC A). Welcome, Tour: night and Tour: morning
  report show them, and every step has the music button over the bed;
  checked on the simulator (2026-12-07, a clean install): the opening
  film, Welcome, the music button muting and unmuting (the bars shrink,
  the button dims), the night tour film and the morning tour. Left for
  the owner's iPhone: the films' smoothness, the bed with the silent
  switch on, the tour's rings and landings and the chips' ticks felt,
  and none with the Haptics switch off.
- Feature 14's slice 9, the listening demo (Feature notes ›
  Onboarding), is checked on the simulator (2026-12-07): the step and
  its ring, a refused microphone's "Puff can't hear your room" with
  Continue and Open Settings, and the music button muting and
  unmuting. Left for the owner's iPhone: the live level and its dB against the
  room, the soft tick felt while recording, and the bed fading out
  before the microphone opens and back after (the flow provides its
  `MusicBedCubit`). On the Android emulator (2026-12-10): Allow
  microphone brings Android's `RECORD_AUDIO` ask; Don't allow shows
  "Puff can't hear your room"; Open Settings opens the app's App info,
  and allowed there, the step listens on return (the emulator started
  without audio read 0 dB). Phone measurement off after a refusal (D9 A)
  is derived, not stored, when Tracked night uses it (Feature notes ›
  Onboarding).
- Feature 14's slice 10, the bedtime nudge, Building your plan and the
  plan summary (R5 B, R8 A, O7, PS1 A; Feature notes › Onboarding), is
  checked on the simulator (2026-12-07), PS1 A included: phone only
  with the microphone refused shows "Nights you add in the Journal"
  with its muted line; TB C's fade along every scene's top (Feature
  notes › Design system) on a clean install, dimming the sun behind
  Back on Apple Health and Your sleep so far and the moon's edge behind
  the music button on Watch. Slice 10 is complete on the simulator.
  Left for the
  owner's iPhone: Turn on, allowing in iOS Settings and coming back
  moving on (the simulator's Settings page for the app is blank), and
  the rows' and the summary's haptics.
- Feature 14's slice 11, the location step (G1 A, G2 B, G3 B, L1 A), is
  checked on the simulator (2026-12-07) with a simulated location:
  before the ask the sky drew the time zone's year and "Dec · 9 h
  20 min" with no clock times; Allow location brought iOS's prompt and,
  allowed, moved on to Building your plan; a relaunch resumed there and
  Back skipped the step to the nudge. Refused, checked on the simulator
  (2026-12-07): a relaunch onto the location step opened on the "From
  your time zone" chip, its note and Continue, and onto the listening
  step on "Puff can't hear your room"; undetermined, both showed their
  ask and iOS's prompt. Refused, Continue moved on to Building your
  plan with Settings' Sun and sky still on the estimate (2026-12-10).
- Feature 14's slice 8, Smart wake (Feature notes › Onboarding), is
  checked on the simulator (2026-12-07): the SleepWave scene (with its
  Widgetbook case), the window panel, Set alarm, and Off picked in it
  opening Night setup on Off (WO A), and Settings' Smart window row
  reading "Off" (2026-12-07).
- Feature 15, the paywall and entitlement, is checked on the simulator
  (2026-12-07), onboarding put at its paywall stage in the database:
  paywall A with "Last step", the reminder line reading "Check the date
  in Settings" with notifications never asked, Yearly picked with "Try
  for $0" and the billed price the largest; Monthly's banner, renewal
  and Subscribe; a trial reaching Tonight and kept over a relaunch;
  Settings' Subscription section and the dialog before deleting; the
  fake store's shield variant, an ended subscription back at the
  paywall without "Last step", music or trial, Restore finding nothing,
  and Subscribe reaching Tonight. Not seen, unit-tested only: the mute
  carried onto the paywall, the Cancel, Pending and No network modes and
  the billing-issue line; for the owner's iPhone: the trial reminder
  arriving.
- Feature 17, the bedtime reminder, is merged and checked on the
  simulator (2026-12-07): Settings' row, sheet and lead times with that
  evening's times; the row following the lead time; Tonight's card at
  the computed bed (22:30, 22:15 with a 45-minute window) and the
  reminder moving with it; the system ask on turning the switch on;
  refused, the "Notifications are off" sheet, the line under the row
  with Turn on opening the app's page in iOS Settings, and the alarm
  card's shared line. Left for the owner's iPhone: a reminder a few
  minutes ahead arriving locked, with the alarm's Snooze and Stop still
  working beside it; tonight's gone once a night runs; the line going
  after allowing notifications in iOS Settings and coming back (the
  simulator's Settings page for the app stays blank). Android's build
  with `flutter_local_notifications` is untried. Onboarding's
  refused-at-the-alarm case (R8 A) is built in feature 14's slice 10
  (above).
- Feature 21's upload half (Feature notes › Training store) is merged
  (PR #70, drift v13), with `forge_functions` v0.101.0
  for `otherFiles`. Rules and functions are deployed to `goodnight-dev`.
  Checked on the simulator (2026-12-08): the v12 to v13 migration, an
  old night queued without segments and its manifest uploaded, a label
  answer sending the manifest again, a new night's segments packed,
  uploaded and deleted from the phone, both objects in
  `goodnight-dev-training`, and deleting the account emptying its
  `training/{uid}/`. Left: the device check on the owner's iPhone (a
  real night on Wi-Fi).
- Feature 21's training half (Feature notes › Training store), in order:
  `tools/training_access.sh dev` has run (2026-12-08: the read-only
  service account, the pool and the repo variables) and the Training
  workflow ran green on dev with no gold set, ending without a
  candidate. Left: once the owner has recorded nights, add them to the
  gold set and have the owner label them on the page; dispatch the
  Training workflow on dev; show the owner its report; after their yes,
  ship with `tools/ship_sound_model.sh dev <run id>` (never run yet) and
  check the next night records the new id. Prod at release:
  `tools/training_access.sh prod`, then `tools/ship_sound_model.sh prod
  <dev run id>` with the model live on dev.
- At release, for feature 21: create `goodnight-prod-training` in
  europe-west1 as the dev one was (Operations), link it to Firebase,
  deploy `firebase deploy --only storage,functions --project
  goodnight-prod`.
- Feature 9 is merged and checked on the simulator (2026-12-07): a short
  night with speech played near the microphone gave the report's Sounds
  card, the grouped list, playback, deleting a row with Undo and Save
  clips. On the owner's iPhone, checked
  on 2026-12-06: clips loud enough, unclipped, and heard with the ringer
  switch off. Built since: deleting quiet noise's clips after the
  morning pass, never backed up, and settling those kept before at
  launch (Feature notes › Sound events), unit-tested only. Left on the
  iPhone: those deletions on a real night, the morning
  after a night (playback, not measurement mode), and that a clip played
  during a night is not cut into it (`flutter_soloud` and
  `audio_session` are new; the Android build with `flutter_soloud` is
  untried). Checked on the simulator since (2026-12-08, a seeded night
  two weeks back): its list reads "Wednesday 25 Nov · 1 sound", Cough
  with no row reads "No coughing heard.", and a clip whose file is gone
  shows "Could not play this clip." in the sheet. A night's sounds are
  deleted with the night.
- Feature 11's Insights tab is merged and checked on the simulator
  (2026-12-07): the fewer than three nights state, Week with its
  comparison, every card, Month, and stepping back to the first period.
  Its Bed and wake card draws the computed target bed (Feature notes ›
  Alarm). Left: its device check.
- Feature 12 is merged and checked on the simulator (2026-12-07): v8
  data migrated to v9 and opened; Night setup's Tonight card listed
  onboarding's pick first; tags picked before a night killed after two
  minutes showed on the recovered night's report; Edit and Done saved at
  once (Feature notes › Insights and factors). Left, on the owner's
  iPhone or a later check with seeded nights: Insights' Factors card
  (progress from three nights, bars from five each way, the Score and
  Time asleep switch, a tapped row's sentence), the report's workout
  chip (the iOS 27 simulator's Health app adds no samples), and a night
  not kept showing no Edit.
- Deleting a night: every night can be deleted, tracked ones included,
  from the Journal's swipe and the report (Feature notes › Night store), with its sounds and
  its log; coded with unit tests, reviewed and fixed. Checked on the
  simulator (2026-12-07): a tracked night deleted from the report left
  the Journal empty and stayed gone after a relaunch, its tombstone
  kept and its log folder empty. Checked on the simulator (2026-12-08)
  after PR #80: a tracked night deleted by the Journal's swipe left the
  Journal empty, its tombstone kept and its log folder empty; a manual
  night then added on that day stayed after a relaunch and the tracked
  night did not come back; a night killed in Sleep mode was recovered at
  the next launch beside it (Feature notes › Tracked night). The cases
  that need a failed save or a failed log deletion rest on unit tests.
- Feature 22's device check on the owner's iPhone: Tonight's morning
  light line before and after sunrise (it shows only in the morning),
  the microphone banner once refused, the first light scene from a real
  place (Feature notes › Sun times).
- Feature 22's parts that wait: the onboarding location step (G1-G3,
  L1) is built in feature 14's slice 11 and checked on the simulator,
  refusal left (above). Day length on NightsChart in Insights (G7 A,
  G8 A, TW A) is checked on the simulator (2026-12-08, Feature notes ›
  Sun times): the v9 to v10 migration on existing data, a week whose
  last nights carry civil dawn and dusk and show the paler band at
  both ends, and older nights with daylight and no band. Left: the
  Month view's "Days are … than on …" line over weeks of real nights.
- Settings' banners still to come on the same pattern (L3 A): the
  Apple Health banner with feature 10, if it can be built at all, as
  iOS does not report a refused read.
- Onboarding's haptics, with feature 14: the moments are coded,
  Settings' Haptics switch is built (Feature notes › Onboarding), and
  every moment the studio gives a step plays there through it; left:
  the device checks, which wait for the owner's iPhone: `forge_haptics`' list (its library
  notes), the wheel and mood slider ticks with the switch on and off,
  then an Android phone with touch feedback off.
- The drift database file's iCloud backup exclusion (Decisions, the
  cloud entry; Feature notes › Night store), through forge_device's
  `BackupExclusion` (v0.98.0), is checked on the simulator (2026-12-08):
  with the attribute removed, a launch and again a relaunch set
  `com.apple.metadata:com_apple_backup_excludeItem` on
  `Library/Application Support/good_night.sqlite`.
- Android's backup exclusion (`data_extraction_rules.xml`, Decisions,
  the cloud entry) is checked on the emulator (2026-12-08): the merged
  manifest names the rules, and a `bmgr backupnow` run on the local
  transport measured every file under `files/` but `good_night.sqlite`
  (`nights/` and `training/` were not there yet). On 2026-12-10, with
  the sound library downloaded, the rules parsed `files/sounds` as
  excluded and the run measured none of its files. The debug build's run
  ended "Size quota exceeded", from its `app_flutter` snapshots; a
  release build's size is left for the Android test phone.
- Feature 16 (Feature notes › Account and backup) is checked on the
  simulator against `goodnight-dev` (2026-12-08): the v10 to v11
  migration, a guest's sync and tombstones, the Sign in page with its
  errors and the Create one switch, Google's cancel, Export my nights,
  Delete all nights, a guest's deletion to Account deleted (also after a
  relaunch) and Welcome, an email account created and verified with the
  card's backup line, a reinstall restoring its nights with their civil
  dawn and dusk, its deletion removing the auth user and `users/{uid}`,
  and Help and feedback with the keyboard up. Left for the owner's
  iPhone: linking and signing in with Apple and Google with real IDs
  (an ID with an account asking "Use your existing account?"), and
  deleting an Apple account (Open › Waits on the owner).
- Settings' Sleep section (D10 A, feature 14's slice 13) is checked on
  the simulator (2026-12-07): the defaults, the wheels' ends, and the Bed
  row and Tonight following a new goal or wake at once. Left for the
  owner's iPhone: the bedtime reminder's time moving with them
  (notifications were off on the simulator). Its Haptics section is
  built.
- Onboarding's music bed (`lib/features/music_bed`) is merged and the
  flow calls it; its device check waits
  for the owner's iPhone: heard with the silent switch on, stopped when the app is
  hidden or the phone locked and back on return, smooth fades and an
  unheard loop point, the microphone opening cleanly after `fadeOut`
  and the bed back after the listening step, other apps' audio resuming
  after a stop.
- The sky picks are coded (Feature notes › Design
  system). Seen on the simulator by day and in rendered scenes (phases,
  the arc, dusk, first light, dawn); the night scene, Sleep mode and the
  ring at a real night hour are left for the owner's iPhone, with
  feature 8's check: that the risen sun at the ring is not hidden by the
  dimmed scene or the buttons.
- Feature 13 is checked on the simulator (2026-12-08): First mix, the
  Sounds tab (themes, drag, pinch, the timer sheet, Save mix across a
  relaunch, the new icons), Night setup's card and its sheet, Sleep
  mode's control, the report's shaded band, RS A on a restored night,
  `soundsPlayed` and the `soundscape` mix in dev's Firestore, and the
  training uploads beside it. Left: its device check.
- Feature 13's device check, on the iPhone (Feature notes ›
  Soundscapes): a theme plays on with the phone locked and the silent
  switch on; a 15-minute timer fades out over 30 s and stops; loop takes
  crossfade without a click; thunder never repeats back to back; the
  First mix step changes the bed at once and its pick is the Sounds
  tab's after onboarding. Then `flutter_soloud` beside a recording
  session: sounds started before a night and a night started while
  sounds play both keep recording with a sane noise level and no sound
  events while sounds play, cutting resumes after the timer's fade, and
  ending the night while sounds play leaves them playing. On the
  emulator (2026-12-09) sounds played without a night run the media
  playback service with its silent "Your sounds are playing", and Stop
  leaves neither. With feature
  13's night parts: Night setup's Sounds card and its mixer sheet
  (orbs dragged in the sheet, not closing it), Sleep mode's control
  pausing and playing again with the time left, and the next morning's
  report shading the lane where the sounds played, or saying they
  played all night.
- The downloaded library: `content/sounds.json` is a new catalog
  (themes Night garden, the main one, Rainy cabin, Still room, Ocean
  shore, Forest night, Storm and Night train, in three batches)
  and `tools/make_sounds.py` makes and publishes it to Storage's
  `sounds/`; its one alarm tone, Dawn chime, is bundled (`pick` writes
  `assets/alarm/<id>.wav`, declared in pubspec.yaml and rung by
  `AlarmModule.tone`). The app downloads it (Feature notes ›
  Soundscapes; merged in PR #117); nothing is bundled now, so a
  fresh install passes the onboarding's gate only against a project
  with a published catalog (dev has all three batches and Wolf howl in
  Forest night's ring, catalog version 5; prod the same catalog, at the owner's word,
  2026-12-10); `storage.rules` with `sounds/` is deployed to dev
  (2026-12-09) and to prod's default bucket (2026-12-10). Checked on the simulator (2026-12-09 and
  2026-12-10): a first launch online (the line, "Gathering the night's
  sounds", then the opening with its music), a later launch showing
  nothing, the files kept out of the iOS backup, a theme chip's glyph,
  fill and switch with the current mix playing on, the newest tap
  winning (the earlier theme still landing), a floating orb dragged in
  waiting with its arc and joining as it lands, All sounds (marks, a
  layer of another theme added, a full mix's banner and dimmed layers,
  a layer still downloading counted in the 9 with its arc), My mix
  (chip first, title, saved across launches), a saved mix with a
  layer's files deleted playing after the busy control in the Sounds
  tab, Night setup's sheet and Sleep mode (a launch alone does not
  fetch them; Play does), Play pressed with files missing then a theme
  picked (the theme shown plays), the level control in the Sounds
  tab and Night setup's sheet, and with no catalog published (dev's
  hidden for a minute at the owner's word, 2026-12-10) "The sounds
  could not load" with Try again, the retry by itself at 30 s, and
  once it was back Try again passing on to Welcome. Its checks left, on the owner's iPhone
  unless said: a first launch offline (the line, "Gathering the
  night's sounds" after 2 s, the no-art StatusView, Try again, and the
  retry when the connection comes back; the simulator cannot go
  offline without cutting the Mac's network); a theme change's failure snackbar and a dragged orb springing back
  on a failure; a snackbar raised from Night setup's mixer sheet seen
  above it; a catalog scene picture once published; sounds playing
  all night in airplane mode with the phone locked (iOS reads the
  files while locked); a catalog update (the saved mix still plays in
  airplane mode on the launch after it is published, the new files
  land behind once online, the launch after plays the new catalog and
  the old files are gone); Play pressed with files missing and the
  page left (on the simulator the files land before the sheet can
  close); tap against drag by hand with All sounds still
  opening, and the pinch's feel on the iPhone.
- A scatter sound's frequency (FQ1 A, FQ2 C, FQ3 A, Feature notes ›
  Soundscapes), checked on the simulator in First mix (2026-12-09)
  and in the Sounds tab and Night setup's sheet (2026-12-10): the
  two-row bar grows up clear of the ring's lowest orb, a loop's bar
  stays one row. Left: by ear the gaps at 1 and at 5. Its `firestore.rules` (a
  layer's optional `frequency`) is deployed to dev (2026-12-09) and,
  with the whole of `firestore.rules`, to prod (2026-12-10, at the
  owner's word, for a TestFlight build). In First mix the open two-row
  bar covers "Your mix" and part of the All sounds orb until an empty
  tap closes it, and in the Sounds tab the All sounds label; the owner
  has not said whether that is to change.
- Still room's and Night train's own scenes (SR A, NT A) and the
  layers' own icons (IG, IR, IO, IF and NI A, `design/decisions.md`,
  Scenes and layer icons) are built, unit-tested and drawn in the
  studio, and seen on the simulator (2026-12-14, iPhone 17): both scenes
  behind the ring in the Sounds tab (the fan turning, the window and
  curtains, the poles running past, the rain on the glass) with their
  layers' own icons in the ring and the floating orbs, labels readable.
  Left: the crossfade to and from them, and the icons in All sounds.
  Seen in passing: the moon sits behind the theme chips' row, and Night
  train's lamp glows behind the "SOUNDS" label.
- Each theme's scene behind the Sounds tab's ring (TS A, without Puff)
  is checked on the simulator (2026-12-08): all seven scenes behind the
  ring and orbs with readable labels, the crossfade on a theme change,
  and Storm's soft flash with its bolt while Thunder plays (none while
  stopped). On the iPhone SE simulator (2026-12-09) the ground and
  every orb show: the orbs' canvas ends above the controls and keeps
  its highest orb under the chips, shrinking on a short screen (as First
  mix does). Left for the owner's iPhone: the tab's frame rate.
- Feature 13's `firestore.rules` with the night's `soundsPlayed` (SB
  B) and the `soundscape` setting (MX B) is deployed to dev
  (2026-12-08); it goes to prod with the release; `rules_test/` runs in
  CI only.
- Feature 22's Android manifest: `geolocator_android` 5.2.x merges only a
  `GeolocatorLocationService` with `foregroundServiceType="location"` and
  no foreground service permission, and `forge_sun` only calls
  `getCurrentPosition`, so Play needs no location foreground service
  declaration. Check the release build's merged manifest before upload (a
  later geolocator adding `FOREGROUND_SERVICE_LOCATION` would change
  that).

- Feature 20 (Feature notes › Sound events), pinned at forge v0.100.0
  (`forge_remote_config` and `forge_remote_model` are new, so the first
  iOS build resolves their native parts). `storage.rules` with the
  models' read rule is deployed to dev's default bucket (2026-12-08),
  and `firestore.rules` with the sounds' `model` and `label` to dev
  (2026-12-08); both go to prod with the release; `rules_test/` runs in
  CI only. Checked on the simulator (2026-12-08): v10 data migrated to
  v12 opens; a short night with speech shows Help Puff learn under
  Sounds; ▶ plays and stops the clip; Yes thanks in the row for about
  two seconds, then the card goes; No shows What was it? with the other
  kinds and Something else; reopening the report asks the unanswered
  question again and not the answered; the answer reaches the event's
  doc in dev's Firestore with its `label` and `model`; events record
  `apple-sound-v1`. A release end to end is checked on dev the same
  day; the app fetches Remote Config at most every 12 hours, so on the
  simulator clear `Library/Application Support/Google/RemoteConfig` and
  the `group.<bundle>.firebase` preferences to fetch at once. Left: the
  same on the iPhone, and Remote Config's API on prod. Uploading a
  release: feature 21's ship script.

- Feature 23, the admin panel (Feature notes › Admin panel). Slice 1 is
  checked in Chrome against dev (2026-12-10) with the test admin of the
  forge's `LOCAL.md`: sign-in, the sign-ups with Load more, a user's
  page (nights kept, the last night and its source, no Premium), a
  thread seeded in dev arriving live in the inbox and closed, then
  deleted. Dev has the rules, the index and the five `admin...User`
  callables (2026-12-10) and the panel on its default site. (2) Sounds
  and model is checked in Chrome against dev (2026-12-10):
  `soundsOverview` and `soundModelReset` deployed to dev with the
  `label` index; the page loaded the live model, the label answers and
  the catalog; a test `sound_model` value set in dev was emptied from
  the page (Remote Config version 3 to 4); the panel redeployed to dev.
  (3) The Dashboard (`lib/admin/night_metrics.dart`,
  `functions/src/dashboard/`, `dashboardConfig`) is deployed to dev
  (2026-12-10) with the panel: it opens as the landing page with "No
  data yet", and Refresh now stored `dashboard/status` as `no-data`.
  `sendSupportReply` is deployed to dev (2026-12-10); a reply to a
  seeded thread failed with Gmail's `535 Username and Password not
  accepted` (the value stored was not an app password). The Functions
  secret `SUPPORT_GMAIL_APP_PASSWORD` was set from it in both projects
  (version 1) and both versions are disabled, so dev's reply fails
  until a new version is set; the test thread was deleted. Left, once
  the app password is stored (Open › Waits on the owner): a new secret
  version in both projects, dev's `sendSupportReply` redeployed and a
  test reply to the owner's yigitcuh@gmail.com (the owner's pick). The
  BigQuery exports are linked on both projects (the owner, in the
  console, 2026-12-10): datasets in EU, `firebase_crashlytics` and
  `firebase_sessions` with 425 days' partition expiration (set
  2026-12-10), as GetWorkout's; `firebase_messaging` and
  `firebase_performance` came with the link, as on GetWorkout. Once
  the first daily export creates `analytics_568347134` (dev) and
  `analytics_568376747` (prod): set their default table expiration to
  425 days (GetWorkout's `defaultTableExpirationMs` 36720000000), then
  the Dashboard in Chrome with data (Refresh now, a custom range); a user
  deleted from the panel; (2) a stale refusal of going back to Apple's
  model. The functions run as the default compute service account,
  which has Editor on both projects (read 2026-12-10), so BigQuery
  reads and jobs need no grant. The app logs the Dashboard's events
  (Feature notes › Admin panel), unit-tested only: left is a check of
  them in Firebase's DebugView on the simulator. Prod waits for the app
  password (the owner's call, 2026-12-10): then create the
  `goodnight-admin` site, deploy rules, indexes, every function and the
  panel (`tools/deploy_admin.sh prod`), and grant the owner admin with
  the forge's `tools/set_admin.sh`; the panel signs in with email and
  password, so the owner's prod account is created without a password
  and they set one with Forgot password.
- Feature 24 (Feature notes › Languages): every string is on a key and
  translated; the catalog with its names is published to dev and prod
  (version 6, 2026-12-11). Checked on the simulator (2026-12-11, iPhone
  16 Pro, iOS 27): Settings › Language, English unchanged, and Turkish,
  German and Japanese on the main screens, nothing clipped in Turkish
  and Japanese. The fifteen languages added on 2026-12-14 are checked on
  the simulator (2026-12-14, iPhone 17, iOS 27): Arabic through
  onboarding, the tabs, Sounds, the paywall and account deletion,
  Polish and Thai on the tabs, Sounds and the paywall, Traditional
  Chinese on Settings and Tonight. A long sound name (Polish "Ogrodowa
  harmonia") still runs under its neighbour's orb on the Sounds ring,
  as Italian's longest does. Their catalog names are on dev and prod
  (version 7, 2026-12-14), and the announcement functions with
  the new languages are on dev only, as features 25 to 33's are. The
  nine of 2026-12-15 (ru, zh-Hans, fi, el, hr, sk, ms, hi, ca): their
  catalog names are on dev and prod (version 8), the announcement
  functions with them on dev. Left:
  the other languages on the main screens for clipped or overflowing
  text.
- Features 25 to 33 (Feature notes › Review prompt, › App gate, › Push
  and announcements, › RevenueCat, offers and App Check, › Live
  Activity, › Admin panel). 30 comes before 29 and 31. The studio draws
  the review prompt, the gate's three screens, the Live Activity
  (NightLiveActivity), the alarm's lock-screen notification and the
  paywall's win-back offer, approved by the owner (2026-12-11,
  `design/decisions.md`, Yeni ekranlar); build them to match. The
  review prompt, the gate and the panel's App settings are built.
- Features 29 to 31 as built on the fake store (Feature notes ›
  RevenueCat, offers and App Check), in order:
  1. Done: `projectId` and `entitlementId` are in
     `functions/src/config.ts`.
  2. Functions need both RevenueCat secrets in a project before any
     `firebase deploy --only functions` there: dev has them
     (2026-12-11); prod gets them at release with `firebase
     functions:secrets:set REVENUECAT_API_KEY --project goodnight-prod`
     (the project's API v2 key, Operations) and
     `REVENUECAT_WEBHOOK_AUTHORIZATION` (the Keychain's
     `GOODNIGHT_RC_WEBHOOK_AUTH_prod`). Rules, functions and the panel
     are deployed to dev (2026-12-11).
  3. RevenueCat's sandbox webhook reaches dev's `revenueCatWebhook`.
     Left: a sandbox purchase writes `entitlements/{uid}` and a
     `revenueEvents` document.
  4. Checked against dev (2026-12-11): Users' Premium column; a user's
     page grants 1 week, revokes and syncs from RevenueCat, users
     RevenueCat had never seen included; `dashboardBilling` answers
     with no events; the refunds and billing issues card. Left: the
     paywall test card once `paywall_view` and `paywall_purchase` reach
     the export.
  5. On the simulator with the fake store (2026-12-11): the timeline
     paywall shows the win-back offer on Yearly (chip, Start free month,
     $39.99/year, the dates), Monthly at $7.99. Left: the shield
     paywall's win-back in English; buying it sets the reminder a day
     before the month ends. With RevenueCat, the same in the sandbox on
     iOS 18 or later once App Store Connect has the offer, which needs
     an approved subscription (the free month's reminder needs
     RevenueCat to report it as a trial period, not checked).
  6. Customer Center's cancel-path offer: once RevenueCat Pro (the
     owner's) and the store products exist, set up Customer Center in
     RevenueCat, create the yearly and monthly promotional offers (one
     month free) in App Store Connect once a subscription is approved
     and map them under its retention offers, then flip
     `PurchasesModule(customerCenter: true)` in `subscription_module.dart`
     (false now; Manage subscription opens the store's page meanwhile).
  7. The Play products, and RevenueCat's Play service account key (the
     owner uploads it in RevenueCat's dashboard).
- Features 27 and 28 (Feature notes › Push and announcements), on dev
  first, then prod at release; steps 1 to 3 are done on dev
  (2026-12-11) except sending an announcement:
  1. `firebase deploy --only firestore:rules,functions --project
     goodnight-dev`, and the panel with `tools/deploy_admin.sh dev`.
  2. The Cloud Tasks grants, with the forge's `tools/google_token.sh`
     (never `gcloud`), for `SA=965970488800-compute@developer.gserviceaccount.com`
     on dev (prod: project number 685096677992): enable
     `cloudtasks.googleapis.com` (Service Usage `services/…:enable`) if
     the deploy did not; on the project's IAM policy
     (`cloudresourcemanager.googleapis.com/v1/projects/goodnight-dev:getIamPolicy`,
     then `:setIamPolicy`) add `serviceAccount:$SA` to
     `roles/cloudtasks.enqueuer` and `roles/cloudtasks.taskDeleter`; on
     the account itself (`iam.googleapis.com/v1/projects/goodnight-dev/serviceAccounts/$SA:getIamPolicy`,
     `:setIamPolicy`) `roles/iam.serviceAccountUser` for it; on the
     deployed Cloud Run service
     (`run.googleapis.com/v2/projects/goodnight-dev/locations/europe-west1/services/sendscheduledannouncement:getIamPolicy`,
     `:setIamPolicy`) `roles/run.invoker` for it.
  3. In Chrome against dev: the admin user page lists the simulator's
     device; an announcement scheduled ahead is cancelled (done); another
     is sent.
  4. On the simulator (iOS 27.0): the launch log shows no follow error
     (done; APNs has no token on a simulator); a push needs the owner's
     iPhone. Sign out in Settings and see the device's record lose its
     token in the panel.
  5. On the owner's iPhone: an announcement to
     English, Everyone reaches the locked phone with a sound; in front it
     shows as a banner; its tap opens the screen it names (each of
     Journal, Insights, Sounds, Settings and a theme), from a cold start
     too; during a night (Sleep mode, Night setup), a ringing alarm and
     check-in a tap stays where it is. Then the alarm's Snooze and Stop
     from its notification and the bedtime reminder's tap still work
     (the notification centre's delegate is shared, Feature notes ›
     Push and announcements). Free and Premium reach only their users.
  6. On the emulator: the same push on channel `announcements` with the
     crescent icon, in the background and in front.
- Feature 33, the night's Live Activity (Feature notes › Live
  Activity). Checked on the simulator (2026-12-11, iPhone 16 Pro, iOS
  27): the build with the hand-written `NightActivity` target; no
  activity on a night without an alarm; the lock-screen card with the
  smart window's line and the compact island; ringing with Snooze and
  Stop, first and after a snooze, on the lock screen and in the
  expanded island; Snooze from the locked phone and its countdown; Stop
  opening Morning check-in; the night's end removing it; its return
  after a swipe; a tap opening Sleep mode. Left:
  1. A device build signs the extension (`xcodebuild …
     -allowProvisioningUpdates` registers
     `com.goodnightsleep.app.NightActivity`).
  2. Google sign-in (Settings › Account) still returns to the app and
     signs in.
  3. The owner's iPhone: a whole night with the app in the background,
     pressing Snooze and Stop on the activity while it rings (on the
     simulator a button sometimes took a second tap) and on the
     alarm's notification; Stop alone at the snooze limit; past 8 hours
     from Start (the activity gone, nothing restarted until the app is
     opened); under Sleep Focus.
- Features 25 and 26 and App settings, deployed to dev (2026-12-11),
  to check:
  - App settings against dev: the six gate keys and no `sound_model`
    in Chrome, get and history through the callables (done). Left:
    publish `maintenance` on and off, a version key and back from the
    page by hand, and see the history.
  - Review prompt on the simulator (Feature notes › Review prompt); not
    triggered yet, it needs a kept night long enough to count, or
    stored history:
    the question (Puff happy, ✕) and the thanks (Puff calm); Yes runs
    the store's prompt; Not really → Write to us opens Help and feedback
    and the message reaches the inbox with source `rating`; a
    `review_prompt` event in DebugView. Each rule: a third kept tracked
    night's report asks after its replay, not during it, and not for a
    manual or Health night; a third opened day asks on Tonight, not
    when another tab, Settings or a sheet is in front; never again in
    the same version; a later ask only at a best-of-30 report 30 days
    on (set the history in shared preferences); none before onboarding
    is done (a night running at launch) and none over a gate page.
  - App gate on the simulator, with dev's Remote Config (or the panel):
    checked (2026-12-11): maintenance with and without a message, Time
    to update with Update enabled, the update sheet shown once. Left:
    Try again busy then the app back; Update opening the App Store
    page; Later and a tap on the scrim closing the sheet, and it not
    returning for that version. Each held moment: set
    maintenance during a tracked night, a ringing alarm and Morning
    check-in, and see the page only once they end (the report after
    check-in, Tonight after a discard); a lapsed user (Fake store, end
    the subscription) sees the page and not the paywall, and the
    paywall again once maintenance ends. Back on Android does nothing
    on a page and closes the sheet (emulator).
- Feature 32's device check (Feature notes › RevenueCat, offers and App
  Check): a debug build on the simulator, then on the owner's iPhone and
  the emulator, prints its debug token in the native log (the
  simulator's does, 2026-12-11; not registered, so its exchanges fail);
  add each on
  dev (App Check › Apps › Manage debug tokens, one per install) and see
  its requests verified in dev's App Check metrics. A profile build on
  the iPhone is signed with the App Attest entitlement and its requests
  show verified without a token.
- The fixes of the 2026-12-11 device check (PR "Fix the device check's
  findings"), checked on the simulator (2026-12-14) against dev: no
  `permission-denied` at launch, on Sounds or on Save mix, whose
  `users/{uid}/settings/soundscape` landed in dev's Firestore; the
  Sounds tab's names in German; paywall A's sentence in German wrapped
  on two lines, each underlined as wide as itself; paywall C's shield
  (win-back) in German, French and Portuguese with both lines inside it
  and no "..". The saved mix's rules are on prod since 2026-12-14.
  Left: the update sheet's line at body size and the review dialog's ✕
  muted; showing either needs dev's Remote Config changed (the app gate,
  shared with the owner's iPhone) or a night that meets the review
  prompt, so they wait for the owner's word or iPhone.
- An onboarding resumed mid-way on the simulator (2026-12-14): the
  listening step's card read "Your room rests at 24 dB" and, a few steps
  on, Building your plan read 13 dB. `ListeningStepCubit` keeps the
  live resting level and Continue stores it, so the cause is not clear;
  not seen again, as no second run was made. Check it on a fresh
  onboarding.
- A TestFlight build (asked 2026-12-10): App Store Connect has the app
  (Apple id `6846035734`, "GoodNight: Sleep Tracker", 2026-12-11; the
  gate's Update opens its page); the forge's upload script (the forge's
  release workflow, TestFlight) uploads `main`, with
  `REVENUECAT_IOS_KEY` from the Keychain's
  `GOODNIGHT_REVENUECAT_IOS_KEY` (without it the release build has no
  store and the hard paywall locks every tester out). Both subscriptions
  have their review screenshot and are Ready to Submit (2026-12-14), so
  sandbox loads them. The first upload (2026-12-14, build 156) was
  refused for a missing `NSHealthUpdateUsageDescription`, added since;
  its archive needed `xcodebuild archive -allowProvisioningUpdates` with
  the App Store Connect key to renew the provisioning profile for App
  Attest and push. Build 157 (`main`, 2026-12-14) is valid and in the
  TestFlight group Internal (every build), with the owner's App Store
  Connect account invited; the other account there has only the
  Customer Support role, so it cannot be an internal tester until it
  is given the app. Build 157 was delivered with an ITMS-90683 warning
  for a missing `NSLocationAlwaysAndWhenInUseUsageDescription`
  (Feature notes › Languages), added since; build 158 (`main`, 2026-12-14) carries
  it, delivered without warnings and valid in the Internal group. Prod has the sound catalog and the
  repo's Firestore rules (deployed 2026-12-14, features 25 to 33's
  included); their functions, grants and secrets and the training
  bucket are as this list says, at release, so on TestFlight training
  uploads fail and the account deletion's function is not checked.

### Waits on the owner

- A night on the owner's iPhone for the Live Activity and push
  (features 27 and 33, Open › An agent can do now).
- RevenueCat's Play service account key: the owner uploads it in
  RevenueCat's dashboard (the API cannot).
- A native review of each language's strings (feature 24): the agents'
  translations are in (`lib/l10n/fragments/<code>`), all 32, and the
  App Store listings of the nine added on 2026-12-15 (`store/`).

- The support Gmail's app password (feature 23, Support inbox
  replies): on goodnight.support@gmail.com, 2-Step Verification on,
  then an app password (16 letters) stored with `tools/secret.sh set
  GOODNIGHT_SUPPORT_GMAIL_APP_PASSWORD`. The value stored now is 12
  characters and Gmail refused it; Google's identity check blocks the
  app passwords page for that account, and the owner has deferred it.
  Waiting on
  it: `sendSupportReply` on dev and prod, the test reply, and prod's
  admin panel (Open › An agent can do now).
- Deleting an Apple account on the simulator, which asks Apple for a
  fresh code and revokes it: the owner signs in with Apple again (the
  dev account linked on 2026-12-04 is still there), an agent deletes it.
  iOS's own Apple ID sheet failed with "Could Not Connect" on the iOS
  27.0 simulator; on the owner's iPhone if it fails again.
- The design picks of each later batch.
- Nights: at least five with the phone on the bed, each with the bed and
  wake time noted (feature 5). Their clips, labelled by the owner, start
  the gold set (feature 21).
- A legal review of the mandatory consent, the bundled analytics and the
  training store, including a deleted clip's training copy and that the
  store keeps nights with no time limit until the account is deleted
  (TS2 B), by a privacy lawyer for the app's markets, GDPR included,
  before release (Decisions, the consent entry).
- An Android phone for testing, Android 14 or newer, preferably a Samsung
  or Xiaomi (feature 18).
- The RevenueCat project on its Pro plan (free under $2.5k monthly
  tracked revenue, then 1 % of it), and the store products at their
  prices (Decisions, Monetization), come with the store setup (feature
  15, P4 A); until then the fake store sells at those prices ($39.99 a
  year with 7 days free, $7.99 a month). The project exists
  (Operations); its Pro plan, for Experiments and Customer Center, is
  the owner's to turn on.
- The release drafts with the legal review above: the listings
  (`store/app_store_en.txt`, `store/google_play_en.txt`), the store
  declarations (`store/app_store_declarations.txt`,
  `store/google_play_declarations.txt`) and the privacy policy and terms
  (`legal/privacy.html`, `legal/terms.html`). Q1-Q6 are answered
  (2026-12-08): support email goodnight.support@gmail.com; the consent
  says analytics and crash reports are linked to a random ID; minimum age
  16 (Play: 16-17 and 18+); Alcohol and late caffeine rated None and No;
  Analytics keeps events 14 months (set, Operations); governing law left
  to the lawyer, only the consumer clause kept. The pages are published
  before the review (owner, 2026-12-15) at
  `https://goodnight-prod.web.app/privacy`, `/terms` and `/support`
  (Hosting target `legal` on prod's default site, `firebase deploy --only
  hosting:legal --project goodnight-prod`), with the owner as controller
  at the address of their App Store Connect seller account. The review
  still checks the mandatory consent, the transfer safeguards per
  provider (the pages name the Data Privacy Framework or standard
  contractual clauses), the retention of deleted data (no backups;
  Firestore's one-hour version retention, Storage's seven-day soft delete
  on the default bucket) and governing law and courts.
- App Store Connect, version 1.0.0 (Operations): set the review
  account's password from its reset mail (the forge's `LOCAL.md`), then
  enter it in App Review
  Information's Sign-In password; paste RevenueCat's Apple Server
  Notification URL (RevenueCat › Apps › GoodNight (App Store), Reveal,
  which asks for the owner's password) into App Information › App Store
  Server Notifications, Production and Sandbox, Version 2; press Add for
  Review and submit once Open › An agent can do now's App Store items
  are done. The Digital Services Act trader status (Business) is In
  Review since 2026-12-01, which the EU storefronts need.

### Waits outside

- Google Play: the developer account's verification, a closed test with
  12 testers for 14 days before production, the Health apps declaration
  (each type the manifest reads: steps, exercise, distance, calories,
  heart rate, sleep, HRV, respiratory rate, oxygen saturation), the
  foreground service declaration listing `mediaPlayback` (`forge_soundscape`,
  once the app is on a forge ref after #195) and `microphone` (feature 18),
  not location, and the `USE_EXACT_ALARM`
  declaration (an alarm clock app: smart wake and the bedtime reminder).
- App Check (feature 32): Play Integrity with the first Play upload (the
  Play app signing SHA-256 on the prod Android app, Play Integrity
  registered on prod, its Cloud project linked in Play Console);
  enforcement per product after release, once metrics show nearly every
  request verified (Feature notes › RevenueCat, offers and App Check).

Reference: read only what the work at hand needs.

## Operations

- Run and check commands are in `AGENTS.md`.
- GitHub: `yigit-cuhadar/good_night`, public; `main` requires `check`,
  `functions` and `spec-note`; auto-merge is on.
- Firebase: `goodnight-dev` (debug and profile) and `goodnight-prod`
  (release), on Blaze. `firebase.json` deploys anonymous and email
  sign-in; Google was enabled once with `firebase deploy --only auth` from
  a config outside the repo, as its support email is the owner's account
  and the repo is public. The emulator's debug SHA-1 and SHA-256 are on
  the dev Android app; release and Play keys are added at release.
- App Check (Feature notes › RevenueCat, offers and App Check): the API
  is on in both projects with App Attest registered for the iOS app;
  monitoring only.
- Remote Config: `sound_model` (Sounds and model) and the app gate's six
  keys (Feature notes › App gate), which the panel's App settings
  publish through `appSettingsPublish`; release builds fetch at most
  every 12 hours (`remoteConfigFetchInterval`), the gate's keys also at
  start and on resume.
- Google Analytics is linked to both Firebase projects; each property
  keeps event and user data 14 months, as the privacy policy says (set
  2026-12-08).
- iOS simulator: an iPhone on the iOS 27.0 runtime (the forge's
  `LOCAL.md`), never the iPhone Duo.
- Apple: App ID `com.goodnightsleep.app` (`H75398M4WZ`) with Sign in
  with Apple, registered through the App Store Connect API. Team and
  devices are in the forge's `LOCAL.md`. The Sign in with Apple key
  (`S5B922PN8D`) is kept only as the `APPLE_SIGN_IN_KEY` function secret
  in both projects.
- Push (feature 27): the APNs auth key `YU568QDX6H` is uploaded to both
  projects (by the owner); the App ID's Push Notifications
  capability comes with the first device build after it, through
  automatic provisioning. Scheduled announcements need the Cloud Tasks
  grants of the forge's `LOCAL.md` (GetWorkout) on the functions' default
  compute service account: made on dev (enqueuer, taskDeleter,
  serviceAccountUser, run.invoker on `sendscheduledannouncement`),
  prod at release (Open › An agent can do now).
- Secrets (Keychain through the forge's `tools/secret.sh`):
  `ELEVENLABS_API_KEY`, not set yet.
- RevenueCat (features 29, 30): one project for both Firebase projects;
  its ids are in `functions/src/config.ts`. Functions' secrets in each project:
  `REVENUECAT_API_KEY`, an API v2 secret key with
  `customer_information:customers:read_write`,
  `customer_information:subscriptions:read` and
  `charts_metrics:overview:read`, and `REVENUECAT_WEBHOOK_AUTHORIZATION`,
  the exact `Authorization` header RevenueCat's webhook sends; both are
  set on dev (2026-12-11), neither on prod, where no functions deploy
  succeeds until they are. The project is `projeb955c02`: App Store app
  `app00ffd579f2`, Play Store app `appfeafff7097` (its service account
  key is uploaded in the dashboard, the API cannot), entitlement
  `premium` (`entl1c33b0c0a5`), offerings `timeline`
  (`ofrngdbaa362552`, current) and `shield` (`ofrng3ba2489446`) with
  metadata `paywall`, each with `$rc_annual` and `$rc_monthly`. App
  Store subscriptions (group "GoodNight Premium"):
  `goodnight.premium.yearly` ($39.99, 7 days free) and
  `goodnight.premium.monthly` ($7.99) in 175 territories at Apple's
  equalized prices, both on `premium`; they lack a review screenshot
  and go to review with the first build; their names and descriptions
  are in the 30 store locales (2026-12-15, the forge's
  asc_subscriptions tool; descriptions up to 54 characters, which the
  API took though Apple's help says 45). The app's categories (Health
  and Fitness, then Lifestyle) and age rating answers (4+) come from
  `store/app_store_app_info.json` (2026-12-15, asc_app_info). No Play
  products, win-back or promotional offers yet. A sandbox webhook reaches dev's
  `revenueCatWebhook`; prod's comes with its deploy. Dev's
  `SUPPORT_GMAIL_APP_PASSWORD` holds a placeholder so functions deploy;
  `sendSupportReply` stays out of deploys until the app password is
  stored. RevenueCat's own starter
  entries (a Test Store app, `goodnight_pro`, offering `default`) are
  unused. The
  webhook's URL per project once deployed:
  `https://europe-west1-goodnight-dev.cloudfunctions.net/revenueCatWebhook`
  (sandbox and production events) and
  `https://europe-west1-goodnight-prod.cloudfunctions.net/revenueCatWebhook`
  (production). The app's public SDK keys go to builds as
  `--dart-define=REVENUECAT_IOS_KEY` / `REVENUECAT_ANDROID_KEY`, kept in
  the Keychain as `GOODNIGHT_REVENUECAT_IOS_KEY` /
  `GOODNIGHT_REVENUECAT_ANDROID_KEY`.
- App Store Connect (2026-12-15), version 1.0.0 (the build's own version
  string): free, 174 territories (China mainland left out: it needs an
  ICP filing, a security assessment and an AI content filing), manual
  release, copyright "2026 Yiğit Çuhadar", content rights "uses
  third-party content" (the licensed sounds and font), App Privacy
  published as `store/app_store_declarations.txt` says, not a regulated
  medical device. App Review contact is the owner with
  goodnight.support@gmail.com; its sign-in account is on goodnight-prod
  (the forge's `LOCAL.md`), without Premium: the reviewer starts the
  sandbox trial. Both subscriptions have review
  screenshots and notes. TestFlight has only the internal group.
- Device checks: capture, alarm and background sound need a real phone; a
  night's test is one of the owner's nights.
- The sound library: Storage's default bucket, `sounds/catalog.json` and
  the files it names (`sounds/<layer>/…`, `sounds/scenes/…`), published
  with admin access by `tools/make_sounds.py` (`workflow/sounds.md`);
  `storage.rules` lets any signed-in user read them, guests included,
  and nobody write. On the device they live in Application Support's
  `sounds/`, kept out of iCloud and Android's cloud backup.
- Training bucket: `goodnight-dev-training` (europe-west1, uniform
  access, public access prevented, no soft delete, so an account's
  deletion is final), created and linked to Firebase on 2026-12-08 with
  the owner's Firebase CLI token (the forge's `tools/google_token.sh`)
  through the Storage and Firebase Storage APIs; `goodnight-prod-training` is made
  the same way at release (Open › An agent can do now). Storage rules
  deploy by target (`.firebaserc`): `firebase deploy --only storage
  --project <id>` releases `storage.rules` to the default bucket and
  `storage.training.rules` to the training bucket.
- Training job access, made per project by `tools/training_access.sh`:
  service account `training-reader@<project>.iam.gserviceaccount.com`
  with Storage Object Viewer on the training bucket only; Workload
  Identity pool `github`, provider `good-night`, whose condition admits
  only this repo by its numeric id (`assertion.repository_id`) running
  `.github/workflows/training.yml` on `refs/heads/main`
  (`assertion.job_workflow_ref`), and the account trusts
  `attribute.repository_id`; repo variables `TRAINING_WIF_PROVIDER_<DEV|PROD>` and
  `TRAINING_SERVICE_ACCOUNT_<DEV|PROD>`. Not made yet on either project.

## Data model

SQLite on the device, the source of truth:

- `nights`: one per `day`, the local date of the final wake. Start and end
  with their UTC offsets, source (phone, health, merged, manual), minutes
  asleep and awake, latency, awakenings, efficiency, minutes per stage
  (REM a wearable's only), the stage timeline, the wearable source's
  name and a merged night's phone start, score with its parts and `scoreVersion`, alarm (set
  time, window, rang at, snoozes), check-in mood (1-5), note, factor tags,
  sound summary (snoring minutes, coughs, talking, mean noise), the
  day's sunrise and sunset (feature 22; null in polar day or night or
  with no place known) and civil dawn and dusk (TW A; null as those, or
  for a night kept before v10), flags
  (edited, interrupted, low signal; report seen, device only), when the
  app's sounds played (feature 13; backed up with the night, SB B),
  `updatedAt`, `deleted`.
- `night_epochs`: per night, 30-second epochs of activity and sound level.
  Device only.
- `sound_events`: per night, time, kind (snoring, cough, speech, noise),
  length, peak level, the classifier's confidence and model, the user's
  label (feature 20), clip file. Device only, but for what the backup
  and the training store take (the clip backup carries the model and
  the label with each kept clip's event).
- `night_vitals`: per night, what the health store gave (mean and lowest
  heart rate, HRV, breathing rate, oxygen, wrist temperature). Device
  only.
- `training_uploads`: the nights queued for the training store, one per
  day: when queued, whether its segments wait or went up, when its
  manifest first went up and the hash of the last one. Kept once done,
  so a day is never queued twice. Device only.
- `settings`: sleep goal and wake time (`targets`, no bed), alarm
  defaults,
  capture and clip settings, whether Health is connected and its last
  read, saved sound mixes, onboarding answers, the place the sun is taken
  from (`sun`), a location request refused (`location`), the
  microphone's refusals since it was last granted (`microphone`), that
  Account deleted still shows (`accountDeleted`), the saved mix with its
  sleep timer (`soundscape`: theme, layers with volumes and frequencies, `timerMinutes`,
  0 for all night, and `myMix`, the last My mix as `{theme, layers}`,
  missing until there is one), the sound catalog the device settled on
  (`soundCatalog`, device only), the language picked (`language`, device
  only: null follows the phone), and, device only, when the sounds played during the
  last night (`nightSounds`). One
  row per group, its value JSON (`alarm`: snooze, snooze limit, window).
  The user's choices sync to the account: `targets`, `alarm`, `sounds`,
  `reminder`, `haptics` and `soundscape` (MX B); the rest belong to the
  device.
- `cloud_copies`: what the device and the backup last agreed on, for one
  user, and when its last full backup ended (Feature notes › Account and
  backup). Device only.
- Files, outside the device's own backup: clips and night logs, and
  what waits for the training store (`training/<day>/`).

Firestore, per user (read and write: owner only):

- `users/{uid}`: `settings.analyticsConsent` (bool), `healthConsent`
  (version and time), `profile` (sleep goal, target bed and wake time,
  onboarding answers).
- `users/{uid}/feedback/{id}`: forge_support's message; owner creates only.
- `users/{uid}/nights/{day}`: the `nights` row as listed above, id
  `yyyy-mm-dd`, without the device's flags (report seen, restored). No
  epochs or vitals. A tombstone keeps its source, start, end and
  `updatedAt`.
- `users/{uid}/settings/{group}`: a synced `settings` row, its JSON in
  `value`.
- `users/{uid}/nights/{day}/sounds/{id}`: a `sound_events` row whose
  clip is kept, with `deleted`, and its `model` and `label` when set.
- `users/{uid}/devices/{installId}` (feature 28): the install's model,
  platform, OS version, app version, `lastSeenAt` and, once it has one,
  its push token, as GetWorkout's (forge_messaging); written by the app,
  read by admins through the Users callables.

Written by the server only (feature 30), through the Admin SDK:

- `entitlements/{uid}`: forge_functions' Premium record (`premium`,
  `expiresAt`, `productId` and the webhook's own fields), rewritten from
  RevenueCat's API by `revenueCatWebhook` after each event and by the
  panel's Premium grant, revoke and sync. The owner may read it; the app
  does not, and nothing gates on it: the store is the entitlement's one
  source (Decisions, Cloud Functions). Deleting the account deletes it;
  guest cleanup keeps a guest that has one.
- `revenueEvents/{id}`: each RevenueCat event the webhook received
  (with `billingProblem`), counted by the Dashboard; no client reads it.
  Deleting the account clears its `appUserId`.
- `dashboardRevenue/{day}`: the dashboard functions' revenue inputs; no
  client reads it.
`announcements/{requestId}` (feature 27): each announcement sent or
scheduled from the panel, by forge_functions' announcement functions, read
by admins.

Cloud Storage, per user (read and write: owner only):

- `users/{uid}/clips/{day}/{id}`: the clip file of that sound.

The training bucket, `<project>-training` (create only: the owner; read
and delete: the server only):

- `training/{uid}/{day}/segments.zip`: the night's segments, written
  once.
- `training/{uid}/{day}/night.json.gz`: its manifest, written again for
  7 days after its creation.

Sync is last write wins per night by `updatedAt`; a deleted night keeps a
tombstone. Every user syncs, guest or not, always; only a linked account
gets its nights back on another install. Nothing turns it off: only
account deletion and guest cleanup delete the cloud nights and clips. A
`backup` field left in a stored user document is ignored. A night
restored from the cloud shows its summary and its kept clips, without
epochs.

## Design

Studio: `design/studio.html`, published at
https://claude.ai/artifact/T1Ru5dFQn1upogEU8xr6wn. Direction: Night
Garden with Puff, the cloud sheep (`design/decisions.md`). Rules the
studio will not show:

- One appearance: Night Garden is always dark and the app has no
  Light/Dark setting; the scene, not the page colours, follows the time
  of day.

- Colour is richer than the forge's muted default: a deep indigo night
  ground, one warm amber accent, and colour in the scene and the mascot,
  which carry the app's calm. Status colour stays as below.
- Motion: scenes pause off screen, Sleep mode is nearly still to spare the
  battery. The system's Reduce Motion setting is not honoured: everyone
  sees the same motion (the owner's call).
- Colour marks status only where a chart needs it (stages, score bands).

## Feature notes

Facts marked "research" come from web searches on 2026-12-04 or from
memory and were not tried on a device.

### Design system

- Feature 2's canvas drew three directions, each with its mascot, on
  Tonight in the evening and in the morning, on Night report and on one
  onboarding step. The owner picked Night Garden with Puff; it becomes the
  studio and the theme.
- The app icon (the App icon row of `design/decisions.md`) has one
  source, `design/app_icon.svg`. iOS takes PNGs rendered from it,
  without alpha as the App Store requires; Android takes the same
  geometry as an adaptive icon of vectors (sky, crescent, and the
  crescent alone as the monochrome layer of themed icons), so it has no
  PNGs. Android 12 and later draw their own splash: that icon on
  `night_ground`.
- The mascot is one widget driven by a named state and blends between
  states: idle, sleepy, asleep, waking, happy, concerned, celebrating.
  Screens pass the state; none draws the mascot itself.
- The living scene takes the time of day, and on Tonight last night's
  score, and moves between dusk, night, dawn and day.
- Every scene under a top bar has a soft dark fade along its top (TB C,
  `TopBarFade`): the deep ground at 75% fading to nothing 28 px below
  the bar's buttons, sized from the safe area, so Back, Settings and
  the music button read over the sun or moon. It sits in `SceneHeader`
  and on every onboarding step, above the scene and under the page.
- Base components come before any screen: buttons, cards, sheets, the tab
  bar, text styles, the score ring, the stage chart, pickers for time and
  duration. Each has its studio card and Widgetbook use cases. The studio
  draws 28 of them and four screens built from them (Tonight evening and
  morning, Night report, one onboarding step).
- Feature 3 replaces the template's Home and Settings with Tonight and
  Settings in the app's components, and the app's Widgetbook drops
  `forge_ui`. Feature 16 rebuilds the link sheet, email sign-up and its
  verification, signing in to an existing account (SI3 A), feedback and
  account deletion on the packages' cubits, so no forge screen is left.
  The app keeps `forge_ui` only for `KeyboardDismissal`, which draws
  nothing.
- Until feature 7, Tonight shows the scene and Puff for the time of day
  over an empty state, and Journal, Insights and Sounds show their empty
  states (studio › Kabuk).
- The sky and Puff keep separate clocks (`design/decisions.md`, Sky).
  The sky follows the real sun of the day: dusk from half an hour before
  sunset, night from civil dusk, first light from an hour before waking
  or civil dawn (whichever is earlier), dawn from sunrise, day an hour
  later; without a sun (no place, polar day or night) it falls back to
  the targets: dusk from 13 hours before waking (18:00 for a 07:00
  wake; D2b A) to bed, night until an hour before
  waking, dawn for four hours (one before waking to three after). In
  Sleep mode the sky is night until first light or the real sunrise,
  even if the night starts before sunset. Puff follows the targets only: idle
  until an hour before bed (its evening, too, starts 13 hours before
  waking), sleepy until an hour before waking, waking
  for three hours after.
- One painter draws the moon and the sun in every scene (Tonight, Sleep
  mode and the ring, check-in, the report and its replay). The moon is
  the night's real phase from `forge_sun`, never thinner than 12% lit, so
  a crescent shows at new moon; the replay shows the replayed night's.
  It crosses an arc from the target bed time (Feature notes › Alarm) to
  the next wake target, in
  Sleep mode to the alarm; before bed it waits low on the left.
- The place is the one feature 22 finds (Feature notes › Sun times): an
  approximate fix while location is allowed, else the time zone's main
  city (`forge_sun`'s `zonePlace`); a zone it cannot place has no sun
  and its moon is lit as seen from the north, as is a scene given no
  moon. The wake target is followed through
  `WatchSleepTargets`, the defaults until onboarding stores the sleeper's
  own (feature 14); the scenes' bed is the target bed time, from
  `WatchTargetBedTime`.

### Night capture

`forge_night_capture` owns one session at a time and knows nothing about
scores. Its output is the night log, the interface to `forge_sleep`.

- The session is native and keeps running without the Flutter engine. iOS:
  an audio session in play-and-record with the audio background mode, an
  input tap for level and classification, the accelerometer while the
  session lives. Android (feature 18, forge v0.103.0): a `microphone`
  foreground service with its notification, started from the visible app;
  the package's manifest merges `FOREGROUND_SERVICE` and
  `FOREGROUND_SERVICE_MICROPHONE` with the service, and Play's foreground
  service declaration lists `microphone` (Open › Waits outside). The
  notification sits in a quiet channel named "Night" and reads "Tracking
  your night" with no text (`CaptureModule.notification`). Android 13
  and later hide it until notifications are allowed; Night setup asks
  for them only with the alarm on, and the night records either way.
  Started from the background, `start` throws `audioUnavailable`, which
  Night setup shows as "Could not start the night. Try again.". No wake
  lock: the recording keeps the CPU awake. A manual partial wake lock
  only if the test phone shows capture stalling without one: Android
  vitals sums a session's non-exempt partial wake locks, a foreground
  service's included (those of the audio, location and JobScheduler
  user-initiated APIs are exempt); 2 h or more in 24 h is excessive, and
  from March 1, 2026 an app with more than 5% excessive sessions over 28
  days may lose Play's discovery surfaces.
- Every 30 seconds an epoch: activity (the sum of high-passed acceleration
  magnitude), movement count, mean and peak sound level. Epochs are
  appended to the log file every minute, so a kill loses at most that.
- Overnight the microphone only cuts segments: audio 15 dB over the
  night's noise floor opens one after 0.2 s, with a second of pre-roll;
  it closes after 2 s of quiet or at 15 s. Each is a small file beside
  the log. The package takes the folder from the app.
- When the session stops, with the microphone off, every segment is
  classified (snoring, cough, speech, or noise below 0.6) and written as
  an event that keeps its file as its clip, with no cap (owner's
  call). Recovery classifies a
  killed night's segments the same way. Recording has no absolute level
  floor: what the list shows is the app's choice (Sound events).
  iOS's built-in classifier has snoring, cough and speech on the owner's
  iPhone; on a short run it named three coughs at 0.67-0.99. Android's
  model is feature 21's, trained from YAMNet (Feature notes › Training
  store); it is produced as TFLite but not shipped: the Android plugin
  has no classifier yet.
- On Android (forge v0.103.0) clips are mono AAC at 16 kHz, 64 kbps
  (about 8 KB a second), and every sound is a noise event with
  `"unclassified":true` and `"model":"none"` that keeps its clip: the app
  reads it as noise, as an iOS sound that failed to classify, so every
  Android sound shows as noise and training takes no example of the
  phone's from it. `soundLabels` is empty there and
  `setSoundModel` is ignored; the start line has `"platform":"android"`
  and the maker and model as `device`. The night folder is outside
  Android's backup and transfer (`data_extraction_rules.xml`).
- Feature 21 keeps a night's segments until they are uploaded to the
  training store: they are packed apart as the night is kept, before
  anything can delete them (Feature notes › Training store), so the
  deletions above are unchanged.
- When a night ends (stop or the 14-hour limit) the audio session is
  deactivated and set back to the system's start (`soloAmbient`, default
  mode), so nothing after it inherits play-and-record measurement mode,
  which plays quiet. A killed night's recovery runs in a new process,
  whose session starts that way.
- An interruption (a call, another app's audio) pauses the session and
  marks a gap; it resumes after. A session ends itself after 14 hours. At
  launch an unfinished log is recovered and flagged interrupted.
- Swift and Kotlin compute epochs from the same recorded sample fixture
  with the same expected output, so the two cannot drift.
- On Android the six-hour foreground service limit covers data sync and
  media processing, not the microphone type; since Android 15 neither the
  microphone service nor a `mediaPlayback` one can start from boot.
  Makers' battery savers may still kill the service: untried, that is
  what the test phone is for.
- Feature 4 records the battery used by an eight-hour night, plugged and
  unplugged; Night setup asks for the charger either way.

### Sleep analysis

`forge_sleep` is pure Dart: the night log in, a night out. Constants live
in one place and are tuned against the owner's exported nights, which
become test fixtures.

- Sleep or wake per minute: a weighted sum of activity over the
  surrounding minutes, in the manner of Cole-Kripke, with activity
  normalised to the night's own median and 95th percentile, because how
  hard a mattress shakes a phone differs per bed.
- Onset is the first ten minutes of unbroken sleep; latency runs from the
  session's start to onset. Final wake is the last sleep minute.
- Deep is a stretch of at least ten minutes below the night's 20th
  percentile of activity and five minutes clear of any movement; the rest
  of sleep is light. A wake under one minute is a movement, not an
  awakening. Stages shorter than five minutes are merged away.
- A night with almost no movement signal (the phone was not on the
  mattress) is flagged low signal: times, duration and a partial score
  are reported, as for a manual night; no stages.
- Score, 0-100, one formula for every source so scores compare: duration
  against the goal 40 (full at the goal, zero at half), efficiency 20
  (full at 90%, zero at 60%), continuity 15 (full at 10 minutes awake
  after onset, zero at 90), latency 10 (full at 20 minutes, zero at 60),
  regularity 15 (mean distance of bed and wake time from the targets, full
  at 15 minutes, zero at 120; the bed target is the computed one, wake
  − smart window − goal, D2a B, passed to `forge_sleep` by
  `GetScoringTargets` (night's `ScoringTargetsReader`) for tracked,
  manual and Health nights; no
  rescoring, a night keeps the score of its saving). The app's targets
  (`UserTargets`) are only the goal and the wake; `forge_sleep`'s
  `SleepTargets`, which carries a bed, is built only for scoring
  (`scoringTargets`), so no other bed can be read by mistake. A manual night scores on duration and
  regularity alone, rescaled, and is marked partial. `scoreVersion` lets
  stored scores be recomputed.
- A score's word: Poor under 60, Fair 60-79, Good 80-89, Great 90 and
  over; a partial score says Partial.
- Sleep debt is the last 14 days' shortfall against the goal, never below
  zero. Regularity in Insights is the spread of bed and wake times.
- Smart wake is a pure function over the live epochs: inside the window,
  ring when recent activity says light sleep or awake.

### Night store

- A night belongs to the local date of its final wake, or the next day
  for a wake after 18:00 (`nightDay`), the same for the phone and a
  wearable, so an evening nap and the night after it are a day apart.
  The wake is the end of the last sleep: a wearable's last sleep sample,
  the phone's last light or deep stretch (its Stop when it has no
  stages), so a day sleeper's Stop a while after waking files the night
  on the watch's day. A
  manual night keeps the wake day the user picks. One night per day; a
  second sleep the same day is ignored in v1.
- Editing a tracked night trims its start or end and recomputes it from
  the kept epochs. The owner's edit wins over any later import.
- Deleting a night deletes its epochs, events, clips and vitals, and a
  tracked night's log with its sound files. Its tombstone keeps only the
  day, start and end and source; a log belongs to the deleted phone
  night with its start. The row goes first; what fails after it is
  settled at the next launch, which deletes the logs of deleted nights
  before recovery and never keeps their nights again, even under a
  manual night added since (Feature notes › Tracked night), and after
  recovery deletes the sound events of every day without a phone or
  merged night (Feature notes › Sound events).
- A manual night is entered as its wake day and its bed and wake clock
  times (defaults: today, the target bed time of Feature notes › Alarm
  and the wake target). A bed time from noon on
  is on the evening before the wake day, an earlier one on the wake day
  itself, so a bed after that morning's wake is refused. A night lasts at
  most 16 hours and cannot end in the future; the sheet shows these as
  the fields change, and the use cases check again on save.
- Only a manual night is edited from the Journal; a new wake day moves
  it there if that day is free.
- Every night can be deleted: by swipe on its Journal row, and from its
  report (a manual night also from its sheet). Deleting asks once, in a
  dialog, and cannot be undone; the report then closes. A night not kept
  has no Delete, and a stored night is never running or finishing.
- A Journal month's averages are its nights' mean score and mean time
  asleep, rounded; nights without a score are left out of the score's.
  A tracked night's row opens its report.
- The database file (`good_night.sqlite`) is created if new and flagged
  out of iOS backup on every open, as a restore can clear the flag,
  through forge_device's `BackupExclusion`: a few lines of platform
  channel in a package every app has, rather than a third-party plugin.

### Tracked night

- Tonight changes with the hour: in the evening the plan for tonight and
  Start sleep; in the morning last night's card. Start sleep shows only
  while the phone measures (D9 A, WT A): with the microphone refused, a
  watch wearer's plan card ends with the source line ("Apple Watch · via
  Apple Health" for an Apple Watch on iOS, else "Your watch · via"
  the platform's health store) and under it, in place of Start sleep,
  "Your nights come from your watch. Allow the microphone to measure
  with the phone too."; without a watch, no source line and "Your nights
  come from the Journal. Allow the microphone to measure with the
  phone." (the owner's call, 2026-12-08). The note's link runs
  `AllowMicrophone` (the system's ask while it still asks, else the
  app's page in the system settings); Tonight reads the measurement
  again after it and on every return to the app, so an allowed
  microphone brings Start sleep back.
- Night setup holds the alarm, the sounds and today's tags, then starts
  the session. It asks for the charger and shows where to put the phone:
  on the mattress by the pillow, face down.
- Sleep mode is dark and nearly still: clock, alarm time, sound controls,
  hold to end. The phone may lock.
- Ending the night (the alarm's stop, or hold to end) runs the analysis,
  then Morning check-in, then Night report. A session under 20 minutes
  offers to discard itself.
- A report's first open replays its night in about 8 seconds (the moon's
  arc, stages drawn in time, sounds at their times, the score filling);
  a tap skips it.
- Night report names its source and marks phone stages as estimated, with
  a way to "How we measure", a sheet on movement, sound and not being a
  diagnosis; it also suggests seeing a doctor about sleep concerns (App
  Review 1.4.1).
- An interrupted night shows no score: its wake time is unknown, so a
  duration score would be wrong. It keeps what was measured.
- Holding to end the night sets the moon and raises the sun in Sleep
  mode's scene; letting go early rolls it back. Check-in opens at once
  on the dawn scene; the analysis finishes behind it.
- The charger is asked for, never required.
- A kept session under 20 minutes shows its times only, with no score.
- Only a night the app was killed in is interrupted: no score, and the
  report says where it stopped. At launch such a night is recovered,
  analysed and kept like any other. Recovery classifies its sounds
  first, so it is stored seconds after launch; Tonight and the Journal
  follow the store and show it then.
- At launch, an ended log started in the last three days whose night
  is not stored (no phone night of its day with its start) and was not
  deleted is analysed
  and kept by the rule below, so a kill between stopping and saving, or
  a failed save, loses nothing. If ending fails, check-in offers the way
  back to Tonight and the night is finished at the next launch. A night paused by an interruption
  but ended normally is reported and scored as usual; the pause is a gap
  in its stages.
- A tracked night replaces a manual night of its day, and merges into a
  Health night of its day when they are the same sleep (Health import).
  If the day already has a tracked or merged night, or a Health night of
  other sleep, the new one still goes through check-in and report but is
  not kept, and its log goes with its clips; a log that stays is deleted
  by the next launch's recovery. Recovery never keeps a log that ended
  before its day's tracked, merged or Health night was deleted (the
  tombstone's time), and deletes it: it is that night's, or one not kept
  beside it. A night that ended after the deletion is recovered as
  usual, and so is one that ended before a deleted tracked or merged
  night began: it came first, so its save failed. Recovery never
  replaces a manual night written after the log ended, and deletes the
  log: a manual night overwrites the tombstone, so the log may be a
  deleted night's or one not kept, and after a failed save the user's
  later entry wins.
- Tonight shows last night's card as soon as today's night has ended
  (even before the wake target) until 18:00; otherwise the evening
  card. Before an hour ahead of the wake target, the evening card's last
  night is yesterday's. Its
  button reads Check in until the night is checked in, then See my
  night; tapping the card opens the report.
- Morning check-in's mood slider ticks a selection haptic at each of
  its five stops (the owner's call, M2).

### Alarm

`forge_alarm` holds one alarm: a time, or a time with a wake window.
On Android (14 and later) each ring is a system alarm clock rung from a
foreground service, so it rings with the app swiped away but not after a
force stop or a reboot; its notification channel is named Alarm. Its
small icon, like the night's and the sounds' service notifications', is
`ic_notification`.
Checked on the emulator (Android 36, 2026-12-09): Night setup's Start
with the alarm on asks for notifications once and starts; at the set
time, the screen off, it rings over the lock screen with the screen on,
on the alarm stream, while the night's capture goes on; Snooze, in the
app or the notification, rings again after five minutes, and at a
snooze limit of 1 the second ring offers only Stop; Stop from the
notification silences it and opens Morning check-in; with the app swiped
away it rings, as a heads-up while the phone is in use; after a force
stop the system drops it, and a launch more than two minutes past its
time finds it stopped (one sooner still rings, `LATE_LIMIT`); `dumpsys
alarm` lists it as the next alarm clock. Deep Doze cannot be forced
while an alarm clock is due within the hour (the system's
`min_time_to_alarm`); in forced light Doze, unplugged, it rang on time.
The 14-hour snooze deadline was not waited out.

- The app rings the alarm itself, never the system's alarm (the owner's
  call, 2026-12-05): it is awake all night for the capture, so at the
  time it plays its own tone through its audio session, which sounds
  through the silent switch, and shows its own ringing screen; on a
  locked phone a time-sensitive notification titled "Good morning"
  carries Snooze and Stop and opens that screen. The owner accepts the
  cost: if iOS or the user ends the app in the night, nothing rings.
  The ring is the app's own: a native timer at the set time loops the
  tone through the capture's audio session (record-and-play with speaker
  output; without capture, playback while it rings) and posts a
  time-sensitive notification with no sound, with Snooze and Stop.
  Snooze works on a locked phone; Stop unlocks and opens the app on
  Morning check-in (the owner's call), the tone playing until then. A
  process started after the alarm came due without ringing finds it
  stopped with no rang-at; one started while it rang finds it stopped
  with its rang-at kept. It never rings late: a ring more than 2 minutes
  late (a suspended process) does not sound and ends as stopped, keeping
  any earlier rang-at. Each stopped alarm, at launch or in Sleep mode,
  ends the night and opens check-in as after a Stop, and the night keeps
  the rang-at it reports. AlarmKit, its alarms permission, the stop
  App Intent and the snooze Live Activity are gone; the notifications
  permission is asked at Start in their place. Android keeps its alarm-clock alarm with a full-screen
  intent, which opens the app's own screen. Exact alarms come from
  `USE_EXACT_ALARM` (the owner's call, 2026-12-07: an alarm clock app),
  granted at install with no prompt; Play's declaration waits outside.
- The tone starts near silence and rises over about a minute to full
  volume, a dawn rather than a bell, again after each snooze (the
  owner's call), and smart wake rings with it inside
  the window at the lightest moment. The media volume sets the ceiling and an
  app cannot raise it. Wired headphones take the alarm; while capture
  runs (`playAndRecord`, `.mixWithOthers`, `.defaultToSpeaker`, no
  `.allowBluetoothA2DP`) Bluetooth headphones do not and the speaker plays
  it; without capture (`.playback`) Bluetooth takes it (to try on the
  owner's iPhone). Focus: the time-sensitive notification breaks through
  unless the user turns that off for the app; critical alerts need an
  entitlement the app does not have. Measurement mode lowers the playback
  level (Apple); only the size of the drop is untried (if it is too
  large, `mode: .default` in `forge_night_capture`).
- While the alarm is alerting, capture cuts no sounds (Sleep mode mutes
  `forge_night_capture`'s segmenting, unmuting on snooze; movement and
  level go on), so its tone is not kept and classified as a night sound.
  A failed mute or unmute is tried again on the next alarm status and
  minute tick; leaving Sleep mode unmutes. The alarm holds the mute as
  its own holder, apart from a clip's (Feature notes › Sound events).
- Smart wake only ever rings earlier than the set time: the app listens
  to the session's epochs and rings now; at the set time it rings
  regardless.
- The set time is asked as the latest wake ("Wake up by 07:00") and
  shown with its window ("between 06:30 and 07:00, at your lightest
  moment"), so an early ring reads as the deadline kept, not sleep lost.
  The sleep goal counts to the window's start: the target bed time and
  the bedtime reminder move earlier by the window, so the goal is kept.
  Built (feature 17): Tonight's card, Puff, the moon of Tonight and Sleep
  mode and a new manual night's bed all take this bed, from Settings'
  default window and following it; scores measure regularity against it
  too (`GetScoringTargets`).
- Windows of 10, 20, 30 or 45 minutes, 30 by default, or Off (WO A):
  Settings' Smart window sheet offers Off before the lengths and its row
  then reads "Off" under "Rings at your wake time"; Night setup opens on
  Off and the alarm rings at the wake time; the target bed and the
  bedtime reminder count from wake − goal. Off is kept as a zero window
  (`AlarmSettings.off`), which Night setup turns into no window. A
  wearable-only
  night has no smart wake: the health store delivers stages after the
  night. A low-signal phone night still uses the window.
- Night setup holds the alarm as a card: "Wake up by" with the time (a
  wheel sheet), the window chips (Off and the lengths) and the window's
  line. Its switch turns the alarm off for the night and keeps the time.
  The chips start each night from Settings' default window; a chip picked
  in Night setup holds for that night only. Sleep mode shows "Wake up by
  07:00" and "Smart from 06:30" under the clock, "No alarm" when off.
- Snooze is 5 minutes by default, 5, 10 or 15 in Settings; snoozes are
  unlimited by default and can be capped in Settings (1, 2 or 3), after
  which the alert offers only Stop. An alarm more than 14 hours after Start cannot be chosen, as
  capture ends itself then and nothing would ring (the owner's call,
  2026-12-07): the "Wake up by" wheel settles back to the latest time
  that rings; a wake target already past it shows "Can ring at most 14
  hours after you start" in place of the window's line and keeps Start
  off until the time is moved, the alarm turned off or the clock brings
  it within reach (checked each minute), never shortened silently. A
  snooze that would end past the 14 hours is not offered: the ring shows
  only Hold to stop, as at the snooze cap, and the notification only
  Stop (the alarm is set with a snooze deadline 14 hours after Start).
  Settings' Alarm section also holds the default window.
- Ringing with the app open is Sleep mode's own screen, without Puff:
  the night scene, the clock, "Good morning", a Snooze pill to tap and
  the Hold to stop pill under it, which raises the dawn as Hold to end
  night does; at the snooze cap only Hold to stop. Stop from the
  notification opens the app on Morning check-in. Checked on the iOS
  27.0 simulator (2026-12-06 and 2026-12-07): Start asks for
  notifications, the tone starts silent and rises, Snooze rings again
  five minutes later with the phone locked as a time-sensitive "Good
  morning" notification, a snooze limit of 1 shows only Hold to stop on
  the second ring, and Hold to stop silences it, clears the notification
  and opens check-in. The notification's Snooze and Stop buttons, the
  14-hour line in Night setup, the smart window and the speaker's
  loudness in the capture's measurement mode are left for the device.
- A cold launch after a stop from the notification opens Morning check-in for that
  night, not Tonight (the owner's call): with the alarm stopped, the
  launch ends the running night or recovers the one a killed app left
  open, keeps it with what its alarm did, cancels the alarm and routes to
  check-in unless that night is checked in already
  (`CheckInAfterAlarm`, the router's first redirect past splash). A night
  the app ended in the background and then lost before it was opened
  cancelled its alarm already, so it opens on Tonight.
- Alarm tones ship with the app and are made with ElevenLabs alongside
  the sounds (Soundscapes; the owner's call). The catalog has one, Dawn
  chime, and the alarm rings it (`AlarmModule.tone`).
- Night setup's time and switch hold for the night only: each night
  starts at the wake target, on, with Settings' window. With the window
  Off the card shows no window line and Sleep mode no "Smart from"
  (decided).
- Start sets the alarm before capture. With the alarm on it first asks
  for notifications if never asked (before the microphone); refused,
  then or on an earlier night, a sheet offers Turn on (the app's page in
  Settings, the night not started) and Start anyway, which sets the
  alarm all the same. While they stay refused and the alarm is on, the
  alarm card ends with a quiet line and Turn on; Night setup reads the
  permission again on resume, so both go once they are on (A9 A + C).
  This replaces the alarms ask, whose refusal stopped the night. A
  capture that fails to start takes the alarm back. Unreadable alarm
  settings are the defaults, in Night setup, at Start and in Settings.
- Smart wake runs from Sleep mode's minute tick (and on resume): inside
  the window it reads the open night log and rings now when
  `smartWakeNow` says so. Holding to end the night, Hold to stop, and a
  stop from the notification all end the night the same way: the alarm is
  cancelled first, even when ending fails (so it cannot ring behind
  check-in), and the night keeps its set time, window, rang at and
  snoozes. Hold to stop and a notification stop skip the short-night
  question. Discarding a night cancels its alarm.
- Snoozed, the app's screen shows "Snoozed" and "Rings again at", with
  Hold to stop only. The Snooze pill's length is the one the alarm was
  set with. Settings' rows open sheets of choices that pick on a tap.

### Sound events

- Kinds shown: snoring, cough, speech, and loud noise without a kind.
- A clip stays until the user deletes it, with its row or with its
  night; there is no retention setting and no starring (owner's call).
  Quiet noise's clips, in no row, are deleted once the morning pass has
  classified the night and are never backed up (owner's call, 2026-12-06:
  every clip kept is about 11 KB a second, some 25 MB a night, and quiet
  noise was 347 of the first night's 589 stretches); the event stays.
  They are kept marked deleted, so the backup never sees them, then
  their files go (`dropDeletedClips`); a file a failure or the app's end
  leaves is dropped at the next launch, still unseen by the backup.
  Launch deletes the clips of quiet noise kept before, and their backup,
  like a deleted clip, since an upload of one may have started
  (`SettleClips`). Settings' one "Save clips" switch stops
  new clips; the events are still noted and the clips already saved
  stay.
- Deleting a row (swipe, or Delete in the clip sheet) deletes all its
  clips at once, with one Undo in a snackbar; it deletes the phone's
  copies and the backup. The sheet's button and the snackbar count the
  sounds when there is more than one ("Delete 7 sounds", "7 sounds
  deleted"). The training store keeps its copy of those segments
  (owner's call); deleting the account removes it. A night whose clips
  were deleted lists only the rows with a clip left, plus "N more
  sounds" counting its other rows (with or without a clip, as S5x
  drew); its lane still shows every event.
- Deleting a night (Journal or report) deletes its events and clip files
  right after it, then the clips' backup, then its log, through
  `DeleteNightAndSounds`;
  an event that had a clip stays, without its file and in no night,
  until its backup is removed; then it goes. Recovery ends by deleting
  the same way the events of every day without a phone or merged night (a night
  deleted while its events could not be), leaving their files to the
  night's log, and only after keeping its nights; it waits for a night
  being kept (`NightSoundsLock`, held from its sounds to its save), so a
  night being kept never loses its own; deleting waits for it too.
  With someone signed in, a backup run removes every deleted night's
  events from the backup, since an upload may have reached it
  unnoted; with nobody signed in they wait. Feature 10, which keeps a phone night's
  sounds with a wearable night, changes that rule. A failure there does not fail the deleted night; a file it
  leaves is purged at the next launch.
- Snoring is shown in minutes, never as a count of segments: one snore
  spans several.
- The list groups sounds: events of a kind less than 2 minutes apart
  (one's end to the next's start) are one row, whatever lies between;
  each kind is grouped on its own and rows are in order of their start
  (`groupSounds`). A row shows its time span and its sounds' summed
  length, and plays its best clip (highest confidence, then highest
  peak) (owner's call). Quiet noise (peak under -50 dBFS,
  `listedNoisePeak`) is no row; it stays an event, on the lane and in
  the analysis (owner's call). The kind filter picks among the rows; the
  list's and the card's counts are rows. Each event keeps the
  classifier's confidence for this (device only, not in the backup).
- The list's subtitle names a night begun in the six days before today,
  or today, by its weekday ("Tuesday night · 20 sounds"), as S5x drew;
  an older one by its date ("Tuesday 24 Nov · 1 clip"). A kind chip
  with no row says so under the chips in the quiet card's words ("No
  coughing heard."), or "No cough clips left." when its rows lost
  their clips. A clip that cannot load or play shows "Could not play
  this clip." in place of its times, a field's error line; previous
  and next still move on. The studio draws neither state, so both are
  built from the app's existing ones.
- Clips play at one loudness, raised by at most +36 dB and never past a
  -1 dBFS peak; the files stay raw for training (owner's call). The
  loudness is the mean power of the waveform's 10 ms peaks, read from
  the waveform the sheet already draws; the gain is applied at playback
  (`AudioClipPlayer.loudnessGain`, target -20 dBFS of that measure).
- A restored night (no epochs) shows the summary's counts and its kept
  clips, with no lane and no explanation. A wearable-only night shows a card
  suggesting the phone, for its sounds.
- While a soundscape plays, segment cutting waits and movement goes on; it
  starts when the sounds fade out. With sounds playing all night,
  Night setup's Sounds card says the night's sounds will not be
  listened for.
- Events are kept when the night is saved, before the night itself;
  their ids are `e000` and up in log order (five digits allowed), and a
  kind the app does not know is a loud noise. A day that still holds a
  deleted night's events, their backup to be removed, numbers the new
  night's after them: the backup's paths are by day and id, so an id
  never names two clips. Writing a night's events again takes the ones
  it held as a deleted night's. With Save clips off the
  clip files are deleted at once; a night that is not saved (the day
  has a tracked or merged night already) loses its log and clip files
  whatever the switch says. One merged into a wearable's night keeps
  them.
- A deleted clip is purged (file, then backup) when its Undo snackbar
  ends; its backup is removed even if the upload was never recorded,
  since a failed Firestore write can leave the file in Storage; on iOS, launch purges any left and retries pending backups once
  a user is signed in.
- The card's states: wearable (suggest the phone), quiet, heard (lane,
  counts, Listen), counts only (a restored night), and the soundscape
  states: played all night (one line, no lane), within a minute at each
  end and between spans; and on a timer, the lane shaded where the
  sounds played (`Night.soundsPlayed`) with "Shaded: your sounds were
  playing, 23:10 – 23:55." under it.
- Clips play with `flutter_soloud` (as `forge_soundscape` does), which
  takes volumes over 1, and their waveform comes from `just_waveform`,
  in the app; they move to a forge package when a second app needs clip
  playback (the owner's call). `flutter_soloud` leaves the iOS audio
  session alone. With no night running (asked of capture, not read from
  the session's category) the player sets a playback session in default
  mode through `audio_session`. While a night runs it plays
  through the night's session and mutes its sound cutting until the clip
  ends, stops or fails, so the clip is not kept as a night sound.
- Muting sound cutting is held per holder in capture's repository: it
  stays muted while any holder (the alarm, a clip) holds it, so a clip
  ending never unmutes a ringing alarm. Holds last one session: starting,
  stopping or recovering a night drops them once it succeeds (a native
  session starts unmuted), so a hold never released does not mute the
  next night; one that fails keeps them, so their release still unmutes.
- The report asks about the sounds its model is least sure of
  (`soundQuestions`): of each listed row with a kind, its playable sound
  of lowest confidence; of those the three least sure, least sure first,
  and of them the ones not answered. Answered ones still count, so a
  night asks three at most, ever. Noise records no confidence and is
  never asked about. The answer is the event's `label`: the kind the user
  says it was, `noise` for none of them. The report asks in its Help
  Puff learn card under Sounds (L1 A, L2 A): one row per question with
  ▶ for its clip and "Was this snoring?" / "a cough?" / "talking?"; Yes
  labels it that kind, No asks what it was (the other two kinds or
  Something else, which is `noise`). Not answering skips it, so the next
  opening asks it again; an answered row says thanks and the card goes
  two seconds after the last answer. A night not kept has no card. The
  clip backup sends the model and the label with a kept clip's event;
  answering makes the event due again, and an upload that raced a newer
  answer leaves it due.
- Every event records its model (`model`): `apple-sound-v1` for iOS's
  built-in classifier, else the downloaded model's id; null for sounds
  kept before (v12). A model is released without an app update through
  Remote Config's `sound_model` (`forge_remote_model`'s
  `{"id","path","sha256"}`, empty for none) and its file in Storage at
  `models/<file>`, readable by any signed-in user (`storage.rules`):
  a Core ML sound classifier (`.mlmodel`) whose labels are Apple's
  (`snoring`, `cough`, `speech`). Each launch applies the value fetched
  at the one before, downloads a new release into the cache folder and
  checks its SHA-256; capture gives the kept model to the plugin before
  every start, stop and recovery, so the next morning pass uses it; one
  that fails to load falls back to Apple's, recorded as such. Emptying
  the value goes back to the built-in model. A value for iOS only
  (Remote Config's platform condition) until Android classifies
  (feature 18). Uploading a release is feature 21's
  (`tools/ship_sound_model.sh`).
- A sound whose file failed to classify is noise whose log event line
  carries `"unclassified":true` (forge v0.102.2); the app reads it as
  noise and keeps no such field on its events.
- Each project's default Storage bucket is in `europe-west1`
  (`<project>.firebasestorage.app`, created 2026-12-06); `storage.rules`
  is deployed to dev, to prod with the release. `rules_test/` checks
  both rules files on the emulator in CI.

### Training store

Feature 21. Picks TS1-TS5 and TR1-TR4 are in `design/decisions.md`
(owner, 2026-12-08); the rest are build calls.

- The store is a second bucket per project, `<project>-training`
  (TS1 A), with its own rules (`storage.training.rules`). A night is
  `training/{uid}/{day}/`: `segments.zip`, the segments as recorded (AAC,
  stored, not compressed again), written once, and `night.json.gz`, the
  manifest (`trainingManifest`): the night's times, stages, source and
  flags, the vitals, each sound with its model and label, and the night
  log as written (epochs, segments, events). No score, check-in, note,
  tags or alarm. Keyed by uid; the client can never read, and only the
  server deletes: account deletion and guest cleanup, through
  `forge_functions`' `otherFiles` (`functions/src/config.ts`). It is
  kept until then (TS2 B).
- Every night goes (TS5 B): wearable-only and manual nights with a
  manifest alone (the owner, 2026-12-08).
  A night or clip deleted before upload still goes (TS3 A); Delete all
  nights leaves the store alone, and only deleting the account clears
  it. Nights with Save clips off still send their segments (TS4 A).
- A tracked night's segments are packed into the training folder
  (`<application support>/training/<day>/`, out of the device's own
  backup) as it is kept, before its sounds are, which may delete files
  (`NightTrainingHold`); with a copy of its log. A night then not kept
  takes the hold back. The store takes one set of segments per day: a
  second phone night of a day whose segments wait or went up sends none.
  Until a night is uploaded, the folder holds a second copy of the clips
  the user keeps (some 25 MB a night); both calls were confirmed by the
  owner on 2026-12-08.
- `UploadTrainingNights` runs at launch once someone is signed in and
  at every return to the foreground, one run at a time, and only once
  onboarding is past the consent. It first queues every night of the
  last 30 days not queued yet. Wi-Fi only; over cellular once a
  night has waited 3 days. Each run builds a night's manifest again from
  the night as it is now and uploads it when it changed, while the store
  lets it be written again (7 days after it was created; then the night
  is closed): labels and a wearable's night merged in arrive that way.
  A deleted night keeps its last manifest, or gets one of its log alone.
  The segments go once and their file is deleted at once; a refusal
  (written already) is not tried again. A night closed with nothing
  waiting has its folder deleted by the next run, as is a folder of a
  day not queued (a leftover). Clearing the phone when the account is
  deleted deletes the whole training folder (the server deleted the
  store's copy); Delete all nights leaves it and the queue alone, so
  what waits still goes (TS3 A).
- Each sound's model and the user's label come from feature 20, which
  keeps them on the events (`EventTrainingSoundsReader`).
- A failed classification reaches training only through the log's event
  line (`unclassified`), which training reads; the manifest's `sounds`
  have no such field.

Training runs (the forge's `forge_sound_training`; the app holds
`training/config.json`, the Training workflow and two `tools/` scripts):

- The model is Google's YAMNet (weights Apache 2.0, trained on AudioSet)
  with a new head over its frozen embeddings, for `snoring`, `cough`,
  `speech` and `noise`. Exported as a Core ML sound classifier (one
  `.mlmodel`, input 15600 samples that SoundAnalysis reads as 0.975 s at
  16 kHz, Apple's label names, half-precision weights, about 7 MB) and
  as TFLite (Android, not shipped until feature 18). A clip is judged as
  the phone judges it: each label's highest confidence across windows,
  a kind from 0.6.
- Learnt from: the user's Help Puff learn answers (weight 1), and the
  phone's own labels at a quarter weight, noise and kinds at 0.9 or
  more, so the many unasked clips count without outvoting the answers.
  The gold set is never trained on.
- A clip the phone failed to classify gives no example of the model's (a
  user's label still counts); the report counts it in
  `skipped.unclassified`.
- The gold set is `gold/labels.json` in the training bucket: the nights
  chosen for it (`training/<uid>/<day>`) and a label per clip, kept out
  of the public repo since it names a uid. It only grows. Nights are
  added and labelled on the page, with the owner's token:
  `GOOGLE_ACCESS_TOKEN="$(../../tools/google_token.sh)" python -m
  forge_sound_training label --config training/config.json --store
  gs://goodnight-dev-training --add training/<uid>/<day>`, then the URL
  it prints (keys 1-4 answer, space plays). The page answers only on
  127.0.0.1 or localhost by that port, and every call carries the URL's
  per-session token, so another site open in the browser can neither
  play a clip nor write a label. Deleting the
  owner's account would take its nights out of the gold set's audio.
- The Training workflow runs every Monday at 03:00 UTC on dev and by
  hand (dev or prod), on macOS: the comparison runs both models through
  SoundAnalysis as the phone does (Apple's built-in one, or the live
  release), on the same clips: those both classified (the report counts
  the dropped). A night, label or clip that cannot be read is left out
  and counted, never stopping the run. Without a gold set or anything to
  train on it makes no model and succeeds, its summary saying why with
  the nights read and the examples they hold; no artifact is uploaded.
  Nothing it runs is fetched
  unpinned (actions by commit, the forge by commit, Python packages by
  the forge's hashed `requirements.lock`), and all of it is installed
  before it signs in. It signs in keyless (Workload Identity Federation,
  only this workflow on this repo's main, Operations) as
  `training-reader`, which may only view the training
  bucket's objects; it copies the store into the runner's temp folder
  and writes nothing back. The repo is public: its log and artifact
  (`sound-model-<project>`, 30 days) hold the two model files and the
  report, per-class precision, recall and F1 and counts, never a uid, a
  night or audio. Errors print only a safe message or their type.
- A candidate beats the live model when its macro F1 on the gold set is
  higher. Nothing ships by itself (TR4 A): after the owner approves the
  report, `tools/ship_sound_model.sh dev <run id>` uploads the
  `.mlmodel` to `models/`, sets `sound_model` for iOS (Remote Config's
  `ios` condition) and then records it in the training bucket's `live/`
  as the next run's live model. It takes only a successful scheduled or
  dispatched Training run of this repo's main, and refuses a candidate
  that did not beat, or was compared with another model than dev's live
  one. Rolled back from the console, `live/` still names the shipped
  one.
- Prod ships what the owner approved on dev (the Architect's call): the
  owner's labelled nights, the gold set, are on dev, and prod has none
  before release. `tools/ship_sound_model.sh prod <dev run id>` takes
  that dev run's artifact, with the same checks, and requires its
  candidate to be dev's live model; it uploads the same file to prod's
  `models/` and its training bucket's `live/` and sets prod's Remote
  Config. A prod Training run's comparison is not needed to ship until
  prod has a gold set.

### Sun times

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
- The scenes follow the sun of the place found (G9 B; Feature notes ›
  Design system). Check-in opens on dawn (the owner's call: the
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

### Health import

- `forge_health` gains sleep sessions with stages and the night's vitals,
  with its fake. The `health` plugin (14.0.0) types per platform:
  `SLEEP_IN_BED` iOS only; `SLEEP_SESSION`, `AWAKE_IN_BED` and
  `OUT_OF_BED` Android only; asleep, awake, deep, light, REM and unknown
  on both. HRV is SDNN on iOS and RMSSD on Android, so the two are not
  comparable. Untried on a device.
- The night is the longest run of sleep between 18:00 the day before and
  18:00 that day, joining pieces less than an hour apart. When several
  sources wrote the same night, the one with the most staged minutes is
  taken whole; sources are never added together.
- Stages map to awake, light (Apple's core), deep and REM; unstaged sleep
  stays "asleep".
- Health Connect only gives the 30 days before the app's first
  permission grant, unless the app also asks for
  `READ_HEALTH_DATA_HISTORY`, with the other read permissions and only
  where `FEATURE_READ_HEALTH_DATA_HISTORY` is available.
- Import runs at launch and each time the app returns to the
  foreground, one run at a time, and once right after the user connects
  (`HealthImportTrigger`); there is no background delivery in v1. Runs
  never overlap: a call during one gets a single run after it
  (`ImportHealthNights`), and Settings › Health reads its status again
  after each. It
  reads the last 30 wake days (`ImportHealthNights.days`) and only after
  the user connected Health in Settings (kept in `settings` › `health`,
  as iOS never tells). Onboarding's Health step (feature 14) connects
  through the same `ConnectHealth`.
- iOS never says whether read access was granted: read anyway, and an
  empty answer means no data. Settings › Health says Off until
  connected, then No data yet until a night has come, then Reading with
  the last read's source and time (W1 A, W2 A). On Android a refusal
  reads as Off and the sheet opens Health Connect.
- A wearable's night belongs to the day forge_health files it under: the
  local date of the wake, the next day for a wake after 18:00. Its bed
  time is the earliest in-bed time before the first sleep (an iPhone
  records it), counted as awake and as the latency; without in-bed time
  the night starts at sleep and its latency is unknown, shown as "Not
  recorded" and scored as no wait. Stretches between samples are not
  measured (a gap in the chart); unstaged sleep is drawn as a gap too,
  and a night with no light, deep or REM has no stage minutes. It is
  scored by the phone's formula (forge_sleep's `fullScore`), awakenings
  counted as for the phone (at least two minutes awake). Its awake
  minutes include the time in bed before sleep; its time awake after
  onset does not.
- An imported night is saved with its vitals (`night_vitals`). Over the
  day's night (`importOver`): an edited night is never touched (the
  owner's edit wins); a manual one is replaced; a phone night of the same
  sleep is merged: the wearable's times, stages and score, the phone's
  sounds, alarm and check-in (source merged); a phone night of other
  sleep (a nap, a mistaken Start) is left alone; a wearable night the
  store still gives unchanged (times, timeline, source) is left as it
  is, otherwise it is read again, keeping its check-in. A phone night
  ending on a day that holds a Health night merges into it the same way
  (`keepOver`, Tracked night). The same sleep is an overlap of at least
  half the shorter night. Each decision is made again inside the write's
  transaction (`NightRepository.upsert`), as are check-in and the
  report's seen flag, so an import and the end of a night never undo
  each other. A merged night keeps its phone session's start, so
  recovery at launch leaves that log alone and deletes any other log of
  the day. A log from before evening wakes moved to the next day counts
  as kept when its night is on its wake date. A night whose vitals read
  fails (other than no access, which reads as none) is written without
  vitals; each later run reads the vitals of a held wearable or merged
  night that has none while the store still gives that night (the last
  30 wake days).
- A deleted night stays deleted: the import never brings back a
  wearable's night that ended before its day's wearable or merged night
  was deleted (the tombstone's time and times), nor one of the same sleep
  as a deleted phone night; a deleted mistaken Start of other sleep, or a
  deleted manual night, does not keep the watch's night out. The rule is
  applied inside the write's transaction, as for a tracked night
  (Tracked night), so a delete during an import or a keep holds. Its
  vitals go with it. A merged night's tombstone keeps its phone
  session's start, so its log is deleted with it.
- Source labels: the report's SourceNote reads "Apple Watch · via Apple
  Health", the name being the samples' source (W3 A), and its link
  "Sources" opens a sheet of what the watch measured and, for a merged
  night, that sounds came from the phone (drawn from existing
  components; the canvas does not draw it). A Journal row names the same
  source. The report adds Lowest heart rate and Heart rate variability
  when the store has them (iOS SDNN, Android RMSSD). A wearable's night
  replays on its first report like a phone night, decided once on the
  first list that holds it. On Android the source
  is a package name until the Android pass (feature 19).
- The stage chart gets a REM lane under Awake only when the night has
  REM, in the canvas's REM colour (`stageRem`, #7DB3F2), which the studio
  does not have yet.

### Insights and factors

- Week and Month are the last 7 and the last 30 nights ending today
  (I1 A), not calendar weeks and months; ‹ › step back one whole period,
  and each period is compared with the one before it. Each needs three
  scored nights; with fewer, the Score and Time asleep cards stand faded
  with the nights there are, under a Banner (I2 B). The user's first
  period (the newest, with no counted night before it) counts the
  nights to go, "Two more nights" and "Your first week shows here after
  three nights."; any other says "Only 2 nights this week" and "A week
  needs three nights before it shows." (C1 A; Month alike). The Banner
  waits until it is known whether earlier nights exist.
- ‹ goes back while the period before holds or follows the oldest
  night Insights counts, so it never lands on a period before the first
  night; › stops at the newest. The periods move on when the local day
  changes, checked at least every minute (a timer alone falls behind
  the wall clock after the phone sleeps or changes time zone), even
  when no night is written. Switching Week and Month shows the newest
  period, with a loading card while it reads. The first period with fewer than three
  nights and nowhere to step hides the period row, as the studio draws
  it.
- The bed-and-wake chart places wake as bed plus the night's length, so
  a night across noon runs down past the scale's end, which stretches
  to it.
- A change against the previous period shows only when that period has
  its own summary: score as the difference of the rounded averages
  against "the week before" or "the month before", each spread by whole
  minutes (C3 A). Time asleep is
  told against the goal, not the previous period. Day letters and bars
  sit on the period's days, so a day without a counted night is a gap.
- The Stages card is left out when no counted night has stages (manual
  nights only). REM, its colour and its note wait for feature 10's
  wearable stages.
- Cards, in order: score, time asleep against the goal, bed and wake
  times as ranges, regularity, stage shares, sleep debt, factors.
  Regularity is its own card: the bed and the wake spread, each with its
  change against the previous period (I6 B).
- Tags: caffeine late, alcohol, late meal, exercise, stress, screen in
  bed, nap, unwell. Steps and workouts come from `forge_health` as
  automatic factors (an active day, a workout, a workout within three
  hours of bed). Tags are picked in Night setup before the night and
  corrected from the report's Tags card the morning after; a workout from
  Health shows on the report but is not a tag.
- A factor is shown with at least five nights with it and five without in
  the last 90 days, whichever period Insights shows, as the mean
  difference in score and minutes asleep, worded as what happened on
  those nights, never as a cause.
- Insights counts only scored nights: an interrupted night (wake
  unknown) and a too-short phone night count nowhere; a manual night
  counts with its partial score and has no stages. So Insights' minutes
  asleep differ from the Journal's average length, which counts every
  night; both rules stay.
- Bed and wake times sit on the 24-hour circle around their circular
  mean, so 23:30 and 00:30 centre on 00:00. Typical is that circular
  mean; each time is its signed distance from it, within 12 hours;
  earliest and latest are the extremes of those distances, and the
  spread is their root mean square around the circular mean (not around
  their own mean). Regularity is the mean of the bed and the wake
  spreads, in minutes.
- Stage shares pool the staged minutes of a period's nights (awake,
  light, deep, and REM from wearable nights only).
- A period's sleep debt is `forge_sleep`'s: the 14 days ending on the
  period's last day (today for the newest), Week and Month alike.
- Automatic factors read the day before the night: an active day is
  10,000 steps or more, a late workout ends within three hours of bed. A
  night with no activity for that day counts neither with nor without
  them; a night without a tag counts without it. A day with 0 steps and
  no workouts has no activity: iOS reads refused steps as 0. Activity is
  read once when the card opens, nothing when Health is not connected
  or refused.
- A night's tags are stored on it. Tonight's picks are kept in settings
  under the capture log's file name until the night is saved, so a
  recovered night gets them too and an older night does not. Merging
  nights unions their tags; a manual night replaced by a tracked or
  Health night passes its tags on; editing a manual night keeps them.
  Only a kept night shown from the store has Edit on its report.
- Picked tags are onboarding's: caffeine, alcohol, stress and late
  screens map to Late caffeine, Alcohol, Stress and Screen in bed; the
  rest have no tag. Night setup and the report's sheet show them first,
  then the rest in their order.
- The report shows as status chips the workouts of the day before the
  night that started before it ("Workout 18:30").
- Ready factors go picked first, then by the size of the score
  difference; the progress rows (before any is ready) and the gathering
  list go picked first, then by the side still short of nights, most
  first. A progress row shows only for a factor with at least one night
  with it; the gathering line names only tags. Activity factors read
  Active day, Workout and Late workout, and their sentence starts "From
  Apple Health." (or Health Connect). A tapped row shows its sentence
  under it until tapped again.

### Soundscapes

`forge_soundscape` plays layers; the app gives it the files on the device
and the catalog's layers.

- A theme is a set of layers with volumes. The user adds or removes any
  layer and balances it; the result is saved as a mix on the device.
- A loop layer has two or three takes of about 30 seconds and crossfades
  between them at random, so no cycle is heard. A scatter layer plays one
  of many one-shots at random intervals, volumes and pans, never the same
  one twice running.
- The layers and themes are the catalog's (`content/sounds.json`,
  published as `sounds/catalog.json`), growing monthly: a theme or layer
  it does not list does not exist. Every layer belongs to one theme:
  its ring's layers, with their volumes, and its `inactive` own layers,
  off by default (AS6′; a catalog's `others` is ignored). `main` names
  the main theme, Night garden, onboarding's music bed and the first
  mix. A layer's and a theme's `name` is English; its optional `l10n`
  (`{"de": "…"}`) names it in the app's other languages, read in the
  app's language now and English where it has none, so a catalog
  published before `l10n` still reads. Loops are 44.1 kHz stereo OGG of about 27-28 s, scatter shots
  mono.
- The timer (15, 30, 45, 60 minutes, or all night) ends in a 30-second
  fade. Playback continues with the phone locked.
  On Android it runs under a foreground service started while the app is
  visible: the night's microphone service, or a media playback service
  when sounds play without capture; Android 17 silences background
  audio otherwise.
- `flutter_soloud` 5.5.x has gapless loops, many voices and busses. It
  never sets the iOS audio session, so it plays inside the capture's
  session.
- Loops are OGG or FLAC: MP3 and AAC pad their ends and break a gapless
  loop.
- The content is a batch with its own procedure, the app's
  `workflow/sounds.md`, written with feature 13: prompts per layer,
  generation with the loop option, loudness matched across layers,
  trimming, the manifest. An ElevenLabs call makes 0.5 to 30 seconds, with
  a `loop` option, at 10 credits a second as measured
  (`workflow/sounds.md` › Licence and plan). Commercial use needs the Starter plan or
  above; sounds made during a paid subscription keep their commercial
  licence after it ends, sounds made outside one or with Beta features
  cannot be used commercially.
- `CatalogSoundLibrary` reads the catalog once a run through
  `forge_remote_assets` (its kept copy at once, refreshed behind), so
  everything a run plays is a file it names. A layer is on the device
  once all its files are; the engine gets their absolute paths, so
  playback never needs the network once started. Storage's retry times
  stay as they are (clip restore shares them); a download instead fails
  once no byte has landed for 20 s in any of the library's downloads,
  so time queued behind others does not count, and the catalog's first
  read once it has not come in 20 s (`CatalogSoundLibrary.stall`). The
  settle's downloads share the queue with the person's, first come
  first served (`forge_remote_assets` has no priority).
- A catalog update never leaves a mix that played offline without its
  files: `forge_remote_assets` refreshes the kept catalog behind, so a
  run may read a newer one than the one the device settled on (the
  `settings` row `soundCatalog`, with the one played before it). The
  run then plays the settled one and deletes nothing, while `SoundLibraryFollower`, once a user is signed
  in and again each time the device connects until it succeeds,
  downloads the main theme, the saved mix and My mix as the newer
  catalog knows them (`UpdateSoundLibrary`) and settles on it, deleting
  only what neither names. A newer catalog under which all of that is
  on the device already (only names changed, say) is settled on and
  played by the launch that reads it. The next launch plays the newer one, so a
  new month's themes show one launch after its catalog is first seen,
  unless a mix saved since (or brought by the backup) lacks its files
  under it and has them under the one played before: that one plays
  again and the newer one is settled on anew. Only a launch whose
  played catalog is the one read, with the saved mixes' files there or
  missing under both, deletes what it no longer names. A kept catalog
  this version cannot read leaves the settled one playing, with nothing
  newer and nothing deleted; a settled one that cannot be read leaves
  the run settling and deleting nothing.
- A catalog entry this app cannot read (a newer `kind`, a bad file) is
  left out with any theme whose ring needs it; the catalog fails only
  without its main theme. A loop may have a single take.
- A theme or layer not on the device is downloaded when picked: a theme
  chip shows a download glyph and fills as its files land while the
  current theme plays on, then switches (DL3 A, DL3t B, DL4); the newest
  pick wins the switch, an earlier download still lands. A floating orb
  dragged in waits in the ring with an arc and joins as it lands (DL5
  C). A failure says "Could not download <name>." with Try again and
  leaves the mix as it was (DL6 A). A download stops when the page's
  mixer goes, unless another waits on it. Waiting layers count towards
  the 9; one landing in a mix that filled meanwhile springs back out,
  felt as a full mix's tap. Nothing in Settings (DL7 A).
- Playing a mix with files missing (a saved mix at launch, Night setup,
  Sleep mode) downloads them first, the play control busy meanwhile; a
  failure is the same snackbar for the mix's theme. What plays is the
  mix shown once its files are there: an edit or a theme picked
  meanwhile that needs a file the download lacks starts it again for
  that mix, one that needs none more lets it go on, one play starts at
  a time and an edit during it follows once it has, and closing the
  mixer cancels it all, playing nothing.
- The Sounds tab shows the mix in the ring and, floating, the theme's
  own layers not in it, then All sounds (AS1 A): a sheet of the whole
  library by theme, the open theme first, then the chips' order (AS2
  A). A tap adds a layer at 0.5, a second takes it out, the sheet stays
  open (AS3 A); a full mix (9) says so and dims the rest (AS4 A). A
  layer dragged in starts at 0.5; a pinch keeps 0.1 to 1. First mix and
  Night setup's sheet use the same orbs, All sounds included.
- A layer's level (SL1 A, SL2 A, SL3 B, SL4 A): a tap on a playing ring
  orb selects it and opens the level bar at the bottom of the mixer's
  orbs box, over the orbs, which keep their size (the owner,
  2026-12-09); in a host that scales the orbs down it covers what sits
  lowest while it is open. Its slider sets
  10-100 % at once, saved as a pinch is. A tap on the selected orb or on
  empty space, the layer leaving the ring or another theme clears it; a
  swipe over empty space does not. The selection is the mixer's own,
  never stored. A pinch anywhere in the orbs box, beside the scaled-down
  orbs included, sets the selected layer, else the ring layer nearest
  the fingers; the volume moves 0.95 per doubling of the fingers' spread
  (`SoundOrbs.pinchVolume`), so one comfortable pinch spans the range.
  Taps are told from the gesture's end (one finger that travelled under
  the touch slop), so the drag and the pinch still start at once. No
  level for the whole mix: the phone's volume sets it.
- A scatter layer's frequency (FQ1 A, FQ2 C, FQ3 A, owner, 2026-12-09):
  with a scatter sound selected the level bar grows a second row, "How
  often", with buttons 1 to 5, the current one filled; a loop's bar
  stays one row, and the bar grows upward without moving the ring;
  Night setup's sheet, whose orbs are small, keeps the row's height
  free under them. A
  tap sets it at once, heard and saved as a layer added is. A theme's
  mix and an added layer start at 3, the catalog's gaps; the gaps are
  multiplied by 2.5^((3 - n) / 2) (`SoundMixLayer.gapScale`: 2.5 at 1,
  1 at 3, 0.4 at 5), the shots still at random gaps on every step.
  Which layers are scatter comes from the catalog's `kind`
  (`SoundLayerInfo.scatter`). The frequency is part of the mix: every
  layer of the saved mix, My mix and its backup carries `frequency`,
  and one stored without it reads as 3.
- My mix (AS5 A): a mix holding another theme's layer
  (`SoundLibrary.isCustom`, never stored). Its chip comes first, picked,
  and the title reads My mix; the scene stays the starting theme's. A
  theme chip switches to that theme's own mix at once; My mix keeps the
  last custom mix, one tap away, even once the current mix is a
  theme's again. There is one My mix, saved as it changes (a volume
  once at rest), so its chip never shows what is not stored.
- The mix and the timer are the `soundscape` row of `settings`, its keys
  in order: Save mix stores the mix, a timer pick stores itself. It is
  backed up with the other synced settings (MX B, owner, 2026-12-08),
  as the document's own fields (`theme`, `layers`, `timerMinutes`,
  `myMix`) so `firestore.rules` checks them; a mix holds at most 9
  layers (`SoundMix.maxLayers`). A request evaluates at most 1000
  rules expressions and a mix with a different My mix checks 18
  layers, so each layer's check is kept short (`rules_test` writes that
  case). Save mix, and First mix's saves, store
  a custom mix as `myMix` too. Without a row the tab opens on the main
  theme with 45 minutes; a saved mix naming a layer the catalog no
  longer has is its theme's, and one whose theme is gone the main
  theme's.
- One `SoundscapeEngine` plays for the Sounds tab, the First mix step
  and onboarding's bed (`SoundscapePlayer`). Changes while playing go to
  the engine layer by layer, so they never restart the timer's fade. The
  Sounds tab's timer applies at play; the bed plays with none.
- The audio session: iOS `playback` while sounds play, given up to
  `soloAmbient` after; Android starts `forge_soundscape`'s
  `PlaybackService` ("Your sounds are playing", channel "Sounds") and
  stops it after. While a night records (or its state cannot be read)
  the session is the capture's and neither is touched; the night's
  microphone service keeps Android's sound alive.
- While sounds play during a night the capture holds segment cutting
  (`setSoundsMuted`, holder `#soundscape`): `NightSoundsHold` follows the
  player for the app's life, and `StartNight` sets the hold as a night
  starts with sounds already playing.
- Night setup's Sounds card (NS A) shows the mix's theme with its timer
  while the sounds play, Off otherwise; it opens the same mixer as a
  sheet that neither scrolls nor closes by a swipe, so the orbs take
  drags. Start does not start or stop the sounds: they are played from
  the sheet (Architect, 2026-12-08). Sleep mode's control (SM A) shows
  once the sounds played while it is open, so a night started without
  them does not offer them (Architect, 2026-12-08): pause, or play the
  mix again with the saved timer, and the minutes left or All night. The timer is a sheet of its five lengths (TP A).
- When the sounds play during a night is kept for that night's log in
  the settings row `nightSounds` (`{log, spans: [{from, to}]}`, an open
  span without `to`): `HoldNightSoundsWhilePlaying` opens a span as the
  sounds play in a running night and closes it as they stop. The night
  is kept with its spans cut to its times, an open one ending with it,
  in `nights.sounds_played`; a merged night keeps the phone's.
- A night's sounds played are backed up with it (SB B, owner,
  2026-12-08): the cloud night's `soundsPlayed`, a list of `{from, to}`
  left out when empty, so a night changed only by them is sent like any
  other change. A document without it reads as none, and a restored
  night takes the cloud's. A night keeps at most 8 spans
  (`Night.maxSoundsPlayed`, the most `firestore.rules` allows); past
  that the two closest join.
- The Sounds tab draws the mix's theme's own scene behind the ring
  (`ThemeScene`, TS A, without Puff), every theme of the catalog its
  own (SR A, NT A). A theme without
  a coded scene draws its catalog `scene` picture once downloaded
  (DL8 B), Night garden's until then. Night setup's mixer sheet and First mix keep their
  own backdrops. Storm flashes softly only while thunder is in the mix
  and playing. `forge_soundscape` does not tell when a rumble plays, so
  the flashes keep the thunder layer's pace instead (`StormFlashes`: the
  first 3 to 20 s in, then 20 to 60 s apart).
- First mix (onboarding): the same mixer, opened on the saved mix;
  every change is heard at once and saved, a volume after 0.4 s at rest,
  so the bed and the Sounds tab follow it.

### Onboarding

- Order: welcome with the mascot; what brings you here (falling asleep,
  sleeping through, waking rested, understanding my sleep, snoring); what
  affects your sleep; sex; age range; consent (health data and
  analytics in one); Health; your sleep so far, or the usual bed and wake
  time; whether a watch or band is worn to bed; the tour's three beats
  (the night measured and heard, smart wake, the morning report and
  trends), each followed by what it lets the user do: the listening demo,
  tonight's alarm with its smart window, the first mix; the bedtime reminder; building the plan; the plan summary; sign-in; the paywall,
  last because the trial is required.
- Everyone goes through the whole onboarding once, installs that
  already have nights too (D1 B): a launch without the onboarding done
  starts at Welcome; their nights stay.
- A permission is asked in the step that uses it, with its reason:
  Health after consent, microphone in the listening demo,
  notifications when tonight's alarm is set (for its Stop on a locked
  phone) or else on the reminder step (refused at the alarm: Feature
  notes › Reminders). Explain,
  then ask: the step tells its story first and the ask appears when it
  ends; the microphone and alarms are explained by the tour beat before
  them. An ask the app works without has Not now under it, which moves
  on and asks nothing (Health, location, the reminder); the microphone
  and the alarm have none, as the night's recording and waking are what
  the app is for and the system's own prompt can still refuse (the
  owner asked for location's, 2026-12-09; the split is mine).
- The smart-wake beat and tonight's alarm are one scene: it tells how
  sleep comes in waves, plays a night where the set time falls in deep
  sleep and the window wakes Puff in light sleep, then asks for the
  window (Off or Night setup's lengths). The night act runs 8 s and the
  camera never stops between it and the show (the owner found the
  12 s start slow and the stop a break, 2026-12-09); the studio's
  drawing still plays the old night (Open › An agent can do now). Set alarm saves the wake
  target and the window as Night setup's default and asks for
  notifications; the alarm itself is set by Start each night, as
  without onboarding (D3 A).
- Built (slice 8): the wave keeps its shape and is laid against the
  user's wake, which sits in its deep valley; the ring is the wave's
  lightest moment in the window (06:38 for 30 minutes before 07:00,
  the window's start for 10 and 20). The films play the window in
  Settings when the step opens; Set alarm saves the targets, then the
  window into Settings' alarm settings (keeping the snooze), then asks
  for notifications unless they are allowed; a failed save stays on
  the step and says so. "iOS asks next." shows only when the system
  will ask. A refusal is kept by the notifications' own "asked" marker:
  asked and not allowed at the nudge step is refused at the alarm
  (R8 A), as onboarding asks nowhere before it.
- Built (slice 10): the nudge, Building your plan and the summary read
  the plan as saved (`GetSleepPlan`: the targets, Settings' window and
  the reminder's lead) and write none of it; unreadable parts are the
  defaults. The nudge's story tells the reminder's real time and bed.
  Allowed on the nudge, or back from Settings with notifications
  allowed (checked on every resume), the step moves on and Back leaves
  it out; Not now and Continue store nothing. With the window Off the
  summary has no "Smart from" line. The summary lists the reminder while notifications
  are allowed and it is not turned off, and plays `summaryOpens` as it
  opens. Its measured rows follow the watch answer (or a watch found in
  Health) and the microphone asked and not granted (PS1 A): movement
  and sounds from the phone; stages from the watch and sounds from the
  phone; the watch alone; or, with neither, "Nights you add in the
  Journal". The watch is "your Apple Watch" on iOS (answered, or found
  in Health) and "your watch" otherwise.
- With Health allowed and nights in it, the next step shows the averages
  (time asleep, usual bed and wake time), editable, in place of the time
  wheels; without them the wheels are asked. The bed wheel offers 20:00
  to 03:00 and the wake wheel 04:00 to 12:00 (D2b A). A watch found as
  the nights' source answers the watch question (the Health step
  below). With a watch, phone
  measurement is on by default: stages from the watch, sounds from the
  phone, Start sleep stays (D9 A); a refused microphone turns it off.
- The Health step has "Allow Apple Health" ("Allow Health Connect"
  on Android) and Not now: Allow runs `ConnectHealth` and waits for its import, as iOS
  never says whether reading was allowed, then `GetHealthAverages`
  reads the imported nights (health or merged) of the last 30 wake days
  that Insights counts. With fewer than Insights' three, refused, or
  failing, Your sleep so far shows the wheels under the no-history
  banner. Bed and wake are circular means (Insights' `clockRange`)
  rounded to the wheels' five minutes; a mean outside the wheels' times
  shows at the nearer end, and its sheet still says what Health gave.
  "In bed on average" is the gap between the bed and wake shown, the
  goal that is saved, so it follows an edit. A night with stages (light,
  deep or REM, which only a watch or band records) is a watch found;
  connecting again without one asks the Watch step again. The chip
  names the newest night's source. Resumed on Your sleep so far, the
  averages are read again.
- What affects your sleep (stress, snoring, late screens, irregular
  schedule, racing thoughts, temperature, partner, children, pet, noise,
  bathroom breaks, caffeine, alcohol) puts the picked tags first in Night
  setup and their factors first in Insights; a partner, child or pet lets
  the report say a sound may not be the user's.
- The opening, the measuring tour and smart wake are short films that
  advance by themselves; nothing in onboarding skips on a tap and no
  copy mentions skipping (the owner's call, 2026-12-08; the tour's
  small replay hides its "Tap to skip", the report's own replay keeps
  it). Welcome's opening plays each time Welcome shows; its buttons work
  once it ends. The night tour fills the screen under the bar, and its
  end moves straight on to the listening demo (the studio plays the
  three back to back).
- Welcome's opening (O19 B, studio › OpeningWave) is 4.9 s: in the
  dark a line becomes a sound wave, calms, warms and settles on the
  back hill's ridge as the dusk opens; five sparks leave its crests and
  stay as stars; then Puff, the wordmark, the subtitle and the buttons,
  ending on Welcome's usual frame. The ridge is read from the
  panorama's own hill (`panoramaRidge`) through the window the opening
  shows, so the line lands on the hill on any screen; the 390 × 844
  layout scales per axis. It has no haptics (H9 B); the music bed
  plays under it. The top bar's fade comes in as the dark lifts, never
  over the dark it starts on. It plays in full whatever the system's
  reduce-motion setting, as the other films do.
- The dusk panorama has one height per group, so it holds still within
  it and glides only between groups: 230 with Puff at 96 for the five
  questions, 150 with Puff at 72 for consent, Health and Your sleep so
  far. On a short screen a taller header gives up height, Puff shrinking
  with it, so 360 stay for the step under it: Sign in's 420 is 307 on a
  667-high iPhone SE, its title and line shown. The owner's onboarding
  findings and the steps after an account passed the simulator check on
  a 402 × 874 and a 375 × 667 iPhone (2026-12-09), the paywall
  scrolling its plans on the SE. Every step's content scrolls and its buttons stay pinned at the
  bottom, 16 above the bottom inset (`BottomActions`), as do the
  paywall's button, billed amount and links; an ask panel reaches the
  screen's bottom with its buttons in that place.
- Building your plan (P2 A, `GetPlanLines`, `planLines`) turns the
  person's own answers into the plan, one line at a time, every value
  computed from their data: wake and goal → the bed (wake − window −
  goal) and the lights out 15 minutes before it; the reasons and
  factors picked → "your report watches" them ("Understanding my
  sleep" is no concern; snoring picked twice is named once; three are
  named, the rest counted); the room's resting level → sounds noted
  above it + 15 dB, the margin forge_night_capture cuts a night's sounds
  at (`nightSoundsAbove`; the canvas drew +10 as an example); Health's
  nights with stages → their count, mean time asleep and what is left
  to the goal ("Apple Watch" on iOS, "Health Connect" on Android); the
  sunrise of the next wake at a place found by location → the smart
  window, or the wake with the window Off. Only the lines the person
  has show: no room line without a measured level or with the
  microphone refused, no watch line without staged nights, no sunrise
  line at the time zone's estimate or in polar day or night. A line
  arrives every 1.05 s from 0.4 s, works 0.8 s (its digits roll into
  place, its bar fills, an arc turns), then is ticked with a light tap
  (`PlanRow`): five lines take about 5.7 s. See my plan works once the
  last line is ticked, at once when nothing could be read.
- Sex (female, male, not said) and age (a wheel of 16 to 99, the
  terms' minimum age, or not said; kept as the birth year so it stays
  true) compare the user with people of the
  same sex and age band in Insights; they are kept in `profile` and never
  leave the user's own data.
- "Agree and continue" saves analytics consent through forge_account
  first (so `ConsentCubit` applies it and the user document exists), then
  `healthConsent` with its text's version (`healthConsentVersion`; raise
  it when the text changes) at the server time; the rules keep a stored
  one unchanged unless a new one is stamped. The profile is written only
  after it, whole; sex or age not said is left out of it. These
  `firestore.rules` are deployed to dev, to prod with the release.
- The consent step has no other way on: until the consent is recorded
  the flow stays on it, and a failed write says so and lets Agree be
  tried again. Back still returns to Age.
- The questions: reasons and factors may be left empty; Sex and Watch
  need a pick, "Prefer not to say" being one; Age's wheel offers 18 to
  99 and starts at 31. The device's answers keep "not said" and which
  watch was picked; the profile has only `sex` female or male and
  `wearable`. Continue on Your sleep so far saves the targets: the goal
  is wake − bed across midnight, held to 4–12 h, so the wheels'
  extremes give 4 h or 12 h rather than the gap. The profile is written
  once the watch is known (the Watch step, or Your sleep so far when
  Health found a watch), without holding the flow, as offline the write
  waits for the network; the consent write does hold it.
- A profile write is marked due on the device (`settings`, key
  `profilePending`, the uid) before it starts and unmarked once it
  succeeds, so one that fails or never ends (the app killed offline) is
  retried at launch once someone is signed in and at every return to the
  foreground, from the answers on the device, until it succeeds. A mark
  for another uid (a sign-in to another account) or answers that make no
  profile drop it. The mark is the device's: not backed up, cleared with
  the phone when the account is deleted.
- Chips tick through `OnboardingMoments` (First mix's theme chips when
  the picked theme changes); the wheels tick through `GnWheelColumn`'s
  own `SelectionTick` on the app's haptics, so the Haptics switch covers
  both. Choice rows (What brings you here, Sex, Watch) are silent, as
  the studio draws them.
- Answers set the targets and the default source, and are kept in
  `settings` and the user's `profile`. The sleep goal is the time between
  the usual bed and wake times, so it is not asked. Settings opens with
  a Sleep section (D10 A): Sleep goal on a duration wheel, Wake up by on
  a time wheel, and the computed bed (wake − smart window − goal)
  read-only; a Haptics section with one switch sits between Alarm and
  Notifications. Settings' goal wheel offers 4 to 12 hours, its wake
  wheel 04:00 to 12:00 (pulled back at the ends; `SaveSleepTargets`
  refuses anything else); each sheet saves with Save. The onboarding
  questions clamp the goal they compute from bed and wake into 4 to 12
  hours before saving it through `SaveSleepTargets`. Everything that
  shows or counts with the targets follows them at once: the Bed row,
  Tonight, Sleep mode, the bedtime reminder and Insights (sleep debt);
  a night's score reads them when it is saved.
- A refused permission degrades one thing and is said so: no microphone
  means no phone measurement, no notifications means the alarm
  rings only with the app open, without Stop on the locked phone.
- The flow resumes where it stopped. "I already have an account" on the
  first step leads to sign-in; once signed in, the remaining questions
  are skipped, the profile and targets come from the account, and the
  paywall follows (Restore for a subscriber), then Tonight (D8 A).
- Sign-in comes before the paywall and cannot be skipped: Apple on iOS,
  with email and "I already have an account" in small text.
- Sign in with Apple (iOS) and Continue with Google link the guest from
  the step itself, Google the only main button on Android (SI1 B); an
  Apple or Google ID that already has an account asks before signing in
  to it instead ("Use your existing account?", the app's wording, also
  on the email page). Email opens the app's email page (creating an
  account links the guest; "I already have an account" opens it in
  sign-in mode, with Apple and Google above the form, SI3 A). Whether a sign-in linked
  the guest is told by the uid: the same uid as the guest the flow began
  with, now in an account. A link writes the profile again under that
  uid (once, not on a retry); a sign-in to another account writes
  nothing to it, so its profile stays, and the device keeps its answers
  and targets until feature 16 restores the account's. A link from
  Welcome's "I already have an account" made a new account, which has
  answered nothing and agreed to no consent: the questions go on from
  Welcome, consent included, rather than skipping to the paywall (SI2 A,
  the owner's pick).
- The shell: onboarding has three stages kept on the device
  (`settings`, key `onboarding`, with its step and answers): its steps,
  the paywall, done. Sign-in ends the steps and moves to the paywall
  stage; only passing the paywall marks it done, so a relaunch between
  sign-in and the paywall returns to the paywall, which marks it done
  once the user is entitled (Feature notes › Paywall). The router waits on the splash
  until auth and the stage are known (an unreadable stage counts as the
  steps), opens a launch check-in first, then home once done, then
  Sleep mode for a night running at launch (installs with nights, D1 B),
  then the stage's own page; before done only that page, the check-in,
  that night's Sleep mode and the report open. A new user stays where
  they are until done, so a sign-in to another account does not restart
  it. Already in an account (not a guest), the sign-in buttons end the
  steps at once, which is also how a failed end is retried.
  The steps shown follow what is known: Watch is left out when Health
  found a watch, the bedtime nudge when notifications are allowed (read
  again after the alarm step), the location ask when location is
  allowed. The chapters are `ChapterBackdrop` with
  each step's panorama place, height and Puff size as the studio draws
  them. Each step is its own file under
  `lib/features/onboarding/presentation/steps/`, a stub until its slice
  builds it; haptics go through `OnboardingMoments`, which plays each
  moment as its `HapticMoment` on `Haptics` (`HapticOnboardingMoments`),
  so the Haptics switch covers them; building the plan plays a light
  tap as each line is ticked (`OnboardingMoment.planRow`, P2 A).
- Haptics carry the flow's moments, sparingly and in time with what is
  seen and heard: the films' key beats (the rings from the phone, Puff
  waking in light sleep), a soft tick when the listening demo's level
  crosses 60 dB (at most every 2 s; H4′ A), an orb landing in the
  sounds ring, wheel ticks, each line of the plan as it is ticked.
  Never on every tap; off with the system's haptics setting on Android,
  and with the app's own Haptics switch in Settings (Apple's HIG asks for
  one; Core Haptics is not documented to follow System Haptics).
  Picked in `design/decisions.md` (Onboarding haptics). Custom patterns
  play through `forge_haptics`, a thin forge package over haptic_kit
  that plays the moments an app names (the owner's call); it is checked
  on both platforms first: the system haptics setting, timing, and the
  fallback on a budget Android phone. Recording silences haptics unless
  the audio session allows them (`allowHapticsAndSystemSoundsDuringRecording`
  defaults to false; the app sets it true), and Apple's HIG warns that
  vibrations can disturb the microphone; the level readout holds for about 300 ms after each tick
  so the tick's own vibration is not read as sound.
  On an Android phone without amplitude control a continuous pattern
  plays as one tap at its start (a `forge_haptics` fallback), not a
  flat buzz. The onboarding's mute button silences the music only.
- The haptic map is coded as `HapticMoment`s
  (`lib/features/haptics/domain/haptic_moments.dart`), each played by
  `Haptics` as `design/canvas/onboarding.html` (Desenler) draws it; a
  step binds one with `haptics.play(...)`. Ready-made taps: selection
  for wheel rows, chips, the mood slider's stops and the listening
  demo's soft tick (H4′ A, timed by `LoudTickGate`); light for the
  tour's rings and landing sounds, each ask sliding up and each plan
  line ticked. The Haptics
  switch is the `haptics` row of `settings`, on until switched off and
  when unreadable; `HapticsSwitchFollower` turns the player on and off
  with it, read once before the app shows, so it silences the wheels and
  the mood slider too. Widgets
  reach `Haptics` through `HapticsScope` above the app.
- The whole flow is an animated scene with a calm music bed that starts
  on its own, plays even with the silent switch on (D6 B, the owner's
  call against Apple's HIG), and has a mute button on every step. It
  fades out as the listening demo's microphone opens and back when the
  step ends (D5 A). The bed is the saved mix, Night garden until one is
  saved (D7 C).
- The bed is `MusicBedCubit` (`lib/features/music_bed`), one for the
  whole flow: `start`, `fadeOut` and `fadeIn` around the listening demo
  (await `fadeOut` before the microphone opens), `setMuted`, `stop`.
  Its plays and stops run one after another, so a stop never overtakes
  a play still starting. It plays through `forge_soundscape` (fade in
  2 s, out 1 s) with an iOS `playback` session given up on every stop
  and set back to `soloAmbient`, so other apps' audio resumes and the
  listening demo restores no playback session. It is silent while
  muted and in the background; while a night records it neither plays
  nor touches the session. The mute lasts for the flow, not across
  launches. The onboarding page starts the bed as it opens, on whichever
  step the flow resumes, and the bed stops as the page goes when the
  steps end for the paywall (a sign-in pushed over the flow keeps it);
  the onboarding's paywall starts the bed again with its music button
  (the owner's call, 2026-12-07), keeping the mute the flow left.
  The music button's bars move while the bed
  is heard (not during the listening demo); muted, they go and the
  button dims. Every step shows the bars beside the button, as the
  studio's IconButton defines it, though the tour frames draw the
  speaker alone (the owner's call, 2026-12-07). `PlayMusicBed` plays
  the saved mix with no timer through the Sounds tab's one
  `SoundscapePlayer`.
- The flow starts once the main theme is on the device (DL1 A, DL2 B,
  `MainSoundsGate`): already there, nothing shows; else the opening
  holds on its first frame while its flat line fills with the bytes
  landed, "Gathering the night's sounds" under it after 2 s, and the
  opening plays with the bed once it lands. A failure dims the line and
  shows a StatusView with no art and Try again: "Sounds need a
  connection" when the connection failed, "The sounds could not load"
  when Storage answered without them (no catalog, refused). It also
  tries again by itself every 30 s while it shows and when the device
  moves from no network to one (from what it had at the start). The bed starts
  only then. A guest is signed in before the onboarding (the router
  keeps the splash until then), so the gate's reads pass `storage.rules`.
- A listening step asks for the microphone in context, then (L5 A, the
  owner's pick over D4) shows "Let's listen to your room" over the ring
  of O14 A: Puff, the pulses and the four sounds a night tells apart on
  the ring (Snoring above, Cough right, Talking below, Noise left), each
  lit while it is heard; under it the live level alone ("52 dB", 46 pt)
  and the card "Your room rests at 31 dB", the room's resting level,
  also drawn as a green dashed ring around Puff. No line names the
  sound: the lit kind tells it. The decibels are the microphone's level
  as an approximate dB, not a calibrated measurement. Refused, the line
  says so, the kinds stay dark and the level is a dash.
- The listening demo (`ListeningStepCubit`, `ListeningRing`): dB is the
  microphone's dBFS + 94 (`roomDbOffset`), never below 0, an estimate
  chosen so the nights' default noise floor (-60 dBFS) reads as a quiet
  bedroom's 34 dB and speech nearby as about 60. The readout follows
  `NightCapture.listen()`, about three times a second. The room's
  resting level is the lowest tenth of the readings shown (as the
  nights' noise floor counts it), live once there is a reading. A kind
  stays lit 2 s after it was last heard. Noise lights at a reading
  `nightSoundsAbove` (15 dB) over the resting level, as a night notes a
  sound, on both platforms. On iOS (LC) Snoring, Cough and Talking
  light whenever `listen()`'s moment names them (the morning pass's
  classifier, at its 0.6 threshold), the readout held after a tick
  included; Android has no live classifier until the app's own model
  (feature 21), so only Noise lights there.
  Continue is always there, pinned under the scrolling content
  (`StepLayout`): it closes the microphone and keeps the resting level
  in the answers (`roomRestDb`) for Building your plan. The step awaits `MusicBedCubit.fadeOut` (the flow's, read from
  the widget tree; none, no hand-off) before `listen()`, and fades the
  bed in once the listening's cancel has completed: done, refused,
  failed or the step left. The microphone also closes in the
  background and opens again on return; refused, a return with the
  microphone allowed in Settings listens at once. Allow microphone goes
  through `AllowMicrophone`, so once the system no longer asks it opens
  the app's settings; the step therefore opens on the refusal when the
  system no longer asks (`MicrophoneBlocked`: on Android not after a
  first refusal), on a resumed onboarding or after Back. A failure other than a refusal (`alreadyRunning`,
  `audioUnavailable`, a failed ask) keeps the ask with an error
  snackbar (Try again) and a Continue under it; the studio draws no
  such state. On Android the ask is `forge_night_capture`'s
  `requestMicrophone()` (`RECORD_AUDIO`), as on iOS.
- Phone measurement (D9 A) is not stored: it is on when a watch is worn
  and the microphone is not refused (`MicrophoneRefused`), derived where
  Tracked night needs it (`GetMeasurement`, read by Tonight), so a refusal in the listening demo or later
  turns it off and allowing the microphone turns it back on.
- A sounds step lets the person build a mix by touching layers in the
  scene; the same interaction is the Sounds tab's main page.
- The music bed is the main theme (Night garden). On the sounds step it is the
  picked theme and its layers are already in the ring, so the user sees
  what has been playing; the same theme chips as the Sounds tab switch
  it, a change is heard at once, plays on for the rest of onboarding and
  is saved as the first mix.

### Paywall

- The paywall is the app's own screen over `forge_purchases`' cubits:
  yearly with the trial and monthly, the price, the trial's length and
  what renews, restore, terms and privacy (App Review 3.1.2).
- Its main button reads "Try for" the store's zero price in the user's
  currency, and an animation shows that the trial can be cancelled any
  time before it ends with nothing charged; the price after the trial
  stays plainly visible beside it. However small, the billed amount
  stays the most prominent price on the page, above the zero and the
  monthly equivalent (Apple's auto-renewable subscriptions guidance under
  App Review 3.1.2(c)). The trial's length and the price after it show
  too.
- The paywall has no close button and no discount offer; its one
  offer is the win-back offer for a lapsed subscriber (feature 31).
- Two paywalls are A/B tested: a trial timeline and a shield over the
  price. RevenueCat Experiments splits users, each variant an Offering
  whose metadata names its paywall, and counts trials and revenue per
  variant without analytics consent.
- Where the timeline's sentence wraps, each line has its own stroke, as
  wide as the line, lines spaced to leave it room. The shield's two
  lines stay one line each, scaled down to stay inside the shield where
  it narrows.
- Without an entitlement the app opens onboarding, sign-in and the
  paywall, nothing else. Data on the device stays and is back with the
  entitlement. A system alarm already set still rings.
- The entitlement follows the Firebase uid. A guest keeps the uid when
  linking. A reinstall is a new guest (RI A): Restore moves the
  subscription. iOS keeps Firebase's session in the Keychain across an
  uninstall, so the first launch after an install signs out a session
  it finds (`AuthModule(signOutAfterReinstall: true)`). Checked on the
  simulator (2026-12-09, a test email account on `goodnight-dev`): a
  guest links email and keeps its uid; after deleting the app the
  reinstall is a new guest on Welcome, and Welcome's I already have an
  account → Use your existing account skips the questions to the
  paywall (the fake store asks for the trial again) and the Journal
  shows the account's night.
- Until the store products exist the fake backend stands in. Deleting an
  account says billing continues through the store until the subscription
  is cancelled there, and offers the store's subscription management
  first (Apple's account-deletion guidance, P3 A).
- Built (`lib/features/subscription`): the Offering's metadata key
  `paywall` names the variant, `timeline` (A) or `shield` (C); none or
  an unknown one is the timeline. The first time the plans show, the
  paywall records a RevenueCat custom paywall impression, so an
  Experiment counts its views. Yearly comes first and picked whatever
  the store's order. The entitlement is `premium`. RevenueCat runs when
  `--dart-define=REVENUECAT_IOS_KEY` / `REVENUECAT_ANDROID_KEY` is given;
  otherwise debug and profile builds use the fake, kept on the device
  across launches (an uninstall clears it), and release builds have no
  store, so nobody is entitled. Settings' Fake store (debug) picks the
  variant, makes store calls fail or pend, turns off renewal and ends
  the subscription.
- The words follow the selected plan's offer: with a trial, "Try
  GoodNight free", "Try for" the zero price and the trial's days counted
  from today (the charge on day N, the reminder on day N − 1, none for
  a one-day trial); without one, "Get GoodNight" and Subscribe. A user
  whose trial is used gets no trial from the store, so nothing names one.
  A win-back offer (feature 31) is read as the plan's free time in place
  of a trial, its days as dates (Feature notes › RevenueCat, offers and
  App Check).
- In onboarding the paywall is the last step ("Last step", the music
  bed) and marks onboarding done as soon as the user is entitled: a
  trial, a restore, or an account already subscribed (D8 A). Once done,
  a user the store says is not entitled is back at the paywall as in
  that stage, without "Last step" or music; Sleep mode stays open for a
  night under way, and the launch check-in and the report open as
  before. An entitlement the store has not answered for blocks nothing,
  so a lapsed user may see Tonight for a moment at launch.
- The trial reminder (P1 A): a local notification on its own Android
  channel, a day before a trial (or a win-back offer's free month,
  feature 31) that will renew ends, set from the
  entitlement whenever it changes and taken away once the trial will not
  renew, converted or ended; signing out takes it away too, as the
  reminder follows the signed-in user. A reminder already due stays.
  Its copy is `content/notifications.txt`'s. With notifications refused
  (or never asked), the paywall's reminder line reads "Check the date in
  Settings" instead of promising it.
- Settings › Subscription (P2 A), after Account, while the user is
  entitled: the plan by name with its status (trial until, renews or
  ends, with the price when the store's plans name it), a line while the
  store cannot charge, and Manage subscription, which opens the
  platform's subscriptions page. RevenueCat's Customer Center is off
  (`PurchasesModule`'s `customerCenter` at its default, false) until it
  is set up in RevenueCat; feature 31 turns it on for its cancel path.
- Before the delete-account page, a subscriber whose plan renews gets a
  dialog (P3 A): Manage subscription opens the store's management and
  stays in Settings, Continue to delete goes on.
- Terms and Privacy open the hosted pages in the browser (`LegalPage`),
  as do Settings' Privacy policy, the consent step's policy button and
  the email sign-in's terms line.

### Account and backup

- Backup has no switch: every night and kept clip goes to the server
  while the account exists (Decisions, the cloud entry).
- `SyncBackup` runs once for each user that signs in, the launch's
  included, reading the cloud first, and 2 s after the device's nights or
  synced settings change, then only sending. A night goes whichever way
  is later by `updatedAt`, to the millisecond, a tombstone included; a
  cloud tombstone later than a live night deletes it with its sounds,
  and the device's own, newer tombstone goes back once. What was last
  sent or taken is kept per user in `cloud_copies`, so only changes go;
  a cloud night older than the device's is sent again.
- Settings: the user's choices (Data model, `settings`) sync; permission
  refusals, Health's connection, onboarding's progress and answers,
  tonight's tags and the sun's place stay on the device. A group the
  cloud changed is taken unless the device changed it too. The first run
  for a user the device has not backed up before (a sign-in to another
  account, a new install, a new guest after signing out) takes the
  account's settings over the device's, as the "Use your existing
  account?" dialog says, sends every night the cloud does not hold later,
  and sends the kept clips again (the clips' backup of the user before
  is forgotten, left to guest cleanup). The account's profile
  (`users/{uid}.profile`) gives onboarding's answers then, the progress
  kept, so an account signed in from Welcome has its answers with its
  targets. Onboarding saves its own answers at the paywall stage right
  after the sign-in; the run, reading the cloud first, comes later.
- Nothing is sent, nights or settings, before the user agreed to the
  health data consent (`users/{uid}.healthConsent`): a guest still in
  onboarding's first steps only reads the cloud. Once the consent is
  read, it is not read again for that user; the next change sends all
  the device holds.
- A cloud night on a day the device has none, or only a tombstone, is
  restored (`restored`, device only): its report shows the summary's
  counts and "Listen to the night" for its kept clips, without the lane
  (S5r), and, above them, a lane of only the shaded bands of its sounds
  played with their line, or the played-all-night line (RS A, owner,
  2026-12-08). Its kept clips download from Storage, with their events, only
  when the day holds no sound events; a failed download is not retried.
  A cloud night later than the device's live one replaces its summary
  only: the device's events and flags stay.
- Two phones measuring the same day under one account share the
  sounds' ids in the backup (by day and `e000` up); the later night wins
  and the clips may mix. Not handled in v1.
- Deleting an account holds the backup (`BackupHold`) and waits for a
  run under way, so nothing reaches the server after the function
  deleted it; the clips' backup sends nothing for a held user either.
  Once the server deleted it, the phone is cleared too (Studio › AD4 A):
  every table and the night logs and clips, so nothing goes to the next
  guest. Account deleted then shows, over every other page and again
  after a relaunch, until Start again leads to Welcome (a `settings` row,
  `accountDeleted`, written in the same transaction). The rows noting the
  system's microphone and location prompts stay, as the prompts will not
  show again. A night recording at that moment is not stopped.
- `DeleteAllNights` deletes every night through `DeleteNightAndSounds`:
  tombstones reach the backup, the clips' backup goes, the account and
  settings stay.
- Guest cleanup and account deletion delete the user's cloud nights and
  clips (Cloud Storage included) and their nights in the training store;
  the device keeps its own after guest cleanup.
- Export my nights (Studio › AD1 C) shares `goodnight-export.zip`:
  `nights.csv`, one row per live night, bedtime and wake on the night's
  own clock, unscored nights without a score; and `nights.json`, each
  night as the backup keeps it, times in UTC with their offsets, plus its
  vitals. No clips. A failure shows a snackbar.
- Delete all nights (Studio › AD2 A) asks once and ends on an "All nights
  deleted" snackbar; a failure shows one too.
- The signed-in Account card names the sign-in method and when the last
  backup run that sent all it had to ended ("Backed up · 2 min ago",
  "Not backed up yet" before the first), kept in `cloud_copies` per
  user, so another account starts without one. A run before the consent
  or one that failed does not count.
- Security rules are tested in the emulator in CI (`rules_test`), as in
  the forge's other apps.
- The account screens (AD3 A) were approved by the owner as drawn on
  2026-12-08 and are built on the forge packages' cubits: the Keep your
  nights sheet (`AuthFormCubit`; an ID with an account asks "Use your
  existing account?"), the email page (`EmailAuthPage`: create an account,
  or sign in with Apple (iOS and macOS), Google or email, the owner's SI3
  A of 2026-12-08; Forgot password?, and Check your email while the address is
  not verified, on `EmailVerificationCubit`), Help and feedback
  (`FeedbackCubit`) and Delete account (`DeleteAccountCubit`).
- Creating an account with email shows Check your email on the same page
  until the link is opened; only then does the flow move on (onboarding
  to the paywall, Settings back). Use another email opens a sheet for the
  new address (the forge's, not drawn); Sign out instead starts a new
  guest. Leaving the page leaves the account linked and unverified.
- Delete account: an account with Apple confirms, then signs in with
  Apple again (its sign-in is revoked first); one whose sign-in is too
  old signs in again in a sheet (password, Apple or Google). While a
  deletion runs (forge_account's `DeletionUnderway`) the router keeps the
  page, so the phone is cleared under it and a deletion that left only
  the sign-in offers Try again there; once done, Account deleted.

### Reminders

The bedtime reminder, picked in `design/canvas/reminders.html` and drawn
in the studio (Settings, Bedtime reminder · lock screen, onboarding's
Bedtime nudge and Plan summary). Its copy is in
`content/notifications.txt`.

- One local notification each evening, a lead time before the target
  bed time: 15, 30, 45 or 60 minutes, 30 by default. Target bed = wake
  target − smart window − sleep goal (the goal counts to the window's
  start, Feature notes › Alarm); with the window Off, wake − goal. Wake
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
  (Feature notes › Alarm) and nothing on it sets the bed time or the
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

### Android

- Feature 18 is the Kotlin half of capture, in `forge_night_capture`
  since forge v0.103.0. It is checked on the emulator first, then for a
  whole night on the test phone. Before the phone exists, every other
  feature is checked on the emulator.
- Health Connect is read through `forge_health`; test data is written into
  the emulator's Health Connect by hand.
- Play asks for declarations for health data (the Health apps
  declaration and the Health Connect types), the microphone foreground
  service (with a video), exact alarms, full-screen intents, and a review
  account that passes the paywall.

### Admin panel

Feature 23, added 2026-12-10 at the owner's ask, like GetWorkout's panel.
The owner's picks (2026-12-10): pages Users, Support inbox, Sounds and
model, Dashboard; hosting as GetWorkout's; replies from a support Gmail
of GoodNight's own; Sounds and model shows and can only go back to
Apple's model. The rest are build calls.

- A Flutter web build of this repo, `lib/main_admin.dart`, on
  `forge_admin`: English only, plain literals, its own composition root
  (`lib/admin/admin_bootstrap.dart`) sharing no registrations with the
  app. Release builds use prod, debug and profile dev, as the app does.
  Only a user with the `admin` custom claim gets past sign-in (email and
  password); the claim is granted with the forge's `tools/set_admin.sh`.
  A banner names the project, in the error colours on prod.
- Hosting: target `admin`, `build/web`, every path to `index.html`. Dev
  serves it on its default site (`goodnight-dev.web.app`); prod on a
  site of its own, `goodnight-admin.web.app`, so prod's default site
  stays for the legal pages. `tools/deploy_admin.sh <dev|prod>` builds and
  deploys (dev in profile mode, prod in release).
- Menu, in groups: Dashboard (the landing page); People: Users, Support
  inbox, Announcements (feature 27); Sounds: Sounds and model.
- Users: `forge_admin`'s section on `forge_functions`' admin callables
  without RevenueCat: the latest sign-ups with Load more, email or uid
  search, a user's page with their activity, admin grant and revoke, and
  deletion (the same deletion as `deleteAccount`, training store
  included). Feature 29 adds the Premium column, a user's Premium
  grant (1 week, 1 month, 1 year or Lifetime, forge_admin's) and revoke,
  and Sync from RevenueCat, through `adminGrantPremium`,
  `adminRevokePremium` and `adminSyncPremium`.
  The activity column is the last night kept; the facts are the nights
  kept and the last night's source, read from `users/{uid}/nights`.
- Support inbox: `forge_admin`'s, over `users/{uid}/feedback`. Replies go
  through `sendSupportReply` from the support Gmail with its app password
  as the Functions secret `SUPPORT_GMAIL_APP_PASSWORD` in both projects
  (in the Keychain as `GOODNIGHT_SUPPORT_GMAIL_APP_PASSWORD`).
- Sounds and model (the app's own page, `lib/admin/sounds/`): Remote
  Config's `sound_model` (its default and each conditional value with
  the model's id, path and short SHA-256, and the template version), the
  models in Storage's `models/` (size, updated, the live one marked),
  the label answers (per model and asked kind: asked, answered the same
  kind, another kind or noise, and the share confirmed, over all users;
  events without a model are "Not recorded"), and the published
  catalog: its version, themes with their layers and levels and
  inactive layers, and layers with their kind. The published
  `sounds/catalog.json` has no batch and no alarm tones (those are in
  `content/sounds.json` and the app's assets), so the page shows
  neither. Its one write is "Go back to Apple's model", which empties
  `sound_model` in every value after a confirm naming the live id(s),
  onto the template version the page loaded (a template changed since
  is refused, and the page offers Reload); with every value already
  empty the button is off. Like a rollback in the console it leaves the
  training bucket's `live/` (Feature notes › Training store). A new
  release stays `tools/ship_sound_model.sh`'s. All of it through two
  admin-only callables of the app's own (`functions/src/sounds/`),
  `soundsOverview` and `soundModelReset`; the answers are counted
  server-side over the `sounds` collection group (a single-field
  collection-group index on `label`), so no rule lets a browser read
  other users' events.
- Dashboard: `forge_admin`'s on `forge_functions`' dashboard functions
  (`dashboardConfig`), the landing page. With feature 29 it has
  RevenueCat: prod takes RevenueCat's overview and counts production
  events, dev counts sandbox and production events but takes no
  overview (one RevenueCat project serves both), and `dashboardBilling`
  feeds the refunds and billing issues card. Its paywall test card
  counts `paywall_view` and `paywall_purchase` by their `paywall`
  parameter (`timeline` or `shield`, the Offering metadata's variant)
  and purchases by `plan`; forge_admin's card still says the arm comes
  from Remote Config and the winner from Firebase A/B Testing, while
  GoodNight's comes from the Offering and RevenueCat Experiments reads
  the winner. The nightly refresh runs at 06:00 UTC, after the
  Analytics export. Reads the Google Analytics and Crashlytics
  BigQuery exports of both projects (linked 2026-12-10: daily, EU, no
  advertising identifiers, 14 months' expiration as the privacy policy
  says). Its funnel: Onboarding complete (`onboarding_complete`), First
  night (`first_night`, the first night kept with phone measurement or
  from Health), Paywall seen (`paywall_view`); the app logs these through
  `Telemetry`. Its own numbers, from `night_kept` (parameter `source`:
  `phone`, `health`, `merged` or `manual`): a night is a user's day
  (`user_pseudo_id`, `event_date`) with the event, counted once, its
  source that of the day's last event, since the event fires again when
  a day's source changes. Tiles: nights kept per active user, and
  nights with Health data (`health` or `merged`) as a share of nights;
  a Nights section adds the nights kept and each source's count and
  share.
- The app's Dashboard events, each through a feature's events interface
  over `Telemetry`, so they follow the analytics consent:
  `onboarding_complete` when the paywall stage first marks onboarding
  done; `paywall_view` once per paywall shown, `context` `onboarding`
  or `ended`, with `paywall` the variant once the plans show (a first
  load that fails logs it without, and the plans showing after it log
  it again with); `paywall_purchase` with `paywall` and `plan`
  (`yearly` or `monthly`) when a purchase makes the user entitled; `night_kept` when a write stores a night with
  a source its day did not hold (a new night, a manual night replaced,
  a merge, so `source` can also be `merged`), never on an edit, a
  re-import, a backup restore or a check-in; `first_night` with the
  first of those not manual, once per install (the `firstNight`
  setting).
- Rules: admins read `dashboard`; `feedback` as `forge_support`'s inbox
  needs (an admin reads every thread and updates its status); nothing
  else of a user's opens to the claim.
- Built in three slices, each its own PR: (1) the panel, Users, Support
  inbox, hosting and rules; (2) Sounds and model; (3) the app's events,
  the exports and the Dashboard.
- Feature 29 (owner, 2026-12-11) adds GetWorkout's Announcements (feature
  27), App settings (Remote Config), Premium grant and revoke with the
  Premium column on Users, and the Dashboard's revenue and paywall-test
  card, on RevenueCat (feature 30). Two additions are built in the forge
  for both apps: Sync from RevenueCat on a user's page and a refunds and
  billing-issues card on the Dashboard.
- App settings is built (`lib/admin/app_settings_keys.dart`, group App):
  the gate's six keys only, as `appSettingsConfig` in
  `functions/src/config.ts`, kept in step by `admin_wiring_test` and
  `config.test.ts`; `sound_model` stays on Sounds and model. Through
  forge_functions' `appSettingsGet`, `appSettingsPublish` and
  `appSettingsHistory`.

### Languages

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

### Review prompt

The owner's picks (2026-12-11), feature 25, on `forge_review` as
GetWorkout's:

- The app's own question comes first: yes opens the store's prompt,
  which decides itself whether to show; no opens the feedback form with
  source `rating`.
- Moments: each kept tracked night's morning report, after its replay,
  counts once per night; each local day the app is opened counts once.
- The first ask is the first moment that can ask once 3 nights were
  kept or the app was opened on 3 days. Later asks come only at a report
  whose score is the best of the last 30 nights, 30 days or more after
  the last ask. Never twice in one app version.
- Never during a night, a ringing alarm, check-in or onboarding, and
  never over the paywall.
- Built (`lib/features/review`, `AppReviewModule.rules`): forge_review's
  cubit and history on the device; the app's own Dialog (studio ›
  Night report · review prompt), its ✕ and a tap outside close it
  unanswered. A night's moment is its report's replay ending or being
  skipped, for a kept phone or merged night, id its day; its highlight
  is a score at least as high as every scored night among the last 30
  up to it (a tie counts), and a night without a score counts but is
  never one. An opened day counts at Tonight's launch and on each
  return to the app while Tonight is mounted. It asks only when the
  page's route is on top (no dialog, sheet, page or paywall over it),
  Tonight's tab is in front, the gate shows nothing and, for a report,
  onboarding is done; an ask that finds the page covered is spent
  unseen, as forge_review records it at once. Not really, then Write
  to us, opens Help and feedback at `/feedback` with source `rating`.
  The event `review_prompt` is logged when the dialog shows.

### App gate

The owner's picks (2026-12-11), feature 26, on `forge_app_gate`:

- Maintenance, required update and recommended update come from Remote
  Config and are drawn in the app's own components (studio first).
- The gate is held back while a tracked night runs, the alarm rings or
  Morning check-in is open, and applies as soon as they end.
- Built (`lib/features/gate`, forge_app_gate): its Remote Config keys
  (`min_version_ios`, `min_version_android`, `recommended_version_ios`,
  `recommended_version_android`, `maintenance`, `maintenance_message`)
  in the app's `remoteConfigDefaults`, checked before the first frame
  from what the last launch fetched, then fetched at start, on resume
  (at most every 5 minutes) and on Try again. The pages are StatusViews
  (update required: Puff idle; maintenance: Puff concerned, the
  server's text or the app's own line), the offer a BottomSheet over
  the app. The hold follows the router's open pages (`GateHold`):
  Sleep mode, which covers the night, its ringing alarm and the
  check-in after it, Morning check-in's own page, and the splash, so a
  night running at launch never sees a page flash first. While a page
  is up the lapsed user's paywall waits (`gateRedirect`'s `gateClosed`).
  Update opens the Play page by package name and, on iOS, the App Store
  page by the app's Apple id (`GateModule`).

### Push and announcements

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

### RevenueCat, offers and App Check

The owner's picks (2026-12-11), features 30 to 32:

- RevenueCat is connected now: the project, the entitlement `premium`,
  the offerings and the keys; the store products in the App Store
  Connect app. `revenueCatWebhook` writes `entitlements/{uid}`
  and `revenueEvents`; nothing in the app gates on them (Feature notes ›
  Paywall).
- Offers: the win-back offer for lapsed subscribers on the paywall (iOS
  18 and later) and a promotional one month free on the cancel path
  through Customer Center. No offer for leaving the paywall.
- The win-back offer is on the yearly plan only (owner, 2026-12-11);
  monthly shows as before. Its words are GetWorkout's (studio ›
  Paywall · win-back, W1 A and W2 A): the plan's chip "Welcome back ·
  1 month free", "Start free month", and paywall A's three timeline
  steps with dates. The trial reminder also covers the offer's free
  month: a day before it ends (Feature notes › Paywall).
- App Check on both projects, monitoring only; each product is enforced
  after release once nearly every request is verified. Play Integrity
  comes with the first Play upload.

Features 29 to 31 as built (2026-12-11), on the fake store until the
store products exist (Open › An agent can do now):

- Server: `revenueCatWebhook`, `adminGrantPremium`,
  `adminRevokePremium`, `adminSyncPremium` and `dashboardBilling` are
  exported, configured as GetWorkout's in `functions/src/config.ts`
  (entitlement `premium`);
  `firestore.rules` lets the owner read `entitlements/{uid}` and nobody
  write it, and keeps `revenueEvents` and `dashboardRevenue` closed.
- The paywall's win-back offer (W1 A, W2 A): the store gives a lapsed
  subscriber the offer in place of a trial (`Plan.winBack`, iOS 18 and
  later). `GetPaywallOffering` keeps only the yearly plan's free one;
  another plan's, or a discount, is left out and the plan is bought at
  its price. The title stays "Try GoodNight free"; the chip reads
  "Welcome back · 1 month free", the button "Start free month", the
  terms "1 month free, then $39.99/year. Renews yearly until
  cancelled."; paywall A's steps and paywall C's shield name the
  reminder and the charge by date ("11 Jan", "12 Jan"), where a trial
  names day numbers. Monthly reads as before, its "no trial" and the
  note pointing at Yearly's free month included. The fake's yearly plan
  has the free month: Settings › Fake store's end of the subscription
  shows it.
- The trial reminder covers the free month without code of its own: the
  entitlement is in its trial period during it, as the fake has it
  (tested); with RevenueCat this rests on its period type `trial` for a
  free win-back offer, not checked. Its copy still says "Your free trial
  ends tomorrow".
- Customer Center stays off (`customerCenter` false) until it is set up
  with the cancel path's offer (Open › An agent can do now, features 29
  to 31).

Feature 32 as set up (2026-12-11), as GetWorkout has it:

- forge_firebase's `initFirebase` activates App Check: App Attest on iOS
  and Play Integrity on Android in profile and release builds, the debug
  provider in debug builds (the simulator and emulator included). The
  Runner's entitlement `com.apple.developer.devicecheck.appattest-environment`
  is `$(APP_ATTEST_ENVIRONMENT)`: `development` for Debug and Profile,
  `production` for Release. The iOS target is 26.0, so the DeviceCheck
  fallback never runs and needs no key.
- On `goodnight-dev` and `goodnight-prod`: the App Check API is on, the
  iOS app `com.goodnightsleep.app` has team `A8J42TV74R` and App Attest
  registered (token 1 hour). No Play Integrity yet, so an Android profile
  or release build's requests count as unverified; nothing is enforced
  on any product.
- The admin panel (`lib/main_admin.dart`) does not activate App Check:
  its requests count as unverified too.
- Enforced later, per product (App Check API `services/<service>`,
  `enforcementMode: ENFORCED`), and per callable (`enforceAppCheck:
  true`): Storage and `deleteAccount`, the callables the app calls, once
  metrics show nearly every request verified. Firestore and the admin
  callables (`admin*`, `dashboard*`, `sendSupportReply`,
  `soundsOverview`, `soundModelReset`) wait until the admin web build
  gets a reCAPTCHA Enterprise provider.
- A debug build prints its debug token in the native log on first
  launch; it is added on dev under App Check › Apps › Manage debug
  tokens, one per install.

### Live Activity

The owner's picks (2026-12-11), feature 33, iOS only for now, on
`forge_live_activity`; drawn in the studio first:

- Static content, dark: the alarm time and the smart window. After the
  alarm time it reads Good morning; it ends when the night ends.
- Only a night with the alarm on has one (owner, 2026-12-11): a night
  without an alarm shows no Live Activity.
- A snooze countdown where it fits; Snooze and Stop while the alarm
  rings. A tap opens Sleep mode. While it rings, the Live Activity and
  the time-sensitive notification (Feature notes › Alarm) both carry
  Snooze and Stop (owner, 2026-12-11).
- Dynamic Island, compact: the moon and the alarm time.
- Looks: studio › NightLiveActivity and Night · Live Activity (L1 A,
  `design/decisions.md`).

Built (`lib/features/night_activity/`, the `NightActivity` widget
extension in `ios/NightActivity/`, bundle id
`com.goodnightsleep.app.NightActivity`, iOS 26 as the app):

- Sleep mode keeps it (`NightLockScreenCubit`, following `SleepCubit`):
  shown from the first alarm status of a night with the alarm on,
  updated as the alarm is scheduled, rings, is snoozed and rings again,
  removed when the night ends (check-in opens) or is discarded; a night
  without an alarm, or one whose alarm stopped, shows none. At launch
  one left from a night that no longer runs (the app was ended in it)
  is removed (`NightActivityModule`). Each return to the front shows it
  again, unchanged content too, so one swiped away or ended by iOS comes
  back; a failed call is logged once and not retried until then.
- What it shows: the night ("Wake up by 07:00", "Smart from 06:30",
  without the second line when the window is off); snoozed ("Snoozed",
  "Rings again at", the countdown); ringing ("Good morning", "Wake up by
  07:00 · rang at 06:38", Snooze and Stop, or Stop alone once Sleep
  mode offers no snooze: the snooze limit or the night's 14 hours). The
  stale date is the alarm time for the night and the snooze's end for a
  snooze: past it, with the app unable to update it, it draws Good
  morning with the sun and "Tap to end your night". The Dynamic Island's
  compact view is the moon and the alarm time (the countdown in amber
  while snoozed, the alarm and its time in amber while ringing); minimal
  is the moon; expanded is the lock screen's card. Countdowns are the
  system's (`Text(timerInterval:)`), never updates.
- Every word is the app's (`night_activity.arb`), written in its
  language with its formatters as it is shown and passed in the JSON;
  the extension holds none. The intents' own titles ("Snooze alarm",
  "Stop alarm"), which iOS does not show on the buttons, are English.
  The extension draws in SF Rounded, not Nunito: the app's Nunito files
  share one PostScript name.
- Snooze and Stop are `LiveActivityIntent`s compiled into both targets;
  they run in the app's process. Snooze runs without opening the app;
  Stop opens it (`openAppWhenRun`, unlocking), as the notification's
  Stop does. The Runner shows the press at once (snoozed with its
  countdown, or Good morning without buttons after Stop); the app then
  applies it through Sleep mode's own Snooze and stop, so it does what
  the notification's does: Stop ends the night into Morning check-in.
  A press counts only on the ring it was made on: the alarm rings now
  and this ring began before the press (a ring after a snooze begins at
  the snooze's end); Snooze also only while Sleep mode offers it.
  Presses older than a minute are dropped (`IosNightLockScreen.pressMaxAge`):
  the app runs while the alarm rings, so an older one was kept from an
  app that had ended. A dropped press shows the true state again. The
  time-sensitive notification keeps its own Snooze and Stop.
- A tap opens the app, which during a night is on Sleep mode
  (`goodnight://night`, the `goodnight` scheme in `CFBundleURLTypes`
  beside Google sign-in's, taken by forge_live_activity). Flutter deep
  linking is off (`FlutterDeepLinkingEnabled` false), which changes
  nothing for Google sign-in: plugins get a URL before Flutter's deep
  linking, and the flag only stops a URL no plugin took from reaching
  the router; Google sign-in's plugin takes its own through its scene
  delegate.
- iOS's limits, which the package does not lift: an activity lives 8
  hours (then up to 4 more on the lock screen, ended); none is started
  from the background, so past 8 hours a night's activity is gone until
  the app comes to the front (a snooze's countdown shows only on an
  activity still within them). No push updates (`pushType: nil`): the
  app updates it only while it runs, which it does all night for the
  capture, and a ringing alarm keeps it running. forge_live_activity
  guarantees one activity, a press kept across launches until Dart
  listens (taken oldest first, each with its time) and a tap kept until
  taken.
