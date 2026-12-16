import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../analytics/domain/analytics.dart';
import '../../../../core/design/design.dart';
import '../../../../core/l10n/l10n.dart';
import '../../../../core/widgets/widgets.dart';
import '../../domain/onboarding_moments.dart';
import '../onboarding_cubit.dart';
import 'step_layout.dart';

/// Apple Health: the story of what is read, then the ask slides up with
/// "Allow Apple Health" (Studio › Onboarding · Apple Health). The flow
/// waits for the import before moving on, as iOS never says whether
/// reading was allowed. On Android it names Health Connect and a watch or
/// band.
class HealthStep extends StatefulWidget {
  const HealthStep({super.key});

  @override
  State<HealthStep> createState() => _HealthStepState();
}

class _HealthStepState extends State<HealthStep> {
  var _told = false;

  static List<StoryRow> _story(
    AppLocalizations l10n, {
    required bool android,
  }) => [
    StoryRow(
      icon: GnIcons.watch,
      title: l10n.onboardingHealthPastTitle,
      body: l10n.onboardingHealthPastBody(
        android
            ? l10n.onboardingStoreHealthConnect
            : l10n.onboardingStoreHealthApp,
      ),
    ),
    StoryRow(
      icon: GnIcons.heart,
      title: l10n.onboardingHealthStagesTitle,
      body: android
          ? l10n.onboardingHealthStagesBodyAndroid
          : l10n.onboardingHealthStagesBodyApple,
    ),
    StoryRow(
      icon: GnIcons.lock,
      title: l10n.onboardingHealthReadOnlyTitle,
      body: l10n.onboardingHealthReadOnlyBody,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    final android = defaultTargetPlatform == TargetPlatform.android;
    final l10n = context.l10n;
    final store = android
        ? l10n.onboardingStoreHealthConnect
        : l10n.onboardingStoreAppleHealth;
    return BlocBuilder<OnboardingCubit, OnboardingState>(
      buildWhen: (before, now) =>
          before.connectingHealth != now.connectingHealth,
      builder: (context, state) => StepLayout(
        content: [
          const Center(child: PermissionVignette(PermissionPicture.health)),
          const SizedBox(height: 14),
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 2, 4, 0),
            child: Text(store, style: GnType.heading.copyWith(color: gn.ink)),
          ),
          const SizedBox(height: 14),
          StoryRows(
            rows: _story(l10n, android: android),
            onTold: () {
              context.read<OnboardingMoments>().play(OnboardingMoment.askPanel);
              setState(() => _told = true);
            },
          ),
        ],
        actions: AskPanel(
          shown: _told,
          children: [
            GnButton(
              label: l10n.onboardingHealthAllow(store),
              fullWidth: true,
              busy: state.connectingHealth,
              onPressed: context.read<OnboardingCubit>().connectHealth,
            ),
            Text(
              l10n.onboardingSystemAsksNext(android ? 'Android' : 'iOS'),
              textAlign: TextAlign.center,
              style: GnType.bodySm.copyWith(color: gn.inkMuted),
            ),
            Center(
              child: GnButton(
                label: l10n.onboardingNotNow,
                kind: GnButtonKind.text,
                onPressed: state.connectingHealth
                    ? null
                    : () => context.read<OnboardingCubit>().notNow(
                        PermissionKind.health,
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
