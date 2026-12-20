import 'package:forge_core/forge_core.dart';

import '../../soundscape/domain/soundscape.dart';
import '../../soundscape/domain/soundscape_repositories.dart';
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

/// The name the Sounds page gives [SoundMix]: My mix when it holds another
/// theme's layer, else its theme's.
class NameSoundMix implements UseCase<SoundMixName, SoundMix> {
  const NameSoundMix(this._library);
  final SoundLibraryRepository _library;

  @override
  Future<Result<SoundMixName>> call(SoundMix params) async {
    final library = await _library.library();
    if (library case Err(:final failure)) return Err(failure);
    final sounds = library.valueOrNull!;
    return Ok(
      SoundMixName(
        theme: sounds.theme(params.theme),
        custom: sounds.isCustom(params),
      ),
    );
  }
}
