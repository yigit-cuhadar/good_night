import '../../../core/l10n/l10n.dart';
import '../domain/onboarding_moments.dart';

/// The trial step's timing (TR A), in seconds: the moons light in turn,
/// each row fades and rises in as its night's moon lights, and the button
/// comes last, about four seconds in for a week.
class TrialStoryTiming {
  TrialStoryTiming(this.nights)
    : assert(nights > 1),
      spacing = (_moons / (nights - 1)).clamp(0, _most).toDouble();

  final int nights;

  /// From one moon starting to light to the next's.
  final double spacing;

  /// Before the first moon lights.
  static const first = .4;

  /// The longest [spacing].
  static const _most = .42;

  /// The time the moons of a long trial share.
  static const _moons = 2.52;

  /// A row fading and rising in.
  static const row = .5;

  /// The button fading in.
  static const action = .4;

  /// Seconds into the step that moon [i] (from 0) starts to light.
  double moonAt(int i) => first + spacing * i;

  /// How many moons are lit [seconds] in, from 0 to [nights], moon i
  /// lighting while it goes from i to i + 1.
  double litAt(double seconds) =>
      ((seconds - first) / spacing).clamp(0, nights).toDouble();

  /// How far the row of [night] (tonight being 1) has come [seconds] in,
  /// 0 to 1: it rises in as that night's moon lights.
  double rowShown(int night, double seconds) =>
      ((seconds - moonAt(night - 1)) / row).clamp(0, 1).toDouble();

  /// When the button starts to fade in: once the last moon is lit.
  double get actionAt => moonAt(nights) + .2;

  /// Until the button is all there.
  double get done => actionAt + action;

  /// How far the button has faded in [seconds] in, 0 to 1.
  double actionShown(double seconds) =>
      ((seconds - actionAt) / action).clamp(0, 1).toDouble();
}

/// Plays [OnboardingMoment.trialNight] as each moon starts to light, once.
class TrialNightTicks {
  TrialNightTicks(this._moments, this._timing);

  final OnboardingMoments _moments;
  final TrialStoryTiming _timing;
  var _played = 0;

  void at(double seconds) {
    while (_played < _timing.nights && seconds >= _timing.moonAt(_played)) {
      _played++;
      _moments.play(OnboardingMoment.trialNight);
    }
  }
}

/// A row of the trial step: the night it marks, what happens, and how.
typedef TrialRow = ({int night, String title, String line});

/// The trial step's words for a trial of [nights] nights, counted from
/// tonight as night 1: the reminder on [reminderNight] (null when the
/// trial is too short for one), the plan starting after the last night.
/// Without [reminds] (notifications refused) the reminder's row sends the
/// user to Settings for the date instead.
class TrialStoryText {
  const TrialStoryText({
    required this.l10n,
    required this.nights,
    required this.reminderNight,
    required this.reminds,
  });

  final AppLocalizations l10n;
  final int nights;
  final int? reminderNight;
  final bool reminds;

  String get title => l10n.onboardingTrialTitle(nights);

  String get first => l10n.onboardingTrialTonight;

  /// Under the bell's moon; null without a reminder.
  String? get bell => switch (reminderNight) {
    final night? => l10n.onboardingTrialNight(night),
    null => null,
  };

  String get last => l10n.onboardingTrialNight(nights);

  /// What the moons say, read as one sentence.
  String get nightsLabel => switch (reminderNight) {
    final night? => l10n.onboardingTrialNightsLabel(nights, night),
    null => l10n.onboardingTrialNightsLabelNoReminder(nights),
  };

  List<TrialRow> get rows => [
    (
      night: 1,
      title: l10n.onboardingTrialOpensTitle,
      line: l10n.onboardingTrialOpensLine,
    ),
    if (reminderNight case final night?)
      reminds
          ? (
              night: night,
              title: l10n.onboardingTrialReminderTitle(night),
              line: l10n.onboardingTrialReminderLine,
            )
          : (
              night: night,
              title: l10n.onboardingTrialNight(night),
              line: l10n.onboardingTrialCheckDate,
            ),
    (
      night: nights,
      title: l10n.onboardingTrialPlanTitle(nights),
      line: l10n.onboardingTrialPlanLine,
    ),
  ];
}
