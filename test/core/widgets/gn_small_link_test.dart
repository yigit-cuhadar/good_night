import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/core/design/design.dart';
import 'package:good_night/core/l10n/l10n.dart';
import 'package:good_night/core/widgets/gn_tappable.dart';
import 'package:good_night/core/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';

import '_harness.dart';

void main() {
  // The links' real face (GnType.button is ExtraBold): the test font's
  // square glyphs are far wider.
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await (FontLoader(GnType.family)..addFont(
          Future.value(
            ByteData.sublistView(
              File('assets/fonts/Nunito-ExtraBold.ttf').readAsBytesSync(),
            ),
          ),
        ))
        .load();
  });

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

  testWidgets("the paywall's four links share one line at 402 pt in English", (
    tester,
  ) async {
    final l10n = lookupAppLocalizations(const Locale('en'));
    final labels = [
      l10n.subscriptionRestore,
      l10n.subscriptionTerms,
      l10n.subscriptionPrivacy,
      l10n.accountSettingsAccount,
    ];
    await tester.pumpWidget(
      gnHarness(
        width: 402,
        GnLinkRow(
          links: [for (final l in labels) GnSmallLink(label: l, onTap: () {})],
        ),
      ),
    );
    final tops = {for (final l in labels) tester.getTopLeft(find.text(l)).dy};
    expect(tops, hasLength(1));
    expect(tester.getSize(find.byType(GnLinkRow)).height, GnHitArea.size);
  });
}
