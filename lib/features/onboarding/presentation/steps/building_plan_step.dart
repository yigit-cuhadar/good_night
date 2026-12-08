import 'package:flutter/foundation.dart';

import 'dart:math' as math;

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/design/design.dart';
import '../../../../core/mascot/puff.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../profile/domain/profile.dart';
import '../../domain/onboarding_moments.dart';
import '../../domain/plan_lines.dart';
import '../onboarding_cubit.dart';
import '../plan_lines_cubit.dart';
import '../plan_rows.dart';
import 'step_layout.dart';

/// Building your plan (Studio › Onboarding · Building your plan, P2 A):
/// the person's own answers arrive one line at a time, each turned into
/// what the plan makes of it, its numbers rolling into place and a light
/// tap as it is ticked. See my plan works once the last line is ticked.
class BuildingPlanStep extends StatelessWidget {
  const BuildingPlanStep({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => sl<PlanLinesCubit>()..load(),
    child: BlocBuilder<PlanLinesCubit, List<PlanLine>?>(
      builder: (context, lines) => lines == null
          ? const _Building(lines: [], ready: false)
          : _Building(key: const ValueKey('lines'), lines: lines, ready: true),
    ),
  );
}

class _Building extends StatefulWidget {
  const _Building({super.key, required this.lines, required this.ready});

  final List<PlanLine> lines;

  /// The lines are read; before, nothing arrives.
  final bool ready;

  @override
  State<_Building> createState() => _BuildingState();
}

class _BuildingState extends State<_Building>
    with SingleTickerProviderStateMixin {
  late final _ticks = PlanRowTicks(
    context.read<OnboardingMoments>(),
    widget.lines.length,
  );
  late final _done = widget.lines.isEmpty
      ? 0.0
      : planRowsDone(widget.lines.length);
  late final _clock = AnimationController(
    vsync: this,
    duration: Duration(milliseconds: (_done * 1000).round()),
  );

  @override
  void initState() {
    super.initState();
    if (!widget.ready || widget.lines.isEmpty) return;
    _clock
      ..addListener(() => _ticks.at(_seconds))
      ..addStatusListener((status) {
        if (status.isCompleted) setState(() {});
      })
      ..forward();
  }

  double get _seconds => _clock.value * _done;

  @override
  void dispose() {
    _clock.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    return StepLayout(
      content: [
        const SizedBox(height: 4),
        const Center(child: Puff(state: PuffState.happy, size: 90)),
        const SizedBox(height: 12),
        Text(
          'Building your plan',
          textAlign: TextAlign.center,
          style: GnType.heading.copyWith(color: gn.ink),
        ),
        const SizedBox(height: GnSpace.sm),
        Text(
          'From your answers, one step at a time.',
          textAlign: TextAlign.center,
          style: GnType.body.copyWith(color: gn.inkMuted),
        ),
        const SizedBox(height: GnSpace.lg),
        AnimatedBuilder(
          animation: _clock,
          builder: (context, _) {
            final seconds = _seconds;
            final shown = [
              for (final (i, line) in widget.lines.indexed)
                if (widget.ready && seconds >= planRowArrivesAt(i))
                  _LineRow(line: line, row: i, seconds: seconds),
            ];
            return AnimatedSize(
              duration: GnMotion.quick,
              alignment: Alignment.topCenter,
              child: shown.isEmpty
                  ? const SizedBox(width: double.infinity)
                  : GnListCard(children: shown),
            );
          },
        ),
      ],
      actions: BottomActions(
        children: [
          GnButton(
            label: 'See my plan',
            fullWidth: true,
            onPressed:
                widget.ready && (widget.lines.isEmpty || _clock.isCompleted)
                ? () => context.read<OnboardingCubit>().next()
                : null,
          ),
        ],
      ),
    );
  }
}

/// One line [seconds] into the step: sliding in, working with its
/// numbers rolling and its bar filling, then ticked.
class _LineRow extends StatelessWidget {
  const _LineRow({
    required this.line,
    required this.row,
    required this.seconds,
  });

  final PlanLine line;
  final int row;
  final double seconds;

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    final (answer, result) = _words(context, line);
    final arrived = planRowArrived(row, seconds);
    final worked = planRowWorked(row, seconds);
    final ticked = planRowTicked(row, seconds);
    final working = ticked == 0;
    return Opacity(
      opacity: arrived,
      child: Transform.translate(
        offset: Offset(0, 8 * (1 - arrived)),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      answer,
                      style: GnType.body.copyWith(
                        color: gn.ink,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '→ ${rollingDigits(result, worked)}',
                      style: GnType.bodySm.copyWith(
                        color: gn.inkMuted,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                    if (working) ...[const SizedBox(height: 6), _Bar(worked)],
                  ],
                ),
              ),
              const SizedBox(width: 12),
              SizedBox.square(
                dimension: 20,
                child: working
                    ? Center(child: _Working(turn: seconds))
                    : Opacity(
                        opacity: ticked,
                        child: Transform.scale(
                          scale: .4 + .6 * ticked,
                          child: GnIcon(
                            GnIcons.check,
                            size: 20,
                            color: gn.success,
                          ),
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A working line's thin bar.
class _Bar extends StatelessWidget {
  const _Bar(this.value);

  final double value;

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    return ClipRRect(
      borderRadius: BorderRadius.circular(2),
      child: SizedBox(
        height: 4,
        child: Stack(
          fit: StackFit.expand,
          children: [
            ColoredBox(color: gn.ink.withValues(alpha: .12)),
            FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: value,
              child: ColoredBox(color: gn.accent),
            ),
          ],
        ),
      ),
    );
  }
}

/// A working line's spinning arc, [turn] seconds round.
class _Working extends StatelessWidget {
  const _Working({required this.turn});

  final double turn;

  @override
  Widget build(BuildContext context) => Transform.rotate(
    angle: turn * 2 * math.pi,
    child: CustomPaint(
      size: const Size.square(18),
      painter: _ArcPainter(context.gn.accent),
    ),
  );
}

class _ArcPainter extends CustomPainter {
  const _ArcPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) => canvas.drawArc(
    Offset.zero & size,
    0,
    1.5 * math.pi,
    false,
    Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5,
  );

  @override
  bool shouldRepaint(_ArcPainter old) => old.color != color;
}

/// The answer and its result as the line reads them.
(String, String) _words(BuildContext context, PlanLine line) {
  String clock(int minute) => gnFormatTime(
    TimeOfDay(hour: minute ~/ 60, minute: minute % 60),
    use24h: gnUse24h(context),
  );
  String span(int minutes) => gnFormatDuration(Duration(minutes: minutes));
  return switch (line) {
    TargetsLine() => (
      'Wake ${clock(line.wakeMinute)}, ${span(line.goalMinutes)} of sleep',
      'bed at ${clock(line.bedMinute)}, '
          'lights out by ${clock(line.lightsOutMinute)}',
    ),
    ConcernsLine() => (_concerns(line), 'your report ${_watches(line.count)}'),
    RoomLine() => (
      'Your room rests at ${line.restDb} dB',
      'Puff notes sounds above ${line.notedAboveDb} dB',
    ),
    WatchLine() => (
      '${defaultTargetPlatform == TargetPlatform.iOS ? 'Apple Watch' : 'Health Connect'}, '
          'last ${line.nights} nights',
      [
        '${span(line.asleepMinutes)} on average',
        if (line.toGainMinutes case final gain?) '${span(gain)} to gain',
      ].join(' · '),
    ),
    SunriseLine() => (
      'Sunrise ${clock(line.sunriseMinute)} where you are',
      switch (line.smartFromMinute) {
        final from? =>
          'smart window ${clock(from)} – ${clock(line.wakeMinute)}',
        null => 'wake at ${clock(line.wakeMinute)}',
      },
    ),
  };
}

/// Shown concerns at most; the rest are counted.
const _shownConcerns = 3;

/// "Waking at night, late caffeine", or "…, stress and 2 more".
String _concerns(ConcernsLine line) {
  final names = [
    for (final r in line.reasons) _reasonWords(r),
    for (final f in line.factors) _factorWords(f),
  ];
  final shown = names.take(_shownConcerns).join(', ');
  final more = names.length - _shownConcerns;
  final text = more > 0 ? '$shown and $more more' : shown;
  return '${text[0].toUpperCase()}${text.substring(1)}';
}

String _watches(int count) => switch (count) {
  1 => 'watches it',
  2 => 'watches both',
  _ =>
    'watches all ${count <= _countWords.length + 2 ? _countWords[count - 3] : '$count'}',
};

const _countWords = [
  'three',
  'four',
  'five',
  'six',
  'seven',
  'eight',
  'nine',
  'ten',
];

String _reasonWords(SleepReason reason) => switch (reason) {
  SleepReason.fallingAsleep => 'falling asleep',
  SleepReason.sleepingThrough => 'waking at night',
  SleepReason.wakingRested => 'waking tired',
  SleepReason.snoring => 'snoring',
  // Left out of the line (planLines).
  SleepReason.understandingSleep => 'understanding your sleep',
};

String _factorWords(SleepFactor factor) => switch (factor) {
  SleepFactor.stress => 'stress',
  SleepFactor.snoring => 'snoring',
  SleepFactor.lateScreens => 'late screens',
  SleepFactor.irregularSchedule => 'an irregular schedule',
  SleepFactor.racingThoughts => 'racing thoughts',
  SleepFactor.temperature => "your room's temperature",
  SleepFactor.partner => 'a partner',
  SleepFactor.children => 'children',
  SleepFactor.pet => 'a pet',
  SleepFactor.noise => 'noise',
  SleepFactor.bathroomBreaks => 'bathroom breaks',
  SleepFactor.caffeine => 'late caffeine',
  SleepFactor.alcohol => 'alcohol',
};
