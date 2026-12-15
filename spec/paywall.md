# Paywall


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
  of a trial, its days as dates (`spec/revenuecat-offers-and-app-check.md`).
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
