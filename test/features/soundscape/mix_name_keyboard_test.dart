import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_haptics/forge_haptics.dart';
import 'package:go_router/go_router.dart';
import 'package:good_night/app/app_shell.dart';
import 'package:good_night/core/design/design.dart';
import 'package:good_night/core/l10n/l10n.dart';
import 'package:good_night/core/widgets/widgets.dart';
import 'package:good_night/features/analytics/domain/analytics.dart';
import 'package:good_night/features/haptics/presentation/haptics.dart';
import 'package:good_night/features/soundscape/domain/soundscape.dart';
import 'package:good_night/features/soundscape/presentation/night_sounds_card.dart';
import 'package:good_night/features/soundscape/presentation/sound_mix_cubit.dart';
import 'package:good_night/features/soundscape/presentation/sound_mix_widgets.dart';
import 'package:good_night/features/soundscape/presentation/sounds_page.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

import '../../core/widgets/_harness.dart';
import 'fakes.dart';

class _MockCubit extends MockCubit<SoundMixState> implements SoundMixCubit {}

const _garden = SoundMix(
  theme: 'night_garden',
  layers: [
    SoundMixLayer(id: 'garden_pad', volume: .8),
    SoundMixLayer(id: 'crickets', volume: .4),
  ],
);

/// Naming a mix on the mixer, from both ways to it: the keyboard moves the
/// dialog alone.
void main() {
  setUp(() {
    sl.registerFactoryParam<SoundMixCubit, SoundPlace, void>((_, _) {
      final cubit = _MockCubit();
      when(cubit.load).thenAnswer((_) async {});
      when(cubit.roomToSave).thenReturn(true);
      whenListen(
        cubit,
        const Stream<SoundMixState>.empty(),
        initialState: SoundMixState(
          library: testLibrary,
          onDevice: everything,
          mix: _garden,
          mixes: [
            NamedMix(
              id: 'a',
              name: 'Rainy tent',
              mix: _garden,
              createdAt: DateTime(2026),
            ),
          ],
        ),
      );
      return cubit;
    });
  });
  tearDown(sl.reset);

  /// The app's shell on the Sounds tab, with a page like Night setup to
  /// push over it.
  Future<void> open(WidgetTester tester, {double textScale = 1}) async {
    useSmallPhone(tester);
    await loadNunito(tester);
    final router = GoRouter(
      initialLocation: '/sounds',
      routes: [
        StatefulShellRoute.indexedStack(
          builder: (_, _, shell) => AppShell(shell: shell),
          branches: [
            for (final path in ['/', '/journal', '/insights', '/sounds'])
              StatefulShellBranch(
                routes: [
                  GoRoute(
                    path: path,
                    builder: (_, _) => path == '/sounds'
                        ? const SoundsPage()
                        : const SizedBox(),
                  ),
                ],
              ),
          ],
        ),
        GoRoute(
          path: '/night-setup',
          builder: (_, _) => const Scaffold(
            body: SafeArea(
              child: Column(children: [NightSoundsCard(), Spacer()]),
            ),
          ),
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      HapticsScope(
        haptics: Haptics(FakeHapticPlayer()),
        child: MaterialApp.router(
          theme: gnTheme(),
          localizationsDelegates: const [
            AppLocalizations.delegate,
            ...GlobalMaterialLocalizations.delegates,
          ],
          supportedLocales: AppLocalizations.supportedLocales,
          routerConfig: router,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context)
                .copyWith(textScaler: TextScaler.linear(textScale)),
            child: child!,
          ),
        ),
      ),
    );
    await _moved(tester);
  }

  Future<void> openNightSetup(WidgetTester tester) async {
    unawaited(
      GoRouter.of(tester.element(find.byType(SoundsPage))).push('/night-setup'),
    );
    await _moved(tester);
    await tester.tap(find.bySemanticsLabel(RegExp('Night garden')).last);
    await _moved(tester);
    expect(find.byType(GnSheetDragBand), findsOneWidget);
  }

  Future<void> save(WidgetTester tester) =>
      tester.tap(find.text('Save mix').last);

  Future<void> rename(WidgetTester tester) async {
    await tester.longPress(find.text('Rainy tent').last);
    await _moved(tester);
    await tester.tap(find.text('Rename'));
  }

  /// Where everything behind the dialog is: each Scaffold, orb ring, chip
  /// and the tab bar, on the screen or under the page over it.
  Map<String, Rect> behind(WidgetTester tester) => {
    for (final type in [
      Scaffold,
      SoundOrbs,
      MixControls,
      ThemeChips,
      GnTabBar,
      NightSoundsCard,
      GnSheetDragBand,
    ])
      for (final (i, element)
          in find.byType(type, skipOffstage: false).evaluate().indexed)
        '$type $i': _rectOf(element),
  };

  for (final (from, enter) in [
    ('the Sounds tab', (WidgetTester _) async {}),
    ("Night setup's sheet", openNightSetup),
  ]) {
    for (final (what, ask) in [('Save mix', save), ('Rename', rename)]) {
      testWidgets('$what from $from', (tester) async {
        await open(tester);
        await enter(tester);
        final before = behind(tester);
        expect(before.keys, contains('SoundOrbs 0'));
        await ask(tester);
        await _moved(tester);
        final dialog = find.byType(GnDialog);
        expect(dialog, findsOneWidget);
        expect(behind(tester), before);
        for (final height in [20.0, 140.0, gnKeyboard]) {
          await setKeyboard(tester, height);
          expect(behind(tester), before);
        }
        expect(
          tester.getRect(dialog).bottom,
          lessThan(gnSmallPhone.height - gnKeyboard),
        );
        // The keyboard is still up as the dialog goes, then follows it.
        await tester.tap(find.text('Cancel'));
        await _moved(tester);
        expect(dialog, findsNothing);
        expect(behind(tester), before);
        for (final height in [140.0, 20.0, 0.0]) {
          await setKeyboard(tester, height);
          expect(behind(tester), before);
        }
      });
    }
  }

  for (final scale in [1.0, 1.35, 2.0, 3.1]) {
    testWidgets('the dialog is whole above the keyboard, its field and Save '
        'in sight, at text ×$scale', (tester) async {
      await open(tester, textScale: scale);
      // Large text cuts the chip's words short.
      unawaited(saveMix(tester.element(find.byType(MixControls))));
      await _moved(tester);
      await setKeyboard(tester, gnKeyboard);
      // The field scrolls into sight.
      await _moved(tester);
      final room = Rect.fromLTRB(
        0,
        20,
        gnSmallPhone.width,
        gnSmallPhone.height - gnKeyboard,
      );
      final dialog = tester.getRect(find.byType(GnDialog));
      expect(room.expandToInclude(dialog), room);
      for (final part in [find.byType(EditableText), find.text('Save')]) {
        expect(dialog.expandToInclude(tester.getRect(part)), dialog);
        expect(part.hitTestable(), findsOneWidget);
      }
      expect(tester.takeException(), isNull);
    });
  }
}

Rect _rectOf(Element element) {
  final box = element.renderObject! as RenderBox;
  return box.localToGlobal(Offset.zero) & box.size;
}

/// Past the routes' moves; the orbs float for ever, so nothing settles.
Future<void> _moved(WidgetTester tester) async {
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 600));
  await tester.pump(const Duration(milliseconds: 100));
}
