import 'package:forge_core/forge_core.dart';

import '../../soundscape/domain/soundscape.dart';
import 'sounds_lock_screen.dart';

class ShowSoundsOnLockScreen implements UseCase<void, SoundsActivity> {
  const ShowSoundsOnLockScreen(this._lockScreen);
  final SoundsLockScreen _lockScreen;

  @override
  Future<Result<void>> call(SoundsActivity params) => _lockScreen.show(params);
}

class ClearSoundsLockScreen implements UseCase<void, NoParams> {
  const ClearSoundsLockScreen(this._lockScreen);
  final SoundsLockScreen _lockScreen;

  @override
  Future<Result<void>> call([NoParams params = const NoParams()]) =>
      _lockScreen.clear();
}

/// Pause, Play and Stop pressed on the lock screen; for one listener.
class WatchSoundsLockScreenPresses {
  const WatchSoundsLockScreenPresses(this._lockScreen);
  final SoundsLockScreen _lockScreen;

  Stream<SoundsActivityPress> call() => _lockScreen.presses();
}

/// Taps on the sounds' lock screen that opened the app; for one listener.
class WatchSoundsLockScreenTaps {
  const WatchSoundsLockScreenTaps(this._lockScreen);
  final SoundsLockScreen _lockScreen;

  Stream<void> call() => _lockScreen.taps();
}

/// What titles [mix] as the Sounds page does ([mixTitle]): the named mix
/// it is, else its theme in [library]. A mix is a named mix when it is one
/// of [mixes] as saved: the [picked] one among several alike (the one kept
/// as picked), else the newest. An edit not saved yet (a pinch still
/// moving) reads as its theme.
SoundMixName nameSoundMix(
  SoundMix mix, {
  required SoundLibrary? library,
  required List<NamedMix> mixes,
  String? picked,
}) {
  final alike = mixes.where((m) => m.mix == mix);
  return SoundMixName(
    named: alike.where((m) => m.id == picked).firstOrNull ?? alike.firstOrNull,
    theme: library?.theme(mix.theme),
  );
}
