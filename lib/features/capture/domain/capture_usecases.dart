import 'dart:async';

import 'package:forge_core/forge_core.dart';

import '../../analytics/domain/analytics.dart';

import '../../night/domain/night_repository.dart';
import '../../sun/domain/sun_usecases.dart';
import 'capture_entities.dart';
import 'night_capture_repository.dart';
import 'sound_model_repository.dart';

class GetMicrophoneAccess implements UseCase<bool, NoParams> {
  const GetMicrophoneAccess(this._repository);
  final NightCaptureRepository _repository;

  @override
  Future<Result<bool>> call([NoParams params = const NoParams()]) =>
      _repository.microphoneGranted();
}

class RequestMicrophone implements UseCase<bool, NoParams> {
  const RequestMicrophone(this._repository);
  final NightCaptureRepository _repository;

  @override
  Future<Result<bool>> call([NoParams params = const NoParams()]) =>
      _repository.requestMicrophone();
}

/// Whether the microphone was ever asked for on this install.
class MicrophoneAsked implements UseCase<bool, NoParams> {
  const MicrophoneAsked(this._repository);
  final NightCaptureRepository _repository;

  @override
  Future<Result<bool>> call([NoParams params = const NoParams()]) =>
      _repository.microphoneAsked();
}

/// The microphone was asked for and is not allowed: the system will not
/// ask again, only its settings can allow it.
class MicrophoneRefused implements UseCase<bool, NoParams> {
  const MicrophoneRefused(this._repository);
  final NightCaptureRepository _repository;

  @override
  Future<Result<bool>> call([NoParams params = const NoParams()]) async {
    final asked = await _repository.microphoneAsked();
    if (asked case Err(:final failure)) return Err(failure);
    if (asked.valueOrNull != true) return const Ok(false);
    return (await _repository.microphoneGranted()).map((granted) => !granted);
  }
}

/// The microphone is not allowed and the system will not prompt for it
/// again, so [AllowMicrophone] would open its settings. Unlike
/// [MicrophoneRefused], Android's first refusal still prompts.
class MicrophoneBlocked implements UseCase<bool, NoParams> {
  const MicrophoneBlocked(this._repository);
  final NightCaptureRepository _repository;

  @override
  Future<Result<bool>> call([NoParams params = const NoParams()]) async {
    final granted = await _repository.microphoneGranted();
    if (granted case Err(:final failure)) return Err(failure);
    if (granted.valueOrNull!) return const Ok(false);
    return (await _repository.microphoneAskable()).map((askable) => !askable);
  }
}

/// Asks for the microphone while the system still prompts, logging its
/// answer as asked [PermissionWhere], else opens the app's page in the
/// system settings; whether it is allowed now.
class AllowMicrophone implements UseCase<bool, PermissionWhere> {
  const AllowMicrophone(this._repository, this._openSettings, this._analytics);
  final NightCaptureRepository _repository;
  final OpenAppSettings _openSettings;
  final Analytics _analytics;

  @override
  Future<Result<bool>> call(PermissionWhere params) async {
    final granted = await _repository.microphoneGranted();
    if (granted case Err() || Ok(value: true)) return granted;
    final askable = await _repository.microphoneAskable();
    if (askable case Err(:final failure)) return Err(failure);
    if (!askable.valueOrNull!) {
      return (await _openSettings()).map((_) => false);
    }
    final asked = await _repository.requestMicrophone();
    if (asked case Ok(:final value)) {
      unawaited(
        _analytics.permissionResult(
          PermissionKind.microphone,
          value ? PermissionResult.allowed : PermissionResult.refused,
          params,
        ),
      );
    }
    return asked;
  }
}

/// The room's level as an approximate dB ([roomDb]) and the kinds of sound
/// named in it, about three times a second while the app is in front,
/// until the subscription is cancelled.
/// Ends with a [CaptureFailure] as [NightCaptureRepository.listen] does.
class ListenToRoom {
  const ListenToRoom(this._repository);
  final NightCaptureRepository _repository;

  Stream<RoomMoment> call() => _repository.listen().map(
    (moment) => RoomMoment(level: roomDb(moment.level), kinds: moment.kinds),
  );
}

class StartCapture implements UseCase<void, NoParams> {
  const StartCapture(this._repository);
  final NightCaptureRepository _repository;

  @override
  Future<Result<void>> call([NoParams params = const NoParams()]) =>
      _repository.start();
}

class StopCapture implements UseCase<void, NoParams> {
  const StopCapture(this._repository);
  final NightCaptureRepository _repository;

  @override
  Future<Result<void>> call([NoParams params = const NoParams()]) =>
      _repository.stop();
}

/// Downloads the sound model released since the last launch, or goes
/// back to the built-in one when the release is taken away; the next
/// morning pass uses it.
class UpdateSoundModel implements UseCase<SoundModel?, NoParams> {
  const UpdateSoundModel(this._models);
  final SoundModelRepository _models;

  @override
  Future<Result<SoundModel?>> call([NoParams params = const NoParams()]) =>
      _models.update();
}

class GetCaptureSession implements UseCase<CaptureSession, NoParams> {
  const GetCaptureSession(this._repository);
  final NightCaptureRepository _repository;

  @override
  Future<Result<CaptureSession>> call([NoParams params = const NoParams()]) =>
      _repository.session();
}

/// Which of the labels sound events need the classifier knows: snoring,
/// cough, and speech.
class CheckClassifier implements UseCase<ClassifierLabels, NoParams> {
  const CheckClassifier(this._repository);
  final NightCaptureRepository _repository;

  @override
  Future<Result<ClassifierLabels>> call([
    NoParams params = const NoParams(),
  ]) async => (await _repository.soundLabels()).map(
    (labels) => ClassifierLabels(
      total: labels.length,
      snoring: labels.contains('snoring'),
      cough: labels.contains('cough'),
      speech: labels.contains('speech'),
    ),
  );
}

class ListNightLogs implements UseCase<List<NightLogFile>, NoParams> {
  const ListNightLogs(this._repository);
  final NightCaptureRepository _repository;

  @override
  Future<Result<List<NightLogFile>>> call([
    NoParams params = const NoParams(),
  ]) => _repository.logs();
}

class ExportNightLog implements UseCase<void, NightLogFile> {
  const ExportNightLog(this._repository);
  final NightCaptureRepository _repository;

  @override
  Future<Result<void>> call(NightLogFile params) => _repository.export(params);
}

/// Deletes the logs, with their sound files, of the phone nights deleted
/// from the store: a log belongs to the night with its start, which only
/// its first line is read for. Gives the paths of those logs, the ones it
/// could not delete included, so that nothing keeps their nights again; a
/// log left is tried at the next run.
class PurgeDeletedNightLogs implements UseCase<List<String>, NoParams> {
  const PurgeDeletedNightLogs(this._capture, this._nights);
  final NightCaptureRepository _capture;
  final NightRepository _nights;

  @override
  Future<Result<List<String>>> call([
    NoParams params = const NoParams(),
  ]) async {
    final starts = await _nights.deletedPhoneStarts();
    if (starts case Err(:final failure)) return Err(failure);
    if (starts.valueOrNull!.isEmpty) return const Ok([]);
    return deleteLogsStarted(_capture, starts.valueOrNull!);
  }
}

/// Deletes the logs of the sessions that began at [starts], with their
/// sound files; their paths, the ones left included.
Future<Result<List<String>>> deleteLogsStarted(
  NightCaptureRepository capture,
  List<DateTime> starts,
) async {
  final logs = await capture.logStarts();
  if (logs case Err(:final failure)) return Err(failure);
  final gone = [
    for (final MapEntry(key: path, value: at) in logs.valueOrNull!.entries)
      if (starts.any(at.isAtSameMomentAs)) path,
  ];
  for (final path in gone) {
    if (await capture.deleteLog(path) case Err(:final failure)) {
      Log.d('capture', 'Log of a night gone left: ${failure.message}');
    }
  }
  return Ok(gone);
}
