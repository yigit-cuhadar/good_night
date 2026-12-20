import 'dart:async';
import 'dart:convert';

import 'package:forge_core/forge_core.dart';
import 'package:forge_remote_assets/forge_remote_assets.dart';
import 'package:forge_soundscape/forge_soundscape.dart';

import '../domain/soundscape.dart';
import '../domain/soundscape_repositories.dart';

/// The catalog text the device last settled on (every file a saved mix
/// needed under it was on the device then), and the one it played before
/// settling on it, kept until a launch has checked the saved mixes under
/// the settled one. Data source; throws.
abstract interface class SettledCatalog {
  Future<({String? settled, String? previous})> read();

  Future<void> write({required String settled, String? previous});
}

/// The library in Cloud Storage's `sounds/` ([catalog], made by the
/// publisher's `tools/make_sounds.py`), its files kept on the device by
/// [RemoteAssetRepository].
///
/// A run reads the catalog once: `forge_remote_assets` gives the copy it
/// kept, refreshed behind for the next run. While that copy is the
/// [SettledCatalog], the run plays from it and the files it no longer
/// names are deleted. A newer copy is only the [update] until [settle]
/// has downloaded what the saved mixes need under it, unless all of that
/// is on the device already (only names changed, say): then the run
/// settles on it and plays it at once. Till then the run
/// plays the settled catalog and deletes nothing, so an update never
/// leaves a mix that played offline without its files. The next run
/// plays the newer one, unless a mix saved since lacks its files under it
/// and has them under the one played before, which then plays again
/// until the newer one is settled on anew. A launch deletes only when it
/// plays the catalog it read.
///
/// A layer has a `kind` (`loop` or `scatter`, with `minGapSeconds` and
/// `maxGapSeconds`) and its `files`; a theme has its ring's `layers` with
/// their volumes, in order, its `inactive` own layers (none when missing)
/// and maybe a `scene` picture; `main` names the main theme. A layer's and
/// a theme's `name` is English, its `l10n` (none in an older catalog) the
/// name in other languages by language code. An entry this
/// app cannot read (a newer kind, a bad file) is left out, with any theme
/// whose ring needs it, so an older app reads a newer catalog.
class CatalogSoundLibrary implements SoundLibraryRepository {
  CatalogSoundLibrary(
    this._assets,
    this._settled,
    this._saved,
    this._named, {
    this.stall = const Duration(seconds: 20),
  });

  static const catalog = 'sounds/catalog.json';

  final RemoteAssetRepository _assets;
  final SettledCatalog _settled;
  final SavedSoundsRepository _saved;
  final NamedMixRepository _named;

  /// A download fails once no byte has landed for this long in any of the
  /// library's downloads (time queued behind others does not count), and
  /// the catalog's first read once it has not come for this long.
  final Duration stall;

  /// A byte landed in one of the library's downloads.
  final _landed = StreamController<void>.broadcast(sync: true);

  Future<_Run>? _read;

  Future<_Run> _run() => _read ??= _start().then(
    (run) => run,
    onError: (Object error, StackTrace stack) {
      // A failure to fetch is read again next time; a catalog this version
      // cannot read stays so for the run, as reading it again would only
      // fetch it again.
      if (error is Failure) _read = null;
      Error.throwWithStackTrace(error, stack);
    },
  );

  Future<_Run> _start() async {
    final stored = await _readSettled();
    final keptText = switch (await _assets
        .catalog(catalog)
        .timeout(
          stall,
          onTimeout: () =>
              const Err(NetworkFailure('The catalog did not come')),
        )) {
      Ok(:final value) => value,
      Err(:final failure) => throw failure,
    };
    final kept = _tryParse(keptText);
    if (stored == null) {
      // Not knowing what was settled, nothing is settled or deleted.
      return (
        play: kept ?? (throw const FormatException('Catalog not readable')),
        playText: keptText,
        next: null,
      );
    }
    final settledText = stored.settled;
    final settled = settledText == null
        ? null
        : settledText == keptText
        ? kept
        : _tryParse(settledText);
    if (settledText == null || settled == null) {
      // The first run, or a settled catalog this version cannot read.
      if (kept == null) throw const FormatException('Catalog not readable');
      await _writeSettled(settled: keptText);
      unawaited(_prune([kept]));
      return (play: kept, playText: keptText, next: null);
    }
    var play = settled;
    var playText = settledText;
    // A mix saved after the last settle may have files only under the
    // catalog played before it: that one plays again, and the settled one
    // waits to be settled on anew.
    final previousText = stored.previous;
    final previous = previousText == null ? null : _tryParse(previousText);
    if (previous != null) {
      final mixes = await _savedMixes();
      if (!await _holds(settled, mixes) && await _holds(previous, mixes)) {
        play = previous;
        playText = previousText!;
        await _writeSettled(settled: playText);
      }
    }
    if (kept == null || keptText == playText) {
      if (kept != null) {
        if (previousText != null && play == settled) {
          await _writeSettled(settled: playText);
        }
        unawaited(_prune([play]));
      }
      return (play: play, playText: playText, next: null);
    }
    final offline = kept.library.offlineFiles(await _savedMixes());
    final here = await guard(() => _allThere(_assetsOf(kept, offline)));
    if (here.valueOrNull ?? false) {
      // Nothing to download first (only names changed, say): settled on
      // and played now, not a launch later.
      await _writeSettled(settled: keptText, previous: playText);
      unawaited(_prune([play, kept]));
      return (play: kept, playText: keptText, next: null);
    }
    return (
      play: play,
      playText: playText,
      next: (catalog: kept, text: keptText),
    );
  }

  /// The kept mix and the named mixes; those that cannot be read are
  /// none.
  Future<List<SoundMix>> _savedMixes() async => [
    ?(await _saved.saved()).valueOrNull?.mix,
    for (final m in (await _named.mixes()).valueOrNull ?? const <NamedMix>[])
      m.mix,
  ];

  /// Whether every layer [mixes] play under [read] is on the device.
  Future<bool> _holds(_Catalog read, List<SoundMix> mixes) async {
    for (final mix in mixes) {
      for (final l in read.library.known(mix).layers) {
        final layer = read.layers[l.id];
        if (layer == null || !await _allThere(layer.files)) return false;
      }
    }
    return true;
  }

  /// Null when it cannot be read.
  Future<({String? settled, String? previous})?> _readSettled() async {
    try {
      return await _settled.read();
    } catch (error) {
      Log.e('soundscape', 'Settled catalog not read', error);
      return null;
    }
  }

  Future<void> _writeSettled({
    required String settled,
    String? previous,
  }) async {
    try {
      await _settled.write(settled: settled, previous: previous);
    } catch (error) {
      Log.e('soundscape', 'Settled catalog not kept', error);
    }
  }

  static _Catalog? _tryParse(String text) {
    try {
      return _parse(text);
    } catch (error) {
      Log.e('soundscape', 'A catalog not read', error);
      return null;
    }
  }

  /// Keeps every file the [catalogs] name; downloads under way are kept
  /// by the repository.
  Future<void> _prune(List<_Catalog> catalogs) async {
    final pruned = await _assets.prune({
      for (final read in catalogs) ...[
        for (final layer in read.layers.values) ...layer.files,
        ...read.scenes.values,
      ],
    });
    if (pruned case Err(:final failure)) {
      Log.e('soundscape', 'Sounds not pruned', failure);
    }
  }

  @override
  Future<Result<SoundLibrary>> library() =>
      guard(() async => (await _run()).play.library);

  @override
  Future<Result<SoundLibrary?>> update() =>
      guard(() async => (await _run()).next?.catalog.library);

  @override
  Future<Result<void>> settle(SoundFiles files) => guard(() async {
    final run = await _run();
    final next = run.next;
    if (next == null) return;
    await _shares(_assetsOf(next.catalog, files)).drain<void>();
    await _settled.write(settled: next.text, previous: run.playText);
    await _prune([run.play, next.catalog]);
  });

  @override
  Future<Result<SoundFiles>> onDevice() => guard(() async {
    final read = (await _run()).play;
    return SoundFiles(
      layers: {
        for (final MapEntry(:key, :value) in read.layers.entries)
          if (await _allThere(value.files)) key,
      },
      scenes: {
        for (final MapEntry(:key, :value) in read.scenes.entries)
          if (await _allThere([value])) key,
      },
    );
  });

  Future<bool> _allThere(List<RemoteAsset> assets) async {
    for (final asset in assets) {
      if (await _path(asset) == null) return false;
    }
    return true;
  }

  Future<String?> _path(RemoteAsset asset) async =>
      switch (await _assets.localPath(asset)) {
        Ok(:final value) => value,
        Err(:final failure) => throw failure,
      };

  @override
  Stream<double> download(SoundFiles files) async* {
    final assets = await guard(
      () async => _assetsOf((await _run()).play, files),
    );
    if (assets case Err(:final failure)) throw failure;
    yield* _shares(assets.valueOrNull!);
  }

  static List<RemoteAsset> _assetsOf(_Catalog read, SoundFiles files) => [
    for (final id in files.layers)
      ...(read.layers[id] ?? (throw NotFoundFailure('No layer $id'))).files,
    for (final id in files.scenes)
      read.scenes[id] ?? (throw NotFoundFailure('No scene for $id')),
  ];

  /// [RemoteAssetRepository.ensure] as the share of the bytes landed,
  /// failing with a [NetworkFailure] once no byte has landed for [stall].
  Stream<double> _shares(List<RemoteAsset> assets) {
    late final StreamController<double> out;
    StreamSubscription<AssetProgress>? ensuring;
    StreamSubscription<void>? others;
    Timer? stalled;
    var landed = -1;
    void end([Object? error, StackTrace? stack]) {
      stalled?.cancel();
      unawaited(others?.cancel());
      if (out.isClosed) return;
      if (error != null) out.addError(error, stack);
      unawaited(out.close());
    }

    void wait() {
      stalled?.cancel();
      stalled = Timer(stall, () {
        unawaited(others?.cancel());
        unawaited(ensuring?.cancel());
        end(const NetworkFailure('No sound arrived'));
      });
    }

    out = StreamController(
      onListen: () {
        wait();
        others = _landed.stream.listen((_) {
          if (!out.isClosed) wait();
        });
        ensuring = _assets
            .ensure(assets)
            .listen(
              (p) {
                if (p.bytesDone > landed) {
                  landed = p.bytesDone;
                  _landed.add(null);
                }
                out.add(p.bytesTotal == 0 ? 1.0 : p.bytesDone / p.bytesTotal);
              },
              onError: end,
              onDone: end,
              cancelOnError: true,
            );
      },
      onCancel: () {
        stalled?.cancel();
        unawaited(others?.cancel());
        return ensuring?.cancel();
      },
    );
    return out.stream;
  }

  @override
  Future<Result<String?>> scenePicture(String theme) => guard(() async {
    final scene = (await _run()).play.scenes[theme];
    return scene == null ? null : await _path(scene);
  });

  /// The engine's layers of [mix], at their volumes and gap scales, from
  /// the files on the device. Throws [NotFoundFailure] when one is not there.
  Future<List<MixLayer>> layers(SoundMix mix) async {
    final read = (await _run()).play;
    return [
      for (final l in mix.layers)
        MixLayer(
          await _engineLayer(
            l.id,
            read.layers[l.id] ?? (throw NotFoundFailure('No layer ${l.id}')),
          ),
          l.volume,
          gapScale: l.gapScale,
        ),
    ];
  }

  Future<SoundLayer> _engineLayer(String id, _Layer layer) async {
    final paths = [
      for (final file in layer.files)
        await _path(file) ?? (throw NotFoundFailure('$id not downloaded')),
    ];
    return switch (layer.gaps) {
      null => LoopLayer(id, takes: paths),
      (:final min, :final max) => ScatterLayer(
        id,
        shots: paths,
        minGap: min,
        maxGap: max,
      ),
    };
  }

  /// Throws [FormatException] when the catalog is not one, or its main
  /// theme is left out.
  static _Catalog _parse(String text) {
    final json = jsonDecode(text) as Map<String, dynamic>;
    final infos = <SoundLayerInfo>[];
    final layers = <String, _Layer>{};
    for (final entry in json['layers'] as List) {
      try {
        final l = entry as Map<String, dynamic>;
        final id = l['id'] as String;
        final files = [
          for (final f in l['files'] as List) RemoteAsset.fromJson(f),
        ];
        if (files.isEmpty) throw FormatException('Layer $id has no files');
        final gaps = switch (l) {
          {'kind': 'loop'} => null,
          {
            'kind': 'scatter',
            'minGapSeconds': final num min,
            'maxGapSeconds': final num max,
          } =>
            (min: _seconds(min), max: _seconds(max)),
          _ => throw FormatException('Layer $id is not a loop or scatter'),
        };
        infos.add(
          SoundLayerInfo(
            id: id,
            name: l['name'] as String,
            names: _names(l['l10n']),
            scatter: gaps != null,
          ),
        );
        layers[id] = (files: files, gaps: gaps);
      } catch (error) {
        Log.e('soundscape', 'A catalog layer left out', error);
      }
    }
    final scenes = <String, RemoteAsset>{};
    final themes = <SoundTheme>[];
    for (final entry in json['themes'] as List) {
      try {
        final t = entry as Map<String, dynamic>;
        final id = t['id'] as String;
        final scene = t['scene'] == null
            ? null
            : RemoteAsset.fromJson(t['scene']);
        final theme = SoundTheme(
          id: id,
          name: t['name'] as String,
          names: _names(t['l10n']),
          layers: [
            for (final MapEntry(:key, :value)
                in (t['layers'] as Map<String, dynamic>).entries)
              SoundMixLayer(
                id: layers.containsKey(key)
                    ? key
                    : throw FormatException('Theme $id needs $key'),
                volume: (value as num).toDouble(),
              ),
          ],
          // A layer of a batch not published yet, or left out, is not
          // offered.
          inactive: [
            for (final id
                in ((t['inactive'] as List?) ?? const []).cast<String>())
              if (layers.containsKey(id)) id,
          ],
          hasScene: scene != null,
        );
        if (theme.layers.isEmpty) throw FormatException('Theme $id is empty');
        if (scene != null) scenes[id] = scene;
        themes.add(theme);
      } catch (error) {
        Log.e('soundscape', 'A catalog theme left out', error);
      }
    }
    final main = json['main'] as String;
    if (!themes.any((t) => t.id == main)) {
      throw FormatException('No main theme $main');
    }
    return (
      library: SoundLibrary(layers: infos, themes: themes, main: main),
      layers: layers,
      scenes: scenes,
    );
  }

  /// An entry's names by language code; a name that is not text is left
  /// out.
  static Map<String, String> _names(Object? l10n) => {
    for (final MapEntry(:key, :value)
        in ((l10n as Map<String, dynamic>?) ?? const {}).entries)
      if (value case final String name when name.isNotEmpty) key: name,
  };

  static Duration _seconds(num seconds) =>
      Duration(milliseconds: (seconds * 1000).round());
}

/// A layer's files, and a scatter layer's gaps (null for a loop).
typedef _Layer = ({
  List<RemoteAsset> files,
  ({Duration min, Duration max})? gaps,
});

typedef _Catalog = ({
  SoundLibrary library,
  Map<String, _Layer> layers,
  Map<String, RemoteAsset> scenes,
});

/// The catalog a run plays from, and a newer one not settled yet.
typedef _Run = ({
  _Catalog play,
  String playText,
  ({_Catalog catalog, String text})? next,
});
