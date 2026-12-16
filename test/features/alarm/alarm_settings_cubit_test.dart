import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:good_night/features/analytics/domain/analytics.dart';
import 'package:good_night/features/alarm/domain/alarm_entities.dart';
import 'package:good_night/features/alarm/domain/alarm_settings.dart';
import 'package:good_night/features/alarm/domain/alarm_usecases.dart';
import 'package:good_night/features/alarm/presentation/alarm_settings_cubit.dart';
import 'package:mocktail/mocktail.dart';

import '../analytics/recording_telemetry.dart';

class _MockGet extends Mock implements GetAlarmSettings {}

class _MockSave extends Mock implements SaveAlarmSettings {}

class _MockAccess extends Mock implements GetAlarmAccess {}

class _MockOpenSettings extends Mock implements OpenAlarmSettings {}

final telemetry = RecordingTelemetry();

void main() {
  late _MockGet get;
  late _MockSave save;
  late _MockAccess access;
  late _MockOpenSettings openSettings;
  const defaults = AlarmSettings();
  const failure = UnknownFailure('disk');

  setUpAll(() => registerFallbackValue(defaults));

  setUp(() {
    get = _MockGet();
    save = _MockSave();
    access = _MockAccess();
    openSettings = _MockOpenSettings();
    when(() => openSettings()).thenAnswer((_) async => const Ok(null));
    when(() => access())
        .thenAnswer((_) async => const Ok(AlarmAccess.authorized));
    when(() => get()).thenAnswer((_) async => const Ok(defaults));
    when(() => save(any())).thenAnswer((_) async => const Ok(null));
  });

  AlarmSettingsCubit build() =>
      AlarmSettingsCubit(get, save, access, openSettings, Analytics(telemetry));

  blocTest<AlarmSettingsCubit, AlarmSettingsState>(
    'refused notifications show the banner; Turn on opens the settings, '
    'and the banner goes once they are allowed',
    setUp: () =>
        when(() => access())
            .thenAnswer((_) async => const Ok(AlarmAccess.denied)),
    build: build,
    act: (cubit) async {
      await cubit.load();
      await cubit.turnOnNotifications();
      when(() => access())
          .thenAnswer((_) async => const Ok(AlarmAccess.authorized));
      await cubit.checkAccess();
    },
    expect: () => [
      const AlarmSettingsState(settings: defaults),
      const AlarmSettingsState(settings: defaults, refused: true),
      const AlarmSettingsState(settings: defaults),
    ],
    verify: (_) => verify(() => openSettings()).called(1),
  );

  blocTest<AlarmSettingsCubit, AlarmSettingsState>(
    'an unreadable access and notifications not asked yet show no banner',
    setUp: () =>
        when(() => access())
            .thenAnswer((_) async => const Ok(AlarmAccess.notDetermined)),
    build: build,
    act: (cubit) async {
      await cubit.load();
      when(() => access())
          .thenAnswer((_) async => const Err(UnknownFailure('x')));
      await cubit.checkAccess();
    },
    expect: () => [const AlarmSettingsState(settings: defaults)],
  );

  blocTest<AlarmSettingsCubit, AlarmSettingsState>(
    'a pick keeps the banner',
    setUp: () =>
        when(() => access())
            .thenAnswer((_) async => const Ok(AlarmAccess.denied)),
    build: build,
    act: (cubit) async {
      await cubit.load();
      await cubit.setSnooze(const Duration(minutes: 10));
    },
    skip: 2,
    expect: () => [
      const AlarmSettingsState(
        settings: AlarmSettings(snooze: Duration(minutes: 10)),
        refused: true,
      ),
    ],
  );

  blocTest<AlarmSettingsCubit, AlarmSettingsState>(
    'loads the settings',
    build: build,
    act: (cubit) => cubit.load(),
    expect: () => [const AlarmSettingsState(settings: defaults)],
  );

  blocTest<AlarmSettingsCubit, AlarmSettingsState>(
    'each pick is saved at once, and logged as a code',
    build: build,
    act: (cubit) async {
      telemetry.events.clear();
      await cubit.load();
      await cubit.setSnooze(const Duration(minutes: 10));
      await cubit.setSnoozeLimit(3);
      await cubit.setWindow(const Duration(minutes: 20));
    },
    skip: 1,
    expect: () => [
      const AlarmSettingsState(
        settings: AlarmSettings(snooze: Duration(minutes: 10)),
      ),
      const AlarmSettingsState(
        settings: AlarmSettings(snooze: Duration(minutes: 10), snoozeLimit: 3),
      ),
      const AlarmSettingsState(
        settings: AlarmSettings(
          snooze: Duration(minutes: 10),
          snoozeLimit: 3,
          window: Duration(minutes: 20),
        ),
      ),
    ],
    verify: (_) {
      verify(() => save(any())).called(3);
      expect(telemetry.of('setting_change'), [
        {'setting': 'snooze', 'option': '10'},
        {'setting': 'snooze_limit', 'option': '3'},
        {'setting': 'alarm_window', 'option': '20'},
      ]);
    },
  );

  blocTest<AlarmSettingsCubit, AlarmSettingsState>(
    'Off is a default window, and a length can be picked again after it',
    build: build,
    act: (cubit) async {
      await cubit.load();
      await cubit.setWindow(AlarmSettings.off);
      await cubit.setWindow(const Duration(minutes: 10));
    },
    skip: 1,
    expect: () => [
      const AlarmSettingsState(settings: AlarmSettings(window: Duration.zero)),
      const AlarmSettingsState(
        settings: AlarmSettings(window: Duration(minutes: 10)),
      ),
    ],
    verify: (_) {
      verify(() => save(const AlarmSettings(window: Duration.zero))).called(1);
      verify(() => save(const AlarmSettings(window: Duration(minutes: 10))))
          .called(1);
    },
  );

  blocTest<AlarmSettingsCubit, AlarmSettingsState>(
    'picking what is set saves nothing',
    build: build,
    act: (cubit) async {
      await cubit.load();
      await cubit.setWindow(defaults.window);
    },
    skip: 1,
    expect: () => <AlarmSettingsState>[],
    verify: (_) => verifyNever(() => save(any())),
  );

  blocTest<AlarmSettingsCubit, AlarmSettingsState>(
    'a pick that fails to save is taken back',
    setUp: () =>
        when(() => save(any())).thenAnswer((_) async => const Err(failure)),
    build: build,
    act: (cubit) async {
      await cubit.load();
      await cubit.setSnoozeLimit(1);
    },
    skip: 1,
    expect: () => [
      const AlarmSettingsState(settings: AlarmSettings(snoozeLimit: 1)),
      const AlarmSettingsState(settings: defaults, failure: failure),
    ],
  );

  blocTest<AlarmSettingsCubit, AlarmSettingsState>(
    'settings that cannot be read are the defaults, still picked',
    setUp: () => when(() => get()).thenAnswer((_) async => const Err(failure)),
    build: build,
    act: (cubit) async {
      await cubit.load();
      await cubit.setSnoozeLimit(2);
    },
    expect: () => [
      const AlarmSettingsState(
        settings: defaults,
        failure: failure,
        unreadable: true,
      ),
      const AlarmSettingsState(
        settings: AlarmSettings(snoozeLimit: 2),
        failure: failure,
      ),
    ],
    verify: (_) => verify(() => save(any())).called(1),
  );
}
