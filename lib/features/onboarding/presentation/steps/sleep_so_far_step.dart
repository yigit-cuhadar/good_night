import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/design/design.dart';
import '../../../../core/widgets/gn_tappable.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../health/domain/health_averages.dart';
import '../../domain/onboarding.dart';
import '../onboarding_cubit.dart';
import 'question_step.dart';

/// The usual bed and wake times, kept within the times the wheels offer
/// (D2b A). With Health's nights, its card: their average night, each time
/// opening a wheel, and the last 14 nights (Studio › Onboarding · Your
/// sleep so far, from Health); without them, the wheels under the "no
/// history" banner and the goal they give.
class SleepSoFarStep extends StatefulWidget {
  const SleepSoFarStep({super.key});

  @override
  State<SleepSoFarStep> createState() => _SleepSoFarStepState();
}

class _SleepSoFarStepState extends State<SleepSoFarStep> {
  late final _state = context.read<OnboardingCubit>().state;
  late var _bed = offeredBed(
    _state.answers.bedMinute ?? _state.health?.bedMinute ?? defaultBed,
  );
  late var _wake = offeredWake(
    _state.answers.wakeMinute ?? _state.health?.wakeMinute ?? defaultWake,
  );

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OnboardingCubit>();
    final health = _state.health;
    final store = defaultTargetPlatform == TargetPlatform.android
        ? 'Health Connect'
        : 'Apple Health';
    void next() => cubit.next(
      answers: cubit.state.answers.copyWith(bedMinute: _bed, wakeMinute: _wake),
    );
    if (health != null) {
      return QuestionStep(
        title: 'Your sleep so far',
        subtitle: 'From $store. Tap a time to change it.',
        action: 'Looks right',
        onContinue: next,
        children: [
          _FromHealth(
            health: health,
            store: store,
            bed: _bed,
            wake: _wake,
            onBed: (bed) => setState(() => _bed = bed),
            onWake: (wake) => setState(() => _wake = wake),
          ),
        ],
      );
    }
    final gn = context.gn;
    final goal = targetsFrom(bedMinute: _bed, wakeMinute: _wake).goalMinutes;
    return QuestionStep(
      title: 'When do you usually sleep?',
      subtitle: 'You can change these any time.',
      onContinue: next,
      children: [
        GnBanner.info(
          message:
              'No sleep history from $store yet, so start from your usual '
              'times.',
        ),
        const SizedBox(height: 12),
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

/// Health's last 30 nights: who measured them, the time between the bed
/// and wake shown (the goal they give), the two times, each opening its
/// wheel, and the last 14 nights as bars.
class _FromHealth extends StatelessWidget {
  const _FromHealth({
    required this.health,
    required this.store,
    required this.bed,
    required this.wake,
    required this.onBed,
    required this.onWake,
  });

  final HealthAverages health;
  final String store;
  final int bed;
  final int wake;
  final ValueChanged<int> onBed;
  final ValueChanged<int> onWake;

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    final goal = targetsFrom(bedMinute: bed, wakeMinute: wake).goalMinutes;
    final source = health.sourceName;
    return GnCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 12,
        children: [
          Text(
            'Your last ${HealthAverages.days} nights',
            style: GnType.title.copyWith(color: gn.ink),
          ),
          GnChip.status(
            source == null ? store : '$store · $source',
            icon: GnIcons.heart,
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            spacing: 8,
            children: [
              Text(
                gnFormatDuration(Duration(minutes: goal)),
                style: GnType.score.copyWith(
                  fontSize: 34,
                  height: 40 / 34,
                  color: gn.ink,
                ),
              ),
              Flexible(
                child: Text(
                  'in bed on average',
                  style: GnType.bodySm.copyWith(color: gn.inkMuted),
                ),
              ),
            ],
          ),
          Row(
            spacing: 10,
            children: [
              Expanded(
                child: _UsualTime(
                  label: 'Usual bed time',
                  icon: GnIcons.bed,
                  minute: bed,
                  onTap: () => _pick(
                    context,
                    title: 'Usual bed time',
                    minute: bed,
                    told: health.bedMinute,
                    offered: offeredBed,
                    onPicked: onBed,
                  ),
                ),
              ),
              Expanded(
                child: _UsualTime(
                  label: 'Usual wake time',
                  icon: GnIcons.alarm,
                  minute: wake,
                  onTap: () => _pick(
                    context,
                    title: 'Usual wake time',
                    minute: wake,
                    told: health.wakeMinute,
                    offered: offeredWake,
                    onPicked: onWake,
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Text(
              'Last ${HealthAverages.chartDays} nights',
              style: GnType.bodySm.copyWith(
                fontWeight: FontWeight.w800,
                color: gn.inkMuted,
              ),
            ),
          ),
          GnNightsChart.history(
            nights: health.recent,
            semanticLabel: 'Bed and wake times of the last 14 nights',
          ),
        ],
      ),
    );
  }

  /// The time [title] names on its wheel, starting at [minute], with what
  /// Health [told]; a time outside the ones [offered] pulls the wheel back
  /// to the nearer end. Save gives it to [onPicked].
  static Future<void> _pick(
    BuildContext context, {
    required String title,
    required int minute,
    required int told,
    required int Function(int) offered,
    required ValueChanged<int> onPicked,
  }) async {
    final use24h = gnUse24h(context);
    String clock(int m) => gnFormatTime(
      TimeOfDay(hour: m ~/ 60, minute: m % 60),
      use24h: use24h,
    );
    var picked = minute;
    final saved = await presentGnSheet<int>(
      context,
      builder: (sheetContext) => StatefulBuilder(
        builder: (sheetContext, setState) => GnBottomSheet(
          title: title,
          actionLabel: 'Save',
          onAction: () => Navigator.pop(sheetContext, picked),
          child: Column(
            spacing: 14,
            children: [
              GnTimeWheel(
                value: TimeOfDay(hour: picked ~/ 60, minute: picked % 60),
                onChanged: (time) => setState(
                  () => picked = offered(time.hour * 60 + time.minute),
                ),
              ),
              Text(
                'Health says ${clock(told)}. Pick what feels true.',
                textAlign: TextAlign.center,
                style: GnType.bodySm.copyWith(color: sheetContext.gn.inkMuted),
              ),
            ],
          ),
        ),
      ),
    );
    if (saved != null) onPicked(saved);
  }
}

/// One of the card's times: its name, the time and the pencil that says
/// it opens a wheel.
class _UsualTime extends StatelessWidget {
  const _UsualTime({
    required this.label,
    required this.icon,
    required this.minute,
    required this.onTap,
  });

  final String label;
  final GnIconData icon;
  final int minute;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    final time = gnFormatTime(
      TimeOfDay(hour: minute ~/ 60, minute: minute % 60),
      use24h: gnUse24h(context),
    );
    return GnTappable(
      onTap: onTap,
      semanticLabel: '$label, $time',
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: gn.surfaceSunken,
          border: Border.all(color: gn.line),
          borderRadius: BorderRadius.circular(GnRadius.md),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 2,
            children: [
              Row(
                spacing: 6,
                children: [
                  GnIcon(icon, size: 15, color: gn.inkMuted),
                  Flexible(
                    child: Text(
                      label,
                      style: GnType.bodySm.copyWith(color: gn.inkMuted),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      time,
                      style: GnType.dataLg.copyWith(
                        height: 28 / 22,
                        color: gn.ink,
                      ),
                    ),
                  ),
                  GnIcon(GnIcons.edit, size: 15, color: gn.inkSubtle),
                ],
              ),
            ],
          ),
        ),
      ),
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
