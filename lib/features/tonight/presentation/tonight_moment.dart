import '../../../core/mascot/puff.dart';
import '../../../core/scene/night_scene.dart';

/// What Tonight shows at a moment: the scene's phase, Puff's state, the
/// greeting and the day. Until the user has a plan (feature 7), bedtime is
/// 23:00 and wake 07:00.
class TonightMoment {
  factory TonightMoment.at(
    DateTime time, {
    int bedtime = 23 * 60,
    int wake = 7 * 60,
  }) {
    final phase = scenePhaseAt(
      time.hour * 60 + time.minute,
      bedtime: bedtime,
      wake: wake,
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
