import 'dart:math' as math;

import 'package:forge_core/forge_core.dart';

/// One sound of the library, as the catalog names it: a [scatter] sound
/// plays one-shots at random gaps, the others loop.
class SoundLayerInfo extends Equatable {
  const SoundLayerInfo({
    required this.id,
    required this.name,
    this.names = const {},
    this.scatter = false,
  });

  final String id;

  /// In English; [names] has it in other languages, by language code.
  final String name;
  final Map<String, String> names;
  final bool scatter;

  /// Its name in [language], else in English.
  String nameIn(String language) => names[language] ?? name;

  @override
  List<Object?> get props => [id, name, names, scatter];
}

/// A layer of a mix at [volume], above 0 to 1, and, for a scatter sound,
/// how often it plays ([frequency], FQ3 A); a loop keeps the default.
class SoundMixLayer extends Equatable {
  const SoundMixLayer({
    required this.id,
    required this.volume,
    this.frequency = SoundMix.defaultFrequency,
  });

  final String id;
  final double volume;
  final int frequency;

  /// What the catalog's gaps are multiplied by: 2.5 at the least often,
  /// the catalog's own at the default, 0.4 at the most often, each step
  /// the same ratio.
  double get gapScale =>
      math.pow(2.5, (SoundMix.defaultFrequency - frequency) / 2).toDouble();

  @override
  List<Object?> get props => [id, volume, frequency];
}

/// A theme: its [layers] with their volumes, in the ring's order, and its
/// [inactive] layers, its own but off at first (AS6). Every layer of the
/// library is one theme's own. [hasScene]: the catalog brings a picture of
/// its scene (DL8 B).
class SoundTheme extends Equatable {
  const SoundTheme({
    required this.id,
    required this.name,
    this.names = const {},
    required this.layers,
    this.inactive = const [],
    this.hasScene = false,
  });

  final String id;

  /// In English; [names] has it in other languages, by language code.
  final String name;
  final Map<String, String> names;
  final List<SoundMixLayer> layers;
  final List<String> inactive;
  final bool hasScene;

  /// Its name in [language], else in English.
  String nameIn(String language) => names[language] ?? name;

  SoundMix get mix => SoundMix(theme: id, layers: layers);

  /// Its own layers: the ring's, then the inactive ones.
  List<String> get own => [for (final l in layers) l.id, ...inactive];

  bool owns(String layer) =>
      inactive.contains(layer) || layers.any((l) => l.id == layer);

  @override
  List<Object?> get props => [id, name, names, layers, inactive, hasScene];
}

/// The app's sounds, as the downloaded catalog lists them: every layer and
/// the themes made of them. Nothing else exists for the app.
class SoundLibrary extends Equatable {
  const SoundLibrary({
    required this.layers,
    required this.themes,
    required this.main,
  });

  final List<SoundLayerInfo> layers;
  final List<SoundTheme> themes;

  /// The main theme's id: onboarding's music bed, the mix before one is
  /// saved, downloaded before the onboarding starts.
  final String main;

  SoundLayerInfo? layer(String id) =>
      layers.where((l) => l.id == id).firstOrNull;

  SoundTheme? theme(String id) => themes.where((t) => t.id == id).firstOrNull;

  /// The [main] theme, or the first theme if the catalog has no such theme.
  SoundTheme get defaultTheme => theme(main) ?? themes.first;

  /// Whether [mix] holds a layer that is not its theme's own, its theme
  /// the one it started from; told to analytics only.
  bool isCustom(SoundMix mix) => switch (theme(mix.theme)) {
    null => false,
    final theme => mix.layers.any((l) => !theme.owns(l.id)),
  };

  /// [mix] as the library has it: its theme's own mix when it names a
  /// layer the library no longer has, the default theme's when its theme
  /// is gone.
  SoundMix known(SoundMix mix) {
    final theme = this.theme(mix.theme);
    if (theme == null) return defaultTheme.mix;
    if (mix.layers.any((l) => layer(l.id) == null)) return theme.mix;
    return mix;
  }

  /// What playing [theme] needs on the device: its ring's layers, and its
  /// scene's picture when it has one.
  SoundFiles themeFiles(String theme) => switch (this.theme(theme)) {
    null => const SoundFiles(),
    final t => SoundFiles(
      layers: {for (final l in t.layers) l.id},
      scenes: {if (t.hasScene) t.id},
    ),
  };

  /// What plays offline: the [main] theme, and [mixes] as this library
  /// knows them, each with its theme's scene picture.
  SoundFiles offlineFiles(Iterable<SoundMix> mixes) {
    var files = themeFiles(main);
    for (final mix in mixes) {
      final known = this.known(mix);
      files = files
          .and(SoundFiles.of(known))
          .and(SoundFiles(scenes: themeFiles(known.theme).scenes));
    }
    return files;
  }

  @override
  List<Object?> get props => [layers, themes, main];
}

/// Downloaded sound files, named by what they belong to: [layers] whose
/// every file, and themes whose scene picture ([scenes]), is meant.
class SoundFiles extends Equatable {
  const SoundFiles({this.layers = const {}, this.scenes = const {}});

  /// A mix's layers.
  SoundFiles.of(SoundMix mix)
    : this(layers: {for (final l in mix.layers) l.id});

  final Set<String> layers;
  final Set<String> scenes;

  bool get isEmpty => layers.isEmpty && scenes.isEmpty;

  /// Whether every one of [files] is among these.
  bool hasAll(SoundFiles files) =>
      layers.containsAll(files.layers) && scenes.containsAll(files.scenes);

  /// These without [files].
  SoundFiles without(SoundFiles files) => SoundFiles(
    layers: layers.difference(files.layers),
    scenes: scenes.difference(files.scenes),
  );

  /// These and [files].
  SoundFiles and(SoundFiles files) => SoundFiles(
    layers: {...layers, ...files.layers},
    scenes: {...scenes, ...files.scenes},
  );

  @override
  List<Object?> get props => [layers, scenes];
}

/// The layers playing or to play, and the theme they were picked from,
/// whose name the page shows.
class SoundMix extends Equatable {
  const SoundMix({required this.theme, required this.layers});

  /// A layer added to a mix starts at this volume.
  static const addedVolume = .5;

  /// Pinching stops at this volume, so a layer in the ring is heard.
  static const minVolume = .1;

  /// A scatter layer's frequencies, the least often first.
  static const minFrequency = 1;
  static const maxFrequency = 5;
  static const defaultFrequency = 3;

  /// The most layers a mix holds, as many as a theme's page offers at
  /// most; `firestore.rules` checks as many in the backed up mix.
  static const maxLayers = 9;

  final String theme;
  final List<SoundMixLayer> layers;

  bool has(String id) => layers.any((l) => l.id == id);

  SoundMix adding(String id) => has(id) || layers.length >= maxLayers
      ? this
      : SoundMix(
          theme: theme,
          layers: [
            ...layers,
            SoundMixLayer(id: id, volume: addedVolume),
          ],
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
            ? SoundMixLayer(
                id: id,
                volume: volume.clamp(minVolume, 1).toDouble(),
                frequency: l.frequency,
              )
            : l,
    ],
  );

  /// [id] at [frequency], held between [minFrequency] and [maxFrequency].
  SoundMix withFrequency(String id, int frequency) => SoundMix(
    theme: theme,
    layers: [
      for (final l in layers)
        l.id == id
            ? SoundMixLayer(
                id: id,
                volume: l.volume,
                frequency: frequency.clamp(minFrequency, maxFrequency),
              )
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

/// The mix and the timer kept on the device: [mix], the one to open on, is
/// null until one is kept; [named] is the id of the [NamedMix] it is, null
/// while it is a theme's (edited or not).
typedef SavedSounds = ({SoundMix? mix, String? named, Duration? timer});

/// A mix's title, as the Sounds page and the sounds' lock screen show it:
/// the name of the [named] mix it is, else its [theme]'s in [language].
String? mixTitle(NamedMix? named, SoundTheme? theme, String language) =>
    named?.name ?? theme?.nameIn(language);

/// A mix the user saved under a [name] (NM), newest first by [createdAt].
/// Its [mix]'s theme is the one it started from, whose scene it shows.
class NamedMix extends Equatable {
  const NamedMix({
    required this.id,
    required this.name,
    required this.mix,
    required this.createdAt,
  });

  /// The most characters a name holds.
  static const maxName = 24;

  /// The most named mixes kept.
  static const maxCount = 20;

  final String id;
  final String name;
  final SoundMix mix;
  final DateTime createdAt;

  /// [text] trimmed, or null when it is empty or longer than [maxName]
  /// characters (Unicode code points).
  static String? nameOf(String text) {
    final name = text.trim();
    return name.isEmpty || name.runes.length > maxName ? null : name;
  }

  NamedMix copyWith({String? name, SoundMix? mix}) => NamedMix(
    id: id,
    name: name ?? this.name,
    mix: mix ?? this.mix,
    createdAt: createdAt,
  );

  @override
  List<Object?> get props => [id, name, mix, createdAt];
}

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
