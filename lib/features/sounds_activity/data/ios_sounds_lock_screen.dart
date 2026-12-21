import 'package:forge_core/forge_core.dart';
import 'package:forge_live_activity/forge_live_activity.dart';

import '../../../core/l10n/l10n.dart';
import '../../soundscape/domain/soundscape.dart';
import '../domain/sounds_lock_screen.dart';

/// [SoundsLockScreen] on iOS: the Live Activity named [id] through
/// forge_live_activity, beside the night's, drawn by the `NightActivity`
/// widget extension, which decodes [content] as `SoundsActivityContent`
/// (`ios/NightActivity/SoundsActivityContent.swift`) and holds no text:
/// every word comes from here, in the app's language as it is shown. The
/// time left is counted down by the system. Pause, Play and Stop run in
/// the app's process; the Runner shows Pause at once and ends the activity
/// on Stop (`AppDelegate.swift`, `SoundsActivityIntents.swift`), and the
/// press waits for [presses].
class IosSoundsLockScreen implements SoundsLockScreen {
  const IosSoundsLockScreen({this._activity = const LiveActivity(id)});

  final LiveActivity _activity;

  /// Its activity's id (`LiveActivityID.sounds` in
  /// `ForgeLiveActivityAttributes.swift`).
  static const id = 'sounds';

  /// Its widgetURL (`SoundsActivityLink` in `SoundsActivityContent.swift`).
  static final link = Uri.parse('goodnight://sounds');

  /// A press reaches Dart at once while the app runs, which it does while
  /// sounds play; one older was kept from an app that had ended, and is
  /// never applied to sounds played later.
  static const pressMaxAge = Duration(minutes: 1);

  @override
  Future<Result<void>> show(SoundsActivity activity) =>
      _activity.show(content(activity));

  @override
  Future<Result<void>> clear() => _activity.end();

  /// The actions are [SoundsActivityAction]'s names (`SoundsAction` in
  /// `SoundsActivityIntents.swift`).
  @override
  Stream<SoundsActivityPress> presses() =>
      _activity.presses(maxAge: pressMaxAge).expand((press) {
        final action = SoundsActivityAction.values.asNameMap()[press.action];
        if (action == null) {
          press.handled();
          return const [];
        }
        return [SoundsActivityPress(action, onHandled: press.handled)];
      });

  /// The app's only listener of forge_live_activity's taps: the night's
  /// open the app as it is.
  @override
  Stream<void> taps() => _activity.taps().where((url) => url == link);

  /// [activity] as the extension draws it; dates in milliseconds since
  /// the epoch.
  Map<String, Object?> content(SoundsActivity activity) {
    final l10n = currentLocalizations();
    final name = activity.name;
    return {
      'phase': activity.phase.name,
      'title': mixTitle(name.named, name.theme, l10n.languageCode) ?? '',
      'endsAt': activity.endsAt?.millisecondsSinceEpoch,
      'leftSeconds': activity.left?.inSeconds,
      'pause': l10n.soundsActivityPause,
      'play': l10n.soundsActivityPlay,
      'stop': l10n.soundsActivityStop,
      'rtl': l10n.rightToLeft,
    };
  }
}

/// [SoundsLockScreen] where there is none: shows nothing, never fails.
class NoSoundsLockScreen implements SoundsLockScreen {
  const NoSoundsLockScreen();

  @override
  Future<Result<void>> show(SoundsActivity activity) async => const Ok(null);

  @override
  Future<Result<void>> clear() async => const Ok(null);

  @override
  Stream<SoundsActivityPress> presses() => const Stream.empty();

  @override
  Stream<void> taps() => const Stream.empty();
}
