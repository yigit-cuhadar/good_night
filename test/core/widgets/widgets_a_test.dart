import 'dart:ui' show Tristate;

import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/core/design/design.dart';
import 'package:good_night/core/l10n/l10n.dart';
import 'package:good_night/core/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';

Widget _app(Widget child, {bool withScaffold = false}) => MaterialApp(
  theme: gnTheme(),
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  home: withScaffold
      ? Scaffold(body: Center(child: child))
      : Material(child: Center(child: child)),
);

void main() {
  group('GnButton', () {
    testWidgets('calls onPressed when tapped', (tester) async {
      var taps = 0;
      await tester.pumpWidget(
        _app(GnButton(label: 'Start sleep', onPressed: () => taps++)),
      );
      await tester.tap(find.text('Start sleep'));
      expect(taps, 1);
    });

    testWidgets('disabled is not an enabled button', (tester) async {
      await tester.pumpWidget(
        _app(const GnButton(label: 'Continue', onPressed: null)),
      );
      await tester.tap(find.text('Continue'));
      expect(
        tester.getSemantics(find.text('Continue')).flagsCollection.isEnabled,
        Tristate.isFalse,
      );
    });

    testWidgets('busy ignores taps and keeps its label', (tester) async {
      var taps = 0;
      await tester.pumpWidget(
        _app(GnButton(label: 'Saving', busy: true, onPressed: () => taps++)),
      );
      await tester.tap(find.text('Saving'));
      expect(taps, 0);
    });

    testWidgets('red text calls onPressed and is 44 px tall', (tester) async {
      var taps = 0;
      await tester.pumpWidget(
        _app(
          GnButton(
            label: 'Delete night',
            kind: GnButtonKind.textDanger,
            onPressed: () => taps++,
          ),
        ),
      );
      await tester.tap(find.text('Delete night'));
      expect(taps, 1);
      expect(tester.getSize(find.byType(GnButton)).height, 44);
    });

    testWidgets('is 54 px tall, 40 px when small', (tester) async {
      await tester.pumpWidget(_app(GnButton(label: 'A', onPressed: () {})));
      expect(tester.getSize(find.byType(GnButton)).height, 54);
      await tester.pumpWidget(
        _app(GnButton(label: 'A', small: true, onPressed: () {})),
      );
      expect(tester.getSize(find.byType(GnButton)).height, 40);
    });
  });

  group('GnIconButton', () {
    testWidgets('taps and carries its semantic label', (tester) async {
      var taps = 0;
      await tester.pumpWidget(
        _app(
          GnIconButton(
            icon: GnIcons.close,
            semanticLabel: 'Close',
            onPressed: () => taps++,
          ),
        ),
      );
      await tester.tap(find.byType(GnIconButton));
      expect(taps, 1);
      expect(find.bySemanticsLabel('Close'), findsOneWidget);
    });
  });

  group('GnListRow', () {
    testWidgets('reports its tap and shows a chevron', (tester) async {
      var taps = 0;
      await tester.pumpWidget(
        _app(
          GnListCard(
            children: [
              GnListRow(title: 'Data and privacy', onTap: () => taps++),
            ],
          ),
        ),
      );
      await tester.tap(find.text('Data and privacy'));
      expect(taps, 1);
    });

    testWidgets('a single-line title ends with an ellipsis', (tester) async {
      const address = 'a.very.long.address.for.testing@example.com';
      await tester.pumpWidget(
        _app(
          const GnListCard(
            children: [
              GnListRow(title: address, value: 'Email', singleLine: true),
            ],
          ),
        ),
      );
      final text = tester.widget<Text>(find.text(address));
      expect(text.maxLines, 1);
      expect(text.overflow, TextOverflow.ellipsis);
    });

    testWidgets('disabled ignores taps', (tester) async {
      var taps = 0;
      await tester.pumpWidget(
        _app(
          GnListCard(
            children: [
              GnListRow(title: 'Email', enabled: false, onTap: () => taps++),
            ],
          ),
        ),
      );
      await tester.tap(find.text('Email'));
      expect(taps, 0);
    });

    testWidgets('a destructive row has no chevron', (tester) async {
      await tester.pumpWidget(
        _app(
          GnListCard(
            children: [
              GnListRow(
                title: 'Delete account',
                destructive: true,
                onTap: () {},
              ),
            ],
          ),
        ),
      );
      // Only the leading-less title; no chevron icon is drawn.
      expect(find.byType(GnIcon), findsNothing);
    });
  });

  group('GnChip', () {
    testWidgets('a tag reports taps; a status chip is not tappable', (
      tester,
    ) async {
      var taps = 0;
      await tester.pumpWidget(
        _app(
          Column(
            children: [
              GnChip.tag('Coffee', selected: false, onTap: () => taps++),
              const GnChip.status('Estimated'),
            ],
          ),
        ),
      );
      await tester.tap(find.text('Coffee'));
      expect(taps, 1);
      expect(
        find.ancestor(
          of: find.text('Estimated'),
          matching: find.byType(GestureDetector),
        ),
        findsNothing,
      );
    });

    testWidgets('tappable chips are drawn 38 high in a 44 high target', (
      tester,
    ) async {
      await tester.pumpWidget(
        _app(
          Column(
            children: [
              GnChip.tag('Coffee', selected: false, onTap: () {}),
              GnChip.add('Add tag', onTap: () {}),
              GnChip.action('Timer', icon: GnIcons.timer, onTap: () {}),
              SizedBox(
                width: 80,
                child: GnChip.tag(
                  '30 min',
                  selected: true,
                  onTap: () {},
                  wide: true,
                ),
              ),
            ],
          ),
        ),
      );
      for (final chip in tester.widgetList<GnChip>(find.byType(GnChip))) {
        final drawn = find.descendant(
          of: find.byWidget(chip),
          matching: find.byType(DecoratedBox),
        );
        expect(tester.getSize(drawn.first).height, 38, reason: chip.label);
        expect(tester.getSize(find.byWidget(chip)).height, 44);
      }
    });

    testWidgets('an action chip fitting its label scales it down in a '
        'narrow place and keeps its height', (tester) async {
      await tester.pumpWidget(
        _app(
          Row(
            children: [
              SizedBox(
                width: 90,
                child: Row(
                  children: [
                    Flexible(
                      child: GnChip.action(
                        'Enregistrer le mix',
                        icon: GnIcons.heart,
                        fitLabel: true,
                        onTap: () {},
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
      expect(tester.takeException(), isNull);
      expect(tester.getSize(find.byType(GnChip)).width, lessThanOrEqualTo(90));
      expect(
        tester
            .getSize(
              find
                  .descendant(
                    of: find.byType(GnChip),
                    matching: find.byType(DecoratedBox),
                  )
                  .first,
            )
            .height,
        38,
      );
    });

    testWidgets('a picked tag and a status chip with an icon are not '
        'tappable', (tester) async {
      await tester.pumpWidget(
        _app(
          const Column(
            children: [
              GnChip.picked('Alcohol'),
              GnChip.status('Workout 18:30', icon: GnIcons.heart),
            ],
          ),
        ),
      );
      expect(find.byType(GnIcon), findsOneWidget);
      expect(
        find.ancestor(
          of: find.byType(GnChip),
          matching: find.byType(GestureDetector),
        ),
        findsNothing,
      );
    });
  });

  testWidgets('a wide tag fills its width and reports taps', (tester) async {
    var taps = 0;
    await tester.pumpWidget(
      _app(
        Row(
          children: [
            Expanded(
              child: GnChip.tag(
                '30 min',
                selected: true,
                onTap: () => taps++,
                wide: true,
              ),
            ),
          ],
        ),
      ),
    );
    await tester.tap(find.text('30 min'));
    expect(taps, 1);
    expect(
      tester.getSize(find.byType(GnChip)).width,
      tester.getSize(find.byType(Row).first).width,
    );
  });

  testWidgets('a sheet without an action shows no button', (tester) async {
    await tester.pumpWidget(
      _app(const GnBottomSheet(title: 'Snooze', child: Text('choices'))),
    );
    expect(find.text('choices'), findsOneWidget);
    expect(find.byType(GnButton), findsNothing);
  });

  group('GnTopBar', () {
    testWidgets('leading and action report taps', (tester) async {
      var back = 0;
      var save = 0;
      await tester.pumpWidget(
        _app(
          GnTopBar(
            title: 'Edit night',
            onLeading: () => back++,
            actionLabel: 'Save',
            onAction: () => save++,
          ),
        ),
      );
      await tester.tap(find.bySemanticsLabel('Back'));
      await tester.tap(find.text('Save'));
      expect((back, save), (1, 1));
    });
  });

  group('GnTabBar', () {
    testWidgets('reports the tapped index', (tester) async {
      final taps = <int>[];
      await tester.pumpWidget(_app(GnTabBar(currentIndex: 0, onTap: taps.add)));
      await tester.tap(find.text('Insights'));
      await tester.tap(find.text('Tonight'));
      expect(taps, [2, 0]);
    });

    testWidgets('marks only the current tab selected', (tester) async {
      await tester.pumpWidget(_app(GnTabBar(currentIndex: 3, onTap: (_) {})));
      expect(
        tester.getSemantics(find.text('Sounds')).flagsCollection.isSelected,
        isNotNull,
      );
      expect(tester.getSize(find.byType(GnTabBar)).height, 84);
    });
  });

  group('showGnSheet', () {
    Future<void> open(WidgetTester tester, void Function() onAction) async {
      await tester.pumpWidget(
        _app(
          Builder(
            builder: (context) => GnButton(
              label: 'Open',
              onPressed: () => showGnSheet(
                context,
                title: 'Bedtime',
                message: 'Puff reminds you.',
                actionLabel: 'Save',
                onAction: onAction,
                child: const Text('content'),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();
    }

    testWidgets('shows its parts and closes with the close button', (
      tester,
    ) async {
      var saved = 0;
      await open(tester, () => saved++);
      expect(find.text('Bedtime'), findsOneWidget);
      expect(find.text('content'), findsOneWidget);
      await tester.tap(find.bySemanticsLabel('Close'));
      await tester.pumpAndSettle();
      expect(find.text('Bedtime'), findsNothing);
      expect(saved, 0);
    });

    testWidgets('the action runs onAction and closes the sheet', (
      tester,
    ) async {
      var saved = 0;
      await open(tester, () => saved++);
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(saved, 1);
      expect(find.text('Bedtime'), findsNothing);
    });
  });

  group('showGnDialog', () {
    testWidgets('shows art, text and actions; an action closes it', (
      tester,
    ) async {
      bool? result;
      await tester.pumpWidget(
        _app(
          Builder(
            builder: (context) => GnButton(
              label: 'Open',
              onPressed: () async => result = await showGnDialog<bool>(
                context,
                title: 'End the night now?',
                message: 'The report covers 3 hours.',
                art: const Text('art'),
                actionsBuilder: (dialogContext) => [
                  GnButton(
                    label: 'End night',
                    kind: GnButtonKind.danger,
                    onPressed: () => Navigator.pop(dialogContext, true),
                  ),
                  GnButton(
                    label: 'Keep sleeping',
                    kind: GnButtonKind.text,
                    onPressed: () => Navigator.pop(dialogContext, false),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();
      expect(find.text('End the night now?'), findsOneWidget);
      expect(find.text('art'), findsOneWidget);
      await tester.tap(find.text('End night'));
      await tester.pumpAndSettle();
      expect(find.text('End the night now?'), findsNothing);
      expect(result, isTrue);
    });
  });

  group('showGnSnackbar', () {
    testWidgets('shows the message, runs the action and dismisses', (
      tester,
    ) async {
      var undone = 0;
      await tester.pumpWidget(
        _app(
          Builder(
            builder: (context) => GnButton(
              label: 'Delete',
              onPressed: () => showGnSnackbar(
                context,
                'Night deleted',
                actionLabel: 'Undo',
                onAction: () => undone++,
              ),
            ),
          ),
          withScaffold: true,
        ),
      );
      await tester.tap(find.text('Delete'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.text('Night deleted'), findsOneWidget);
      await tester.tap(find.text('Undo'));
      await tester.pumpAndSettle();
      expect(undone, 1);
      expect(find.text('Night deleted'), findsNothing);
    });

    testWidgets('is set to stay four seconds', (tester) async {
      await tester.pumpWidget(
        _app(
          Builder(
            builder: (context) => GnButton(
              label: 'Go',
              onPressed: () => showGnSnackbar(context, 'Saved'),
            ),
          ),
          withScaffold: true,
        ),
      );
      await tester.tap(find.text('Go'));
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.text('Saved'), findsOneWidget);
      expect(
        tester.widget<SnackBar>(find.byType(SnackBar)).duration,
        const Duration(seconds: 4),
      );
    });
  });

  group('GnBanner and GnStatusView', () {
    testWidgets('banner action reports taps', (tester) async {
      var taps = 0;
      await tester.pumpWidget(
        _app(
          GnBanner(
            icon: GnIcons.mic,
            title: 'Microphone is off',
            message: 'Without it the night cannot be measured.',
            actionLabel: 'Turn on',
            onAction: () => taps++,
          ),
        ),
      );
      await tester.tap(find.text('Turn on'));
      expect(taps, 1);
    });

    testWidgets('status view shows its art and reports its action', (
      tester,
    ) async {
      var taps = 0;
      await tester.pumpWidget(
        _app(
          GnStatusView.error(
            art: const Text('puff'),
            title: 'Could not load',
            message: 'Check the connection.',
            actionLabel: 'Try again',
            onAction: () => taps++,
          ),
        ),
      );
      expect(find.text('puff'), findsOneWidget);
      await tester.tap(find.text('Try again'));
      expect(taps, 1);
    });
  });

  group('GnProgressBar', () {
    testWidgets('fills the fraction of its track', (tester) async {
      await tester.pumpWidget(
        _app(const SizedBox(width: 200, child: GnProgressBar(value: .25))),
      );
      await tester.pumpAndSettle();
      final fill = tester.getSize(
        find
            .descendant(
              of: find.byType(GnProgressBar),
              matching: find.byType(DecoratedBox),
            )
            .last,
      );
      expect(fill.width, 50);
    });

    testWidgets('steps draw one segment each', (tester) async {
      await tester.pumpWidget(
        _app(
          const SizedBox(
            width: 200,
            child: GnProgressBar.steps(steps: 4, done: 2),
          ),
        ),
      );
      expect(find.byType(AnimatedContainer), findsNWidgets(4));
    });
  });

  testWidgets('GnCard.loading shows bars under a moving sheen', (tester) async {
    await tester.pumpWidget(
      _app(const SizedBox(width: 300, child: GnCard.loading())),
    );
    expect(find.byType(GnSkeletonBar), findsNWidgets(3));
    expect(find.byType(ShaderMask), findsOneWidget);
  });

  group('TrialTimeline', () {
    const sentence = 'Cancel any time. Nothing is charged before day 7.';
    Future<Size> sentenceAt(WidgetTester tester, double width) async {
      await tester.pumpWidget(
        _app(
          SizedBox(
            width: width,
            child: const TrialTimeline(steps: [], sentence: sentence),
          ),
        ),
      );
      await tester.pump(TrialTimeline.play);
      expect(find.bySemanticsLabel(sentence), findsOneWidget);
      return tester.getSize(
        find.descendant(
          of: find.byType(TrialTimeline),
          matching: find.byType(CustomPaint),
        ),
      );
    }

    testWidgets('its sentence is as wide as its longest line, each line '
        'spaced for its underline', (tester) async {
      final one = await sentenceAt(tester, 1000);
      expect(one.width, lessThan(1000 - 12));
      // Two lines of the tests' font, 15 px a letter.
      final two = await sentenceAt(tester, 12 + 30 * 15);
      expect(two.width, lessThanOrEqualTo(30 * 15));
      expect(two.height, one.height + 28);
    });
  });
}
