import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/design/design.dart';
import '../../../../core/scene/sleep_wave.dart';
import '../../../../core/widgets/gn_tappable.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../alarm/domain/alarm_settings.dart';
import '../../../night/domain/sleep_targets.dart';
import '../../domain/onboarding_moments.dart';
import '../onboarding_cubit.dart';
import '../smart_wake_cubit.dart';

/// Smart wake and tonight's alarm in one scene (Studio › Onboarding ·
/// Smart wake): the SleepWave's two acts, then the window to pick in a
/// panel with "Wake up by" and Set alarm, which saves them and asks for
/// notifications (Studio › D3 A).
class SmartWakeStep extends StatelessWidget {
  const SmartWakeStep({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => sl<SmartWakeCubit>()..load(),
    child: const _SmartWake(),
  );
}

class _SmartWake extends StatefulWidget {
  const _SmartWake();

  @override
  State<_SmartWake> createState() => _SmartWakeState();
}

class _SmartWakeState extends State<_SmartWake> {
  /// The films are over and the panel is up.
  var _choosing = false;

  void _beat(SleepWaveBeat beat) =>
      context.read<OnboardingMoments>().play(switch (beat) {
        SleepWaveBeat.hardRing => OnboardingMoment.hardRing,
        SleepWaveBeat.dawnCurtain => OnboardingMoment.dawnCurtain,
        SleepWaveBeat.puffWakes => OnboardingMoment.puffWakes,
      });

  void _choose() {
    setState(() => _choosing = true);
    context.read<OnboardingMoments>().play(OnboardingMoment.askPanel);
  }

  @override
  Widget build(BuildContext context) =>
      BlocConsumer<SmartWakeCubit, SmartWakeState>(
        listenWhen: (before, now) =>
            (now.done && !before.done) ||
            (now.failure != null && before.failure != now.failure),
        listener: (context, state) {
          if (state.done) {
            context.read<OnboardingCubit>().next();
          } else {
            showGnSnackbar(context, 'Could not save your alarm.', error: true);
          }
        },
        builder: (context, state) {
          final targets = state.targets;
          if (targets == null) return const SizedBox.expand();
          return _FullScreen(
            builder: (context, bottomInset) => Stack(
              fit: StackFit.expand,
              children: [
                SleepWave(
                  wake: targets.wakeTime,
                  window: state.window,
                  onBeat: _beat,
                  onChoice: _choose,
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: AnimatedSlide(
                    offset: _choosing ? Offset.zero : const Offset(0, 1),
                    duration: GnMotion.blend,
                    curve: Curves.easeOut,
                    child: _Panel(state: state, bottomInset: bottomInset),
                  ),
                ),
              ],
            ),
          );
        },
      );
}

/// Lays [builder]'s scene over the whole screen, behind the back button
/// and the bar, though the step's own box starts under them;
/// [builder] gets how far the screen reaches below the box. Taps reach it
/// only inside the box.
class _FullScreen extends StatefulWidget {
  const _FullScreen({required this.builder});

  final Widget Function(BuildContext context, double bottomInset) builder;

  @override
  State<_FullScreen> createState() => _FullScreenState();
}

class _FullScreenState extends State<_FullScreen> {
  var _top = 0.0;

  void _measure(Duration _) {
    final box = context.findRenderObject() as RenderBox?;
    if (!mounted || box == null || !box.hasSize) return;
    final top = box.localToGlobal(Offset.zero).dy;
    if (top != _top) setState(() => _top = top);
  }

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback(_measure);
    final screen = MediaQuery.sizeOf(context).height;
    return LayoutBuilder(
      builder: (context, box) => Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            left: 0,
            right: 0,
            top: -_top,
            height: screen,
            child: widget.builder(
              context,
              math.max(0, screen - _top - box.maxHeight),
            ),
          ),
        ],
      ),
    );
  }
}

/// The ask: "Wake up by" and its wheel, the window chips and what they
/// mean for the morning and the bed, and Set alarm.
class _Panel extends StatelessWidget {
  const _Panel({required this.state, required this.bottomInset});

  final SmartWakeState state;
  final double bottomInset;

  String _clock(BuildContext context, int minutes) => gnFormatTime(
    TimeOfDay(
      hour: minutes ~/ 60 % 24,
      minute: minutes % Duration.minutesPerHour,
    ),
    use24h: gnUse24h(context),
  );

  @override
  Widget build(BuildContext context) {
    final c = context.gn;
    final cubit = context.read<SmartWakeCubit>();
    final targets = state.targets!;
    final wake = _clock(context, targets.wakeTime);
    final bed = _clock(context, state.bed!);
    final goal = gnFormatDuration(Duration(minutes: targets.goalMinutes));
    final off = state.window == AlarmSettings.off;
    final from = _clock(
      context,
      (targets.wakeTime - state.window.inMinutes) % Duration.minutesPerDay,
    );
    final line = GnType.body.copyWith(
      fontWeight: FontWeight.w700,
      color: c.ink,
    );
    return DecoratedBox(
      decoration: BoxDecoration(
        color: c.surface,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(GnRadius.sheet),
        ),
        boxShadow: [
          BoxShadow(
            color: c.scrim.withValues(alpha: .35),
            blurRadius: 30,
            offset: const Offset(0, -10),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          GnSpace.gutter,
          GnSpace.gutter,
          GnSpace.gutter,
          math.max(30, bottomInset + GnSpace.sm),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: GnSpace.sm,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Wake up by',
                    style: GnType.bodySm.copyWith(
                      fontWeight: FontWeight.w800,
                      color: c.inkMuted,
                    ),
                  ),
                ),
                GnTappable(
                  semanticLabel: 'Wake up by $wake',
                  onTap: state.saving
                      ? null
                      : () => _pickWake(context, targets, cubit.setWake),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    spacing: 6,
                    children: [
                      GnIcon(GnIcons.alarm, size: 16, color: c.ink),
                      Text(
                        wake,
                        style: GnType.title.copyWith(
                          fontSize: 17,
                          color: c.ink,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Row(
              spacing: 6,
              children: [
                for (final option in [
                  AlarmSettings.off,
                  ...AlarmSettings.windows,
                ])
                  Expanded(
                    child: GnChip.tag(
                      option == AlarmSettings.off
                          ? 'Off'
                          : '${option.inMinutes} min',
                      selected: option == state.window,
                      wide: true,
                      onTap: () {
                        if (option == state.window) return;
                        context.read<OnboardingMoments>().play(
                          OnboardingMoment.selectionTick,
                        );
                        cubit.setWindow(option);
                      },
                    ),
                  ),
              ],
            ),
            Text(
              off
                  ? 'At $wake, even in deep sleep.'
                  : 'Between $from and $wake, at your lightest moment.',
              textAlign: TextAlign.center,
              style: line,
            ),
            _IconLine(
              icon: GnIcons.moon,
              iconSize: 16,
              text: off
                  ? 'Bed time stays at $bed for your $goal.'
                  : 'Bed time moves to $bed, so you still get $goal.',
              style: GnType.bodySm.copyWith(
                fontSize: 14,
                height: 19 / 14,
                fontWeight: FontWeight.w700,
                color: c.inkMuted,
              ),
            ),
            _IconLine(
              icon: GnIcons.shield,
              iconSize: 18,
              text: 'Never after $wake.',
              style: line.copyWith(fontWeight: FontWeight.w800),
            ),
            GnButton(
              label: 'Set alarm',
              fullWidth: true,
              busy: state.saving,
              onPressed: state.saving ? null : cubit.setAlarm,
            ),
            if (state.systemAsks)
              Text(
                '${defaultTargetPlatform == TargetPlatform.iOS ? 'iOS' : 'Android'}'
                ' asks next.',
                textAlign: TextAlign.center,
                style: GnType.bodySm.copyWith(color: c.inkMuted),
              ),
          ],
        ),
      ),
    );
  }

  /// The time wheel loops through the day; a time outside the wakes
  /// offered (Studio › D2b A) pulls it back to the nearest end.
  static Future<void> _pickWake(
    BuildContext context,
    UserTargets targets,
    ValueChanged<int> onPicked,
  ) async {
    TimeOfDay offered(int minutes) {
      final wake = minutes.clamp(
        UserTargets.earliestWake,
        UserTargets.latestWake,
      );
      return TimeOfDay(hour: wake ~/ 60, minute: wake % 60);
    }

    var picked = offered(targets.wakeTime);
    final wake = await presentGnSheet<int>(
      context,
      builder: (sheetContext) => StatefulBuilder(
        builder: (sheetContext, setState) => GnBottomSheet(
          title: 'Wake up by',
          message: 'Smart wake may ring earlier, never later.',
          onClose: () => Navigator.pop(sheetContext),
          actionLabel: 'Save',
          onAction: () =>
              Navigator.pop(sheetContext, picked.hour * 60 + picked.minute),
          child: GnTimeWheel(
            value: picked,
            onChanged: (time) =>
                setState(() => picked = offered(time.hour * 60 + time.minute)),
          ),
        ),
      ),
    );
    if (wake != null) onPicked(wake);
  }
}

/// A centred line led by an accent icon.
class _IconLine extends StatelessWidget {
  const _IconLine({
    required this.icon,
    required this.iconSize,
    required this.text,
    required this.style,
  });

  final GnIconData icon;
  final double iconSize;
  final String text;
  final TextStyle style;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisAlignment: MainAxisAlignment.center,
    spacing: GnSpace.sm,
    children: [
      GnIcon(icon, size: iconSize, color: context.gn.accent),
      Flexible(child: Text(text, style: style)),
    ],
  );
}
