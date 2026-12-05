import '../../../core/mascot/puff.dart';
import '../../../core/scene/night_scene.dart';

/// What Tonight shows at a moment: the scene's phase, Puff's state, the
/// greeting and the day.
class TonightMoment {
  factory TonightMoment.at(DateTime time) {
    // Until the user has a plan (feature 7): to bed at 23:00, up at 07:00.
    final phase = scenePhaseAt(
      time.hour * 60 + time.minute,
      bedtime: 23 * 60,
      wake: 7 * 60,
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
