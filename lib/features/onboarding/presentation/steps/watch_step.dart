import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/design/design.dart';
import '../../../../core/l10n/l10n.dart';
import '../../../../core/widgets/widgets.dart';
import '../../domain/onboarding.dart';
import '../onboarding_cubit.dart';
import 'question_step.dart';

/// Whether a watch or band is worn to bed. Phone measurement stays on
/// either way (D9 A): with a watch, stages come from it and sounds from
/// the phone. Continue waits for a pick. On Android it names Health
/// Connect and offers any watch or band.
class WatchStep extends StatefulWidget {
  const WatchStep({super.key});

  @override
  State<WatchStep> createState() => _WatchStepState();
}

class _WatchStepState extends State<WatchStep> {
  late var _picked = context.read<OnboardingCubit>().state.answers.watch;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OnboardingCubit>();
    final picked = _picked;
    final android = defaultTargetPlatform == TargetPlatform.android;
    final l10n = context.l10n;
    final phoneOnly = GnChoiceOption(
      value: WatchAnswer.phoneOnly,
      label: l10n.onboardingWatchPhoneOnly,
      icon: GnIcons.phone,
    );
    return QuestionStep(
      title: l10n.onboardingWatchTitle,
      subtitle: l10n.onboardingWatchSubtitle(
        android
            ? l10n.onboardingStoreHealthConnect
            : l10n.onboardingStoreAppleHealth,
      ),
      onContinue: picked == null
          ? null
          : () => cubit.next(
              answers: cubit.state.answers.copyWith(watch: picked),
            ),
      children: [
        GnChoiceList<WatchAnswer>.single(
          options: android
              ? [
                  phoneOnly,
                  GnChoiceOption(
                    value: WatchAnswer.other,
                    label: l10n.onboardingWatchAny,
                    icon: GnIcons.watch,
                  ),
                ]
              : [
                  phoneOnly,
                  GnChoiceOption(
                    value: WatchAnswer.appleWatch,
                    label: l10n.onboardingWatchApple,
                    icon: GnIcons.watch,
                  ),
                  GnChoiceOption(
                    value: WatchAnswer.other,
                    label: l10n.onboardingWatchOther,
                    icon: GnIcons.heart,
                  ),
                ],
          value: picked,
          onChanged: (watch) => setState(() => _picked = watch),
          large: true,
        ),
        const SizedBox(height: 12),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: GnSpace.xs),
          child: Text(
            l10n.onboardingWatchNote,
            style: GnType.bodySm.copyWith(color: context.gn.inkMuted),
          ),
        ),
      ],
    );
  }
}
