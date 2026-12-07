import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_haptics/forge_haptics.dart';
import 'package:good_night/core/database/app_database.dart';
import 'package:good_night/features/haptics/data/drift_haptics_settings_repository.dart';
import 'package:good_night/features/haptics/domain/haptic_moments.dart';
import 'package:good_night/features/haptics/domain/haptics_usecases.dart';
import 'package:good_night/features/haptics/domain/loud_tick_gate.dart';
import 'package:good_night/features/haptics/presentation/haptics.dart';
import 'package:good_night/features/haptics/presentation/haptics_settings_cubit.dart';
import 'package:good_night/features/haptics/presentation/haptics_switch_follower.dart';
import 'package:mocktail/mocktail.dart';

class _MockWatch extends Mock implements WatchHapticsOn {}

class _MockSave extends Mock implements SaveHapticsOn {}

const _failure = UnknownFailure('disk');

HapticEvent _tap(int ms, double intensity, double sharpness) => HapticEvent(
  at: Duration(milliseconds: ms),
  intensity: intensity,
  sharpness: sharpness,
);

void main() {
  group('Haptics', () {
    late FakeHapticPlayer player;
    late Haptics haptics;

    setUp(() {
      player = FakeHapticPlayer();
      haptics = Haptics(player);
    });

    Future<Object> played(HapticMoment moment) async {
      player.played.clear();
      await haptics.play(moment);
      expect(player.played, hasLength(1));
      return player.played.single;
    }

    test('ticks and light taps are the system\'s own', () async {
      expect(await played(const SelectionTick()), HapticTap.selection);
      expect(await played(const LoudTick()), HapticTap.selection);
      expect(await played(const PhoneRing()), HapticTap.light);
      expect(await played(const SoundLands()), HapticTap.light);
      expect(await played(const AskSlidesUp()), HapticTap.light);
    });

    test('the hard ring is four 120 ms buzzes at 0.8, 40 ms apart', () async {
      final ring = await played(const HardRing()) as HapticPattern;
      expect(ring.length, const Duration(milliseconds: 600));
      final buzzes = [
        for (final e in ring.events)
          if (e.intensity > 0) e,
      ];
      expect(buzzes.map((e) => e.at.inMilliseconds), [0, 160, 320, 480]);
      for (final e in buzzes) {
        expect(e.intensity, closeTo(.8, 1e-9));
        expect(e.sharpness, 1);
        expect(e.duration, const Duration(milliseconds: 120));
      }
    });

    test('dawn rises softly to 0.6 over 1.7 s; Puff wakes with one soft '
        'tap', () async {
      final dawn = await played(const DawnOpens()) as HapticPattern;
      expect(dawn.length, const Duration(milliseconds: 1700));
      expect(dawn.events.first.intensity, lessThan(.01));
      expect(dawn.events.last.intensity, closeTo(.6, .01));
      expect(dawn.events.every((e) => e.sharpness == .2), isTrue);
      expect(
        await played(const PuffWakes()),
        HapticPattern([_tap(0, .45, .25)]),
      );
    });

    test('an orb lands as loud as its volume; a pinch step plays half its '
        'volume for 30 ms', () async {
      expect(
        Haptics.orbLand,
        HapticPattern([_tap(0, 1, .3), _tap(140, .45, .3), _tap(240, .2, .3)]),
      );
      expect(await played(const OrbLands(.4)), Haptics.orbLand.scaled(.4));
      expect(
        await played(const PinchStep(.8)),
        HapticPattern([
          const HapticEvent(
            at: Duration.zero,
            intensity: .4,
            sharpness: .1,
            duration: Duration(milliseconds: 30),
          ),
        ]),
      );
      final out = await played(const OrbLeaves()) as HapticPattern;
      expect(out.length, const Duration(milliseconds: 250));
      expect(
        out.events.first.intensity,
        greaterThan(out.events.last.intensity),
      );
    });

    test('each plan row taps harder, then rises to the next row', () async {
      final rows = [
        for (var row = 0; row < PlanRow.rows; row++)
          await played(PlanRow(row)) as HapticPattern,
      ];
      expect(rows.map((p) => p.events.first.intensity), [.35, .5, .7]);
      expect(rows.every((p) => p.events.first.sharpness == .9), isTrue);
      expect(rows.map((p) => p.length.inMilliseconds), [800, 800, 20]);
      expect(rows[0].events.last.intensity, closeTo(.3, .01));
      expect(rows[1].events.last.intensity, closeTo(.5, .01));
    });

    test('the summary opens on a 700 ms swell', () async {
      final opening = await played(const SummaryOpens()) as HapticPattern;
      expect(opening.length, const Duration(milliseconds: 700));
      final peak = opening.events.reduce(
        (a, b) => a.intensity >= b.intensity ? a : b,
      );
      expect(peak.at, lessThan(const Duration(milliseconds: 260)));
      expect(peak.intensity, closeTo(.5, .03));
    });

    test('a volume outside 0 to 1 or an unknown plan row throws', () {
      expect(() => haptics.play(const PinchStep(1.5)), throwsArgumentError);
      expect(() => haptics.play(const OrbLands(-.1)), throwsArgumentError);
      expect(() => haptics.play(const PlanRow(3)), throwsArgumentError);
      expect(player.played, isEmpty);
    });

    test('stop stops the player', () async {
      await haptics.stop();
      expect(player.stops, 1);
    });
  });

  group('LoudTickGate', () {
    Duration ms(int v) => Duration(milliseconds: v);

    test('ticks a crossing from below, holds 300 ms, then shows', () {
      final gate = LoudTickGate();
      expect(gate.read(40, ms(0)), LevelStep.show);
      expect(gate.read(65, ms(100)), LevelStep.tick);
      expect(gate.read(70, ms(399)), LevelStep.hold);
      expect(gate.read(62, ms(400)), LevelStep.show);
    });

    test('a crossing within 2 s of a tick is shown, not ticked', () {
      final gate = LoudTickGate();
      expect(gate.read(65, ms(0)), LevelStep.tick);
      expect(gate.read(40, ms(500)), LevelStep.show);
      expect(gate.read(68, ms(1999)), LevelStep.show);
      expect(gate.read(40, ms(2100)), LevelStep.show);
      expect(gate.read(61, ms(2200)), LevelStep.tick);
    });

    test('staying loud ticks once', () {
      final gate = LoudTickGate();
      expect(gate.read(40, ms(0)), LevelStep.show);
      expect(gate.read(60, ms(100)), LevelStep.tick);
      expect(gate.read(66, ms(3000)), LevelStep.show);
    });
  });

  group('DriftHapticsSettingsRepository', () {
    late AppDatabase db;
    late DriftHapticsSettingsRepository repository;

    setUp(() {
      db = AppDatabase(NativeDatabase.memory());
      repository = DriftHapticsSettingsRepository(db);
    });

    tearDown(() => db.close());

    test('on until switched off, each change, and unreadable as on', () async {
      final seen = <bool>[];
      final subscription = repository.watch().listen(seen.add);
      await pumpEventQueue();
      expect((await repository.save(false)).isOk, isTrue);
      await pumpEventQueue();
      await repository.save(true);
      await pumpEventQueue();
      await repository.save(false);
      await pumpEventQueue();
      await db
          .into(db.settings)
          .insertOnConflictUpdate(
            SettingsCompanion.insert(
              key: DriftHapticsSettingsRepository.key,
              value: 'not json',
            ),
          );
      await pumpEventQueue();
      await subscription.cancel();
      expect(seen, [true, false, true, false, true]);
    });
  });

  group('HapticsSwitchFollower', () {
    test('the switch gates playback', () async {
      final switches = StreamController<bool>();
      final watch = _MockWatch();
      when(() => watch()).thenAnswer((_) => switches.stream);
      final player = FakeHapticPlayer();
      final haptics = Haptics(player);
      final follower = HapticsSwitchFollower(watch, player);
      unawaited(follower.start());
      switches.add(false);
      await pumpEventQueue();
      await haptics.play(const HardRing());
      await haptics.play(const SelectionTick());
      expect(player.played, isEmpty);
      switches.add(true);
      await pumpEventQueue();
      await haptics.play(const SelectionTick());
      expect(player.played, [HapticTap.selection]);
      await follower.stop();
      await switches.close();
    });
  });

  group('HapticsSwitchFollower start', () {
    test('completes once the player follows the switch read', () async {
      final watch = _MockWatch();
      when(() => watch()).thenAnswer((_) => Stream.value(false));
      final player = FakeHapticPlayer();
      final follower = HapticsSwitchFollower(watch, player);
      await follower.start();
      expect(player.enabled, isFalse);
      await follower.stop();
    });

    test('a switch that cannot be read counts as on', () async {
      final watch = _MockWatch();
      when(() => watch()).thenAnswer((_) => Stream.error(StateError('db')));
      final player = FakeHapticPlayer()..enabled = false;
      final follower = HapticsSwitchFollower(watch, player);
      await follower.start();
      expect(player.enabled, isTrue);
      await follower.stop();
    });
  });

  group('HapticsSettingsCubit', () {
    late _MockWatch watch;
    late _MockSave save;
    late StreamController<bool> switches;

    setUp(() {
      watch = _MockWatch();
      save = _MockSave();
      switches = StreamController<bool>.broadcast();
      when(() => watch()).thenAnswer((_) => switches.stream);
      when(() => save(any())).thenAnswer((_) async => const Ok(null));
    });

    tearDown(() => switches.close());

    blocTest<HapticsSettingsCubit, HapticsSettingsState>(
      'shows the switch and saves a flip at once',
      build: () => HapticsSettingsCubit(watch, save),
      act: (cubit) async {
        cubit.start();
        switches.add(true);
        await pumpEventQueue();
        await cubit.setOn(false);
        await cubit.setOn(false);
      },
      expect: () => const [
        HapticsSettingsState(on: true),
        HapticsSettingsState(on: false),
      ],
      verify: (_) => verify(() => save(false)).called(1),
    );

    blocTest<HapticsSettingsCubit, HapticsSettingsState>(
      'a switch that cannot be read shows as on',
      build: () => HapticsSettingsCubit(watch, save),
      act: (cubit) async {
        cubit.start();
        switches.addError(StateError('db'));
        await pumpEventQueue();
      },
      expect: () => const [HapticsSettingsState(on: true)],
    );

    blocTest<HapticsSettingsCubit, HapticsSettingsState>(
      'a flip before the switch is read does nothing',
      build: () => HapticsSettingsCubit(watch, save),
      act: (cubit) => cubit.setOn(false),
      expect: () => const <HapticsSettingsState>[],
      verify: (_) => verifyNever(() => save(any())),
    );

    blocTest<HapticsSettingsCubit, HapticsSettingsState>(
      'a save that fails is taken back',
      build: () => HapticsSettingsCubit(watch, save),
      setUp: () =>
          when(() => save(any())).thenAnswer((_) async => const Err(_failure)),
      act: (cubit) async {
        cubit.start();
        switches.add(true);
        await pumpEventQueue();
        await cubit.setOn(false);
      },
      skip: 2,
      expect: () => const [HapticsSettingsState(on: true, failure: _failure)],
    );
  });
}
