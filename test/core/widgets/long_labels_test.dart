import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/core/design/design.dart';
import 'package:good_night/core/l10n/l10n.dart';
import 'package:good_night/core/widgets/gn_tappable.dart';
import 'package:good_night/core/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';

import '_harness.dart';

// The layouts that a translation longer than the English one broke, each
// at a card's width on a 402-point phone.

RenderParagraph _paragraph(WidgetTester tester, Finder text) =>
    tester.renderObject<RenderParagraph>(
      find.descendant(of: text, matching: find.byType(RichText)),
    );

int _lines(WidgetTester tester, Finder text) => _paragraph(tester, text)
    .getBoxesForSelection(const TextSelection(baseOffset: 0, extentOffset: 999))
    .map((box) => box.top)
    .toSet()
    .length;

void main() {
  const segments = [
    SleepSegment(SleepStage.awake, Duration(minutes: 20)),
    SleepSegment(SleepStage.light, Duration(hours: 3)),
    SleepSegment(SleepStage.rem, Duration(minutes: 40)),
    SleepSegment(SleepStage.deep, Duration(hours: 1)),
  ];

  testWidgets('every language: the lane names of the stage chart and of the '
      'sound lane stand whole beside the bars, on one time axis', (
    tester,
  ) async {
    await loadNunito(tester);
    for (final locale in appLocales) {
      await tester.pumpWidget(
        gnHarness(
          const Column(
            children: [
              GnStageChart(
                segments: segments,
                start: TimeOfDay(hour: 23, minute: 0),
              ),
              GnSoundLane(
                marks: [],
                start: TimeOfDay(hour: 23, minute: 0),
                length: Duration(hours: 5),
              ),
            ],
          ),
          width: gnCardWidth,
          locale: locale,
        ),
      );
      final l10n = lookupAppLocalizations(locale);
      final bars = tester.getRect(
        find.descendant(
          of: find.byType(GnStageChart),
          matching: find.byType(CustomPaint),
        ),
      );
      final lane = tester.getRect(
        find.descendant(
          of: find.byType(GnSoundLane),
          matching: find.byType(CustomPaint),
        ),
      );
      expect(lane.left, bars.left, reason: '$locale');
      expect(bars.width, greaterThan(gnCardWidth / 2), reason: '$locale');
      for (final name in [
        for (final stage in SleepStage.values) gnStageName(stage, l10n),
        l10n.coreSounds,
      ]) {
        final text = find.text(name);
        final reason = '$locale $name';
        expect(tester.getRect(text).right, lessThan(bars.left), reason: reason);
        expect(_lines(tester, text), 1, reason: reason);
        expect(
          _paragraph(tester, text).didExceedMaxLines,
          isFalse,
          reason: reason,
        );
      }
    }
    expect(tester.takeException(), isNull);
  });

  testWidgets('the English lane names keep the studio\'s column', (
    tester,
  ) async {
    await loadNunito(tester);
    await tester.pumpWidget(
      gnHarness(
        const GnStageChart(
          segments: segments,
          start: TimeOfDay(hour: 23, minute: 0),
        ),
        width: gnCardWidth,
      ),
    );
    final chart = tester.getRect(find.byType(GnStageChart));
    final bars = tester.getRect(
      find.descendant(
        of: find.byType(GnStageChart),
        matching: find.byType(CustomPaint),
      ),
    );
    expect(bars.left - chart.left, 48);
  });

  testWidgets('a lane name longer than two fifths of the chart is cut '
      'short, not drawn over the bars', (tester) async {
    await loadNunito(tester);
    const width = 180.0;
    await tester.pumpWidget(
      gnHarness(
        const GnStageChart(
          segments: segments,
          start: TimeOfDay(hour: 23, minute: 0),
        ),
        width: width,
        locale: const Locale('ru'),
      ),
    );
    expect(tester.takeException(), isNull);
    final chart = tester.getRect(find.byType(GnStageChart));
    final bars = tester.getRect(
      find.descendant(
        of: find.byType(GnStageChart),
        matching: find.byType(CustomPaint),
      ),
    );
    final awake = find.text('Бодрствование');
    expect(bars.left - chart.left, closeTo(width * .4 + 8, .01));
    expect(tester.getRect(awake).right, lessThan(bars.left));
    expect(_paragraph(tester, awake).didExceedMaxLines, isTrue);
  });

  group('GnCardHead', () {
    testWidgets('the note stays on the first line of a two-line title', (
      tester,
    ) async {
      await loadNunito(tester);
      Future<(Rect, Rect)> pump(String title) async {
        await tester.pumpWidget(
          gnHarness(
            GnCardHead(title: title, note: 'Dagsljus 9 h 19 min'),
            width: gnCardWidth,
          ),
        );
        return (
          tester.getRect(find.text(title)),
          tester.getRect(find.text('Dagsljus 9 h 19 min')),
        );
      }

      final (short, beside) = await pump('Läggdags');
      expect(short.height, 20);
      // Centred on the title's line, as a row centres them.
      expect(beside.top - short.top, 1);
      expect(beside.height, 18);

      final (long, note) = await pump('Läggdags, uppvaknande och solen');
      expect(long.height, 40);
      expect(note.top - long.top, 1);
      expect(note.height, 18);
      expect(note.left, greaterThan(long.right));
    });

    testWidgets('a long note leaves the title two fifths of the width', (
      tester,
    ) async {
      await tester.pumpWidget(
        gnHarness(
          GnCardHead(title: 'Stages', note: 'measured ' * 12),
          width: gnCardWidth,
        ),
      );
      expect(tester.takeException(), isNull);
      expect(
        tester.getSize(find.text('Stages')).width,
        closeTo(gnCardWidth * .4 - 10, .01),
      );
    });
  });

  group('GnFigure', () {
    Finder inFigure(Type type) =>
        find.descendant(of: find.byType(GnFigure), matching: find.byType(type));

    testWidgets('a line that fits stands beside the figure', (tester) async {
      await loadNunito(tester);
      await tester.pumpWidget(
        gnHarness(
          const GnFigure(
            figure: '6 h 49 min',
            line: '11 min under your 7 h goal',
          ),
          width: gnCardWidth,
        ),
      );
      expect(inFigure(Column), findsNothing);
      expect(tester.getSize(find.byType(GnFigure)).height, 34);
    });

    testWidgets('a line too long for the room beside goes under the figure '
        'whole', (tester) async {
      await loadNunito(tester);
      const line = '11\u00A0min sous ton objectif de 7\u00A0h, comme hier';
      await tester.pumpWidget(
        gnHarness(
          const GnFigure(figure: '6 h 49 min', line: line),
          width: gnCardWidth,
        ),
      );
      final figure = tester.getRect(find.text('6 h 49 min'));
      final under = tester.getRect(find.text(line));
      expect(under.top, figure.bottom);
      expect(under.left, figure.left);
      expect(_lines(tester, find.text(line)), 1);
    });

    testWidgets('at no width does the line wrap beside the figure', (
      tester,
    ) async {
      await loadNunito(tester);
      const line = '11\u00A0min sous ton objectif de 7\u00A0h';
      var beside = 0;
      for (var width = 300.0; width <= 370; width += .5) {
        await tester.pumpWidget(
          gnHarness(
            const GnFigure(figure: '6 h 49 min', line: line),
            width: width,
          ),
        );
        if (inFigure(Column).evaluate().isNotEmpty) {
          expect(_lines(tester, find.text(line)), 1, reason: 'at $width');
          continue;
        }
        beside++;
        expect(
          tester.getSize(find.byType(GnFigure)).height,
          closeTo(34, .01),
          reason: 'at $width',
        );
      }
      // Both forms were drawn.
      expect(beside, inExclusiveRange(0, 141));
    });

    testWidgets('without a line it is the figure alone', (tester) async {
      await tester.pumpWidget(gnHarness(const GnFigure(figure: '–')));
      expect(find.text('–'), findsOneWidget);
    });
  });

  testWidgets('GnFactorBars: a language\'s longer names stay on one line '
      'and every row is as tall as the others', (tester) async {
    await loadNunito(tester);
    GnFactorBar bar(String name) => GnFactorBar(
      name: name,
      nights: '8 noches',
      value: -15,
      label: '−15',
      sentence: '',
    );
    const names = ['Pantalla en la cama', 'Alcohol', 'Cafeína por la tarde'];
    await tester.pumpWidget(
      gnHarness(
        GnFactorBars(rows: names.map(bar).toList(), onTap: (_) {}),
        width: gnCardWidth,
      ),
    );
    final heights = <double>{};
    final lefts = <double>{};
    for (final name in names) {
      expect(_lines(tester, find.text(name)), 1, reason: name);
      final row = find.ancestor(
        of: find.text(name),
        matching: find.byType(GnTappable),
      );
      heights.add(tester.getSize(row).height);
      final zero = tester.getRect(
        find.descendant(of: row, matching: find.byType(CustomPaint)),
      );
      expect(tester.getRect(find.text(name)).right, lessThan(zero.left));
      lefts.add(zero.left);
    }
    expect(heights, hasLength(1));
    expect(lefts, hasLength(1));
  });

  testWidgets('GnFactorBars: English names keep the studio\'s column', (
    tester,
  ) async {
    await loadNunito(tester);
    await tester.pumpWidget(
      gnHarness(
        GnFactorBars(
          rows: const [
            GnFactorBar(
              name: 'Late caffeine',
              nights: '9 nights',
              value: -8,
              label: '−8',
              sentence: '',
            ),
          ],
          onTap: (_) {},
        ),
        width: gnCardWidth,
      ),
    );
    final row = tester.getRect(find.byType(GnFactorBars));
    final bars = tester.getRect(
      find.descendant(
        of: find.byType(GnFactorBars),
        matching: find.byType(CustomPaint),
      ),
    );
    expect(bars.left - row.left, 128 + 8);
  });

  group('GnChipRow', () {
    /// How much each label is drawn scaled down.
    List<double> scales(WidgetTester tester, List<String> labels) => [
      for (final label in labels)
        tester.getRect(find.text(label)).width /
            tester.getSize(find.text(label)).width,
    ];

    testWidgets('labels that fit make equal chips', (tester) async {
      await loadNunito(tester);
      const labels = ['Off', '10 min', '20 min', '30 min', '45 min'];
      final taps = <int>[];
      await tester.pumpWidget(
        gnHarness(
          GnChipRow(labels: labels, selected: 3, onTap: taps.add),
          width: gnCardWidth,
        ),
      );
      final widths = {
        for (final chip in tester.widgetList(find.byType(GnChip)))
          tester.getSize(find.byWidget(chip)).width,
      };
      expect(widths, {(gnCardWidth - 4 * 6) / 5});
      expect(scales(tester, labels), everyElement(1));
      await tester.tap(find.text('Off'));
      await tester.tap(find.text('45 min'));
      expect(taps, [0, 4]);
    });

    testWidgets('a long label widens its chip and every label is scaled '
        'alike', (tester) async {
      await loadNunito(tester);
      const labels = ['Désactivée', '10 min', '20 min', '30 min', '45 min'];
      await tester.pumpWidget(
        gnHarness(
          GnChipRow(labels: labels, selected: 3, onTap: (_) {}),
          width: gnCardWidth,
        ),
      );
      expect(tester.takeException(), isNull);
      final drawn = scales(tester, labels);
      expect(drawn.first, lessThan(1));
      expect(drawn.first, greaterThan(.85));
      for (final scale in drawn) {
        expect(scale, closeTo(drawn.first, .02));
      }
      expect(
        tester.getSize(find.byType(GnChip).first).width,
        greaterThan(tester.getSize(find.byType(GnChip).last).width),
      );
    });
  });

  testWidgets('GnHoldButton: a long label stays clear of the pill\'s ends', (
    tester,
  ) async {
    await loadNunito(tester);
    final progress = AnimationController(
      vsync: tester,
      duration: const Duration(seconds: 2),
    );
    addTearDown(progress.dispose);
    const label = 'Tartsd lenyomva az éjszaka befejezéséhez';
    await tester.pumpWidget(
      gnHarness(
        GnHoldButton(progress: progress, onComplete: () {}, label: label),
        width: 402 - 2 * GnSpace.gutter,
      ),
    );
    final pill = tester.getRect(find.byType(GnHoldButton));
    final text = tester.getRect(find.text(label));
    expect(text.left - pill.left, greaterThanOrEqualTo(20));
    expect(pill.right - text.right, greaterThanOrEqualTo(20));
  });

  testWidgets('GnClipSheet: right to left, the time played stays under the '
      'waveform\'s start and previous stays left of next', (tester) async {
    final l10n = lookupAppLocalizations(const Locale('ar'));
    await tester.pumpWidget(
      gnHarness(
        GnClipSheet(
          sound: GnSound.snoring,
          title: 'شخير',
          subtitle: '11:18',
          levels: const [],
          position: const Duration(seconds: 1),
          length: const Duration(seconds: 12),
          playing: true,
          onPlayPause: () {},
          onPrevious: () {},
          onNext: () {},
          onDelete: () {},
          onClose: () {},
        ),
        width: 390,
        locale: const Locale('ar'),
      ),
    );
    expect(
      tester.getRect(find.text('0:01')).left,
      lessThan(tester.getRect(find.text('0:12')).left),
    );
    final previous = tester.getCenter(
      find.bySemanticsLabel(l10n.coreClipPrevious),
    );
    final pause = tester.getCenter(find.bySemanticsLabel(l10n.corePause));
    final next = tester.getCenter(find.bySemanticsLabel(l10n.coreClipNext));
    expect(previous.dx, lessThan(pause.dx));
    expect(pause.dx, lessThan(next.dx));
    // The sheet itself still mirrors: its close button is at the left.
    expect(
      tester.getCenter(find.byType(GnIconButton).first).dx,
      lessThan(previous.dx),
    );
  });

  group('gnWordFit', () {
    late BuildContext context;
    const style = TextStyle(fontFamily: GnType.family, fontSize: 12);

    Future<void> pump(WidgetTester tester) async {
      await loadNunito(tester);
      await tester.pumpWidget(
        gnHarness(
          Builder(
            builder: (c) {
              context = c;
              return const SizedBox();
            },
          ),
        ),
      );
    }

    testWidgets('captions that wrap between words keep their size', (
      tester,
    ) async {
      await pump(tester);
      expect(
        gnWordFit(context, ['Schnarchen', 'Lautes Geräusch'], style, 80),
        1,
      );
    });

    testWidgets('a word wider than the column shrinks every caption until '
        'it fits', (tester) async {
      await pump(tester);
      final word = gnTextWidth(context, 'Покашливания', style);
      final share = gnWordFit(
        context,
        ['Храп', 'Покашливания'],
        style,
        word - 3,
      );
      expect(share, lessThan(1));
      expect(share, greaterThan(.8));
      expect(
        gnTextWidth(
          context,
          'Покашливания',
          style.copyWith(fontSize: 12 * share),
        ),
        lessThanOrEqualTo(word - 3),
      );
    });

    testWidgets('a word that cannot fit takes the least size', (tester) async {
      await pump(tester);
      expect(gnWordFit(context, ['Покашливания'], style, 20), .8);
    });

    testWidgets('kana and Han may break anywhere', (tester) async {
      await pump(tester);
      expect(gnWordFit(context, ['遅い時間のカフェイン'], style, 40), 1);
    });
  });
}
