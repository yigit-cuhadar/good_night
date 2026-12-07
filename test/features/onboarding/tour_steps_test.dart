import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:good_night/core/scene/film.dart';
import 'package:good_night/core/scene/night_tour_film.dart';
import 'package:good_night/features/music_bed/domain/music_bed_usecases.dart';
import 'package:good_night/features/music_bed/presentation/music_bed_cubit.dart';
import 'package:good_night/features/onboarding/domain/onboarding_moments.dart';
import 'package:good_night/features/onboarding/presentation/film_haptics.dart';
import 'package:mocktail/mocktail.dart';

class _MockMoments extends Mock implements OnboardingMoments {}

class _MockPlay extends Mock implements PlayMusicBed {}

class _MockStop extends Mock implements StopMusicBed {}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('FilmHaptics', () {
    late _MockMoments moments;
    late FilmHaptics haptics;

    setUp(() {
      moments = _MockMoments();
      haptics = FilmHaptics(moments);
    });

    test('plays a ring and a landing as their moments (H2 A)', () {
      haptics
        ..moment(FilmMoment.phoneRing)
        ..moment(FilmMoment.soundLands);
      verifyInOrder([
        () => moments.play(OnboardingMoment.phoneRing),
        () => moments.play(OnboardingMoment.soundLands),
      ]);
    });

    test('the whole night tour plays six rings, then four landings', () {
      for (final (_, moment) in nightTourMoments) {
        haptics.moment(moment);
      }
      verify(() => moments.play(OnboardingMoment.phoneRing)).called(6);
      verify(() => moments.play(OnboardingMoment.soundLands)).called(4);
    });

    test('plays nothing once the film is skipped', () {
      haptics
        ..moment(FilmMoment.phoneRing)
        ..skip()
        ..moment(FilmMoment.phoneRing)
        ..moment(FilmMoment.soundLands);
      verify(() => moments.play(OnboardingMoment.phoneRing)).called(1);
      verifyNoMoreInteractions(moments);
    });
  });

  group("the flow's music bed", () {
    late _MockPlay play;
    late _MockStop stop;

    setUp(() {
      play = _MockPlay();
      stop = _MockStop();
      when(() => play()).thenAnswer((_) async => const Ok(null));
      when(() => stop()).thenAnswer((_) async => const Ok(null));
    });

    blocTest<MusicBedCubit, MusicBedState>(
      'starts with the flow, mutes and unmutes, and stops when it ends',
      build: () => MusicBedCubit(play, stop, MusicBedMute()),
      act: (bed) async {
        // As the onboarding page creates it.
        await bed.start();
        await bed.setMuted(true);
        await bed.setMuted(false);
      },
      expect: () => const [
        MusicBedState(started: true),
        MusicBedState(started: true, muted: true),
        MusicBedState(started: true),
      ],
      verify: (_) => verifyInOrder([
        () => play(),
        () => stop(),
        () => play(),
        // Closed with the page, once the steps end.
        () => stop(),
      ]),
    );

    blocTest<MusicBedCubit, MusicBedState>(
      'muted, it stays silent on the next steps and when it ends',
      build: () => MusicBedCubit(play, stop, MusicBedMute()),
      act: (bed) async {
        await bed.start();
        await bed.setMuted(true);
        await bed.fadeOut();
        await bed.fadeIn();
      },
      verify: (bed) {
        expect(bed.state.muted, isTrue);
        verify(() => play()).called(1);
        verify(() => stop()).called(1);
      },
    );
  });
}
