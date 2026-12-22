import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_haptics/forge_haptics.dart';
import 'package:good_night/core/design/design.dart';
import 'package:good_night/core/l10n/l10n.dart';
import 'package:good_night/core/widgets/gn_tappable.dart';
import 'package:good_night/core/widgets/widgets.dart';
import 'package:good_night/features/haptics/presentation/haptics.dart';
import 'package:good_night/features/soundscape/domain/soundscape.dart';
import 'package:good_night/features/soundscape/presentation/mix_stage.dart';
import 'package:good_night/features/soundscape/presentation/sound_mix_cubit.dart';
import 'package:good_night/features/soundscape/presentation/sound_mix_widgets.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/soundscape/fakes.dart';
import '_harness.dart';

class _MockCubit extends MockCubit<SoundMixState> implements SoundMixCubit {}

void main() {
  final card = find.byType(GnSnackbar);
  // An animation ends in the first frame past its length.
  const entrance = Duration(milliseconds: 251);
  late ValueNotifier<bool> screenReader;
  late int undone;

  setUp(() {
    screenReader = ValueNotifier(false);
    undone = 0;
  });

  /// The app on [page], 390 × 844 with a 34 high home indicator, under
  /// [keyboard].
  Future<void> open(
    WidgetTester tester,
    Widget page, {
    double keyboard = 0,
    double textScale = 1,
    Locale? locale,
  }) async {
    await loadNunito(tester);
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = const Size(390, 844)
      ..viewPadding = const FakeViewPadding(top: 47, bottom: 34)
      ..padding = FakeViewPadding(top: 47, bottom: keyboard > 0 ? 0 : 34)
      ..viewInsets = FakeViewPadding(bottom: keyboard);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      HapticsScope(
        haptics: Haptics(FakeHapticPlayer()),
        child: ValueListenableBuilder(
          valueListenable: screenReader,
          builder: (context, on, _) => MediaQuery(
            data: MediaQueryData.fromView(tester.view).copyWith(
              accessibleNavigation: on,
              textScaler: TextScaler.linear(textScale),
            ),
            child: MaterialApp(
              theme: gnTheme(),
              locale: locale,
              localizationsDelegates: const [
                AppLocalizations.delegate,
                ...GlobalMaterialLocalizations.delegates,
              ],
              supportedLocales: AppLocalizations.supportedLocales,
              home: page,
            ),
          ),
        ),
      ),
    );
  }

  Future<void> show(
    WidgetTester tester, {
    String message = 'Mix deleted.',
    String? action = 'Undo',
  }) async {
    showGnSnackbar(
      tester.element(find.byType(Scaffold).last),
      message,
      kind: GnSnackbarKind.removal,
      actionLabel: action,
      onAction: action == null ? null : () => undone++,
    );
    await tester.pump();
    await tester.pump(entrance);
  }

  final ring = find.byWidgetPredicate(
    (widget) =>
        widget is CustomPaint &&
        widget.foregroundPainter is SnackbarRingPainter,
  );
  double remaining(WidgetTester tester) =>
      (tester.widget<CustomPaint>(ring.last).foregroundPainter!
              as SnackbarRingPainter)
          .remaining
          .value;

  testWidgets('the action runs and dismisses it', (tester) async {
    await open(tester, const Scaffold());
    await show(tester);
    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();
    expect(undone, 1);
    expect(card, findsNothing);
  });

  testWidgets('without an action it has no ring and stays four seconds', (
    tester,
  ) async {
    await open(tester, const Scaffold());
    await show(tester, action: null);
    expect(ring, findsNothing);
    await tester.pump(const Duration(milliseconds: 3900));
    await tester.pump(const Duration(milliseconds: 90));
    expect(tester.getRect(card).bottom, 844 - 34 - 8);
    await tester.pump(const Duration(milliseconds: 20));
    await tester.pumpAndSettle();
    expect(card, findsNothing);
  });

  testWidgets('the ring runs out as it leaves, each its own', (tester) async {
    await open(tester, const Scaffold());
    await show(tester);
    await show(tester, message: 'Night deleted.');
    expect(find.text('Mix deleted.'), findsOneWidget);
    await tester.pump(const Duration(seconds: 1) - entrance);
    expect(remaining(tester), closeTo(.75, .01));
    await tester.pump(const Duration(milliseconds: 2990));
    expect(remaining(tester), closeTo(0, .01));
    expect(find.text('Mix deleted.'), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 10));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 181));
    await tester.pump();
    expect(find.text('Mix deleted.'), findsNothing);
    expect(find.text('Night deleted.'), findsOneWidget);
    expect(remaining(tester), 1);
    await tester.pump(entrance);
    await tester.pump(const Duration(seconds: 2));
    expect(remaining(tester), closeTo(.5, .01));
  });

  testWidgets('a page opened meanwhile shows the same time left', (
    tester,
  ) async {
    await open(tester, const Scaffold());
    await show(tester);
    await tester.pump(const Duration(seconds: 1));
    Navigator.of(tester.element(find.byType(Scaffold)))
        .push(MaterialPageRoute<void>(builder: (_) => const Scaffold()));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    await tester.pump();
    expect(remaining(tester), closeTo(.5, .01));
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    expect(card, findsNothing);
  });

  group('with a screen reader', () {
    setUp(() => screenReader.value = true);

    testWidgets('one with an action stays, its ring full', (tester) async {
      await open(tester, const Scaffold());
      await show(tester);
      await tester.pump(const Duration(seconds: 10));
      await tester.pump();
      expect(remaining(tester), 1);
      expect(card, findsOneWidget);

      screenReader.value = false;
      await tester.pumpAndSettle();
      expect(card, findsNothing);
    });

    testWidgets('the next one takes its place', (tester) async {
      await open(tester, const Scaffold());
      await show(tester);
      await tester.pump(const Duration(seconds: 10));
      await show(tester, message: 'Mix saved.', action: null);
      expect(find.text('Mix deleted.'), findsNothing);
      expect(find.text('Mix saved.'), findsOneWidget);
      await tester.pump(const Duration(seconds: 4));
      await tester.pumpAndSettle();
      expect(card, findsNothing);
    });

    testWidgets('it is announced and can be dismissed', (tester) async {
      final semantics = tester.ensureSemantics();
      await open(tester, const Scaffold());
      await show(tester);
      final node = tester.getSemantics(
        find.ancestor(of: card, matching: find.byType(Dismissible)).first,
      );
      expect(node, isSemantics(isLiveRegion: true, hasDismissAction: true));
      semantics.dispose();
    });
  });

  testWidgets('a swipe down closes it', (tester) async {
    await open(tester, const Scaffold());
    await show(tester);
    await tester.drag(card, const Offset(0, 120));
    await tester.pumpAndSettle();
    expect(card, findsNothing);
    expect(undone, 0);
  });

  testWidgets('it rises 24 px as it comes and sinks as it goes', (
    tester,
  ) async {
    await open(tester, const Scaffold());
    showGnSnackbar(
      tester.element(find.byType(Scaffold)),
      'Mix saved.',
      kind: GnSnackbarKind.success,
    );
    await tester.pump();
    final from = tester.getRect(card).bottom;
    await tester.pump(entrance);
    expect(tester.getRect(card).bottom, from - 24);
    await tester.pump(const Duration(seconds: 4));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 170));
    expect(tester.getRect(card).bottom, greaterThan(from - 6));
  });

  group('stands', () {
    const button = Key('button');
    Widget controls({double height = 52}) => GnBottomControls(
      child: SizedBox(key: button, height: height, width: 300),
    );
    double gap(WidgetTester tester) =>
        tester.getRect(find.byKey(button)).top - tester.getRect(card).bottom;

    testWidgets("8 px above a page's controls, following them", (tester) async {
      final height = ValueNotifier(52.0);
      await open(
        tester,
        Scaffold(
          body: Column(
            children: [
              const Spacer(),
              ValueListenableBuilder(
                valueListenable: height,
                builder: (_, height, _) =>
                    height == 0 ? const SizedBox() : controls(height: height),
              ),
              const SizedBox(height: 50),
            ],
          ),
        ),
      );
      await show(tester);
      expect(gap(tester), 8);
      height.value = 120;
      await tester.pump();
      await tester.pump();
      await tester.pump(GnMotion.quick);
      expect(gap(tester), 8);
      height.value = 0;
      await tester.pump();
      await tester.pump();
      await tester.pump(GnMotion.quick);
      expect(tester.getRect(card).bottom, 844 - 34 - 8);
    });

    testWidgets('at the bottom while they are scrolled away', (tester) async {
      final scroll = ScrollController();
      addTearDown(scroll.dispose);
      await open(
        tester,
        Scaffold(
          body: SingleChildScrollView(
            controller: scroll,
            child: Column(
              children: [
                const SizedBox(height: 1200),
                controls(),
                const SizedBox(height: 60),
              ],
            ),
          ),
        ),
      );
      await show(tester);
      expect(tester.getRect(card).bottom, 844 - 34 - 8);
      scroll.jumpTo(scroll.position.maxScrollExtent);
      await tester.pump();
      await tester.pump();
      await tester.pump(GnMotion.quick);
      expect(gap(tester), 8);
    });

    testWidgets("at the bottom beside a hidden tab's", (tester) async {
      await open(
        tester,
        Scaffold(
          body: IndexedStack(
            children: [
              const SizedBox.expand(),
              TickerMode(
                enabled: false,
                child: Align(
                  alignment: Alignment.bottomCenter,
                  child: controls(),
                ),
              ),
            ],
          ),
        ),
      );
      await show(tester);
      expect(tester.getRect(card).bottom, 844 - 34 - 8);
    });

    testWidgets('8 px above the keyboard', (tester) async {
      await open(tester, const Scaffold(), keyboard: 336);
      await show(tester);
      expect(tester.getRect(card).bottom, 844 - 336 - 8);
    });

    /// [MixStage] on Night garden, in a page or the mixer's sheet.
    _MockCubit mixer() {
      final cubit = _MockCubit();
      whenListen(
        cubit,
        const Stream<SoundMixState>.empty(),
        initialState: SoundMixState(
          library: testLibrary,
          onDevice: everything,
          mix: SoundMix(theme: nightGarden.id, layers: nightGarden.layers),
        ),
      );
      return cubit;
    }

    testWidgets("clear of the Sounds tab's controls and tab bar", (
      tester,
    ) async {
      await open(
        tester,
        Scaffold(
          bottomNavigationBar: const SizedBox(height: 84),
          body: BlocProvider<SoundMixCubit>.value(
            value: mixer(),
            child: const MixStage(titleTop: 60),
          ),
        ),
      );
      await show(tester);
      final controls = tester.getRect(find.byType(MixControls));
      expect(controls.bottom, 844 - 84);
      expect(tester.getRect(card).bottom, controls.top - 8);
    });

    testWidgets("clear of the mixer sheet's controls, on the sheet alone", (
      tester,
    ) async {
      await open(tester, const Scaffold());
      unawaited(showMixerSheet(tester.element(find.byType(Scaffold)), mixer()));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 600));
      await show(tester);
      expect(card, findsOneWidget);
      final controls = tester.getRect(find.byType(MixControls));
      expect(controls.bottom, 844 - 34);
      expect(tester.getRect(card).bottom, controls.top - 8);
    });
  });

  group('the action', () {
    testWidgets('stands beside the message where it fits', (tester) async {
      await open(tester, const Scaffold());
      await show(tester);
      expect(
        tester.getCenter(find.text('Undo')).dy,
        tester.getCenter(find.text('Mix deleted.')).dy,
      );
      expect(tester.getRect(card).height, 60);
      expect(
        tester
            .getRect(
              find.ancestor(
                of: find.text('Undo'),
                matching: find.byType(GnTappable),
              ),
            )
            .height,
        44,
      );
    });

    testWidgets('drops to its own line where it does not', (tester) async {
      await open(tester, const Scaffold());
      await show(
        tester,
        message: 'That sound could not be downloaded.',
        action: 'Try once more now',
      );
      expect(
        tester.getRect(find.text('Try once more now')).top,
        greaterThan(tester.getRect(find.textContaining('That sound')).bottom),
      );
    });

    for (final locale in const [Locale('en'), Locale('ar')]) {
      testWidgets('is whole at twice the text size in $locale', (tester) async {
        await open(tester, const Scaffold(), textScale: 2, locale: locale);
        await show(
          tester,
          message:
              'That sound could not be downloaded. Check the connection, '
              'then try again.',
          action: 'Try the download again',
        );
        expect(tester.takeException(), isNull);
        final whole = tester.getRect(card);
        for (final text in [
          find.textContaining('That sound'),
          find.text('Try the download again'),
        ]) {
          final rect = tester.getRect(text);
          expect(whole.expandToInclude(rect), whole);
          expect(tester.renderObject<RenderBox>(text).size, rect.size);
        }
        final icon = tester.getCenter(ring);
        final message = tester.getRect(find.textContaining('That sound'));
        expect(
          icon.dx,
          locale.languageCode == 'ar'
              ? greaterThan(message.right)
              : lessThan(message.left),
        );
      });
    }
  });
}
