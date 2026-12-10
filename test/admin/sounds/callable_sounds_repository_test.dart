import 'package:cloud_functions/cloud_functions.dart' hide Result;
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:good_night/admin/sounds/data/callable_sounds_repository.dart';
import 'package:good_night/admin/sounds/domain/sounds_overview.dart';
import 'package:mocktail/mocktail.dart';

class MockFunctions extends Mock implements FirebaseFunctions {}

class MockCallable extends Mock implements HttpsCallable {}

class MockCallableResult extends Mock implements HttpsCallableResult<Object?> {}

class FunctionsError extends FirebaseFunctionsException {
  FunctionsError(String code, {String? reason})
    : super(
        code: code,
        message: 'error',
        details: reason == null ? null : {'reason': reason},
      );
}

final _sha = 'a' * 64;

/// `soundsOverview`'s result as `functions/src/sounds/overview.ts` makes it.
Map<String, Object?> _overview({Object? catalog = const {}}) => {
  'catalog': catalog == const {}
      ? {
          'version': 5,
          'main': 'night_garden',
          'themes': [
            {
              'id': 'night_garden',
              'name': 'Night garden',
              'layers': [
                {'id': 'garden_pad', 'level': 0.8},
                {'id': 'crickets', 'level': 1},
              ],
              'inactive': ['pond_frogs'],
            },
          ],
          'layers': [
            {'id': 'garden_pad', 'name': 'Garden pad', 'kind': 'loop'},
          ],
        }
      : catalog,
  'soundModel': {
    'version': 7,
    'default': {'kind': 'builtin'},
    'conditional': [
      {
        'condition': 'ios',
        'value': {
          'kind': 'release',
          'id': 'gn-sound-3',
          'path': 'models/gn-sound-3.mlmodel',
          'sha256': _sha,
        },
      },
      {
        'condition': 'beta',
        'value': {'kind': 'invalid', 'raw': '{'},
      },
    ],
  },
  'models': [
    {
      'path': 'models/gn-sound-3.mlmodel',
      'bytes': 1500,
      'updatedMillis': 1765411200000,
    },
    {'path': 'models/old.mlmodel', 'bytes': 10, 'updatedMillis': null},
  ],
  'labels': [
    {
      'model': 'gn-sound-3',
      'kind': 'snoring',
      'asked': 4,
      'same': 2,
      'other': 1,
      'noise': 1,
    },
    {
      'model': null,
      'kind': 'cough',
      'asked': 1,
      'same': 1,
      'other': 0,
      'noise': 0,
    },
  ],
};

void main() {
  late MockFunctions functions;
  late MockCallable callable;
  late MockCallableResult result;
  late CallableSoundsRepository repository;

  setUp(() {
    functions = MockFunctions();
    callable = MockCallable();
    result = MockCallableResult();
    repository = CallableSoundsRepository(
      functions,
      overviewFunction: 'soundsOverview',
      resetFunction: 'soundModelReset',
    );
    when(() => functions.httpsCallable(any())).thenReturn(callable);
    when(() => callable.call<Object?>(any())).thenAnswer((_) async => result);
  });

  group('load', () {
    test('maps every section of the overview', () async {
      when(() => result.data).thenReturn(_overview());
      final overview = (await repository.load()).valueOrNull!;
      verify(() => functions.httpsCallable('soundsOverview')).called(1);
      expect(
        overview.catalog,
        const SoundCatalog(
          version: 5,
          main: 'night_garden',
          themes: [
            CatalogTheme(
              id: 'night_garden',
              name: 'Night garden',
              layers: [('garden_pad', 0.8), ('crickets', 1.0)],
              inactive: ['pond_frogs'],
            ),
          ],
          layers: [
            CatalogLayer(id: 'garden_pad', name: 'Garden pad', kind: 'loop'),
          ],
        ),
      );
      expect(
        overview.soundModel,
        LiveSoundModel(
          version: 7,
          defaultValue: const BuiltinModel(),
          conditional: [
            (
              'ios',
              ReleasedModel(
                id: 'gn-sound-3',
                path: 'models/gn-sound-3.mlmodel',
                sha256: _sha,
              ),
            ),
            ('beta', const InvalidModel('{')),
          ],
        ),
      );
      expect(overview.models, [
        StoredModel(
          path: 'models/gn-sound-3.mlmodel',
          bytes: 1500,
          updated: DateTime.utc(2025, 12, 11),
        ),
        const StoredModel(path: 'models/old.mlmodel', bytes: 10, updated: null),
      ]);
      expect(overview.labels, const [
        LabelCount(
          model: 'gn-sound-3',
          kind: 'snoring',
          asked: 4,
          same: 2,
          other: 1,
          noise: 1,
        ),
        LabelCount(
          model: null,
          kind: 'cough',
          asked: 1,
          same: 1,
          other: 0,
          noise: 0,
        ),
      ]);
      expect(overview.isLive(overview.models.first), isTrue);
      expect(overview.isLive(overview.models.last), isFalse);
    });

    test('reads a null catalog as none published', () async {
      when(() => result.data).thenReturn(_overview(catalog: null));
      expect((await repository.load()).valueOrNull!.catalog, isNull);
    });

    test('fails on a result of another shape', () async {
      when(() => result.data).thenReturn('nope');
      expect((await repository.load()).failureOrNull, isA<UnknownFailure>());
    });

    test('maps a refusal for the claim and an undeployed function', () async {
      when(() => callable.call<Object?>(any()))
          .thenThrow(FunctionsError('permission-denied', reason: 'not-admin'));
      expect((await repository.load()).failureOrNull, isA<PermissionFailure>());
      when(() => callable.call<Object?>(any()))
          .thenThrow(FunctionsError('not-found'));
      expect(
        (await repository.load()).failureOrNull,
        isA<SoundsUnavailableFailure>(),
      );
    });
  });

  group('resetModel', () {
    test('sends the loaded version and returns the new one', () async {
      when(() => result.data).thenReturn({'version': 8});
      expect((await repository.resetModel(7)).valueOrNull, 8);
      verify(() => functions.httpsCallable('soundModelReset')).called(1);
      verify(() => callable.call<Object?>({'version': 7})).called(1);
    });

    test('maps a stale refusal', () async {
      when(() => callable.call<Object?>(any()))
          .thenThrow(FunctionsError('failed-precondition', reason: 'stale'));
      expect(
        (await repository.resetModel(7)).failureOrNull,
        isA<SoundModelStaleFailure>(),
      );
    });
  });
}
