# Insights and factors


- Week and Month are the last 7 and the last 30 nights ending today
  (I1 A), not calendar weeks and months; ‹ › step back one whole period,
  and each period is compared with the one before it. Each needs three
  scored nights; with fewer, the Score and Time asleep cards stand faded
  with the nights there are, under a Banner (I2 B). The user's first
  period (the newest, with no counted night before it) counts the
  nights to go, "Two more nights" and "Your first week shows here after
  three nights."; any other says "Only 2 nights this week" and "A week
  needs three nights before it shows." (C1 A; Month alike). The Banner
  waits until it is known whether earlier nights exist.
- ‹ goes back while the period before holds or follows the oldest
  night Insights counts, so it never lands on a period before the first
  night; › stops at the newest. The periods move on when the local day
  changes, checked at least every minute (a timer alone falls behind
  the wall clock after the phone sleeps or changes time zone), even
  when no night is written. Switching Week and Month shows the newest
  period, with a loading card while it reads. The first period with fewer than three
  nights and nowhere to step hides the period row, as the studio draws
  it.
- The bed-and-wake chart places wake as bed plus the night's length, so
  a night across noon runs down past the scale's end, which stretches
  to it.
- A change against the previous period shows only when that period has
  its own summary: score as the difference of the rounded averages
  against "the week before" or "the month before", each spread by whole
  minutes (C3 A). Time asleep is
  told against the goal, not the previous period. Day letters and bars
  sit on the period's days, so a day without a counted night is a gap.
- The Stages card is left out when no counted night has stages (manual
  nights only). REM, its colour and its note wait for feature 10's
  wearable stages.
- Cards, in order: score, time asleep against the goal, bed and wake
  times as ranges, regularity, stage shares, sleep debt, factors.
  Regularity is its own card: the bed and the wake spread, each with its
  change against the previous period (I6 B).
- Tags: caffeine late, alcohol, late meal, exercise, stress, screen in
  bed, nap, unwell. Steps and workouts come from `forge_health` as
  automatic factors (an active day, a workout, a workout within three
  hours of bed). Tags are picked in Night setup before the night and
  corrected from the report's Tags card the morning after; a workout from
  Health shows on the report but is not a tag.
- A factor is shown with at least five nights with it and five without in
  the last 90 days, whichever period Insights shows, as the mean
  difference in score and minutes asleep, worded as what happened on
  those nights, never as a cause.
- Insights counts only scored nights: an interrupted night (wake
  unknown) and a too-short phone night count nowhere; a manual night
  counts with its partial score and has no stages. So Insights' minutes
  asleep differ from the Journal's average length, which counts every
  night; both rules stay.
- Bed and wake times sit on the 24-hour circle around their circular
  mean, so 23:30 and 00:30 centre on 00:00. Typical is that circular
  mean; each time is its signed distance from it, within 12 hours;
  earliest and latest are the extremes of those distances, and the
  spread is their root mean square around the circular mean (not around
  their own mean). Regularity is the mean of the bed and the wake
  spreads, in minutes.
- Stage shares pool the staged minutes of a period's nights (awake,
  light, deep, and REM from wearable nights only).
- A period's sleep debt is `forge_sleep`'s: the 14 days ending on the
  period's last day (today for the newest), Week and Month alike.
- Automatic factors read the day before the night: an active day is
  10,000 steps or more, a late workout ends within three hours of bed. A
  night with no activity for that day counts neither with nor without
  them; a night without a tag counts without it. A day with 0 steps and
  no workouts has no activity: iOS reads refused steps as 0. Activity is
  read once when the card opens, nothing when Health is not connected
  or refused.
- A night's tags are stored on it. Tonight's picks are kept in settings
  under the capture log's file name until the night is saved, so a
  recovered night gets them too and an older night does not. Merging
  nights unions their tags; a manual night replaced by a tracked or
  Health night passes its tags on; editing a manual night keeps them.
  Only a kept night shown from the store has Edit on its report.
- Picked tags are onboarding's: caffeine, alcohol, stress and late
  screens map to Late caffeine, Alcohol, Stress and Screen in bed; the
  rest have no tag. Night setup and the report's sheet show them first,
  then the rest in their order.
- The report shows as status chips the workouts of the day before the
  night that started before it ("Workout 18:30").
- Ready factors go picked first, then by the size of the score
  difference; the progress rows (before any is ready) and the gathering
  list go picked first, then by the side still short of nights, most
  first. A progress row shows only for a factor with at least one night
  with it; the gathering line names only tags. Activity factors read
  Active day, Workout and Late workout, and their sentence starts "From
  Apple Health." (or Health Connect). A tapped row shows its sentence
  under it until tapped again.
