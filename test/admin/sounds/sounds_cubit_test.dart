import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:good_night/admin/sounds/domain/sounds_overview.dart';
import 'package:good_night/admin/sounds/domain/sounds_usecases.dart';
import 'package:good_night/admin/sounds/presentation/sounds_cubit.dart';
import 'package:mocktail/mocktail.dart';

class MockLoad extends Mock implements LoadSoundsOverview {}

class MockReset extends Mock implements ResetSoundModel {}

SoundsOverview _overview(int version, List<(String, ModelValue)> values) =>
    SoundsOverview(
      catalog: null,
      soundModel: LiveSoundModel(
        version: version,
        defaultValue: const BuiltinModel(),
        conditional: values,
      ),
      models: const [],
      labels: const [],
    );

final _shipped = _overview(7, [
  (
    'ios',
    const ReleasedModel(id: 'gn-sound-3', path: 'models/m', sha256: 'ab'),
  ),
]);
final _builtin = _overview(8, [('ios', const BuiltinModel())]);

void main() {
  late MockLoad load;
  late MockReset reset;

  setUpAll(() => registerFallbackValue(const NoParams()));

  setUp(() {
    load = MockLoad();
    reset = MockReset();
  });

  SoundsCubit build() =>
      SoundsCubit(loadSoundsOverview: load, resetSoundModel: reset);

  group('load', () {
    blocTest<SoundsCubit, SoundsState>(
      'shows the overview',
      setUp: () =>
          when(() => load(any())).thenAnswer((_) async => Ok(_shipped)),
      build: build,
      act: (cubit) => cubit.load(),
      expect: () => [
        const SoundsState(loading: true),
        SoundsState(overview: _shipped),
      ],
    );

    blocTest<SoundsCubit, SoundsState>(
      'keeps the last overview when a reload fails',
      setUp: () =>
          when(() => load(any()))
              .thenAnswer((_) async => const Err(NetworkFailure())),
      build: build,
      seed: () => SoundsState(overview: _shipped),
      act: (cubit) => cubit.load(),
      expect: () => [
        SoundsState(overview: _shipped, loading: true),
        SoundsState(overview: _shipped, loadFailure: const NetworkFailure()),
      ],
    );
  });

  group('reset', () {
    blocTest<SoundsCubit, SoundsState>(
      'resets onto the loaded version, then reloads',
      setUp: () {
        when(() => reset(7)).thenAnswer((_) async => const Ok(8));
        when(() => load(any())).thenAnswer((_) async => Ok(_builtin));
      },
      build: build,
      seed: () => SoundsState(overview: _shipped),
      act: (cubit) => cubit.reset(),
      expect: () => [
        SoundsState(overview: _shipped, resetStatus: ResetStatus.resetting),
        SoundsState(
          overview: _shipped,
          resetStatus: ResetStatus.done,
          resetVersion: 8,
        ),
        SoundsState(
          overview: _shipped,
          loading: true,
          resetStatus: ResetStatus.done,
          resetVersion: 8,
        ),
        SoundsState(
          overview: _builtin,
          resetStatus: ResetStatus.done,
          resetVersion: 8,
        ),
      ],
      verify: (cubit) => expect(cubit.state.canReset, isFalse),
    );

    blocTest<SoundsCubit, SoundsState>(
      'says when Remote Config changed since the load',
      setUp: () =>
          when(() => reset(7))
              .thenAnswer((_) async => const Err(SoundModelStaleFailure())),
      build: build,
      seed: () => SoundsState(overview: _shipped),
      act: (cubit) => cubit.reset(),
      expect: () => [
        SoundsState(overview: _shipped, resetStatus: ResetStatus.resetting),
        SoundsState(
          overview: _shipped,
          resetStatus: ResetStatus.failed,
          resetFailure: const SoundModelStaleFailure(),
        ),
      ],
    );

    blocTest<SoundsCubit, SoundsState>(
      'does nothing when every app already runs Apple’s model',
      build: build,
      seed: () => SoundsState(overview: _builtin),
      act: (cubit) => cubit.reset(),
      expect: () => const <SoundsState>[],
      verify: (_) => verifyNever(() => reset(any())),
    );
  });
}
