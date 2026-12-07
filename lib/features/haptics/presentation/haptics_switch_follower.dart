import 'dart:async';

import 'package:forge_haptics/forge_haptics.dart';

import '../domain/haptics_usecases.dart';

/// Keeps the [HapticPlayer] on exactly while Settings' Haptics switch is,
/// for the app's lifetime.
class HapticsSwitchFollower {
  HapticsSwitchFollower(this._watch, this._player);

  final WatchHapticsOn _watch;
  final HapticPlayer _player;
  StreamSubscription<bool>? _switch;

  void start() => _switch ??= _watch().listen((on) => _player.enabled = on);

  Future<void> stop() async {
    await _switch?.cancel();
    _switch = null;
  }
}
