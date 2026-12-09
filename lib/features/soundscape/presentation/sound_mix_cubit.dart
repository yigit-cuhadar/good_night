import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';

import '../domain/soundscape.dart';
import '../domain/soundscape_usecases.dart';

/// The thunder layers' ids in the catalog: Storm's own and the distant
/// one it offers.
const thunderLayers = {'near_thunder', 'far_thunder'};

/// Something to tell once, in a snackbar.
enum SoundMixNotice { saved, notSaved, notPlayed, notDownloaded }

/// What a download was for: a theme picked, a layer dragged in, or the
/// mix played ([SoundMixCubit.retryDownload] does it again).
enum SoundDownloadKind { theme, layer, play }

typedef SoundDownload = ({SoundDownloadKind kind, String id});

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
    this.onDevice,
    this.themeDownloads = const {},
    this.pendingTheme,
    this.waiting = const {},
    this.starting = false,
    this.scenePicture,
    this.failedDownload,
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

  /// The library's files on the device; null until read.
  final SoundFiles? onDevice;

  /// The themes downloading, with the share of their bytes landed: their
  /// chips fill (DL3t B).
  final Map<String, double> themeDownloads;

  /// The theme picked last while not on the device: the mix switches to it
  /// once it is downloaded, unless another is picked first.
  final String? pendingTheme;

  /// The layers dragged into the ring while not on the device, in order,
  /// with the share of their bytes landed: each joins the mix as it lands
  /// (DL5 C).
  final Map<String, double> waiting;

  /// Play was pressed and the mix's missing files are downloading.
  final bool starting;

  /// The picture of the mix's theme's scene, for a theme from the catalog,
  /// once downloaded (DL8 B).
  final String? scenePicture;

  /// What the last [SoundMixNotice.notDownloaded] was about.
  final SoundDownload? failedDownload;

  bool get playing => status != SoundPlaybackStatus.stopped;

  /// Thunder is in the mix and playing, so its rumbles are heard.
  bool get thundering =>
      playing &&
      (mix?.layers.any((l) => thunderLayers.contains(l.id)) ?? false);

  SoundTheme? get theme => switch ((library, mix)) {
    (final library?, final mix?) => library.theme(mix.theme),
    _ => null,
  };

  /// Whether every file [theme] needs is on the device; true until known,
  /// so no chip shows the download glyph before.
  bool hasTheme(String theme) => switch ((library, onDevice)) {
    (final library?, final onDevice?) => onDevice.hasAll(
      library.themeFiles(theme),
    ),
    _ => true,
  };

  /// The orbs floating around the ring: the theme's own layers taken out
  /// of the mix, then the others it offers, none in the mix or waiting.
  List<String> get others => [
    for (final id in [...?theme?.layers.map((l) => l.id), ...?theme?.others])
      if (!(mix?.has(id) ?? false) && !waiting.containsKey(id)) id,
  ];

  /// The name a failed download's snackbar gives.
  String? get failedName => switch (failedDownload) {
    (kind: SoundDownloadKind.layer, :final id) => library?.layer(id)?.name,
    (kind: _, :final id) => library?.theme(id)?.name,
    null => null,
  };

  SoundMixState copyWith({
    SoundLibrary? library,
    SoundMix? mix,
    Duration? Function()? timer,
    SoundPlaybackStatus? status,
    DateTime? Function()? endsAt,
    bool? failed,
    SoundMixNotice? notice,
    SoundFiles? onDevice,
    Map<String, double>? themeDownloads,
    String? Function()? pendingTheme,
    Map<String, double>? waiting,
    bool? starting,
    String? Function()? scenePicture,
    SoundDownload? failedDownload,
  }) => SoundMixState(
    library: library ?? this.library,
    mix: mix ?? this.mix,
    timer: timer == null ? this.timer : timer(),
    status: status ?? this.status,
    endsAt: endsAt == null ? this.endsAt : endsAt(),
    failed: failed ?? this.failed,
    notice: notice ?? this.notice,
    notices: notice == null ? notices : notices + 1,
    onDevice: onDevice ?? this.onDevice,
    themeDownloads: themeDownloads ?? this.themeDownloads,
    pendingTheme: pendingTheme == null ? this.pendingTheme : pendingTheme(),
    waiting: waiting ?? this.waiting,
    starting: starting ?? this.starting,
    scenePicture: scenePicture == null ? this.scenePicture : scenePicture(),
    failedDownload: failedDownload ?? this.failedDownload,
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
    onDevice,
    themeDownloads,
    pendingTheme,
    waiting,
    starting,
    scenePicture,
    failedDownload,
  ];
}

/// The mixer of the Sounds tab and of onboarding's First mix: themes,
/// layers added, removed and balanced, heard at once while playing. The
/// Sounds tab plays, stops, sets the timer and saves the mix by its
/// button; in onboarding ([firstMix]) the music bed plays it and every
/// change is saved as the first mix.
///
/// It opens on the mix playing, or else on the saved mix (the main theme
/// before one is saved). What is not on the device is downloaded as it is
/// asked for: a theme picked (the current one plays on, and the newest
/// pick switches once it lands), a layer dragged in (it waits in the ring
/// and joins as it lands), the mix played. A download whose page closes
/// stops unless another waits for it.
class SoundMixCubit extends Cubit<SoundMixState> {
  SoundMixCubit(
    this._saved,
    this._save,
    this._setTimer,
    this._play,
    this._change,
    this._stop,
    this._watch,
    this._onDevice,
    this._download,
    this._scenePicture, {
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
  final GetSoundsOnDevice _onDevice;
  final DownloadSounds _download;
  final GetScenePicture _scenePicture;
  final bool firstMix;
  StreamSubscription<SoundPlayback>? _playbacks;
  Timer? _saving;

  /// The downloads this cubit started, by theme and by layer.
  final _themeDownloads = <String, StreamSubscription<double>>{};
  final _layerDownloads = <String, StreamSubscription<double>>{};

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
        await _readDevice();
        await _readScene();
      case Err():
        emit(state.copyWith(failed: true));
    }
  }

  /// Picks a theme: at once when it is on the device, else once it is
  /// downloaded, unless another theme is picked first.
  void pickTheme(String id) {
    final theme = state.library?.theme(id);
    if (theme == null) return;
    if (state.onDevice != null && state.hasTheme(id)) {
      emit(state.copyWith(pendingTheme: () => null));
      _switchTo(theme);
      return;
    }
    emit(state.copyWith(pendingTheme: () => id));
    if (!_themeDownloads.containsKey(id)) _downloadTheme(id);
  }

  void _switchTo(SoundTheme theme) {
    // Layers still landing belong to the theme left.
    emit(state.copyWith(waiting: const {}));
    _changed(theme.mix);
    unawaited(_readScene());
  }

  void _downloadTheme(String id) {
    _progress(themes: {id: 0});
    _themeDownloads[id] = _download(state.library!.themeFiles(id)).listen(
      (share) => _progress(themes: {id: share}),
      onError: (Object error) {
        _themeDownloads.remove(id);
        Log.e('soundscape', 'Theme $id not downloaded', error);
        if (isClosed) return;
        emit(
          state.copyWith(
            themeDownloads: {...state.themeDownloads}..remove(id),
            pendingTheme: state.pendingTheme == id ? () => null : null,
          ),
        );
        _tellNotDownloaded((kind: SoundDownloadKind.theme, id: id));
      },
      onDone: () async {
        _themeDownloads.remove(id);
        await _readDevice();
        if (isClosed) return;
        final pending = state.pendingTheme == id;
        emit(
          state.copyWith(
            themeDownloads: {...state.themeDownloads}..remove(id),
            pendingTheme: pending ? () => null : null,
          ),
        );
        if (pending) {
          if (state.library?.theme(id) case final theme?) _switchTo(theme);
        }
      },
      cancelOnError: true,
    );
  }

  /// Adds a layer to the mix: at once when it is on the device, else it
  /// waits in the ring until it lands.
  void add(String id) {
    final mix = state.mix;
    if (mix == null) return;
    if (state.onDevice?.layers.contains(id) ?? false) {
      _edit((mix) => mix.adding(id));
      return;
    }
    if (mix.has(id) ||
        state.waiting.containsKey(id) ||
        mix.layers.length + state.waiting.length >= SoundMix.maxLayers) {
      return;
    }
    emit(state.copyWith(waiting: {...state.waiting, id: 0}));
    _layerDownloads[id] ??= _download(SoundFiles(layers: {id})).listen(
      (share) => _progress(layers: {id: share}),
      onError: (Object error) {
        _layerDownloads.remove(id);
        Log.e('soundscape', 'Layer $id not downloaded', error);
        if (isClosed || !state.waiting.containsKey(id)) return;
        emit(state.copyWith(waiting: {...state.waiting}..remove(id)));
        _tellNotDownloaded((kind: SoundDownloadKind.layer, id: id));
      },
      onDone: () async {
        _layerDownloads.remove(id);
        await _readDevice();
        if (isClosed || !state.waiting.containsKey(id)) return;
        emit(state.copyWith(waiting: {...state.waiting}..remove(id)));
        _edit((mix) => mix.adding(id));
      },
      cancelOnError: true,
    );
  }

  /// Takes a layer out of the mix, or out of the ring while it waits (its
  /// download goes on, and it is then simply on the device).
  void remove(String id) {
    if (state.waiting.containsKey(id)) {
      emit(state.copyWith(waiting: {...state.waiting}..remove(id)));
      return;
    }
    _edit((mix) => mix.removing(id));
  }

  void setVolume(String id, double volume) =>
      _edit((mix) => mix.withVolume(id, volume), settled: false);

  /// The progress of downloads still followed: a theme's chip, a layer
  /// still waiting.
  void _progress({
    Map<String, double> themes = const {},
    Map<String, double> layers = const {},
  }) {
    if (isClosed) return;
    emit(
      state.copyWith(
        themeDownloads: {...state.themeDownloads, ...themes},
        waiting: {
          ...state.waiting,
          for (final MapEntry(:key, :value) in layers.entries)
            if (state.waiting.containsKey(key)) key: value,
        },
      ),
    );
  }

  Future<void> _readDevice() async {
    final files = await _onDevice();
    if (isClosed) return;
    switch (files) {
      case Ok(:final value):
        emit(state.copyWith(onDevice: value));
      case Err(:final failure):
        Log.e('soundscape', 'Sounds on the device not read', failure);
    }
  }

  /// The scene picture of the mix's theme, when it brings one.
  Future<void> _readScene() async {
    final theme = state.theme;
    if (theme == null || !theme.hasScene) {
      if (state.scenePicture != null) {
        emit(state.copyWith(scenePicture: () => null));
      }
      return;
    }
    final picture = await _scenePicture(theme.id);
    if (isClosed || state.mix?.theme != theme.id) return;
    emit(state.copyWith(scenePicture: () => picture.valueOrNull));
  }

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

  /// Stops the sounds, or plays the mix: with its missing files downloaded
  /// first, [SoundMixState.starting] meanwhile, and a failed download told
  /// as one.
  Future<void> togglePlay() async {
    final mix = state.mix;
    if (mix == null || state.starting) return;
    if (state.playing) {
      if (await _stop() case Err(:final failure)) {
        Log.e('soundscape', 'Stop failed', failure);
        _tell(SoundMixNotice.notPlayed);
      }
      return;
    }
    final missing = !(state.onDevice?.hasAll(SoundFiles.of(mix)) ?? true);
    if (missing) emit(state.copyWith(starting: true));
    final played = await _play((mix: mix, timer: state.timer));
    if (isClosed) return;
    if (missing) {
      emit(state.copyWith(starting: false));
      await _readDevice();
    }
    if (played case Err(:final failure)) {
      Log.e('soundscape', 'Play failed', failure);
      if (missing && !(state.onDevice?.hasAll(SoundFiles.of(mix)) ?? false)) {
        _tellNotDownloaded((kind: SoundDownloadKind.play, id: mix.theme));
      } else {
        _tell(SoundMixNotice.notPlayed);
      }
    }
  }

  /// Tries the failed download again: picks the theme, drags the layer in
  /// or plays the mix again.
  Future<void> retryDownload() async => switch (state.failedDownload) {
    (kind: SoundDownloadKind.theme, :final id) => pickTheme(id),
    (kind: SoundDownloadKind.layer, :final id) => add(id),
    (kind: SoundDownloadKind.play, id: _) => await togglePlay(),
    null => null,
  };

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

  void _tellNotDownloaded(SoundDownload download) {
    if (isClosed) return;
    emit(
      state.copyWith(
        notice: SoundMixNotice.notDownloaded,
        failedDownload: download,
      ),
    );
  }

  @override
  Future<void> close() async {
    await _playbacks?.cancel();
    for (final download in [
      ..._themeDownloads.values,
      ..._layerDownloads.values,
    ]) {
      await download.cancel();
    }
    if (_saving?.isActive ?? false) {
      _saving!.cancel();
      await _keep();
    }
    return super.close();
  }
}
