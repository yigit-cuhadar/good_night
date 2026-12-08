import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';

import '../domain/soundscape.dart';
import '../domain/soundscape_usecases.dart';

/// The thunder layer's id in the manifest.
const thunderLayer = 'thunder';

/// Something to tell once, in a snackbar.
enum SoundMixNotice { saved, notSaved, notPlayed }

class SoundMixState extends Equatable {
  const SoundMixState({
    this.library,
    this.mix,
    this.timer = defaultSoundTimer,
    this.status = SoundPlaybackStatus.stopped,
    this.endsAt,
    this.failed = false,
    this.notice,
    this.notices = 0,
  });

  /// Null until loaded.
  final SoundLibrary? library;
  final SoundMix? mix;

  /// Null: all night.
  final Duration? timer;
  final SoundPlaybackStatus status;

  /// When the timer ends the sounds playing; null when stopped or playing
  /// all night.
  final DateTime? endsAt;

  /// The library could not be read.
  final bool failed;

  /// The last notice; [notices] counts them, so the same one shows again.
  final SoundMixNotice? notice;
  final int notices;

  bool get playing => status != SoundPlaybackStatus.stopped;

  /// Thunder is in the mix and playing, so its rumbles are heard.
  bool get thundering => playing && (mix?.has(thunderLayer) ?? false);

  SoundTheme? get theme => switch ((library, mix)) {
    (final library?, final mix?) => library.theme(mix.theme),
    _ => null,
  };

  /// The orbs floating around the ring: the theme's own layers taken out
  /// of the mix, then the others it offers, none in the mix.
  List<String> get others => [
    for (final id in [...?theme?.layers.map((l) => l.id), ...?theme?.others])
      if (!(mix?.has(id) ?? false)) id,
  ];

  SoundMixState copyWith({
    SoundLibrary? library,
    SoundMix? mix,
    Duration? Function()? timer,
    SoundPlaybackStatus? status,
    DateTime? Function()? endsAt,
    bool? failed,
    SoundMixNotice? notice,
  }) => SoundMixState(
    library: library ?? this.library,
    mix: mix ?? this.mix,
    timer: timer == null ? this.timer : timer(),
    status: status ?? this.status,
    endsAt: endsAt == null ? this.endsAt : endsAt(),
    failed: failed ?? this.failed,
    notice: notice ?? this.notice,
    notices: notice == null ? notices : notices + 1,
  );

  @override
  List<Object?> get props => [
    library,
    mix,
    timer,
    status,
    endsAt,
    failed,
    notice,
    notices,
  ];
}

/// The mixer of the Sounds tab and of onboarding's First mix: themes,
/// layers added, removed and balanced, heard at once while playing. The
/// Sounds tab plays, stops, sets the timer and saves the mix by its
/// button; in onboarding ([firstMix]) the music bed plays it and every
/// change is saved as the first mix.
///
/// It opens on the mix playing, or else on the saved mix (Night garden
/// before one is saved).
class SoundMixCubit extends Cubit<SoundMixState> {
  SoundMixCubit(
    this._saved,
    this._save,
    this._setTimer,
    this._play,
    this._change,
    this._stop,
    this._watch, {
    required this.firstMix,
  }) : super(const SoundMixState());

  /// A volume is saved once pinching has rested this long (in [firstMix]).
  static const saveAfter = Duration(milliseconds: 400);

  final GetSavedSounds _saved;
  final SaveMix _save;
  final SetSoundTimer _setTimer;
  final PlaySounds _play;
  final ChangeSounds _change;
  final StopSounds _stop;
  final WatchSounds _watch;
  final bool firstMix;
  StreamSubscription<SoundPlayback>? _playbacks;
  Timer? _saving;

  Future<void> load() async {
    _playbacks ??= _watch().listen((p) {
      if (!isClosed) {
        emit(state.copyWith(status: p.status, endsAt: () => p.endsAt));
      }
    });
    final sounds = await _saved();
    if (isClosed) return;
    switch (sounds) {
      case Ok(value: (:final library, :final mix, :final timer)):
        final now = _watch.now;
        emit(
          state.copyWith(
            library: library,
            mix: !firstMix && now.playing ? now.mix ?? mix : mix,
            timer: () => timer,
            status: now.status,
            endsAt: () => now.endsAt,
          ),
        );
      case Err():
        emit(state.copyWith(failed: true));
    }
  }

  void pickTheme(String id) {
    if (state.library?.theme(id) case final theme?) _changed(theme.mix);
  }

  void add(String id) => _edit((mix) => mix.adding(id));

  void remove(String id) => _edit((mix) => mix.removing(id));

  void setVolume(String id, double volume) =>
      _edit((mix) => mix.withVolume(id, volume), settled: false);

  void _edit(SoundMix Function(SoundMix) edit, {bool settled = true}) {
    if (state.mix case final mix?) _changed(edit(mix), settled: settled);
  }

  void _changed(SoundMix mix, {bool settled = true}) {
    if (mix == state.mix) return;
    emit(state.copyWith(mix: mix));
    unawaited(_apply(mix));
    if (!firstMix) return;
    _saving?.cancel();
    if (settled) {
      unawaited(_keep());
    } else {
      _saving = Timer(saveAfter, () => unawaited(_keep()));
    }
  }

  Future<void> _apply(SoundMix mix) async {
    if (await _change(mix) case Err(:final failure)) {
      Log.e('soundscape', 'Mix not changed', failure);
      _tell(SoundMixNotice.notPlayed);
    }
  }

  /// Saves the mix as the first mix; a failure is logged, as the bed plays
  /// on and the Sounds tab can save it again.
  Future<void> _keep() async {
    _saving = null;
    if (state.mix case final mix?) {
      if (await _save(mix) case Err(:final failure)) {
        Log.e('soundscape', 'First mix not saved', failure);
      }
    }
  }

  Future<void> togglePlay() async {
    final mix = state.mix;
    if (mix == null) return;
    final result = state.playing
        ? await _stop()
        : await _play((mix: mix, timer: state.timer));
    if (result case Err(:final failure)) {
      Log.e('soundscape', 'Play or stop failed', failure);
      _tell(SoundMixNotice.notPlayed);
    }
  }

  Future<void> setTimer(Duration? timer) async {
    emit(state.copyWith(timer: () => timer));
    if (await _setTimer(timer) case Err(:final failure)) {
      Log.e('soundscape', 'Timer not set', failure);
    }
  }

  Future<void> save() async {
    final mix = state.mix;
    if (mix == null) return;
    final saved = await _save(mix);
    _tell(saved is Ok ? SoundMixNotice.saved : SoundMixNotice.notSaved);
  }

  void _tell(SoundMixNotice notice) {
    if (!isClosed) emit(state.copyWith(notice: notice));
  }

  @override
  Future<void> close() async {
    await _playbacks?.cancel();
    if (_saving?.isActive ?? false) {
      _saving!.cancel();
      await _keep();
    }
    return super.close();
  }
}
