import 'package:flutter_test/flutter_test.dart';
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
}
