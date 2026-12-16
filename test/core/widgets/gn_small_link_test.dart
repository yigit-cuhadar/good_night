import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/core/widgets/widgets.dart';

import '_harness.dart';

void main() {
  testWidgets('a tap calls onTap; without one it is disabled', (tester) async {
    var taps = 0;
    await tester.pumpWidget(
      gnHarness(GnSmallLink(label: 'Account', onTap: () => taps++)),
    );
    await tester.tap(find.text('Account'));
    expect(taps, 1);

    await tester.pumpWidget(
      gnHarness(const GnSmallLink(label: 'Restore', onTap: null)),
    );
    await tester.tap(find.text('Restore'), warnIfMissed: false);
    expect(taps, 1);
  });
}
