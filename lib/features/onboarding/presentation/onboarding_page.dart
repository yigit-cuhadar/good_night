import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/design/design.dart';
import '../../../core/mascot/puff.dart';
import '../../../core/scene/chapter_backdrop.dart';
import '../../../core/scene/panorama.dart';
import '../../../core/scene/top_bar_fade.dart';
import '../../../core/widgets/gn_tappable.dart';
import '../../../core/widgets/widgets.dart';
import '../../music_bed/presentation/music_bed_cubit.dart';
import '../domain/onboarding.dart';
import '../domain/onboarding_moments.dart';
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
/// start and stops when the steps end, as the page goes.
class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) => RepositoryProvider<OnboardingMoments>(
    create: (_) => sl(),
    child: MultiBlocProvider(
      providers: [
        BlocProvider(lazy: false, create: (_) => sl<MusicBedCubit>()..start()),
        BlocProvider(create: (_) => sl<OnboardingCubit>()..load()),
      ],
      child: BlocConsumer<OnboardingCubit, OnboardingState>(
        listenWhen: (before, now) =>
            now.failure != null && before.failure != now.failure,
        // Signed in already: the retry needs no new sign-in.
        listener: (context, _) => showGnSnackbar(
          context,
          'Could not finish signing in.',
          actionLabel: 'Try again',
          onAction: context.read<OnboardingCubit>().signedIn,
          error: true,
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
  );
}

/// Welcome's opening over the whole screen, without the bar, the music
/// button at its top right.
class _Welcome extends StatelessWidget {
  const _Welcome();

  @override
  Widget build(BuildContext context) => Stack(
    fit: StackFit.expand,
    children: [
      const WelcomeStep(),
      const Positioned(left: 0, right: 0, top: 0, child: TopBarFade()),
      Positioned(
        top: MediaQuery.paddingOf(context).top + 6,
        right: 18,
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
    OnboardingStep.reasons => (at: 2, header: 260, puff: 104),
    OnboardingStep.factors => (at: 3, header: 230, puff: 96),
    OnboardingStep.sex => (at: 4, header: 250, puff: 100),
    OnboardingStep.age => (at: 5, header: 230, puff: 96),
    OnboardingStep.consent => (at: 6, header: 150, puff: 72),
    OnboardingStep.health => (at: 7, header: 150, puff: 72),
    OnboardingStep.sleepSoFar => (at: 8, header: 170, puff: 80),
    OnboardingStep.watch => (at: 9, header: 260, puff: 104),
    OnboardingStep.planSummary => (at: 17, header: 250, puff: 104),
    OnboardingStep.signIn => (at: 18, header: 420, puff: 140),
    _ => null,
  };

  /// Where the hidden panorama waits in the night chapter: it jumps to the
  /// dawn steps' place while out of sight.
  static const _night = (at: 9, header: 260.0, puff: 104.0);

  /// The steps that play a film over the whole screen.
  static bool _film(OnboardingStep step) => step == OnboardingStep.tourNight;

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.paddingOf(context).top;
    final look = _look(step);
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
          Positioned(
            left: 0,
            right: 0,
            top: content,
            bottom: 0,
            child: SafeArea(
              top: false,
              child: AnimatedSwitcher(
                duration: GnMotion.blend,
                child: film
                    ? const SizedBox.shrink()
                    : KeyedSubtree(key: ValueKey(step), child: _view(step)),
              ),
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
                  semanticLabel: 'Back',
                  onPressed: context.read<OnboardingCubit>().back,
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
