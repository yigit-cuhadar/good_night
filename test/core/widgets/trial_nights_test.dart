import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/core/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';

import '_harness.dart';

void main() {
  Widget nights({required ({int moon, String label})? bell}) => MediaQuery(
    data: const MediaQueryData(textScaler: TextScaler.linear(2)),
    child: TrialNights(
      nights: 7,
      lit: 7,
      first: 'Сегодня ночью',
      bell: bell,
      last: 'Ночь 7',
      semanticLabel:
          '7 free nights, starting tonight, with a reminder on '
          'night 6.',
    ),
  );

  testWidgets('long labels at twice the text fit a 375 pt screen', (
    tester,
  ) async {
    await tester.pumpWidget(
      gnHarness(nights(bell: (moon: 5, label: 'Ночь 6')), width: 339),
    );
    expect(tester.takeException(), isNull);
    expect(find.text('Ночь 6'), findsOneWidget);
    await tester.pumpWidget(gnHarness(nights(bell: null), width: 339));
    expect(tester.takeException(), isNull);
  });

  testWidgets('reads as one sentence', (tester) async {
    final semantics = tester.ensureSemantics();
    await tester.pumpWidget(
      gnHarness(nights(bell: (moon: 5, label: 'Ночь 6'))),
    );
    expect(
      find.bySemanticsLabel(
        '7 free nights, starting tonight, with a reminder on night 6.',
      ),
      findsOneWidget,
    );
    expect(find.bySemanticsLabel('Ночь 6'), findsNothing);
    semantics.dispose();
  });
}
