import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:good_night/features/night/domain/night.dart';
import 'package:good_night/features/night/domain/night_usecases.dart';
import 'package:good_night/features/sounds/domain/sound_event.dart';
import 'package:good_night/features/sounds/domain/sound_groups.dart';
import 'package:good_night/features/sounds/domain/sound_usecases.dart';
import 'package:good_night/features/sounds/presentation/clip_sheet_cubit.dart';
import 'package:good_night/features/sounds/presentation/night_sounds_cubit.dart';
import 'package:good_night/features/sounds/presentation/sound_questions_cubit.dart';
import 'package:good_night/features/sounds/presentation/sound_settings_cubit.dart';
import 'package:good_night/features/sounds/presentation/sounds_card.dart';
import 'package:good_night/features/sounds/presentation/sounds_card_cubit.dart';
import 'package:mocktail/mocktail.dart';

import '../night/night_fixtures.dart';
import '../tracked_night/night_logs.dart';
import 'sound_fixtures.dart';

class _MockGetNight extends Mock implements GetNight {}

class _MockWatchSounds extends Mock implements WatchNightSounds {}

class _MockGetSettings extends Mock implements GetSoundSettings {}

class _MockSaveSettings extends Mock implements SaveSoundSettings {}

class _MockDelete extends Mock implements DeleteClip {}

class _MockUndo extends Mock implements UndoDeleteClip {}

class _MockFinish extends Mock implements FinishDeleteClip {}

class _MockLoad extends Mock implements LoadClip {}

class _MockPlay extends Mock implements PlayClip {}

class _MockPause extends Mock implements PauseClip {}

class _MockResume extends Mock implements ResumeClip {}

class _MockStop extends Mock implements StopClip {}

class _MockWatchPlayback extends Mock implements WatchClipPlayback {}

class _MockWatchQuestions extends Mock implements WatchSoundQuestions {}

class _MockLabel extends Mock implements LabelSound {}

class _MockClipFile extends Mock implements GetClipFile {}

void main() {
  const failure = UnknownFailure('x');

  setUpAll(() {
    registerFallbackValue(sound('e000'));
    registerFallbackValue(<SoundEvent>[]);
    registerFallbackValue(DateTime.utc(2026));
    registerFallbackValue(const SoundSettings());
    registerFallbackValue((event: sound('e000'), bars: 1));
    registerFallbackValue((event: sound('e000'), label: SoundKind.noise));
  });

  group('NightSoundsCubit', () {
    late _MockGetNight getNight;
    late _MockWatchSounds watch;
    late _MockGetSettings settings;
    late _MockDelete delete;
    late _MockUndo undo;
    late _MockFinish finish;
    late StreamController<List<SoundEvent>> events;
    final night = phoneNight();
    final snore = sound('e000', minute: 30);
    final cough = sound('e001', kind: SoundKind.cough, minute: 60);
    final gone = sound('e002', minute: 90, clip: null, clipDeleted: true);
    final unrecorded = sound('e003', kind: SoundKind.noise, clip: null);
    final quiet = sound('e004', kind: SoundKind.noise, minute: 120, peak: -60);
    SoundGroup row(SoundEvent e) => SoundGroup([e]);

    setUp(() {
      getNight = _MockGetNight();
      watch = _MockWatchSounds();
      settings = _MockGetSettings();
      delete = _MockDelete();
      undo = _MockUndo();
      finish = _MockFinish();
      events = StreamController();
      when(() => getNight(any())).thenAnswer((_) async => Ok(night));
      when(() => watch(any())).thenAnswer((_) => events.stream);
      when(() => settings()).thenAnswer((_) async => const Ok(SoundSettings()));
      when(() => delete(any())).thenAnswer((_) async => const Ok(null));
      when(() => undo(any())).thenAnswer((_) async => const Ok(null));
      when(() => finish(any())).thenAnswer((_) async => const Ok(null));
    });

    // Not awaited: a stream nobody listened to never reports done.
    tearDown(() => unawaited(events.close()));

    NightSoundsCubit build() => NightSoundsCubit(
      soundDay,
      getNight,
      watch,
      settings,
      delete,
      undo,
      finish,
    );

    test('lists every sound and counts none more while no clip is '
        'deleted', () async {
      final cubit = build();
      await cubit.start();
      events.add([snore, cough, unrecorded, quiet]);
      await pumpEventQueue();
      final state = cubit.state;
      expect(state.status, NightSoundsStatus.ready);
      expect(state.night, night);
      expect(state.clipDeleted, isFalse);
      // Quiet noise is no row.
      expect(state.listed, [row(snore), row(cough), row(unrecorded)]);
      expect(state.clips, [snore, cough]);
      expect(state.playableClips, 2);
      expect(state.moreSounds, 0);
      expect(state.clipsOff, isFalse);

      // Quiet noise's clip, deleted after the morning pass, is in no row.
      events.add([snore, quiet.copyWith(clipDeleted: true)]);
      await pumpEventQueue();
      expect(cubit.state.clipDeleted, isFalse);
      expect(cubit.state.listed, [row(snore)]);
      expect(cubit.state.moreSounds, 0);
      events.add([snore, cough, unrecorded, quiet]);
      await pumpEventQueue();

      cubit.filter(SoundKind.cough);
      expect(cubit.state.listed, [row(cough)]);
      expect(cubit.state.clips, [cough]);
      cubit.filter(null);
      expect(cubit.state.listed, hasLength(3));
      await cubit.close();
    });

    test('once a clip is deleted, lists the clips left and counts every '
        'other sound', () async {
      final cubit = build();
      await cubit.start();
      events.add([snore, cough, gone, unrecorded]);
      await pumpEventQueue();
      var state = cubit.state;
      expect(state.clipDeleted, isTrue);
      expect(state.listed, [row(snore), row(cough)]);
      expect(state.clips, [snore, cough]);
      expect(state.playableClips, 2);
      expect(state.moreSounds, 2);

      // A clip in its Undo is not listed or counted as a clip.
      events.add([snore, cough.copyWith(clipDeleted: true), unrecorded]);
      await pumpEventQueue();
      state = cubit.state;
      expect(state.listed, [row(snore)]);
      expect(state.playableClips, 1);
      expect(state.moreSounds, 2);

      cubit.filter(SoundKind.noise);
      expect(cubit.state.listed, isEmpty);
      expect(cubit.state.moreSounds, 2);
      await cubit.close();
    });

    blocTest<NightSoundsCubit, NightSoundsState>(
      'a kind chip with no row is empty, the kind heard or not',
      build: build,
      act: (cubit) async {
        await cubit.start();
        events.add([snore, cough.copyWith(clipDeleted: true)]);
        await pumpEventQueue();
        cubit
          ..filter(SoundKind.speech)
          ..filter(SoundKind.cough)
          ..filter(SoundKind.snoring);
      },
      skip: 2,
      expect: () => [
        isA<NightSoundsState>()
            .having((s) => s.emptyFilter, 'emptyFilter', SoundKind.speech)
            .having((s) => s.filterHeard, 'filterHeard', isFalse),
        // Its only row lost its clip.
        isA<NightSoundsState>()
            .having((s) => s.emptyFilter, 'emptyFilter', SoundKind.cough)
            .having((s) => s.filterHeard, 'filterHeard', isTrue),
        isA<NightSoundsState>()
            .having((s) => s.listed, 'listed', [row(snore)])
            .having((s) => s.emptyFilter, 'emptyFilter', isNull),
      ],
    );

    test('All is never an empty kind', () async {
      final cubit = build();
      await cubit.start();
      events.add([]);
      await pumpEventQueue();
      expect(cubit.state.listed, isEmpty);
      expect(cubit.state.emptyFilter, isNull);
      await cubit.close();
    });

    test('close sounds of a kind are one row, playing its best clip', () async {
      final first = sound('e000', minute: 30, confidence: .7);
      final best = sound('e001', minute: 31, confidence: .9);
      final last = sound('e002', minute: 32, confidence: .8);
      final cubit = build();
      await cubit.start();
      events.add([first, best, last, cough]);
      await pumpEventQueue();
      expect(cubit.state.groups, [
        SoundGroup([first, best, last]),
        row(cough),
      ]);
      expect(cubit.state.clips, [best, cough]);
      expect(cubit.state.playableClips, 2);
      await cubit.close();
    });

    test('clips are off when none of the night has a recording', () async {
      when(() => settings())
          .thenAnswer((_) async => const Ok(SoundSettings(saveClips: false)));
      final cubit = build();
      await cubit.start();
      events.add([unrecorded]);
      await pumpEventQueue();
      expect(cubit.state.clipsOff, isTrue);
      events.add([snore, unrecorded]);
      await pumpEventQueue();
      expect(cubit.state.clipsOff, isFalse);
      await cubit.close();
    });

    test('a night that is gone is missing', () async {
      when(() => getNight(any()))
          .thenAnswer((_) async => const Err(NotFoundFailure()));
      final cubit = build();
      await cubit.start();
      expect(cubit.state.status, NightSoundsStatus.missing);
      verifyNever(() => watch(any()));
      await cubit.close();
    });

    test('a night that cannot be read failed', () async {
      when(() => getNight(any())).thenAnswer((_) async => const Err(failure));
      final cubit = build();
      await cubit.start();
      expect(cubit.state.status, NightSoundsStatus.failed);
      verifyNever(() => watch(any()));
      await cubit.close();
    });

    test('deletes, undoes and finishes the clips of a row through the use '
        'cases', () async {
      final group = SoundGroup([snore, gone, sound('e005', minute: 31)]);
      final clips = [snore, sound('e005', minute: 31)];
      final cubit = build();
      expect(await cubit.delete(group), isTrue);
      await cubit.undo(group);
      await cubit.finish(group);
      verifyInOrder([
        () => delete(clips),
        () => undo(clips),
        () => finish(clips),
      ]);
      await cubit.close();
    });

    blocTest<NightSoundsCubit, NightSoundsState>(
      'a delete that fails says so',
      build: build,
      setUp: () =>
          when(() => delete(any())).thenAnswer((_) async => const Err(failure)),
      act: (cubit) async => expect(await cubit.delete(row(snore)), isFalse),
      expect: () => [const NightSoundsState(failure: failure)],
    );
  });

  group('SoundsCardCubit', () {
    late _MockWatchSounds watch;
    late StreamController<List<SoundEvent>> events;

    setUp(() {
      watch = _MockWatchSounds();
      events = StreamController();
      when(() => watch(any())).thenAnswer((_) => events.stream);
    });

    tearDown(() => unawaited(events.close()));

    blocTest<SoundsCardCubit, List<SoundEvent>?>(
      "follows the night's events",
      build: () => SoundsCardCubit(soundDay, watch),
      act: (cubit) async {
        cubit.start();
        events.add([sound('e000')]);
        await pumpEventQueue();
        events.add(const []);
      },
      expect: () => [
        [sound('e000')],
        <SoundEvent>[],
      ],
      verify: (_) => verify(() => watch(soundDay)).called(1),
    );

    blocTest<SoundsCardCubit, List<SoundEvent>?>(
      'events that cannot be read are none',
      build: () => SoundsCardCubit(soundDay, watch),
      act: (cubit) async {
        cubit.start();
        events.addError(failure);
      },
      expect: () => [<SoundEvent>[]],
    );
  });

  group('SoundQuestionsCubit', () {
    late _MockWatchQuestions watch;
    late _MockLabel label;
    late _MockClipFile clipFile;
    late _MockPlay play;
    late _MockStop stop;
    late _MockWatchPlayback playback;
    late StreamController<List<SoundEvent>> open;
    late StreamController<ClipPlayback> playing;
    var asked = <SoundEvent>[];
    void ask(List<SoundEvent> events) => open.add(asked = events);
    final snore = sound('e000', confidence: .62);
    final cough = sound(
      'e001',
      kind: SoundKind.cough,
      minute: 90,
      confidence: .7,
    );

    setUp(() {
      watch = _MockWatchQuestions();
      label = _MockLabel();
      clipFile = _MockClipFile();
      play = _MockPlay();
      stop = _MockStop();
      playback = _MockWatchPlayback();
      open = StreamController();
      playing = StreamController();
      when(() => watch(any())).thenAnswer((_) => open.stream);
      when(() => playback()).thenAnswer((_) => playing.stream);
      when(() => stop()).thenAnswer((_) async => const Ok(null));
      // Saved: the sound leaves the questions, as the database does.
      when(() => label(any())).thenAnswer((call) async {
        final answered =
            (call.positionalArguments.single
                    as ({SoundEvent event, SoundKind label}))
                .event;
        ask([
          for (final e in asked)
            if (e.id != answered.id) e,
        ]);
        return const Ok(null);
      });
    });

    tearDown(() {
      unawaited(open.close());
      unawaited(playing.close());
    });

    SoundQuestionsCubit build() => SoundQuestionsCubit(
      soundDay,
      watch,
      label,
      clipFile,
      play,
      stop,
      playback,
    );

    SoundQuestionsState rows(List<SoundQuestion> questions) =>
        SoundQuestionsState(questions: questions);

    test('No offers the other kinds, then something else', () {
      expect(SoundQuestion(snore).otherKinds, [
        SoundKind.cough,
        SoundKind.speech,
        SoundKind.noise,
      ]);
      expect(SoundQuestion(cough).otherKinds, [
        SoundKind.snoring,
        SoundKind.speech,
        SoundKind.noise,
      ]);
    });

    blocTest<SoundQuestionsCubit, SoundQuestionsState>(
      'Yes labels the sound its kind and thanks in its row',
      build: build,
      act: (cubit) async {
        cubit.start();
        ask([snore, cough]);
        await pumpEventQueue();
        await cubit.yes(SoundQuestion(snore));
        await pumpEventQueue();
      },
      expect: () => [
        rows([SoundQuestion(snore), SoundQuestion(cough)]),
        rows([
          SoundQuestion(snore, SoundQuestionStep.thanked),
          SoundQuestion(cough),
        ]),
      ],
      verify: (_) {
        verify(() => watch(soundDay)).called(1);
        verify(() => label((event: snore, label: SoundKind.snoring))).called(1);
      },
    );

    blocTest<SoundQuestionsCubit, SoundQuestionsState>(
      'No asks what it was, and the pick is the label',
      build: build,
      act: (cubit) async {
        cubit.start();
        ask([snore]);
        await pumpEventQueue();
        cubit.no(SoundQuestion(snore));
        await cubit.wasIt(
          SoundQuestion(snore, SoundQuestionStep.whatWasIt),
          SoundKind.noise,
        );
      },
      expect: () => [
        rows([SoundQuestion(snore)]),
        rows([SoundQuestion(snore, SoundQuestionStep.whatWasIt)]),
        rows([SoundQuestion(snore, SoundQuestionStep.thanked)]),
      ],
      verify: (_) =>
          verify(() => label((event: snore, label: SoundKind.noise))).called(1),
    );

    test('all answered: the card thanks, then goes', () {
      fakeAsync((async) {
        final cubit = build()..start();
        ask([snore]);
        async.flushMicrotasks();
        unawaited(cubit.yes(SoundQuestion(snore)));
        async.flushMicrotasks();
        expect(cubit.state.questions, [
          SoundQuestion(snore, SoundQuestionStep.thanked),
        ]);
        async.elapse(SoundQuestionsCubit.thanksFor);
        expect(cubit.state.questions, isEmpty);
        unawaited(cubit.close());
        async.flushMicrotasks();
      });
    });

    blocTest<SoundQuestionsCubit, SoundQuestionsState>(
      'an answer not saved leaves its row asking and says so',
      setUp: () =>
          when(() => label(any())).thenAnswer((_) async => const Err(failure)),
      build: build,
      act: (cubit) async {
        cubit.start();
        ask([snore]);
        await pumpEventQueue();
        cubit.no(SoundQuestion(snore));
        await cubit.wasIt(
          SoundQuestion(snore, SoundQuestionStep.whatWasIt),
          SoundKind.cough,
        );
      },
      skip: 2,
      expect: () => [
        rows([SoundQuestion(snore, SoundQuestionStep.thanked)]),
        rows([SoundQuestion(snore, SoundQuestionStep.whatWasIt)]),
        SoundQuestionsState(
          questions: [SoundQuestion(snore, SoundQuestionStep.whatWasIt)],
          failedAnswers: 1,
        ),
      ],
    );

    blocTest<SoundQuestionsCubit, SoundQuestionsState>(
      'a sound whose clip goes leaves the card',
      build: build,
      act: (cubit) async {
        cubit.start();
        ask([snore, cough]);
        await pumpEventQueue();
        ask([cough]);
      },
      expect: () => [
        rows([SoundQuestion(snore), SoundQuestion(cough)]),
        rows([SoundQuestion(cough)]),
      ],
    );

    blocTest<SoundQuestionsCubit, SoundQuestionsState>(
      'questions that cannot be read are none',
      build: build,
      act: (cubit) async {
        cubit.start();
        open.addError(failure);
      },
      expect: () => [const SoundQuestionsState()],
    );

    blocTest<SoundQuestionsCubit, SoundQuestionsState>(
      'the play button plays the clip, and stops it',
      setUp: () {
        when(() => clipFile(any()))
            .thenAnswer((_) async => const Ok('/n/clip.m4a'));
        when(() => play(any())).thenAnswer((_) async => const Ok(null));
      },
      build: build,
      seed: () => rows([SoundQuestion(snore)]),
      act: (cubit) async {
        await cubit.play(SoundQuestion(snore));
        await cubit.play(SoundQuestion(snore));
      },
      expect: () => [
        SoundQuestionsState(questions: [SoundQuestion(snore)], playing: 'e000'),
        rows([SoundQuestion(snore)]),
      ],
      verify: (_) {
        verify(() => play('/n/clip.m4a')).called(1);
        verify(() => stop()).called(2);
      },
    );

    blocTest<SoundQuestionsCubit, SoundQuestionsState>(
      'the clip ending clears the play button',
      setUp: () {
        when(() => clipFile(any()))
            .thenAnswer((_) async => const Ok('/n/clip.m4a'));
        when(() => play(any())).thenAnswer((_) async => const Ok(null));
      },
      build: build,
      act: (cubit) async {
        cubit.start();
        ask([snore]);
        await pumpEventQueue();
        await cubit.play(SoundQuestion(snore));
        playing.add(const ClipPlayback());
      },
      expect: () => [
        rows([SoundQuestion(snore)]),
        SoundQuestionsState(questions: [SoundQuestion(snore)], playing: 'e000'),
        rows([SoundQuestion(snore)]),
      ],
    );
  });

  group('ClipSheetCubit', () {
    late _MockLoad load;
    late _MockPlay play;
    late _MockPause pause;
    late _MockResume resume;
    late _MockStop stop;
    late _MockWatchPlayback watch;
    late StreamController<ClipPlayback> playback;
    final clips = [sound('e000'), sound('e001'), sound('e002')];

    setUp(() {
      load = _MockLoad();
      play = _MockPlay();
      pause = _MockPause();
      resume = _MockResume();
      stop = _MockStop();
      watch = _MockWatchPlayback();
      playback = StreamController.broadcast();
      when(() => load(any())).thenAnswer(
        (call) async => Ok((
          file:
              '/clips/${(call.positionalArguments.single as ({SoundEvent event, int bars})).event.id}.m4a',
          waveform: const [.5],
        )),
      );
      for (final use in [play]) {
        when(() => use(any())).thenAnswer((_) async => const Ok(null));
      }
      when(() => pause()).thenAnswer((_) async => const Ok(null));
      when(() => resume()).thenAnswer((_) async => const Ok(null));
      when(() => stop()).thenAnswer((_) async => const Ok(null));
      when(() => watch()).thenAnswer((_) => playback.stream);
    });

    tearDown(() => playback.close());

    ClipSheetCubit build(int start) =>
        ClipSheetCubit(clips, start, load, play, pause, resume, stop, watch);

    test('plays its clip as it opens, and moves on and back', () async {
      final cubit = build(1);
      await cubit.start();
      expect(cubit.state.file, '/clips/e001.m4a');
      expect(cubit.state.waveform, [.5]);
      verify(() => play('/clips/e001.m4a')).called(1);
      expect(cubit.hasPrevious && cubit.hasNext, isTrue);

      await cubit.next();
      expect(cubit.state.index, 2);
      expect(cubit.hasNext, isFalse);
      verify(() => play('/clips/e002.m4a')).called(1);
      await cubit.next();
      expect(cubit.state.index, 2);

      await cubit.previous();
      await cubit.previous();
      expect(cubit.state.index, 0);
      expect(cubit.hasPrevious, isFalse);
      await cubit.close();
      // Each opening stops the clip before, and so does closing.
      verify(() => stop()).called(5);
    });

    test('pauses, resumes, and plays again from the end', () async {
      final cubit = build(0);
      await cubit.start();
      const length = Duration(seconds: 12);
      playback.add(
        const ClipPlayback(
          playing: true,
          position: Duration(seconds: 3),
          length: length,
        ),
      );
      await pumpEventQueue();
      expect(cubit.state.playback.playing, isTrue);
      await cubit.playPause();
      verify(() => pause()).called(1);

      playback.add(
        const ClipPlayback(position: Duration(seconds: 3), length: length),
      );
      await pumpEventQueue();
      await cubit.playPause();
      verify(() => resume()).called(1);

      playback.add(const ClipPlayback(position: length, length: length));
      await pumpEventQueue();
      await cubit.playPause();
      verify(() => play('/clips/e000.m4a')).called(2);
      await cubit.close();
    });

    blocTest<ClipSheetCubit, ClipSheetState>(
      'a clip that cannot play says why, and the next one plays',
      build: () => build(0),
      setUp: () =>
          when(() => play('/clips/e000.m4a'))
              .thenAnswer((_) async => const Err(failure)),
      act: (cubit) async {
        await cubit.start();
        await cubit.next();
      },
      expect: () => [
        const ClipSheetState(index: 0),
        const ClipSheetState(index: 0, file: '/clips/e000.m4a', waveform: [.5]),
        const ClipSheetState(index: 0, failure: failure),
        const ClipSheetState(index: 1),
        const ClipSheetState(index: 1, file: '/clips/e001.m4a', waveform: [.5]),
      ],
    );

    test('a clip that cannot load says why and does not play', () async {
      when(() => load(any()))
          .thenAnswer((_) async => const Err(NotFoundFailure()));
      final cubit = build(0);
      await cubit.start();
      expect(cubit.state.failure, isA<NotFoundFailure>());
      expect(cubit.state.file, isNull);
      verifyNever(() => play(any()));
      await cubit.playPause();
      verifyNever(() => resume());
      await cubit.close();
    });
  });

  group('SoundSettingsCubit', () {
    late _MockGetSettings get;
    late _MockSaveSettings save;
    const off = SoundSettings(saveClips: false);

    setUp(() {
      get = _MockGetSettings();
      save = _MockSaveSettings();
      when(() => get()).thenAnswer((_) async => const Ok(SoundSettings()));
      when(() => save(any())).thenAnswer((_) async => const Ok(null));
    });

    blocTest<SoundSettingsCubit, SoundSettingsState>(
      'turning Save clips off is saved at once',
      build: () => SoundSettingsCubit(get, save),
      act: (cubit) async {
        await cubit.load();
        await cubit.setSaveClips(false);
        await cubit.setSaveClips(false);
      },
      expect: () => [
        const SoundSettingsState(settings: SoundSettings()),
        const SoundSettingsState(settings: off),
      ],
      verify: (_) => verify(() => save(off)).called(1),
    );

    blocTest<SoundSettingsCubit, SoundSettingsState>(
      'a save that fails is taken back',
      build: () => SoundSettingsCubit(get, save),
      setUp: () =>
          when(() => save(any())).thenAnswer((_) async => const Err(failure)),
      act: (cubit) async {
        await cubit.load();
        await cubit.setSaveClips(false);
      },
      skip: 2,
      expect: () => [
        const SoundSettingsState(settings: SoundSettings(), failure: failure),
      ],
    );

    blocTest<SoundSettingsCubit, SoundSettingsState>(
      'unreadable settings show the default',
      build: () => SoundSettingsCubit(get, save),
      setUp: () =>
          when(() => get()).thenAnswer((_) async => const Err(failure)),
      act: (cubit) => cubit.load(),
      expect: () => [
        const SoundSettingsState(
          settings: SoundSettings(),
          failure: failure,
          unreadable: true,
        ),
      ],
    );
  });

  group('soundsCardKind', () {
    final phone = phoneNight();
    Night withSounds(SoundSummary? sounds) => Night(
      day: phone.day,
      start: phone.start,
      startOffset: phone.startOffset,
      end: phone.end,
      endOffset: phone.endOffset,
      source: phone.source,
      minutesAsleep: phone.minutesAsleep,
      score: phone.score,
      scoreVersion: phone.scoreVersion,
      sounds: sounds,
      updatedAt: phone.updatedAt,
    );
    const heard = SoundSummary(snoringMinutes: 3, coughs: 0, talking: 0);
    const quiet = SoundSummary(snoringMinutes: 0, coughs: 0, talking: 0);

    test('a phone night with its events is heard', () {
      expect(
        soundsCardKind(withSounds(heard), [sound('e000')]),
        SoundsCardKind.heard,
      );
      // A night of loud noises alone still lists them.
      expect(
        soundsCardKind(withSounds(quiet), [
          sound('e000', kind: SoundKind.noise),
        ]),
        SoundsCardKind.heard,
      );
    });

    test('quiet noise alone is a quiet night', () {
      expect(
        soundsCardKind(withSounds(quiet), [
          sound('e000', kind: SoundKind.noise, peak: -60),
        ]),
        SoundsCardKind.quiet,
      );
    });

    test('without events it is quiet, or counts only', () {
      expect(soundsCardKind(withSounds(quiet), []), SoundsCardKind.quiet);
      expect(soundsCardKind(withSounds(heard), []), SoundsCardKind.counts);
    });

    test('sounds played all night: nothing was listened for', () {
      final night = withSounds(quiet);
      expect(
        soundsCardKind(
          night.withSoundsPlayed([(from: night.start, to: night.end)]),
          [],
        ),
        SoundsCardKind.playedAllNight,
      );
      // On a timer the lane shows when they played.
      expect(
        soundsCardKind(
          night.withSoundsPlayed([
            (
              from: night.start,
              to: night.start.add(const Duration(minutes: 45)),
            ),
          ]),
          [],
        ),
        SoundsCardKind.quiet,
      );
    });

    test('a short night with sounds heard after a pause was listened '
        'for', () {
      // 15:42:08 to 15:44:08, the sounds playing until 15:43:00.
      final start = DateTime.utc(2026, 12, 6, 15, 42, 8);
      final short =
          Night(
            day: phone.day,
            start: start,
            startOffset: phone.startOffset,
            end: start.add(const Duration(minutes: 2)),
            endOffset: phone.endOffset,
            source: phone.source,
            minutesAsleep: 0,
            score: phone.score,
            scoreVersion: phone.scoreVersion,
            sounds: const SoundSummary(
              snoringMinutes: 0,
              coughs: 0,
              talking: 6,
            ),
            updatedAt: phone.updatedAt,
          ).withSoundsPlayed([
            (from: start, to: DateTime.utc(2026, 12, 6, 15, 43)),
          ]);
      expect(short.soundsPlayedAllNight, isFalse);
      final talking = [
        for (var i = 0; i < 6; i++)
          sound('e00$i', kind: SoundKind.speech, minute: 16 * 60 + 43),
      ];
      expect(
        soundsCardKind(short, talking),
        isNot(SoundsCardKind.playedAllNight),
      );
      // Even were the spans read as all night, what was heard wins.
      final played = short.withSoundsPlayed([
        (from: short.start, to: short.end),
      ]);
      expect(played.soundsPlayedAllNight, isTrue);
      expect(playedAllNight(played, talking), isFalse);
      expect(playedAllNight(played, []), isFalse);
      expect(
        playedAllNight(
          Night(
            day: played.day,
            start: played.start,
            startOffset: played.startOffset,
            end: played.end,
            endOffset: played.endOffset,
            source: played.source,
            minutesAsleep: 0,
            score: played.score,
            scoreVersion: played.scoreVersion,
            sounds: quiet,
            updatedAt: played.updatedAt,
          ).withSoundsPlayed(played.soundsPlayed),
          [],
        ),
        isTrue,
      );
    });

    test('a restored night shows counts, its kept clips without a lane', () {
      final restored = withSounds(heard).onDevice(null);
      expect(restored.restored, isTrue);
      expect(soundsCardKind(restored, [sound('e000')]), SoundsCardKind.counts);
      expect(
        soundsCardKind(withSounds(quiet).onDevice(null), []),
        SoundsCardKind.counts,
      );
    });

    test('a wearable night suggests the phone; others have no card', () {
      final manual = manualNight(soundDay);
      expect(soundsCardKind(manual, []), isNull);
      expect(soundsCardKind(withSounds(null), []), isNull);
      final watch = Night(
        day: manual.day,
        start: manual.start,
        startOffset: manual.startOffset,
        end: manual.end,
        endOffset: manual.endOffset,
        source: NightSource.health,
        minutesAsleep: manual.minutesAsleep,
        score: manual.score,
        scoreVersion: manual.scoreVersion,
        updatedAt: manual.updatedAt,
      );
      expect(soundsCardKind(watch, []), SoundsCardKind.wearable);
    });
  });
}
