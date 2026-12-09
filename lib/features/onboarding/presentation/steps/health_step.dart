import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/design/design.dart';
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

  static List<StoryRow> _story({required bool android}) => [
    StoryRow(
      icon: GnIcons.watch,
      title: 'Your past nights',
      body:
          'GoodNight reads the nights '
          '${android ? 'Health Connect' : 'Health'} already has, so your '
          'plan starts from them.',
    ),
    StoryRow(
      icon: GnIcons.heart,
      title: 'Stages from your watch',
      body:
          'Wear ${android ? 'a watch or band' : 'an Apple Watch'} to bed and '
          'its stages and heart rate join in.',
    ),
    const StoryRow(
      icon: GnIcons.lock,
      title: 'Read only',
      body: 'No watch? GoodNight works without one.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    final android = defaultTargetPlatform == TargetPlatform.android;
    final store = android ? 'Health Connect' : 'Apple Health';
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
            rows: _story(android: android),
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
              label: 'Allow $store',
              fullWidth: true,
              busy: state.connectingHealth,
              onPressed: context.read<OnboardingCubit>().connectHealth,
            ),
            Text(
              android ? 'Android asks next.' : 'iOS asks next.',
              textAlign: TextAlign.center,
              style: GnType.bodySm.copyWith(color: gn.inkMuted),
            ),
            Center(
              child: GnButton(
                label: 'Not now',
                kind: GnButtonKind.text,
                onPressed: state.connectingHealth
                    ? null
                    : () => context.read<OnboardingCubit>().next(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
