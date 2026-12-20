import 'package:forge_core/forge_core.dart';

import '../../soundscape/domain/soundscape.dart';
import '../../soundscape/domain/soundscape_usecases.dart';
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

/// What titles [SoundMix] as the Sounds page does ([mixTitle]): the named
/// mix it is, else its theme. A mix playing is a named mix when it is one's
/// mix as saved: the one kept as picked among several alike, else the
/// newest. An edit not saved yet (a pinch still moving) reads as its theme.
class NameSoundMix implements UseCase<SoundMixName, SoundMix> {
  const NameSoundMix(this._saved);
  final GetSavedSounds _saved;

  @override
  Future<Result<SoundMixName>> call(SoundMix params) async {
    final saved = await _saved();
    if (saved case Err(:final failure)) return Err(failure);
    final (:library, :named, :mixes, mix: _, timer: _) = saved.valueOrNull!;
    final alike = mixes.where((m) => m.mix == params);
    return Ok(
      SoundMixName(
        named:
            alike.where((m) => m.id == named).firstOrNull ?? alike.firstOrNull,
        theme: library.theme(params.theme),
      ),
    );
  }
}
