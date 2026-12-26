# GoodNight

The app's state today: read Now and Open, then only what they point to. How
each feature behaves is in `spec/`, one file per area. No history here: git
has it.

## Now

- **State**: every v1 feature is built and on main; none is released. What has
  not been seen working yet is in `spec/checks.md`, most of it waiting for a
  night on the owner's iPhone.
- **TestFlight**: build 201 (1.0.0) is with the internal group and attached
  to version 1.0.0, which is not submitted yet. The owner's iPhone has 209,
  `main` with #208, put there without TestFlight.
- **Backend**: prod is set up as dev, but for `sendSupportReply` and a
  sound model (`spec/release.md` › Prod, still to do).
- **Next**:
  1. The night-level proof on the owner's iPhone (`spec/checks.md`): none of
     its tests is done.
  2. Sending 1.0.0 to App Review (Open › An agent can do now).
  3. Tune `forge_sleep` on the owner's noted nights.
- **Waits on the owner**: the night-level proof, then the new build's four
  checks, the legal review (Open › Waits on the owner).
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
  The en-US keywords keep "sleep", though the name has it (the owner's call).
- App Store licence: the app's own Terms (`legal/terms.html`, with Apple's
  minimum EULA terms in section 11) as the custom EULA, for every territory.
- App Store offer codes: none for now (the owner); when a channel needs them,
  one-time codes for a free month of the yearly plan, new and lapsed
  subscribers.
- App Store marketing URL: empty, with no landing page to make (the owner's
  call, 2026-12-17).
- Platforms: iOS and Android, both in v1 and both stores. Each feature is
  built and checked on iOS first. iOS is iPhone only: no iPad screenshots to
  make; iPads run it as an iPhone app.
- Minimum OS: iOS 26 for 1.0.0, then iOS 18 in an update once a phone on iOS 18
  has run it; Android 14, where Health Connect is part of the system. One code
  path each; widen after v1.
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
- Cloud: every night's summary goes to Firestore and every clip the user keeps,
  with its event, to the user's own Cloud Storage, on iOS and Android alike and
  always: there is no backup switch, and only deleting the account takes them
  off the server. A new phone gets them back through the account. Every night
  also goes to a training store in `europe-west1`: its sound segments, epochs,
  events, the user's labels and, for a wearable night, the health store's
  stages and vitals, the ground truth for the phone's estimates. It is a second
  Storage bucket in each project, kept until the account is deleted, with no
  time limit (`spec/training-store.md`). Nothing else leaves the device; its
  own backup leaves the nights out (`spec/account-and-backup.md`).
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
  hand; owner's call). Never a value read from Apple Health or Health Connect,
  as App Review 5.1.3 and Health Connect's limited use forbid sending Health
  data on (`spec/analytics.md` › What is never sent). No copy says a night or
  its sound stays on the phone and none advertises what is sent (owner's call);
  the consent names the training store with the night's sound recordings, sent
  even with Save clips off, and the night log's technical notes, the night
  results and each night's source, since consent must be informed, and the
  privacy policy says the rest.
- Sound kinds are found after the night, on the phone: overnight the microphone
  only cuts loud segments by level, and once it is off they are classified, as
  iOS's built-in classifier fails with SoundAnalysis error 2 while the app
  records. Apple's built-in model is the first; each event records the model
  that labelled it.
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
  follows the phone's language and Settings › Language picks one. The privacy
  policy and terms stay English.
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
- Admin panel: the forge's, at GetWorkout's level: one panel runs both apps'
  operations.
- Store offers: a win-back offer for lapsed subscribers on the paywall (iOS 18
  and later) and one month free on the cancel path in Customer Center; no
  offer for leaving the paywall: it wins back leaving users without teaching
  new ones to wait for a discount. A monthly plan with a 12-month commitment:
  not now (the owner); look again once there is sales data.
- App Check: on both projects, monitoring only, enforced per product after
  release; Play Integrity at the first Play upload: enforcing before nearly
  every real request is verified would lock users out.
- Live Activities on iOS, the night's and the sounds'
  (`spec/live-activity.md`). Android has the night's notification already.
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
  `forge_ui` widgets, by the owner's choice. The screens forge packages ship
  (sign-in, email verification, link account, notification permission, account
  deletion, feedback) are rebuilt in the app on those packages' cubits.
- Mascot and scenes are drawn in code (painters and fragment shaders), not Rive
  or Lottie: an agent can make every state and nothing is bought. The mascot
  sits behind one widget with named states.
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

- **The night log's technical notes in what is published**, each with the
  owner's yes and before 1.0.0 is submitted. The consent text ships in the
  same build as #208, which writes the notes. Only with that build: deploy
  `legal/` (Operations), the policy's date set to that day, and add to App
  Privacy the purpose marked NOT ENTERED in `store/app_store_declarations.txt`.
- **Sending 1.0.0 to App Review**, in this order. No store build from `main`
  before #208 is in it: the consent text there is true only with it.
  1. The night-level proof passes (`spec/checks.md`). Then the forge's #266 is
     merged and released, #208 is pinned to that release (`pin_forge.sh` in the
     forge) and merged. The forge's #267 and #268 wait until that release is
     cut.
  2. A new build from `main` (the forge's `tools/ios_upload.sh`, GoodNight's
     own RevenueCat key, `spec/release.md`), attached to the version in build
     201's place. Then four checks of the build that is submitted, on the
     owner's iPhone (detail in `spec/checks.md` › On the owner's iPhone): the
     sounds' Live Activity with no night recording; sounds playing at Start
     neither quieter nor distorted; the alarm with the phone locked and
     silenced; one whole night (report, clips, battery). The other checks
     there do not hold the submission back.
  3. Only after them: on the website, Add for Review on the
     version and on each of the two subscriptions' own pages, so all three
     stand in one draft submission (a first subscription goes only with a new
     version, whose page has no section for it; the API cannot do it). The
     agent does it in the owner's Chrome, signed in by the owner. See all
     three there before step 5.
  4. The featuring nomination "GoodNight launch"
     (`a4a236b8-ff42-476a-8b73-806a2ee55493`), a draft in 50 locales dated
     15 January 2027: set its date to the planned
     release with the owner, then submit it (a PATCH on it needs
     `"submitted": true` beside the date).
  5. Ask the owner once, right before pressing submit, although they have
     said to submit when ready. Submit the draft; release by hand. Then
     publish the accessibility declaration (a draft, Dark Interface only;
     Apple takes it only for a released app, and it can be edited but not
     withdrawn).
- **App Store Connect, what is left** (everything else is entered): the
  three custom product pages (`store/custom_product_pages.json`, drafts with
  their texts in 50 locales) need their screenshots, which the owner has not
  approved yet (`workflow/store-screenshots.md`), then keywords once a
  version is live (Apple takes them only from a live version's keywords),
  then a submission. TestFlight's What to Test goes with each build. After
  approval: the offers below, the cancel page's retention message, product
  page optimization. No privacy choices URL (no such page); no app preview
  video; no in-app event until there is something timely in the app (the
  first major update), as Apple's guidelines take no app launch.
- **Google Play's screenshots and feature graphic** are not drawn, and Play
  takes no listing without them. The App Store's are too tall for it
  (`workflow/store-screenshots.md` › Ask the owner).
- **Seen while capturing, not looked into**: every launch logs "guard:
  TimeoutException after 0:00:20", by the code most likely forge_sun's
  rough location fix on a simulator without a location, so the sky may come
  late; Start spins until the notification prompt is answered.
- **iOS 18**: the code is on branch `ios-18` (Forge v0.127.0 or later); its
  checks are in that branch's `spec/checks.md`. It needs a phone on iOS 18.
- **Health Connect's privacy link** (`ViewPermissionUsageActivity` in the
  Android manifest) opens the app, not the policy, which is published now.
- **Android's health source** shows as a package name, not the app's name.
- **Android's consent**, before its first public release: its own
  `onboardingConsentWhereBody`, naming the recordings but of the notes only
  sounds played and interruptions, as no notes are written there.
- **Android's nights**, before that release too: the alarm left set (After
  1.0.0), as Android's always rings; a night still running when the app opens
  shows Tonight, not Sleep mode; deleting the account leaves the alarm set;
  sounds that stop during a night leave the playback service running.
- **The other simulator, emulator and panel checks** of `spec/checks.md`.
- **After the subscriptions are approved**: the offers of `spec/release.md` ›
  RevenueCat.
- **The gold set**, once nights are recorded: add them, the owner labels them
  on the page, run the Training workflow on dev, show the owner its report,
  then `tools/ship_sound_model.sh dev <run id>` (never run yet) and check that
  the next night records the new id (`spec/training-store.md`).
- **App Check debug tokens**: register one per debug install on dev (App Check
  › Apps › Manage debug tokens).

### After 1.0.0

Picked by the owner, none built; looks and what each replaces:
`design/decisions.md` › Not built yet.

- **1.0.1, a backup alarm**: AlarmKit (iOS 26), a minute or two after the
  set time, cancelled when the app rings; it must survive a cut-off night's
  recovery. Tried on the owner's iPhone first; it changes `spec/alarm.md` ›
  How it rings.
- **An alarm left set by a night cut off** rings with no night running: no
  ringing screen, so with notifications refused nothing stops it; the sounds
  do not fade; iOS's Snooze never rings; Stop in a running app opens no
  check-in. Opening the app within 2 minutes after the wake time makes it
  ring over Tonight (seen on the simulator). Routing to `/sleep` is no fix:
  without a session it cancels the alarm.
- **A night whose app was ended while its alarm rang** (say swiped away to
  silence it; `alarm_rang_at` known) is kept as Partial without a score,
  though its end is known: count it as finished at the ring.
- **A subscription lapsing over an open report** replaces it with the paywall,
  though the router test expects it to stay.
- **A paywall pushed over the report** (`night_sounds_page.dart`, a lapsed user
  with clips off) stays after subscribing: close a pushed paywall once
  entitled.
- **A night running at launch** opens on Tonight on iOS too (Android's nights,
  above); a lapsed user gets the paywall over it if the store answers after
  the launch is read.
- **A long night still read at launch** shows the empty splash up to 10
  seconds: a "finishing your night" page instead? The owner's question.
- **Night**: Start fixed at the bottom of Night setup; more alarm tones;
  "Until I'm asleep" in the sounds' timer, once sleep onset is tuned on real
  nights.
- **Report**: "Why 84?", one label question at a time, share card.
- **Insights**: Factors first, the Snoring card, Regularity merged into Bed and
  wake.
- **Tags** for the "What affects your sleep" answers without one (`tagOf`).
- **"Your first nights"**, opened by the trial reminder.
- **Clips in the backup**: a night deleted offline, then a guest session, leaves
  its clips on the server until the account goes; one day's clips on two
  phones share ids from `e000`; a second phone gets no new night's clips while
  the replaced one's await removal there.
- **A replaced night** whose log could not be deleted comes back if its
  successor is deleted within three days; a night's segments miss the training
  store when those of the nap it replaced reached it.
- **A backup write whose answer a kill lost** counts as another phone's change
  if the next launch is offline (`SyncBackup`).
- **The backup is not retried** when the network returns to an open app, only
  at the next return to the app.
- **Of two unmeasured sessions of one day** (`lowSignal`) the longer stays and
  the other's clips go, though either may be the real night.
- **One name per night**, the evening it began; today the Journal shows its
  wake day, and the report names an after-midnight start by the new day.
- **The night log leaves the phone once uploaded**, that is once the training
  store accepted a manifest holding it (a refused one is noted as uploaded
  too, and one can go without a log). Only the log in `nights/` goes, not
  through `deleteLog`, which takes the night's clips; the `training/<day>/`
  copy stays until the night closes, as every rebuild resends the log.

Code, none started:

- **The forge release with its #267 and #268**, whose texts have the upgrade
  steps: functions deployed first; `paused: deletionUnderway`; the app's own
  delete page takes the new state, `finishOffline` and Apple alone, in every
  language; notification taps dropped while `DeletionUnderway`; the alarm
  walked on the Android emulator. With it, drop `widgetbook/`.
- **Clean-up** from the audit of 2026-12-22, a PR each: one `KeepTrackedNight`
  out of `EndNight` and `RecordRecoveredNights` (`tracked_night_usecases.dart`
  split); one "run once, then once more" helper in `forge_core` for five
  hand-written ones (`SyncBackup`, `BackUpClips`, `ImportHealthNights`,
  `UploadTrainingNights`, `SunCubit`); one day-key function for about eight; a
  `SettingsRow` helper for some 18 data files; `sound_mix_cubit.dart`'s state
  in its own file; `purchaser_session.dart` and the trial dates, nearly
  GetWorkout's, into `forge_purchases`; `copyWith` in `InsightsCubit`; debug
  routes registered only outside release.

Found in checks and not fixed:

- **The largest text sizes**: Tonight's bed and wake times and the Journal's
  rows (from about 1.6x) overflow; Insights and Sounds did in German on the
  simulator, not in a widget test; a long snackbar over the keyboard leaves a
  small phone's screen at 3x; the German tab label is cut from about 1.35x
  ("Heute Nac…"); in Settings the reminder section's "notifications are off"
  line is squeezed into a column of two or three letters (German), and "Wake
  up by" and "smart window" break inside a word. Only the consent's buttons
  wrap (`GnButton.wraps`); before all do, three places need room: the
  paywall's pinned buttons, already overflowing in some languages (cutting
  Restore, Terms and Privacy); Snooze on the ringing alarm, which grows
  towards the clock on a small phone; the listening step's panel, which shows
  before its slide.
- **Nights**: a zero-length one says its sounds played all night
  (`soundsPlayedAllNight`); the time axis can end a minute early
  (`gnNightAxis` drops seconds); editing a manual night drops its mood and
  note; every launch decodes all night logs, though only the last three days'
  count (`RecordRecoveredNights`).
- **Account**: a guest signing in from Settings to an account without the
  consent is never asked for it, and nothing of theirs is backed up; "Not
  backed up yet" stays after creating an account until the next change (no run
  follows a link); the previous step shows 0.4 s under the leaving sign-in
  page (onboarding's `AnimatedSwitcher`); unlike `signedIn()`,
  `OnboardingCubit.agree()` does not check after writing the consent that the
  same user is still signed in; a guest still in onboarding who creates an
  account and verifies it while the app is closed needs one more tap on Keep
  your nights.
- **A restored night's training upload** is refused once its day is 7 days
  old and reported as `firebase_storage/unauthorized` (prod, 2026-12-25). By
  the code harmless; the record's stack trace was not read.
- **Texts**: Thai consent lines break inside words; Chinese has a space before
  an opening quotation mark there.
- **The trial reminder** comes at the clock time the trial began, midnight
  too (`trialReminderAt`).
- **Factors** keeps its nights' subscription if Insights closes before the
  day's activity is read (`WatchFactors`).

### Waits on the owner

- **Nights**: at least five with the phone on the bed, each with the bed and
  wake time noted, and `spec/checks.md` › On the owner's iPhone.
- **Bluetooth headphones**, not asked yet: a night's session allows none, so
  sounds playing on AirPods move to the phone's speaker at Start, with #208 at
  full level. Keep it, or say so before Start?
- **Consent to a changed text**, to decide before the consent text first
  changes after the release: any stored `healthConsent` counts, so whoever
  agreed to an older version is never asked again, while `legal/privacy.html`
  promises to ask where the law requires it. Proposed: compare the stored
  version and show them the consent-only step.
- **A night cut off and started again** is two nights of one day, of which the
  one with more sleep stays (`spec/tracked-night.md`): whether to join them.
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
- **A scatter sound's two-row bar** in First mix covers part of the All
  sounds orb until an empty tap closes it, and in the Sounds tab the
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
  simulator is an iPhone on iOS 27.0.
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

Direction: Night Garden with Puff, the cloud sheep. The code is the source and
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
