import 'dart:math' as math;

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/design/design.dart';
import '../../../core/mascot/puff.dart';
import '../../../core/widgets/widgets.dart';
import '../domain/period_summary.dart';
import '../../tracked_night/presentation/night_figures.dart';
import '../domain/factors.dart';
import 'factors_cubit.dart';
import 'insights_cubit.dart';
import 'insights_text.dart';

/// The Insights tab: Week or Month, the last 7 or 30 nights, stepped back a
/// period at a time with ‹ and ›.
class InsightsPage extends StatelessWidget {
  const InsightsPage({super.key});

  @override
  Widget build(BuildContext context) => MultiBlocProvider(
    providers: [
      BlocProvider(create: (_) => InsightsCubit(sl(), sl(), sl())..start()),
      BlocProvider(create: (_) => FactorsCubit(sl())..start()),
    ],
    child: const SafeArea(
      bottom: false,
      child: Column(
        children: [
          GnTopBar(title: 'Insights'),
          Expanded(child: _Body()),
        ],
      ),
    ),
  );
}

class _Body extends StatelessWidget {
  const _Body();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<InsightsCubit>();
    final state = context.watch<InsightsCubit>().state;
    final insights = state.insights;
    if (state.status == InsightsStatus.failed) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(GnSpace.md),
          child: GnStatusView.error(
            art: const Puff(state: PuffState.concerned, size: 120),
            title: 'Could not open your nights',
            message: 'Something went wrong on this phone.',
            actionLabel: 'Try again',
            onAction: cubit.start,
          ),
        ),
      );
    }
    final span = state.span == InsightsSpan.week ? 'week' : 'month';
    return ListView(
      padding: const EdgeInsets.fromLTRB(
        GnSpace.gutter,
        GnSpace.md,
        GnSpace.gutter,
        GnSpace.lg,
      ),
      children: [
        GnSegmented(
          options: const {
            InsightsSpan.week: 'Week',
            InsightsSpan.month: 'Month',
          },
          value: state.span,
          onChanged: cubit.showSpan,
        ),
        const SizedBox(height: 14),
        if (insights == null)
          const GnCard.loading()
        else ...[
          // The first period, still gathering its nights, has nowhere to
          // step to.
          if (state.canGoOlder ||
              state.canGoNewer ||
              insights.summary != null) ...[
            _PeriodRow(
              span: span,
              insights: insights,
              onOlder: state.canGoOlder ? cubit.older : null,
              onNewer: state.canGoNewer ? cubit.newer : null,
            ),
            const SizedBox(height: 14),
          ],
          ...switch (insights.summary) {
            final summary? => _cards(
              context,
              insights,
              summary,
              state.back,
              span,
              state.bedTime,
            ),
            null => _waiting(insights, span, first: state.isFirstPeriod),
          },
        ],
      ],
    );
  }

  List<Widget> _waiting(
    PeriodInsights insights,
    String span, {
    required bool? first,
  }) => [
    // Which Banner depends on whether earlier nights exist; none until
    // that is known.
    if (first != null) ...[
      GnBanner(
        icon: GnIcons.moon,
        title: first
            ? nightsToGoTitle(insights.nightsToGo)
            : fewNightsTitle(insights.nights.length, span),
        message: first
            ? 'Your first $span shows here after three nights.'
            : 'A $span needs three nights before it shows.',
      ),
      const SizedBox(height: 14),
    ],
    IgnorePointer(
      child: Opacity(
        opacity: .35,
        child: Column(
          spacing: 14,
          children: [
            _InsightsCard(
              title: 'Score',
              note: 'average',
              figure: '–',
              children: [_scoreBars(insights, average: null)],
            ),
            _InsightsCard(
              title: 'Time asleep',
              note: 'average',
              figure: '–',
              children: [_timeAsleepBars(insights)],
            ),
          ],
        ),
      ),
    ),
  ];

  List<Widget> _cards(
    BuildContext context,
    PeriodInsights insights,
    PeriodSummary summary,
    int back,
    String span,
    int bedTime,
  ) {
    final gn = context.gn;
    final previous = insights.previous;
    final score = summary.meanScore.round();
    final asleep = summary.meanMinutesAsleep.round();
    final goal = insights.targets.goalMinutes;
    final reached = summary.nights.where((n) => n.minutesAsleep >= goal);
    final use24h = gnUse24h(context);
    String clock(int minute) => gnFormatTime(
      TimeOfDay(hour: minute ~/ 60, minute: minute % 60),
      use24h: use24h,
    );
    final debt = summary.debt;
    final debtDays = back == 0 ? 'the last 14 days' : 'these 14 days';
    return [
      for (final card in [
        _InsightsCard(
          title: 'Score',
          note: 'average',
          figure: '$score',
          change: previous == null
              ? null
              : scoreChange(score, previous.meanScore.round(), span),
          changeColor: switch (previous) {
            final p? when score > p.meanScore.round() => gn.success,
            final p? when score < p.meanScore.round() => gn.danger,
            _ => null,
          },
          children: [_scoreBars(insights, average: score)],
        ),
        _InsightsCard(
          title: 'Time asleep',
          note: 'average',
          figure: gnFormatDuration(Duration(minutes: asleep)),
          change: goalDistance(asleep, goal),
          children: [
            _timeAsleepBars(insights),
            _Muted(
              '${reached.length} of ${nightsLabel(summary.nights.length)} '
              'reached your goal.',
            ),
          ],
        ),
        if (summary.daylight case final daylight?)
          _daylightCard(insights, summary, daylight, clock)
        else
          _InsightsCard(
            title: 'Bed and wake',
            note:
                'targets ${clock(bedTime)} – '
                '${clock(insights.targets.wakeTime)}',
            figure:
                '${clock(summary.bed.typical)} – ${clock(summary.wake.typical)}',
            change: 'on average',
            children: [
              GnNightsChart(
                // A new period grows its bars again.
                key: ValueKey(insights.period),
                days: insights.period.days,
                nights: [
                  for (final day in insights.period.days)
                    switch (_night(summary.nights, day)) {
                      final n? => (bed: n.bed, wake: n.wake),
                      null => null,
                    },
                ],
                bedTarget: bedTime,
                wakeTarget: insights.targets.wakeTime,
                semanticLabel:
                    'Bed and wake times per night, on average '
                    '${clock(summary.bed.typical)} to '
                    '${clock(summary.wake.typical)}',
              ),
            ],
          ),
        _InsightsCard(
          title: 'Regularity',
          note: nightsLabel(summary.nights.length),
          children: [
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 10,
                children: [
                  for (final (label, now, before) in [
                    ('Bed time spread', summary.bed, previous?.bed),
                    ('Wake time spread', summary.wake, previous?.wake),
                  ])
                    Expanded(
                      child: _Spread(label: label, now: now, before: before),
                    ),
                ],
              ),
            ),
            const _Muted(
              'How far a night strays from your average time, on a usual '
              'night.',
            ),
          ],
        ),
        if (summary.stages case final stages?)
          _InsightsCard(
            title: 'Stages',
            note: '${nightsLabel(stages.nights)} · average night',
            children: [
              GnStageShares(
                shares: [
                  for (final (stage, share, average) in [
                    (SleepStage.awake, stages.awake, stages.averageAwake),
                    if (stages.remMinutes > 0)
                      (SleepStage.rem, stages.rem, stages.averageRem),
                    (SleepStage.light, stages.light, stages.averageLight),
                    (SleepStage.deep, stages.deep, stages.averageDeep),
                  ])
                    (
                      stage: stage,
                      share: share,
                      average: Duration(minutes: average.round()),
                    ),
                ],
              ),
            ],
          ),
        _InsightsCard(
          title: 'Sleep debt',
          note: back == 0 ? 'last 14 days' : periodLabel(debt.period),
          figure: gnFormatDuration(Duration(minutes: debt.minutes)),
          change: 'over $debtDays',
          children: [
            GnDebtStrip(
              days: debt.period.days,
              minutesAsleep: debt.minutesAsleep,
              goalMinutes: goal,
              semanticLabel:
                  'Sleep debt over ${back == 0 ? debtDays : periodLabel(debt.period)}: '
                  '${gnFormatDuration(Duration(minutes: debt.minutes))}',
            ),
            _Note(
              'Each night under ${gnFormatDuration(Duration(minutes: goal))} '
              'adds to it; each night over pays some back.',
            ),
          ],
        ),
        const _FactorsCard(),
      ]) ...[card, const SizedBox(height: 14)],
    ]..removeLast();
  }

  /// Bed and wake against the day's light (G7 A, G8 A): the newest day's
  /// length, and in a month how it changed over the period.
  Widget _daylightCard(
    PeriodInsights insights,
    PeriodSummary summary,
    DaylightSummary daylight,
    String Function(int minute) clock,
  ) {
    final days = insights.period.days;
    final length = gnFormatDuration(Duration(minutes: daylight.lastMinutes));
    final sun = [for (final day in days) _night(summary.nights, day)?.sun];
    final newest = sun.nonNulls.last;
    return _InsightsCard(
      title: 'Bed, wake and the sun',
      note: 'Daylight $length',
      children: [
        GnNightsChart.daylight(
          // A new period grows its bars again.
          key: ValueKey(insights.period),
          days: days,
          nights: [
            for (final day in days)
              switch (_night(summary.nights, day)) {
                final n? => (bed: n.bed, wake: n.wake),
                null => null,
              },
          ],
          sun: sun,
          semanticLabel:
              'Bed and wake times per night against daylight, sunset '
              '${clock(newest.sunset)}, sunrise ${clock(newest.sunrise)}',
        ),
        const _DaylightLegend(),
        _Ink(
          [
            if (insights.period.days.length > InsightsSpan.week.days)
              ?dayLengthChange(daylight),
            wakeAgainstSunrise(daylight.wakeAfterSunrise),
          ].join(' '),
        ),
      ],
    );
  }

  Widget _scoreBars(PeriodInsights insights, {required int? average}) =>
      GnNightBars.score(
        days: insights.period.days,
        scores: [
          for (final day in insights.period.days)
            _night(insights.nights, day)?.score,
        ],
        average: average,
        semanticLabel: average == null
            ? 'Score per night'
            : 'Score per night, average $average',
      );

  Widget _timeAsleepBars(PeriodInsights insights) => GnNightBars.timeAsleep(
    days: insights.period.days,
    minutes: [
      for (final day in insights.period.days)
        _night(insights.nights, day)?.minutesAsleep,
    ],
    goalMinutes: insights.targets.goalMinutes,
    semanticLabel: 'Time asleep per night against your goal',
  );

  static InsightsNight? _night(List<InsightsNight> nights, DateTime day) {
    for (final n in nights) {
      if (n.day == day) return n;
    }
    return null;
  }
}

/// ‹ the period › with its nights and the period it is compared with.
class _PeriodRow extends StatelessWidget {
  const _PeriodRow({
    required this.span,
    required this.insights,
    required this.onOlder,
    required this.onNewer,
  });

  final String span;
  final PeriodInsights insights;
  final VoidCallback? onOlder;
  final VoidCallback? onNewer;

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    final previous = insights.previous;
    return Row(
      spacing: GnSpace.sm,
      children: [
        GnIconButton(
          icon: GnIcons.back,
          semanticLabel: 'Previous $span',
          bare: true,
          onPressed: onOlder,
        ),
        Expanded(
          child: Column(
            children: [
              Text(
                periodLabel(insights.period),
                style: GnType.pageTitle.copyWith(color: gn.ink),
              ),
              Text(
                [
                  nightsLabel(insights.nights.length),
                  if (previous != null)
                    'against ${periodLabel(previous.period)}',
                ].join(' · '),
                style: GnType.label.copyWith(
                  fontWeight: FontWeight.w400,
                  color: gn.inkMuted,
                ),
              ),
            ],
          ),
        ),
        GnIconButton(
          icon: GnIcons.chevron,
          semanticLabel: 'Next $span',
          bare: true,
          onPressed: onNewer,
        ),
      ],
    );
  }
}

/// A card of Insights: its title with a note at the right, a figure with a
/// line beside it, then [children].
class _InsightsCard extends StatelessWidget {
  const _InsightsCard({
    required this.title,
    required this.note,
    this.figure,
    this.change,
    this.changeColor,
    required this.children,
  });

  final String title;
  final String note;
  final String? figure;
  final String? change;

  /// Green or red for a change for the better or worse; muted otherwise.
  final Color? changeColor;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    return GnCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 10,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 6,
            children: [
              Row(
                spacing: 10,
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: GnType.title.copyWith(color: gn.ink),
                    ),
                  ),
                  Text(note, style: GnType.bodySm.copyWith(color: gn.inkMuted)),
                ],
              ),
              if (figure != null)
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: figure,
                        style: GnType.dataLg.copyWith(
                          fontSize: 28,
                          height: 34 / 28,
                          color: gn.ink,
                        ),
                      ),
                      if (change != null) ...[
                        const WidgetSpan(child: SizedBox(width: GnSpace.sm)),
                        TextSpan(
                          text: change,
                          style: GnType.bodySm.copyWith(
                            fontWeight: FontWeight.w700,
                            color: changeColor ?? gn.inkMuted,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
            ],
          ),
          ...children,
        ],
      ),
    );
  }
}

/// A bed or wake spread with its change against the previous period.
class _Spread extends StatelessWidget {
  const _Spread({required this.label, required this.now, required this.before});

  final String label;
  final ClockRange now;
  final ClockRange? before;

  @override
  Widget build(BuildContext context) {
    final spread = now.spread.round();
    final previous = before?.spread.round();
    return GnMetric(
      label: label,
      value: '± ${gnFormatDuration(Duration(minutes: spread))}',
      change: previous == null ? null : spreadChange(spread, previous),
      better: previous == null || spread == previous ? null : spread < previous,
    );
  }
}

/// Asleep and Daylight, as the daylight chart draws them.
class _DaylightLegend extends StatelessWidget {
  const _DaylightLegend();

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    return Wrap(
      spacing: 10,
      runSpacing: 4,
      children: [
        for (final (color, label) in [
          (gn.stageLight.withValues(alpha: .85), 'Asleep'),
          (gn.accent.withValues(alpha: .5), 'Daylight'),
        ])
          Row(
            mainAxisSize: MainAxisSize.min,
            spacing: 5,
            children: [
              DecoratedBox(
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(3),
                ),
                child: const SizedBox.square(dimension: 9),
              ),
              Text(
                label,
                style: GnType.label.copyWith(
                  fontWeight: FontWeight.w400,
                  color: gn.inkMuted,
                ),
              ),
            ],
          ),
      ],
    );
  }
}

/// A line in the body's small type, in ink.
class _Ink extends StatelessWidget {
  const _Ink(this.text);

  final String text;

  @override
  Widget build(BuildContext context) =>
      Text(text, style: GnType.bodySm.copyWith(color: context.gn.ink));
}

class _Muted extends StatelessWidget {
  const _Muted(this.text);

  final String text;

  @override
  Widget build(BuildContext context) =>
      Text(text, style: GnType.bodySm.copyWith(color: context.gn.inkMuted));
}

/// A line with the info icon under a chart.
class _Note extends StatelessWidget {
  const _Note(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: GnSpace.sm,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 1),
          child: GnIcon(GnIcons.info, size: 16, color: gn.inkSubtle),
        ),
        Expanded(
          child: Text(text, style: GnType.bodySm.copyWith(color: gn.inkMuted)),
        ),
      ],
    );
  }
}

/// The factors of the last 90 days, whichever period is shown: bars from
/// zero once a factor has its nights (Studio › F3 B), each factor's
/// progress before any has (F4 A).
class _FactorsCard extends StatelessWidget {
  const _FactorsCard();

  @override
  Widget build(BuildContext context) {
    final state = context.watch<FactorsCubit>().state;
    final cubit = context.read<FactorsCubit>();
    final summary = state.summary;
    if (state.status == FactorsStatus.failed) return const SizedBox.shrink();
    if (summary == null) return const GnCard.loading();
    final score = state.measure == FactorMeasure.score;
    final gathering = gatheringLine(summary.gatheringTags);
    return _InsightsCard(
      title: 'Factors',
      note: 'last 90 days',
      children: summary.ready.isEmpty
          ? [
              const _Muted(
                'A factor shows once it has 5 nights with it and 5 '
                'without, in the last 90 days.',
              ),
              Column(
                children: [
                  for (final (i, progress) in summary.gathering.indexed)
                    _FactorProgressRow(progress, first: i == 0),
                ],
              ),
            ]
          : [
              const _Muted(
                'Your nights with each, against your nights without it. '
                'Not a cause, only what happened.',
              ),
              GnSegmented(
                options: const {
                  FactorMeasure.score: 'Score',
                  FactorMeasure.timeAsleep: 'Time asleep',
                },
                value: state.measure,
                onChanged: cubit.showMeasure,
              ),
              GnFactorBars(
                rows: [
                  for (final r in summary.ready)
                    GnFactorBar(
                      name: factorName(r.factor),
                      nights: nightsLabel(r.nightsWith),
                      value: score
                          ? r.scoreDifference.roundToDouble()
                          : r.minutesAsleepDifference.roundToDouble(),
                      label: score
                          ? signed(r.scoreDifference.round())
                          : _signedMinutes(r.minutesAsleepDifference.round()),
                      sentence: factorSentence(
                        r,
                        healthSource: healthSourceName,
                      ),
                      open: state.open == r.factor,
                    ),
                ],
                onTap: (i) => cubit.toggle(summary.ready[i].factor),
              ),
              _Muted(
                score
                    ? 'Bars: score on those nights, against nights without. '
                          'Tap one to read it.'
                    : 'Bars: minutes asleep on those nights, against nights '
                          'without. Tap one to read it.',
              ),
              if (gathering != null) _Muted(gathering),
            ],
    );
  }

  /// "+12 min", "−1 h 5 min".
  static String _signedMinutes(int minutes) {
    final length = gnFormatDuration(Duration(minutes: minutes.abs()));
    return minutes < 0 ? '−$length' : '+$length';
  }
}

/// A factor still gathering nights: its icon (a tag, or the heart for the
/// health store's), name, the side it is short on and a bar.
class _FactorProgressRow extends StatelessWidget {
  const _FactorProgressRow(this.progress, {required this.first});

  final FactorProgress progress;

  /// The first row has no line above it.
  final bool first;

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    final row = Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 12,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 1),
          child: GnIcon(
            progress.factor is TagFactor ? GnIcons.tag : GnIcons.heart,
            size: 20,
            color: gn.accent,
          ),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 6,
            children: [
              Row(
                spacing: GnSpace.sm,
                children: [
                  Expanded(
                    child: Text(
                      factorName(progress.factor),
                      style: GnType.body.copyWith(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        color: gn.ink,
                      ),
                    ),
                  ),
                  Text(
                    factorProgress(progress),
                    style: GnType.bodySm.copyWith(color: gn.inkMuted),
                  ),
                ],
              ),
              GnProgressBar(
                value: math.min(
                  1,
                  progress.missing.nights / InsightsConstants.factorNights,
                ),
              ),
            ],
          ),
        ),
      ],
    );
    return DecoratedBox(
      decoration: BoxDecoration(
        border: first ? null : Border(top: BorderSide(color: gn.line)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 11),
        child: row,
      ),
    );
  }
}
