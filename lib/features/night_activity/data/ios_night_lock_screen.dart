import 'package:forge_core/forge_core.dart';
import 'package:forge_live_activity/forge_live_activity.dart';

import '../../../core/l10n/l10n.dart';
import '../domain/night_lock_screen.dart';

/// [NightLockScreen] on iOS: one Live Activity for the night through
/// forge_live_activity, drawn by the `NightActivity` widget extension,
/// which decodes [content] as `NightActivityContent`
/// (`ios/NightActivity/NightActivityContent.swift`) and holds no text:
/// every word comes from here, in the app's language as it is shown, with
/// times written by [time] and the snooze by [duration]. From its stale
/// date ([NightActivity.staleAt]) it draws Good morning by itself. Snooze
/// and Stop run in the app's process without Flutter when it does not
/// run; the Runner shows their outcome at once (`AppDelegate.swift`) and
/// the press waits for [presses].
class IosNightLockScreen implements NightLockScreen {
  const IosNightLockScreen({
    required this.time,
    required this.duration,
    this._activity = const LiveActivity(id),
  });

  final String Function(DateTime at) time;
  final String Function(Duration duration) duration;
  final LiveActivity _activity;

  /// Its activity's id (`LiveActivityID.night` in
  /// `ForgeLiveActivityAttributes.swift`).
  static const id = 'night';

  /// A press reaches Dart at once while the alarm rings, as the app runs
  /// then; one older was kept from an activity whose app had ended, and
  /// is never applied to a later alarm.
  static const pressMaxAge = Duration(minutes: 1);

  @override
  Future<Result<void>> show(NightActivity activity) =>
      _activity.show(content(activity), staleAt: activity.staleAt);

  @override
  Future<Result<void>> clear() => _activity.end();

  /// The actions are [NightActivityAction]'s names (`NightAction` in
  /// `NightActivityIntents.swift`).
  @override
  Stream<NightActivityPress> presses() =>
      _activity.presses(maxAge: pressMaxAge).expand((press) {
        final action = NightActivityAction.values.asNameMap()[press.action];
        if (action == null) {
          press.handled();
          return const [];
        }
        return [
          NightActivityPress(action, at: press.at, onHandled: press.handled),
        ];
      });

  /// [activity] as the extension draws it; dates in milliseconds since
  /// the epoch.
  Map<String, Object?> content(NightActivity activity) {
    final l10n = currentLocalizations();
    final wake = time(activity.wakeBy);
    final smartFrom = activity.smartFrom;
    final ringsAgainAt = activity.ringsAgainAt;
    final rangAt = activity.rangAt;
    final snooze = activity.snooze;
    final ringing = activity.phase == NightActivityPhase.ringing;
    final (title, line) = switch (activity.phase) {
      NightActivityPhase.night => (
        l10n.nightActivityWakeUpBy(wake),
        smartFrom == null ? null : l10n.nightActivitySmartFrom(time(smartFrom)),
      ),
      NightActivityPhase.snoozed => (
        l10n.nightActivitySnoozed,
        ringsAgainAt == null
            ? null
            : l10n.nightActivityRingsAgainAt(time(ringsAgainAt)),
      ),
      NightActivityPhase.ringing => (
        l10n.nightActivityGoodMorning,
        rangAt == null
            ? l10n.nightActivityWakeUpBy(wake)
            : l10n.nightActivityWakeUpByRangAt(wake, time(rangAt)),
      ),
    };
    return {
      'phase': activity.phase.name,
      'title': title,
      'line': line,
      'time': wake,
      'ringsAgainAt': ringsAgainAt?.millisecondsSinceEpoch,
      'snooze': ringing && snooze != null
          ? l10n.nightActivitySnooze(duration(snooze))
          : null,
      'stop': ringing ? l10n.nightActivityStop : null,
      // Drawn from the stale date on, and after Stop until the app ends it.
      'morning': {
        'title': l10n.nightActivityGoodMorning,
        'line': l10n.nightActivityTapToEnd,
      },
      // What the Runner shows at once after Snooze, until the app updates it.
      'snoozed': l10n.nightActivitySnoozed,
      'snoozeSeconds': ringing ? snooze?.inSeconds : null,
      // The extension lays the card out in the strings' direction, not the
      // phone's: the app may run in a language of its own.
      'rtl': l10n.rightToLeft,
    };
  }
}

/// [NightLockScreen] where there is none: shows nothing, never fails.
class NoNightLockScreen implements NightLockScreen {
  const NoNightLockScreen();

  @override
  Future<Result<void>> show(NightActivity activity) async => const Ok(null);

  @override
  Future<Result<void>> clear() async => const Ok(null);

  @override
  Stream<NightActivityPress> presses() => const Stream.empty();
}
