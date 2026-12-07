import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/features/insights/domain/factors.dart';
import 'package:good_night/features/insights/domain/factors_usecases.dart';
import 'package:good_night/features/insights/presentation/factors_cubit.dart';
import 'package:good_night/features/night/domain/night_tag.dart';
import 'package:mocktail/mocktail.dart';

class _WatchFactors extends Mock implements WatchFactors {}

const _alcohol = TagFactor(NightTag.alcohol);

const _ready = FactorsSummary(
  ready: [
    FactorResult(
      factor: _alcohol,
      nightsWith: 5,
      nightsWithout: 6,
      scoreDifference: -8,
      minutesAsleepDifference: -30,
    ),
  ],
  gathering: [],
  gatheringTags: [NightTag.stress],
);

const _none = FactorsSummary(
  ready: [],
  gathering: [],
  gatheringTags: [NightTag.alcohol, NightTag.stress],
);

void main() {
  late _WatchFactors watch;
  late StreamController<FactorsSummary> summaries;

  setUp(() {
    watch = _WatchFactors();
    summaries = StreamController.broadcast();
    when(() => watch()).thenAnswer((_) => summaries.stream);
  });

  tearDown(() => summaries.close());

  blocTest<FactorsCubit, FactorsState>(
    'loads, then shows each summary',
    build: () => FactorsCubit(watch),
    act: (cubit) async {
      cubit.start();
      summaries.add(_ready);
    },
    expect: () => [
      const FactorsState(status: FactorsStatus.ready, summary: _ready),
    ],
  );

  blocTest<FactorsCubit, FactorsState>(
    'fails when the summary cannot be read',
    build: () => FactorsCubit(watch),
    act: (cubit) async {
      cubit.start();
      summaries.addError(StateError('closed'));
    },
    expect: () => [const FactorsState(status: FactorsStatus.failed)],
  );

  blocTest<FactorsCubit, FactorsState>(
    'a tap opens a sentence, a second closes it, the measure stays',
    build: () => FactorsCubit(watch),
    seed: () =>
        const FactorsState(status: FactorsStatus.ready, summary: _ready),
    act: (cubit) => cubit
      ..showMeasure(FactorMeasure.timeAsleep)
      ..toggle(_alcohol)
      ..toggle(_alcohol),
    expect: () => [
      const FactorsState(
        status: FactorsStatus.ready,
        summary: _ready,
        measure: FactorMeasure.timeAsleep,
      ),
      const FactorsState(
        status: FactorsStatus.ready,
        summary: _ready,
        measure: FactorMeasure.timeAsleep,
        open: _alcohol,
      ),
      const FactorsState(
        status: FactorsStatus.ready,
        summary: _ready,
        measure: FactorMeasure.timeAsleep,
      ),
    ],
  );

  blocTest<FactorsCubit, FactorsState>(
    'an open factor that is no longer ready closes',
    build: () => FactorsCubit(watch),
    act: (cubit) async {
      cubit.start();
      summaries.add(_ready);
      await pumpEventQueue();
      cubit.toggle(_alcohol);
      summaries.add(_ready);
      await pumpEventQueue();
      summaries.add(_none);
    },
    expect: () => [
      const FactorsState(status: FactorsStatus.ready, summary: _ready),
      const FactorsState(
        status: FactorsStatus.ready,
        summary: _ready,
        open: _alcohol,
      ),
      const FactorsState(status: FactorsStatus.ready, summary: _none),
    ],
  );
}
