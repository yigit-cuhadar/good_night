# Review prompt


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
