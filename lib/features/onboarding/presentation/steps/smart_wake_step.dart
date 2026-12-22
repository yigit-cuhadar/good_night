import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/design/design.dart';
import '../../../../core/l10n/l10n.dart';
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
            showGnSnackbar(
              context,
              context.l10n.onboardingAlarmSaveFailed,
              kind: GnSnackbarKind.error,
            );
          }
        },
        builder: (context, state) {
          final targets = state.targets;
          if (targets == null) return const SizedBox.expand();
          return _FullScreen(
            child: Stack(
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
                    child: _Panel(state: state),
                  ),
                ),
              ],
            ),
          );
        },
      );
}

/// Lays [child], a scene, over the whole screen, behind the back button
/// and the bar, though the step's own box starts under them. Taps reach
/// it only inside the box.
class _FullScreen extends StatefulWidget {
  const _FullScreen({required this.child});

  final Widget child;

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
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Positioned(
          left: 0,
          right: 0,
          top: -_top,
          height: screen,
          child: widget.child,
        ),
      ],
    );
  }
}

/// The ask: "Wake up by" and its wheel, the window chips and what they
/// mean for the morning and the bed, and Set alarm, pinned where every
/// step's buttons are ([BottomActions]).
class _Panel extends StatelessWidget {
  const _Panel({required this.state});

  final SmartWakeState state;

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
    final l10n = context.l10n;
    final cubit = context.read<SmartWakeCubit>();
    final targets = state.targets!;
    final wake = _clock(context, targets.wakeTime);
    final bed = _clock(context, state.bed!);
    final goal = gnFormatDuration(Duration(minutes: targets.goalMinutes));
    final off = state.window == AlarmSettings.off;
    const windows = [AlarmSettings.off, ...AlarmSettings.windows];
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
          BottomActions.bottom(context),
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
                    l10n.onboardingWakeUpBy,
                    style: GnType.bodySm.copyWith(
                      fontWeight: FontWeight.w800,
                      color: c.inkMuted,
                    ),
                  ),
                ),
                GnTappable(
                  semanticLabel: l10n.onboardingWakeUpBySemantics(wake),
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
            GnChipRow(
              labels: [
                l10n.onboardingWindowOff,
                for (final option in AlarmSettings.windows)
                  gnFormatDuration(option),
              ],
              selected: windows.indexOf(state.window),
              large: true,
              onTap: (i) {
                if (windows[i] == state.window) return;
                context.read<OnboardingMoments>().play(
                  OnboardingMoment.selectionTick,
                );
                cubit.setWindow(windows[i]);
              },
            ),
            Text(
              off
                  ? l10n.onboardingAlarmAtWake(wake)
                  : l10n.onboardingAlarmBetween(from, wake),
              textAlign: TextAlign.center,
              style: line,
            ),
            _IconLine(
              icon: GnIcons.moon,
              iconSize: 16,
              text: off
                  ? l10n.onboardingBedStays(bed, goal)
                  : l10n.onboardingBedMoves(bed, goal),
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
              text: l10n.onboardingNeverAfter(wake),
              style: line.copyWith(fontWeight: FontWeight.w800),
            ),
            GnBottomControls(
              child: GnButton(
                label: l10n.onboardingSetAlarm,
                fullWidth: true,
                busy: state.saving,
                onPressed: state.saving ? null : cubit.setAlarm,
              ),
            ),
            if (state.systemAsks)
              Text(
                l10n.onboardingSystemAsksNext(
                  defaultTargetPlatform == TargetPlatform.iOS
                      ? 'iOS'
                      : 'Android',
                ),
                textAlign: TextAlign.center,
                style: GnType.bodySm.copyWith(color: c.inkMuted),
              ),
          ],
        ),
      ),
    );
  }

  /// The time wheel turns freely; while the time on it is outside the wakes
  /// offered (Studio › D2b A), a line names them and Save is off.
  static Future<void> _pickWake(
    BuildContext context,
    UserTargets targets,
    ValueChanged<int> onPicked,
  ) async {
    final use24h = gnUse24h(context);
    String clock(int minutes) => gnFormatTime(
      TimeOfDay(hour: minutes ~/ 60, minute: minutes % 60),
      use24h: use24h,
    );
    var picked = targets.wakeTime;
    final wake = await presentGnSheet<int>(
      context,
      builder: (sheetContext) => StatefulBuilder(
        builder: (sheetContext, setState) => GnBottomSheet(
          title: context.l10n.onboardingWakeUpBy,
          message: context.l10n.onboardingWakeSheetMessage,
          onClose: () => Navigator.pop(sheetContext),
          actionLabel: context.l10n.onboardingSave,
          onAction: UserTargets.offersWake(picked)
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
              GnLimitLine(
                context.l10n.onboardingWakeOutOfRange(
                  clock(UserTargets.earliestWake),
                  clock(UserTargets.latestWake),
                ),
                shown: !UserTargets.offersWake(picked),
              ),
            ],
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
