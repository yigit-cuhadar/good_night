import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/core/design/design.dart';
import 'package:good_night/core/widgets/widgets.dart';

import '_harness.dart';

void main() {
  // The real faces: the test font's square glyphs are far wider.
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    final loader = FontLoader(GnType.family);
    for (final face in ['Regular', 'SemiBold', 'Bold', 'ExtraBold']) {
      loader.addFont(
        Future.value(
          ByteData.sublistView(
            File('assets/fonts/Nunito-$face.ttf').readAsBytesSync(),
          ),
        ),
      );
    }
    await loader.load();
  });

  testWidgets('a chip too long for the name\'s line goes under it, '
      'without overflowing at 402 pt', (tester) async {
    await tester.pumpWidget(
      gnHarness(
        GnPlanOption(
          name: 'Vuosi',
          chip: 'Tervetuloa takaisin · 1 kuukausi ilmaiseksi',
          price: r'$39.99/v · 3,33 $/kk',
          picked: true,
          onTap: () {},
        ),
      ),
    );

    expect(tester.takeException(), isNull);
    final name = tester.getRect(find.text('Vuosi'));
    final chip = tester.getRect(
      find.text('Tervetuloa takaisin · 1 kuukausi ilmaiseksi'),
    );
    expect(chip.top, greaterThan(name.bottom));
  });
}
