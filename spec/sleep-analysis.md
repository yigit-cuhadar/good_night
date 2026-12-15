# Sleep analysis


`forge_sleep` is pure Dart: the night log in, a night out. Constants live
in one place and are tuned against the owner's exported nights, which
become test fixtures.

- Sleep or wake per minute: a weighted sum of activity over the
  surrounding minutes, in the manner of Cole-Kripke, with activity
  normalised to the night's own median and 95th percentile, because how
  hard a mattress shakes a phone differs per bed.
- Onset is the first ten minutes of unbroken sleep; latency runs from the
  session's start to onset. Final wake is the last sleep minute.
- Deep is a stretch of at least ten minutes below the night's 20th
  percentile of activity and five minutes clear of any movement; the rest
  of sleep is light. A wake under one minute is a movement, not an
  awakening. Stages shorter than five minutes are merged away.
- A night with almost no movement signal (the phone was not on the
  mattress) is flagged low signal: times, duration and a partial score
  are reported, as for a manual night; no stages.
- Score, 0-100, one formula for every source so scores compare: duration
  against the goal 40 (full at the goal, zero at half), efficiency 20
  (full at 90%, zero at 60%), continuity 15 (full at 10 minutes awake
  after onset, zero at 90), latency 10 (full at 20 minutes, zero at 60),
  regularity 15 (mean distance of bed and wake time from the targets, full
  at 15 minutes, zero at 120; the bed target is the computed one, wake
  − smart window − goal, D2a B, passed to `forge_sleep` by
  `GetScoringTargets` (night's `ScoringTargetsReader`) for tracked,
  manual and Health nights; no
  rescoring, a night keeps the score of its saving). The app's targets
  (`UserTargets`) are only the goal and the wake; `forge_sleep`'s
  `SleepTargets`, which carries a bed, is built only for scoring
  (`scoringTargets`), so no other bed can be read by mistake. A manual night scores on duration and
  regularity alone, rescaled, and is marked partial. `scoreVersion` lets
  stored scores be recomputed.
- A score's word: Poor under 60, Fair 60-79, Good 80-89, Great 90 and
  over; a partial score says Partial.
- Sleep debt is the last 14 days' shortfall against the goal, never below
  zero. Regularity in Insights is the spread of bed and wake times.
- Smart wake is a pure function over the live epochs: inside the window,
  ring when recent activity says light sleep or awake.
