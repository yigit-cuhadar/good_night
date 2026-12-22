import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/design/design.dart';
import '../../../../core/l10n/l10n.dart';
import '../../../../core/widgets/gn_tappable.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../health/domain/health_averages.dart';
import '../../../night/domain/sleep_targets.dart';
import '../../domain/onboarding.dart';
import '../onboarding_cubit.dart';
import 'question_step.dart';

/// The usual bed and wake times, starting within the times offered (D2b A).
/// The wheels turn freely; while one shows a time outside them, a line names
/// them and Save or Continue is off. With Health's nights, its card: their
/// average night, each time opening a wheel, and the last 14 nights (Studio ›
/// Onboarding · Your sleep so far, from Health); without them, the wheels
/// under the "no history" banner and the goal they give.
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
    final l10n = context.l10n;
    final store = defaultTargetPlatform == TargetPlatform.android
        ? l10n.onboardingStoreHealthConnect
        : l10n.onboardingStoreAppleHealth;
    void next() => cubit.next(
      answers: cubit.state.answers.copyWith(bedMinute: _bed, wakeMinute: _wake),
    );
    if (health != null) {
      return QuestionStep(
        title: l10n.onboardingSleepSoFarTitle,
        subtitle: l10n.onboardingSleepSoFarSubtitle(store),
        action: l10n.onboardingSleepSoFarConfirm,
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
    final bedOffered = offersBed(_bed);
    final wakeOffered = UserTargets.offersWake(_wake);
    return QuestionStep(
      title: l10n.onboardingUsualSleepTitle,
      subtitle: l10n.onboardingUsualSleepSubtitle,
      onContinue: bedOffered && wakeOffered ? next : null,
      children: [
        GnBanner.info(message: l10n.onboardingNoHistory(store)),
        const SizedBox(height: 12),
        Row(
          spacing: 10,
          children: [
            Expanded(
              child: _TimeField(
                label: l10n.onboardingBedTime,
                icon: GnIcons.bed,
                minute: _bed,
                onChanged: (bed) => setState(() => _bed = bed),
              ),
            ),
            Expanded(
              child: _TimeField(
                label: l10n.onboardingWakeTime,
                icon: GnIcons.alarm,
                minute: _wake,
                onChanged: (wake) => setState(() => _wake = wake),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        // The same room for both, the bed's first.
        Stack(
          alignment: Alignment.topCenter,
          children: [
            GnLimitLine(_bedLimit(context), shown: !bedOffered),
            GnLimitLine(_wakeLimit(context), shown: bedOffered && !wakeOffered),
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
                      l10n.onboardingGoalLine(
                        gnFormatDuration(Duration(minutes: goal)),
                      ),
                      style: GnType.title.copyWith(color: gn.ink),
                    ),
                    Text(
                      l10n.onboardingGoalNote,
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

String _clock(BuildContext context, int minutes) => gnFormatTime(
  TimeOfDay(hour: minutes ~/ 60, minute: minutes % 60),
  use24h: gnUse24h(context),
);

/// The bed times offered, as [GnLimitLine] says them.
String _bedLimit(BuildContext context) => context.l10n.onboardingBedOutOfRange(
  _clock(context, earliestBed),
  _clock(context, latestBed),
);

/// The wake times offered, as [GnLimitLine] says them.
String _wakeLimit(BuildContext context) =>
    context.l10n.onboardingWakeOutOfRange(
      _clock(context, UserTargets.earliestWake),
      _clock(context, UserTargets.latestWake),
    );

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
    final l10n = context.l10n;
    final goal = targetsFrom(bedMinute: bed, wakeMinute: wake).goalMinutes;
    final source = health.sourceName;
    return GnCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 12,
        children: [
          Text(
            l10n.onboardingHealthNights(HealthAverages.days),
            style: GnType.title.copyWith(color: gn.ink),
          ),
          GnChip.status(
            source == null ? store : l10n.onboardingHealthSource(store, source),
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
                  l10n.onboardingInBedOnAverage,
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
                  label: l10n.onboardingUsualBedTime,
                  icon: GnIcons.bed,
                  minute: bed,
                  onTap: () => _pick(
                    context,
                    title: l10n.onboardingUsualBedTime,
                    minute: bed,
                    told: health.bedMinute,
                    offers: offersBed,
                    limit: _bedLimit(context),
                    onPicked: onBed,
                  ),
                ),
              ),
              Expanded(
                child: _UsualTime(
                  label: l10n.onboardingUsualWakeTime,
                  icon: GnIcons.alarm,
                  minute: wake,
                  onTap: () => _pick(
                    context,
                    title: l10n.onboardingUsualWakeTime,
                    minute: wake,
                    told: health.wakeMinute,
                    offers: UserTargets.offersWake,
                    limit: _wakeLimit(context),
                    onPicked: onWake,
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Text(
              l10n.onboardingChartNights(HealthAverages.chartDays),
              style: GnType.bodySm.copyWith(
                fontWeight: FontWeight.w800,
                color: gn.inkMuted,
              ),
            ),
          ),
          GnNightsChart.history(
            nights: health.recent,
            semanticLabel: l10n.onboardingChartSemantics(
              HealthAverages.chartDays,
            ),
          ),
        ],
      ),
    );
  }

  /// The time [title] names on its wheel, starting at [minute], with what
  /// Health [told]. Save gives it to [onPicked], and is off with [limit]
  /// under the wheel while the time is not one it [offers].
  static Future<void> _pick(
    BuildContext context, {
    required String title,
    required int minute,
    required int told,
    required bool Function(int) offers,
    required String limit,
    required ValueChanged<int> onPicked,
  }) async {
    final health = context.l10n.onboardingHealthSays(_clock(context, told));
    var picked = minute;
    final saved = await presentGnSheet<int>(
      context,
      builder: (sheetContext) => StatefulBuilder(
        builder: (sheetContext, setState) => GnBottomSheet(
          title: title,
          actionLabel: context.l10n.onboardingSave,
          onAction: offers(picked)
              ? () => Navigator.pop(sheetContext, picked)
              : null,
          child: Column(
            spacing: 14,
            children: [
              GnTimeWheel(
                value: TimeOfDay(hour: picked ~/ 60, minute: picked % 60),
                onChanged: (time) =>
                    setState(() => picked = time.hour * 60 + time.minute),
              ),
              Text(
                health,
                textAlign: TextAlign.center,
                style: GnType.bodySm.copyWith(color: sheetContext.gn.inkMuted),
              ),
              GnLimitLine(limit, shown: !offers(picked)),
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
    final time = _clock(context, minute);
    return GnTappable(
      onTap: onTap,
      semanticLabel: context.l10n.onboardingTimeSemantics(label, time),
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

/// A labelled time wheel.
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
