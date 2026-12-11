import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:good_night/core/l10n/l10n.dart';
import 'package:good_night/features/alarm/domain/alarm_settings.dart';
import 'package:good_night/features/alarm/domain/alarm_usecases.dart';
import 'package:good_night/features/night/domain/night_usecases.dart';
import 'package:good_night/features/night/domain/sleep_targets.dart';
import 'package:good_night/features/reminder/domain/reminder_settings.dart';
import 'package:good_night/features/reminder/domain/reminder_usecases.dart';
import 'package:good_night/features/reminder/presentation/bedtime_reminder_follower.dart';
import 'package:mocktail/mocktail.dart';

class _MockWatchReminder extends Mock implements WatchReminderSettings {}

class _MockWatchAlarm extends Mock implements WatchAlarmSettings {}

class _MockWatchTargets extends Mock implements WatchSleepTargets {}

class _MockRefresh extends Mock implements RefreshReminderTimeZone {}

class _MockSync extends Mock implements SyncBedtimeReminder {}

void main() {
  final binding = TestWidgetsFlutterBinding.ensureInitialized();
  late StreamController<ReminderSettings> reminder;
  late StreamController<AlarmSettings> alarm;
  late StreamController<UserTargets> targets;
  late _MockRefresh refresh;
  late _MockSync sync;
  late BedtimeReminderFollower follower;
  late List<String> calls;

  setUp(() {
    reminder = StreamController<ReminderSettings>();
    alarm = StreamController<AlarmSettings>();
    targets = StreamController<UserTargets>();
    refresh = _MockRefresh();
    sync = _MockSync();
    calls = [];
    final watchReminder = _MockWatchReminder();
    final watchAlarm = _MockWatchAlarm();
    final watchTargets = _MockWatchTargets();
    when(() => watchReminder()).thenAnswer((_) => reminder.stream);
    when(() => watchAlarm()).thenAnswer((_) => alarm.stream);
    when(() => watchTargets()).thenAnswer((_) => targets.stream);
    when(() => refresh()).thenAnswer((_) async {
      calls.add('refresh');
      return const Ok(null);
    });
    when(() => sync()).thenAnswer((_) async {
      calls.add('sync');
      return const Err(UnknownFailure('logged only'));
    });
    follower = BedtimeReminderFollower(
      watchReminder,
      watchAlarm,
      watchTargets,
      refresh,
      sync,
    )..start();
  });

  tearDown(() => follower.stop());

  test('plans again on every change of the reminder or the window', () async {
    reminder.add(const ReminderSettings());
    alarm.add(const AlarmSettings());
    await pumpEventQueue();
    expect(calls, ['sync', 'sync']);
    reminder.add(const ReminderSettings(on: false));
    alarm.add(const AlarmSettings(window: Duration(minutes: 10)));
    await pumpEventQueue();
    expect(calls, ['sync', 'sync', 'sync', 'sync']);
  });

  test('plans again when the targets change', () async {
    targets.add(defaultTargets);
    await pumpEventQueue();
    expect(calls, ['sync']);
    targets.add(const UserTargets(goalMinutes: 10 * 60, wakeTime: 5 * 60));
    await pumpEventQueue();
    expect(calls, ['sync', 'sync']);
  });

  test('plans again when a language is picked, in it', () async {
    addTearDown(() => pickedLanguage.value = null);
    pickedLanguage.value = 'en';
    await pumpEventQueue();
    expect(calls, ['sync']);
  });

  test('on resume follows the time zone, then plans again', () async {
    binding
      ..handleAppLifecycleStateChanged(AppLifecycleState.inactive)
      ..handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await pumpEventQueue();
    expect(calls, ['refresh', 'sync']);
  });

  test('stopped, it follows nothing', () async {
    await follower.stop();
    expect(reminder.hasListener, isFalse);
    expect(alarm.hasListener, isFalse);
    expect(targets.hasListener, isFalse);
    pickedLanguage.value = 'en';
    addTearDown(() => pickedLanguage.value = null);
    await pumpEventQueue();
    expect(calls, isEmpty);
  });
}
