import '../../../core/mascot/puff.dart';
import '../../../core/scene/night_scene.dart';
import '../../night/domain/sleep_targets_repository.dart';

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
