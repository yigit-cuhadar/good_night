import 'dart:math' as math;

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/design/design.dart';
import '../../../core/scene/theme_scene.dart';
import '../../../core/widgets/gn_tappable.dart';
import '../../../core/widgets/widgets.dart';
import '../domain/soundscape.dart';
import 'sound_mix_cubit.dart';

/// A layer's orb icon (GoodNight Studio › SoundOrbs).
GnIconData layerIcon(String id) => switch (id) {
  'ambient_pad' => GnIcons.pad,
  'light_rain' => GnIcons.rain,
  'heavy_rain' => GnIcons.heavyRain,
  'fan' => GnIcons.fan,
  'white_noise' => GnIcons.whiteNoise,
  'pink_noise' => GnIcons.pinkNoise,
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

/// A theme's scene behind the Sounds tab's ring; Night garden's for a
/// theme without its own.
SceneTheme themeScene(String? theme) => switch (theme) {
  'rainy_cabin' => SceneTheme.rainyCabin,
  'storm' => SceneTheme.storm,
  'fireside' => SceneTheme.fireside,
  'forest_night' => SceneTheme.forestNight,
  'ocean' => SceneTheme.ocean,
  'noise' => SceneTheme.noise,
  _ => SceneTheme.nightGarden,
};

/// The [SoundMixCubit]'s mix as [SoundOrbs], scaled down to fit a narrow
/// screen.
class MixOrbs extends StatelessWidget {
  const MixOrbs({super.key});

  /// Where the orbs begin in a [box] whose top [clear] they keep off (the
  /// theme chips): the canvas reaches above by its empty headroom, so the
  /// ring sits high, yet its highest orb floats clear at whatever scale
  /// the canvas fits the box.
  static double topIn(BoxConstraints box, double clear) {
    const size = SoundOrbsGeometry.size;
    final headroom = SoundOrbsGeometry.headroom;
    final scale = [
      1.0,
      box.maxWidth / size.width,
      (box.maxHeight - clear) / (size.height - headroom),
    ].reduce(math.min);
    return clear - headroom * scale;
  }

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

  /// Outlined in white, over the night chapter's stars or the Sounds
  /// tab's scene.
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

/// The mixer's timer, play or stop, and Save mix.
class MixControls extends StatelessWidget {
  const MixControls({super.key, this.onScene = false});

  /// The chips outlined in white, over the Sounds tab's scene.
  final bool onScene;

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
            soundTimerLabel(state.timer),
            icon: GnIcons.timer,
            onScene: onScene,
            onTap: () => pickSoundTimer(context),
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
            onScene: onScene,
            onTap: ready ? cubit.save : null,
          ),
        ],
      ),
    );
  }
}

/// "45 min", or "All night" for no timer.
String soundTimerLabel(Duration? timer) =>
    timer == null ? 'All night' : '${timer.inMinutes} min';

/// The timer's sheet (TP A): the five lengths, the [SoundMixCubit]'s
/// ticked; a tap sets it.
Future<void> pickSoundTimer(BuildContext context) async {
  final cubit = context.read<SoundMixCubit>();
  final c = context.gn;
  final picked = await presentGnSheet<({Duration? timer})>(
    context,
    builder: (sheetContext) => GnBottomSheet(
      title: 'Stop sounds after',
      child: GnListCard(
        children: [
          for (final timer in soundTimers)
            GnListRow(
              title: soundTimerLabel(timer),
              trailing: timer == cubit.state.timer
                  ? GnIcon(GnIcons.check, size: 20, color: c.accent)
                  : const SizedBox.shrink(),
              onTap: () => Navigator.pop(sheetContext, (timer: timer)),
            ),
        ],
      ),
    ),
  );
  if (picked != null) await cubit.setTimer(picked.timer);
}

/// The Sounds tab's mixer as a sheet over [context] (Night setup, NS A),
/// on [cubit]'s mix: the theme chips, the orbs and the controls.
Future<void> showMixerSheet(BuildContext context, SoundMixCubit cubit) =>
    presentGnSheet<void>(
      context,
      fixed: true,
      builder: (sheetContext) => BlocProvider.value(
        value: cubit,
        child: GnBottomSheet(
          title: 'Sounds',
          onClose: () => Navigator.pop(sheetContext),
          child: const Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ThemeChips(),
              SizedBox(height: mixerSheetOrbs, child: MixOrbs()),
              MixControls(),
            ],
          ),
        ),
      ),
    );

/// The height of the orbs in the mixer's sheet.
const mixerSheetOrbs = 380.0;
