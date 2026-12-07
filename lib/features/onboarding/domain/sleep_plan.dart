import 'package:forge_core/forge_core.dart';

import '../../alarm/domain/alarm_plan.dart';
import '../../alarm/domain/alarm_settings.dart';
import '../../night/domain/sleep_targets.dart';
import '../../reminder/domain/bedtime_reminder_plan.dart';

/// The plan onboarding builds and sums up: the targets, Settings' smart
/// window and the bedtime reminder, as saved. Minutes are after local
/// midnight.
class SleepPlan extends Equatable {
  const SleepPlan({
    required this.targets,
    required this.window,
    required this.lead,
    required this.reminderOn,
  });

  final UserTargets targets;

  /// [AlarmSettings.off] for no smart window.
  final Duration window;

  /// How long before the bed time the reminder comes.
  final Duration lead;

  /// Whether the bedtime reminder will come: notifications are allowed
  /// and the reminder is not turned off.
  final bool reminderOn;

  bool get smart => window != AlarmSettings.off;

  /// The computed bed: wake − window − goal.
  int get bedTime => targetBedTime(targets, window);

  /// When the smart window opens.
  int get smartFrom => (targets.wakeTime - window.inMinutes) % (24 * 60);

  /// The reminder's clock time, whether it is on or not.
  int get reminderAt => reminderTime(bedTime, lead);

  @override
  List<Object?> get props => [targets, window, lead, reminderOn];
}
