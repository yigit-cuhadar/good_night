import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:good_night/core/database/app_database.dart';
import 'package:good_night/features/alarm/alarm_module.dart';
import 'package:good_night/features/analytics/domain/analytics.dart';
import 'package:good_night/features/night/domain/night_events.dart';
import 'package:good_night/features/night/domain/night_usecases.dart';
import 'package:good_night/features/night/night_module.dart';
import 'package:good_night/features/night/presentation/sleep_settings_cubit.dart';
import 'package:good_night/features/sun/domain/sun_usecases.dart';

import '../analytics/recording_telemetry.dart';
import '../sun/sun_fakes.dart';

void main() {
  test('registers every use case with what it needs', () async {
    final sl = GetIt.asNewInstance();
    const NightModule().register(sl);
    // Manual nights are scored through the alarm's scoring targets.
    const AlarmModule().register(sl);
    // The real database opens a file under path_provider's directory.
    await sl.unregister<AppDatabase>();
    sl.registerSingleton(AppDatabase(NativeDatabase.memory()));
    sl.registerSingleton<SunOfDay>(noSun());
    // The night store's events, which `AnalyticsModule` registers.
    sl.registerSingleton<NightEvents>(Analytics(RecordingTelemetry()));

    expect(sl<AddManualNight>(), isNotNull);
    expect(sl<RecordNightKept>(), isNotNull);
    expect(sl<EditManualNight>(), isNotNull);
    expect(sl<DeleteNight>(), isNotNull);
    expect(sl<GetNight>(), isNotNull);
    expect(sl<GetSleepTargets>(), isNotNull);
    expect(sl<WatchSleepTargets>(), isNotNull);
    expect(sl<SaveSleepTargets>(), isNotNull);
    expect(sl<SleepSettingsCubit>(), isNotNull);
    expect(sl<WatchMonth>(), isNotNull);
    expect(sl<WatchMonths>(), isNotNull);
    await sl<AppDatabase>().close();
  });
}
