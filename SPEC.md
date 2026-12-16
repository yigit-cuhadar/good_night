# GoodNight

The app's state today: read Now and Open, then only what they point to. How
each feature behaves is in `spec/`, one file per area. No history here: git
has it.

## Now

- **State**: every v1 feature is built and on main; none is released. What has
  not been seen working yet is in `spec/checks.md`, most of it waiting for a
  night on the owner's iPhone.
- **TestFlight**: build 158 is with the internal group. It has nine languages,
  opens no legal page and still runs on iPad, so version 1.0.0 needs a newer
  build.
- **Backend**: prod is set up as dev, but for `sendSupportReply` and a
  sound model (`spec/release.md` › Prod, still to do).
- **Next**:
  1. Sending 1.0.0 to App Review (Open › An agent can do now). The owner has
     already said to submit it once everything is filled.
  2. Tune `forge_sleep` on the owner's noted nights.
- **Waits on the owner**: nights on the iPhone, the legal review (Open › Waits
  on the owner).
- **Waits outside**: Apple's trader verification, Google Play's closed test
  (Open › Waits outside).

## Product

GoodNight measures a night's sleep, with the phone on the bed or from a
wearable through Apple Health and Health Connect, and explains it in the
morning: a score, stages, the sounds of the night and, over weeks, trends and
what moves them. A drawn mascot and living scenes carry the app. For people
aged 16 and over who want to understand and improve their sleep. Core loop: in
the evening set the alarm and the sounds and start the night; in the morning
wake in a light phase, check in and read the report.

## Decisions

- Name: GoodNight, the owner's choice; repo `good_night`, bundle id and
  Android application id `com.goodnightsleep.app`, as another team holds
  `com.goodnight.app`. The home-screen name is GoodNight on both platforms.
  The store name is "GoodNight: Sleep Tracker" on both stores ("GoodNight"
  alone is taken); on the App Store each non-English locale puts its own
  search term after "GoodNight:" ("GoodNight: Uyku Takibi") and drops that
  term from its keywords (the goal is as many downloads as possible). The
  subtitle is "Smart alarm & snore recorder" in its locale's words.
- Platforms: iOS and Android, both in v1 and both stores. Each feature is
  built and checked on iOS first. iOS is iPhone only: no iPad screenshots to
  make; iPads run it as an iPhone app.
- Minimum OS: iOS 26 for 1.0.0, then iOS 18 in an update once a phone on
  iOS 18 has run it (no such simulator is left to download); Android 14,
  where Health Connect is part of the system and the foreground service rules
  are the ones the test phone has. One code path each; widen after v1.
- Focus: measurement and analysis. Content for falling asleep is only the
  layered sounds; stories, breathing and an AI coach come after v1.
- Sources: the phone's own measurement (microphone and accelerometer) and the
  health store. For one night the wearable's stages win and the phone's sound
  events are kept, because the wearable measures with heart rate and the phone
  estimates from movement.
- Phone stages are an estimate: awake, light and deep, never REM. They are
  labelled as estimated and "How we measure" explains the method (App Review
  1.4.1). No diagnosis: snoring is reported, apnea is never named.
- Phone measurement needs the microphone on both platforms: recording is what
  keeps the app alive all night on iOS, and one rule is simpler than two.
- Sex and birth year are asked in onboarding now and compared with what is
  typical later (owner's call); the app itself gives no advice to see a
  doctor, the store descriptions do (owner's call).
- Nothing is written to the health store in v1: estimated stages would pollute
  it (App Review 5.1.3).
- Local data: SQLite (drift) on the device is the source of truth; the cloud
  copy is a backup layered over it.
- Cloud: every night's summary goes to Firestore and every clip the user
  keeps, with its event, to the user's own Cloud Storage, on iOS and Android
  alike and always: there is no backup switch, and only deleting the account
  takes them off the server. A new phone gets them back through the account.
  Every night also goes to a training store in `europe-west1`: its sound
  segments, epochs, events, the user's labels and, for a wearable night, the
  health store's stages and vitals, the ground truth for the phone's
  estimates. It is a second Storage bucket in each project, kept until the
  account is deleted, with no time limit (`spec/training-store.md`). Nothing
  else leaves the device. The device's own backup (iCloud, Android Auto Backup
  and device transfer) leaves out the drift database (it holds imported
  HealthKit stages), the clips and the night logs on both platforms (App
  Review 5.1.3(ii): no health data in iCloud); on Android through
  `android/app/src/main/res/xml/data_extraction_rules.xml`. The settings table
  is in the database and is left out with it: settings go to the server and
  come back with the nights on a new phone.
- Consent: health data is a special category under GDPR. The owner chose one
  mandatory consent in onboarding, one "Agree and continue" button with no
  checkbox, covering measurement, import, the training store and the night
  results in analytics; without it the app cannot be used. It stays single and
  mandatory until the legal review (Open › Waits on the owner), whose item
  lists the risks the owner accepted; the requirement is one switch, so it can
  become optional.
- Analytics: Google Analytics and Crashlytics collect from the first launch
  until the user turns them off in Settings (`collectUnanswered`), as in
  GetWorkout (owner's call); the consent button also saves them as on. Linked
  to a random ID (the uid), never the user's name.
- Night results in analytics: once the consent is given, each night the phone
  measured sends its score, minutes asleep, to fall asleep and awake, share of
  estimated deep sleep and snore and sound counts (owner's call). Every night,
  a merged one too, carries only its source (phone, health store, both, by
  hand) on `night_kept`, `report_open` and `night_delete` (owner's call). Never
  a value read from Apple Health or Health Connect (times, stages, score,
  heart rate), nor recordings, sex, age, onboarding answers, tags, mood, notes,
  name or email: App Review 5.1.3 and Health Connect's limited use forbid
  sending Health data on (`spec/analytics.md`). No copy says a
  night or its sound stays on the phone and none advertises what is sent
  (owner's call); the consent names the training store, the night results
  and each night's source, since consent must be informed, and the privacy
  policy says the rest.
- Sound kinds are found after the night, on the phone: overnight the
  microphone only cuts loud segments by level, and once it is off they are
  classified. iOS's built-in classifier fails with SoundAnalysis error 2 while
  the app records (Apple's forums show the same on iOS 17 and 18: GPU work
  from the background), and works once recording stops. Apple's built-in model
  is the first; each event records the model that labelled it.
- The app learns from every night: the Night report asks about the clips its
  model is least sure of, every night feeds the training store, a larger model
  is trained on the server and distilled into one small model for both
  platforms, and a model ships, without an app update, only when it beats the
  current one on a fixed gold set of the owner's labelled nights. The same
  data tunes the phone's stage estimate against wearable nights.
- Accounts: the app starts with a guest (`AuthModule(guestStart: true)`) so
  onboarding needs no sign-up; just before the paywall an account is required
  (Apple on iOS, email, Google), linked to the guest so the uid stays and the
  trial is bought by the account. The owner's call, against the risk of
  rejection under App Review 5.1.1(v): nights are backed up to the account,
  the account-based feature that guideline asks of a required sign-in.
- No Apple Music or Spotify: sounds are the app's own.
- Monetization: subscription only, monthly and yearly through RevenueCat
  (`forge_purchases`). Onboarding ends in the paywall and a trial must be
  started to use the app; there is no free tier. Yearly has a 7-day free
  trial, monthly none, and both paywalls are A/B tested on RevenueCat
  Experiments, which needs RevenueCat Pro (the trial is what makes starting
  easy, the test picks the paywall that converts). Prices: $39.99 a year and
  $7.99 a month, GetWorkout's.
- Languages: 33, every App Store language (`spec/languages.md`). The app
  follows the phone's language and Settings › Language picks one; agents
  translate, a native review waits. The privacy policy and terms stay English.
- Region: `europe-west1` for Firestore and functions, as the other apps.
- Cloud Functions: yes (Blaze plan), for account deletion, the nightly guest
  cleanup and `revenueCatWebhook`, which keeps `entitlements/{uid}` and
  `revenueEvents` for the admin panel: the panel shows revenue, refunds and
  Premium, while nothing in the app gates on that record, so the store stays
  the one source of the entitlement.
- The paywall's button keeps "Try for $0" (`subscriptionTryFor`), though Apple
  rejected GetWorkout under 3.1.2(c) with that wording: the owner changes it
  only if App Review rejects it here too. GetWorkout's `subscription_text.dart`
  has the wording that replaced it.
- Notifications: local ones (the bedtime and trial reminders, the alarm) and
  remote push for announcements through `forge_messaging`, as GetWorkout: the
  panel reaches users without a release. No new permission ask: a push follows
  once the existing asks allowed notifications.
- Review prompt: `forge_review` with the app's own question first, asked only
  after a good morning report or a few opened days: the store hears from
  people who like the app, and the others reach feedback instead.
- App gate: maintenance, required and recommended updates from Remote Config
  through `forge_app_gate`, held back during a night: a broken version can be
  stopped without cutting into a night or a ringing alarm.
- Device registry: every install, guests included, in
  `users/{uid}/devices/{installId}`: push needs its token and support sees a
  user's devices.
- Admin panel: brought to GetWorkout's level, with Sync from RevenueCat and a
  refunds and billing-issues card built in the forge for both apps: one panel
  runs both apps' operations.
- Store offers: a win-back offer for lapsed subscribers on the paywall (iOS 18
  and later) and one month free on the cancel path in Customer Center; no
  offer for leaving the paywall: it wins back leaving users without teaching
  new ones to wait for a discount.
- App Check: on both projects, monitoring only, enforced per product after
  release; Play Integrity at the first Play upload: enforcing before nearly
  every real request is verified would lock users out.
- Live Activity for the night on iOS: the alarm on the lock screen and the
  Dynamic Island, and Snooze and Stop there while it rings. Android has the
  night's notification already.
- Sound models ship through Remote Config (`sound_model`) and Storage
  (`forge_remote_model`), not Firebase ML's downloader: free on the existing
  project and format-free, where Firebase ML takes only TFLite and iOS
  classifies with Core ML.
- Sounds: generated with ElevenLabs under a paid plan (Starter or above:
  sounds made during a paid subscription keep their commercial licence after
  it ends; those made outside one or with Beta features cannot be used
  commercially) and downloaded from Storage's `sounds/`
  (`forge_remote_assets`), not bundled: the app stays small and a monthly
  batch reaches every user without a release. Files are kept on the device and
  play offline; only the alarm tones are bundled, so an alarm rings whatever
  was downloaded.
- UI: the app has its own design system from the start and no screen uses
  `forge_ui` widgets, by the owner's choice; this departs from the forge's
  "forge_ui before the design phase". The direction is picked from drawings
  right after the scaffold and every screen is drawn in the studio before it
  is first built. The screens forge packages ship (sign-in, email
  verification, link account, notification permission, account deletion,
  feedback) are rebuilt in the app on those packages' cubits.
- Mascot and scenes are drawn in code (painters and fragment shaders), not
  Rive or Lottie: an agent can make every state and nothing is bought. The
  mascot sits behind one widget with named states, so a Rive file could
  replace it later.
- Navigation: four tabs, Tonight, Journal, Insights and Sounds; Settings opens
  from Tonight.

## Features

v1, all built; each stays unticked until what `spec/checks.md` lists for it
has been seen working.

- [x] Scaffold, design direction and system, night capture on iOS, night store
  and Journal, the tracked night
- [ ] Sleep analysis — on five of the owner's nights, sleep onset and final
  wake fall within 15 minutes of what they noted
- [ ] Alarm, sound events, health import, insights, factors, soundscapes
- [ ] Onboarding, paywall, account and backup, reminders, sun times
- [ ] Android capture and pass — the tracked night survives eight hours with
  the screen off on a phone; every flow checked on the emulator
- [ ] Sound labels and model updates, training store and training — a training
  run compares the candidates on the gold set and ships the winner
- [ ] Admin panel, languages, review prompt, app gate, push and announcements,
  device registry, RevenueCat, store offers, App Check, Live Activity

After v1: sleep stories and breathing, an AI coach, dream journal, naps,
widgets, a watch app, writing to the health store, older OS versions.

## Open

Everything still open, each item once; an item goes when done.

### An agent can do now

- **Sending 1.0.0 to App Review**, in this order:
  1. Branch `review-fixes` (App Review 5.1.1(v) and 3.1.2): an Account link
     with sign out and delete on the paywall and on the consent step shown
     alone, the consent asked of any account that lacks it, portrait only.
     Its `spec/checks.md` › On the iOS simulator opens with what is left to
     see; its last commits have had no review. Then merge.
  2. `spec/checks.md` › On the iOS simulator: the languages, the legal links
     and the paywall.
  3. The store screenshots, below.
  4. The listings: enter the 11 store-only locales and the changed keywords
     (the forge's `tools/asc_listing.py`), and the subscriptions' names in the
     new locales (the forge's `tools/asc_subscriptions.py`).
  5. The build, from `main`, with the forge's `tools/ios_upload.sh` and
     GoodNight's own RevenueCat key (`spec/release.md`); attach it to version 1.0.0.
  6. On App Store Connect's website, attach both first subscriptions to the
     version: their section shows once a build is attached, and the API cannot
     do it.
  7. The owner signs in once on that build with the reviewer's account, to see
     that the password saved in App Review Information works.
  8. Publish the accessibility declaration (a draft, Dark Interface only;
     published, it can be edited but not withdrawn). Give the featuring
     nomination its real date and locales and submit it (a PATCH on it needs
     `"submitted": true` beside the date).
  9. Add for Review, submit; release by hand.
- **App Store Connect, complete** (the owner's order, under way; the store
  screenshots are a task of their own): through the API and, for what it cannot do, the
  website in Chrome, go through every menu of the app and enter every option
  that can be set, with an entry of its own in every store language wherever a
  field is per language. Costly, public or irreversible choices are asked
  first, one question at a time. Empty on 2026-12-16 beyond the steps above:
  the marketing and privacy choices URLs, custom product pages, in-app events,
  an app preview video, subscription images and promoted purchases, offer
  codes, TestFlight's test information; after approval the offers, product
  page optimization and the cancel page's retention message. Names, subtitles
  and keywords have room left in ja, ko and Chinese.
- **Store screenshots**: direction C, order 1, the product page header and the
  search image are drawn and picked on branch `store-shots` (its
  store-screenshots workflow file has the steps). Left: run the capture on the
  simulator, never tried as a whole, in all 33 languages, looking for app bugs
  in every raw capture (the owner's wish); compose, look, merge, upload with the
  forge's `tools/asc_screenshots.py`. Neither store takes a version or a listing
  without them. Header and search image go in as their own submission.
- **Seen while capturing, not looked into**: every launch logs "guard:
  TimeoutException after 0:00:20", by the code most likely forge_sun's
  rough location fix on a simulator without a location, so the sky may come
  late; Tonight leaves its lower half empty; Start spins until the notification prompt is answered; the
  Journal names a night by its morning, the report by its evening.
- **Listing words**: "estresse" in pt-PT is Brazilian; pt says "trechos" where
  the app says "clipe"; zh-Hant mixes 打呼 and 打鼾; he addresses in the plural
  where the app uses the infinitive.
- **iOS 18**: the code is on branch `ios-18` (Forge v0.127.0 or later); its
  checks are in that branch's `spec/checks.md`. It needs a phone on iOS 18.
- **Health Connect's privacy link** (`ViewPermissionUsageActivity` in the
  Android manifest) opens the app, not the policy, which is published now.
- **The trial reminder** says "Your free trial ends tomorrow" for a win-back's
  free month too.
- **Android's health source** shows as a package name, not the app's name.
- **The other simulator, emulator and panel checks** of `spec/checks.md`.
- **App Store discovery**: three custom product pages tied to search keywords
  (snoring, sleep sounds and white noise, smart alarm), each needing its own
  screenshots; no in-app events, no pre-order. The featuring nomination
  "GoodNight launch" is a draft dated 15 January 2027: set the real date and
  submit it once the build is in review.
- **After the subscriptions are approved**: the offers of `spec/release.md` ›
  RevenueCat.
- **The gold set**, once nights are recorded: add them, the owner labels them
  on the page, run the Training workflow on dev, show the owner its report,
  then `tools/ship_sound_model.sh dev <run id>` (never run yet) and check that
  the next night records the new id (`spec/training-store.md`).
- **A long sound name** (Polish "Ogrodowa harmonia", Italian's longest) runs
  under its neighbour's orb on the Sounds ring.
- **App Check debug tokens**: register one per debug install on dev (App Check
  › Apps › Manage debug tokens).

### Waits on the owner

- **App Store Connect**: RevenueCat's Apple Server Notification URL
  (RevenueCat › Apps › GoodNight (App Store), Reveal, which asks for the
  account's password), stored with `tools/secret.sh set
  GOODNIGHT_APPLE_NOTIFICATION_URL`; an agent then sets it for Production and
  Sandbox, Version 2.
- **The Terms as the app's own EULA** on App Store Connect, as GetWorkout has
  (recommended), or Apple's standard one, as now.
- **Nights**: at least five with the phone on the bed, each with the bed and
  wake time noted, and `spec/checks.md` › On the owner's iPhone.
- **A legal review** by a privacy lawyer, GDPR included, of the risks the
  owner accepted (Decisions, Consent and Analytics):
  - the mandatory consent: GDPR may hold consent invalid when it is a
    condition for something the service does not need; App Review 5.1.1(ii)
    and (iv) and 5.1.3 ask permission for health research; a partner's voice
    can be recorded;
  - analytics and crash reports before any consent: in the EU, ePrivacy
    (Article 5(3)) asks consent for storing or reading identifiers on the
    device, which legitimate interest may not cover;
  - health data (the night results) going to Google Analytics, in the United
    States among others, under a consent the app cannot be used without;
  - the source label of a night from Apple Health or Health Connect in
    analytics: that a night came from there is itself information read from
    them, which App Review 5.1.3 and Health Connect's limited use may count
    as sending Health data on;
  - the training store (kept with no time limit until the account is deleted,
    a deleted clip's training copy), the transfer safeguards per provider, the
    retention of deleted data (Firestore's one-hour versions, Storage's
    seven-day soft delete), governing law and courts.

  The texts: `legal/`, `store/app_store_declarations.txt`,
  `store/google_play_declarations.txt`.
- **The support Gmail's app password**: on goodnight.support@gmail.com, 2-Step
  Verification, then an app password stored with `tools/secret.sh set
  GOODNIGHT_SUPPORT_GMAIL_APP_PASSWORD`. The one in the Keychain is of
  another account and refused; the owner set this aside. After it: a new
  `SUPPORT_GMAIL_APP_PASSWORD` version in both projects, `sendSupportReply`
  deployed, a test reply to the owner's own address.
- **Deleting an Apple account**, which revokes Sign in with Apple: the owner
  signs in with Apple, an agent deletes it. The simulator's Apple ID sheet
  failed with "Could Not Connect"; else on the iPhone.
- **RevenueCat**: the Pro plan (free under $2.5k monthly tracked revenue, then
  1 %), for Experiments and Customer Center, and the Play service account key
  uploaded in its dashboard.
- **An Android phone** for testing, Android 14 or newer, preferably a Samsung
  or Xiaomi.
- **A scatter sound's two-row bar** in First mix covers "Your mix" and part of
  the All sounds orb until an empty tap closes it, and in the Sounds tab the
  All sounds label: whether that changes.
- **A native review** of the translations (`lib/l10n/fragments/<code>`) and
  the App Store listings (`store/`).

### Waits outside

- **Apple's trader verification** (EU DSA), in review, which the EU
  storefronts need.
- **Google Play**: the account's verification and the closed test
  (`spec/release.md` › Google Play).
- **App Check enforcement**, per product after release, once nearly every
  request is verified (`spec/revenuecat-offers-and-app-check.md`).

## Operations

- **Run and check**: `AGENTS.md`. Device checks: capture, alarm and background
  sound need a real phone; a night's test is one of the owner's nights. The
  simulator is an iPhone on iOS 27.0, never the iPhone Duo.
- **Firebase**: `goodnight-dev` (debug and profile) and `goodnight-prod`
  (release). `firebase.json` deploys anonymous and email sign-in; Google was
  enabled from a config outside the repo, as its support email is the owner's
  and the repo is public. Storage rules deploy by target (`.firebaserc`):
  `firebase deploy --only storage --project <id>` releases `storage.rules` to
  the default bucket and `storage.training.rules` to the training bucket.
  Legal pages: `firebase deploy --only hosting:legal --project
  goodnight-prod`. Admin panel: `tools/deploy_admin.sh <dev|prod>`.
- **Functions' secrets**, per project: `APPLE_SIGN_IN_KEY`,
  `REVENUECAT_API_KEY`, `REVENUECAT_WEBHOOK_AUTHORIZATION`,
  `SUPPORT_GMAIL_APP_PASSWORD` (both hold a placeholder so functions deploy;
  `sendSupportReply` stays out of deploys until the real one is stored).
- **Keychain** (the forge's `tools/secret.sh`): `GOODNIGHT_REVENUECAT_IOS_KEY`
  and `GOODNIGHT_REVENUECAT_ANDROID_KEY`, passed to builds as
  `--dart-define=REVENUECAT_IOS_KEY` and `REVENUECAT_ANDROID_KEY`,
  `GOODNIGHT_REVENUECAT_SECRET_KEY`, `GOODNIGHT_RC_WEBHOOK_AUTH_dev` and
  `_prod`, `ELEVENLABS_API_KEY`.
- **Remote Config**: `sound_model` and the app gate's keys
  (`spec/app-gate.md`), published from the panel. Release builds fetch at most
  every 12 hours, the gate's keys also at start and on resume; on the
  simulator, clear `Library/Application Support/Google/RemoteConfig` and the
  `group.<bundle>.firebase` preferences to fetch at once.
- **Sound library**: `workflow/sounds.md`. **Strings**: `workflow/l10n.md`.
  **Stores and prod**: `spec/release.md`.

## Design

Direction: Night Garden with Puff, the cloud sheep. The code is the source,
Widgetbook its catalog; `design/studio.html` is where new looks are drawn and
`design/decisions.md` lists the picks. Rules the code does not show:

- One appearance: Night Garden is always dark and the app has no Light/Dark
  setting; the scene, not the page colours, follows the time of day.

- Colour is richer than the forge's muted default: a deep indigo night ground,
  one warm amber accent, and colour in the scene and the mascot, which carry
  the app's calm. Status colour stays as below.
- Motion: scenes pause off screen, Sleep mode is nearly still to spare the
  battery. The system's Reduce Motion setting is not honoured: everyone sees
  the same motion (the owner's call).
- Colour marks status only where a chart needs it (stages, score bands).
