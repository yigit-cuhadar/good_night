import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:good_night/features/analytics/domain/analytics.dart';
import 'package:good_night/features/capture/domain/capture_entities.dart';
import 'package:good_night/features/capture/domain/capture_usecases.dart';
import 'package:good_night/features/haptics/domain/haptic_moments.dart';
import 'package:good_night/features/haptics/presentation/haptics.dart';
import 'package:good_night/features/music_bed/presentation/music_bed_cubit.dart';
import 'package:good_night/features/onboarding/presentation/listening_step_cubit.dart';
import 'package:good_night/features/sounds/domain/sound_event.dart';
import 'package:good_night/features/sun/domain/sun_usecases.dart';
import 'package:mocktail/mocktail.dart';

class _MockAllow extends Mock implements AllowMicrophone {}

class _MockAccess extends Mock implements GetMicrophoneAccess {}

class _MockBlocked extends Mock implements MicrophoneBlocked {}

class _MockListen extends Mock implements ListenToRoom {}

class _MockOpenSettings extends Mock implements OpenAppSettings {}

class _MockHaptics extends Mock implements Haptics {}

class _MockBed extends Mock implements MusicBedCubit {}

void main() {
  final binding = TestWidgetsFlutterBinding.ensureInitialized();
  late _MockAllow allow;
  late _MockAccess access;
  late _MockBlocked blocked;
  late _MockListen listen;
  late _MockOpenSettings openSettings;
  late _MockHaptics haptics;
  late _MockBed bed;
  late List<String> calls;
  late StreamController<RoomMoment> room;
  late DateTime now;
  late ListeningStepCubit cubit;

  /// Each listening's stream; its cancel takes a turn of the event loop and
  /// notes when it starts and when it completes.
  StreamController<RoomMoment> nextRoom() =>
      room = StreamController<RoomMoment>(
        onCancel: () async {
          calls.add('cancel');
          await Future<void>.delayed(Duration.zero);
          calls.add('cancelled');
        },
      );

  setUpAll(() {
    registerFallbackValue(const NoParams());
    registerFallbackValue(const LoudTick());
  });

  setUp(() {
    allow = _MockAllow();
    access = _MockAccess();
    blocked = _MockBlocked();
    listen = _MockListen();
    openSettings = _MockOpenSettings();
    haptics = _MockHaptics();
    bed = _MockBed();
    calls = [];
    now = DateTime(2026, 12, 7, 21);
    nextRoom();
    when(() => allow(PermissionWhere.onboarding))
        .thenAnswer((_) async => const Ok(true));
    when(() => access()).thenAnswer((_) async => const Ok(true));
    when(() => blocked()).thenAnswer((_) async => const Ok(false));
    when(() => openSettings()).thenAnswer((_) async => const Ok(null));
    when(() => listen()).thenAnswer((_) {
      calls.add('listen');
      return room.stream;
    });
    when(() => haptics.play(any())).thenAnswer((_) async {});
    when(() => bed.fadeOut()).thenAnswer((_) async {
      calls.add('fadeOut');
      await Future<void>.delayed(Duration.zero);
      calls.add('fadedOut');
    });
    when(() => bed.fadeIn()).thenAnswer((_) async => calls.add('fadeIn'));
    cubit = ListeningStepCubit(
      allow,
      access,
      blocked,
      listen,
      openSettings,
      haptics,
      bed: bed,
      now: () => now,
    );
  });

  tearDown(() async {
    if (!cubit.isClosed) await cubit.close();
    binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
  });

  /// The room is [db] dB [ms] milliseconds after listening started, with
  /// [kinds] named.
  Future<void> hear(
    double db, {
    required int ms,
    Set<SoundKind> kinds = const {},
    DateTime? from,
  }) async {
    now = (from ?? _start).add(Duration(milliseconds: ms));
    room.add(RoomMoment(level: db, kinds: kinds));
    await pumpEventQueue();
  }

  Future<void> listening() async {
    now = _start;
    await cubit.allow();
    expect(cubit.state.phase, ListeningPhase.listening);
  }

  group('on entry', () {
    test('already refused for good opens on the refusal', () async {
      when(() => blocked()).thenAnswer((_) async => const Ok(true));
      await cubit.load();
      expect(
        cubit.state,
        const ListeningStepState(phase: ListeningPhase.refused),
      );
      verifyNever(() => allow(PermissionWhere.onboarding));
      verifyNever(() => openSettings());
    });

    test('not asked yet, or the system still asks, keeps the ask', () async {
      await cubit.load();
      expect(cubit.state, const ListeningStepState());
    });

    test('an unreadable state keeps the ask', () async {
      when(() => blocked())
          .thenAnswer((_) async => const Err(UnknownFailure('x')));
      await cubit.load();
      expect(cubit.state, const ListeningStepState());
    });

    test(
      'refused on entry, allowed in Settings meanwhile, listens on return',
      () async {
        when(() => blocked()).thenAnswer((_) async => const Ok(true));
        await cubit.load();
        binding
          ..handleAppLifecycleStateChanged(AppLifecycleState.inactive)
          ..handleAppLifecycleStateChanged(AppLifecycleState.hidden);
        await pumpEventQueue();
        binding
          ..handleAppLifecycleStateChanged(AppLifecycleState.inactive)
          ..handleAppLifecycleStateChanged(AppLifecycleState.resumed);
        await pumpEventQueue();
        expect(cubit.state.phase, ListeningPhase.listening);
      },
    );
  });

  group('the music bed', () {
    test('has faded out before the microphone opens', () async {
      await listening();
      expect(calls, ['fadeOut', 'fadedOut', 'listen']);
    });

    test('comes back once the microphone is closed, when done', () async {
      await listening();
      await hear(34, ms: 300);
      await cubit.done();
      expect(calls, [
        'fadeOut',
        'fadedOut',
        'listen',
        'cancel',
        'cancelled',
        'fadeIn',
      ]);
    });

    test('is left alone when the microphone is refused', () async {
      when(() => allow(PermissionWhere.onboarding))
          .thenAnswer((_) async => const Ok(false));
      await cubit.allow();
      expect(cubit.state.phase, ListeningPhase.refused);
      verifyNever(() => bed.fadeOut());
      verifyNever(() => listen());
      await cubit.close();
      verifyNever(() => bed.fadeIn());
    });

    test('is optional: without one, listening goes on', () async {
      cubit = ListeningStepCubit(
        allow,
        access,
        blocked,
        listen,
        openSettings,
        haptics,
        now: () => now,
      );
      await listening();
      await hear(44, ms: 300);
      expect(cubit.state.level, 44);
    });
  });

  group('the readout', () {
    test('shows the level in whole dB and the resting level so far', () async {
      await listening();
      await hear(41.6, ms: 300);
      expect(
        cubit.state,
        const ListeningStepState(
          phase: ListeningPhase.listening,
          level: 42,
          rest: 42,
        ),
      );
      await hear(36, ms: 600);
      expect(cubit.state.level, 36);
      expect(cubit.state.rest, 36);
      await hear(50, ms: 900);
      expect(cubit.state.level, 50);
      expect(cubit.state.rest, 36);
    });

    test('the resting level is the lowest tenth of the readings', () async {
      await listening();
      // 34 dB is the lowest tenth of these ten readings.
      for (final (i, db) in [36, 34, 50, 38, 70, 40, 35, 37, 39, 41].indexed) {
        await hear(db.toDouble(), ms: 2500 * i);
      }
      expect(cubit.state.rest, 34);
    });

    test('done keeps the last level and the resting level', () async {
      await listening();
      await hear(36, ms: 0);
      await hear(34, ms: 400);
      await hear(40, ms: 800);
      await cubit.done();
      expect(
        cubit.state,
        const ListeningStepState(
          phase: ListeningPhase.done,
          level: 40,
          rest: 34,
        ),
      );
    });

    test('done waits for a first reading', () async {
      await listening();
      await cubit.done();
      expect(cubit.state.phase, ListeningPhase.listening);
      verifyNever(() => bed.fadeIn());
    });
  });

  group('the kinds heard (L5 A)', () {
    test('noise lights at 15 dB over the resting level, as nights note '
        'sounds', () async {
      await listening();
      await hear(34, ms: 0);
      await hear(48, ms: 300);
      expect(cubit.state.heard, isEmpty);
      await hear(49, ms: 600);
      expect(cubit.state.heard, {SoundKind.noise});
    });

    test('a kind stays lit for 2 s after it was last heard', () async {
      await listening();
      await hear(34, ms: 0);
      await hear(55, ms: 300);
      await hear(35, ms: 2200);
      expect(cubit.state.heard, {SoundKind.noise});
      await hear(35, ms: 2300);
      expect(cubit.state.heard, isEmpty);
    });

    test('without kinds named, as on Android, only noise lights', () async {
      await listening();
      await hear(30, ms: 0);
      for (var ms = 300; ms < 3000; ms += 300) {
        await hear(80, ms: ms);
        expect(cubit.state.heard, {SoundKind.noise});
      }
    });

    test(
      'a kind named lights, and goes dark 2 s after it was last named',
      () async {
        await listening();
        await hear(34, ms: 0);
        await hear(36, ms: 300, kinds: {SoundKind.cough, SoundKind.speech});
        expect(cubit.state.heard, {SoundKind.cough, SoundKind.speech});
        await hear(36, ms: 600, kinds: {SoundKind.speech});
        await hear(35, ms: 2200);
        expect(cubit.state.heard, {SoundKind.cough, SoundKind.speech});
        await hear(35, ms: 2300);
        expect(cubit.state.heard, {SoundKind.speech});
        await hear(35, ms: 2600);
        expect(cubit.state.heard, isEmpty);
      },
    );

    test('a kind named lights beside noise', () async {
      await listening();
      await hear(34, ms: 0);
      await hear(55, ms: 300, kinds: {SoundKind.snoring});
      expect(cubit.state.heard, {SoundKind.snoring, SoundKind.noise});
    });

    test('a kind named while the readout holds still lights', () async {
      await listening();
      await hear(44, ms: 0);
      await hear(64, ms: 400);
      await hear(64, ms: 650, kinds: {SoundKind.snoring});
      expect(cubit.state.level, 64);
      expect(cubit.state.heard, contains(SoundKind.snoring));
      await hear(44, ms: 2600);
      expect(cubit.state.heard, {SoundKind.snoring});
      await hear(44, ms: 2700);
      expect(cubit.state.heard, isEmpty);
    });

    test('done lights nothing', () async {
      await listening();
      await hear(34, ms: 0);
      await hear(55, ms: 300);
      await cubit.done();
      expect(cubit.state.heard, isEmpty);
    });
  });

  group('the soft tick (H4′ A)', () {
    test('plays when the level crosses 60 dB', () async {
      await listening();
      await hear(44, ms: 0);
      verifyNever(() => haptics.play(any()));
      await hear(64, ms: 400);
      verify(() => haptics.play(const LoudTick())).called(1);
    });

    test('holds the readout for 300 ms after a tick', () async {
      await listening();
      await hear(44, ms: 0);
      await hear(64, ms: 400);
      expect(cubit.state.level, 64);
      await hear(74, ms: 650);
      expect(cubit.state.level, 64);
      await hear(74, ms: 700);
      expect(cubit.state.level, 74);
    });

    test('plays at most every 2 s', () async {
      await listening();
      await hear(44, ms: 0);
      await hear(64, ms: 400);
      await hear(44, ms: 1000);
      // Crossing again 1.6 s after the tick: no tick.
      await hear(64, ms: 2000);
      await hear(44, ms: 2300);
      // 2.2 s after it: a tick.
      await hear(64, ms: 2600);
      verify(() => haptics.play(const LoudTick())).called(2);
    });
  });

  group('refused', () {
    test('the ask refused shows the refusal, without a level', () async {
      when(() => allow(PermissionWhere.onboarding))
          .thenAnswer((_) async => const Ok(false));
      await cubit.allow();
      expect(
        cubit.state,
        const ListeningStepState(phase: ListeningPhase.refused),
      );
    });

    test('listening ended by microphoneDenied is a refusal', () async {
      await listening();
      room.addError(
        const CaptureFailure(CaptureFailureReason.microphoneDenied),
      );
      await pumpEventQueue();
      expect(cubit.state.phase, ListeningPhase.refused);
      expect(cubit.state.failure, isNull);
      expect(calls.last, 'fadeIn');
    });

    test('Open Settings opens the system settings', () async {
      await cubit.openSettings();
      verify(() => openSettings()).called(1);
    });

    test('allowed in Settings meanwhile, listens on return', () async {
      when(() => allow(PermissionWhere.onboarding))
          .thenAnswer((_) async => const Ok(false));
      await cubit.allow();
      binding
        ..handleAppLifecycleStateChanged(AppLifecycleState.inactive)
        ..handleAppLifecycleStateChanged(AppLifecycleState.hidden);
      await pumpEventQueue();
      binding
        ..handleAppLifecycleStateChanged(AppLifecycleState.inactive)
        ..handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await pumpEventQueue();
      expect(cubit.state.phase, ListeningPhase.listening);
      expect(calls, ['fadeOut', 'fadedOut', 'listen']);
    });
  });

  group('failures', () {
    test('alreadyRunning fails the demo and brings the bed back', () async {
      await listening();
      const failure = CaptureFailure(CaptureFailureReason.alreadyRunning);
      room.addError(failure);
      await pumpEventQueue();
      expect(
        cubit.state,
        const ListeningStepState(
          phase: ListeningPhase.failed,
          failure: failure,
        ),
      );
      expect(calls.last, 'fadeIn');
    });

    test('a failed ask fails the demo; Try again asks again', () async {
      const failure = UnknownFailure('plugin');
      when(() => allow(PermissionWhere.onboarding))
          .thenAnswer((_) async => const Err(failure));
      await cubit.allow();
      expect(
        cubit.state,
        const ListeningStepState(
          phase: ListeningPhase.failed,
          failure: failure,
        ),
      );
      verifyNever(() => listen());
      when(() => allow(PermissionWhere.onboarding))
          .thenAnswer((_) async => const Ok(true));
      await cubit.allow();
      expect(cubit.state.phase, ListeningPhase.listening);
    });
  });

  group('the microphone closes', () {
    test('when the cubit closes, before the bed comes back', () async {
      await listening();
      await cubit.close();
      expect(calls.sublist(3), ['cancel', 'cancelled', 'fadeIn']);
      expect(room.hasListener, isFalse);
    });

    test('when closed while the bed fades out, without opening', () async {
      now = _start;
      final asked = cubit.allow();
      await Future<void>.delayed(Duration.zero);
      await cubit.close();
      await asked;
      verifyNever(() => listen());
      verify(() => bed.fadeIn()).called(1);
    });

    test('in the background, and opens again on return', () async {
      await listening();
      binding
        ..handleAppLifecycleStateChanged(AppLifecycleState.inactive)
        ..handleAppLifecycleStateChanged(AppLifecycleState.hidden);
      await pumpEventQueue();
      expect(calls.sublist(3), ['cancel', 'cancelled']);
      expect(room.hasListener, isFalse);
      nextRoom();
      binding
        ..handleAppLifecycleStateChanged(AppLifecycleState.inactive)
        ..handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await pumpEventQueue();
      expect(calls.last, 'listen');
      expect(room.hasListener, isTrue);
      verifyNever(() => bed.fadeIn());
    });
  });
}

final _start = DateTime(2026, 12, 7, 21, 5);
