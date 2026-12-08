import 'dart:convert';

import 'package:forge_core/forge_core.dart';
import 'package:forge_soundscape/forge_soundscape.dart';

import '../domain/soundscape.dart';
import '../domain/soundscape_repositories.dart';

/// `assets/sounds/manifest.json` (workflow/sounds.md), read once: the
/// library the app shows and each layer's files for `forge_soundscape`.
///
/// A layer has `takes` (a loop) or `shots` with `minGapSeconds` and
/// `maxGapSeconds` (a scatter layer); a theme has its ring's `layers`
/// with their volumes, in order, and the `others` its page offers.
class SoundManifest implements SoundLibraryRepository {
  SoundManifest(this._load);

  static const asset = 'assets/sounds/manifest.json';

  /// Reads [asset] (the root bundle's `loadString`).
  final Future<String> Function(String asset) _load;
  Future<_Parsed>? _parsed;

  Future<_Parsed> _read() => _parsed ??= _load(asset)
      .then(_parse)
      .then(
        (parsed) => parsed,
        onError: (Object error, StackTrace stack) {
          // Read again next time.
          _parsed = null;
          Error.throwWithStackTrace(error, stack);
        },
      );

  @override
  Future<Result<SoundLibrary>> library() =>
      guard(() async => (await _read()).library);

  /// The engine's layers of [mix], at their volumes.
  Future<List<MixLayer>> layers(SoundMix mix) async {
    final layers = (await _read()).layers;
    return [
      for (final l in mix.layers)
        MixLayer(
          layers[l.id] ?? (throw NotFoundFailure('No layer ${l.id}')),
          l.volume,
        ),
    ];
  }

  static _Parsed _parse(String text) {
    final json = jsonDecode(text) as Map<String, dynamic>;
    final infos = <SoundLayerInfo>[];
    final layers = <String, SoundLayer>{};
    for (final l in (json['layers'] as List).cast<Map<String, dynamic>>()) {
      final id = l['id'] as String;
      infos.add(SoundLayerInfo(id: id, name: l['name'] as String));
      layers[id] = switch (l) {
        {'takes': final List<dynamic> takes} => LoopLayer(
          id,
          takes: takes.cast<String>(),
        ),
        {
          'shots': final List<dynamic> shots,
          'minGapSeconds': final num minGap,
          'maxGapSeconds': final num maxGap,
        } =>
          ScatterLayer(
            id,
            shots: shots.cast<String>(),
            minGap: _seconds(minGap),
            maxGap: _seconds(maxGap),
          ),
        _ => throw FormatException('Layer $id has no takes or shots'),
      };
    }
    final themes = [
      for (final t in (json['themes'] as List).cast<Map<String, dynamic>>())
        SoundTheme(
          id: t['id'] as String,
          name: t['name'] as String,
          layers: [
            for (final MapEntry(:key, :value)
                in (t['layers'] as Map<String, dynamic>).entries)
              (id: _known(layers, key), volume: (value as num).toDouble()),
          ],
          others: [
            for (final id in (t['others'] as List).cast<String>())
              _known(layers, id),
          ],
        ),
    ];
    if (themes.isEmpty) throw const FormatException('No themes');
    return (
      library: SoundLibrary(layers: infos, themes: themes),
      layers: layers,
    );
  }

  static String _known(Map<String, SoundLayer> layers, String id) =>
      layers.containsKey(id) ? id : throw FormatException('No layer $id');

  static Duration _seconds(num seconds) =>
      Duration(milliseconds: (seconds * 1000).round());
}

typedef _Parsed = ({SoundLibrary library, Map<String, SoundLayer> layers});
