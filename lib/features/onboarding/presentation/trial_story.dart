import '../../../core/l10n/l10n.dart';
import '../domain/onboarding_moments.dart';

/// The trial step's timing (TR A), in seconds: the moons light in turn,
/// each row fades and rises in as its moon lights, and Continue comes
/// last, about four seconds in for a week.
class TrialStoryTiming {
  TrialStoryTiming(this.nights)
    : spacing = nights > 1
          ? (_moons / (nights - 1)).clamp(0, _most).toDouble()
          : _most;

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

  /// Continue fading in.
  static const action = .4;

  /// Seconds into the step that moon [i] (from 0) starts to light.
  double moonAt(int i) => first + spacing * i;

  /// How many moons are lit [seconds] in, from 0 to [nights], moon i
  /// lighting while it goes from i to i + 1.
  double litAt(double seconds) =>
      ((seconds - first) / spacing).clamp(0, nights).toDouble();

  /// The moons each row of [TrialStoryText.rows] lights with: tonight's,
  /// the reminder's and the last.
  List<int> get rowMoons => [0, nights - 2, nights - 1];

  /// How far row [row] has come in [seconds] in, 0 to 1.
  double rowShown(int row, double seconds) =>
      ((seconds - moonAt(rowMoons[row])) / TrialStoryTiming.row)
          .clamp(0, 1)
          .toDouble();

  /// When Continue starts to fade in: once the last moon is lit.
  double get actionAt => moonAt(nights) + .2;

  /// Until Continue is all there.
  double get done => actionAt + action;

  /// How far Continue has faded in [seconds] in, 0 to 1.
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
/// tonight as night 1: the reminder the night before the last, the plan
/// starting after the last. Without [reminds] (notifications refused) the
/// reminder's row sends the user to Settings for the date instead.
class TrialStoryText {
  const TrialStoryText({
    required this.l10n,
    required this.nights,
    required this.reminds,
  });

  final AppLocalizations l10n;
  final int nights;
  final bool reminds;

  int get _reminder => nights - 1;

  String get title => l10n.onboardingTrialTitle(nights);

  String get first => l10n.onboardingTrialTonight;

  String get bell => l10n.onboardingTrialNight(_reminder);

  String get last => l10n.onboardingTrialNight(nights);

  List<TrialRow> get rows => [
    (
      night: 1,
      title: l10n.onboardingTrialOpensTitle,
      line: l10n.onboardingTrialOpensLine,
    ),
    reminds
        ? (
            night: _reminder,
            title: l10n.onboardingTrialReminderTitle(_reminder),
            line: l10n.onboardingTrialReminderLine,
          )
        : (
            night: _reminder,
            title: l10n.onboardingTrialNight(_reminder),
            line: l10n.onboardingTrialCheckDate,
          ),
    (
      night: nights,
      title: l10n.onboardingTrialPlanTitle(nights),
      line: l10n.onboardingTrialPlanLine,
    ),
  ];
}
