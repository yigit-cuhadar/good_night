import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/design/design.dart';
import '../../../../core/widgets/widgets.dart';
import '../../domain/onboarding_moments.dart';
import '../onboarding_cubit.dart';
import 'step_layout.dart';

/// Your sleep data: the story of what is processed and where it goes,
/// then the ask slides up with its one "Agree and continue" (O5′ A, O11
/// B). There is no way past without agreeing; nothing is saved until
/// then.
class ConsentStep extends StatefulWidget {
  const ConsentStep({super.key});

  @override
  State<ConsentStep> createState() => _ConsentStepState();
}

class _ConsentStepState extends State<ConsentStep> {
  var _told = false;
  var _agreed = false;

  static List<StoryRow> _story({required bool android}) => [
    StoryRow(
      icon: GnIcons.movement,
      title: 'What we process',
      body:
          'How you move and what your room sounds like at night, your '
          'answers and, if you allow it, '
          '${android ? 'Health Connect' : 'Apple Health'}.',
    ),
    const StoryRow(
      icon: GnIcons.lock,
      title: 'Where it goes',
      body:
          "Each night is backed up to your account and helps train "
          "GoodNight's sleep model.",
    ),
    const StoryRow(
      icon: GnIcons.insights,
      title: 'Usage analytics, same button',
      body:
          'Agreeing also shares app usage and crash reports, linked to a '
          'random ID, not your name. Never a sleep value.',
    ),
  ];

  void _agree() {
    setState(() => _agreed = true);
    context.read<OnboardingCubit>().agree();
  }

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    return BlocConsumer<OnboardingCubit, OnboardingState>(
      listenWhen: (before, now) =>
          now.agreeFailure != null && before.agreeFailure != now.agreeFailure,
      listener: (context, _) {
        setState(() => _agreed = false);
        showGnSnackbar(
          context,
          'Could not save your consent. Try again.',
          error: true,
        );
      },
      buildWhen: (before, now) => before.agreeing != now.agreeing,
      builder: (context, state) => StepLayout(
        content: [
          Center(
            child: PermissionVignette(
              PermissionPicture.consent,
              agreed: _agreed,
            ),
          ),
          const SizedBox(height: 14),
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 2, 4, 0),
            child: Text(
              'Your sleep data',
              style: GnType.heading.copyWith(color: gn.ink),
            ),
          ),
          const SizedBox(height: 14),
          StoryRows(
            rows: _story(
              android: defaultTargetPlatform == TargetPlatform.android,
            ),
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
              label: 'Agree and continue',
              fullWidth: true,
              busy: state.agreeing,
              onPressed: _agree,
            ),
            // Opens the privacy policy once its address is known (SPEC
            // › Open › Waits on the owner).
            Center(
              child: GnButton(
                label: 'Read the privacy policy',
                kind: GnButtonKind.text,
                small: true,
                onPressed: () {},
              ),
            ),
            Text(
              'Not ready? Nothing is saved until you agree.',
              textAlign: TextAlign.center,
              style: GnType.bodySm.copyWith(color: gn.inkMuted),
            ),
          ],
        ),
      ),
    );
  }
}
