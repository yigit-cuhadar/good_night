import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:good_night/features/alarm/domain/alarm_settings.dart';
import 'package:good_night/features/alarm/domain/alarm_settings_repository.dart';
import 'package:good_night/features/capture/domain/capture_entities.dart';
import 'package:good_night/features/capture/domain/night_capture_repository.dart';
import 'package:good_night/features/night/domain/sleep_targets.dart';
import 'package:good_night/features/night/domain/sleep_targets_repository.dart';
import 'package:good_night/features/reminder/domain/bedtime_reminder_plan.dart';
import 'package:good_night/features/reminder/domain/reminder_repositories.dart';
import 'package:good_night/features/reminder/domain/reminder_settings.dart';
import 'package:good_night/features/reminder/domain/reminder_usecases.dart';
import 'package:mocktail/mocktail.dart';

class _MockSettings extends Mock implements ReminderSettingsRepository {}

class _MockReminders extends Mock implements BedtimeReminderRepository {}

class _MockTargets extends Mock implements SleepTargetsRepository {}

class _MockAlarm extends Mock implements AlarmSettingsRepository {}

class _MockCapture extends Mock implements NightCaptureRepository {}

void main() {
  late _MockSettings settings;
  late _MockReminders reminders;
  late _MockTargets targets;
  late _MockAlarm alarm;
  late _MockCapture capture;
  final now = DateTime(2026, 12, 7, 18);
  const failure = UnknownFailure('x');

  setUp(() {
    settings = _MockSettings();
    reminders = _MockReminders();
    targets = _MockTargets();
    alarm = _MockAlarm();
    capture = _MockCapture();
    when(() => settings.get())
        .thenAnswer((_) async => const Ok(ReminderSettings()));
    when(() => reminders.allowed()).thenAnswer((_) async => const Ok(true));
    when(() => reminders.sync(any(), any())).thenAnswer((_) async {
      return const Ok(null);
    });
    when(() => targets.get())
        .thenAnswer((_) async => const Ok(defaultSleepTargets));
    when(() => alarm.get()).thenAnswer((_) async => const Ok(AlarmSettings()));
    when(() => capture.session())
        .thenAnswer((_) async => const Ok(CaptureSession.none));
  });

  SyncBedtimeReminder build() => SyncBedtimeReminder(
    settings,
    reminders,
    targets,
    alarm,
    capture,
    now: () => now,
  );

  List<BedtimeNotice> synced() =>
      verify(() => reminders.sync(captureAny(), 480)).captured.single
          as List<BedtimeNotice>;

  group('SyncBedtimeReminder', () {
    test('plans 14 evenings at 22:00 from the default targets', () async {
      expect((await build()()).isOk, isTrue);
      final notices = synced();
      expect(notices, hasLength(14));
      expect(notices.first.at, DateTime(2026, 12, 7, 22));
    });

    test('follows the lead time and Settings\' window', () async {
      when(() => settings.get()).thenAnswer(
        (_) async => const Ok(ReminderSettings(lead: Duration(minutes: 15))),
      );
      when(() => alarm.get()).thenAnswer(
        (_) async => const Ok(AlarmSettings(window: Duration(minutes: 10))),
      );
      await build()();
      // Bed 22:50, reminder 22:35.
      expect(synced().first.at, DateTime(2026, 12, 7, 22, 35));
    });

    test('unreadable settings are the defaults', () async {
      when(() => settings.get()).thenAnswer((_) async => const Err(failure));
      when(() => alarm.get()).thenAnswer((_) async => const Err(failure));
      await build()();
      expect(synced().first.at, DateTime(2026, 12, 7, 22));
    });

    test('notifications refused or the switch off cancel them all', () async {
      when(() => reminders.allowed()).thenAnswer((_) async => const Ok(false));
      await build()();
      expect(synced(), isEmpty);
      when(() => reminders.allowed()).thenAnswer((_) async => const Ok(true));
      when(() => settings.get())
          .thenAnswer((_) async => const Ok(ReminderSettings(on: false)));
      await build()();
      expect(synced(), isEmpty);
    });

    test("a running night leaves out tonight's", () async {
      when(() => capture.session()).thenAnswer(
        (_) async => Ok(
          CaptureSession(running: true, startedAt: DateTime(2026, 12, 7, 17)),
        ),
      );
      await build()();
      expect(synced().first.at, DateTime(2026, 12, 8, 22));
    });

    test('an unknown night is none', () async {
      when(() => capture.session()).thenAnswer((_) async => const Err(failure));
      await build()();
      expect(synced().first.at, DateTime(2026, 12, 7, 22));
    });

    test('unknown permission or targets leave the pending ones', () async {
      when(() => reminders.allowed())
          .thenAnswer((_) async => const Err(failure));
      expect((await build()()).failureOrNull, failure);
      when(() => reminders.allowed()).thenAnswer((_) async => const Ok(true));
      when(() => targets.get()).thenAnswer((_) async => const Err(failure));
      expect((await build()()).failureOrNull, failure);
      verifyNever(() => reminders.sync(any(), any()));
    });

    test('a call that throws fails alone; the next one plans', () async {
      when(() => capture.session()).thenThrow(StateError('channel gone'));
      final sync = build();
      expect((await sync()).failureOrNull, isA<UnknownFailure>());
      when(() => capture.session())
          .thenAnswer((_) async => const Ok(CaptureSession.none));
      expect((await sync()).isOk, isTrue);
      expect(synced(), hasLength(14));
    });

    test('calls run one after another, the later on newer inputs', () async {
      final first = Completer<Result<void>>();
      final calls = <int>[];
      var syncs = 0;
      when(() => reminders.sync(any(), any())).thenAnswer((invocation) {
        calls.add(
          (invocation.positionalArguments.first as List<BedtimeNotice>).length,
        );
        return syncs++ == 0 ? first.future : Future.value(const Ok(null));
      });
      final sync = build();
      final one = sync();
      await pumpEventQueue();
      when(() => settings.get())
          .thenAnswer((_) async => const Ok(ReminderSettings(on: false)));
      final two = sync();
      await pumpEventQueue();
      // The second waits for the first.
      expect(calls, [14]);
      first.complete(const Ok(null));
      await Future.wait([one, two]);
      expect(calls, [14, 0]);
    });
  });

  test('WatchTargetBedTime follows the window', () async {
    final windows = StreamController<AlarmSettings>();
    when(() => alarm.watch()).thenAnswer((_) => windows.stream);
    final seen = <int>[];
    final subscription = WatchTargetBedTime(targets, alarm)().listen(seen.add);
    windows
      ..add(const AlarmSettings())
      ..add(const AlarmSettings(window: Duration(minutes: 45)));
    await pumpEventQueue();
    await subscription.cancel();
    expect(seen, [22 * 60 + 30, 22 * 60 + 15]);
  });
}
