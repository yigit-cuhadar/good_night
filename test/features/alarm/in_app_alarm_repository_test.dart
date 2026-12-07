import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:forge_alarm/forge_alarm.dart';
import 'package:forge_notifications/forge_notifications.dart';
import 'package:good_night/features/alarm/alarm_module.dart';
import 'package:good_night/features/alarm/data/in_app_alarm_repository.dart';
import 'package:good_night/features/alarm/domain/alarm_entities.dart';

import 'fake_in_app_alarm.dart';

void main() {
  late FakeInAppAlarm alarm;
  late Directory folder;
  late NotificationsAskedMarker asked;
  late InAppAlarmRepository repository;
  final at = DateTime(2026, 12, 6, 7);

  setUp(() {
    alarm = FakeInAppAlarm();
    folder = Directory.systemTemp.createTempSync('alarm_asked');
    asked = NotificationsAskedMarker(() async => folder);
    repository = InAppAlarmRepository(
      alarm,
      AlarmModule.look,
      AlarmModule.tone,
      asked,
    );
  });

  tearDown(() => folder.deleteSync(recursive: true));

  test('asking for notifications notes that the device was asked', () async {
    expect((await asked.exists()).valueOrNull, isFalse);
    expect(
      (await repository.requestAccess()).valueOrNull,
      AlarmAccess.authorized,
    );
    expect((await asked.exists()).valueOrNull, isTrue);
  });

  test('where there is no alarm, nothing was asked', () async {
    alarm.notificationsState = AlarmNotifications.unsupported;
    expect(
      (await repository.requestAccess()).valueOrNull,
      AlarmAccess.unsupported,
    );
    expect((await asked.exists()).valueOrNull, isFalse);
  });

  test('schedules with the app look and tone', () async {
    final result = await repository.schedule(
      AlarmRequest(
        at: at,
        window: const Duration(minutes: 30),
        snooze: const Duration(minutes: 10),
        snoozeLimit: 2,
        snoozeUntil: at.add(const Duration(hours: 3)),
      ),
    );
    expect(result.isOk, isTrue);
    expect(alarm.scheduled.single, (
      at: at,
      window: const Duration(minutes: 30),
      snooze: const Duration(minutes: 10),
    ));
    expect(alarm.snoozeLimits.single, 2);
    expect(alarm.snoozeDeadlines.single, at.add(const Duration(hours: 3)));
    expect(alarm.looks.single.title, 'Good morning');
    expect(alarm.looks.single.stop, 'Stop');
    expect(alarm.looks.single.snooze, 'Snooze');
    expect(alarm.tones.single, AlarmModule.tone);
  });

  const reasons = {
    AlarmError.unsupported: AlarmFailureReason.unsupported,
    AlarmError.noAlarm: AlarmFailureReason.noAlarm,
    AlarmError.failed: AlarmFailureReason.failed,
  };
  for (final MapEntry(key: code, value: reason) in reasons.entries) {
    test('${code.name} is an AlarmFailure', () async {
      alarm.error = AlarmException(code, 'why');
      expect(
        (await repository.ringNow()).failureOrNull,
        isA<AlarmFailure>()
            .having((f) => f.reason, 'reason', reason)
            .having((f) => f.message, 'message', 'why'),
      );
    });
  }

  test('maps the notifications permission', () async {
    expect((await repository.access()).valueOrNull, AlarmAccess.notDetermined);
    expect(
      (await repository.requestAccess()).valueOrNull,
      AlarmAccess.authorized,
    );
  });

  test('watch maps the status and its errors', () async {
    final events = <Object>[];
    final subscription = repository.watch().listen(
      events.add,
      onError: events.add,
    );
    alarm
      ..emit(
        AlarmStatus(
          state: AlarmState.snoozed,
          at: at,
          rangAt: at,
          snoozes: 1,
          ringsAgainAt: at.add(const Duration(minutes: 5)),
        ),
      )
      ..emitError(const AlarmException(AlarmError.failed, 'lost'));
    await pumpEventQueue();
    await subscription.cancel();
    expect(events, [
      AlarmInfo(
        phase: AlarmPhase.snoozed,
        at: at,
        rangAt: at,
        snoozes: 1,
        ringsAgainAt: at.add(const Duration(minutes: 5)),
      ),
      isA<AlarmFailure>().having(
        (f) => f.reason,
        'reason',
        AlarmFailureReason.failed,
      ),
    ]);
  });

  test('status maps whether it may snooze and its length', () async {
    alarm.emit(
      AlarmStatus(
        state: AlarmState.alerting,
        at: at,
        rangAt: at,
        canSnooze: true,
        snooze: const Duration(minutes: 5),
      ),
    );
    expect(
      (await repository.status()).valueOrNull,
      AlarmInfo(
        phase: AlarmPhase.alerting,
        at: at,
        rangAt: at,
        canSnooze: true,
        snooze: const Duration(minutes: 5),
      ),
    );
  });

  test('snooze calls through', () async {
    expect((await repository.snooze()).isOk, isTrue);
    expect(alarm.snoozes, 1);
  });

  test('opens the settings, unsupported as an AlarmFailure', () async {
    expect((await repository.openSettings()).isOk, isTrue);
    expect(alarm.settingsOpens, 1);
    alarm.error = const AlarmException(AlarmError.unsupported);
    expect(
      (await repository.openSettings()).failureOrNull,
      isA<AlarmFailure>(),
    );
  });
}
