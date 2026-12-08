import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/design/design.dart';
import '../../../core/widgets/widgets.dart';
import '../domain/soundscape.dart';
import 'sound_mix_cubit.dart';

/// A layer's orb icon (GoodNight Studio › SoundOrbs).
GnIconData layerIcon(String id) => switch (id) {
  'ambient_pad' => GnIcons.pad,
  'light_rain' || 'heavy_rain' => GnIcons.rain,
  'night_forest' => GnIcons.forest,
  'soft_piano' => GnIcons.piano,
  'kalimba' => GnIcons.kalimba,
  'fireplace' => GnIcons.fire,
  'ocean' || 'stream' => GnIcons.waves,
  'owl' => GnIcons.owl,
  'wind' => GnIcons.wind,
  'thunder' => GnIcons.thunder,
  _ => GnIcons.noiseLayer,
};

/// The [SoundMixCubit]'s mix as [SoundOrbs], scaled down to fit a narrow
/// screen.
class MixOrbs extends StatelessWidget {
  const MixOrbs({super.key});

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<SoundMixCubit, SoundMixState>(
        builder: (context, state) {
          final library = state.library;
          final mix = state.mix;
          if (library == null || mix == null) return const SizedBox.shrink();
          final cubit = context.read<SoundMixCubit>();
          SoundOrb orb(String id, double volume) => SoundOrb(
            id: id,
            label: library.layer(id)?.name ?? id,
            icon: layerIcon(id),
            volume: volume,
          );
          return Align(
            alignment: Alignment.topCenter,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: SoundOrbs(
                ring: [for (final l in mix.layers) orb(l.id, l.volume)],
                floating: [for (final id in state.others) orb(id, 0)],
                addedVolume: SoundMix.addedVolume,
                onAdd: cubit.add,
                onRemove: cubit.remove,
                onVolume: cubit.setVolume,
              ),
            ),
          );
        },
      );
}

/// The themes in one scrolling row, the mix's theme picked; picking one
/// fills the ring with its layers.
class ThemeChips extends StatelessWidget {
  const ThemeChips({super.key, this.onScene = false});

  /// Outlined in white, over the night chapter's stars.
  final bool onScene;

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<SoundMixCubit, SoundMixState>(
        builder: (context, state) {
          final themes = state.library?.themes ?? const <SoundTheme>[];
          return SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Row(
              children: [
                for (final (i, theme) in themes.indexed) ...[
                  if (i > 0) const SizedBox(width: GnSpace.sm),
                  GnChip.tag(
                    theme.name,
                    selected: theme.id == state.mix?.theme,
                    onScene: onScene,
                    onTap: () =>
                        context.read<SoundMixCubit>().pickTheme(theme.id),
                  ),
                ],
              ],
            ),
          );
        },
      );
}
