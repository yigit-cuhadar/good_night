# Review prompt

On `forge_review`; the rules are in `AppReviewModule.rules`.

- The app's own question comes first, kept by the owner (2026-12-22) though
  Google Play's in-app review rules forbid an opinion question before the
  prompt. Yes opens the store's prompt, which decides itself whether to show. No offers the feedback form with source
  `rating`. Closing the dialog leaves it unanswered.
- Two moments count: a kept phone or merged night's report, once its replay
  ended or was skipped, once per night; and each local day the app is opened,
  at Tonight's launch or a return to it.
- The first ask comes at the first moment that can ask, once 3 nights or 3
  opened days have counted. Later asks come only at a report whose score is at
  least as high as every scored night's of the last 30, and 30 days or more
  after the last ask. Never twice in one app version.
- It asks only when the page's route is on top (no dialog, sheet, page or
  paywall over it), Tonight's tab is in front, the app gate shows nothing and,
  for a report, onboarding is done. So it never comes during a night, a
  ringing alarm, check-in or onboarding.
- An ask that finds the page covered is spent unseen, as `forge_review`
  records it at once.
- The event `review_prompt` is logged when the dialog shows.
