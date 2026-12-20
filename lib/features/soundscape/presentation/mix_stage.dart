import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/design/design.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/mascot/puff.dart';
import '../../../core/scene/top_bar_fade.dart';
import '../../../core/widgets/widgets.dart';
import 'sound_mix_cubit.dart';
import 'sound_mix_widgets.dart';

/// The Sounds tab's face (GoodNight Studio › Sounds) on the
/// [SoundMixCubit]'s mix, which the tab and Night setup's sheet (NS2 A)
/// both show: the theme's scene, the overline and the mix's title, the
/// theme chips under them, the mix as orbs, and the timer, play or stop,
/// and Save mix under those.
class MixStage extends StatelessWidget {
  const MixStage({
    super.key,
    required this.titleTop,
    this.band,
    this.topBarFade = false,
  });

  /// Where the overline starts.
  final double titleTop;

  /// Lays the overline and title it is given at [titleTop], with what its
  /// place adds; the title alone, padded down, when null.
  final Widget Function(Widget title)? band;

  /// The [TopBarFade] over the scene, under a top bar's buttons.
  final bool topBarFade;

  @override
  Widget build(
    BuildContext context,
  ) => BlocBuilder<SoundMixCubit, SoundMixState>(
    builder: (context, state) {
      final c = context.gn;
      final title = Padding(
        padding: const EdgeInsetsDirectional.only(start: 22, end: 18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.l10n.soundscapePageLabel,
              style: GnType.label.copyWith(color: c.inkMuted, letterSpacing: 1),
            ),
            const SizedBox(height: 2),
            Text(state.title ?? '', style: GnType.hero.copyWith(color: c.ink)),
          ],
        ),
      );
      return Stack(
        fit: StackFit.expand,
        children: [
          mixScene(state),
          if (topBarFade)
            const Positioned(left: 0, right: 0, top: 0, child: TopBarFade()),
          if (state.failed) ...[
            Center(
              child: GnStatusView.empty(
                art: const Puff(state: PuffState.idle, size: 120),
                title: context.l10n.soundscapePageFailedTitle,
                message: context.l10n.soundscapePageFailedMessage,
              ),
            ),
            // The sheet's grabber and ✕ stay, so it can always be closed.
            if (band case final band?)
              Positioned(left: 0, right: 0, top: 0, child: band(title)),
          ] else ...[
            // The orbs end above the controls and their highest stays
            // under the chips: on a short screen they shrink instead.
            Positioned.fill(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(height: titleTop + 28),
                  Expanded(
                    child: LayoutBuilder(
                      builder: (context, box) => Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Positioned(
                            left: 0,
                            right: 0,
                            top: MixOrbs.topIn(box, SoundOrbsGeometry.headroom),
                            bottom: 0,
                            child: const MixOrbs(),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const MixControls(onScene: true),
                  SizedBox(height: MediaQuery.paddingOf(context).bottom),
                ],
              ),
            ),
            // The chips follow the title, so large text pushes them
            // down instead of under it.
            Positioned(
              left: 0,
              right: 0,
              top: 0,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  switch (band) {
                    final band? => band(title),
                    null => Padding(
                      padding: EdgeInsets.only(top: titleTop),
                      child: title,
                    ),
                  },
                  // The 38 high chips, in their 44 high targets, end
                  // above the orbs' highest.
                  const SizedBox(height: 12),
                  const ThemeChips(onScene: true),
                ],
              ),
            ),
          ],
        ],
      );
    },
  );
}

/// Night setup's sounds (NS2 A): the Sounds tab rising as a sheet over
/// [context], on [cubit]'s mix, nearly as tall as the screen. Its grabber
/// and title band drag it down to close, as ✕ closes it; the chips, orbs
/// and controls keep their own drags.
Future<void> showMixerSheet(BuildContext context, SoundMixCubit cubit) =>
    presentGnSheet<void>(
      context,
      fixed: true,
      builder: (sheetContext) {
        final media = MediaQuery.of(sheetContext);
        return BlocProvider.value(
          value: cubit,
          // The sheet's own messenger, so its notices float over it rather
          // than behind it on the page's, and above its controls, as on the
          // tab: the Scaffold places them clear of the bottom view padding.
          child: MediaQuery(
            data: media.copyWith(
              viewPadding: media.viewPadding.copyWith(
                bottom: media.viewPadding.bottom + MixControls.height,
              ),
            ),
            child: ScaffoldMessenger(
              child: Scaffold(
                backgroundColor: Colors.transparent,
                // The sheet itself rides above the keyboard.
                resizeToAvoidBottomInset: false,
                body: MediaQuery(
                  data: media,
                  child: const MixNotices(child: _MixerSheet()),
                ),
              ),
            ),
          ),
        );
      },
    );

class _MixerSheet extends StatelessWidget {
  const _MixerSheet();

  @override
  Widget build(BuildContext context) => SizedBox.expand(
    child: ClipRRect(
      borderRadius: const BorderRadius.vertical(
        top: Radius.circular(GnRadius.sheet),
      ),
      child: MixStage(
        titleTop: GnSheetDragBand.childTop,
        band: (title) => GnSheetDragBand(child: title),
      ),
    ),
  );
}
