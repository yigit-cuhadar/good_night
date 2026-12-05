import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';

import '../domain/capture_entities.dart';
import '../domain/capture_usecases.dart';

class CaptureDebugState extends Equatable {
  const CaptureDebugState({
    this.microphone,
    this.classifier,
    this.session = CaptureSession.none,
    this.logs = const [],
    this.busy = false,
    this.failure,
  });

  /// Null until known.
  final bool? microphone;
  final ClassifierLabels? classifier;
  final CaptureSession session;
  final List<NightLogFile> logs;

  /// Starting or stopping.
  final bool busy;

  /// The last failure, for a snackbar; a new one replaces it.
  final Failure? failure;

  CaptureDebugState copyWith({
    bool? microphone,
    ClassifierLabels? classifier,
    CaptureSession? session,
    List<NightLogFile>? logs,
    bool? busy,
    Failure? failure,
  }) => CaptureDebugState(
    microphone: microphone ?? this.microphone,
    classifier: classifier ?? this.classifier,
    session: session ?? this.session,
    logs: logs ?? this.logs,
    busy: busy ?? this.busy,
    failure: failure ?? this.failure,
  );

  /// The newest log's sound events, when there is a log.
  SoundCounts? get lastSounds => logs.firstOrNull?.sounds;

  @override
  List<Object?> get props => [
    microphone,
    classifier,
    session,
    logs,
    busy,
    failure,
  ];
}

/// Drives the capture debug page. While it lives, a session running or
/// finishing and the logs are refreshed every five seconds.
class CaptureDebugCubit extends Cubit<CaptureDebugState> {
  CaptureDebugCubit({
    required this._getMicrophoneAccess,
    required this._requestMicrophone,
    required this._startCapture,
    required this._stopCapture,
    required this._getCaptureSession,
    required this._checkClassifier,
    required this._listNightLogs,
    required this._exportNightLog,
    this._refreshEvery = const Duration(seconds: 5),
  }) : super(const CaptureDebugState());

  final GetMicrophoneAccess _getMicrophoneAccess;
  final RequestMicrophone _requestMicrophone;
  final StartCapture _startCapture;
  final StopCapture _stopCapture;
  final GetCaptureSession _getCaptureSession;
  final CheckClassifier _checkClassifier;
  final ListNightLogs _listNightLogs;
  final ExportNightLog _exportNightLog;
  final Duration _refreshEvery;
  Timer? _ticker;

  Future<void> load() async {
    _ticker ??= Timer.periodic(_refreshEvery, (_) {
      final session = state.session;
      if (session.running || session.finishing) unawaited(refresh());
    });
    final microphone = await _getMicrophoneAccess();
    final classifier = await _checkClassifier();
    if (isClosed) return;
    emit(
      state.copyWith(
        microphone: microphone.valueOrNull,
        classifier: classifier.valueOrNull,
        failure: microphone.failureOrNull ?? classifier.failureOrNull,
      ),
    );
    await refresh();
  }

  /// The session's status and the logs.
  Future<void> refresh() async {
    final session = await _getCaptureSession();
    final logs = await _listNightLogs();
    if (isClosed) return;
    emit(
      state.copyWith(
        session: session.valueOrNull,
        logs: logs.valueOrNull,
        failure: session.failureOrNull ?? logs.failureOrNull,
      ),
    );
  }

  Future<void> askMicrophone() async {
    final result = await _requestMicrophone();
    if (isClosed) return;
    emit(
      state.copyWith(
        microphone: result.valueOrNull,
        failure: result.failureOrNull,
      ),
    );
  }

  Future<void> start() => _run(_startCapture.call);

  /// Completes once the night is complete, which may take minutes: the
  /// refresh shows it finishing meanwhile.
  Future<void> stop() => _run(_stopCapture.call);

  Future<void> _run(Future<Result<void>> Function() action) async {
    if (state.busy) return;
    emit(state.copyWith(busy: true));
    final result = await action();
    if (isClosed) return;
    emit(state.copyWith(busy: false, failure: result.failureOrNull));
    await refresh();
  }

  Future<void> export(NightLogFile log) async {
    final result = await _exportNightLog(log);
    if (isClosed || result.isOk) return;
    emit(state.copyWith(failure: result.failureOrNull));
  }

  @override
  Future<void> close() {
    _ticker?.cancel();
    return super.close();
  }
}
