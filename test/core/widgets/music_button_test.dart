import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/core/widgets/widgets.dart';

import '_harness.dart';

void main() {
  test('a bar rises from 35% to full and back, each ahead of the last', () {
    expect(musicBarAt(0, 0), closeTo(.35, 1e-9));
    expect(musicBarAt(0, .5), closeTo(1, 1e-9));
    expect(musicBarAt(0, .25), closeTo(.675, 1e-9));
    expect(musicBarAt(1, 0), closeTo(musicBarAt(0, .35), 1e-9));
    expect(musicBarAt(2, .3), closeTo(musicBarAt(0, 0), 1e-9));
  });

  testWidgets('taps, and names what a tap does', (tester) async {
    var taps = 0;
    await tester.pumpWidget(
      gnHarness(
        GnMusicButton(playing: true, muted: false, onPressed: () => taps++),
      ),
    );
    await tester.tap(find.bySemanticsLabel('Mute music'));
    expect(taps, 1);

    await tester.pumpWidget(
      gnHarness(
        GnMusicButton(playing: false, muted: true, onPressed: () => taps++),
      ),
    );
    await tester.pump(GnMusicButton.fade);
    expect(find.bySemanticsLabel('Play music'), findsOneWidget);
  });
}
