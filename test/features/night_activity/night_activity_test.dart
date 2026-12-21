import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_live_activity/forge_live_activity.dart';
import 'package:good_night/core/l10n/l10n.dart';
import 'package:good_night/features/alarm/domain/alarm_entities.dart';
import 'package:good_night/features/night_activity/data/ios_night_lock_screen.dart';
import 'package:good_night/features/night_activity/domain/night_activity_usecases.dart';
import 'package:good_night/features/night_activity/domain/night_lock_screen.dart';
import 'package:good_night/features/night_activity/presentation/night_lock_screen_cubit.dart';
import 'package:good_night/features/tracked_night/presentation/sleep_cubit.dart';
import 'package:mocktail/mocktail.dart';

class _MockLiveActivity extends Mock implements LiveActivity {}

class _MockSleepCubit extends MockCubit<SleepState> implements SleepCubit {}

class _MockShow extends Mock implements ShowNightOnLockScreen {}

class _MockClear extends Mock implements ClearNightLockScreen {}

class _MockWatchPresses extends Mock implements WatchNightLockScreenPresses {}

final _wake = DateTime(2026, 12, 12, 7);
final _rang = DateTime(2026, 12, 12, 6, 38);

AlarmInfo _alarm(
  AlarmPhase phase, {
  Duration? window = const Duration(minutes: 30),
  DateTime? rangAt,
  int snoozes = 0,
  bool canSnooze = false,
  DateTime? ringsAgainAt,
}) => AlarmInfo(
  phase: phase,
  at: _wake,
  window: window,
  rangAt: rangAt,
  snoozes: snoozes,
  canSnooze: canSnooze,
  ringsAgainAt: ringsAgainAt,
  snooze: const Duration(minutes: 5),
);

String _time(DateTime at) =>
    '${at.hour.toString().padLeft(2, '0')}:'
    '${at.minute.toString().padLeft(2, '0')}';

String _duration(Duration duration) => '${duration.inMinutes} min';

void main() {
  setUpAll(() {
    registerFallbackValue(<String, Object?>{});
    registerFallbackValue(Duration.zero);
    registerFallbackValue(
      NightActivity(phase: NightActivityPhase.night, wakeBy: _wake),
    );
  });

  group('NightActivity.of', () {
    test('a scheduled alarm is the night, with its smart window', () {
      final activity = NightActivity.of(
        _alarm(AlarmPhase.scheduled),
        canSnooze: false,
      );
      expect(
        activity,
        NightActivity(
          phase: NightActivityPhase.night,
          wakeBy: _wake,
          smartFrom: DateTime(2026, 12, 12, 6, 30),
        ),
      );
      expect(activity!.staleAt, _wake);
    });

    test('without a window it has no smart start', () {
      final activity = NightActivity.of(
        _alarm(AlarmPhase.scheduled, window: null),
        canSnooze: false,
      );
      expect(activity!.smartFrom, isNull);
    });

    test('no alarm, or one stopped, shows nothing', () {
      expect(NightActivity.of(AlarmInfo.none, canSnooze: false), isNull);
      expect(
        NightActivity.of(_alarm(AlarmPhase.stopped), canSnooze: false),
        isNull,
      );
    });

    test('ringing offers its snooze only when it may snooze', () {
      final snoozing = NightActivity.of(
        _alarm(AlarmPhase.alerting, rangAt: _rang, canSnooze: true),
        canSnooze: true,
      );
      expect(snoozing!.phase, NightActivityPhase.ringing);
      expect(snoozing.rangAt, _rang);
      expect(snoozing.snooze, const Duration(minutes: 5));
      expect(snoozing.staleAt, isNull);
      final stopOnly = NightActivity.of(
        _alarm(AlarmPhase.alerting, rangAt: _rang),
        canSnooze: false,
      );
      expect(stopOnly!.snooze, isNull);
    });

    test('snoozed counts down to the next ring, stale from then', () {
      final again = DateTime(2026, 12, 12, 6, 48);
      final activity = NightActivity.of(
        _alarm(AlarmPhase.snoozed, rangAt: _rang, ringsAgainAt: again),
        canSnooze: false,
      );
      expect(activity!.phase, NightActivityPhase.snoozed);
      expect(activity.ringsAgainAt, again);
      expect(activity.staleAt, again);
    });
  });

  group('IosNightLockScreen', () {
    late _MockLiveActivity live;
    late IosNightLockScreen lockScreen;

    setUp(() {
      live = _MockLiveActivity();
      lockScreen = IosNightLockScreen(
        time: _time,
        duration: _duration,
        activity: live,
      );
      when(() => live.show(any(), staleAt: any(named: 'staleAt')))
          .thenAnswer((_) async => const Ok(null));
    });

    Future<(Map<String, Object?>, DateTime?)> shown(
      NightActivity activity,
    ) async {
      await lockScreen.show(activity);
      final call = verify(
        () => live.show(captureAny(), staleAt: captureAny(named: 'staleAt')),
      )..called(1);
      return (
        call.captured[0] as Map<String, Object?>,
        call.captured[1] as DateTime?,
      );
    }

    const morning = {'title': 'Good morning', 'line': 'Tap to end your night'};

    test('the night: its alarm time and smart window, stale at the alarm '
        'time', () async {
      final (content, staleAt) = await shown(
        NightActivity(
          phase: NightActivityPhase.night,
          wakeBy: _wake,
          smartFrom: DateTime(2026, 12, 12, 6, 30),
        ),
      );
      expect(content, {
        'phase': 'night',
        'title': 'Wake up by 07:00',
        'line': 'Smart from 06:30',
        'time': '07:00',
        'ringsAgainAt': null,
        'snooze': null,
        'stop': null,
        'morning': morning,
        'snoozed': 'Snoozed',
        'snoozeSeconds': null,
        'rtl': false,
      });
      expect(staleAt, _wake);
    });

    test('in the language the app runs in, Arabic laid out right to left '
        'whatever the phone\'s', () async {
      pickedLanguage.value = 'ar';
      addTearDown(() => pickedLanguage.value = null);
      final (content, _) = await shown(
        NightActivity(phase: NightActivityPhase.night, wakeBy: _wake),
      );
      expect(content['title'], 'الاستيقاظ بحلول 07:00');
      expect(content['rtl'], isTrue);
    });

    test('the night without a window has one line', () async {
      final (content, _) = await shown(
        NightActivity(phase: NightActivityPhase.night, wakeBy: _wake),
      );
      expect(content['line'], isNull);
    });

    test('snoozed: when it rings again and the countdown\'s end', () async {
      final again = DateTime(2026, 12, 12, 6, 48);
      final (content, staleAt) = await shown(
        NightActivity(
          phase: NightActivityPhase.snoozed,
          wakeBy: _wake,
          ringsAgainAt: again,
        ),
      );
      expect(content['phase'], 'snoozed');
      expect(content['title'], 'Snoozed');
      expect(content['line'], 'Rings again at 06:48');
      expect(content['ringsAgainAt'], again.millisecondsSinceEpoch);
      expect(content['snooze'], isNull);
      expect(content['stop'], isNull);
      expect(staleAt, again);
    });

    test('ringing: Good morning, when it rang, Snooze and Stop', () async {
      final (content, staleAt) = await shown(
        NightActivity(
          phase: NightActivityPhase.ringing,
          wakeBy: _wake,
          rangAt: _rang,
          snooze: const Duration(minutes: 5),
        ),
      );
      expect(content['phase'], 'ringing');
      expect(content['title'], 'Good morning');
      expect(content['line'], 'Wake up by 07:00 · rang at 06:38');
      expect(content['snooze'], 'Snooze 5 min');
      expect(content['stop'], 'Stop');
      expect(content['snoozeSeconds'], 300);
      expect(staleAt, isNull);
    });

    test('ringing at the snooze limit offers only Stop', () async {
      final (content, _) = await shown(
        NightActivity(
          phase: NightActivityPhase.ringing,
          wakeBy: _wake,
          rangAt: _rang,
        ),
      );
      expect(content['snooze'], isNull);
      expect(content['snoozeSeconds'], isNull);
      expect(content['stop'], 'Stop');
    });

    test('presses: known actions with their time, short-lived; others '
        'answered and dropped', () async {
      final handled = <String>[];
      final at = DateTime(2026, 12, 12, 6, 39);
      when(() => live.presses(maxAge: any(named: 'maxAge'))).thenAnswer(
        (_) => Stream.fromIterable([
          LiveActivityPress(
            'dismiss',
            at: at,
            onHandled: () => handled.add('dismiss'),
          ),
          LiveActivityPress(
            'snooze',
            at: at,
            onHandled: () => handled.add('snooze'),
          ),
          LiveActivityPress('stop', at: at),
        ]),
      );
      final presses = await lockScreen.presses().toList();
      expect(presses.map((p) => p.action), [
        NightActivityAction.snooze,
        NightActivityAction.stop,
      ]);
      expect(presses.first.at, at);
      expect(handled, ['dismiss']);
      presses.first.handled();
      expect(handled, ['dismiss', 'snooze']);
      verify(() => live.presses(maxAge: IosNightLockScreen.pressMaxAge))
          .called(1);
    });
  });

  group('NightLockScreenCubit', () {
    late _MockSleepCubit sleep;
    late _MockShow show;
    late _MockClear clear;
    late _MockWatchPresses watch;
    late StreamController<SleepState> states;
    late StreamController<NightActivityPress> presses;
    late DateTime now;

    SleepState asleep(AlarmInfo? alarm, {bool canSnooze = false}) => SleepState(
      startedAt: DateTime(2026, 12, 11, 23),
      alarm: alarm,
      canSnooze: canSnooze,
    );

    setUp(() {
      sleep = _MockSleepCubit();
      show = _MockShow();
      clear = _MockClear();
      watch = _MockWatchPresses();
      states = StreamController<SleepState>.broadcast();
      presses = StreamController<NightActivityPress>();
      now = DateTime(2026, 12, 12, 6, 40);
      when(() => show(any())).thenAnswer((_) async => const Ok(null));
      when(() => clear()).thenAnswer((_) async => const Ok(null));
      when(() => watch()).thenAnswer((_) => presses.stream);
      when(() => sleep.snooze()).thenAnswer((_) async {});
    });

    tearDown(() async {
      await states.close();
      await presses.close();
    });

    NightLockScreenCubit build(SleepState initial) {
      whenListen(sleep, states.stream, initialState: initial);
      return NightLockScreenCubit(sleep, show, clear, watch, now: () => now);
    }

    Future<void> settle() => Future<void>.delayed(Duration.zero);

    Future<void> emitSleep(SleepState state) async {
      when(() => sleep.state).thenReturn(state);
      states.add(state);
      await settle();
    }

    test('a night with its alarm shows it at once', () async {
      final cubit = build(asleep(_alarm(AlarmPhase.scheduled)));
      await settle();
      expect(cubit.state?.phase, NightActivityPhase.night);
      verify(() => show(cubit.state!)).called(1);
      verifyNever(() => clear());
      await cubit.close();
    });

    test(
      'a night without an alarm shows nothing and removes a leftover',
      () async {
        final cubit = build(asleep(AlarmInfo.none));
        await settle();
        expect(cubit.state, isNull);
        verify(() => clear()).called(1);
        verifyNever(() => show(any()));
        await cubit.close();
      },
    );

    test('waits while the alarm is not known', () async {
      final cubit = build(asleep(null));
      await settle();
      verifyNever(() => show(any()));
      verifyNever(() => clear());
      await cubit.close();
    });

    test('the same content is not shown again until the app comes to the '
        'front', () async {
      final night = asleep(_alarm(AlarmPhase.scheduled));
      final cubit = build(night);
      await settle();
      await emitSleep(asleep(_alarm(AlarmPhase.scheduled)));
      verify(() => show(any())).called(1);
      cubit.shown();
      await settle();
      verify(() => show(any())).called(1);
      await cubit.close();
    });

    test('follows the alarm to ringing and snoozed, and removes it when '
        'the night ends', () async {
      final cubit = build(asleep(_alarm(AlarmPhase.scheduled)));
      await settle();
      await emitSleep(
        asleep(
          _alarm(AlarmPhase.alerting, rangAt: _rang, canSnooze: true),
          canSnooze: true,
        ),
      );
      expect(cubit.state?.phase, NightActivityPhase.ringing);
      expect(cubit.state?.snooze, const Duration(minutes: 5));
      final again = DateTime(2026, 12, 12, 6, 45);
      await emitSleep(
        asleep(
          _alarm(
            AlarmPhase.snoozed,
            rangAt: _rang,
            snoozes: 1,
            ringsAgainAt: again,
          ),
        ),
      );
      expect(cubit.state?.phase, NightActivityPhase.snoozed);
      await emitSleep(
        SleepState(
          phase: SleepPhase.ended,
          alarm: _alarm(AlarmPhase.snoozed, ringsAgainAt: again),
        ),
      );
      expect(cubit.state, isNull);
      verify(() => show(any())).called(3);
      verify(() => clear()).called(1);
      await cubit.close();
    });

    group('presses', () {
      late SleepState ringing;
      late List<String> handled;

      NightActivityPress press(NightActivityAction action, DateTime at) =>
          NightActivityPress(
            action,
            at: at,
            onHandled: () => handled.add(action.name),
          );

      setUp(() {
        handled = [];
        ringing = asleep(
          _alarm(AlarmPhase.alerting, rangAt: _rang, canSnooze: true),
          canSnooze: true,
        );
      });

      test(
        'Snooze on the ringing alarm snoozes it as Sleep mode does',
        () async {
          final cubit = build(ringing);
          when(() => sleep.state).thenReturn(ringing);
          presses.add(
            press(
              NightActivityAction.snooze,
              _rang.add(const Duration(seconds: 20)),
            ),
          );
          await settle();
          verify(() => sleep.snooze()).called(1);
          expect(handled, ['snooze']);
          await cubit.close();
        },
      );

      test(
        'Stop on the ringing alarm ends the night as Hold to stop does',
        () async {
          final cubit = build(ringing);
          when(() => sleep.state).thenReturn(ringing);
          presses.add(
            press(
              NightActivityAction.stop,
              _rang.add(const Duration(seconds: 20)),
            ),
          );
          await settle();
          verify(() => sleep.stopAlarm()).called(1);
          expect(handled, ['stop']);
          await cubit.close();
        },
      );

      test(
        'a press while not ringing is dropped and the truth shown again',
        () async {
          final night = asleep(_alarm(AlarmPhase.scheduled));
          final cubit = build(night);
          when(() => sleep.state).thenReturn(night);
          await settle();
          presses.add(press(NightActivityAction.stop, now));
          await settle();
          verifyNever(() => sleep.stopAlarm());
          verify(() => show(any())).called(2);
          expect(handled, ['stop']);
          await cubit.close();
        },
      );

      test('Snooze at the snooze limit is dropped', () async {
        final atLimit = asleep(_alarm(AlarmPhase.alerting, rangAt: _rang));
        final cubit = build(atLimit);
        when(() => sleep.state).thenReturn(atLimit);
        presses.add(press(NightActivityAction.snooze, now));
        await settle();
        verifyNever(() => sleep.snooze());
        expect(handled, ['snooze']);
        await cubit.close();
      });

      test(
        'a press made on an earlier ring is not applied to the next one',
        () async {
          final cubit = build(ringing);
          await settle();
          final again = DateTime(2026, 12, 12, 6, 43);
          await emitSleep(
            asleep(
              _alarm(
                AlarmPhase.snoozed,
                rangAt: _rang,
                snoozes: 1,
                ringsAgainAt: again,
              ),
            ),
          );
          final second = asleep(
            _alarm(
              AlarmPhase.alerting,
              rangAt: _rang,
              snoozes: 1,
              canSnooze: true,
            ),
            canSnooze: true,
          );
          await emitSleep(second);
          // Pressed during the first ring, heard during the second.
          presses.add(
            press(
              NightActivityAction.stop,
              _rang.add(const Duration(minutes: 1)),
            ),
          );
          await settle();
          verifyNever(() => sleep.stopAlarm());
          // Pressed during the second ring.
          presses.add(
            press(
              NightActivityAction.stop,
              again.add(const Duration(seconds: 5)),
            ),
          );
          await settle();
          verify(() => sleep.stopAlarm()).called(1);
          expect(handled, ['stop', 'stop']);
          await cubit.close();
        },
      );

      test('a press from before the ring began is dropped', () async {
        final cubit = build(ringing);
        when(() => sleep.state).thenReturn(ringing);
        presses.add(
          press(
            NightActivityAction.snooze,
            _rang.subtract(const Duration(minutes: 1)),
          ),
        );
        await settle();
        verifyNever(() => sleep.snooze());
        await cubit.close();
      });
    });
  });
}
