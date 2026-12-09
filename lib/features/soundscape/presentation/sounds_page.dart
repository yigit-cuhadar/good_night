import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/design/design.dart';
import '../../../core/mascot/puff.dart';
import '../../../core/scene/theme_scene.dart';
import '../../../core/scene/top_bar_fade.dart';
import '../../../core/widgets/widgets.dart';
import 'sound_mix_cubit.dart';
import 'sound_mix_widgets.dart';

/// The Sounds tab (GoodNight Studio › Sounds): the theme's scene, the
/// theme chips, the mix as orbs, and the timer, play or stop, and Save mix
/// under them.
class SoundsPage extends StatelessWidget {
  const SoundsPage({super.key});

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
        return Stack(
          fit: StackFit.expand,
          children: [
            ThemeScene(
              theme: themeScene(state.mix?.theme),
              thunder: state.thundering,
            ),
            const Positioned(left: 0, right: 0, top: 0, child: TopBarFade()),
            if (state.failed)
              const Center(
                child: GnStatusView.empty(
                  art: Puff(state: PuffState.idle, size: 120),
                  title: 'Sounds could not open',
                  message: 'Close the app and open it again.',
                ),
              )
            else ...[
              // The orbs end above the controls and their highest stays
              // under the chips: on a short screen they shrink instead.
              Positioned.fill(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(height: top + 34),
                    Expanded(
                      child: LayoutBuilder(
                        builder: (context, box) => Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Positioned(
                              left: 0,
                              right: 0,
                              top: MixOrbs.topIn(
                                box,
                                SoundOrbsGeometry.headroom,
                              ),
                              bottom: 0,
                              child: const MixOrbs(),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const MixControls(onScene: true),
                  ],
                ),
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
                child: const ThemeChips(onScene: true),
              ),
            ],
          ],
        );
      },
    ),
  );
}
