import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/design/design.dart';
import '../../../../core/widgets/widgets.dart';
import '../../domain/onboarding.dart';
import '../../domain/onboarding_moments.dart';
import '../onboarding_cubit.dart';
import 'question_step.dart';

/// Whether a watch or band is worn to bed. Phone measurement stays on
/// either way (D9 A): with a watch, stages come from it and sounds from
/// the phone. Continue waits for a pick.
class WatchStep extends StatefulWidget {
  const WatchStep({super.key});

  @override
  State<WatchStep> createState() => _WatchStepState();
}

class _WatchStepState extends State<WatchStep> {
  late var _picked = context.read<OnboardingCubit>().state.answers.watch;

  static const _options = [
    GnChoiceOption(
      value: WatchAnswer.phoneOnly,
      label: 'No, just my phone',
      icon: GnIcons.phone,
    ),
    GnChoiceOption(
      value: WatchAnswer.appleWatch,
      label: 'Apple Watch',
      icon: GnIcons.watch,
    ),
    GnChoiceOption(
      value: WatchAnswer.other,
      label: 'Another watch or band',
      icon: GnIcons.heart,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OnboardingCubit>();
    final picked = _picked;
    return QuestionStep(
      title: 'Do you wear a watch to bed?',
      subtitle: 'GoodNight reads it from Apple Health.',
      onContinue: picked == null
          ? null
          : () => cubit.next(
              answers: cubit.state.answers.copyWith(watch: picked),
            ),
      children: [
        GnChoiceList<WatchAnswer>.single(
          options: _options,
          value: picked,
          onChanged: (watch) {
            context.read<OnboardingMoments>().play(
              OnboardingMoment.selectionTick,
            );
            setState(() => _picked = watch);
          },
        ),
        const SizedBox(height: 12),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: GnSpace.xs),
          child: Text(
            'With a watch, stages come from it and sounds from the phone.',
            style: GnType.bodySm.copyWith(color: context.gn.inkMuted),
          ),
        ),
      ],
    );
  }
}
