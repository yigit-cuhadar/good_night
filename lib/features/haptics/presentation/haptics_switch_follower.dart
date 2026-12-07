import 'dart:async';

import 'package:forge_core/forge_core.dart';
import 'package:forge_haptics/forge_haptics.dart';

import '../domain/haptics_usecases.dart';

/// Keeps the [HapticPlayer] on exactly while Settings' Haptics switch is,
/// for the app's lifetime; a switch that cannot be read counts as on.
class HapticsSwitchFollower {
  HapticsSwitchFollower(this._watch, this._player);

  final WatchHapticsOn _watch;
  final HapticPlayer _player;
  StreamSubscription<bool>? _switch;

  /// Completes once the player follows the switch as it is now.
  Future<void> start() {
    if (_switch != null) return Future.value();
    final read = Completer<void>();
    void follow(bool on) {
      _player.enabled = on;
      if (!read.isCompleted) read.complete();
    }

    _switch = _watch().listen(
      follow,
      onError: (Object error, StackTrace stack) {
        Log.e('haptics', 'switch not read', error, stack);
        follow(true);
      },
    );
    return read.future;
  }

  Future<void> stop() async {
    await _switch?.cancel();
    _switch = null;
  }
}
