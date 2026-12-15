# RevenueCat, offers and App Check


The owner's picks (2026-12-11), features 30 to 32:

- RevenueCat is connected now: the project, the entitlement `premium`,
  the offerings and the keys; the store products in the App Store
  Connect app. `revenueCatWebhook` writes `entitlements/{uid}`
  and `revenueEvents`; nothing in the app gates on them (`spec/paywall.md`).
- Offers: the win-back offer for lapsed subscribers on the paywall (iOS
  18 and later) and a promotional one month free on the cancel path
  through Customer Center. No offer for leaving the paywall.
- The win-back offer is on the yearly plan only (owner, 2026-12-11);
  monthly shows as before. Its words are GetWorkout's (studio ›
  Paywall · win-back, W1 A and W2 A): the plan's chip "Welcome back ·
  1 month free", "Start free month", and paywall A's three timeline
  steps with dates. The trial reminder also covers the offer's free
  month: a day before it ends (`spec/paywall.md`).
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
