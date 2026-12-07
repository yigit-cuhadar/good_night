import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/design/design.dart';
import '../../../../core/widgets/widgets.dart';
import '../../domain/onboarding.dart';
import '../onboarding_cubit.dart';
import 'question_step.dart';

/// The usual bed and wake times on wheels limited to the times offered
/// (D2b A), and the goal they give. Without Health's nights, as Studio ›
/// Onboarding · Your sleep so far draws "no history"; Health's averages
/// come with its own step.
class SleepSoFarStep extends StatefulWidget {
  const SleepSoFarStep({super.key});

  @override
  State<SleepSoFarStep> createState() => _SleepSoFarStepState();
}

class _SleepSoFarStepState extends State<SleepSoFarStep> {
  late final _answers = context.read<OnboardingCubit>().state.answers;
  late var _bed = offeredBed(_answers.bedMinute ?? defaultBed);
  late var _wake = offeredWake(_answers.wakeMinute ?? defaultWake);

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OnboardingCubit>();
    final gn = context.gn;
    final goal = targetsFrom(bedMinute: _bed, wakeMinute: _wake).goalMinutes;
    return QuestionStep(
      title: 'When do you usually sleep?',
      subtitle: 'You can change these any time.',
      onContinue: () => cubit.next(
        answers: cubit.state.answers.copyWith(
          bedMinute: _bed,
          wakeMinute: _wake,
        ),
      ),
      children: [
        Row(
          spacing: 10,
          children: [
            Expanded(
              child: _TimeField(
                label: 'Bed time',
                icon: GnIcons.bed,
                minute: _bed,
                onChanged: (bed) => setState(() => _bed = offeredBed(bed)),
              ),
            ),
            Expanded(
              child: _TimeField(
                label: 'Wake time',
                icon: GnIcons.alarm,
                minute: _wake,
                onChanged: (wake) => setState(() => _wake = offeredWake(wake)),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        GnCard(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            spacing: 12,
            children: [
              GnIcon(GnIcons.moon, color: gn.accent),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 2,
                  children: [
                    Text(
                      '${gnFormatDuration(Duration(minutes: goal))} of sleep '
                      '· your goal',
                      style: GnType.title.copyWith(color: gn.ink),
                    ),
                    Text(
                      'You can change it in Settings.',
                      style: GnType.bodySm.copyWith(color: gn.inkMuted),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// A labelled time wheel; a time outside the ones offered pulls it back
/// to the nearer end ([onChanged] says where).
class _TimeField extends StatelessWidget {
  const _TimeField({
    required this.label,
    required this.icon,
    required this.minute,
    required this.onChanged,
  });

  final String label;
  final GnIconData icon;
  final int minute;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) => Column(
    spacing: 6,
    children: [
      GnSectionLabel(label, icon: icon),
      // Two wheels side by side; on the 12-hour clock they shrink to fit.
      FittedBox(
        fit: BoxFit.scaleDown,
        child: GnTimeWheel(
          value: TimeOfDay(hour: minute ~/ 60, minute: minute % 60),
          onChanged: (time) => onChanged(time.hour * 60 + time.minute),
        ),
      ),
    ],
  );
}
