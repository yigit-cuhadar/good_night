import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/core/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';

import '_harness.dart';

void main() {
  Widget button(String label, void Function(BuildContext) onPressed) => Builder(
    builder: (context) =>
        GnButton(label: label, onPressed: () => onPressed(context)),
  );

  Widget field(String label) => GnTextField(label: label, autofocus: true);

  final probe = find.byKey(const ValueKey('probe'));

  group('OwnKeyboard', () {
    testWidgets('a sheet under a sheet with the keyboard stays as it is; the '
        'one above rises', (tester) async {
      useSmallPhone(tester);
      await tester.pumpWidget(
        gnHarness(
          button(
            'Lower',
            (context) => presentGnSheet<void>(
              context,
              fixed: true,
              builder: (_) => SizedBox.expand(
                key: const ValueKey('probe'),
                child: Center(
                  child: button(
                    'Upper',
                    (context) => presentGnSheet<void>(
                      context,
                      builder: (sheet) => GnBottomSheet(
                        title: 'Name',
                        actionLabel: 'Save',
                        onAction: () => Navigator.pop(sheet),
                        child: field('Name it'),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      final page = find.byType(Scaffold);
      final body = find.byType(Align).first;
      final pageRect = tester.getRect(page);
      final bodyRect = tester.getRect(body);
      await tester.tap(find.text('Lower'));
      await tester.pumpAndSettle();
      final lower = tester.getRect(probe);
      void still() {
        expect(tester.getRect(probe), lower);
        expect(tester.getRect(page), pageRect);
        expect(tester.getRect(body), bodyRect);
      }

      await tester.tap(find.text('Upper'));
      await tester.pumpAndSettle();
      final upper = find.byType(GnBottomSheet);
      expect(tester.getRect(upper).bottom, gnSmallPhone.height);
      for (final height in [90.0, gnKeyboard]) {
        await setKeyboard(tester, height);
        expect(tester.getRect(upper).bottom, gnSmallPhone.height - height);
        still();
      }
      // The keyboard is still up as the sheet goes, and leaves after it.
      Navigator.pop(tester.element(upper));
      await tester.pump();
      still();
      await tester.pumpAndSettle();
      expect(upper, findsNothing);
      still();
      await setKeyboard(tester, 90);
      still();
      await setKeyboard(tester, 0);
      still();
    });

    testWidgets("a page's field low in its list scrolls above the keyboard", (
      tester,
    ) async {
      useSmallPhone(tester);
      await tester.pumpWidget(
        gnHarness(
          ListView(
            children: const [
              SizedBox(height: 540),
              GnTextField(label: 'Low'),
              SizedBox(height: 200),
            ],
          ),
        ),
      );
      final low = find.byType(EditableText);
      await tester.tap(low);
      await setKeyboard(tester, gnKeyboard);
      await tester.pumpAndSettle();
      expect(
        tester.getRect(low).bottom,
        lessThan(gnSmallPhone.height - gnKeyboard),
      );
    });

    testWidgets('a page whose field lost the focus follows the keyboard '
        'down', (tester) async {
      useSmallPhone(tester);
      await tester.pumpWidget(gnHarness(field('Mine')));
      final body = find.byType(Align).first;
      double bottom() => tester.getRect(body).bottom;
      await setKeyboard(tester, gnKeyboard);
      expect(bottom(), gnSmallPhone.height - gnKeyboard);
      FocusManager.instance.primaryFocus!.unfocus();
      await tester.pumpAndSettle();
      expect(bottom(), gnSmallPhone.height - gnKeyboard);
      for (final height in [100.0, 0.0]) {
        await setKeyboard(tester, height);
        expect(bottom(), gnSmallPhone.height - height);
      }
    });

    testWidgets('a page makes room for its own field, and again once a '
        'dialog with its own is gone', (tester) async {
      useSmallPhone(tester);
      await tester.pumpWidget(
        gnHarness(
          Column(
            children: [
              field('Mine'),
              button(
                'Ask',
                (context) => presentGnDialog<void>(
                  context,
                  builder: (dialog) => GnDialog(
                    title: 'Theirs',
                    message: 'Words.',
                    field: field('Theirs'),
                    actions: [
                      GnButton(
                        label: 'Done',
                        onPressed: () => Navigator.pop(dialog),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      );
      final body = find.byType(Align).first;
      double bottom() => tester.getRect(body).bottom;
      await setKeyboard(tester, gnKeyboard);
      expect(bottom(), gnSmallPhone.height - gnKeyboard);
      // Down as the dialog comes, up for its field.
      await tester.tap(find.text('Ask'));
      await tester.pumpAndSettle();
      await setKeyboard(tester, 0);
      expect(bottom(), gnSmallPhone.height);
      await setKeyboard(tester, gnKeyboard);
      expect(bottom(), gnSmallPhone.height);
      // The page's field takes the focus back, and the keyboard with it.
      Navigator.pop(tester.element(find.byType(GnDialog)));
      await tester.pumpAndSettle();
      expect(bottom(), gnSmallPhone.height - gnKeyboard);
    });
  });
}
