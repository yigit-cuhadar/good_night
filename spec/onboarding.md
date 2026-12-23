# Onboarding

## The flow

- Order (`OnboardingStep`): Welcome; what brings you here; what affects your
  sleep; sex; age; consent; Health; your sleep so far; whether a watch is worn
  to bed; the tour's night film; the listening demo; smart wake with tonight's
  alarm; the tour's morning film; the first mix; the bedtime nudge; location;
  building the plan; the plan summary; sign-in. The paywall follows on its own
  route, last because the trial is required, with the trial step in front of
  its plans (below).
- Steps are left out by what is known: Watch when Health found one, the nudge
  when notifications are allowed (read again after the alarm step), location
  when it is allowed. Where Health gives averages, Your sleep so far shows
  them in place of the wheels.
- Everyone goes through it once, an install that already has nights too; its
  nights stay.
- A permission is asked in the step that uses it: the step tells its story
  first, and the ask appears when it ends. Health, location and the reminder
  have Not now, which moves on and asks nothing. The microphone and the alarm
  have none, as recording and waking are what the app is for and the system's
  prompt can still refuse.
- A refused permission degrades one thing, and the app says so: no microphone
  means no phone measurement; no notifications means no Snooze and Stop on the
  locked phone.
- The films (Welcome's opening, the tour, smart wake) advance by themselves.
  Nothing in onboarding skips on a tap and no copy mentions skipping, and they
  play in full whatever the system's reduce-motion setting (the owner's
  choices). Only the report's own replay can be skipped.

## Stages and routing

- The `settings` row `onboarding` keeps the stage (the steps, the paywall,
  done), the step and the answers, and the flow resumes there. Sign-in ends
  the steps; only passing the paywall marks it done, so a relaunch between the
  two returns to the paywall, which marks it done once the user is entitled.
- The trial step (`TrialNightsStep`) lives on the paywall's route, from the
  plans it loads: only in onboarding, when the preselected plan's trial is
  longer than a day and no win-back replaces it. Its nights are the trial's
  days counted from today, the reminder on the paywall's reminder day (night
  N − 1, none for two nights or fewer); with
  notifications refused that row sends to Settings, as the paywall's does
  (`trialRemindsWith`). Its button opens the plans and keeps
  `trialStepSeen` in the row, so a relaunch opens the plans. Until that flag
  is read the paywall shows nothing; a failed load shows the paywall's own
  failure. Signing in again past the steps, or owing the consent there,
  writes the stage afresh, so the step shows once more.
- The router waits on the splash until auth, the stage and what the launch
  found (a check-in, a running night) are read, for the latter at most 10
  seconds: read later, it opens nothing. An unreadable stage counts as the
  steps. It opens a launch check-in first, then home once done, else Sleep mode
  for a night running at launch, else the stage's own page, and neither of the
  launch's again once a page showed. Before done only that page, the check-in,
  that night's Sleep mode and the report open.
- Signing out moves once: `AuthCubit` keeps showing the old account until the
  next guest exists, and the store meanwhile answers for nobody, which is no
  lapse, so the router holds the page (`isUserChanging`) and then goes to the
  new guest's (Sign-in, below), or to Could not start when none was created.
  A session Firebase ends during a night moves nothing until Sleep mode is
  left, as that page runs the smart wake and the alarm.
- In the steps a new user stays where they are, so a sign-in to another
  account does not restart the flow. With the user already in a verified
  account, the sign-in buttons end the steps at once, which is also how a
  failed end is retried.

## Questions and the profile

- Reasons and factors may be left empty. Sex and Watch need a pick, "Prefer
  not to say" being one. Age offers 16 to 99, 16 being the terms' minimum, and
  is kept as the birth year so that it stays true.
- Picked factors that are tags come first in Night setup and in Insights'
  factors (`spec/insights-and-factors.md`). Sex, birth year and the other
  answers are only stored and named in the plan.
- `profile` is written whole, and only after the consent. It leaves out a sex
  or age not said and has only `wearable` for the watch; the device's answers
  keep "not said" and which watch was picked. It never leaves the user's own
  data.
- It is written once the watch is known, without holding the flow, as offline
  the write waits for the network. The write is marked due on the device first
  (`profilePending`, with the uid) and unmarked once it succeeds; a due one is
  retried at launch once someone is signed in and at every return to the
  foreground. A mark for another uid, or answers that make no profile, drop it.

## Consent

- "Agree and continue" saves the analytics consent through `forge_account`
  first, so that `ConsentCubit` applies it and the user document exists, then
  `healthConsent` with its text's version at the server time. Raise
  `healthConsentVersion` when the text changes; the rules keep a stored
  consent unless a new one is stamped.
- Agree comes only once the text's end has been on screen
  (`ReadFirstLayout`), so a longer text needs no layout change. An ask taller
  than half the screen (the largest text sizes) stands after the text.
- There is no other way on: until the consent is recorded the flow stays on
  the step, and a failed write says so and lets Agree be tried again. Back
  still returns to Age.

## Health, sleep so far and the targets

- Allow runs `ConnectHealth` and waits for its import, as iOS never says
  whether reading was allowed. Then `GetHealthAverages` reads the imported
  nights of the last 30 wake days that Insights counts. With fewer than three,
  refused or failing, Your sleep so far shows the wheels. Resumed there, the
  averages are read again.
- Bed and wake are circular means (Insights' `clockRange`), rounded to the
  wheels' five minutes. A mean outside the times offered shows at the nearer end, and
  its sheet still says what Health gave.
- A night with stages means a watch or band was found, which answers the Watch
  question; connecting again without one asks it again.
- The sleep goal is not asked: it is the time between the usual bed and wake,
  held to 4 to 12 hours. "In bed on average" is that same gap, so it follows
  an edit. Continue saves the targets.
- The bed can be 20:00 to 03:00 and the wake 04:00 to 12:00; the wheels turn
  past them, and Save or Continue is then off (`spec/alarm.md`). In
  Settings the goal offers 4 to 12 hours and the bed is read-only;
  `SaveSleepTargets` refuses anything outside. All that shows or counts with
  the targets follows them at once; a night's score reads them when the night
  is saved.
- Phone measurement is derived, never stored (`GetMeasurement`): with a watch
  it is on unless the microphone is refused (stages from the watch, sounds
  from the phone), so a refusal turns it off and allowing turns it back on.

## Listening demo

- The decibels are an estimate, not a calibrated measurement: dBFS + 94
  (`roomDbOffset`), never below 0, so that the nights' default noise floor
  reads as a quiet bedroom's 34 dB and speech nearby as about 60.
- The room's resting level is the lowest tenth of the readings shown, as the
  nights' noise floor counts it. Continue keeps it in the answers
  (`roomRestDb`) for Building your plan.
- A kind stays lit for 2 s after it was last heard. Noise lights
  `nightSoundsAbove` (15 dB) over the resting level, the margin at which
  `forge_night_capture` cuts a night's sounds. iOS also lights Snoring, Cough
  and Talking as `listen()` names them; Android has no live classifier, so
  only Noise lights there.
- The step awaits `MusicBedCubit.fadeOut` before `listen()` opens the
  microphone, and fades the bed in once the listening's cancel has completed:
  done, refused, failed or left. The microphone also closes in the background
  and opens again on return.
- Allow goes through `AllowMicrophone`, so once the system no longer asks it
  opens the app's settings. The step then opens on the refusal
  (`MicrophoneBlocked`; on Android not after a first refusal), and a return
  with the microphone allowed listens at once. A failure other than a refusal
  keeps the ask, with Try again and a Continue.

## Smart wake and tonight's alarm

- One step tells how sleep comes in waves, shows the window waking Puff in
  light sleep, then asks for the window (Off or Night setup's lengths). The
  wave is laid against the user's own wake, and the ring is its lightest
  moment in the window.
- Set alarm saves the targets, then the window into Settings' alarm settings,
  keeping the snooze, then asks for notifications unless they are allowed; a
  failed save stays on the step and says so. The alarm itself is set by Start
  each night.
- "iOS asks next." shows only when the system will ask.

## Bedtime nudge

- Its story uses the reminder's real time and bed. Not now and Continue store
  nothing. Once notifications are allowed, here or back from the system's
  settings, the step moves on and Back leaves it out.
- What it shows when they were refused at the alarm step is in
  `spec/reminders.md`; the location step is in `spec/sun-times.md`.

## Building your plan and the summary

- Both read the plan as saved (`GetSleepPlan`) and write none of it;
  unreadable parts are the defaults.
- Every line and value comes from the person's own data (`GetPlanLines`,
  `planLines`), and only the lines they have show:
  - wake and goal give the bed (`spec/alarm.md`), with lights out 15 minutes
    before it;
  - reasons and factors give "your report watches": three named, the rest
    counted, snoring named once, "Understanding my sleep" never;
  - the resting level gives the level above which sounds are noted; not
    without a measured level or with the microphone refused;
  - Health's nights with stages give their count, mean time asleep and what is
    left to the goal;
  - the next sunrise at a place found by location gives the smart window, or
    the wake with the window Off; not from the time zone's estimate nor in
    polar day or night.
- See my plan works once the last line is ticked, at once when nothing could
  be read.
- The summary's measured rows follow the watch answer (or a watch found in
  Health) and the microphone: movement and sounds from the phone; stages from
  the watch and sounds from the phone; the watch alone; or "Nights you add in
  the Journal". The watch is "your Apple Watch" on iOS when answered or found,
  else "your watch". The reminder is listed while notifications are allowed
  and it is not turned off.

## Sign-in

- It cannot be skipped. iOS leads with Apple, Android with Google; email opens
  the app's email page, which stays over the flow, busy, until the flow knows
  where it leads: the router then goes on from it, or it closes on the step
  that follows. Going back while a sign-in runs closes only the page or the
  step: the flow leads on all the same once the account arrives. Only a guest
  linked on an earlier step stays there, and Continue then leads on past the
  sign-in step. Not verified yet, an account stays too, and every sign-in
  button opens Check your email; another account is reached by signing out
  there.
- Apple and Google link the guest from the step itself. An ID that already has
  an account asks "Use your existing account?" instead of linking.
- Whether a sign-in linked the guest is told by the uid: the same as the
  flow's guest, now in an account. A link writes the profile again under that
  uid, once. A sign-in to another account writes nothing to it: its profile
  stays, and the first backup run brings its settings
  (`spec/account-and-backup.md`).
- "I already have an account" on Welcome leads to sign-in. For an existing
  account the remaining questions are skipped and the paywall follows. A link
  from there made a new account, which has agreed to nothing: the questions go
  on from Welcome, consent included.
- Any account signed in to in the flow, existing or linked, at any stage,
  whose `healthConsent` is read as not saved owes the consent
  (`consentOwedBy`, its uid, kept with the stage unchanged; another user
  ignores it): the router opens only its step, entitled or not, after a launch
  check-in or a running night; no Back. The step then has the paywall's
  Account link (sign out, which reopens the flow for the new guest at
  sign-in past the steps, else at Welcome; or Delete account). Agreeing clears it and leads on to the paywall, or home
  when done and entitled, leaving the account's profile and targets alone. A
  read that fails (offline) goes on.
- Past the steps home and the paywall are open to that account, so the router
  holds it at sign-in from before the sign-in until the flow has ended
  (`consentUnread`), and it is kept as owing the consent until the answer is
  read. A launch reads it first, for 3 s at most, and asks unless it was
  given. An account whose email is not verified yet opens at sign-in instead,
  once a reload, 3 s at most too, has not found it verified in the browser.
- A guest past the steps (signed out from Settings or the paywall's Account,
  or lapsed) cannot subscribe: the router opens the steps at sign-in, after a
  sign-out without waiting for the store, and the stored stage stays, so an
  entitlement that comes back lets a done guest home. Signed in there, the
  flow leads on as above; a reinstalled subscriber signs in, then restores on
  the paywall.

## Layout

- Every step's content scrolls with its buttons pinned at the bottom
  (`BottomActions`, `StepLayout`), the paywall included.
- The dusk panorama keeps one height within a group of steps and glides only
  between groups. On a short screen the header gives up height, Puff shrinking
  with it, so that 360 stay for the step under it.
- Welcome's opening lands its line on the panorama's own hill
  (`panoramaRidge`), so it fits any screen. It has no haptics.

## Haptics

- Every haptic is a `HapticMoment`
  (`lib/features/haptics/domain/haptic_moments.dart`) played by `Haptics`;
  onboarding's go through `OnboardingMoments`, the wheels through
  `GnWheelColumn`. All obey Settings' one Haptics switch, on until switched
  off and when unreadable.
- They mark the flow's moments in time with what is seen and heard, never
  every tap. Choice rows (reasons, sex, watch) are silent.
- The switch exists because Apple's HIG asks for one and Core Haptics is not
  documented to follow System Haptics; Android's own haptics setting turns
  them off there.
- Recording silences haptics unless the audio session sets
  `allowHapticsAndSystemSoundsDuringRecording`, as the app does. The level
  readout holds for about 300 ms after each tick, so that the tick's own
  vibration is not read as sound; the demo ticks at 60 dB at most every 2 s
  (`LoudTickGate`).
- An Android phone without amplitude control plays a continuous pattern as one
  tap at its start (`forge_haptics`).

## Music bed

- `MusicBedCubit` (`lib/features/music_bed`) is one for the whole flow. It
  plays the saved mix, the main theme until one is saved, with no timer,
  through the Sounds tab's one player (`spec/soundscapes.md`).
- It starts on its own and plays even with the silent switch on (the owner's
  choice, against Apple's HIG), with a mute button on every step. The mute
  silences the music only and lasts for the flow, not across launches.
- Its plays and stops run one after another, so a stop never overtakes a play
  still starting. It is silent while muted and in the background; while a
  night records it neither plays nor touches the audio session. Every stop
  gives the `playback` session up, so other apps' audio resumes.
- It stops when the steps end for the paywall, which starts it again, keeping
  the mute; the trial step, on the paywall's route, plays it the same way. A sign-in page pushed over the flow keeps it.
- The flow and the bed start once the main theme is on the device
  (`MainSoundsGate`): until then the opening holds on its first frame, filling
  with the bytes landed. A failure shows Try again and is retried every 30 s
  and when the device gets a network: "Sounds need a connection" when the
  connection failed, "The sounds could not load" when Storage answered without
  them. The router signs a guest in before onboarding, so these reads pass
  `storage.rules`.
