import 'package:forge_core/forge_core.dart';

/// One sound of the library, as the manifest names it.
class SoundLayerInfo extends Equatable {
  const SoundLayerInfo({required this.id, required this.name});

  final String id;
  final String name;

  @override
  List<Object?> get props => [id, name];
}

/// A layer of a mix at [volume], above 0 to 1.
typedef LayerVolume = ({String id, double volume});

/// A theme: its [layers] with their volumes, in the ring's order, and the
/// [others] its page offers floating around the ring.
class SoundTheme extends Equatable {
  const SoundTheme({
    required this.id,
    required this.name,
    required this.layers,
    required this.others,
  });

  final String id;
  final String name;
  final List<LayerVolume> layers;
  final List<String> others;

  SoundMix get mix => SoundMix(theme: id, layers: layers);

  @override
  List<Object?> get props => [id, name, layers, others];
}

/// The app's sounds: every layer and the themes made of them.
class SoundLibrary extends Equatable {
  const SoundLibrary({required this.layers, required this.themes});

  /// Onboarding's music bed and the mix before one is saved.
  static const firstTheme = 'night_garden';

  final List<SoundLayerInfo> layers;
  final List<SoundTheme> themes;

  SoundLayerInfo? layer(String id) =>
      layers.where((l) => l.id == id).firstOrNull;

  SoundTheme? theme(String id) => themes.where((t) => t.id == id).firstOrNull;

  /// [firstTheme], or the first theme if the manifest has no such theme.
  SoundTheme get defaultTheme => theme(firstTheme) ?? themes.first;

  /// [mix] without the layers the library no longer has, under a theme it
  /// has; the default theme's mix when nothing of it is left.
  SoundMix known(SoundMix mix) {
    final layers = [
      for (final l in mix.layers)
        if (layer(l.id) != null) l,
    ];
    if (layers.isEmpty) return defaultTheme.mix;
    return SoundMix(
      theme: theme(mix.theme) == null ? defaultTheme.id : mix.theme,
      layers: layers,
    );
  }

  @override
  List<Object?> get props => [layers, themes];
}

/// The layers playing or to play, and the theme they were picked from,
/// whose name the page shows.
class SoundMix extends Equatable {
  const SoundMix({required this.theme, required this.layers});

  /// A layer added to a mix starts at this volume.
  static const addedVolume = .5;

  /// Pinching stops at this volume, so a layer in the ring is heard.
  static const minVolume = .1;

  /// The most layers a mix holds, as many as a theme's page offers at
  /// most; `firestore.rules` checks as many in the backed up mix.
  static const maxLayers = 9;

  final String theme;
  final List<LayerVolume> layers;

  bool has(String id) => layers.any((l) => l.id == id);

  SoundMix adding(String id) => has(id) || layers.length >= maxLayers
      ? this
      : SoundMix(
          theme: theme,
          layers: [...layers, (id: id, volume: addedVolume)],
        );

  SoundMix removing(String id) => SoundMix(
    theme: theme,
    layers: [
      for (final l in layers)
        if (l.id != id) l,
    ],
  );

  /// [id] at [volume], held between [minVolume] and 1.
  SoundMix withVolume(String id, double volume) => SoundMix(
    theme: theme,
    layers: [
      for (final l in layers)
        l.id == id
            ? (id: id, volume: volume.clamp(minVolume, 1).toDouble())
            : l,
    ],
  );

  @override
  List<Object?> get props => [theme, layers];
}

/// The sleep timer's lengths; null plays all night (until stopped).
const soundTimers = <Duration?>[
  Duration(minutes: 15),
  Duration(minutes: 30),
  Duration(minutes: 45),
  Duration(minutes: 60),
  null,
];

/// The timer before one is picked.
const defaultSoundTimer = Duration(minutes: 45);

/// The mix and the timer kept on the device; [mix] is null until a mix is
/// saved.
typedef SavedSounds = ({SoundMix? mix, Duration? timer});

enum SoundPlaybackStatus {
  stopped,
  playing,

  /// The timer's or a stop's fade; stopped next.
  fadingOut,
}

/// What the sounds are doing: the [mix] playing, or last played in this
/// run, and when the timer ends them.
class SoundPlayback extends Equatable {
  const SoundPlayback({
    this.status = SoundPlaybackStatus.stopped,
    this.mix,
    this.endsAt,
  });

  final SoundPlaybackStatus status;
  final SoundMix? mix;
  final DateTime? endsAt;

  bool get playing => status != SoundPlaybackStatus.stopped;

  @override
  List<Object?> get props => [status, mix, endsAt];
}
