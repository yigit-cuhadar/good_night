import 'dart:async';

import 'package:forge_core/forge_core.dart';

import '../../capture/domain/capture_usecases.dart';
import '../../capture/domain/night_capture_repository.dart';
import '../../night/domain/night.dart';
import '../../night/domain/night_repository.dart';
import '../../sounds/domain/night_sounds_lock.dart';
import '../../sounds/domain/sound_repositories.dart';
import '../../sounds/domain/sound_usecases.dart';
import '../../training/domain/training_usecases.dart';

/// Drops what the phone holds of a night whose day another one took: as a
/// deleted night's ([DeleteNightAndSounds]) its sound events and clip files
/// go, their backup and its log, and what waits of it for the training
/// store. Its row is the other night's, so nothing marks it deleted.
/// Nothing for a night the phone did not hear. What fails is logged only:
/// the other night is kept, and the next launch's recovery deletes the log.
class DropReplacedNight {
  const DropReplacedNight(
    this._nights,
    this._events,
    this._backUp,
    this._capture,
    this._training,
    this._lock,
  );

  final NightRepository _nights;
  final SoundEventRepository _events;
  final BackUpClips _backUp;
  final NightCaptureRepository _capture;
  final NightTrainingHold _training;
  final NightSoundsLock _lock;

  /// For a night [replaced] already. It waits for a night being kept
  /// ([NightSoundsLock]): once its day holds one this phone heard, the
  /// day's sounds are that one's, and only the log goes.
  Future<void> call(Night replaced) async {
    if (replaced.session == null) return;
    await _lock.hold(() async {
      final day = (await _nights.get(replaced.day)).valueOrNull;
      return day?.session != null && !day!.restored
          ? _dropLog(replaced)
          : whileKeeping(replaced);
    });
  }

  /// For a night about to be [replaced] by one being kept, which holds the
  /// [NightSoundsLock] and has not written its own sounds yet.
  Future<void> whileKeeping(Night replaced) async {
    if (replaced.session == null) return;
    await _training.drop(replaced.day);
    final gone = await _events.deleteNight(replaced.day);
    if (gone case Err(:final failure)) {
      Log.e('tracked night', 'sounds not dropped: ${failure.message}');
    } else {
      unawaited(_backUp());
    }
    await _dropLog(replaced);
  }

  Future<void> _dropLog(Night replaced) async {
    final gone = await deleteLogsStarted(_capture, [replaced.session!]);
    if (gone case Err(:final failure)) {
      Log.e('tracked night', 'log not dropped: ${failure.message}');
    }
  }
}
