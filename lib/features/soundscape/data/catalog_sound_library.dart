import 'dart:async';
import 'dart:convert';

import 'package:forge_core/forge_core.dart';
import 'package:forge_remote_assets/forge_remote_assets.dart';
import 'package:forge_soundscape/forge_soundscape.dart';

import '../domain/soundscape.dart';
import '../domain/soundscape_repositories.dart';

/// The library in Cloud Storage's `sounds/` ([catalog], made by the
/// publisher's `tools/make_sounds.py`), its files kept on the device by
/// [RemoteAssetRepository]. The catalog is read once a run, so every
/// file this run plays is one it names; once read, the files it no longer
/// names are deleted.
///
/// A layer has a `kind` (`loop` or `scatter`, with `minGapSeconds` and
/// `maxGapSeconds`) and its `files`; a theme has its ring's `layers` with
/// their volumes, in order, its `inactive` own layers (none when missing)
/// and maybe a `scene` picture; `main` names the main theme. A layer is
/// one theme's own.
class CatalogSoundLibrary implements SoundLibraryRepository {
  CatalogSoundLibrary(this._assets);

  static const catalog = 'sounds/catalog.json';

  final RemoteAssetRepository _assets;
  Future<_Catalog>? _read;

  Future<_Catalog> _catalog() => _read ??= _fetch().then(
    (read) {
      unawaited(_prune(read));
      return read;
    },
    onError: (Object error, StackTrace stack) {
      // Read again next time.
      _read = null;
      Error.throwWithStackTrace(error, stack);
    },
  );

  Future<_Catalog> _fetch() async {
    final text = await _assets.catalog(catalog);
    return switch (text) {
      Ok(:final value) => _parse(value),
      Err(:final failure) => throw failure,
    };
  }

  /// Keeps every file the catalog names, so nothing that plays this run
  /// is deleted; downloads under way are kept by the repository.
  Future<void> _prune(_Catalog read) async {
    final pruned = await _assets.prune({
      for (final layer in read.layers.values) ...layer.files,
      ...read.scenes.values,
    });
    if (pruned case Err(:final failure)) {
      Log.e('soundscape', 'Sounds not pruned', failure);
    }
  }

  @override
  Future<Result<SoundLibrary>> library() =>
      guard(() async => (await _catalog()).library);

  @override
  Future<Result<SoundFiles>> onDevice() => guard(() async {
    final read = await _catalog();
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
    final assets = await guard(() async {
      final read = await _catalog();
      return [
        for (final id in files.layers)
          ...(read.layers[id] ?? (throw NotFoundFailure('No layer $id'))).files,
        for (final id in files.scenes)
          read.scenes[id] ?? (throw NotFoundFailure('No scene for $id')),
      ];
    });
    if (assets case Err(:final failure)) throw failure;
    yield* _assets
        .ensure(assets.valueOrNull!)
        .map((p) => p.bytesTotal == 0 ? 1.0 : p.bytesDone / p.bytesTotal);
  }

  @override
  Future<Result<String?>> scenePicture(String theme) => guard(() async {
    final scene = (await _catalog()).scenes[theme];
    return scene == null ? null : await _path(scene);
  });

  /// The engine's layers of [mix], at their volumes, from the files on the
  /// device. Throws [NotFoundFailure] when one is not there.
  Future<List<MixLayer>> layers(SoundMix mix) async {
    final read = await _catalog();
    return [
      for (final l in mix.layers)
        MixLayer(
          await _engineLayer(
            l.id,
            read.layers[l.id] ?? (throw NotFoundFailure('No layer ${l.id}')),
          ),
          l.volume,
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

  static _Catalog _parse(String text) {
    final json = jsonDecode(text) as Map<String, dynamic>;
    final infos = <SoundLayerInfo>[];
    final layers = <String, _Layer>{};
    for (final l in (json['layers'] as List).cast<Map<String, dynamic>>()) {
      final id = l['id'] as String;
      final files = [
        for (final f in l['files'] as List) RemoteAsset.fromJson(f),
      ];
      if (files.isEmpty) throw FormatException('Layer $id has no files');
      infos.add(SoundLayerInfo(id: id, name: l['name'] as String));
      layers[id] = (
        files: files,
        gaps: switch (l) {
          {'kind': 'loop'} => null,
          {
            'kind': 'scatter',
            'minGapSeconds': final num min,
            'maxGapSeconds': final num max,
          } =>
            (min: _seconds(min), max: _seconds(max)),
          _ => throw FormatException('Layer $id is not a loop or scatter'),
        },
      );
    }
    final scenes = <String, RemoteAsset>{};
    final themes = <SoundTheme>[];
    for (final t in (json['themes'] as List).cast<Map<String, dynamic>>()) {
      final id = t['id'] as String;
      if (t['scene'] case final Object scene) {
        scenes[id] = RemoteAsset.fromJson(scene);
      }
      themes.add(
        SoundTheme(
          id: id,
          name: t['name'] as String,
          layers: [
            for (final MapEntry(:key, :value)
                in (t['layers'] as Map<String, dynamic>).entries)
              (id: _known(layers, key), volume: (value as num).toDouble()),
          ],
          // A layer of a batch not published yet is left out.
          inactive: [
            for (final id
                in ((t['inactive'] as List?) ?? const []).cast<String>())
              if (layers.containsKey(id)) id,
          ],
          hasScene: scenes.containsKey(id),
        ),
      );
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

  static String _known(Map<String, _Layer> layers, String id) =>
      layers.containsKey(id) ? id : throw FormatException('No layer $id');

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
