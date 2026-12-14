<p align="center">
  <img src="docs/readme/banner.webp" alt="GoodNight: sleep, gently measured. Your night, explained in the morning." width="100%">
</p>

<p align="center">
  <b>In development</b> · iOS and Android from one Flutter codebase · not in the stores yet
</p>

# GoodNight

GoodNight measures your night and explains it in the morning. Put your
phone on the mattress, or wear your watch to bed. Wake in a light phase,
check in, and read what happened: when you fell asleep, how you slept and
what the room sounded like. Over the weeks, see your patterns and what
moves them.

A small cloud sheep called Puff and a living night garden carry the app:
the scene sets with your sunset and wakes with your sunrise.

## See it move

<p align="center">
  <img src="docs/readme/demo_onboarding.webp" alt="GoodNight's opening: the room's sound settles into the hills, then Puff and the first questions" width="300">
</p>
<p align="center">The opening and the first steps of onboarding, recorded on the iOS simulator.</p>

## Screens

<p align="center">
  <img src="docs/readme/01_tonight.webp" width="24%" alt="Tonight: bedtime, alarm and the evening's sounds">
  <img src="docs/readme/02_setup.webp" width="24%" alt="Before you sleep: phone on the mattress, smart wake window">
  <img src="docs/readme/03_sleep.webp" width="24%" alt="Sleep mode: a dim clock through the night">
  <img src="docs/readme/04_morning.webp" width="24%" alt="Good morning: last night's score at a glance">
</p>
<p align="center">
  <img src="docs/readme/05_report.webp" width="24%" alt="Night report: score, stages and the night's sounds">
  <img src="docs/readme/06_insights.webp" width="24%" alt="Insights: the week's score and time asleep">
  <img src="docs/readme/07_sounds.webp" width="24%" alt="Sounds: a mixer of layered sleep sounds">
  <img src="docs/readme/08_journal.webp" width="24%" alt="Journal: every night by month">
</p>
<p align="center">Drawn by the app's design studio (<code>design/studio.html</code>), the page the code is built from.</p>

## What it does

### The night

Phone on the bed: its movement sensor and microphone give an estimate of
awake, light and deep sleep. With a watch, Apple Health brings in the
watch's stages, REM included, with heart rate, breathing rate and blood
oxygen. Snoring, coughing and talking land on the night's timeline, with
clips to listen to.

### The morning

Set a time and a window: the alarm rings with a rising tone at your
lightest moment in the window, never later than your time. Then a short
replay of the night and the report: a score, stages, time asleep, how long
you took to fall asleep, awakenings and the night's sounds.

### Over the weeks

Insights for the week and the month: score, sleep against your goal,
regularity, sleep debt and stage shares. Tags such as late caffeine,
exercise or stress show how your nights differ with and without them.

### Falling asleep

Layered sounds to mix yourself: rain, wind, fireplace, ocean, night forest,
white, pink and brown noise and soft melodic loops, with a timer that fades
out.

## Status

GoodNight is being built; nothing is in the stores yet. The tracked night,
the report, the alarm, sounds, Health import, Insights, onboarding and the
paywall are merged and run on the iOS simulator and on a real iPhone, where
a full night has been tracked. What is left is tuning the sleep analysis on
real nights, the final sound library, device checks and the store release.
`SPEC.md` holds the exact state.

## How it is built

GoodNight is one of the apps built with
[MobileAppForge](https://github.com/yigit-cuhadar/MobileAppForge), my system
for building Flutter + Firebase apps with AI coding agents. The product
decisions are mine; the agents write, test and review the code and draw the
design studio.

- **Flutter / Dart**: Clean Architecture by feature (`lib/features/*`), Bloc
  and Cubit state, `get_it`, `go_router`.
- **On the device first**: nights live in SQLite (drift) on the phone and
  are backed up to the account; the overnight session runs a full night
  with the phone locked.
- **Sound classification on the device**: snoring, coughing and talking
  are recognized on the phone, with Core ML on iOS. A training pipeline
  (`training/`) releases new models through Firebase Storage and Remote
  Config without an app update.
- **Shared engines**: capture, sleep analysis, the alarm, soundscapes and
  Health import are MobileAppForge packages, reusable by the next app.
- **Firebase**: Auth, Firestore, Storage, Cloud Functions and Remote
  Config, with separate dev and prod projects.
- **Tests and CI**: about 150 test files; GitHub Actions runs format,
  analyze, the tests and the Firestore rules tests on every pull request.

## License

The source is public so it can be read. It is not open source: all rights
are reserved, see [LICENSE](LICENSE).

---

Yiğit Çuhadar · [LinkedIn](https://www.linkedin.com/in/yigitcuhadar/) · [GitHub](https://github.com/yigit-cuhadar)
