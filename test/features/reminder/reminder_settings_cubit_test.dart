import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_notifications/forge_notifications.dart';
import 'package:good_night/features/analytics/domain/analytics.dart';
import 'package:good_night/features/alarm/domain/alarm_usecases.dart';
import 'package:good_night/features/reminder/domain/reminder_settings.dart';
import 'package:good_night/features/reminder/domain/reminder_usecases.dart';
import 'package:good_night/features/reminder/presentation/reminder_settings_cubit.dart';
import 'package:mocktail/mocktail.dart';

import '../analytics/recording_telemetry.dart';

class _MockGet extends Mock implements GetReminderSettings {}

class _MockSave extends Mock implements SaveReminderSettings {}

class _MockWatchBedTime extends Mock implements WatchTargetBedTime {}

class _MockGetAccess extends Mock implements GetNotificationAccess {}

class _MockRequestAccess extends Mock implements RequestNotificationAccess {}

class _MockGetAsked extends Mock implements GetNotificationsAsked {}

class _MockOpenSettings extends Mock implements OpenNotificationSettings {}

final telemetry = RecordingTelemetry();

void main() {
  late _MockGet get;
  late _MockSave save;
  late _MockWatchBedTime watchBedTime;
  late _MockGetAccess getAccess;
  late _MockRequestAccess requestAccess;
  late _MockGetAsked getAsked;
  late _MockOpenSettings openSettings;
  late StreamController<int> bedTimes;
  const defaults = ReminderSettings();
  const failure = UnknownFailure('disk');
  const bed = 22 * 60 + 30;

  setUpAll(() {
    registerFallbackValue(defaults);
    registerFallbackValue(const NoParams());
  });

  setUp(() {
    get = _MockGet();
    save = _MockSave();
    watchBedTime = _MockWatchBedTime();
    getAccess = _MockGetAccess();
    requestAccess = _MockRequestAccess();
    getAsked = _MockGetAsked();
    openSettings = _MockOpenSettings();
    bedTimes = StreamController<int>();
    when(() => get()).thenAnswer((_) async => const Ok(defaults));
    when(() => save(any())).thenAnswer((_) async => const Ok(null));
    when(() => watchBedTime()).thenAnswer((_) => bedTimes.stream);
    when(() => getAccess(any())).thenAnswer((_) async => const Ok(true));
    when(() => getAsked(any())).thenAnswer((_) async => const Ok(true));
    when(() => openSettings(any())).thenAnswer((_) async => const Ok(null));
  });

  ReminderSettingsCubit build() => ReminderSettingsCubit(
    get,
    save,
    watchBedTime,
    getAccess,
    requestAccess,
    getAsked,
    openSettings,
    Analytics(telemetry),
  );

  void refused() {
    when(() => getAccess(any())).thenAnswer((_) async => const Ok(false));
    when(() => requestAccess(any())).thenAnswer((_) async => const Ok(false));
  }

  test('the state: on while allowed until flipped, its clock time', () {
    const allowed = ReminderSettingsState(
      settings: defaults,
      bedTime: bed,
      allowed: true,
      asked: true,
    );
    expect(allowed.on, isTrue);
    expect(allowed.at(defaults.lead), 22 * 60);
    expect(allowed.at(const Duration(minutes: 60)), 21 * 60 + 30);
    expect(allowed.refused, isFalse);
    const notAsked = ReminderSettingsState(
      settings: defaults,
      allowed: false,
      asked: false,
    );
    expect(notAsked.on, isFalse);
    expect(notAsked.refused, isFalse);
    const refused = ReminderSettingsState(
      settings: defaults,
      allowed: false,
      asked: true,
    );
    expect(refused.on, isFalse);
    expect(refused.refused, isTrue);
    expect(
      const ReminderSettingsState(
        settings: ReminderSettings(on: true),
        allowed: false,
        asked: true,
      ).on,
      isTrue,
    );
    // Turned off, refused notifications are not its business.
    expect(
      const ReminderSettingsState(
        settings: ReminderSettings(on: false),
        allowed: false,
        asked: true,
      ).refused,
      isFalse,
    );
  });

  blocTest<ReminderSettingsCubit, ReminderSettingsState>(
    'loads the settings, the bed time and the permission',
    build: build,
    act: (cubit) async {
      await cubit.load();
      bedTimes.add(bed);
      await pumpEventQueue();
    },
    expect: () => [
      const ReminderSettingsState(settings: defaults),
      const ReminderSettingsState(
        settings: defaults,
        allowed: true,
        asked: true,
      ),
      const ReminderSettingsState(
        settings: defaults,
        allowed: true,
        asked: true,
        bedTime: bed,
      ),
    ],
  );

  blocTest<ReminderSettingsCubit, ReminderSettingsState>(
    'unreadable settings show the defaults and say so',
    setUp: () => when(() => get()).thenAnswer((_) async => const Err(failure)),
    build: build,
    act: (cubit) => cubit.load(),
    expect: () => [
      const ReminderSettingsState(
        settings: defaults,
        error: ReminderSettingsError(failure, reading: true),
      ),
      const ReminderSettingsState(
        settings: defaults,
        error: ReminderSettingsError(failure, reading: true),
        allowed: true,
        asked: true,
      ),
    ],
  );

  blocTest<ReminderSettingsCubit, ReminderSettingsState>(
    'a save failing after a read failure says it is the save',
    setUp: () {
      when(() => get()).thenAnswer((_) async => const Err(failure));
      when(() => save(any()))
          .thenAnswer((_) async => const Err(UnknownFailure('full')));
    },
    build: build,
    act: (cubit) async {
      await cubit.load();
      await cubit.setLead(const Duration(minutes: 15));
    },
    verify: (cubit) => expect(
      cubit.state.error,
      const ReminderSettingsError(UnknownFailure('full'), reading: false),
    ),
  );

  blocTest<ReminderSettingsCubit, ReminderSettingsState>(
    'a lead time is saved at once',
    build: build,
    seed: () => const ReminderSettingsState(
      settings: defaults,
      allowed: true,
      asked: true,
    ),
    act: (cubit) => cubit.setLead(const Duration(minutes: 45)),
    expect: () => [
      const ReminderSettingsState(
        settings: ReminderSettings(lead: Duration(minutes: 45)),
        allowed: true,
        asked: true,
      ),
    ],
    verify: (_) =>
        verify(() => save(const ReminderSettings(lead: Duration(minutes: 45))))
            .called(1),
  );

  blocTest<ReminderSettingsCubit, ReminderSettingsState>(
    'a pick that fails to save is taken back',
    setUp: () =>
        when(() => save(any())).thenAnswer((_) async => const Err(failure)),
    build: build,
    seed: () => const ReminderSettingsState(settings: defaults, allowed: true),
    act: (cubit) => cubit.setOn(false),
    expect: () => [
      const ReminderSettingsState(
        settings: ReminderSettings(on: false),
        allowed: true,
      ),
      const ReminderSettingsState(
        settings: defaults,
        allowed: true,
        error: ReminderSettingsError(failure, reading: false),
      ),
    ],
  );

  blocTest<ReminderSettingsCubit, ReminderSettingsState>(
    'turning it off while allowed keeps the flip',
    build: build,
    seed: () => const ReminderSettingsState(
      settings: defaults,
      allowed: true,
      asked: true,
    ),
    act: (cubit) => cubit.setOn(false),
    expect: () => [
      const ReminderSettingsState(
        settings: ReminderSettings(on: false),
        allowed: true,
        asked: true,
      ),
    ],
    verify: (_) => verifyNever(() => requestAccess(any())),
  );

  blocTest<ReminderSettingsCubit, ReminderSettingsState>(
    'turning it on never asked asks; allowed, it is on',
    setUp: () =>
        when(() => requestAccess(any()))
            .thenAnswer((_) async => const Ok(true)),
    build: build,
    seed: () => const ReminderSettingsState(
      settings: defaults,
      allowed: false,
      asked: false,
    ),
    act: (cubit) => cubit.setOn(true),
    expect: () => [
      const ReminderSettingsState(
        settings: defaults,
        allowed: true,
        asked: true,
      ),
      const ReminderSettingsState(
        settings: ReminderSettings(on: true),
        allowed: true,
        asked: true,
      ),
    ],
    verify: (_) =>
        verify(() => save(const ReminderSettings(on: true))).called(1),
  );

  blocTest<ReminderSettingsCubit, ReminderSettingsState>(
    'turning it on refused keeps it on and asks for the sheet once',
    setUp: refused,
    build: build,
    seed: () => const ReminderSettingsState(
      settings: defaults,
      allowed: false,
      asked: true,
    ),
    act: (cubit) async {
      await cubit.setOn(true);
      cubit.promptShown();
    },
    expect: () => [
      const ReminderSettingsState(
        settings: defaults,
        allowed: false,
        asked: true,
        refusedPrompt: true,
      ),
      const ReminderSettingsState(
        settings: ReminderSettings(on: true),
        allowed: false,
        asked: true,
        refusedPrompt: true,
      ),
      const ReminderSettingsState(
        settings: ReminderSettings(on: true),
        allowed: false,
        asked: true,
      ),
    ],
    verify: (_) =>
        verify(() => save(const ReminderSettings(on: true))).called(1),
  );

  blocTest<ReminderSettingsCubit, ReminderSettingsState>(
    'notifications allowed in Settings meanwhile are read on resume',
    setUp: refused,
    build: build,
    act: (cubit) async {
      await cubit.load();
      when(() => getAccess(any())).thenAnswer((_) async => const Ok(true));
      await cubit.checkAccess();
    },
    skip: 1,
    expect: () => [
      const ReminderSettingsState(
        settings: defaults,
        allowed: false,
        asked: true,
      ),
      const ReminderSettingsState(
        settings: defaults,
        allowed: true,
        asked: true,
      ),
    ],
  );

  blocTest<ReminderSettingsCubit, ReminderSettingsState>(
    'Turn on opens the system settings',
    build: build,
    act: (cubit) => cubit.openSettings(),
    expect: () => <ReminderSettingsState>[],
    verify: (_) => verify(() => openSettings(any())).called(1),
  );
}
