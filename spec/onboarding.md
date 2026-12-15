# Onboarding


- Order: welcome with the mascot; what brings you here (falling asleep,
  sleeping through, waking rested, understanding my sleep, snoring); what
  affects your sleep; sex; age range; consent (health data and
  analytics in one); Health; your sleep so far, or the usual bed and wake
  time; whether a watch or band is worn to bed; the tour's three beats
  (the night measured and heard, smart wake, the morning report and
  trends), each followed by what it lets the user do: the listening demo,
  tonight's alarm with its smart window, the first mix; the bedtime reminder; building the plan; the plan summary; sign-in; the paywall,
  last because the trial is required.
- Everyone goes through the whole onboarding once, installs that
  already have nights too (D1 B): a launch without the onboarding done
  starts at Welcome; their nights stay.
- A permission is asked in the step that uses it, with its reason:
  Health after consent, microphone in the listening demo,
  notifications when tonight's alarm is set (for its Stop on a locked
  phone) or else on the reminder step (refused at the alarm: `spec/reminders.md`). Explain,
  then ask: the step tells its story first and the ask appears when it
  ends; the microphone and alarms are explained by the tour beat before
  them. An ask the app works without has Not now under it, which moves
  on and asks nothing (Health, location, the reminder); the microphone
  and the alarm have none, as the night's recording and waking are what
  the app is for and the system's own prompt can still refuse (the
  owner asked for location's, 2026-12-09; the split is mine).
- The smart-wake beat and tonight's alarm are one scene: it tells how
  sleep comes in waves, plays a night where the set time falls in deep
  sleep and the window wakes Puff in light sleep, then asks for the
  window (Off or Night setup's lengths). The night act runs 8 s and the
  camera never stops between it and the show (the owner found the
  12 s start slow and the stop a break, 2026-12-09); the studio's
  drawing still plays the old night (Open › An agent can do now). Set alarm saves the wake
  target and the window as Night setup's default and asks for
  notifications; the alarm itself is set by Start each night, as
  without onboarding (D3 A).
- Built (slice 8): the wave keeps its shape and is laid against the
  user's wake, which sits in its deep valley; the ring is the wave's
  lightest moment in the window (06:38 for 30 minutes before 07:00,
  the window's start for 10 and 20). The films play the window in
  Settings when the step opens; Set alarm saves the targets, then the
  window into Settings' alarm settings (keeping the snooze), then asks
  for notifications unless they are allowed; a failed save stays on
  the step and says so. "iOS asks next." shows only when the system
  will ask. A refusal is kept by the notifications' own "asked" marker:
  asked and not allowed at the nudge step is refused at the alarm
  (R8 A), as onboarding asks nowhere before it.
- Built (slice 10): the nudge, Building your plan and the summary read
  the plan as saved (`GetSleepPlan`: the targets, Settings' window and
  the reminder's lead) and write none of it; unreadable parts are the
  defaults. The nudge's story tells the reminder's real time and bed.
  Allowed on the nudge, or back from Settings with notifications
  allowed (checked on every resume), the step moves on and Back leaves
  it out; Not now and Continue store nothing. With the window Off the
  summary has no "Smart from" line. The summary lists the reminder while notifications
  are allowed and it is not turned off, and plays `summaryOpens` as it
  opens. Its measured rows follow the watch answer (or a watch found in
  Health) and the microphone asked and not granted (PS1 A): movement
  and sounds from the phone; stages from the watch and sounds from the
  phone; the watch alone; or, with neither, "Nights you add in the
  Journal". The watch is "your Apple Watch" on iOS (answered, or found
  in Health) and "your watch" otherwise.
- With Health allowed and nights in it, the next step shows the averages
  (time asleep, usual bed and wake time), editable, in place of the time
  wheels; without them the wheels are asked. The bed wheel offers 20:00
  to 03:00 and the wake wheel 04:00 to 12:00 (D2b A). A watch found as
  the nights' source answers the watch question (the Health step
  below). With a watch, phone
  measurement is on by default: stages from the watch, sounds from the
  phone, Start sleep stays (D9 A); a refused microphone turns it off.
- The Health step has "Allow Apple Health" ("Allow Health Connect"
  on Android) and Not now: Allow runs `ConnectHealth` and waits for its import, as iOS
  never says whether reading was allowed, then `GetHealthAverages`
  reads the imported nights (health or merged) of the last 30 wake days
  that Insights counts. With fewer than Insights' three, refused, or
  failing, Your sleep so far shows the wheels under the no-history
  banner. Bed and wake are circular means (Insights' `clockRange`)
  rounded to the wheels' five minutes; a mean outside the wheels' times
  shows at the nearer end, and its sheet still says what Health gave.
  "In bed on average" is the gap between the bed and wake shown, the
  goal that is saved, so it follows an edit. A night with stages (light,
  deep or REM, which only a watch or band records) is a watch found;
  connecting again without one asks the Watch step again. The chip
  names the newest night's source. Resumed on Your sleep so far, the
  averages are read again.
- What affects your sleep (stress, snoring, late screens, irregular
  schedule, racing thoughts, temperature, partner, children, pet, noise,
  bathroom breaks, caffeine, alcohol) puts the picked tags first in Night
  setup and their factors first in Insights; a partner, child or pet lets
  the report say a sound may not be the user's.
- The opening, the measuring tour and smart wake are short films that
  advance by themselves; nothing in onboarding skips on a tap and no
  copy mentions skipping (the owner's call, 2026-12-08; the tour's
  small replay hides its "Tap to skip", the report's own replay keeps
  it). Welcome's opening plays each time Welcome shows; its buttons work
  once it ends. The night tour fills the screen under the bar, and its
  end moves straight on to the listening demo (the studio plays the
  three back to back).
- Welcome's opening (O19 B, studio › OpeningWave) is 4.9 s: in the
  dark a line becomes a sound wave, calms, warms and settles on the
  back hill's ridge as the dusk opens; five sparks leave its crests and
  stay as stars; then Puff, the wordmark, the subtitle and the buttons,
  ending on Welcome's usual frame. The ridge is read from the
  panorama's own hill (`panoramaRidge`) through the window the opening
  shows, so the line lands on the hill on any screen; the 390 × 844
  layout scales per axis. It has no haptics (H9 B); the music bed
  plays under it. The top bar's fade comes in as the dark lifts, never
  over the dark it starts on. It plays in full whatever the system's
  reduce-motion setting, as the other films do.
- The dusk panorama has one height per group, so it holds still within
  it and glides only between groups: 230 with Puff at 96 for the five
  questions, 150 with Puff at 72 for consent, Health and Your sleep so
  far. On a short screen a taller header gives up height, Puff shrinking
  with it, so 360 stay for the step under it: Sign in's 420 is 307 on a
  667-high iPhone SE, its title and line shown. The owner's onboarding
  findings and the steps after an account passed the simulator check on
  a 402 × 874 and a 375 × 667 iPhone (2026-12-09), the paywall
  scrolling its plans on the SE. Every step's content scrolls and its buttons stay pinned at the
  bottom, 16 above the bottom inset (`BottomActions`), as do the
  paywall's button, billed amount and links; an ask panel reaches the
  screen's bottom with its buttons in that place.
- Building your plan (P2 A, `GetPlanLines`, `planLines`) turns the
  person's own answers into the plan, one line at a time, every value
  computed from their data: wake and goal → the bed (wake − window −
  goal) and the lights out 15 minutes before it; the reasons and
  factors picked → "your report watches" them ("Understanding my
  sleep" is no concern; snoring picked twice is named once; three are
  named, the rest counted); the room's resting level → sounds noted
  above it + 15 dB, the margin forge_night_capture cuts a night's sounds
  at (`nightSoundsAbove`; the canvas drew +10 as an example); Health's
  nights with stages → their count, mean time asleep and what is left
  to the goal ("Apple Watch" on iOS, "Health Connect" on Android); the
  sunrise of the next wake at a place found by location → the smart
  window, or the wake with the window Off. Only the lines the person
  has show: no room line without a measured level or with the
  microphone refused, no watch line without staged nights, no sunrise
  line at the time zone's estimate or in polar day or night. A line
  arrives every 1.05 s from 0.4 s, works 0.8 s (its digits roll into
  place, its bar fills, an arc turns), then is ticked with a light tap
  (`PlanRow`): five lines take about 5.7 s. See my plan works once the
  last line is ticked, at once when nothing could be read.
- Sex (female, male, not said) and age (a wheel of 16 to 99, the
  terms' minimum age, or not said; kept as the birth year so it stays
  true) compare the user with people of the
  same sex and age band in Insights; they are kept in `profile` and never
  leave the user's own data.
- "Agree and continue" saves analytics consent through forge_account
  first (so `ConsentCubit` applies it and the user document exists), then
  `healthConsent` with its text's version (`healthConsentVersion`; raise
  it when the text changes) at the server time; the rules keep a stored
  one unchanged unless a new one is stamped. The profile is written only
  after it, whole; sex or age not said is left out of it. These
  `firestore.rules` are deployed to dev, to prod with the release.
- The consent step has no other way on: until the consent is recorded
  the flow stays on it, and a failed write says so and lets Agree be
  tried again. Back still returns to Age.
- The questions: reasons and factors may be left empty; Sex and Watch
  need a pick, "Prefer not to say" being one; Age's wheel offers 18 to
  99 and starts at 31. The device's answers keep "not said" and which
  watch was picked; the profile has only `sex` female or male and
  `wearable`. Continue on Your sleep so far saves the targets: the goal
  is wake − bed across midnight, held to 4–12 h, so the wheels'
  extremes give 4 h or 12 h rather than the gap. The profile is written
  once the watch is known (the Watch step, or Your sleep so far when
  Health found a watch), without holding the flow, as offline the write
  waits for the network; the consent write does hold it.
- A profile write is marked due on the device (`settings`, key
  `profilePending`, the uid) before it starts and unmarked once it
  succeeds, so one that fails or never ends (the app killed offline) is
  retried at launch once someone is signed in and at every return to the
  foreground, from the answers on the device, until it succeeds. A mark
  for another uid (a sign-in to another account) or answers that make no
  profile drop it. The mark is the device's: not backed up, cleared with
  the phone when the account is deleted.
- Chips tick through `OnboardingMoments` (First mix's theme chips when
  the picked theme changes); the wheels tick through `GnWheelColumn`'s
  own `SelectionTick` on the app's haptics, so the Haptics switch covers
  both. Choice rows (What brings you here, Sex, Watch) are silent, as
  the studio draws them.
- Answers set the targets and the default source, and are kept in
  `settings` and the user's `profile`. The sleep goal is the time between
  the usual bed and wake times, so it is not asked. Settings opens with
  a Sleep section (D10 A): Sleep goal on a duration wheel, Wake up by on
  a time wheel, and the computed bed (wake − smart window − goal)
  read-only; a Haptics section with one switch sits between Alarm and
  Notifications. Settings' goal wheel offers 4 to 12 hours, its wake
  wheel 04:00 to 12:00 (pulled back at the ends; `SaveSleepTargets`
  refuses anything else); each sheet saves with Save. The onboarding
  questions clamp the goal they compute from bed and wake into 4 to 12
  hours before saving it through `SaveSleepTargets`. Everything that
  shows or counts with the targets follows them at once: the Bed row,
  Tonight, Sleep mode, the bedtime reminder and Insights (sleep debt);
  a night's score reads them when it is saved.
- A refused permission degrades one thing and is said so: no microphone
  means no phone measurement, no notifications means the alarm
  rings only with the app open, without Stop on the locked phone.
- The flow resumes where it stopped. "I already have an account" on the
  first step leads to sign-in; once signed in, the remaining questions
  are skipped, the profile and targets come from the account, and the
  paywall follows (Restore for a subscriber), then Tonight (D8 A).
- Sign-in comes before the paywall and cannot be skipped: Apple on iOS,
  with email and "I already have an account" in small text.
- Sign in with Apple (iOS) and Continue with Google link the guest from
  the step itself, Google the only main button on Android (SI1 B); an
  Apple or Google ID that already has an account asks before signing in
  to it instead ("Use your existing account?", the app's wording, also
  on the email page). Email opens the app's email page (creating an
  account links the guest; "I already have an account" opens it in
  sign-in mode, with Apple and Google above the form, SI3 A). Whether a sign-in linked
  the guest is told by the uid: the same uid as the guest the flow began
  with, now in an account. A link writes the profile again under that
  uid (once, not on a retry); a sign-in to another account writes
  nothing to it, so its profile stays, and the device keeps its answers
  and targets until feature 16 restores the account's. A link from
  Welcome's "I already have an account" made a new account, which has
  answered nothing and agreed to no consent: the questions go on from
  Welcome, consent included, rather than skipping to the paywall (SI2 A,
  the owner's pick).
- The shell: onboarding has three stages kept on the device
  (`settings`, key `onboarding`, with its step and answers): its steps,
  the paywall, done. Sign-in ends the steps and moves to the paywall
  stage; only passing the paywall marks it done, so a relaunch between
  sign-in and the paywall returns to the paywall, which marks it done
  once the user is entitled (`spec/paywall.md`). The router waits on the splash
  until auth and the stage are known (an unreadable stage counts as the
  steps), opens a launch check-in first, then home once done, then
  Sleep mode for a night running at launch (installs with nights, D1 B),
  then the stage's own page; before done only that page, the check-in,
  that night's Sleep mode and the report open. A new user stays where
  they are until done, so a sign-in to another account does not restart
  it. Already in an account (not a guest), the sign-in buttons end the
  steps at once, which is also how a failed end is retried.
  The steps shown follow what is known: Watch is left out when Health
  found a watch, the bedtime nudge when notifications are allowed (read
  again after the alarm step), the location ask when location is
  allowed. The chapters are `ChapterBackdrop` with
  each step's panorama place, height and Puff size as the studio draws
  them. Each step is its own file under
  `lib/features/onboarding/presentation/steps/`, a stub until its slice
  builds it; haptics go through `OnboardingMoments`, which plays each
  moment as its `HapticMoment` on `Haptics` (`HapticOnboardingMoments`),
  so the Haptics switch covers them; building the plan plays a light
  tap as each line is ticked (`OnboardingMoment.planRow`, P2 A).
- Haptics carry the flow's moments, sparingly and in time with what is
  seen and heard: the films' key beats (the rings from the phone, Puff
  waking in light sleep), a soft tick when the listening demo's level
  crosses 60 dB (at most every 2 s; H4′ A), an orb landing in the
  sounds ring, wheel ticks, each line of the plan as it is ticked.
  Never on every tap; off with the system's haptics setting on Android,
  and with the app's own Haptics switch in Settings (Apple's HIG asks for
  one; Core Haptics is not documented to follow System Haptics).
  Picked in `design/decisions.md` (Onboarding haptics). Custom patterns
  play through `forge_haptics`, a thin forge package over haptic_kit
  that plays the moments an app names (the owner's call); it is checked
  on both platforms first: the system haptics setting, timing, and the
  fallback on a budget Android phone. Recording silences haptics unless
  the audio session allows them (`allowHapticsAndSystemSoundsDuringRecording`
  defaults to false; the app sets it true), and Apple's HIG warns that
  vibrations can disturb the microphone; the level readout holds for about 300 ms after each tick
  so the tick's own vibration is not read as sound.
  On an Android phone without amplitude control a continuous pattern
  plays as one tap at its start (a `forge_haptics` fallback), not a
  flat buzz. The onboarding's mute button silences the music only.
- The haptic map is coded as `HapticMoment`s
  (`lib/features/haptics/domain/haptic_moments.dart`), each played by
  `Haptics` as `design/canvas/onboarding.html` (Desenler) draws it; a
  step binds one with `haptics.play(...)`. Ready-made taps: selection
  for wheel rows, chips, the mood slider's stops and the listening
  demo's soft tick (H4′ A, timed by `LoudTickGate`); light for the
  tour's rings and landing sounds, each ask sliding up and each plan
  line ticked. The Haptics
  switch is the `haptics` row of `settings`, on until switched off and
  when unreadable; `HapticsSwitchFollower` turns the player on and off
  with it, read once before the app shows, so it silences the wheels and
  the mood slider too. Widgets
  reach `Haptics` through `HapticsScope` above the app.
- The whole flow is an animated scene with a calm music bed that starts
  on its own, plays even with the silent switch on (D6 B, the owner's
  call against Apple's HIG), and has a mute button on every step. It
  fades out as the listening demo's microphone opens and back when the
  step ends (D5 A). The bed is the saved mix, Night garden until one is
  saved (D7 C).
- The bed is `MusicBedCubit` (`lib/features/music_bed`), one for the
  whole flow: `start`, `fadeOut` and `fadeIn` around the listening demo
  (await `fadeOut` before the microphone opens), `setMuted`, `stop`.
  Its plays and stops run one after another, so a stop never overtakes
  a play still starting. It plays through `forge_soundscape` (fade in
  2 s, out 1 s) with an iOS `playback` session given up on every stop
  and set back to `soloAmbient`, so other apps' audio resumes and the
  listening demo restores no playback session. It is silent while
  muted and in the background; while a night records it neither plays
  nor touches the session. The mute lasts for the flow, not across
  launches. The onboarding page starts the bed as it opens, on whichever
  step the flow resumes, and the bed stops as the page goes when the
  steps end for the paywall (a sign-in pushed over the flow keeps it);
  the onboarding's paywall starts the bed again with its music button
  (the owner's call, 2026-12-07), keeping the mute the flow left.
  The music button's bars move while the bed
  is heard (not during the listening demo); muted, they go and the
  button dims. Every step shows the bars beside the button, as the
  studio's IconButton defines it, though the tour frames draw the
  speaker alone (the owner's call, 2026-12-07). `PlayMusicBed` plays
  the saved mix with no timer through the Sounds tab's one
  `SoundscapePlayer`.
- The flow starts once the main theme is on the device (DL1 A, DL2 B,
  `MainSoundsGate`): already there, nothing shows; else the opening
  holds on its first frame while its flat line fills with the bytes
  landed, "Gathering the night's sounds" under it after 2 s, and the
  opening plays with the bed once it lands. A failure dims the line and
  shows a StatusView with no art and Try again: "Sounds need a
  connection" when the connection failed, "The sounds could not load"
  when Storage answered without them (no catalog, refused). It also
  tries again by itself every 30 s while it shows and when the device
  moves from no network to one (from what it had at the start). The bed starts
  only then. A guest is signed in before the onboarding (the router
  keeps the splash until then), so the gate's reads pass `storage.rules`.
- A listening step asks for the microphone in context, then (L5 A, the
  owner's pick over D4) shows "Let's listen to your room" over the ring
  of O14 A: Puff, the pulses and the four sounds a night tells apart on
  the ring (Snoring above, Cough right, Talking below, Noise left), each
  lit while it is heard; under it the live level alone ("52 dB", 46 pt)
  and the card "Your room rests at 31 dB", the room's resting level,
  also drawn as a green dashed ring around Puff. No line names the
  sound: the lit kind tells it. The decibels are the microphone's level
  as an approximate dB, not a calibrated measurement. Refused, the line
  says so, the kinds stay dark and the level is a dash.
- The listening demo (`ListeningStepCubit`, `ListeningRing`): dB is the
  microphone's dBFS + 94 (`roomDbOffset`), never below 0, an estimate
  chosen so the nights' default noise floor (-60 dBFS) reads as a quiet
  bedroom's 34 dB and speech nearby as about 60. The readout follows
  `NightCapture.listen()`, about three times a second. The room's
  resting level is the lowest tenth of the readings shown (as the
  nights' noise floor counts it), live once there is a reading. A kind
  stays lit 2 s after it was last heard. Noise lights at a reading
  `nightSoundsAbove` (15 dB) over the resting level, as a night notes a
  sound, on both platforms. On iOS (LC) Snoring, Cough and Talking
  light whenever `listen()`'s moment names them (the morning pass's
  classifier, at its 0.6 threshold), the readout held after a tick
  included; Android has no live classifier until the app's own model
  (feature 21), so only Noise lights there.
  Continue is always there, pinned under the scrolling content
  (`StepLayout`): it closes the microphone and keeps the resting level
  in the answers (`roomRestDb`) for Building your plan. The step awaits `MusicBedCubit.fadeOut` (the flow's, read from
  the widget tree; none, no hand-off) before `listen()`, and fades the
  bed in once the listening's cancel has completed: done, refused,
  failed or the step left. The microphone also closes in the
  background and opens again on return; refused, a return with the
  microphone allowed in Settings listens at once. Allow microphone goes
  through `AllowMicrophone`, so once the system no longer asks it opens
  the app's settings; the step therefore opens on the refusal when the
  system no longer asks (`MicrophoneBlocked`: on Android not after a
  first refusal), on a resumed onboarding or after Back. A failure other than a refusal (`alreadyRunning`,
  `audioUnavailable`, a failed ask) keeps the ask with an error
  snackbar (Try again) and a Continue under it; the studio draws no
  such state. On Android the ask is `forge_night_capture`'s
  `requestMicrophone()` (`RECORD_AUDIO`), as on iOS.
- Phone measurement (D9 A) is not stored: it is on when a watch is worn
  and the microphone is not refused (`MicrophoneRefused`), derived where
  Tracked night needs it (`GetMeasurement`, read by Tonight), so a refusal in the listening demo or later
  turns it off and allowing the microphone turns it back on.
- A sounds step lets the person build a mix by touching layers in the
  scene; the same interaction is the Sounds tab's main page.
- The music bed is the main theme (Night garden). On the sounds step it is the
  picked theme and its layers are already in the ring, so the user sees
  what has been playing; the same theme chips as the Sounds tab switch
  it, a change is heard at once, plays on for the rest of onboarding and
  is saved as the first mix.
