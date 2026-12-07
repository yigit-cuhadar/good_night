import 'package:forge_core/forge_core.dart';
import 'package:get_it/get_it.dart';

import 'domain/factors_usecases.dart';
import 'domain/insights_usecases.dart';

/// Insights' use cases, over the night store that NightModule registers;
/// the factors also read the health store's activity (HealthImportModule).
class InsightsModule implements FeatureModule {
  const InsightsModule();

  @override
  void register(GetIt sl) {
    sl
      ..registerFactory(() => WatchInsights(sl(), sl()))
      ..registerFactory(() => WatchFirstInsightsDay(sl()))
      ..registerFactory(() => WatchFactors(sl(), sl(), sl()));
  }
}
