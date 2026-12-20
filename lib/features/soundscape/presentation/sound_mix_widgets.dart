import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:flutter/rendering.dart' show OverflowBoxFit;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/design/design.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/scene/theme_scene.dart';
import '../../../core/widgets/gn_tappable.dart';
import '../../../core/widgets/widgets.dart';
import '../../haptics/domain/haptic_moments.dart';
import '../../haptics/presentation/haptics.dart';
import '../domain/soundscape.dart';
import 'sound_mix_cubit.dart';

/// A layer's orb icon (GoodNight Studio › SoundOrbs), by its catalog id;
/// a layer the app does not know yet gets the noise layer's.
GnIconData layerIcon(String id) => switch (id) {
  'garden_pad' => GnIcons.pad,
  'crickets' => GnIcons.cricket,
  'garden_fountain' => GnIcons.fountain,
  'pond_frogs' || 'frog_pond' => GnIcons.frog,
  'wind_chimes' => GnIcons.windChimes,
  'roof_rain' => GnIcons.rain,
  'eave_drips' => GnIcons.eaveDrips,
  'heavy_rain' => GnIcons.heavyRain,
  'room_fan' => GnIcons.fan,
  'white_noise' => GnIcons.whiteNoise,
  'pink_noise' => GnIcons.pinkNoise,
  'fireplace' => GnIcons.fire,
  'slow_waves' => GnIcons.waves,
  'harbour_creaks' => GnIcons.boat,
  'buoy_bell' => GnIcons.buoyBell,
  'forest_stream' => GnIcons.stream,
  'wolf_howl' => GnIcons.wolf,
  'owl' => GnIcons.owl,
  'sea_breeze' || 'pine_wind' || 'gale_wind' => GnIcons.wind,
  'far_thunder' || 'near_thunder' => GnIcons.thunder,
  'cabin_rumble' => GnIcons.train,
  'rail_clack' => GnIcons.rails,
  'rain_on_glass' => GnIcons.trainWindow,
  'far_horn' => GnIcons.horn,
  _ => GnIcons.noiseLayer,
};

/// The coded scene of a theme of the catalog; null for a theme the app
/// has none for, which brings its own picture or shows Night garden's.
SceneTheme? codedScene(String? theme) => switch (theme) {
  'night_garden' => SceneTheme.nightGarden,
  'rainy_cabin' => SceneTheme.rainyCabin,
  'storm' => SceneTheme.storm,
  'forest_night' => SceneTheme.forestNight,
  'ocean_shore' => SceneTheme.ocean,
  'still_room' => SceneTheme.stillRoom,
  'night_train' => SceneTheme.nightTrain,
  _ => null,
};

/// The Sounds tab's scene for [state]'s theme: its coded scene, else its
/// downloaded picture, else Night garden's.
Widget mixScene(SoundMixState state) => switch (codedScene(state.mix?.theme)) {
  final coded? => ThemeScene(theme: coded, thunder: state.thundering),
  null => ThemeScene(
    theme: SceneTheme.nightGarden,
    picture: state.scenePicture,
  ),
};

/// Tells the [SoundMixCubit]'s notices in snackbars, over [child], but a
/// full mix's, which is felt.
class MixNotices extends StatelessWidget {
  const MixNotices({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) =>
      BlocListener<SoundMixCubit, SoundMixState>(
        listenWhen: (before, now) => now.notices != before.notices,
        listener: (context, state) => switch (state.notice) {
          SoundMixNotice.saved => showGnSnackbar(
            context,
            context.l10n.soundscapeMixSaved,
          ),
          SoundMixNotice.notSaved => showGnSnackbar(
            context,
            context.l10n.soundscapeMixNotSaved,
            actionLabel: context.l10n.soundscapeTryAgain,
            onAction: context.read<SoundMixCubit>().retrySave,
            error: true,
          ),
          SoundMixNotice.mixesFull => showGnSnackbar(
            context,
            context.l10n.soundscapeMixesFull(NamedMix.maxCount),
          ),
          SoundMixNotice.deleted => showGnSnackbar(
            context,
            context.l10n.soundscapeMixDeleted,
            actionLabel: context.l10n.soundscapeUndo,
            onAction: context.read<SoundMixCubit>().undoDelete,
          ),
          SoundMixNotice.notDeleted => showGnSnackbar(
            context,
            context.l10n.soundscapeMixNotDeleted,
            error: true,
          ),
          SoundMixNotice.notPlayed => showGnSnackbar(
            context,
            context.l10n.soundscapeNotPlayed,
            error: true,
          ),
          SoundMixNotice.notDownloaded => showGnSnackbar(
            context,
            switch (state.failedName) {
              final name? => context.l10n.soundscapeNotDownloadedNamed(name),
              null => context.l10n.soundscapeNotDownloaded,
            },
            actionLabel: context.l10n.soundscapeTryAgain,
            onAction: context.read<SoundMixCubit>().retryDownload,
            error: true,
          ),
          // A layer that landed in a full mix springs back out, felt as
          // a full mix's tap is (AS4 A).
          SoundMixNotice.full => unawaited(
            HapticsScope.of(context).play(const SelectionTick()),
          ),
          null => null,
        },
        child: child,
      );
}

/// The [SoundMixCubit]'s mix as [SoundOrbs], scaled down to fit its box,
/// and the selected orb's [SoundLevelBar] over the bottom of the box (SL1
/// A), a scatter sound's with its frequency row (FQ1 A); the orbs keep
/// their place and size while it shows. A tap on the box's empty space,
/// the selected sound leaving the ring or another theme clears the
/// selection.
class MixOrbs extends StatefulWidget {
  const MixOrbs({super.key, this.below = 0});

  /// The bottom of the box the orbs leave to the bar.
  final double below;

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
  State<MixOrbs> createState() => _MixOrbsState();
}

class _MixOrbsState extends State<MixOrbs> {
  String? _selected;

  void _select(String? id) => setState(() => _selected = id);

  @override
  Widget build(BuildContext context) =>
      BlocConsumer<SoundMixCubit, SoundMixState>(
        listenWhen: (before, now) =>
            _selected != null &&
            (now.mix?.theme != before.mix?.theme ||
                !(now.mix?.has(_selected!) ?? false)),
        listener: (context, _) => _select(null),
        builder: (context, state) {
          final library = state.library;
          final mix = state.mix;
          if (library == null || mix == null) return const SizedBox.shrink();
          final cubit = context.read<SoundMixCubit>();
          final language = context.l10n.languageCode;
          SoundOrb orb(
            String id,
            double volume, {
            double? waiting,
            int? frequency,
          }) => SoundOrb(
            id: id,
            label: library.layer(id)?.nameIn(language) ?? id,
            icon: layerIcon(id),
            volume: volume,
            waiting: waiting,
            frequency: frequency,
          );
          final selected = [
            for (final l in mix.layers)
              if (l.id == _selected)
                orb(
                  l.id,
                  l.volume,
                  frequency: (library.layer(l.id)?.scatter ?? false)
                      ? l.frequency
                      : null,
                ),
          ].firstOrNull;
          return Stack(
            fit: StackFit.expand,
            children: [
              // Beside the bar, behind it and the orbs, so its tap never
              // holds back their drag or pinch.
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: selected == null ? null : () => _select(null),
              ),
              Positioned.fill(
                bottom: widget.below,
                child: SoundOrbs(
                  ring: [
                    for (final l in mix.layers) orb(l.id, l.volume),
                    for (final MapEntry(:key, :value) in state.waiting.entries)
                      orb(key, SoundMix.addedVolume, waiting: value),
                  ],
                  floating: [for (final id in state.others) orb(id, 0)],
                  addedVolume: SoundMix.addedVolume,
                  onAdd: cubit.add,
                  onRemove: cubit.remove,
                  onVolume: cubit.setVolume,
                  selected: selected?.id,
                  onSelect: _select,
                  onAllSounds: () => showAllSounds(context, cubit),
                ),
              ),
              Positioned(
                left: GnSpace.gutter,
                right: GnSpace.gutter,
                bottom: GnSpace.sm,
                child: AnimatedSwitcher(
                  duration: GnMotion.quick,
                  child: selected == null
                      ? const SizedBox.shrink()
                      : SoundLevelBar(
                          key: const ValueKey('level'),
                          orb: selected,
                          onChanged: (volume) =>
                              cubit.setVolume(selected.id, volume),
                          onFrequency: (frequency) =>
                              cubit.setFrequency(selected.id, frequency),
                        ),
                ),
              ),
            ],
          );
        },
      );
}

/// The named mixes, newest first, then the themes, in one scrolling row,
/// the mix's chip picked; picking one fills the ring with its layers. A
/// chip not on the device carries the download glyph, and fills as it
/// downloads. A long press on a named mix's chip opens its options (NM).
class ThemeChips extends StatelessWidget {
  const ThemeChips({super.key, this.onScene = false});

  /// Outlined in white, over the night chapter's stars or the Sounds
  /// tab's scene.
  final bool onScene;

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<SoundMixCubit, SoundMixState>(
        builder: (context, state) {
          final l10n = context.l10n;
          final cubit = context.read<SoundMixCubit>();
          final chips = [
            for (final m in state.mixes)
              (id: SoundMixState.mixChip(m.id), name: m.name, named: m),
            for (final t in state.library?.themes ?? const <SoundTheme>[])
              (id: t.id, name: t.nameIn(l10n.languageCode), named: null),
          ];
          return SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Row(
              children: [
                for (final (i, chip) in chips.indexed) ...[
                  if (i > 0) const SizedBox(width: GnSpace.sm),
                  _withOptions(
                    context,
                    chip.named,
                    GnChip.tag(
                      chip.name,
                      selected: chip.id == state.chip,
                      onScene: onScene,
                      download: !state.hasChip(chip.id),
                      filling: state.themeDownloads[chip.id],
                      onTap: () => cubit.pickTheme(chip.id),
                    ),
                  ),
                ],
              ],
            ),
          );
        },
      );

  /// [chip] with [named]'s options on a long press; a theme's as it is.
  static Widget _withOptions(
    BuildContext context,
    NamedMix? named,
    Widget chip,
  ) => named == null
      ? chip
      : Semantics(
          onLongPressHint: context.l10n.soundscapeMixOptionsHint,
          child: GestureDetector(
            onLongPress: () =>
                showMixOptions(context, context.read<SoundMixCubit>(), named),
            child: chip,
          ),
        );
}

/// A named mix's options (NM): Rename asks a name again, Delete deletes
/// it at once, with Undo.
Future<void> showMixOptions(
  BuildContext context,
  SoundMixCubit cubit,
  NamedMix mix,
) async {
  final l10n = context.l10n;
  final picked = await presentGnSheet<bool>(
    context,
    builder: (sheetContext) => GnBottomSheet(
      title: mix.name,
      child: GnListCard(
        children: [
          GnListRow(
            title: l10n.soundscapeMixRename,
            icon: GnIcons.edit,
            onTap: () => Navigator.pop(sheetContext, false),
          ),
          GnListRow(
            title: l10n.soundscapeMixDelete,
            icon: GnIcons.trash,
            destructive: true,
            onTap: () => Navigator.pop(sheetContext, true),
          ),
        ],
      ),
    ),
  );
  if (picked == null || !context.mounted) return;
  if (picked) return cubit.delete(mix.id);
  final name = await askMixName(context, name: mix.name);
  if (name != null) await cubit.rename(mix.id, name);
}

/// Save mix: says the named mixes are full, or asks a name and saves
/// the mix under it.
Future<void> saveMix(BuildContext context) async {
  final cubit = context.read<SoundMixCubit>();
  if (!cubit.roomToSave()) return;
  final name = await askMixName(context);
  if (name != null) await cubit.save(name);
}

/// Asks a named mix's name (NM): [name] to rename one, none to save one.
/// Resolves to the name trimmed, or null when left.
Future<String?> askMixName(BuildContext context, {String? name}) =>
    presentGnDialog<String>(
      context,
      builder: (_) => _MixNameDialog(name: name),
    );

class _MixNameDialog extends StatefulWidget {
  const _MixNameDialog({this.name});

  final String? name;

  @override
  State<_MixNameDialog> createState() => _MixNameDialogState();
}

class _MixNameDialogState extends State<_MixNameDialog> {
  late final _name = TextEditingController(text: widget.name);

  /// Typing stops at the longest name.
  static final _longest = TextInputFormatter.withFunction(
    (before, now) => now.text.runes.length > NamedMix.maxName ? before : now,
  );

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  void _done() {
    if (NamedMix.nameOf(_name.text) case final name?) {
      Navigator.pop(context, name);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final renaming = widget.name != null;
    return GnDialog(
      title: renaming
          ? l10n.soundscapeRenameMixTitle
          : l10n.soundscapeSaveMixTitle,
      message: renaming
          ? l10n.soundscapeRenameMixMessage
          : l10n.soundscapeSaveMixMessage,
      field: GnTextField(
        label: l10n.soundscapeMixNameLabel,
        controller: _name,
        autofocus: true,
        textInputAction: TextInputAction.done,
        inputFormatters: [_longest],
        onChanged: (_) => setState(() {}),
        onSubmitted: (_) => _done(),
      ),
      actions: [
        GnButton(
          label: l10n.soundscapeMixNameSave,
          fullWidth: true,
          onPressed: NamedMix.nameOf(_name.text) == null ? null : _done,
        ),
        GnButton(
          label: l10n.commonCancel,
          kind: GnButtonKind.text,
          onPressed: () => Navigator.pop(context),
        ),
      ],
    );
  }
}

/// The mixer's timer, play or stop, and Save mix, which keeps its place
/// unseen while a named mix is open, as it saves itself.
class MixControls extends StatelessWidget {
  const MixControls({super.key, this.onScene = false});

  /// The chips outlined in white, over the Sounds tab's scene.
  final bool onScene;

  @override
  Widget build(BuildContext context) {
    final c = context.gn;
    final l10n = context.l10n;
    final cubit = context.read<SoundMixCubit>();
    final state = context.watch<SoundMixCubit>().state;
    final ready = state.mix != null;
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 12, 18, 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            child: GnChip.action(
              soundTimerLabel(l10n, state.timer),
              icon: GnIcons.timer,
              onScene: onScene,
              fitLabel: true,
              onTap: () => pickSoundTimer(context),
            ),
          ),
          GnTappable(
            onTap: ready && !state.starting ? cubit.togglePlay : null,
            semanticLabel: state.starting
                ? l10n.soundscapeGettingSounds
                : state.playing
                ? l10n.soundscapeStopSounds
                : l10n.soundscapePlaySounds,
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
              // Busy while the mix's missing sounds download.
              child: state.starting
                  ? GnSpinner(color: c.onAccent, size: 26)
                  : GnIcon(
                      state.playing ? GnIcons.pause : GnIcons.play,
                      size: 28,
                      color: c.onAccent,
                    ),
            ),
          ),
          Flexible(
            child: Visibility(
              visible: state.named == null,
              maintainSize: true,
              maintainAnimation: true,
              maintainState: true,
              child: GnChip.action(
                l10n.soundscapeSaveMix,
                icon: GnIcons.heart,
                onScene: onScene,
                fitLabel: true,
                onTap: ready ? () => saveMix(context) : null,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// "45 min", or "All night" for no timer.
String soundTimerLabel(AppLocalizations l10n, Duration? timer) => timer == null
    ? l10n.soundscapeAllNight
    : l10n.formatMinutes(timer.inMinutes);

/// The timer's sheet (TP A): the five lengths, the [SoundMixCubit]'s
/// ticked; a tap sets it.
Future<void> pickSoundTimer(BuildContext context) async {
  final cubit = context.read<SoundMixCubit>();
  final c = context.gn;
  final l10n = context.l10n;
  final picked = await presentGnSheet<({Duration? timer})>(
    context,
    builder: (sheetContext) => GnBottomSheet(
      title: l10n.soundscapeTimerTitle,
      child: GnListCard(
        children: [
          for (final timer in soundTimers)
            GnListRow(
              title: soundTimerLabel(l10n, timer),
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
        child: MixNotices(
          child: GnBottomSheet(
            title: context.l10n.soundscapeMixerTitle,
            onClose: () => Navigator.pop(sheetContext),
            child: const Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ThemeChips(),
                SizedBox(
                  height: mixerSheetOrbs + _sheetBarRoom,
                  child: MixOrbs(below: _sheetBarRoom),
                ),
                MixControls(),
              ],
            ),
          ),
        ),
      ),
    );

/// All sounds (AS1 A-AS4 A): the whole library by theme, the mix's theme
/// first, as [LibraryOrb]s; a tap adds a layer or takes it out, and the
/// sheet stays open. A full mix says so and dims the layers not in it,
/// whose tap is only felt.
Future<void> showAllSounds(BuildContext context, SoundMixCubit cubit) =>
    presentGnSheet<void>(
      context,
      builder: (sheetContext) => BlocProvider.value(
        value: cubit,
        child: MixNotices(
          child: GnBottomSheet(
            title: context.l10n.soundscapeAllSoundsTitle,
            message: context.l10n.soundscapeAllSoundsMessage,
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxHeight: MediaQuery.sizeOf(sheetContext).height * .6,
              ),
              // The scroll view clips: it reaches into the sheet's sides so
              // the glow of the orbs at either edge shows whole.
              child: LayoutBuilder(
                builder: (context, box) => OverflowBox(
                  minWidth: box.maxWidth + 2 * _glowRoom,
                  maxWidth: box.maxWidth + 2 * _glowRoom,
                  fit: OverflowBoxFit.deferToChild,
                  child: const SingleChildScrollView(
                    padding: EdgeInsets.symmetric(horizontal: _glowRoom),
                    child: _Library(),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );

class _Library extends StatelessWidget {
  const _Library();

  @override
  Widget build(BuildContext context) {
    final state = context.watch<SoundMixCubit>().state;
    final cubit = context.read<SoundMixCubit>();
    final library = state.library;
    if (library == null) return const SizedBox.shrink();
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 14,
      children: [
        if (state.full)
          GnBanner.info(
            lead: l10n.soundscapeMixFullLead,
            message: l10n.soundscapeMixFullMessage(SoundMix.maxLayers),
          ),
        for (final theme in state.libraryThemes) ...[
          GnSectionLabel(theme.nameIn(l10n.languageCode)),
          Wrap(
            spacing: 4,
            runSpacing: 12,
            children: [
              for (final id in theme.own)
                Builder(
                  builder: (context) {
                    final inMix = state.mix?.has(id) ?? false;
                    final waiting = state.waiting[id];
                    final locked = state.full && !inMix && waiting == null;
                    return LibraryOrb(
                      label: library.layer(id)?.nameIn(l10n.languageCode) ?? id,
                      icon: layerIcon(id),
                      inMix: inMix,
                      waiting: waiting,
                      dimmed: locked,
                      onTap: locked
                          ? () => unawaited(
                              HapticsScope.of(context)
                                  .play(const SelectionTick()),
                            )
                          : () => cubit.toggleLayer(id),
                    );
                  },
                ),
            ],
          ),
        ],
      ],
    );
  }
}

/// The sheet's side padding, which the All sounds list reaches into.
const _glowRoom = 20.0;

/// The height of the orbs in the mixer's sheet.
const mixerSheetOrbs = 380.0;

// The sheet's orbs are small: the frequency row would cover the ring's
// lowest orb.
const _sheetBarRoom = SoundLevelBar.tallHeight - SoundLevelBar.height;
