# RevenueCat, offers and App Check

The RevenueCat project, the store products and what is left to set up are in
`spec/release.md`; the paywall itself is in `spec/paywall.md`.

## RevenueCat

- `revenueCatWebhook` and the panel's Premium functions write
  `entitlements/{uid}` and `revenueEvents` (`spec/data-model.md`). Nothing in
  the app gates on them.

## The win-back offer

- The store gives a lapsed subscriber the offer in place of a trial
  (`Plan.winBack`, iOS 18 and later). It is on the yearly plan only (the
  owner's choice): `GetPaywallOffering` keeps only yearly's free one. Another
  plan's, or a discount, is left out and the plan is bought at its price.
- Its words say free month, not trial, and name the reminder and the charge by
  date, where a trial names day numbers. Monthly reads as without an offer.
- The trial reminder covers the free month because the entitlement is in its
  trial period then. That rests on RevenueCat reporting the free month with
  period type `trial`. The notification's copy still says "Your free trial
  ends tomorrow".
- In the fake store, ending the subscription shows the offer.

## Offers elsewhere

- The cancel path's one free month comes through RevenueCat's Customer Center,
  which is off until it is set up. There is no offer for leaving the paywall.

## App Check

- `forge_firebase`'s `initFirebase` activates it: App Attest on iOS and Play
  Integrity on Android in profile and release builds, the debug provider in
  debug builds. The entitlement's `APP_ATTEST_ENVIRONMENT` is `development`
  for Debug and Profile, `production` for Release.
- Nothing is enforced on any product. Until Play Integrity is set up, an
  Android profile or release build's requests count as unverified. The admin
  panel does not activate App Check, so its requests do too.
- Enforce per product (App Check API `services/<service>`, `enforcementMode:
  ENFORCED`) and per callable (`enforceAppCheck: true`), once metrics show
  nearly every request verified: Storage and `deleteAccount` first. Firestore
  and the admin callables (`admin*`, `dashboard*`, `appSettings*`,
  `sendSupportReply`, the announcement ones, `soundsOverview`,
  `soundModelReset`) wait until the admin web build gets a reCAPTCHA
  Enterprise provider.
- A debug build prints its debug token in the native log on first launch; it
  is registered on dev, one per install.
