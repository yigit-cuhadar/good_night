import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/core/design/design.dart';
import 'package:good_night/core/l10n/l10n.dart';
import 'package:good_night/core/widgets/widgets.dart';
import 'package:good_night/features/onboarding/domain/onboarding.dart';
import 'package:good_night/features/onboarding/domain/onboarding_moments.dart';
import 'package:good_night/features/onboarding/presentation/onboarding_cubit.dart';
import 'package:good_night/features/onboarding/presentation/steps/consent_step.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

import '../../core/widgets/_harness.dart';

class _MockCubit extends MockCubit<OnboardingState>
    implements OnboardingCubit {}

class _Moments implements OnboardingMoments {
  final played = <OnboardingMoment>[];

  @override
  void play(OnboardingMoment moment) => played.add(moment);
}

/// A phone's screen and the inset at its bottom.
typedef _Phone = ({Size screen, double bottom});

const _iPhone17 = (screen: Size(402, 874), bottom: 34.0);
const _iPhoneSe = (screen: gnSmallPhone, bottom: 0.0);

/// The page bounces past its end on iOS and stops there on Android.
const _phones = TargetPlatformVariant({
  TargetPlatform.iOS,
  TargetPlatform.android,
});

/// The panorama over the step.
const _header = 150.0;

/// iOS's largest accessibility text size.
const _largest = 53 / 17;

/// The width of [paragraph]'s longest word. One without a space (Thai,
/// Chinese) gives its whole width as its least, which the added word stops.
double _longestWord(RenderParagraph paragraph) {
  final painter = TextPainter(
    text: TextSpan(
      children: [
        paragraph.text,
        const TextSpan(text: ' i'),
      ],
    ),
    textDirection: paragraph.textDirection,
    textScaler: paragraph.textScaler,
    locale: paragraph.locale,
  )..layout();
  final width = painter.minIntrinsicWidth;
  painter.dispose();
  return width;
}

void main() {
  late _MockCubit cubit;
  late _Moments moments;

  Future<void> show(
    WidgetTester tester, {
    _Phone phone = _iPhone17,
    Locale locale = const Locale('en'),
    double text = 1,
  }) async {
    cubit = _MockCubit();
    whenListen(
      cubit,
      const Stream<OnboardingState>.empty(),
      initialState: const OnboardingState(step: OnboardingStep.consent),
    );
    when(() => cubit.agree()).thenAnswer((_) async {});
    moments = _Moments();
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = phone.screen
      ..padding = FakeViewPadding(bottom: phone.bottom);
    tester.platformDispatcher.textScaleFactorTestValue = text;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await loadNunito(tester);
    await tester.pumpWidget(
      gnHarness(
        key: UniqueKey(),
        width: phone.screen.width,
        locale: locale,
        RepositoryProvider<OnboardingMoments>.value(
          value: moments,
          child: BlocProvider<OnboardingCubit>.value(
            value: cubit,
            child: SizedBox(
              height: phone.screen.height - _header,
              child: const ConsentStep(),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
  }

  AppLocalizations l10n(WidgetTester tester) =>
      tester.element(find.byType(ConsentStep)).l10n;

  /// Past any scroll and the ask's slide; the picture never stops moving.
  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 20; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  /// Past the story, and past the ask's slide if it comes with it.
  Future<void> tell(WidgetTester tester) async {
    await tester.pump(const Duration(milliseconds: 5200));
    await settle(tester);
  }

  Finder lastTitle(WidgetTester tester) =>
      find.text(l10n(tester).onboardingConsentAnalyticsTitle);
  Finder lastText(WidgetTester tester) => find.text(
    l10n(tester).onboardingConsentAnalyticsBody(
      defaultTargetPlatform == TargetPlatform.android
          ? l10n(tester).onboardingStoreHealthConnect
          : l10n(tester).onboardingStoreAppleHealth,
    ),
  );
  Finder agree(WidgetTester tester) =>
      find.text(l10n(tester).onboardingConsentAgree);
  Finder arrow(WidgetTester tester) =>
      find.bySemanticsLabel(l10n(tester).onboardingConsentReadOn);
  final page = find.byType(Scrollable).first;
  final panel = find.byType(AskPanel);

  ScrollPosition position(WidgetTester tester) =>
      tester.state<ScrollableState>(page).position;

  /// Agree can be tapped.
  bool canAgree(WidgetTester tester) =>
      agree(tester).hitTestable().evaluate().isNotEmpty;

  /// The end of the text is on screen.
  bool endInSight(WidgetTester tester) =>
      tester.getRect(lastText(tester)).bottom <=
      tester.getRect(page).bottom + .5;

  /// The ask is up under the page, which shows the last block, all of it
  /// where it fits, and is not scrolled past its end.
  void expectAsked(WidgetTester tester, {String? reason}) {
    expect(canAgree(tester), isTrue, reason: reason);
    final view = Rect.fromLTRB(
      0,
      tester.getRect(page).top,
      tester.getRect(page).right,
      tester.getRect(panel).top,
    );
    final title = tester.getRect(lastTitle(tester));
    final text = tester.getRect(lastText(tester));
    expect(text.bottom, lessThanOrEqualTo(view.bottom + .5), reason: reason);
    expect(text.bottom, greaterThan(view.top), reason: reason);
    if (text.bottom - title.top <= view.height - GnSpace.md) {
      expect(title.top, greaterThanOrEqualTo(view.top - .5), reason: reason);
    }
    final at = position(tester);
    expect(
      at.pixels,
      lessThanOrEqualTo(at.maxScrollExtent + .5),
      reason: reason,
    );
  }

  /// Drags the page back to its top.
  Future<void> expectBackToTop(WidgetTester tester, {String? reason}) async {
    for (var i = 0; i < 12 && position(tester).pixels > 0; i++) {
      await tester.drag(page, const Offset(0, 250), warnIfMissed: false);
      await settle(tester);
    }
    expect(position(tester).pixels, 0, reason: reason);
    expect(canAgree(tester), isTrue, reason: reason);
  }

  testWidgets('a text that fits needs no tap: the ask comes with the end of '
      'the story and pushes the text up, its end still in sight', (
    tester,
  ) async {
    await show(tester);
    await tester.pump(const Duration(milliseconds: 5000));
    expect(canAgree(tester), isFalse);
    expect(moments.played, isEmpty);

    await tell(tester);
    expect(arrow(tester), findsNothing);
    expectAsked(tester);
    expect(moments.played, [OnboardingMoment.askPanel]);

    await expectBackToTop(tester);
    await tester.tap(agree(tester));
    verify(() => cubit.agree()).called(1);
  }, variant: _phones);

  testWidgets('a text that does not fit has an arrow and no Agree until the '
      'arrow has led to its end', (tester) async {
    await show(tester, phone: _iPhoneSe, locale: const Locale('de'));
    await tell(tester);
    await tester.pump(const Duration(minutes: 1));
    expect(endInSight(tester), isFalse);
    expect(canAgree(tester), isFalse);
    expect(moments.played, isEmpty);

    await tester.tap(arrow(tester));
    await settle(tester);
    expect(arrow(tester), findsNothing);
    expectAsked(tester);
    expect(moments.played, [OnboardingMoment.askPanel]);
    await expectBackToTop(tester);
  }, variant: _phones);

  testWidgets('scrolling there brings the ask too, and it stays on the way '
      'back up', (tester) async {
    await show(tester, phone: _iPhoneSe, locale: const Locale('de'));
    await tell(tester);
    await tester.fling(page, const Offset(0, -300), 2000);
    await settle(tester);
    expectAsked(tester);

    await expectBackToTop(tester);
    expect(moments.played, [OnboardingMoment.askPanel]);
  }, variant: _phones);

  testWidgets('a finger that holds the page past its end while the ask rises '
      'leaves the last block in sight', (tester) async {
    await show(tester, phone: _iPhoneSe, locale: const Locale('de'));
    await tell(tester);
    final finger = await tester.startGesture(tester.getCenter(page));
    for (var i = 0; i < 20; i++) {
      await finger.moveBy(const Offset(0, -20));
      await tester.pump(const Duration(milliseconds: 16));
    }
    await settle(tester);
    await finger.up();
    await settle(tester);
    expectAsked(tester);
    await expectBackToTop(tester);
  }, variant: _phones);

  testWidgets('a scroll to just short of the end does not bring the ask', (
    tester,
  ) async {
    await show(tester, phone: _iPhoneSe, locale: const Locale('de'));
    await tell(tester);
    // Its last line still half under the edge.
    position(tester).jumpTo(position(tester).maxScrollExtent - GnSpace.md - 10);
    await settle(tester);
    expect(endInSight(tester), isFalse);
    expect(canAgree(tester), isFalse);
    expect(arrow(tester), findsOneWidget);
    expect(moments.played, isEmpty);
  }, variant: _phones);

  testWidgets('the end scrolled to before the story is told does not count '
      'once it is out of sight again', (tester) async {
    await show(tester, phone: _iPhoneSe, locale: const Locale('de'));
    await tester.drag(page, const Offset(0, -600));
    await tester.pump(const Duration(seconds: 1));
    expect(canAgree(tester), isFalse);
    await tester.drag(page, const Offset(0, 600));
    await tell(tester);
    expect(canAgree(tester), isFalse);
    expect(arrow(tester), findsOneWidget);
  }, variant: _phones);

  testWidgets('a screen reader brought to the last text finds Agree after it', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    await show(tester, phone: _iPhoneSe, locale: const Locale('de'));
    await tell(tester);
    expect(arrow(tester), findsOneWidget);
    // What VoiceOver asks for as its focus moves on to a text out of sight.
    // It brings the last line just to the edge.
    tester.renderObject(lastText(tester)).showOnScreen();
    await settle(tester);
    expectAsked(tester);
    expect(tester.getSemantics(agree(tester)), isSemantics(hasTapAction: true));
    semantics.dispose();
  }, variant: _phones);

  testWidgets('with animations off in the system, Agree still waits for the '
      'end of the text', (tester) async {
    tester.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(disableAnimations: true);
    addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
    await show(tester, phone: _iPhoneSe, locale: const Locale('de'));
    await tell(tester);
    expect(canAgree(tester), isFalse);
    await tester.tap(arrow(tester));
    await settle(tester);
    expectAsked(tester);
  }, variant: _phones);

  for (final (name, phone) in [
    ('iPhone 17', _iPhone17),
    ('375 x 667', _iPhoneSe),
  ]) {
    // iOS's standard text size and two larger ones that keep the ask pinned.
    for (final text in [1.0, 19 / 17, 23 / 17]) {
      testWidgets('in every language on $name at ${text.toStringAsFixed(2)}, '
          'Agree comes only with the end of the text in sight', (tester) async {
        for (final locale in AppLocalizations.supportedLocales) {
          await show(tester, phone: phone, locale: locale, text: text);
          await tell(tester);
          if (!canAgree(tester)) {
            expect(endInSight(tester), isFalse, reason: '$locale');
            await tester.tap(arrow(tester));
            await settle(tester);
          }
          expectAsked(tester, reason: '$locale');
          await expectBackToTop(tester, reason: '$locale');
          expect(tester.takeException(), isNull, reason: '$locale');
        }
      }, variant: _phones);
    }

    testWidgets('at the largest text on $name, every language has Agree after '
        'the text, its labels whole', (tester) async {
      for (final locale in AppLocalizations.supportedLocales) {
        await show(tester, phone: phone, locale: locale, text: _largest);
        await tell(tester);
        expect(canAgree(tester), isFalse, reason: '$locale');

        // Under half the screen (Korean) the ask is pinned here too.
        if (arrow(tester).evaluate().isNotEmpty) {
          await tester.tap(arrow(tester));
        } else {
          await tester.scrollUntilVisible(agree(tester), 300, scrollable: page);
        }
        await settle(tester);
        expect(canAgree(tester), isTrue, reason: '$locale');
        expect(
          tester.getRect(lastText(tester)).bottom,
          lessThanOrEqualTo(tester.getRect(panel).top + .5),
        );
        for (final label in [
          l10n(tester).onboardingConsentAgree,
          l10n(tester).onboardingConsentPolicy,
        ]) {
          final text = tester.renderObject<RenderParagraph>(find.text(label));
          expect(text.didExceedMaxLines, isFalse, reason: '$locale');
          // No word is wider than the label's place.
          expect(
            _longestWord(text),
            lessThanOrEqualTo(text.constraints.maxWidth + .5),
            reason: '$locale $label',
          );
        }
        expect(tester.takeException(), isNull, reason: '$locale');
      }
    }, variant: _phones);
  }
}
