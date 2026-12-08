import 'package:forge_core/forge_core.dart';

import '../../alarm/domain/alarm_plan.dart';
import '../../alarm/domain/alarm_settings.dart';
import '../../night/domain/sleep_targets.dart';
import '../../reminder/domain/bedtime_reminder_plan.dart';
import 'onboarding.dart';

/// The watch worn to bed, as onboarding learned it.
enum PlanWatch {
  none,

  /// Answered Apple Watch, or found as the nights' source in Health.
  appleWatch,

  /// Another watch or band.
  other,
}

/// The watch [answers] give: found in Health, or answered.
PlanWatch planWatchOf(OnboardingAnswers answers) => switch (answers) {
  OnboardingAnswers(watchFound: true) ||
  OnboardingAnswers(watch: WatchAnswer.appleWatch) => PlanWatch.appleWatch,
  OnboardingAnswers(watch: WatchAnswer.other) => PlanWatch.other,
  _ => PlanWatch.none,
};

/// What measures the nights (Studio › PS1 A, D9 A): phone measurement is
/// never stored, it is on unless the microphone was refused.
Measured measuredBy(PlanWatch watch, {required bool microphoneRefused}) =>
    switch ((watch, microphoneRefused)) {
      (PlanWatch.none, false) => Measured.phone,
      (PlanWatch.none, true) => Measured.journal,
      (_, false) => Measured.watchAndPhone,
      (_, true) => Measured.watch,
    };

/// The watch worn and what measures the nights with it.
typedef Measurement = ({PlanWatch watch, Measured measured});

/// What the summary says measures the nights (Studio › PS1 A).
enum Measured {
  /// Movement and sounds from the phone.
  phone,

  /// Stages from the watch, sounds from the phone (D9 A).
  watchAndPhone,

  /// The microphone is off: stages from the watch only.
  watch,

  /// No watch and the microphone off: only the nights added in the
  /// Journal.
  journal,
}

/// The plan onboarding builds and sums up: the targets, Settings' smart
/// window and the bedtime reminder, as saved. Minutes are after local
/// midnight.
class SleepPlan extends Equatable {
  const SleepPlan({
    required this.targets,
    required this.window,
    required this.lead,
    required this.reminderOn,
    this.watch = PlanWatch.none,
    this.microphoneRefused = false,
  });

  final UserTargets targets;

  /// [AlarmSettings.off] for no smart window.
  final Duration window;

  /// How long before the bed time the reminder comes.
  final Duration lead;

  /// Whether the bedtime reminder will come: notifications are allowed
  /// and the reminder is not turned off.
  final bool reminderOn;

  final PlanWatch watch;

  /// The microphone was asked for and not allowed: the phone measures
  /// nothing (D9 A).
  final bool microphoneRefused;

  Measured get measured =>
      measuredBy(watch, microphoneRefused: microphoneRefused);

  bool get smart => window != AlarmSettings.off;

  /// The computed bed: wake − window − goal.
  int get bedTime => targetBedTime(targets, window);

  /// When the smart window opens.
  int get smartFrom => (targets.wakeTime - window.inMinutes) % (24 * 60);

  /// The reminder's clock time, whether it is on or not.
  int get reminderAt => reminderTime(bedTime, lead);

  @override
  List<Object?> get props => [
    targets,
    window,
    lead,
    reminderOn,
    watch,
    microphoneRefused,
  ];
}
