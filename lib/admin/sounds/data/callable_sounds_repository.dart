import 'package:cloud_functions/cloud_functions.dart' hide Result;
import 'package:forge_core/forge_core.dart';
import 'package:forge_firebase/forge_firebase.dart';

import '../domain/sounds_overview.dart';
import '../domain/sounds_repository.dart';

/// [SoundsRepository] on `soundsOverview` and `soundModelReset`
/// (`functions/src/sounds/`).
class CallableSoundsRepository implements SoundsRepository {
  const CallableSoundsRepository(
    this._functions, {
    required this.overviewFunction,
    required this.resetFunction,
  });

  final FirebaseFunctions _functions;
  final String overviewFunction;
  final String resetFunction;

  /// `details.reason` values of the functions' refusals.
  static const _notAdmin = 'not-admin';
  static const _stale = 'stale';

  @override
  Future<Result<SoundsOverview>> load() => guard(() async {
    final data = _map(await _call(overviewFunction));
    final model = _map(data['soundModel']);
    return SoundsOverview(
      catalog: switch (data['catalog']) {
        null => null,
        final catalog => _catalog(_map(catalog)),
      },
      soundModel: LiveSoundModel(
        version: _int(model['version']),
        defaultValue: _value(_map(model['default'])),
        conditional: [
          for (final item in _list(model['conditional']))
            if (_map(item) case final entry)
              ('${entry['condition']}', _value(_map(entry['value']))),
        ],
      ),
      models: [
        for (final item in _list(data['models']))
          if (_map(item) case final file)
            StoredModel(
              path: '${file['path']}',
              bytes: _int(file['bytes']),
              updated: switch (file['updatedMillis']) {
                final num millis => DateTime.fromMillisecondsSinceEpoch(
                  millis.toInt(),
                  isUtc: true,
                ),
                _ => null,
              },
            ),
      ],
      labels: [
        for (final item in _list(data['labels']))
          if (_map(item) case final count)
            LabelCount(
              model: count['model'] as String?,
              kind: '${count['kind']}',
              asked: _int(count['asked']),
              same: _int(count['same']),
              other: _int(count['other']),
              noise: _int(count['noise']),
            ),
      ],
    );
  }, mapper: _mapError);

  @override
  Future<Result<int>> resetModel(int version) => guard(() async {
    final data = _map(await _call(resetFunction, {'version': version}));
    return _int(data['version']);
  }, mapper: _mapError);

  Future<Object?> _call(String name, [Object? data]) async =>
      (await _functions.httpsCallable(name).call<Object?>(data)).data;

  static Map<Object?, Object?> _map(Object? value) =>
      value is Map ? value : throw UnknownFailure('unexpected result: $value');

  static List<Object?> _list(Object? value) =>
      value is List ? value : throw UnknownFailure('unexpected result: $value');

  static int _int(Object? value) => (value as num?)?.toInt() ?? 0;

  static ModelValue _value(Map<Object?, Object?> data) =>
      switch (data['kind']) {
        'release' => ReleasedModel(
          id: '${data['id']}',
          path: '${data['path']}',
          sha256: '${data['sha256']}',
        ),
        'invalid' => InvalidModel('${data['raw']}'),
        _ => const BuiltinModel(),
      };

  static SoundCatalog _catalog(Map<Object?, Object?> data) => SoundCatalog(
    version: _int(data['version']),
    main: '${data['main']}',
    themes: [
      for (final item in _list(data['themes']))
        if (_map(item) case final theme)
          CatalogTheme(
            id: '${theme['id']}',
            name: '${theme['name']}',
            layers: [
              for (final layer in _list(theme['layers']))
                if (_map(layer) case final ring)
                  ('${ring['id']}', (ring['level'] as num?)?.toDouble() ?? 0),
            ],
            inactive: [for (final id in _list(theme['inactive'])) '$id'],
          ),
    ],
    layers: [
      for (final item in _list(data['layers']))
        if (_map(item) case final layer)
          CatalogLayer(
            id: '${layer['id']}',
            name: '${layer['name']}',
            kind: '${layer['kind']}',
          ),
    ],
  );

  static Failure? _mapError(Object error) {
    if (error is! FirebaseFunctionsException) return mapFirebaseError(error);
    final message = error.message ?? error.code;
    final details = error.details;
    final reason = details is Map ? details['reason'] : null;
    return switch ((error.code, reason)) {
      (_, _notAdmin) => PermissionFailure(message, error),
      (_, _stale) => SoundModelStaleFailure(message, error),
      // Not deployed (404), or deployed without permission to call it.
      ('not-found' || 'permission-denied', _) => SoundsUnavailableFailure(
        message,
        error,
      ),
      _ => mapFirebaseError(error),
    };
  }
}
