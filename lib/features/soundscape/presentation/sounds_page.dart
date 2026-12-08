import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/design/design.dart';
import '../../../core/mascot/puff.dart';
import '../../../core/widgets/gn_tappable.dart';
import '../../../core/widgets/widgets.dart';
import '../domain/soundscape.dart';
import 'sound_mix_cubit.dart';
import 'sound_mix_widgets.dart';

/// The Sounds tab (GoodNight Studio › Sounds): the theme chips, the mix
/// as orbs, and the timer, play or stop, and Save mix under them.
class SoundsPage extends StatelessWidget {
  const SoundsPage({super.key});

  /// The page's glow behind the ring, as the studio draws it.
  static const _glow = Color(0xFF2A2060);

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => sl<SoundMixCubit>(param1: false)..load(),
    child: BlocConsumer<SoundMixCubit, SoundMixState>(
      listenWhen: (before, now) => now.notices != before.notices,
      listener: (context, state) => switch (state.notice) {
        SoundMixNotice.saved => showGnSnackbar(context, 'Mix saved.'),
        SoundMixNotice.notSaved => showGnSnackbar(
          context,
          'Could not save the mix.',
          actionLabel: 'Try again',
          onAction: context.read<SoundMixCubit>().save,
          error: true,
        ),
        SoundMixNotice.notPlayed => showGnSnackbar(
          context,
          'Could not play the sounds.',
          error: true,
        ),
        null => null,
      },
      builder: (context, state) {
        final c = context.gn;
        final top = MediaQuery.paddingOf(context).top;
        return DecoratedBox(
          decoration: BoxDecoration(
            gradient: RadialGradient(
              center: const Alignment(0, -.2),
              radius: 1.2,
              colors: [_glow, c.groundDeep],
              stops: const [0, .7],
            ),
          ),
          child: state.failed
              ? const Center(
                  child: GnStatusView.empty(
                    art: Puff(state: PuffState.idle, size: 120),
                    title: 'Sounds could not open',
                    message: 'Close the app and open it again.',
                  ),
                )
              : Stack(
                  fit: StackFit.expand,
                  children: [
                    Positioned(
                      left: 0,
                      right: 0,
                      top: top + 34,
                      bottom: 0,
                      child: const MixOrbs(),
                    ),
                    Positioned(
                      left: 22,
                      right: 18,
                      top: top + 6,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'SOUNDS',
                            style: GnType.label.copyWith(
                              color: c.inkMuted,
                              letterSpacing: 1,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            state.theme?.name ?? '',
                            style: GnType.hero.copyWith(color: c.ink),
                          ),
                        ],
                      ),
                    ),
                    Positioned(
                      left: 0,
                      right: 0,
                      top: top + 76,
                      child: const ThemeChips(),
                    ),
                    const Positioned(
                      left: 0,
                      right: 0,
                      bottom: 0,
                      child: _Controls(),
                    ),
                  ],
                ),
        );
      },
    ),
  );
}

/// The timer, play or stop, and Save mix.
class _Controls extends StatelessWidget {
  const _Controls();

  static String timerLabel(Duration? timer) =>
      timer == null ? 'All night' : '${timer.inMinutes} min';

  @override
  Widget build(BuildContext context) {
    final c = context.gn;
    final cubit = context.read<SoundMixCubit>();
    final state = context.watch<SoundMixCubit>().state;
    final ready = state.mix != null;
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 12, 18, 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GnChip.action(
            timerLabel(state.timer),
            icon: GnIcons.timer,
            // Until the owner picks how the timer is chosen: each tap
            // takes the next length.
            onTap: () => cubit.setTimer(
              soundTimers[(soundTimers.indexOf(state.timer) + 1) %
                  soundTimers.length],
            ),
          ),
          GnTappable(
            onTap: ready ? cubit.togglePlay : null,
            semanticLabel: state.playing
                ? 'Stop the sounds'
                : 'Play the sounds',
            child: Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: c.accent,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: c.accent.withValues(alpha: .35),
                    blurRadius: 24,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              alignment: Alignment.center,
              child: GnIcon(
                state.playing ? GnIcons.pause : GnIcons.play,
                size: 28,
                color: c.onAccent,
              ),
            ),
          ),
          GnChip.action(
            'Save mix',
            icon: GnIcons.heart,
            onTap: ready ? cubit.save : null,
          ),
        ],
      ),
    );
  }
}
