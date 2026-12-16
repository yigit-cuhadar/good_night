import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';

import '../../analytics/domain/analytics.dart';
import '../../../core/l10n/l10n.dart';
import '../domain/soundscape.dart';
import '../domain/soundscape_usecases.dart';

/// The thunder layers' ids in the catalog: Storm's own and the distant
/// one it offers.
const thunderLayers = {'near_thunder', 'far_thunder'};

/// Something to tell once, in a snackbar.
enum SoundMixNotice { saved, notSaved, notPlayed, notDownloaded, full }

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
    this.myMix,
  });

  /// The My mix chip's id among the themes' (AS5 A).
  static const myMixChip = '#my_mix';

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

  /// The one My mix: the last custom mix, kept while a theme's own mix is
  /// open, so it stays one tap away on its chip; null until there is one.
  final SoundMix? myMix;

  /// The mix holds a layer from another theme: it is My mix, and its
  /// theme the one it started from, whose scene stays.
  bool get custom => switch ((library, mix)) {
    (final library?, final mix?) => library.isCustom(mix),
    _ => false,
  };

  /// The page's title: "My mix", or the theme's name, in the app's
  /// language now.
  String? get title {
    final l10n = currentLocalizations();
    return custom ? l10n.soundscapeMyMix : theme?.nameIn(l10n.languageCode);
  }

  /// The id of the chip picked: [myMixChip] or the theme's.
  String? get chip => custom ? myMixChip : mix?.theme;

  /// The mix holds as many layers as it can, those waiting included.
  bool get full =>
      (mix?.layers.length ?? 0) + waiting.length >= SoundMix.maxLayers;

  /// The library by theme for the All sounds sheet (AS2 A): the mix's
  /// theme first, then the others in the chips' order.
  List<SoundTheme> get libraryThemes => [
    ...?library?.themes.where((t) => t.id == mix?.theme),
    ...?library?.themes.where((t) => t.id != mix?.theme),
  ];

  /// What the chip [id] needs on the device: My mix's layers and its
  /// theme's scene, or a theme's ([SoundLibrary.themeFiles]).
  SoundFiles chipFiles(String id) => switch ((library, myMix)) {
    (final library?, final myMix?) when id == myMixChip => SoundFiles.of(
      myMix,
    ).and(SoundFiles(scenes: library.themeFiles(myMix.theme).scenes)),
    (final library?, _) => library.themeFiles(id),
    _ => const SoundFiles(),
  };

  bool get playing => status != SoundPlaybackStatus.stopped;

  /// Thunder is in the mix and playing, so its rumbles are heard.
  bool get thundering =>
      playing &&
      (mix?.layers.any((l) => thunderLayers.contains(l.id)) ?? false);

  SoundTheme? get theme => switch ((library, mix)) {
    (final library?, final mix?) => library.theme(mix.theme),
    _ => null,
  };

  /// Whether every file the chip [id] needs is on the device; true until
  /// known, so no chip shows the download glyph before.
  bool hasChip(String id) =>
      onDevice == null || onDevice!.hasAll(chipFiles(id));

  /// The orbs floating around the ring (AS6): the theme's own layers not
  /// in the mix or waiting, the ring's then the inactive ones.
  List<String> get others => [
    for (final id in [...?theme?.own])
      if (!(mix?.has(id) ?? false) && !waiting.containsKey(id)) id,
  ];

  /// The name a failed download's snackbar gives, in the app's language
  /// now.
  String? get failedName {
    final l10n = currentLocalizations();
    return switch (failedDownload) {
      (kind: SoundDownloadKind.layer, :final id) =>
        library?.layer(id)?.nameIn(l10n.languageCode),
      (kind: SoundDownloadKind.theme, id: myMixChip) => l10n.soundscapeMyMix,
      (kind: _, :final id) => library?.theme(id)?.nameIn(l10n.languageCode),
      null => null,
    };
  }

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
    SoundMix? myMix,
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
    myMix: myMix ?? this.myMix,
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
    myMix,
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
    this._scenePicture,
    this._saveMine,
    this._analytics, {
    required this.place,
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
  final SaveMyMix _saveMine;
  final Analytics _analytics;

  /// Where the mixer is, for `sound_play`.
  final SoundPlace place;

  /// Onboarding's First mix: the music bed plays the mix.
  bool get firstMix => place == SoundPlace.firstMix;
  StreamSubscription<SoundPlayback>? _playbacks;
  Timer? _saving;

  /// The downloads this cubit started, by theme and by layer.
  final _themeDownloads = <String, StreamSubscription<double>>{};
  final _layerDownloads = <String, StreamSubscription<double>>{};

  /// The mix's missing files downloading before it plays, and which.
  StreamSubscription<double>? _preparing;
  SoundFiles? _preparingFor;

  /// A play is under way: another waits for it, and changes meanwhile
  /// are applied once it is done.
  var _playingNow = false;

  /// Closed or closing: nothing plays, switches or emits any more.
  var _closing = false;
  bool get _gone => _closing || isClosed;

  Future<void> load() async {
    _playbacks ??= _watch().listen((p) {
      if (!_gone) {
        emit(state.copyWith(status: p.status, endsAt: () => p.endsAt));
      }
    });
    final sounds = await _saved();
    if (_gone) return;
    switch (sounds) {
      case Ok(value: (:final library, :final mix, :final myMix, :final timer)):
        final now = _watch.now;
        final open = !firstMix && now.playing ? now.mix ?? mix : mix;
        emit(
          state.copyWith(
            library: library,
            mix: open,
            myMix: library.isCustom(open) ? open : myMix,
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

  /// Picks a chip, a theme's or My mix ([SoundMixState.myMixChip]): its
  /// mix at once when it is on the device, else once it is downloaded,
  /// unless another chip is picked first. A theme's own mix replaces My
  /// mix in the ring without asking; My mix stays on its chip (AS5 A).
  void pickTheme(String id) {
    if (_chipMix(id) == null) return;
    if (state.onDevice != null && state.hasChip(id)) {
      emit(state.copyWith(pendingTheme: () => null));
      _switchTo(id);
      return;
    }
    emit(state.copyWith(pendingTheme: () => id));
    if (!_themeDownloads.containsKey(id)) _downloadTheme(id);
  }

  SoundMix? _chipMix(String id) => id == SoundMixState.myMixChip
      ? state.myMix
      : state.library?.theme(id)?.mix;

  void _switchTo(String chip) {
    final mix = _chipMix(chip);
    if (mix == null) return;
    // Layers still landing belong to the mix left.
    emit(state.copyWith(waiting: const {}));
    _changed(mix);
    unawaited(_readScene());
  }

  void _downloadTheme(String id) {
    _progress(themes: {id: 0});
    _themeDownloads[id] = _download(state.chipFiles(id)).listen(
      (share) => _progress(themes: {id: share}),
      onError: (Object error) {
        _themeDownloads.remove(id);
        Log.e('soundscape', 'Theme $id not downloaded', error);
        if (_gone) return;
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
        if (_gone) return;
        final pending = state.pendingTheme == id;
        emit(
          state.copyWith(
            themeDownloads: {...state.themeDownloads}..remove(id),
            pendingTheme: pending ? () => null : null,
          ),
        );
        if (pending) _switchTo(id);
      },
      cancelOnError: true,
    );
  }

  /// Adds a layer to the mix: at once when it is on the device, else it
  /// waits in the ring until it lands.
  void add(String id) {
    final mix = state.mix;
    if (mix == null) return;
    if (mix.has(id) || state.waiting.containsKey(id) || state.full) return;
    if (state.onDevice?.layers.contains(id) ?? false) {
      _edit((mix) => mix.adding(id));
      return;
    }
    emit(state.copyWith(waiting: {...state.waiting, id: 0}));
    _layerDownloads[id] ??= _download(SoundFiles(layers: {id})).listen(
      (share) => _progress(layers: {id: share}),
      onError: (Object error) {
        _layerDownloads.remove(id);
        Log.e('soundscape', 'Layer $id not downloaded', error);
        if (_gone || !state.waiting.containsKey(id)) return;
        emit(state.copyWith(waiting: {...state.waiting}..remove(id)));
        _tellNotDownloaded((kind: SoundDownloadKind.layer, id: id));
      },
      onDone: () async {
        _layerDownloads.remove(id);
        await _readDevice();
        if (_gone || !state.waiting.containsKey(id)) return;
        emit(state.copyWith(waiting: {...state.waiting}..remove(id)));
        // Waiting layers count towards the limit, so this holds unless the
        // mix was replaced meanwhile; then it springs back out.
        final mix = state.mix;
        if (mix == null || mix.adding(id) == mix) {
          if (!(mix?.has(id) ?? false)) _tell(SoundMixNotice.full);
          return;
        }
        _edit((mix) => mix.adding(id));
      },
      cancelOnError: true,
    );
  }

  /// A layer tapped in the All sounds sheet (AS3 A): out of the mix (or
  /// of the ring while it waits) when there, else added as [add] does;
  /// nothing while the mix is full (AS4 A).
  void toggleLayer(String id) {
    if ((state.mix?.has(id) ?? false) || state.waiting.containsKey(id)) {
      remove(id);
    } else if (!state.full) {
      add(id);
    }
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

  /// How often a scatter layer plays (FQ2 C, FQ3 A).
  void setFrequency(String id, int frequency) =>
      _edit((mix) => mix.withFrequency(id, frequency));

  /// The progress of downloads still followed: a theme's chip, a layer
  /// still waiting.
  void _progress({
    Map<String, double> themes = const {},
    Map<String, double> layers = const {},
  }) {
    if (_gone) return;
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
    if (_gone) return;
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
    if (_gone || state.mix?.theme != theme.id) return;
    emit(state.copyWith(scenePicture: () => picture.valueOrNull));
  }

  void _edit(SoundMix Function(SoundMix) edit, {bool settled = true}) {
    if (state.mix case final mix?) _changed(edit(mix), settled: settled);
  }

  void _changed(SoundMix mix, {bool settled = true}) {
    if (mix == state.mix) return;
    final custom = state.library?.isCustom(mix) ?? false;
    emit(state.copyWith(mix: mix, myMix: custom ? mix : null));
    if (!_playingNow) unawaited(_apply(mix));
    // Play pressed meanwhile plays the mix shown.
    if (state.starting) _prepare();
    if (!firstMix && !custom) return;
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

  /// Saves the mix as the first mix (in [firstMix]), else My mix as it
  /// changes; a failure is logged, as the mix plays on and is saved again
  /// at its next change or by Save mix.
  Future<void> _keep() async {
    _saving = null;
    if (firstMix) {
      if (state.mix case final mix?) {
        if (await _save(mix) case Err(:final failure)) {
          Log.e('soundscape', 'First mix not saved', failure);
        }
      }
    } else if (state.myMix case final mine?) {
      if (await _saveMine(mine) case Err(:final failure)) {
        Log.e('soundscape', 'My mix not saved', failure);
      }
    }
  }

  /// Stops the sounds, or plays the mix: once its missing files are
  /// downloaded, [SoundMixState.starting] meanwhile, then the mix shown by
  /// then; a failed download is told as one.
  Future<void> togglePlay() async {
    if (state.mix == null || state.starting || _playingNow) return;
    if (state.playing) {
      if (await _stop() case Err(:final failure)) {
        Log.e('soundscape', 'Stop failed', failure);
        _tell(SoundMixNotice.notPlayed);
      }
      return;
    }
    if (_missing().isEmpty) return _playShown();
    emit(state.copyWith(starting: true));
    _prepare();
  }

  /// The files of the mix shown not on the device; none until known.
  SoundFiles _missing() => switch ((state.mix, state.onDevice)) {
    (final mix?, final onDevice?) => SoundFiles.of(mix).without(onDevice),
    _ => const SoundFiles(),
  };

  /// Downloads what the mix shown lacks, then plays it. A change that
  /// needs no file the download lacks lets it go on (a volume, a layer
  /// out); one that does starts it again for the mix shown, and one that
  /// needs nothing more plays at once.
  void _prepare() {
    final missing = _missing();
    if (!missing.isEmpty &&
        _preparing != null &&
        _preparingFor!.hasAll(missing)) {
      return;
    }
    unawaited(_preparing?.cancel());
    _preparing = null;
    _preparingFor = null;
    if (missing.isEmpty) {
      if (!_playingNow) unawaited(_playShown());
      return;
    }
    _preparingFor = missing;
    _preparing = _download(missing).listen(
      null,
      onError: (Object error) {
        _preparing = null;
        _preparingFor = null;
        Log.e('soundscape', 'Mix not downloaded', error);
        if (_gone) return;
        emit(state.copyWith(starting: false));
        _tellNotDownloaded((
          kind: SoundDownloadKind.play,
          id: state.mix!.theme,
        ));
      },
      onDone: () {
        _preparing = null;
        _preparingFor = null;
        if (_gone || !state.starting) return;
        emit(state.copyWith(onDevice: state.onDevice?.and(missing)));
        _prepare();
      },
      cancelOnError: true,
    );
  }

  /// Plays the mix shown; one changed while it starts follows once it has.
  Future<void> _playShown() async {
    _playingNow = true;
    final mix = state.mix!;
    final played = await _play((mix: mix, timer: state.timer));
    _playingNow = false;
    if (_gone) return;
    if (state.starting) emit(state.copyWith(starting: false));
    if (played case Err(:final failure)) {
      Log.e('soundscape', 'Play failed', failure);
      _tell(SoundMixNotice.notPlayed);
      return;
    }
    unawaited(
      _analytics.soundPlay(
        theme: mix.theme,
        custom: state.library?.isCustom(mix) ?? false,
        where: place,
        timer: state.timer,
      ),
    );
    if (state.mix case final shown? when shown != mix) {
      await _apply(shown);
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
    if (saved is Ok) {
      unawaited(
        _analytics.mixSave(
          theme: mix.theme,
          custom: state.library?.isCustom(mix) ?? false,
        ),
      );
    }
    _tell(saved is Ok ? SoundMixNotice.saved : SoundMixNotice.notSaved);
  }

  void _tell(SoundMixNotice notice) {
    if (!_gone) emit(state.copyWith(notice: notice));
  }

  void _tellNotDownloaded(SoundDownload download) {
    if (_gone) return;
    emit(
      state.copyWith(
        notice: SoundMixNotice.notDownloaded,
        failedDownload: download,
      ),
    );
  }

  @override
  Future<void> close() async {
    _closing = true;
    await _preparing?.cancel();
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
