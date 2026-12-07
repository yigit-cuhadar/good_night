import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:good_night/features/insights/domain/insights_usecases.dart';
import 'package:good_night/features/insights/insights_module.dart';
import 'package:good_night/features/night/domain/night_repository.dart';
import 'package:good_night/features/night/domain/sleep_targets_repository.dart';
import 'package:mocktail/mocktail.dart';

class _MockNights extends Mock implements NightRepository {}

class _MockTargets extends Mock implements SleepTargetsRepository {}

void main() {
  test('registers every use case with what it needs', () {
    final sl = GetIt.asNewInstance()
      ..registerSingleton<NightRepository>(_MockNights())
      ..registerSingleton<SleepTargetsRepository>(_MockTargets());
    const InsightsModule().register(sl);

    expect(sl<WatchInsights>(), isNotNull);
    expect(sl<WatchFirstInsightsDay>(), isNotNull);
  });
}
