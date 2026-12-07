import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';

import '../../capture/domain/capture_entities.dart';
import '../../capture/domain/capture_usecases.dart';
import '../../haptics/domain/haptic_moments.dart';
import '../../haptics/domain/loud_tick_gate.dart';
import '../../haptics/presentation/haptics.dart';
import '../../music_bed/presentation/music_bed_cubit.dart';
import '../../sun/domain/sun_usecases.dart';

enum ListeningPhase {
  /// The story, then the microphone's ask.
  ask,

  /// The system is asking for the microphone.
  asking,

  /// The room's level shows live.
  listening,

  /// Done listening: the room's quiet level stays.
  done,

  /// The microphone is not allowed.
  refused,

  /// Asking or listening failed otherwise; [ListeningStepState.failure].
  failed,
}

class ListeningStepState extends Equatable {
  const ListeningStepState({
    this.phase = ListeningPhase.ask,
    this.level,
    this.elapsed = Duration.zero,
    this.loud = false,
    this.failure,
  });

  final ListeningPhase phase;

  /// The readout in whole dB: live while listening, the room's quiet level
  /// once done; null before the first reading and when refused.
  final int? level;

  /// Since listening started.
  final Duration elapsed;

  /// The room was loud (at [LoudTickGate.threshold] or above) within
  /// [ListeningStepCubit.loudFor].
  final bool loud;
  final Failure? failure;

  @override
  List<Object?> get props => [phase, level, elapsed, loud, failure];
}

/// Onboarding's listening demo (D4): asks for the microphone, fades the
/// music bed out and only then opens the microphone (D5 A), shows the
/// room's level and ticks softly through [LoudTickGate] (H4′ A). Done, it
/// shows the room's quiet level. The microphone closes, and the bed comes
/// back, once the demo is done, refused or failed, or the cubit closes;
/// the microphone also closes while the app is in the background and
/// opens again on its return.
class ListeningStepCubit extends Cubit<ListeningStepState> {
  ListeningStepCubit(
    this._allow,
    this._access,
    this._blocked,
    this._listen,
    this._openSettings,
    this._haptics, {
    this._bed,
    this._now = DateTime.now,
  }) : super(const ListeningStepState()) {
    _lifecycle = AppLifecycleListener(onHide: _hidden, onShow: _shown);
  }

  /// How long "loud" lasts after the last loud reading.
  static const loudFor = Duration(seconds: 3);

  /// The share of the readings at or under the room's quiet level, as the
  /// nights' noise floor counts it.
  static const quietShare = .1;

  final AllowMicrophone _allow;
  final GetMicrophoneAccess _access;
  final MicrophoneBlocked _blocked;
  final ListenToRoom _listen;
  final OpenAppSettings _openSettings;
  final Haptics _haptics;
  final MusicBedCubit? _bed;
  final DateTime Function() _now;
  late final AppLifecycleListener _lifecycle;

  StreamSubscription<double>? _subscription;
  var _gate = LoudTickGate();
  DateTime? _startedAt;
  Duration? _loudAt;
  final _levels = <int>[];

  /// The bed was faded out and not brought back yet.
  var _bedOut = false;

  /// Opens on the refusal when the system will no longer ask, as Allow
  /// microphone would only open the settings; an unreadable state asks.
  Future<void> load() async {
    final blocked = await _blocked();
    if (blocked case Err(:final failure)) {
      Log.e('onboarding', 'Microphone not read: ${failure.message}');
    }
    if (isClosed || state.phase != ListeningPhase.ask) return;
    if (blocked.valueOrNull ?? false) {
      emit(const ListeningStepState(phase: ListeningPhase.refused));
    }
  }

  /// Asks for the microphone (or, once the system no longer asks, opens
  /// its settings), then listens.
  Future<void> allow() async {
    if (state.phase case ListeningPhase.ask || ListeningPhase.failed) {
      emit(const ListeningStepState(phase: ListeningPhase.asking));
      final granted = await _allow();
      if (isClosed) return;
      switch (granted) {
        case Err(:final failure):
          emit(_failed(failure));
        case Ok(value: false):
          emit(const ListeningStepState(phase: ListeningPhase.refused));
        case Ok(value: true):
          await _start();
      }
    }
  }

  /// The microphone's page in the system settings.
  Future<void> openSettings() async {
    if ((await _openSettings()).failureOrNull case final failure?) {
      Log.e('onboarding', 'Settings not opened: ${failure.message}');
    }
  }

  /// Ends the demo on the room's quiet level.
  Future<void> done() async {
    if (state.phase != ListeningPhase.listening || state.level == null) return;
    await _close();
    if (isClosed) return;
    emit(ListeningStepState(phase: ListeningPhase.done, level: _quiet()));
    await _bringBedBack();
  }

  Future<void> _start() async {
    _bedOut = true;
    await _bed?.fadeOut();
    if (isClosed) return;
    _gate = LoudTickGate();
    _startedAt = _now();
    _loudAt = null;
    _levels.clear();
    emit(const ListeningStepState(phase: ListeningPhase.listening));
    _open();
  }

  void _open() => _subscription = _listen().listen(
    _heard,
    onError: _ended,
    cancelOnError: true,
  );

  Future<void> _close() async {
    final subscription = _subscription;
    _subscription = null;
    await subscription?.cancel();
  }

  void _heard(double db) {
    if (isClosed) return;
    final at = _now().difference(_startedAt!);
    final step = _gate.read(db, at);
    if (step == LevelStep.hold) {
      emit(_listening(state.level, at));
      return;
    }
    if (step == LevelStep.tick) unawaited(_haptics.play(const LoudTick()));
    if (db >= LoudTickGate.threshold) _loudAt = at;
    final level = db.round();
    _levels.add(level);
    emit(_listening(level, at));
  }

  ListeningStepState _listening(int? level, Duration at) => ListeningStepState(
    phase: ListeningPhase.listening,
    level: level,
    elapsed: at,
    loud: _loudAt != null && at - _loudAt! < loudFor,
  );

  Future<void> _ended(Object error) async {
    _subscription = null;
    if (isClosed) return;
    final failure = error is Failure ? error : UnknownFailure('$error', error);
    emit(
      failure is CaptureFailure &&
              failure.reason == CaptureFailureReason.microphoneDenied
          ? const ListeningStepState(phase: ListeningPhase.refused)
          : _failed(failure),
    );
    await _bringBedBack();
  }

  ListeningStepState _failed(Failure failure) {
    Log.e('onboarding', 'Listening failed: ${failure.message}');
    return ListeningStepState(phase: ListeningPhase.failed, failure: failure);
  }

  /// The [quietShare] quantile of the readings shown.
  int _quiet() {
    final sorted = [..._levels]..sort();
    return sorted[math.max(0, (sorted.length * quietShare).ceil() - 1)];
  }

  Future<void> _bringBedBack() async {
    if (!_bedOut) return;
    _bedOut = false;
    await _bed?.fadeIn();
  }

  Future<void> _hidden() => _close();

  /// Listens again on return; after a refusal, the microphone may have
  /// been allowed in the system settings meanwhile.
  Future<void> _shown() async {
    switch (state.phase) {
      case ListeningPhase.listening when _subscription == null:
        _open();
      case ListeningPhase.refused:
        if ((await _access()).valueOrNull == true && !isClosed) {
          await _start();
        }
      default:
    }
  }

  @override
  Future<void> close() async {
    _lifecycle.dispose();
    await _close();
    await _bringBedBack();
    return super.close();
  }
}
