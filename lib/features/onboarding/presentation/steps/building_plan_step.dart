import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/design/design.dart';
import '../../../../core/mascot/puff.dart';
import '../../../../core/scene/star_field.dart';
import '../../../../core/widgets/widgets.dart';
import '../../domain/onboarding_moments.dart';
import '../../domain/sleep_plan.dart';
import '../onboarding_cubit.dart';
import '../plan_rows.dart';
import '../sleep_plan_cubit.dart';

/// Building your plan (Studio › Onboarding · Building your plan): the plan
/// as saved gathers out of the stars and its three rows are ticked in
/// turn, each felt (H7 C). Nothing waits for show: See my plan works as
/// soon as the plan is read.
class BuildingPlanStep extends StatelessWidget {
  const BuildingPlanStep({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => sl<SleepPlanCubit>()..load(),
    child: BlocBuilder<SleepPlanCubit, SleepPlan?>(
      builder: (context, plan) => Padding(
        padding: const EdgeInsets.fromLTRB(
          GnSpace.gutter,
          GnSpace.md,
          GnSpace.gutter,
          GnSpace.md,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 20),
            const Center(child: Puff(state: PuffState.happy, size: 110)),
            const SizedBox(height: 12),
            Text(
              'Putting your plan together',
              textAlign: TextAlign.center,
              style: GnType.heading.copyWith(color: context.gn.ink),
            ),
            const SizedBox(height: 12),
            if (plan != null) _PlanRows(plan: plan),
            const Spacer(),
            GnButton(
              label: 'See my plan',
              fullWidth: true,
              onPressed: plan == null
                  ? null
                  : () => context.read<OnboardingCubit>().next(),
            ),
          ],
        ),
      ),
    ),
  );
}

class _PlanRows extends StatefulWidget {
  const _PlanRows({required this.plan});

  final SleepPlan plan;

  @override
  State<_PlanRows> createState() => _PlanRowsState();
}

class _PlanRowsState extends State<_PlanRows>
    with SingleTickerProviderStateMixin {
  late final _ticks = PlanRowTicks(context.read<OnboardingMoments>());
  late final _clock = AnimationController(
    vsync: this,
    duration: Duration(milliseconds: (planRowsDone * 1000).round()),
  )..forward();

  @override
  void initState() {
    super.initState();
    _clock.addListener(() => _ticks.at(_seconds));
  }

  double get _seconds => _clock.value * planRowsDone;

  @override
  void dispose() {
    _clock.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final plan = widget.plan;
    String clock(int minute) => gnFormatTime(
      TimeOfDay(hour: minute ~/ 60, minute: minute % 60),
      use24h: gnUse24h(context),
    );
    final goal = gnFormatDuration(Duration(minutes: plan.targets.goalMinutes));
    final rows = [
      ('Your targets', '$goal a night · bed ${clock(plan.bedTime)}'),
      (
        'Your smart window',
        plan.smart
            ? '${clock(plan.smartFrom)} – ${clock(plan.targets.wakeTime)}'
            : 'Off',
      ),
      ('Your sounds', 'Your first mix'),
    ];
    return StarGather(
      child: GnListCard(
        children: [
          for (final (i, (title, value)) in rows.indexed)
            GnListRow(
              leading: AnimatedBuilder(
                animation: _clock,
                builder: (context, tick) {
                  final landed = planRowTicked(i, _seconds);
                  return Opacity(
                    opacity: landed,
                    child: Transform.scale(
                      scale: .4 + .6 * landed,
                      child: tick,
                    ),
                  );
                },
                child: GnIcon(
                  GnIcons.check,
                  size: 20,
                  color: context.gn.success,
                ),
              ),
              title: title,
              subtitle: value,
            ),
        ],
      ),
    );
  }
}
