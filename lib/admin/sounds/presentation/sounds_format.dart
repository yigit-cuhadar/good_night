import '../domain/sounds_overview.dart';

/// [value]'s model as the page names it.
String modelLabel(ModelValue value) => switch (value) {
  BuiltinModel() => 'Apple built-in (${BuiltinModel.id})',
  ReleasedModel(:final id) => id,
  InvalidModel() => 'Unreadable value (apps use Apple built-in)',
};

/// The first 12 hex digits, enough to tell files apart.
String shortSha(String sha256) =>
    sha256.length > 12 ? sha256.substring(0, 12) : sha256;

/// [bytes] in B, KB or MB (1000s, as Storage's console shows them).
String sizeLabel(int bytes) => switch (bytes) {
  < 1000 => '$bytes B',
  < 1000000 => '${(bytes / 1000).toStringAsFixed(1)} KB',
  _ => '${(bytes / 1000000).toStringAsFixed(1)} MB',
};

/// [share] (0 to 1) as a whole percentage.
String percentLabel(double share) => '${(share * 100).round()}%';

/// A label count's model; events kept before models were recorded have
/// none.
String labelModel(String? model) => model ?? 'Not recorded';
