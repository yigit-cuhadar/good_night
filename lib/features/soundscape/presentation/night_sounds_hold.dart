import 'dart:async';

import 'package:forge_core/forge_core.dart';

import '../domain/soundscape_usecases.dart';

/// Holds the night's sound cutting muted while the sounds play
/// ([HoldNightSoundsWhilePlaying]), following every start and stop of
/// them for the app's run; a night started under playing sounds takes the
/// hold through `StartNight`.
class NightSoundsHold {
  NightSoundsHold(this._watch, this._hold);

  final WatchSounds _watch;
  final HoldNightSoundsWhilePlaying _hold;
  StreamSubscription<bool>? _subscription;
  Future<void> _queue = Future.value();

  void start() {
    _subscription ??= _watch()
        .map((playback) => playback.playing)
        .distinct()
        .listen((_) => _queue = _queue.then((_) => _apply()));
  }

  Future<void> _apply() async {
    if (await _hold() case Err(:final failure)) {
      Log.e('soundscape', 'Night sounds hold not applied', failure);
    }
  }
}
