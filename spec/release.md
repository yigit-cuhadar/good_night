# Release and prod

Account and project ids are in the forge's `LOCAL.md`; commands in the
forge's `workflow/release.md`.

## App Store Connect, version 1.0.0

Free, manual release, 174 territories (China mainland left out: it needs an
ICP filing, a security assessment and an AI content filing), copyright "2026
Yiğit Çuhadar", "uses third-party content" (the licensed sounds and font), not
a regulated medical device. App Privacy is published as
`store/app_store_declarations.txt` says; categories and age rating (4+) come
from `store/app_store_app_info.json`; the listings of 39 locales are entered
from `store/`; its 11 store-only locales (`spec/languages.md`) are not yet. The reviewer's account is on goodnight-prod without Premium:
they start the sandbox trial. TestFlight has only the internal group.

A build needs `REVENUECAT_IOS_KEY` from the Keychain's
`GOODNIGHT_REVENUECAT_IOS_KEY`: without it a release build has no store and
the hard paywall locks everyone out.

The subscriptions, group "GoodNight Premium", in 175 territories at Apple's
equalized prices: `goodnight.premium.yearly` ($39.99, 7 days free) and
`goodnight.premium.monthly` ($7.99). Both are Ready to Submit and go to review
with the build. Apple refuses offers on subscriptions it has not approved.

## Prod, still to do

Dev has all of this. Until it is done on prod, TestFlight builds fail their
training uploads and account deletion's function is unchecked.

1. The secrets, or no functions deploy succeeds: `REVENUECAT_API_KEY` (API v2
   key with `customer_information:customers:read_write`,
   `customer_information:subscriptions:read`, `charts_metrics:overview:read`)
   and `REVENUECAT_WEBHOOK_AUTHORIZATION` (the Keychain's
   `GOODNIGHT_RC_WEBHOOK_AUTH_prod`).
2. The bucket `goodnight-prod-training` as dev's: europe-west1, uniform
   access, public access prevented, no soft delete (a deletion is final),
   linked to Firebase.
3. `firebase deploy --only storage,functions,firestore --project
   goodnight-prod`. `sendSupportReply` waits for the support app password.
4. The Cloud Tasks grants for scheduled announcements, below.
5. RevenueCat's production webhook to
   `https://europe-west1-goodnight-prod.cloudfunctions.net/revenueCatWebhook`.
6. The admin panel: create the `goodnight-admin` site,
   `tools/deploy_admin.sh prod`, the forge's `tools/set_admin.sh` for the
   owner's account (made without a password; they set one with Forgot
   password). The owner wants it after the support app password.
7. `tools/training_access.sh prod`, then `tools/ship_sound_model.sh prod <dev
   run id>` once a model is live on dev.

## Cloud Tasks grants

With the forge's `tools/google_token.sh`, never `gcloud`. `SA` is the
project's `<number>-compute@developer.gserviceaccount.com` (dev 965970488800,
prod 685096677992). Enable `cloudtasks.googleapis.com`, then through each
resource's `getIamPolicy` and `setIamPolicy`:

- the project: `roles/cloudtasks.enqueuer` and `roles/cloudtasks.taskDeleter`;
- the service account itself: `roles/iam.serviceAccountUser`;
- the Cloud Run service `sendscheduledannouncement`: `roles/run.invoker`.

## RevenueCat

One project for both Firebase projects; ids in `functions/src/config.ts`.
Entitlement `premium`; offerings `timeline` (current) and `shield`, with
metadata `paywall`, each with `$rc_annual` and `$rc_monthly`. Its own starter
entries (a Test Store app, `goodnight_pro`, offering `default`) are unused.
The sandbox webhook reaches dev.

Left, in order:
1. A sandbox purchase writes `entitlements/{uid}` and a `revenueEvents`
   document on dev.
2. Once a subscription is approved, in App Store Connect: the yearly win-back
   offer `goodnight_yearly_winback` (one month free, at least a month paid,
   lapsed 1 to 12 months, every territory), and a one-month-free promotional
   offer on each plan. Check the win-back in the sandbox on iOS 18 or later;
   its reminder needs RevenueCat to report the free month as a trial period.
3. With RevenueCat Pro on: Customer Center, the promotional offers under its
   retention offers, then `PurchasesModule(customerCenter: true)` in
   `subscription_module.dart` (false now; Manage subscription opens the
   store's page meanwhile).
4. The Play products, after the owner uploads the Play service account key.

## Google Play

Before production: the account's verification; a closed test with 12 testers
for 14 days; the Health apps declaration (steps, exercise, distance, calories,
heart rate, sleep, HRV, respiratory rate, oxygen saturation); the foreground
service declaration for `mediaPlayback` and `microphone`, not location: check
the merged manifest, as a later geolocator may add
`FOREGROUND_SERVICE_LOCATION`; the `USE_EXACT_ALARM` declaration (an alarm
clock app); full-screen intents; a video of the microphone service; a review
account that passes the paywall. With the first upload: Play Integrity on prod with the Play app
signing SHA-256, its Cloud project linked in Play Console.

## Training access

Made per project by `tools/training_access.sh`: a service account with Storage
Object Viewer on the training bucket only, and a Workload Identity provider
that admits only this repo by its numeric id running
`.github/workflows/training.yml` on `refs/heads/main`.

## Analytics

Both projects keep event and user data 14 months, as the privacy policy says.
BigQuery exports are linked (EU). Once the first daily export creates
`analytics_568347134` (dev) and `analytics_568376747` (prod), set their
default table expiration to 425 days (`defaultTableExpirationMs` 36720000000),
as the Crashlytics and sessions datasets have.
