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

/// Something to tell once, in a snackbar: [full] a layer that sprang back
/// out of a full mix, [mixesFull] Save mix with [NamedMix.maxCount] named
/// mixes, [deleted] a named mix deleted (with Undo).
enum SoundMixNotice {
  saved,
  notSaved,
  notPlayed,
  notDownloaded,
  full,
  mixesFull,
  deleted,
  notDeleted,
}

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
    this.named,
    this.mixes = const [],
  });

  /// A named mix's chip id among the themes' ids, which never start so.
  static String mixChip(String id) => '#$id';

  /// The named mix's id of the chip [id]; null for a theme's.
  static String? mixOf(String id) =>
      id.startsWith('#') ? id.substring(1) : null;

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

  /// The id of the named mix the mix is (NM), which saves itself as it
  /// changes; null while it is its theme's, edited or not.
  final String? named;

  /// The named mixes, newest first; none in First mix.
  final List<NamedMix> mixes;

  /// The named mix the mix is.
  NamedMix? get namedMix => mixes.where((m) => m.id == named).firstOrNull;

  /// The named mix of the chip [id], if it is one's.
  NamedMix? mixOfChip(String id) => switch (mixOf(id)) {
    final named? => mixes.where((m) => m.id == named).firstOrNull,
    null => null,
  };

  /// Save mix has no room for another named mix.
  bool get mixesFull => mixes.length >= NamedMix.maxCount;

  /// The page's title: the named mix's name, else its theme's in the
  /// app's language now.
  String? get title =>
      namedMix?.name ?? theme?.nameIn(currentLocalizations().languageCode);

  /// The id of the chip picked: the named mix's ([mixChip]) or the
  /// theme's.
  String? get chip => switch (named) {
    final named? => mixChip(named),
    null => mix?.theme,
  };

  /// The mix holds as many layers as it can, those waiting included.
  bool get full =>
      (mix?.layers.length ?? 0) + waiting.length >= SoundMix.maxLayers;

  /// The library by theme for the All sounds sheet (AS2 A): the mix's
  /// theme first, then the others in the chips' order.
  List<SoundTheme> get libraryThemes => [
    ...?library?.themes.where((t) => t.id == mix?.theme),
    ...?library?.themes.where((t) => t.id != mix?.theme),
  ];

  /// What the chip [id] needs on the device: a named mix's layers and its
  /// theme's scene, or a theme's ([SoundLibrary.themeFiles]).
  SoundFiles chipFiles(String id) => switch ((library, mixOfChip(id))) {
    (final library?, final named?) => SoundFiles.of(
      named.mix,
    ).and(SoundFiles(scenes: library.themeFiles(named.mix.theme).scenes)),
    (final library?, null) when mixOf(id) == null => library.themeFiles(id),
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
      (kind: SoundDownloadKind.theme, :final id) when mixOf(id) != null =>
        mixOfChip(id)?.name,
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
    String? Function()? named,
    List<NamedMix>? mixes,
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
    named: named == null ? this.named : named(),
    mixes: mixes ?? this.mixes,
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
    named,
    mixes,
  ];
}

/// The mixer of the Sounds tab, Night setup, Sleep mode and onboarding's
/// First mix: themes and named mixes, layers added, removed and balanced,
/// heard at once while playing. The mix is kept as the one to open on at
/// every change, with the named mix it is; a named mix saves itself as it
/// changes. Save mix keeps a theme's mix under a name (NM). In onboarding
/// ([firstMix]) the music bed plays it and there are no named mixes.
///
/// It opens on the mix playing, or else on the kept mix (the main theme
/// before one is kept). What is not on the device is downloaded as it is
/// asked for: a chip picked (the current one plays on, and the newest
/// pick switches once it lands), a layer dragged in (it waits in the ring
/// and joins as it lands), the mix played. A download whose page closes
/// stops unless another waits for it.
class SoundMixCubit extends Cubit<SoundMixState> {
  SoundMixCubit(
    this._saved,
    this._keepMix,
    this._setTimer,
    this._play,
    this._change,
    this._stop,
    this._watch,
    this._onDevice,
    this._download,
    this._scenePicture,
    this._saveNamed,
    this._keepNamed,
    this._deleteNamed,
    this._restoreNamed,
    this._watchNamed,
    this._analytics, {
    required this.place,
  }) : super(const SoundMixState());

  /// A volume is kept once pinching has rested this long.
  static const saveAfter = Duration(milliseconds: 400);

  final GetSavedSounds _saved;
  final KeepMix _keepMix;
  final SetSoundTimer _setTimer;
  final PlaySounds _play;
  final ChangeSounds _change;
  final StopSounds _stop;
  final WatchSounds _watch;
  final GetSoundsOnDevice _onDevice;
  final DownloadSounds _download;
  final GetScenePicture _scenePicture;
  final SaveNamedMix _saveNamed;
  final KeepNamedMix _keepNamed;
  final DeleteNamedMix _deleteNamed;
  final RestoreNamedMix _restoreNamed;
  final WatchNamedMixes _watchNamed;
  final Analytics _analytics;

  /// Where the mixer is, for `sound_play`.
  final SoundPlace place;

  /// Onboarding's First mix: the music bed plays the mix.
  bool get firstMix => place == SoundPlace.firstMix;
  StreamSubscription<SoundPlayback>? _playbacks;
  StreamSubscription<List<NamedMix>>? _named;
  Timer? _saving;

  /// The named mix was edited since it was last written.
  var _namedEdited = false;

  /// Writes of the named mix not landed yet.
  var _namedWrites = 0;

  /// What the last failed save was, for Try again.
  Future<void> Function()? _retry;

  /// The named mix deleted last, and whether it was the one open, for
  /// Undo.
  ({NamedMix mix, bool open})? _deleted;

  /// The downloads this cubit started, by chip and by layer.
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
      case Ok(
        value: (
          :final library,
          :final mix,
          :final named,
          :final mixes,
          :final timer,
        ),
      ):
        final now = _watch.now;
        final playing = firstMix || !now.playing ? null : now.mix;
        final other = playing != null && playing != mix;
        emit(
          state.copyWith(
            library: library,
            mix: other ? playing : mix,
            named: () => firstMix || other ? null : named,
            mixes: firstMix ? const [] : mixes,
            timer: () => timer,
            status: now.status,
            endsAt: () => now.endsAt,
          ),
        );
        if (!firstMix) {
          _named ??= _watchNamed().listen(
            _mixesChanged,
            onError: (Object error) =>
                Log.e('soundscape', 'Named mixes not watched', error),
          );
        }
        await _readDevice();
        await _readScene();
      case Err():
        emit(state.copyWith(failed: true));
    }
  }

  /// The named mixes as changed anywhere (another mixer, the backup). The
  /// open one takes its new name, and its new mix unless an edit here is
  /// not written yet; gone, the mix falls back to its theme's. Either
  /// changes what plays and what is kept only while this mix is the one
  /// playing: another mixer may be playing its own.
  void _mixesChanged(List<NamedMix> mixes) {
    if (_gone) return;
    final open = state.namedMix;
    if (open == null) return emit(state.copyWith(mixes: mixes));
    final playing = _watch.now.mix == state.mix;
    final still = mixes.where((m) => m.id == open.id).firstOrNull;
    if (still == null) {
      _namedEdited = false;
      emit(state.copyWith(mixes: mixes, named: () => null));
      if (playing) return pickTheme(open.mix.theme);
      _saving?.cancel();
      _saving = null;
      final theme = state.library?.theme(open.mix.theme)?.mix;
      if (theme != null) {
        emit(state.copyWith(mix: theme, waiting: const {}));
        unawaited(_readScene());
      }
      return;
    }
    final unsaved =
        _namedEdited || (_saving?.isActive ?? false) || _namedWrites > 0;
    final mix = unsaved ? open.mix : still.mix;
    emit(
      state.copyWith(
        mixes: [
          for (final m in mixes) m.id == open.id ? m.copyWith(mix: mix) : m,
        ],
      ),
    );
    if (playing) {
      _show(mix);
    } else if (mix != state.mix) {
      emit(state.copyWith(mix: mix));
    }
  }

  /// Picks a chip, a theme's or a named mix's
  /// ([SoundMixState.mixChip]): its mix at once when it is on the device,
  /// else once it is downloaded, unless another chip is picked first.
  /// Edits not saved under a name are dropped.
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

  SoundMix? _chipMix(String id) => SoundMixState.mixOf(id) == null
      ? state.library?.theme(id)?.mix
      : state.mixOfChip(id)?.mix;

  void _switchTo(String chip) {
    final mix = _chipMix(chip);
    if (mix == null) return;
    unawaited(_flushNamed());
    // Layers still landing belong to the mix left.
    emit(
      state.copyWith(waiting: const {}, named: () => SoundMixState.mixOf(chip)),
    );
    _show(mix);
    _keepSoon();
    unawaited(_readScene());
  }

  void _downloadTheme(String id) {
    _progress(themes: {id: 0});
    _themeDownloads[id] = _download(state.chipFiles(id)).listen(
      (share) => _progress(themes: {id: share}),
      onError: (Object error) {
        _themeDownloads.remove(id);
        Log.e('soundscape', 'Chip $id not downloaded', error);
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

  /// The progress of downloads still followed: a chip's, a layer still
  /// waiting.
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

  /// Changes the mix shown, and the named mix it is with it; kept at
  /// once, or once a pinch has rested ([settled] false).
  void _edit(SoundMix Function(SoundMix) edit, {bool settled = true}) {
    final mix = state.mix;
    if (mix == null) return;
    final edited = edit(mix);
    if (edited == mix) return;
    if (state.namedMix case final named?) {
      _namedEdited = true;
      emit(
        state.copyWith(
          mixes: [
            for (final m in state.mixes)
              m.id == named.id ? m.copyWith(mix: edited) : m,
          ],
        ),
      );
    }
    _show(edited);
    if (settled) {
      _keepSoon();
    } else {
      _saving?.cancel();
      _saving = Timer(saveAfter, () => unawaited(_keep()));
    }
  }

  /// Shows [mix] and plays it when the sounds play.
  void _show(SoundMix mix) {
    if (mix == state.mix) return;
    emit(state.copyWith(mix: mix));
    if (!_playingNow) unawaited(_apply(mix));
    // Play pressed meanwhile plays the mix shown.
    if (state.starting) _prepare();
  }

  void _keepSoon() {
    _saving?.cancel();
    unawaited(_keep());
  }

  Future<void> _apply(SoundMix mix) async {
    if (await _change(mix) case Err(:final failure)) {
      Log.e('soundscape', 'Mix not changed', failure);
      _tell(SoundMixNotice.notPlayed);
    }
  }

  /// Keeps the mix to open on with the named mix it is, and that named
  /// mix when edited; a failure is logged, as the mix plays on and is kept
  /// again at its next change.
  Future<void> _keep() async {
    _saving = null;
    final mix = state.mix;
    if (mix == null) return;
    if (await _keepMix((mix: mix, named: state.named)) case Err(
      :final failure,
    )) {
      Log.e('soundscape', 'Mix not kept', failure);
    }
    await _flushNamed();
  }

  /// Writes the named mix open if it was edited since it was last written.
  Future<void> _flushNamed() async {
    final named = state.namedMix;
    if (!_namedEdited || named == null) return;
    _namedEdited = false;
    _namedWrites++;
    final kept = await _keepNamed(named);
    _namedWrites--;
    if (kept case Err(:final failure)) {
      Log.e('soundscape', 'Named mix not kept', failure);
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

  /// Tries the failed download again: picks the chip, drags the layer in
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

  /// Whether Save mix has room for another named mix; tells
  /// [SoundMixNotice.mixesFull] when it has not.
  bool roomToSave() {
    if (state.mixesFull) _tell(SoundMixNotice.mixesFull);
    return !state.mixesFull;
  }

  /// Save mix (NM): keeps the mix under [name] as a new named mix, newest
  /// first, and opens it.
  Future<void> save(String name) async {
    final mix = state.mix;
    if (mix == null || !roomToSave()) return;
    final saved = await _saveNamed((name: name, mix: mix));
    if (_gone) return;
    switch (saved) {
      case Ok(value: final named):
        emit(
          state.copyWith(
            mixes: [
              named,
              for (final m in state.mixes)
                if (m.id != named.id) m,
            ],
            named: () => named.id,
          ),
        );
        _keepSoon();
        unawaited(
          _analytics.mixSave(
            theme: mix.theme,
            custom: state.library?.isCustom(mix) ?? false,
          ),
        );
        _tell(SoundMixNotice.saved);
      case Err(failure: NamedMixesFull()):
        _tell(SoundMixNotice.mixesFull);
      case Err(:final failure):
        Log.e('soundscape', 'Named mix not saved', failure);
        _retry = () => save(name);
        _tell(SoundMixNotice.notSaved);
    }
  }

  /// Renames the named mix [id]; a failure keeps the old name.
  Future<void> rename(String id, String name) async {
    final before = state.mixes.where((m) => m.id == id).firstOrNull;
    final trimmed = NamedMix.nameOf(name);
    if (before == null || trimmed == null) return;
    final renamed = before.copyWith(name: trimmed);
    _replace(renamed);
    final kept = await _keepNamed(renamed);
    if (_gone || kept is Ok) return;
    Log.e('soundscape', 'Named mix not renamed', kept.failureOrNull);
    if (state.mixes.contains(renamed)) _replace(before);
    _retry = () => rename(id, name);
    _tell(SoundMixNotice.notSaved);
  }

  void _replace(NamedMix mix) => emit(
    state.copyWith(
      mixes: [for (final m in state.mixes) m.id == mix.id ? mix : m],
    ),
  );

  /// Tries the save or rename that failed again.
  Future<void> retrySave() async {
    await _retry?.call();
  }

  /// Deletes the named mix [id] at once ([SoundMixNotice.deleted] offers
  /// Undo); the one open falls back to its theme's own mix.
  Future<void> delete(String id) async {
    final mix = state.mixes.where((m) => m.id == id).firstOrNull;
    if (mix == null) return;
    final open = state.named == id;
    if (open) await _flushNamed();
    final deleted = await _deleteNamed(id);
    if (_gone) return;
    if (deleted case Err(:final failure)) {
      Log.e('soundscape', 'Named mix not deleted', failure);
      _tell(SoundMixNotice.notDeleted);
      return;
    }
    _deleted = (mix: mix, open: open);
    emit(
      state.copyWith(
        mixes: [
          for (final m in state.mixes)
            if (m.id != id) m,
        ],
        named: open ? () => null : null,
      ),
    );
    if (open) pickTheme(mix.mix.theme);
    _tell(SoundMixNotice.deleted);
  }

  /// Takes the named mix deleted last back, open again if it was; not
  /// past [NamedMix.maxCount] ([SoundMixNotice.mixesFull]).
  Future<void> undoDelete() async {
    final deleted = _deleted;
    if (deleted == null) return;
    _deleted = null;
    switch (await _restoreNamed(deleted.mix)) {
      case Ok():
        break;
      case Err(failure: NamedMixesFull()):
        return _tell(SoundMixNotice.mixesFull);
      case Err(:final failure):
        Log.e('soundscape', 'Named mix not restored', failure);
        return _tell(SoundMixNotice.notSaved);
    }
    if (_gone) return;
    emit(
      state.copyWith(
        mixes: [
          for (final m in state.mixes)
            if (m.id != deleted.mix.id) m,
          deleted.mix,
        ]..sort((a, b) => b.createdAt.compareTo(a.createdAt)),
      ),
    );
    if (deleted.open) pickTheme(SoundMixState.mixChip(deleted.mix.id));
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
    await _named?.cancel();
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
