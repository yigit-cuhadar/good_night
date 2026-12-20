import 'dart:convert';

import '../domain/soundscape.dart';

/// How a mix and a named mix are written as JSON on the device and in the
/// backup, every map's keys in order so that an unchanged one reads back
/// as the same string.
abstract final class MixJson {
  static List<Map<String, Object>> layers(SoundMix mix) => [
    for (final l in mix.layers)
      {'frequency': l.frequency, 'id': l.id, 'volume': l.volume},
  ];

  /// A layer without a frequency has the default.
  static List<SoundMixLayer> layersOf(List<dynamic> json) => [
    for (final l in json.cast<Map<String, dynamic>>())
      SoundMixLayer(
        id: l['id'] as String,
        volume: (l['volume'] as num).toDouble(),
        frequency: l['frequency'] as int? ?? SoundMix.defaultFrequency,
      ),
  ];

  /// `{"createdAt", "layers", "name", "theme"}`, `createdAt` ISO 8601 in
  /// UTC.
  static String named(NamedMix mix) => jsonEncode({
    'createdAt': mix.createdAt.toUtc().toIso8601String(),
    'layers': layers(mix.mix),
    'name': mix.name,
    'theme': mix.mix.theme,
  });

  /// Throws when [json] is not a named mix.
  static NamedMix namedOf(String id, String json) {
    final map = jsonDecode(json) as Map<String, dynamic>;
    return NamedMix(
      id: id,
      name: map['name'] as String,
      mix: SoundMix(
        theme: map['theme'] as String,
        layers: layersOf(map['layers'] as List<dynamic>),
      ),
      createdAt: DateTime.parse(map['createdAt'] as String).toUtc(),
    );
  }
}
