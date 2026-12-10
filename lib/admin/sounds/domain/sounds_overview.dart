import 'package:forge_core/forge_core.dart';

/// What the Sounds and model page shows, as `soundsOverview`
/// (`functions/src/sounds/overview.ts`) reads it.
class SoundsOverview extends Equatable {
  const SoundsOverview({
    required this.catalog,
    required this.soundModel,
    required this.models,
    required this.labels,
  });

  /// The published `sounds/catalog.json`; null when none is published.
  final SoundCatalog? catalog;
  final LiveSoundModel soundModel;

  /// The files in Storage's `models/`, by path.
  final List<StoredModel> models;

  /// The users' answers, per model and kind.
  final List<LabelCount> labels;

  /// Whether [model] is the file a value of `sound_model` names.
  bool isLive(StoredModel model) => soundModel.values.any(
    (value) => value is ReleasedModel && value.path == model.path,
  );

  @override
  List<Object?> get props => [catalog, soundModel, models, labels];
}

/// Remote Config's `sound_model` at template [version].
class LiveSoundModel extends Equatable {
  const LiveSoundModel({
    required this.version,
    required this.defaultValue,
    required this.conditional,
  });

  final int version;
  final ModelValue defaultValue;

  /// Values under conditions, by condition name, in template order.
  final List<(String, ModelValue)> conditional;

  List<ModelValue> get values => [
    defaultValue,
    for (final (_, value) in conditional) value,
  ];

  /// Whether every app already runs Apple's built-in model.
  bool get builtinEverywhere => values.every((value) => value is BuiltinModel);

  /// The ids of the releases (or the text of values the app cannot read)
  /// going back to Apple's model replaces, each once.
  List<String> get liveIds => {
    for (final value in values)
      switch (value) {
        ReleasedModel(:final id) => id,
        InvalidModel(:final raw) => raw,
        BuiltinModel() => null,
      },
  }.nonNulls.toList();

  @override
  List<Object?> get props => [version, defaultValue, conditional];
}

/// One value of `sound_model`.
sealed class ModelValue extends Equatable {
  const ModelValue();
}

/// Empty: Apple's built-in classifier.
final class BuiltinModel extends ModelValue {
  const BuiltinModel();

  /// The id events record for it.
  static const id = 'apple-sound-v1';

  @override
  List<Object?> get props => [];
}

/// A model released for download (forge_remote_model's value).
final class ReleasedModel extends ModelValue {
  const ReleasedModel({
    required this.id,
    required this.path,
    required this.sha256,
  });

  final String id;

  /// The file in the default bucket, `models/<file>`.
  final String path;
  final String sha256;

  @override
  List<Object?> get props => [id, path, sha256];
}

/// A value the app cannot read; it falls back to the built-in model.
final class InvalidModel extends ModelValue {
  const InvalidModel(this.raw);

  final String raw;

  @override
  List<Object?> get props => [raw];
}

class StoredModel extends Equatable {
  const StoredModel({
    required this.path,
    required this.bytes,
    required this.updated,
  });

  final String path;
  final int bytes;
  final DateTime? updated;

  @override
  List<Object?> get props => [path, bytes, updated];
}

/// How [model]'s guesses of [kind] were answered: as that kind ([same]),
/// another kind ([other]) or none of them ([noise]).
class LabelCount extends Equatable {
  const LabelCount({
    required this.model,
    required this.kind,
    required this.asked,
    required this.same,
    required this.other,
    required this.noise,
  });

  /// Null for sounds kept before events recorded their model.
  final String? model;
  final String kind;
  final int asked;
  final int same;
  final int other;
  final int noise;

  /// The share of answers that confirmed the guess, 0 to 1.
  double get confirmed => asked == 0 ? 0 : same / asked;

  @override
  List<Object?> get props => [model, kind, asked, same, other, noise];
}

class SoundCatalog extends Equatable {
  const SoundCatalog({
    required this.version,
    required this.main,
    required this.themes,
    required this.layers,
  });

  final int version;

  /// The theme onboarding plays.
  final String main;
  final List<CatalogTheme> themes;
  final List<CatalogLayer> layers;

  @override
  List<Object?> get props => [version, main, themes, layers];
}

class CatalogTheme extends Equatable {
  const CatalogTheme({
    required this.id,
    required this.name,
    required this.layers,
    required this.inactive,
  });

  final String id;
  final String name;

  /// The ring: each layer's id and level, in catalog order.
  final List<(String, double)> layers;

  /// The theme's layers that are off by default.
  final List<String> inactive;

  @override
  List<Object?> get props => [id, name, layers, inactive];
}

class CatalogLayer extends Equatable {
  const CatalogLayer({
    required this.id,
    required this.name,
    required this.kind,
  });

  final String id;
  final String name;

  /// `loop` or `scatter`.
  final String kind;

  @override
  List<Object?> get props => [id, name, kind];
}

/// Remote Config changed since the page loaded; nothing was published.
final class SoundModelStaleFailure extends Failure {
  const SoundModelStaleFailure([
    super.message = 'Remote Config changed since this page loaded',
    Object? cause,
  ]) : super(cause: cause);
}

/// The page's functions cannot be called: not deployed to this project.
final class SoundsUnavailableFailure extends Failure {
  const SoundsUnavailableFailure([
    super.message = 'the sounds functions cannot be called',
    Object? cause,
  ]) : super(cause: cause);
}
