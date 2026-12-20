import '../../analytics/domain/analytics.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/design/design.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/widgets/gn_tappable.dart';
import '../../../core/widgets/widgets.dart';
import 'mix_stage.dart';
import 'sound_mix_cubit.dart';
import 'sound_mix_widgets.dart';

/// Night setup's Sounds card (NS A): the mix's theme and its timer while
/// it plays, or Off; a tap opens the mixer as a sheet (NS2 A). Playing all
/// night, it says the night's sounds will not be listened for.
class NightSoundsCard extends StatelessWidget {
  const NightSoundsCard({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => sl<SoundMixCubit>(param1: SoundPlace.nightSetup)..load(),
    child: const _Card(),
  );
}

class _Card extends StatelessWidget {
  const _Card();

  @override
  Widget build(BuildContext context) {
    final c = context.gn;
    final state = context.watch<SoundMixCubit>().state;
    final title = state.title;
    if (title == null) return const SizedBox.shrink();
    final l10n = context.l10n;
    final timer = soundTimerLabel(l10n, state.timer);
    return GnCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 6,
        children: [
          Text(
            l10n.soundscapeCardTitle,
            style: GnType.bodySm.copyWith(
              fontWeight: FontWeight.w800,
              color: c.inkMuted,
            ),
          ),
          GnTappable(
            onTap: () => showMixerSheet(context, context.read<SoundMixCubit>()),
            semanticLabel: state.playing
                ? l10n.soundscapeCardOn(title, timer)
                : l10n.soundscapeCardOffLabel(title),
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 44),
              child: Row(
                spacing: 10,
                children: [
                  GnIcon(GnIcons.sounds, size: 20, color: c.accent),
                  Expanded(
                    child: Text(
                      title,
                      style: GnType.body.copyWith(color: c.ink),
                    ),
                  ),
                  Text(
                    state.playing ? timer : l10n.soundscapeCardOff,
                    style: GnType.body.copyWith(
                      fontWeight: FontWeight.w800,
                      color: state.playing ? c.accent : c.inkMuted,
                    ),
                  ),
                  GnIcon(GnIcons.chevron, size: 18, color: c.inkSubtle),
                ],
              ),
            ),
          ),
          if (state.playing && state.timer == null)
            Text(
              l10n.soundscapeCardAllNight,
              style: GnType.bodySm.copyWith(color: c.ink),
            ),
        ],
      ),
    );
  }
}
