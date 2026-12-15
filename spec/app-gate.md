# App gate

Maintenance, required update and recommended update, from Remote Config
through `forge_app_gate` (`lib/features/gate`), drawn in the app's own
components. The panel publishes the keys (`spec/admin-panel.md`).

- Keys: `min_version_ios`, `min_version_android`, `recommended_version_ios`,
  `recommended_version_android`, `maintenance`, `maintenance_message` (empty:
  the app's own line).
- The first frame is decided from what the last launch fetched. The keys are
  fetched at start, on resume (at most every 5 minutes) and on Try again.
- The gate never cuts into a night: it is held back while the router shows
  Sleep mode, which covers the night, its ringing alarm and the check-in after
  it, Morning check-in's own page, or the splash, so a night running at launch
  never sees a gate page first (`GateHold`). It applies as soon as they close.
- While a gate page is up, a lapsed user's paywall waits (`gateRedirect`'s
  `gateClosed`).
- Update opens the Play page by package name, and on iOS the App Store page by
  the app's Apple id (`GateModule`).
