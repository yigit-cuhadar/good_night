# Paywall

The app's own screen over `forge_purchases`' cubits
(`lib/features/subscription`). Store offers, RevenueCat and App Check:
`spec/revenuecat-offers-and-app-check.md`.

## What it must show

- Both plans, the trial's length, the price after it and what renews, restore,
  terms and privacy (App Review 3.1.2).
- However small, the billed amount is the most prominent price on the page,
  above any zero price and the monthly equivalent (App Review 3.1.2(c)).
- It has no close button and no discount offer. Its one offer is the win-back
  for a lapsed subscriber.
- The words follow the selected plan's offer: the trial's days counted from
  today (the charge on day N, the reminder on day N − 2 as the trial reminder
  below, none before day 1), or no word of a trial when the store gives none, as for a user whose
  trial is used.
- Yearly comes first and picked, whatever the store's order.

## The A/B test

- Two paywalls: a trial timeline and a shield over the price. Each is a
  RevenueCat Offering whose metadata key `paywall` names it, `timeline` or
  `shield`; none or an unknown one is the timeline.
- RevenueCat Experiments splits the users and counts trials and revenue
  without analytics consent. The first time the plans show, the paywall
  records a custom paywall impression, so that an Experiment counts its views;
  behind onboarding's trial step, only once its plans show.

## Who gets in

- Without an entitlement (`premium`) the app opens onboarding, sign-in and the
  paywall, nothing else. Data on the device stays and is back with the
  entitlement. An alarm already set still rings, and Sleep mode stays open for
  a night under way, as do the launch check-in and the report.
- Only an account reaches it: a guest due at it goes back to onboarding's
  sign-in (`spec/onboarding.md` › Sign-in).
- In onboarding the trial step comes first on the same route
  (`spec/onboarding.md` › Stages and routing); its button carries the only
  price, "Try for" the zero formatted as the paywall's (`trialZeroPrice`),
  and buys nothing.
- In onboarding the paywall is the last step and marks onboarding done as soon
  as the user is entitled: a trial, a restore or an account already
  subscribed. Once done, a lapsed user is back at the paywall, without the
  step line or the music.
- An entitlement the store has not answered for blocks nothing, so a lapsed
  user may see Tonight for a moment, at launch or after signing in again once
  onboarding is done.
- The entitlement follows the Firebase uid, and a guest keeps the uid when
  linking. A reinstall is a new guest and Restore moves the subscription: iOS
  keeps Firebase's session in the Keychain across an uninstall, so the first
  launch after an install signs out a session it finds
  (`AuthModule(signOutAfterReinstall: true)`).

## The store behind it

- RevenueCat runs when `--dart-define=REVENUECAT_IOS_KEY` or
  `REVENUECAT_ANDROID_KEY` is given. Without it debug and profile builds use
  the fake store, and a release build has no store, so nobody is entitled.
- The fake is kept on the device across launches. Settings' Fake store (debug)
  picks the variant, makes calls fail or pend, turns off renewal and ends the
  subscription.

## Trial reminder

- A local notification two days before a trial, or a win-back's free month,
  that will renew ends (the owner's choice, so that a week reminds on the
  trial step's sixth night). `trialReminderAt` and `trialReminderDay` are its
  one rule: the scheduler, the paywall's words and the trial step all read
  them. A trial of two days or less gets none, and no screen promises one. It is set from the entitlement whenever that changes, and
  taken away once the trial will not renew, converted or ended, and on signing
  out. One already due stays. Its copy is in `content/notifications.txt`.
- The store's entitlement does not tell a trial from a win-back's free month
  (both are RevenueCat's trial period), so the reminder and Settings' status
  say "free period" and "Free until", never "trial".
- With notifications refused or never asked, the paywall's reminder line reads
  "Check the date in Settings" instead of promising it.

## Subscription and account deletion

- Settings shows the plan and its status while the user is entitled. Manage
  subscription opens the platform's page, as RevenueCat's Customer Center is
  off (`spec/release.md`).
- Deleting the account does not cancel the subscription, so a subscriber whose
  plan renews first gets a dialog that says so: Manage subscription, or
  Continue to delete (Apple's account-deletion guidance).
- Without the entitlement Settings is closed, so the paywall's links add
  Account for a signed-in account (App Review 5.1.1(v)): a sheet of Settings'
  account card and Delete account, whose page is the one Settings page that
  opens from the paywall.
- Terms and Privacy open the hosted pages in the browser (`LegalPage`)
  everywhere they are linked.
