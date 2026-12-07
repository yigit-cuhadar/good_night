import 'package:forge_core/forge_core.dart';

import '../../capture/domain/night_capture_repository.dart';
import 'music_bed_repository.dart';

/// Fades the bed in, unless a night is recording (or its session cannot be
/// read): the bed would be heard in the night and its session would end
/// the recording's.
class PlayMusicBed implements UseCase<void, NoParams> {
  const PlayMusicBed(this._bed, this._capture);
  final MusicBedRepository _bed;
  final NightCaptureRepository _capture;

  @override
  Future<Result<void>> call([NoParams params = const NoParams()]) async {
    final night = (await _capture.session()).valueOrNull?.running ?? true;
    if (night) return const Ok(null);
    return _bed.play();
  }
}

/// Fades the bed out and stops it.
class StopMusicBed implements UseCase<void, NoParams> {
  const StopMusicBed(this._bed);
  final MusicBedRepository _bed;

  @override
  Future<Result<void>> call([NoParams params = const NoParams()]) =>
      _bed.stop();
}
