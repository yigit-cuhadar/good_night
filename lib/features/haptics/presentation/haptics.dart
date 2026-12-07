import 'package:forge_haptics/forge_haptics.dart';
import 'package:material_ui/material_ui.dart';

import '../domain/haptic_moments.dart';

/// Plays the app's [HapticMoment]s on the [HapticPlayer], as the haptic map
/// draws them (`design/canvas/onboarding.html`, Desenler). Silent while
/// Settings' Haptics switch is off ([HapticsSwitchFollower]).
class Haptics {
  const Haptics(this._player);

  final HapticPlayer _player;

  /// Throws [ArgumentError] for a volume outside 0 to 1 or a plan row
  /// outside 0 to [PlanRow.rows] - 1.
  Future<void> play(HapticMoment moment) => switch (moment) {
    SelectionTick() || LoudTick() => _player.tap(HapticTap.selection),
    PhoneRing() ||
    SoundLands() ||
    AskSlidesUp() => _player.tap(HapticTap.light),
    HardRing() => _player.play(hardRing),
    DawnOpens() => _player.play(dawn),
    PuffWakes() => _player.play(wake),
    OrbLands(:final volume) => _player.play(orbLand.scaled(_volume(volume))),
    PinchStep(:final volume) => _player.play(_pinchStep(_volume(volume))),
    OrbLeaves() => _player.play(orbOut),
    PlanRow(:final row) => _player.play(planRows[_row(row)]),
    SummaryOpens() => _player.play(opening),
  };

  static double _volume(double volume) => volume >= 0 && volume <= 1
      ? volume
      : throw ArgumentError.value(volume, 'volume', 'is 0 to 1');

  static int _row(int row) => row >= 0 && row < PlanRow.rows
      ? row
      : throw ArgumentError.value(row, 'row', 'is 0 to ${PlanRow.rows - 1}');

  /// Stops a running pattern, such as a skipped film's.
  Future<void> stop() => _player.stop();

  static HapticEvent _tap(int ms, double intensity, double sharpness) =>
      HapticEvent(
        at: Duration(milliseconds: ms),
        intensity: intensity,
        sharpness: sharpness,
      );

  static HapticPattern _wave(
    int ms, {
    double from = 0,
    double to = 1,
    double sharpness = .2,
  }) => HapticPattern.wave(
    Duration(milliseconds: ms),
    from: from,
    to: to,
    sharpness: sharpness,
  );

  /// Four sharp 120 ms buzzes at 0.8, 40 ms apart: 600 ms.
  static final hardRing = () {
    final buzz = HapticPattern.buzz(const Duration(milliseconds: 120))
        .scaled(.8);
    final gap = HapticPattern([
      const HapticEvent(
        at: Duration.zero,
        intensity: 0,
        sharpness: 0,
        duration: Duration(milliseconds: 40),
      ),
    ]);
    return buzz.then(gap).then(buzz).then(gap).then(buzz).then(gap).then(buzz);
  }();

  /// A soft wave rising to 0.6 over 1.7 s.
  static final dawn = _wave(1700, to: .6);

  /// One soft tap.
  static final wake = HapticPattern([_tap(0, .45, .25)]);

  /// A thud and two fading bounces, at full volume.
  static final orbLand = HapticPattern([
    _tap(0, 1, .3),
    _tap(140, .45, .3),
    _tap(240, .2, .3),
  ]);

  /// 30 ms at half the volume.
  static HapticPattern _pinchStep(double volume) => HapticPattern([
    HapticEvent(
      at: Duration.zero,
      intensity: volume * .5,
      sharpness: .1,
      duration: const Duration(milliseconds: 30),
    ),
  ]);

  /// A short falling glide.
  static final orbOut = _wave(250, from: .4, to: 0, sharpness: .5);

  /// Each row's sharp tap, stronger row by row, then the wave rising to the
  /// next row: 800 ms, the rows' spacing.
  static final planRows = [
    HapticPattern([_tap(0, .35, .9)]).then(_wave(780, from: .1, to: .3)),
    HapticPattern([_tap(0, .5, .9)]).then(_wave(780, from: .3, to: .5)),
    HapticPattern([_tap(0, .7, .9)]),
  ];

  /// A short swell and fade.
  static final opening = _wave(
    250,
    to: .5,
    sharpness: .3,
  ).then(_wave(450, from: .5, to: 0, sharpness: .3));
}

/// Gives the app's [Haptics] to the widgets below it, such as the wheels and
/// the mood slider.
class HapticsScope extends InheritedWidget {
  const HapticsScope({super.key, required this.haptics, required super.child});

  final Haptics haptics;

  /// The nearest scope's; for callbacks, so it does not rebuild the caller.
  static Haptics of(BuildContext context) {
    final scope = context.getInheritedWidgetOfExactType<HapticsScope>();
    assert(scope != null, 'No HapticsScope above $context.');
    return scope!.haptics;
  }

  @override
  bool updateShouldNotify(HapticsScope old) => haptics != old.haptics;
}
