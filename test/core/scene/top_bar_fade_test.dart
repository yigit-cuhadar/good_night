import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/core/scene/top_bar_fade.dart';
import 'package:good_night/core/widgets/gn_tappable.dart';
import 'package:material_ui/material_ui.dart';

import '../widgets/_harness.dart';

void main() {
  Future<Size> fadeUnder(WidgetTester tester, double safeTop) async {
    await tester.pumpWidget(
      gnHarness(
        Builder(
          builder: (context) => MediaQuery(
            data: MediaQuery.of(context)
                .copyWith(padding: EdgeInsets.only(top: safeTop)),
            child: const TopBarFade(),
          ),
        ),
      ),
    );
    return tester.getSize(find.byType(TopBarFade));
  }

  testWidgets('covers the bar and a little below it on every safe area', (
    tester,
  ) async {
    for (final top in [0.0, 47.0, 62.0]) {
      final size = await fadeUnder(tester, top);
      expect(size.height, top + 6 + GnHitArea.size + TopBarFade.below);
    }
  });

  testWidgets('lets taps through to the scene', (tester) async {
    var taps = 0;
    await tester.pumpWidget(
      gnHarness(
        Stack(
          children: [
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => taps++,
              child: const SizedBox(width: 358, height: 200),
            ),
            const TopBarFade(),
          ],
        ),
      ),
    );
    await tester.tapAt(
      tester.getTopLeft(find.byType(TopBarFade)) + const Offset(20, 20),
    );
    expect(taps, 1);
  });
}
