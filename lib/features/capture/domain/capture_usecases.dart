import 'package:forge_core/forge_core.dart';

import 'capture_entities.dart';
import 'night_capture_repository.dart';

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

class RecoverNights implements UseCase<List<String>, NoParams> {
  const RecoverNights(this._repository);
  final NightCaptureRepository _repository;

  @override
  Future<Result<List<String>>> call([NoParams params = const NoParams()]) =>
      _repository.recover();
}
