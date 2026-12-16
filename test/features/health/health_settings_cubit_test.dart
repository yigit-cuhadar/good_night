import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:good_night/features/analytics/domain/analytics.dart';
import 'package:good_night/features/health/domain/health_import_state.dart';
import 'package:good_night/features/health/domain/health_usecases.dart';
import 'package:good_night/features/health/presentation/health_settings_cubit.dart';
import 'package:mocktail/mocktail.dart';

class _MockStatus extends Mock implements GetHealthStatus {}

class _MockConnect extends Mock implements ConnectHealth {}

class _MockOpenApp extends Mock implements OpenHealthApp {}

class _MockImports extends Mock implements WatchHealthImports {}

void main() {
  late _MockStatus status;
  late _MockConnect connect;
  late _MockOpenApp openApp;
  late _MockImports imports;
  late StreamController<void> finished;

  const off = HealthStatus(HealthLink.off);
  const noData = HealthStatus(
    HealthLink.noData,
    state: HealthImportState(connected: true),
  );
  const failure = UnknownFailure('store');

  setUp(() {
    status = _MockStatus();
    connect = _MockConnect();
    openApp = _MockOpenApp();
    imports = _MockImports();
    finished = StreamController<void>.broadcast();
    when(() => imports()).thenAnswer((_) => finished.stream);
    when(() => status()).thenAnswer((_) async => const Ok(off));
  });

  tearDown(() => finished.close());

  HealthSettingsCubit build() =>
      HealthSettingsCubit(status, connect, openApp, imports);

  blocTest<HealthSettingsCubit, HealthSettingsState>(
    'reads the status again after each import',
    build: build,
    act: (cubit) async {
      await cubit.start();
      when(() => status()).thenAnswer((_) async => const Ok(noData));
      finished.add(null);
      await Future<void>.delayed(Duration.zero);
    },
    expect: () => [
      const HealthSettingsState(status: off),
      const HealthSettingsState(status: noData),
    ],
  );

  blocTest<HealthSettingsCubit, HealthSettingsState>(
    'loads where the import stands',
    build: build,
    act: (cubit) => cubit.load(),
    expect: () => [const HealthSettingsState(status: off)],
  );

  blocTest<HealthSettingsCubit, HealthSettingsState>(
    'connecting is busy, then shows the new status',
    build: build,
    seed: () => const HealthSettingsState(status: off),
    setUp: () =>
        when(() => connect(PermissionWhere.settings))
            .thenAnswer((_) async => const Ok(noData)),
    act: (cubit) => cubit.connect(),
    expect: () => [
      const HealthSettingsState(status: off, busy: true),
      const HealthSettingsState(status: noData),
    ],
  );

  blocTest<HealthSettingsCubit, HealthSettingsState>(
    'a failed connect keeps the status and says so',
    build: build,
    seed: () => const HealthSettingsState(status: off),
    setUp: () =>
        when(() => connect(PermissionWhere.settings))
            .thenAnswer((_) async => const Err(failure)),
    act: (cubit) => cubit.connect(),
    expect: () => [
      const HealthSettingsState(status: off, busy: true),
      const HealthSettingsState(status: off, failure: failure),
    ],
  );

  blocTest<HealthSettingsCubit, HealthSettingsState>(
    'an app that does not open says so',
    build: build,
    seed: () => const HealthSettingsState(status: noData),
    setUp: () =>
        when(() => openApp()).thenAnswer((_) async => const Err(failure)),
    act: (cubit) => cubit.openHealthApp(),
    expect: () => [const HealthSettingsState(status: noData, failure: failure)],
  );
}
