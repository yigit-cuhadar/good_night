# Insights and factors

Constants are in `InsightsConstants`.

## Periods

- Week and Month are the last 7 and 30 nights ending today, not calendar ones.
  ‹ › step one whole period, and each period is compared with the one before.
  ‹ never lands on a period before the first counted night.
- A period needs three counted nights. With fewer, the Score and Time asleep
  cards stand faded under a banner. The user's first period (the newest, with
  no counted night before it) counts the nights to go; any other says how few
  it has. The banner waits until it is known whether earlier nights exist.
- The periods move on when the local day changes, checked at least every
  minute: a timer alone falls behind the wall clock after the phone sleeps or
  changes time zone.

## What counts

- Only scored nights count. An interrupted night (its wake is unknown) and a
  too-short phone night count nowhere; a manual night counts with its partial
  score and has no stages. So Insights' time asleep differs from the Journal's
  average, which counts every night; both rules stay.
- Day letters and bars sit on the period's days, so a day without a counted
  night is a gap.

## Figures

- A change against the previous period shows only when that period has its own
  summary: the score as the difference of the rounded averages, each spread in
  whole minutes. Time asleep is told against the goal instead.
- Bed and wake times sit on the 24-hour circle around their circular mean, so
  23:30 and 00:30 centre on 00:00. A spread is the root mean square distance
  from that mean, earliest and latest the extremes; regularity is the mean of
  the two spreads.
- The bed-and-wake chart places wake as bed plus the night's length, so a
  night across noon runs past the scale's end, which stretches to it.
- Stage shares pool the period's staged minutes, with REM from wearable nights
  only. The card is left out when no counted night has stages.
- Sleep debt is `forge_sleep`'s, the 14 days ending on the period's last day,
  for Week and Month alike.

## Day length

- The Bed and wake card becomes "Bed, wake and the sun" when a counted night
  of the period kept its day's sunrise and sunset. Each column takes its
  night's wake date: that day's sunrise below and that evening's sunset above.
  A day without them is drawn on the line between its neighbours.
- The twilight band shows on the nights that kept civil dawn and dusk.
- The title's day length and the edge times are those of the period's newest
  night with sun. Waking against sunrise is the mean over such nights, rounded
  to 5 minutes; the month adds the newest day's length against the oldest's.
- Day length is worded as what happened, never as a cause.

## Factors

- A factor is a tag (`NightTag`) or an activity factor from the health store:
  an active day (10,000 steps or more), a workout, a late workout (ended
  within three hours of bed).
- It shows with at least five nights with it and five without in the last 90
  days, whichever period Insights shows: the mean difference in score and
  minutes asleep, worded as what happened on those nights, never as a cause.
- Activity is that of the day before the night. A night with no activity for
  that day counts neither with nor without; a day with 0 steps and no workouts
  has no activity, as iOS reads refused steps as 0. A night without a tag
  counts as without it.
- Activity is read once when the card opens, and not at all when Health is not
  connected.
- Picked tags come first in every list. Ready factors follow by the size of
  the score difference, those not ready by how near they are. A progress row
  shows only for a factor with at least one night with it.

## Tags

- Picked in Night setup before the night and corrected from the report's Tags
  card. A workout from Health shows on the report as a chip and is not a tag.
- Onboarding's caffeine, alcohol, stress and late screens map to tags
  (`tagOf`); its other answers have none.
- Tonight's picks are kept in settings under the capture log's file name until
  the night is saved, so a recovered night gets them and an older one does
  not.
- Merging nights unions their tags; a manual night replaced by a tracked or
  Health night passes its tags on; editing a manual night keeps them.
- Only a kept night shown from the store can edit them on its report.
