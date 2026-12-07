import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:good_night/core/design/design.dart';
import 'package:good_night/core/widgets/widgets.dart';

import '_harness.dart';

const _rows = [
  StoryRow(icon: GnIcons.movement, title: 'What we process', body: 'a'),
  StoryRow(icon: GnIcons.lock, title: 'Where it goes', body: 'b'),
  StoryRow(icon: GnIcons.insights, title: 'Anonymous usage', body: 'c'),
];

void main() {
  test('rows come 1.6 s apart and the ask 1.4 s after the last', () {
    expect(storyRowStart(0), .5);
    expect(storyRowStart(2), closeTo(3.7, 1e-5));
    expect(storyToldAt(3), closeTo(5.1, 1e-5));
  });

  test('a refused picture stays lit 0.9 s, then dims by 2.1 s', () {
    expect(vignetteDimAt(.9), 0);
    expect(vignetteDimAt(1.5), inExclusiveRange(0, 1));
    expect(vignetteDimAt(2.1), 1);
  });

  testWidgets('the story says it is told once its rows have appeared', (
    tester,
  ) async {
    var told = 0;
    await tester.pumpWidget(
      gnHarness(StoryRows(rows: _rows, onTold: () => told++)),
    );
    await tester.pump(const Duration(milliseconds: 5000));
    expect(told, 0);
    await tester.pump(const Duration(milliseconds: 200));
    expect(told, 1);
    await tester.pump(const Duration(seconds: 2));
    expect(told, 1);
  });

  test('the shackle drops 7 px 1.25-1.9 s after agreeing', () {
    expect(consentShackleAt(0), -7);
    expect(consentShackleAt(1.25), -7);
    expect(consentShackleAt(1.6), inExclusiveRange(-7, 0));
    expect(consentShackleAt(1.9), closeTo(0, 1e-5));
    expect(consentShackleAt(4.5), closeTo(0, 1e-5));
  });

  group('PermissionVignette', () {
    Widget nudge({String? refused}) => gnHarness(
      PermissionVignette(
        PermissionPicture.bedtimeNudge,
        time: '22:30',
        refused: refused,
      ),
    );

    double chipOpacity(WidgetTester tester) => tester
        .widget<Opacity>(
          find
              .ancestor(
                of: find.text('Bedtime nudge off'),
                matching: find.byType(Opacity),
              )
              .first,
        )
        .opacity;

    testWidgets('a refusal shows its chip once the picture has dimmed', (
      tester,
    ) async {
      await tester.pumpWidget(nudge());
      expect(find.text('Bedtime nudge off'), findsNothing);

      await tester.pumpWidget(nudge(refused: 'Bedtime nudge off'));
      await tester.pump(const Duration(milliseconds: 800));
      expect(chipOpacity(tester), 0);
      await tester.pump(const Duration(milliseconds: 1400));
      expect(chipOpacity(tester), 1);
      expect(find.bySemanticsLabel('Bedtime nudge off'), findsOneWidget);

      await tester.pumpWidget(nudge());
      await tester.pump();
      expect(find.text('Bedtime nudge off'), findsNothing);
    });

    testWidgets('agreeing after the story keeps drawing', (tester) async {
      Widget consent({required bool agreed}) => gnHarness(
        PermissionVignette(PermissionPicture.consent, agreed: agreed),
      );
      await tester.pumpWidget(consent(agreed: false));
      await tester.pump(const Duration(seconds: 3));
      await tester.pumpWidget(consent(agreed: true));
      await tester.pump(const Duration(seconds: 2));
      expect(tester.takeException(), isNull);
    });
  });
}
