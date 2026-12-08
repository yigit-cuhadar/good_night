import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/core/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';

import '_harness.dart';

void main() {
  group('GnChoiceList', () {
    const options = [
      GnChoiceOption(value: 'a', label: 'Alpha'),
      GnChoiceOption(value: 'b', label: 'Beta'),
      GnChoiceOption(value: 'c', label: 'Gamma', enabled: false),
    ];

    testWidgets('single picks one and keeps a picked row picked', (
      tester,
    ) async {
      final chosen = <String>[];
      await tester.pumpWidget(
        gnHarness(
          GnChoiceList<String>.single(
            options: options,
            value: 'a',
            onChanged: chosen.add,
          ),
        ),
      );
      await tester.tap(find.text('Alpha'));
      expect(chosen, isEmpty);
      await tester.tap(find.text('Beta'));
      expect(chosen, ['b']);
    });

    testWidgets('multi toggles each row', (tester) async {
      final sets = <Set<String>>[];
      await tester.pumpWidget(
        gnHarness(
          GnChoiceList<String>.multi(
            options: options,
            values: const {'a'},
            onChanged: sets.add,
          ),
        ),
      );
      await tester.tap(find.text('Beta'));
      await tester.tap(find.text('Alpha'));
      expect(sets, [
        {'a', 'b'},
        <String>{},
      ]);
    });

    testWidgets('a disabled row ignores taps', (tester) async {
      final chosen = <String>[];
      await tester.pumpWidget(
        gnHarness(
          GnChoiceList<String>.single(
            options: options,
            value: null,
            onChanged: chosen.add,
          ),
        ),
      );
      await tester.tap(find.text('Gamma'));
      expect(chosen, isEmpty);
    });

    testWidgets('a detail shows beside the label and a tap on it picks', (
      tester,
    ) async {
      var taps = 0;
      await tester.pumpWidget(
        gnHarness(
          GnChoice(
            label: '30 min before',
            detail: '22:00',
            picked: false,
            onTap: () => taps++,
          ),
        ),
      );
      expect(find.text('30 min before'), findsOneWidget);
      await tester.tap(find.text('22:00'));
      expect(taps, 1);
    });
  });

  group('GnNotificationsOffLine', () {
    testWidgets('says why and Turn on calls back', (tester) async {
      var turnOns = 0;
      await tester.pumpWidget(
        gnHarness(
          GnNotificationsOffLine(
            message: "Notifications are off: the reminder can't show.",
            onTurnOn: () => turnOns++,
          ),
        ),
      );
      expect(
        find.text("Notifications are off: the reminder can't show."),
        findsOneWidget,
      );
      await tester.tap(find.text('Turn on'));
      expect(turnOns, 1);
    });

    testWidgets('without a callback, Turn on does nothing', (tester) async {
      await tester.pumpWidget(
        gnHarness(const GnNotificationsOffLine(message: 'Off', onTurnOn: null)),
      );
      await tester.tap(find.text('Turn on'));
    });
  });

  group('GnSwitch', () {
    testWidgets('toggles', (tester) async {
      bool? next;
      await tester.pumpWidget(
        gnHarness(GnSwitch(value: false, onChanged: (v) => next = v)),
      );
      await tester.tap(find.byType(GnSwitch));
      expect(next, isTrue);
    });

    testWidgets('ignores taps when disabled', (tester) async {
      await tester.pumpWidget(
        gnHarness(const GnSwitch(value: true, onChanged: null)),
      );
      await tester.tap(find.byType(GnSwitch));
      final data = tester.getSemantics(find.byType(GnSwitch));
      expect(data.flagsCollection.isEnabled.toBoolOrNull(), isFalse);
    });

    testWidgets('is a toggle for assistive tech', (tester) async {
      final handle = tester.ensureSemantics();
      await tester.pumpWidget(
        gnHarness(
          GnSwitch(value: true, onChanged: (_) {}, semanticLabel: 'Reminder'),
        ),
      );
      expect(
        tester.getSemantics(find.byType(GnSwitch)),
        matchesSemantics(
          label: 'Reminder',
          hasToggledState: true,
          isToggled: true,
          hasEnabledState: true,
          isEnabled: true,
          hasTapAction: true,
        ),
      );
      handle.dispose();
    });
  });

  testWidgets('GnSegmented reports taps', (tester) async {
    String? chosen;
    await tester.pumpWidget(
      gnHarness(
        GnSegmented<String>(
          options: const {'phone': 'Phone', 'watch': 'Watch', 'both': 'Both'},
          value: 'watch',
          onChanged: (v) => chosen = v,
        ),
      ),
    );
    await tester.tap(find.text('Both'));
    expect(chosen, 'both');
  });

  group('GnTextField', () {
    testWidgets('shows the error message instead of the note', (tester) async {
      await tester.pumpWidget(
        gnHarness(
          const GnTextField(
            label: 'Email',
            message: 'A note',
            errorText: 'Enter a full email address.',
          ),
        ),
      );
      expect(find.text('Enter a full email address.'), findsOneWidget);
      expect(find.text('A note'), findsNothing);
    });

    testWidgets('reports typing and shows the hint when empty', (tester) async {
      String? typed;
      await tester.pumpWidget(
        gnHarness(
          GnTextField(
            label: 'Email',
            hint: 'you@example.com',
            onChanged: (v) => typed = v,
          ),
        ),
      );
      expect(find.text('you@example.com'), findsOneWidget);
      await tester.enterText(find.byType(TextField), 'sam@');
      expect(typed, 'sam@');
    });

    testWidgets('several lines wrap and keep a new line', (tester) async {
      String? typed;
      await tester.pumpWidget(
        gnHarness(
          GnTextField(label: 'Message', lines: 7, onChanged: (v) => typed = v),
        ),
      );
      final field = tester.widget<TextField>(find.byType(TextField));
      expect((field.minLines, field.maxLines), (7, 7));
      await tester.enterText(find.byType(TextField), 'One\nTwo');
      expect(typed, 'One\nTwo');
    });

    testWidgets('disabled shows its reason and takes no input', (tester) async {
      await tester.pumpWidget(
        gnHarness(
          const GnTextField(
            label: 'Email',
            enabled: false,
            message: 'Linked to Apple.',
          ),
        ),
      );
      expect(find.text('Linked to Apple.'), findsOneWidget);
      expect(tester.widget<TextField>(find.byType(TextField)).enabled, isFalse);
    });
  });
}
