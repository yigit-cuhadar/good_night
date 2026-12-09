import 'dart:async';

import 'package:forge_auth/forge_auth.dart';
import 'package:forge_core/forge_core.dart';

import '../domain/soundscape_usecases.dart';

/// Settles on a newer sound catalog ([UpdateSoundLibrary]) behind, with
/// nothing shown: once a user is signed in, Storage's rules wanting one,
/// and again each time the device connects again until it has.
class SoundLibraryFollower {
  SoundLibraryFollower(this._watchUser, this._update, this._connection);

  final WatchAuthUser _watchUser;
  final UpdateSoundLibrary _update;
  final WatchConnectionBack _connection;
  StreamSubscription<void>? _user;
  StreamSubscription<void>? _back;
  var _running = false;
  var _done = false;

  void start() {
    _user ??= _watchUser().where((user) => user != null).take(1).listen((_) {
      _back = _connection().listen((_) => unawaited(_run()));
      unawaited(_run());
    });
  }

  Future<void> _run() async {
    if (_running || _done) return;
    _running = true;
    final updated = await _update();
    _running = false;
    if (updated.failureOrNull case final failure?) {
      Log.e('soundscape', 'Sound library not updated', failure);
      return;
    }
    _done = true;
    await _back?.cancel();
  }
}
