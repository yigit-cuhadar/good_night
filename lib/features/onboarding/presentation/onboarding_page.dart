import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/design/design.dart';
import '../../../core/mascot/puff.dart';
import '../../../core/scene/night_scene.dart';
import '../../../core/widgets/widgets.dart';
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
/// back and the progress bar, resumed on the step it stopped at. Steps
/// play their moments through the [OnboardingMoments] above them.
class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) => RepositoryProvider<OnboardingMoments>(
    create: (_) => sl(),
    child: BlocProvider(
      create: (_) => sl<OnboardingCubit>()..load(),
      child: BlocConsumer<OnboardingCubit, OnboardingState>(
        listenWhen: (before, now) =>
            now.failure != null && before.failure != now.failure,
        listener: (context, _) => showGnSnackbar(
          context,
          'Could not finish. Try again.',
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

class _Welcome extends StatelessWidget {
  const _Welcome();

  @override
  Widget build(BuildContext context) => const Stack(
    fit: StackFit.expand,
    children: [
      NightScene(phase: ScenePhase.dusk),
      SafeArea(child: WelcomeStep()),
    ],
  );
}

/// A step under its chapter's scene. The scene stands in for the chapter
/// backdrops (the dusk and dawn panorama, the starry sky) until they land.
class _Chapter extends StatelessWidget {
  const _Chapter({required this.state, required this.step});

  final OnboardingState state;
  final OnboardingStep step;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      SceneHeader.step(
        phase: switch (step.chapter) {
          OnboardingChapter.dusk => ScenePhase.dusk,
          OnboardingChapter.stars => ScenePhase.night,
          OnboardingChapter.dawn => ScenePhase.dawn,
        },
        onBack: context.read<OnboardingCubit>().back,
        progress: state.progress,
        puff: PuffState.idle,
      ),
      Expanded(
        child: SafeArea(
          top: false,
          child: AnimatedSwitcher(
            duration: GnMotion.blend,
            child: KeyedSubtree(key: ValueKey(step), child: _view(step)),
          ),
        ),
      ),
    ],
  );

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
