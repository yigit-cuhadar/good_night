import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/core/l10n/l10n.dart';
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

/// The panorama over the step.
const _header = 150.0;

/// iOS's largest accessibility text size.
const _largest = 53 / 17;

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

  Finder lastText(WidgetTester tester) => find.text(
    l10n(
      tester,
    ).onboardingConsentAnalyticsBody(l10n(tester).onboardingStoreHealthConnect),
  );
  Finder agree(WidgetTester tester) =>
      find.text(l10n(tester).onboardingConsentAgree);
  Finder arrow(WidgetTester tester) =>
      find.bySemanticsLabel(l10n(tester).onboardingConsentReadOn);

  /// Agree can be tapped.
  bool canAgree(WidgetTester tester) =>
      agree(tester).hitTestable().evaluate().isNotEmpty;

  /// The end of the text is on screen, over the ask when that is there.
  bool endInSight(WidgetTester tester) {
    final end = tester.getRect(lastText(tester)).bottom;
    final floor = canAgree(tester)
        ? tester.getRect(agree(tester)).top
        : tester.view.physicalSize.height - _header;
    return end <= floor + .5;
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
    expect(canAgree(tester), isTrue);
    expect(endInSight(tester), isTrue);
    expect(moments.played, [OnboardingMoment.askPanel]);

    await tester.tap(agree(tester));
    verify(() => cubit.agree()).called(1);
  });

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
    expect(canAgree(tester), isTrue);
    expect(endInSight(tester), isTrue);
    expect(moments.played, [OnboardingMoment.askPanel]);
  });

  testWidgets('scrolling there brings the ask too, and it stays on the way '
      'back up', (tester) async {
    await show(tester, phone: _iPhoneSe, locale: const Locale('de'));
    await tell(tester);
    final page = find.byType(Scrollable).first;
    await tester.drag(page, const Offset(0, -40));
    await settle(tester);
    expect(canAgree(tester), isFalse);

    await tester.fling(page, const Offset(0, -300), 2000);
    await settle(tester);
    expect(canAgree(tester), isTrue);
    expect(endInSight(tester), isTrue);

    await tester.drag(page, const Offset(0, 300));
    await settle(tester);
    expect(canAgree(tester), isTrue);
    expect(moments.played, [OnboardingMoment.askPanel]);
  });

  testWidgets('the end scrolled to before the story is told does not count '
      'once it is out of sight again', (tester) async {
    await show(tester, phone: _iPhoneSe, locale: const Locale('de'));
    final page = find.byType(Scrollable).first;
    await tester.drag(page, const Offset(0, -600));
    await tester.pump(const Duration(seconds: 1));
    expect(canAgree(tester), isFalse);
    await tester.drag(page, const Offset(0, 600));
    await tell(tester);
    expect(canAgree(tester), isFalse);
    expect(arrow(tester), findsOneWidget);
  });

  testWidgets('a screen reader brought to the last text finds Agree after it', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    await show(tester, phone: _iPhoneSe, locale: const Locale('de'));
    await tell(tester);
    expect(arrow(tester), findsOneWidget);
    // What VoiceOver asks for as its focus moves on to a text out of sight.
    tester.renderObject(lastText(tester)).showOnScreen();
    await settle(tester);
    expect(canAgree(tester), isTrue);
    expect(tester.getSemantics(agree(tester)), isSemantics(hasTapAction: true));
    semantics.dispose();
  });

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
    expect(canAgree(tester), isTrue);
    expect(endInSight(tester), isTrue);
  });

  for (final (name, phone) in [
    ('iPhone 17', _iPhone17),
    ('375 x 667', _iPhoneSe),
  ]) {
    testWidgets('in every language on $name, Agree comes only with the end of '
        'the text in sight', (tester) async {
      for (final locale in AppLocalizations.supportedLocales) {
        await show(tester, phone: phone, locale: locale);
        await tell(tester);
        if (!canAgree(tester)) {
          expect(endInSight(tester), isFalse, reason: '$locale');
          await tester.tap(arrow(tester));
          await settle(tester);
        }
        expect(canAgree(tester), isTrue, reason: '$locale');
        expect(endInSight(tester), isTrue, reason: '$locale');
        expect(tester.takeException(), isNull, reason: '$locale');
      }
    });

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
          await tester.scrollUntilVisible(agree(tester), 300);
        }
        await settle(tester);
        expect(canAgree(tester), isTrue, reason: '$locale');
        expect(
          tester.getRect(lastText(tester)).bottom,
          lessThan(tester.getRect(agree(tester)).top),
        );
        for (final label in [
          l10n(tester).onboardingConsentAgree,
          l10n(tester).onboardingConsentPolicy,
        ]) {
          final text = tester.renderObject<RenderParagraph>(find.text(label));
          expect(text.didExceedMaxLines, isFalse, reason: '$locale');
          // No word is wider than the label's place.
          expect(
            text.getMinIntrinsicWidth(double.infinity),
            lessThanOrEqualTo(text.constraints.maxWidth + .5),
            reason: '$locale $label',
          );
        }
        expect(tester.takeException(), isNull, reason: '$locale');
      }
    });
  }
}
