import '../../analytics/domain/analytics.dart';

import 'dart:math';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/design/design.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/widgets/gn_tappable.dart';
import '../../../core/widgets/widgets.dart';
import 'sound_mix_cubit.dart';
import 'sound_mix_widgets.dart';

/// Sleep mode's sounds (SM A), as dim as its other controls: play or
/// pause, the theme and the time left ("32 min left", or "All night").
/// Shown once the sounds have played while it is open, so pausing them
/// leaves the way to play them again. Played again with sounds no longer
/// on the device, it turns while they download.
class SleepSoundsControl extends StatelessWidget {
  const SleepSoundsControl({super.key, required this.now});

  /// The minute Sleep mode shows, for the time left.
  final DateTime now;

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => sl<SoundMixCubit>(param1: SoundPlace.sleepMode)..load(),
    child: MixNotices(child: _Control(now: now)),
  );
}

class _Control extends StatefulWidget {
  const _Control({required this.now});

  final DateTime now;

  @override
  State<_Control> createState() => _ControlState();
}

class _ControlState extends State<_Control> {
  var _shown = false;

  @override
  Widget build(BuildContext context) {
    final state = context.watch<SoundMixCubit>().state;
    final title = state.title;
    _shown |= state.playing;
    if (!_shown || title == null) return const SizedBox.shrink();
    final color = context.gn.inkMuted.withValues(alpha: .42);
    final style = GnType.bodySm.copyWith(
      fontSize: 14,
      fontWeight: FontWeight.w700,
      color: color,
    );
    final l10n = context.l10n;
    final left = switch (state.endsAt) {
      _ when !state.playing => null,
      null => l10n.soundscapeAllNight,
      final end => l10n.soundscapeMinutesLeft(_minutesLeft(end, state.timer)),
    };
    return GnTappable(
      onTap: state.starting ? null : context.read<SoundMixCubit>().togglePlay,
      semanticLabel: state.starting
          ? l10n.soundscapeGetting(title)
          : state.playing
          ? l10n.soundscapePause(title)
          : l10n.soundscapePlay(title),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 44),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 8,
          children: [
            if (state.starting)
              GnSpinner(color: color, size: 16)
            else
              GnIcon(
                state.playing ? GnIcons.pause : GnIcons.play,
                size: 16,
                color: color,
              ),
            Text(
              left == null ? title : l10n.soundscapeControlLine(title, left),
              style: style,
            ),
          ],
        ),
      ),
    );
  }

  /// Whole minutes to [end], rounded up, from the minute shown.
  /// Rounded up, but never past the [timer]'s length: [SleepSoundsControl.now]
  /// ticks once a minute, so just after play it lags behind.
  int _minutesLeft(DateTime end, Duration? timer) {
    final seconds = end.difference(widget.now).inSeconds;
    final minutes = seconds <= 0 ? 0 : (seconds + 59) ~/ 60;
    return timer == null ? minutes : min(minutes, timer.inMinutes);
  }
}
