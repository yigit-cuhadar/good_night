import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_notifications/forge_notifications.dart';
import 'package:good_night/core/database/app_database.dart';
import 'package:good_night/features/reminder/data/device_bedtime_reminder_repository.dart';
import 'package:good_night/features/reminder/data/drift_reminder_settings_repository.dart';
import 'package:good_night/features/reminder/domain/bedtime_reminder_plan.dart';
import 'package:good_night/features/reminder/domain/reminder_settings.dart';
import 'package:good_night/features/reminder/reminder_module.dart';
import 'package:mocktail/mocktail.dart';

class _MockNotifications extends Mock implements Notifications {}

void main() {
  group('DriftReminderSettingsRepository', () {
    late AppDatabase db;
    late DriftReminderSettingsRepository repository;

    setUp(() {
      db = AppDatabase(NativeDatabase.memory());
      repository = DriftReminderSettingsRepository(db);
    });

    tearDown(() => db.close());

    test('never flipped: no switch and 30 minutes', () async {
      final settings = (await repository.get()).valueOrNull;
      expect(settings, const ReminderSettings());
      expect(settings!.on, isNull);
      expect(settings.lead, const Duration(minutes: 30));
    });

    test('a flip is kept either way, with the lead time', () async {
      const off = ReminderSettings(on: false, lead: Duration(minutes: 45));
      expect((await repository.save(off)).isOk, isTrue);
      expect((await repository.get()).valueOrNull, off);
      final on = off.copyWith(on: true);
      await repository.save(on);
      expect((await repository.get()).valueOrNull, on);
    });

    test('unreadable settings fail to read', () async {
      await _corrupt(db);
      expect((await repository.get()).isOk, isFalse);
    });

    test('watch gives the settings, each change, and unreadable as the '
        'defaults', () async {
      const on = ReminderSettings(on: true, lead: Duration(minutes: 15));
      final seen = <ReminderSettings>[];
      final subscription = repository.watch().listen(seen.add);
      await pumpEventQueue();
      await repository.save(on);
      await pumpEventQueue();
      await _corrupt(db);
      await pumpEventQueue();
      await subscription.cancel();
      expect(seen, [const ReminderSettings(), on, const ReminderSettings()]);
    });
  });

  group('DeviceBedtimeReminderRepository', () {
    late _MockNotifications notifications;
    late DeviceBedtimeReminderRepository repository;
    final bed = DateTime(2026, 12, 7, 22, 30);

    setUp(() {
      notifications = _MockNotifications();
      repository = DeviceBedtimeReminderRepository(
        Future.value(notifications),
        (bed, goal) => (title: 'Wind down', body: '${bed.hour}:$goal'),
      );
    });

    test('syncs the 14 reminder ids only, with text and payload', () async {
      when(
        () => notifications.sync(
          any(),
          count: any(named: 'count'),
          wanted: any(named: 'wanted'),
        ),
      ).thenAnswer((_) async => const Ok(null));
      final at = bed.subtract(const Duration(minutes: 30));
      final result = await repository.sync([
        BedtimeNotice(105, at, bed: bed),
      ], 480);
      expect(result.isOk, isTrue);
      verify(
        () => notifications.sync(
          bedtimeReminderBaseId,
          count: bedtimeReminderEvenings,
          wanted: [
            OneOffNotification(
              105,
              at,
              title: 'Wind down',
              body: '22:480',
              payload: DeviceBedtimeReminderRepository.payload,
            ),
          ],
        ),
      ).called(1);
      verifyNever(() => notifications.cancelAll());
    });

    test('no reminders cancels the pending ones of the range', () async {
      when(
        () => notifications.sync(
          any(),
          count: any(named: 'count'),
          wanted: any(named: 'wanted'),
        ),
      ).thenAnswer((_) async => const Ok(null));
      await repository.sync(const [], 480);
      verify(
        () => notifications.sync(
          bedtimeReminderBaseId,
          count: bedtimeReminderEvenings,
          wanted: const [],
        ),
      ).called(1);
    });

    test('allowed only when granted', () async {
      when(() => notifications.status())
          .thenAnswer((_) async => const Ok(NotificationPermission.granted));
      expect((await repository.allowed()).valueOrNull, isTrue);
      when(() => notifications.status())
          .thenAnswer((_) async => const Ok(NotificationPermission.denied));
      expect((await repository.allowed()).valueOrNull, isFalse);
    });

    test('a failure is passed on', () async {
      when(() => notifications.refreshTimeZone())
          .thenAnswer((_) async => const Err(UnknownFailure('tz')));
      expect((await repository.refreshTimeZone()).isOk, isFalse);
    });
  });

  test('a reminder reads as content/notifications.txt, at the phone clock', () {
    TestWidgetsFlutterBinding.ensureInitialized();
    expect(ReminderModule.text(DateTime(2026, 12, 11, 22, 30), 8 * 60), (
      title: 'Time to wind down',
      body: 'Bed at 10:30 PM keeps your 8\u00A0h goal.',
    ));
  });
}

Future<void> _corrupt(AppDatabase db) => db
    .into(db.settings)
    .insertOnConflictUpdate(
      SettingsCompanion.insert(
        key: DriftReminderSettingsRepository.key,
        value: 'not json',
      ),
    );
