import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_review/forge_review.dart';
import 'package:forge_sleep/forge_sleep.dart';
import 'package:good_night/features/night/domain/night.dart';
import 'package:good_night/features/night/domain/night_repository.dart';
import 'package:good_night/features/review/domain/review_usecases.dart';
import 'package:good_night/features/review/review_module.dart';
import 'package:mocktail/mocktail.dart';

class _MockNights extends Mock implements NightRepository {}

/// A device's review history in memory, at app [version].
class _FakeReviewRepository implements ReviewRepository {
  ReviewHistory history = const ReviewHistory();
  String version = '1.0.0';
  var requests = 0;

  @override
  Future<Result<ReviewHistory>> load() async => Ok(history);

  @override
  Future<Result<void>> save(ReviewHistory history) async {
    this.history = history;
    return const Ok(null);
  }

  @override
  Future<Result<String>> appVersion() async => Ok(version);

  @override
  Future<Result<void>> requestReview() async {
    requests++;
    return const Ok(null);
  }
}

/// A night waking on [day] (a December day of 2026) with a score of
/// [total].
Night _night(
  int day, {
  NightSource source = NightSource.phone,
  int total = 70,
  bool interrupted = false,
}) {
  final wake = DateTime.utc(2026, 12, day, 7);
  return Night(
    day: DateTime.utc(2026, 12, day),
    start: wake.subtract(const Duration(hours: 8)),
    startOffset: Duration.zero,
    end: wake,
    endOffset: Duration.zero,
    source: source,
    minutesAsleep: 450,
    score: SleepScore(
      total: total,
      partial: false,
      duration: 40,
      efficiency: null,
      continuity: null,
      latency: null,
      regularity: 15,
    ),
    scoreVersion: SleepConstants.scoreVersion,
    interrupted: interrupted,
    updatedAt: wake,
  );
}

void main() {
  group('GetNightReviewMoment', () {
    late _MockNights nights;
    late GetNightReviewMoment moment;

    setUp(() {
      nights = _MockNights();
      moment = GetNightReviewMoment(nights);
    });

    void store(List<Night> newestFirst) =>
        when(() => nights.watchSince(DateTime.utc(1970)))
            .thenAnswer((_) => Stream.value(newestFirst));

    test('a phone night counts by its day, a highlight when best', () async {
      final tonight = _night(10, total: 85);
      store([tonight, _night(9, total: 85), _night(8, total: 60)]);
      expect((await moment(tonight)).valueOrNull, (
        id: '2026-12-10',
        highlight: true,
      ));
    });

    test('a merged night counts too; a better one before it is no '
        'highlight', () async {
      final tonight = _night(10, source: NightSource.merged, total: 80);
      store([tonight, _night(9, total: 81)]);
      expect((await moment(tonight)).valueOrNull, (
        id: '2026-12-10',
        highlight: false,
      ));
    });

    test('only the last 30 nights up to it compare', () async {
      final tonight = _night(31, total: 80);
      store([
        _night(31, total: 80),
        for (var day = 30; day >= 2; day--) _night(day, total: 50),
        _night(1, total: 99),
      ]);
      expect((await moment(tonight)).valueOrNull?.highlight, isTrue);
      // A later night is not before it.
      store([_night(31, total: 99), _night(30, total: 70)]);
      expect(
        (await moment(_night(30, total: 70))).valueOrNull?.highlight,
        isTrue,
      );
    });

    test('nights without a score do not compare', () async {
      final tonight = _night(10, total: 70);
      store([tonight, _night(9, total: 90, interrupted: true)]);
      expect((await moment(tonight)).valueOrNull?.highlight, isTrue);
    });

    test('a night without a score counts, never a highlight', () async {
      final interrupted = _night(10, total: 99, interrupted: true);
      expect((await moment(interrupted)).valueOrNull, (
        id: '2026-12-10',
        highlight: false,
      ));
      verifyNever(() => nights.watchSince(any()));
    });

    test("a Journal's or a wearable's night is no moment", () async {
      for (final source in [NightSource.manual, NightSource.health]) {
        expect((await moment(_night(10, source: source))).valueOrNull, isNull);
      }
    });

    test('a store that cannot be read is a failure', () async {
      when(() => nights.watchSince(DateTime.utc(1970)))
          .thenAnswer((_) => Stream.error(StateError('disk')));
      expect((await moment(_night(10))).isOk, isFalse);
    });
  });

  group('the review rules', () {
    test("are the owner's: 3 nights or 3 days, then highlights 30 days on", () {
      expect(AppReviewModule.rules.firstAfterEvents, 3);
      expect(AppReviewModule.rules.firstAfterDays, 3);
      expect(AppReviewModule.rules.cooldown, const Duration(days: 30));
    });

    late _FakeReviewRepository repository;
    var now = DateTime(2026, 12, 1, 8);

    ReviewPromptCubit cubit() => ReviewPromptCubit(
      reachMoment: ReachReviewMoment(
        repository,
        AppReviewModule.rules,
        clock: () => now,
      ),
      requestStoreReview: RequestStoreReview(repository),
    );

    setUp(() {
      repository = _FakeReviewRepository();
      now = DateTime(2026, 12, 1, 8);
    });

    blocTest<ReviewPromptCubit, ReviewPromptState>(
      'ask at the third kept night, a night counting once',
      build: cubit,
      act: (cubit) async {
        for (final id in ['a', 'a', 'b']) {
          await cubit.moment(id: id, highlight: false, canAsk: true);
        }
        expect(cubit.state, ReviewPromptState.idle);
        await cubit.moment(id: 'c', highlight: false, canAsk: true);
      },
      expect: () => [ReviewPromptState.ask],
    );

    blocTest<ReviewPromptCubit, ReviewPromptState>(
      'ask on the third day the app is opened, where it can',
      build: cubit,
      act: (cubit) async {
        for (var day = 1; day <= 3; day++) {
          now = DateTime(2026, 12, day, 8);
          await cubit.opened(canAsk: day != 3);
          await cubit.opened(canAsk: false);
        }
        expect(cubit.state, ReviewPromptState.idle);
        await cubit.opened(canAsk: true);
      },
      expect: () => [ReviewPromptState.ask],
    );

    test(
      'later, only a highlight 30 days on, never twice in a version',
      () async {
        repository.history = ReviewHistory(
          events: 5,
          askedAt: DateTime(2026, 11, 1),
          askedVersion: '1.0.0',
        );
        repository.version = '1.1.0';
        Future<bool> asks({required bool highlight, required String id}) async {
          final prompt = cubit();
          await prompt.moment(id: id, highlight: highlight, canAsk: true);
          await prompt.close();
          return prompt.state == ReviewPromptState.ask;
        }

        now = DateTime(2026, 11, 30);
        expect(await asks(highlight: true, id: 'a'), isFalse);
        now = DateTime(2026, 12, 1);
        expect(await asks(highlight: false, id: 'b'), isFalse);
        expect(await asks(highlight: true, id: 'c'), isTrue);
        now = DateTime(2027, 2, 1);
        expect(await asks(highlight: true, id: 'd'), isFalse);
      },
    );

    test('yes opens the store prompt', () async {
      final prompt = cubit();
      await prompt.rate();
      expect(repository.requests, 1);
      await prompt.close();
    });
  });
}
