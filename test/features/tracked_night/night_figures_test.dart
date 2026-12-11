import 'package:flutter_test/flutter_test.dart';
import 'package:forge_sleep/forge_sleep.dart' hide SleepStage;
import 'package:good_night/core/widgets/widgets.dart'
    show GnScoreRing, GnScoreRingSize, SleepStage;
import 'package:good_night/features/night/domain/night.dart';
import 'package:good_night/features/tracked_night/presentation/night_figures.dart';

import '../night/night_fixtures.dart';
import 'night_logs.dart';

void main() {
  final day = DateTime.utc(2026, 12, 6);
  final manual = manualNight(day);

  /// [manual]'s times as another night.
  Night night({
    NightSource source = NightSource.phone,
    int score = 85,
    bool partial = false,
    bool interrupted = false,
    bool lowSignal = false,
    Duration length = const Duration(hours: 8),
    List<NightSegment> timeline = const [],
  }) => Night(
    day: day,
    start: manual.end.subtract(length),
    startOffset: Duration.zero,
    end: manual.end,
    endOffset: Duration.zero,
    source: source,
    minutesAsleep: length.inMinutes,
    timeline: timeline,
    score: SleepScore(
      total: score,
      partial: partial,
      duration: 40,
      efficiency: partial ? null : 20,
      continuity: partial ? null : 15,
      latency: partial ? null : 10,
      regularity: 15,
    ),
    scoreVersion: SleepConstants.scoreVersion,
    interrupted: interrupted,
    lowSignal: lowSignal,
    updatedAt: manual.updatedAt,
  );

  GnScoreRing ring(Night night) => night.ring(GnScoreRingSize.card);

  group('score', () {
    test('a word per band', () {
      expect(night(score: 59).scoreWord, 'Poor');
      expect(night(score: 60).scoreWord, 'Fair');
      expect(night(score: 80).scoreWord, 'Good');
      expect(night(score: 90).scoreWord, 'Great');
    });

    test('a poor night rings its score and concerns Puff', () {
      final poor = night(score: 42);
      expect((ring(poor).score, ring(poor).word), (42, 'Poor'));
      expect(poor.puff.name, 'concerned');
    });

    test('a partial score says Partial', () {
      final partial = night(score: 85, partial: true);
      expect((ring(partial).score, ring(partial).word), (85, 'Partial'));
    });

    test('an interrupted night has no score', () {
      final cut = night(interrupted: true);
      expect((ring(cut).score, ring(cut).emptyReason), (null, 'Partial'));
    });

    test('a short night has no score', () {
      final short = night(length: const Duration(minutes: 12));
      expect((ring(short).score, ring(short).emptyReason), (null, 'Too short'));
    });
  });

  group('stages and source', () {
    test('a measured phone night has estimated stages', () {
      final tracked = phoneNight();
      expect(tracked.hasStages, isTrue);
      expect(tracked.sourceNote, 'Phone · stages estimated');
    });

    test('a low-signal or short phone night has times only', () {
      expect(night(lowSignal: true).hasStages, isFalse);
      expect(
        night(lowSignal: true).sourceNote,
        'Phone · times only, no stages',
      );
      final short = night(length: const Duration(minutes: 12));
      expect(short.hasStages, isFalse);
      expect(short.sourceNote, 'Phone · times only');
    });

    test('a manual night has times only and never says Phone', () {
      expect(manual.hasStages, isFalse);
      expect(manual.sourceNote, 'Manual · times only');
    });

    test("a wearable's night names what measured it, through the store", () {
      Night watchNight(List<NightSegment> timeline) => Night(
        day: day,
        start: manual.start,
        startOffset: Duration.zero,
        end: manual.end,
        endOffset: Duration.zero,
        source: NightSource.merged,
        minutesAsleep: 480,
        timeline: timeline,
        score: manual.score,
        scoreVersion: manual.scoreVersion,
        sourceName: 'Apple Watch',
        updatedAt: manual.updatedAt,
      );
      final watch = watchNight([
        NightSegment(manual.start, manual.end, NightStage.rem),
      ]);
      expect(watch.sourceNote, 'Apple Watch · via $healthSourceName');
      expect(
        watchNight([]).sourceNote,
        'Apple Watch · via $healthSourceName · times only',
      );
      expect(watch.segments.single.stage, SleepStage.rem);
      expect(
        night(source: NightSource.health).sourceNote,
        '$healthSourceName · times only',
      );
    });

    test('a health night has stages only when its timeline holds them', () {
      final start = manual.start;
      expect(night(source: NightSource.health).hasStages, isFalse);
      expect(
        night(
          source: NightSource.merged,
          timeline: [
            NightSegment(
              start,
              start.add(const Duration(hours: 1)),
              NightStage.deep,
            ),
          ],
        ).hasStages,
        isTrue,
      );
    });
  });

  test('a night of the past week is titled by its weekday, an older one '
      'by its date', () {
    // Began on Saturday 5 December, 23:00.
    expect(manual.titleOn(DateTime(2026, 12, 6, 8)), 'Saturday night');
    expect(manual.titleOn(DateTime(2026, 12, 11, 23, 59)), 'Saturday night');
    expect(manual.titleOn(DateTime(2026, 12, 12)), 'Saturday 5 Dec');
  });
}
