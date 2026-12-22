import 'dart:math' as math;

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_auth/forge_auth.dart';
import 'package:forge_core/forge_core.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/router.dart';
import '../../../core/design/design.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/mascot/puff.dart';
import '../../../core/scene/chapter_backdrop.dart';
import '../../../core/scene/panorama.dart';
import '../../../core/scene/top_bar_fade.dart';
import '../../../core/widgets/gn_tappable.dart';
import '../../../core/widgets/widgets.dart';
import '../../music_bed/presentation/music_bed_cubit.dart';
import '../domain/onboarding.dart';
import '../domain/onboarding_moments.dart';
import 'main_sounds_gate.dart';
import 'onboarding_cubit.dart';
import 'steps/age_step.dart';
import 'steps/bedtime_nudge_step.dart';
import 'steps/building_plan_step.dart';
import 'steps/consent_step.dart';
import 'steps/factors_step.dart';
import 'steps/first_mix_step.dart';
import 'steps/health_step.dart';
import 'steps/listening_step.dart';
import 'steps/location_step.dart';
import 'steps/plan_summary_step.dart';
import 'steps/reasons_step.dart';
import 'steps/sex_step.dart';
import 'steps/sign_in_step.dart';
import 'steps/sleep_so_far_step.dart';
import 'steps/smart_wake_step.dart';
import 'steps/tour_morning_step.dart';
import 'steps/tour_night_step.dart';
import 'steps/watch_step.dart';
import 'steps/welcome_step.dart';

/// The onboarding flow: one step at a time in its chapter's world, with
/// back, the progress bar and the music button, resumed on the step it
/// stopped at. Steps play their moments through the [OnboardingMoments]
/// above them. The music bed ([MusicBedCubit]) plays from the flow's
/// start and stops when the steps end, as the page goes. The flow starts
/// once the main theme is on the device ([MainSoundsGate]).
class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) => const MainSoundsGate(child: _Flow());
}

/// The flow itself, once the main theme is on the device.
class _Flow extends StatelessWidget {
  const _Flow();

  @override
  Widget build(BuildContext context) => RepositoryProvider<OnboardingMoments>(
    create: (_) => sl(),
    child: MultiBlocProvider(
      providers: [
        BlocProvider(lazy: false, create: (_) => sl<MusicBedCubit>()..start()),
        BlocProvider(create: (_) => sl<OnboardingCubit>()..load()),
      ],
      child: MultiBlocListener(
        listeners: [
          // Signed out from the consent's Account: the new guest's flow,
          // at sign-in.
          BlocListener<AuthCubit, AuthState>(
            listenWhen: (before, now) =>
                now is Authenticated &&
                now.user.isAnonymous &&
                (before is! Authenticated || before.user.id != now.user.id),
            listener: (context, _) => context.read<OnboardingCubit>().load(),
          ),
          // An account at sign-in, before its email is verified too.
          BlocListener<AuthCubit, AuthState>(
            listenWhen: (_, now) =>
                now is Authenticated && !now.user.isAnonymous,
            listener: (context, _) =>
                context.read<OnboardingCubit>().accountArrived(),
          ),
          // A guest past the steps signed in: the stage did not change, so
          // the router is asked again from the paywall (home when
          // entitled).
          BlocListener<OnboardingCubit, OnboardingState>(
            listenWhen: (before, now) =>
                before.completing && !now.completing && now.failure == null,
            listener: (context, _) {
              if (context.read<OnboardingCubit>().pastSteps) {
                context.go(Routes.paywall);
              }
            },
          ),
        ],
        child: BlocConsumer<OnboardingCubit, OnboardingState>(
          listenWhen: (before, now) =>
              now.failure != null && before.failure != now.failure,
          // Signed in already: the retry needs no new sign-in.
          listener: (context, _) => showGnSnackbar(
            context,
            context.l10n.onboardingFinishSignInFailed,
            actionLabel: context.l10n.onboardingTryAgain,
            onAction: context.read<OnboardingCubit>().signedIn,
            kind: GnSnackbarKind.error,
          ),
          builder: (context, state) {
            final step = state.step;
            if (step == null) return const Scaffold();
            return PopScope(
              // At Welcome, back leaves the app as from any first page.
              canPop: !state.canGoBack,
              onPopInvokedWithResult: (didPop, _) {
                if (!didPop) context.read<OnboardingCubit>().back();
              },
              child: Scaffold(
                body: step == OnboardingStep.welcome
                    ? const _Welcome()
                    : _Chapter(state: state, step: step),
              ),
            );
          },
        ),
      ),
    ),
  );
}

/// Welcome's opening over the whole screen, without the bar, the music
/// button at its top right (the opening draws its own top fade).
class _Welcome extends StatelessWidget {
  const _Welcome();

  @override
  Widget build(BuildContext context) => Stack(
    fit: StackFit.expand,
    children: [
      const WelcomeStep(),
      PositionedDirectional(
        top: MediaQuery.paddingOf(context).top + 6,
        end: 18,
        child: const _MusicButton(),
      ),
    ],
  );
}

/// The music button of every step: mutes the bed for the rest of the
/// flow, or brings it back. Its bars move while the bed is heard.
class _MusicButton extends StatelessWidget {
  const _MusicButton();

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<MusicBedCubit, MusicBedState>(
        builder: (context, bed) => GnMusicButton(
          playing: bed.audible,
          muted: bed.muted,
          onPressed: () => context.read<MusicBedCubit>().setMuted(!bed.muted),
        ),
      );
}

/// How a step stands in its chapter, as the studio draws it: its number
/// there (for [panoramaPosition]), the panorama's height at the top and
/// Puff's size walking on it.
typedef _Look = ({int at, double header, double puff});

/// The header of the five questions (reasons, factors, sex, age, watch):
/// one height and one Puff, so the page holds still between them.
const _question = (header: 230.0, puff: 96.0);

/// The header of the three data steps (consent, Health, your sleep so
/// far), lower for their stories and cards.
const _data = (header: 150.0, puff: 72.0);

/// A step in its chapter's world ([ChapterBackdrop]): on the panorama at
/// dusk and dawn, under the stars in the night chapter, with back, the
/// progress bar and the music button on top. A film fills the screen
/// under them.
class _Chapter extends StatelessWidget {
  const _Chapter({required this.state, required this.step});

  final OnboardingState state;
  final OnboardingStep step;

  /// Null in the night chapter, which has no panorama.
  static _Look? _look(OnboardingStep step) => switch (step) {
    OnboardingStep.reasons => _at(2, _question),
    OnboardingStep.factors => _at(3, _question),
    OnboardingStep.sex => _at(4, _question),
    OnboardingStep.age => _at(5, _question),
    OnboardingStep.consent => _at(6, _data),
    OnboardingStep.health => _at(7, _data),
    OnboardingStep.sleepSoFar => _at(8, _data),
    OnboardingStep.watch => _at(9, _question),
    OnboardingStep.planSummary => (at: 17, header: 250, puff: 104),
    OnboardingStep.signIn => (at: 18, header: 420, puff: 140),
    _ => null,
  };

  static _Look _at(int at, ({double header, double puff}) size) =>
      (at: at, header: size.header, puff: size.puff);

  /// The least a step's words and buttons need under the panorama.
  static const _stepRoom = 360.0;

  /// On a short screen a tall header gives up height, Puff shrinking with
  /// it, so the step under it keeps [_stepRoom] (sign in on an iPhone SE).
  static _Look? _fit(_Look? look, double screen) {
    if (look == null) return null;
    final header = math.min(look.header, screen - _stepRoom);
    return (
      at: look.at,
      header: header,
      puff: look.puff * header / look.header,
    );
  }

  /// Where the hidden panorama waits in the night chapter, the watch
  /// step's place: it jumps to the dawn steps' place while out of sight.
  static final _night = _at(9, _question);

  /// The steps that play a film over the whole screen.
  static bool _film(OnboardingStep step) => step == OnboardingStep.tourNight;

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.paddingOf(context).top;
    final look = _fit(_look(step), MediaQuery.sizeOf(context).height);
    final scene = look ?? _night;
    final bar = top + 6 + GnHitArea.size;
    final film = _film(step);
    return TweenAnimationBuilder<double>(
      tween: Tween(end: look?.header ?? bar + GnSpace.md),
      duration: Panorama.glide,
      curve: Curves.easeInOut,
      builder: (context, content, _) => Stack(
        fit: StackFit.expand,
        children: [
          ChapterBackdrop(
            night: look == null,
            position: panoramaPosition(scene.at),
            header: scene.header,
            puff: look == null
                ? null
                : step == OnboardingStep.signIn
                ? PuffState.happy
                : PuffState.idle,
            puffSize: scene.puff,
          ),
          Positioned.fill(
            child: AnimatedSwitcher(
              duration: GnMotion.blend,
              child: film
                  ? KeyedSubtree(key: ValueKey(step), child: _view(step))
                  : const SizedBox.shrink(),
            ),
          ),
          const Positioned(left: 0, right: 0, top: 0, child: TopBarFade()),
          // Down to the screen's bottom: each step keeps its own content
          // and buttons above the inset (BottomActions).
          Positioned(
            left: 0,
            right: 0,
            top: content,
            bottom: 0,
            child: AnimatedSwitcher(
              duration: GnMotion.blend,
              child: film
                  ? const SizedBox.shrink()
                  : KeyedSubtree(key: ValueKey(step), child: _view(step)),
            ),
          ),
          Positioned(
            left: 14,
            right: 14,
            top: top + 6,
            child: Row(
              children: [
                GnIconButton(
                  icon: GnIcons.back,
                  semanticLabel: context.l10n.onboardingBack,
                  // Dimmed where there is no way back (the consent owed).
                  onPressed: state.canGoBack
                      ? context.read<OnboardingCubit>().back
                      : null,
                  onScene: true,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: GnProgressBar(value: state.progress, onScene: true),
                ),
                const SizedBox(width: 12),
                const _MusicButton(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static Widget _view(OnboardingStep step) => switch (step) {
    OnboardingStep.welcome => const WelcomeStep(),
    OnboardingStep.reasons => const ReasonsStep(),
    OnboardingStep.factors => const FactorsStep(),
    OnboardingStep.sex => const SexStep(),
    OnboardingStep.age => const AgeStep(),
    OnboardingStep.consent => const ConsentStep(),
    OnboardingStep.health => const HealthStep(),
    OnboardingStep.sleepSoFar => const SleepSoFarStep(),
    OnboardingStep.watch => const WatchStep(),
    OnboardingStep.tourNight => const TourNightStep(),
    OnboardingStep.listening => const ListeningStep(),
    OnboardingStep.smartWake => const SmartWakeStep(),
    OnboardingStep.tourMorning => const TourMorningStep(),
    OnboardingStep.firstMix => const FirstMixStep(),
    OnboardingStep.bedtimeNudge => const BedtimeNudgeStep(),
    OnboardingStep.location => const LocationStep(),
    OnboardingStep.buildingPlan => const BuildingPlanStep(),
    OnboardingStep.planSummary => const PlanSummaryStep(),
    OnboardingStep.signIn => const SignInStep(),
  };
}
