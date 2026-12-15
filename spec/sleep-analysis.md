# Sleep analysis

`forge_sleep` is pure Dart: the night log in, a night out. Its constants live
in one place (`SleepConstants`) and are tuned against the owner's exported
nights, which become test fixtures.

## Stages

- Sleep or wake per minute is a weighted sum of activity over the surrounding
  minutes, in the manner of Cole-Kripke. Activity is normalised to the night's
  own median and 95th percentile, because how hard a mattress shakes a phone
  differs per bed.
- Onset is the first ten minutes of unbroken sleep, and latency runs from the
  session's start to it. Final wake is the last sleep minute.
- Deep is at least ten minutes below the night's 20th percentile of activity,
  five minutes clear of any movement. Light of under five minutes between two
  deep runs becomes deep; the rest of sleep is light.
- A wake of one minute is a movement; an awakening lasts at least two.
- A night with almost no movement signal (the phone was not on the mattress)
  is flagged low signal and reported as a manual night is: times, duration and
  a partial score, no stages.

## Score

One formula for every source, 0 to 100, so that scores compare:

| Part | Points | Full at | Zero at |
|---|---|---|---|
| Duration against the goal | 40 | the goal | half of it |
| Efficiency | 20 | 90 % | 60 % |
| Continuity: awake after onset | 15 | 10 minutes | 90 minutes |
| Latency | 10 | 20 minutes | 60 minutes |
| Regularity: mean distance of bed and wake from the targets | 15 | 15 minutes | 120 minutes |

- A manual night scores on duration and regularity alone, rescaled, and is
  marked partial.
- The bed target is the computed one (`spec/alarm.md`), passed by
  `GetScoringTargets`. `UserTargets` holds only the goal and the wake;
  `forge_sleep`'s `SleepTargets`, which carries a bed, is built only for
  scoring (`scoringTargets`), so no other bed can be read by mistake.
- A night keeps the score of its saving; nothing is rescored when the targets
  change. `scoreVersion` records the formula.
- The word is Poor under 60, Fair to 79, Good to 89, Great from 90, and
  Partial for a partial score.

## Debt and smart wake

- Sleep debt is the last 14 days' shortfall against the goal, never below
  zero.
- Smart wake is a pure function over the live epochs: inside the window it
  rings when recent activity says light sleep or awake.
