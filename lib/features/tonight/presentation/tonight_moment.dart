import 'package:forge_sleep/forge_sleep.dart';

import '../../../core/mascot/puff.dart';
import '../../../core/scene/night_scene.dart';
import '../../night/domain/night.dart';
import '../../night/domain/sleep_targets_repository.dart';

/// The night Tonight speaks of as last night at [now]: today's, or
/// yesterday's while the night after it has not reached its wake window
/// (from an hour before the wake target).
Night? lastNight(DateTime now, SleepTargets targets, List<Night> nights) {
  final beforeWake = now.hour * 60 + now.minute < targets.wakeTime - 60;
  final day = DateTime.utc(now.year, now.month, now.day - (beforeWake ? 1 : 0));
  return nights.where((n) => n.day == day).firstOrNull;
}

/// Whether Tonight shows last night's card instead of tonight's plan: from
/// an hour before the wake target until 18:00, when today has a night.
bool showsLastNight(DateTime now, SleepTargets targets, List<Night> nights) {
  final minute = now.hour * 60 + now.minute;
  final today = DateTime.utc(now.year, now.month, now.day);
  return minute >= targets.wakeTime - 60 &&
      minute < 18 * 60 &&
      nights.any((n) => n.day == today);
}

/// What Tonight shows at a moment: the scene's phase, Puff's state, the
/// greeting and the day.
class TonightMoment {
  factory TonightMoment.at(DateTime time) {
    // Until the user has a plan (feature 7): the default targets.
    final phase = scenePhaseAt(
      time.hour * 60 + time.minute,
      bedtime: defaultSleepTargets.bedTime,
      wake: defaultSleepTargets.wakeTime,
    );
    return TonightMoment._(
      phase: phase,
      puff: switch (phase) {
        ScenePhase.dusk || ScenePhase.night => PuffState.sleepy,
        ScenePhase.dawn => PuffState.waking,
        ScenePhase.day => PuffState.idle,
      },
      greeting: switch (time.hour) {
        >= 5 && < 12 => 'Good morning',
        >= 12 && < 18 => 'Good afternoon',
        _ => 'Good evening',
      },
      weekday: _weekdays[time.weekday - 1],
    );
  }

  const TonightMoment._({
    required this.phase,
    required this.puff,
    required this.greeting,
    required this.weekday,
  });

  static const _weekdays = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  ];

  final ScenePhase phase;
  final PuffState puff;
  final String greeting;
  final String weekday;
}
