import 'package:forge_core/forge_core.dart';

import '../../alarm/domain/alarm_entities.dart';

enum NightActivityPhase { night, snoozed, ringing }

/// Tonight's alarm as the lock screen shows it while the night runs.
class NightActivity extends Equatable {
  const NightActivity({
    required this.phase,
    required this.wakeBy,
    this.smartFrom,
    this.ringsAgainAt,
    this.rangAt,
    this.snooze,
  });

  /// What a night shows for its [alarm]: nothing without one or once it
  /// stopped. [canSnooze] is whether the ringing alarm offers Snooze
  /// (Sleep mode's rule, the night's end included).
  static NightActivity? of(AlarmInfo alarm, {required bool canSnooze}) {
    final at = alarm.at;
    if (at == null) return null;
    final window = alarm.window;
    final smartFrom = window == null ? null : at.subtract(window);
    return switch (alarm.phase) {
      AlarmPhase.none || AlarmPhase.stopped => null,
      AlarmPhase.alerting => NightActivity(
        phase: NightActivityPhase.ringing,
        wakeBy: at,
        rangAt: alarm.rangAt,
        snooze: canSnooze ? alarm.snooze : null,
      ),
      AlarmPhase.snoozed when alarm.ringsAgainAt != null => NightActivity(
        phase: NightActivityPhase.snoozed,
        wakeBy: at,
        ringsAgainAt: alarm.ringsAgainAt,
      ),
      // A snooze of unknown end reads as the night, past its time.
      AlarmPhase.scheduled || AlarmPhase.snoozed => NightActivity(
        phase: NightActivityPhase.night,
        wakeBy: at,
        smartFrom: smartFrom,
      ),
    };
  }

  final NightActivityPhase phase;

  /// The alarm's set time, the latest wake.
  final DateTime wakeBy;

  /// Where the smart window starts; null without one.
  final DateTime? smartFrom;

  /// Snoozed: when it rings again.
  final DateTime? ringsAgainAt;

  /// Ringing: when it first rang.
  final DateTime? rangAt;

  /// Ringing: the snooze Snooze gives; null offers only Stop.
  final Duration? snooze;

  /// From when the activity reads Good morning by itself, as nothing can
  /// update it while the app does not run: the alarm time, or the end of
  /// a snooze. A ringing alarm runs the app, which updates it.
  DateTime? get staleAt => switch (phase) {
    NightActivityPhase.night => wakeBy,
    NightActivityPhase.snoozed => ringsAgainAt,
    NightActivityPhase.ringing => null,
  };

  @override
  List<Object?> get props => [
    phase,
    wakeBy,
    smartFrom,
    ringsAgainAt,
    rangAt,
    snooze,
  ];
}

/// A button of the lock screen's ringing alarm.
enum NightActivityAction { snooze, stop }

/// A button pressed on the lock screen. The app may have been woken for
/// it alone, so [handled] is called once it is applied (or dropped).
final class NightActivityPress {
  NightActivityPress(this.action, {required this.at, this._onHandled});

  final NightActivityAction action;

  /// When it was pressed, which is earlier than the app heard of it when
  /// it did not run.
  final DateTime at;
  final void Function()? _onHandled;

  void handled() => _onHandled?.call();
}

/// The running night on the lock screen and in the Dynamic Island (iOS's
/// Live Activity); nothing elsewhere.
abstract interface class NightLockScreen {
  /// Shows [activity], replacing what is shown; starts it again when it
  /// was swiped away or ended by the system, which only works in front.
  Future<Result<void>> show(NightActivity activity);

  /// Removes what is shown, if anything.
  Future<Result<void>> clear();

  /// Its Snooze and Stop pressed, including those pressed while the app
  /// did not listen; for one listener. None where it has no buttons.
  Stream<NightActivityPress> presses();
}
