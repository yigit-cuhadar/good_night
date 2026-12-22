import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/router.dart';
import '../../../core/design/design.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/mascot/puff.dart';
import '../../../core/widgets/widgets.dart';
import '../../night/domain/night.dart';
import '../../tracked_night/presentation/night_figures.dart';
import '../domain/sound_event.dart';
import '../domain/sound_groups.dart';
import 'clip_sheet_cubit.dart';
import 'night_sounds_cubit.dart';
import 'sound_figures.dart';

/// Night sounds: the night's sounds in night order with kind chips, close
/// ones of a kind in one row ([groupSounds]). A row's best clip plays in a
/// sheet; deleting a row deletes its clips at once, with Undo. A night
/// whose clips were deleted lists the rows with clips left and counts its
/// other rows under the list.
class NightSoundsPage extends StatelessWidget {
  const NightSoundsPage({super.key, required this.day});

  final DateTime day;

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) =>
        NightSoundsCubit(day, sl(), sl(), sl(), sl(), sl(), sl())..start(),
    child: Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            GnTopBar(
              title: context.l10n.soundsPageTitle,
              onLeading: context.pop,
            ),
            Expanded(
              child: BlocConsumer<NightSoundsCubit, NightSoundsState>(
                listenWhen: (before, now) =>
                    now.failure != null && now.failure != before.failure,
                listener: (context, _) => showGnSnackbar(
                  context,
                  context.l10n.soundsDeleteFailed,
                  kind: GnSnackbarKind.error,
                ),
                builder: (context, state) => switch (state) {
                  NightSoundsState(
                    status: NightSoundsStatus.ready,
                    night: final night?,
                  ) =>
                    _List(night: night, state: state),
                  NightSoundsState(status: NightSoundsStatus.missing) => Center(
                    child: Padding(
                      padding: const EdgeInsets.all(GnSpace.lg),
                      child: GnStatusView.empty(
                        art: const Puff(state: PuffState.concerned, size: 120),
                        title: context.l10n.soundsNightGoneTitle,
                        message: context.l10n.soundsNightGoneMessage,
                        actionLabel: context.l10n.soundsBack,
                        onAction: context.pop,
                      ),
                    ),
                  ),
                  NightSoundsState(status: NightSoundsStatus.failed) => Center(
                    child: Padding(
                      padding: const EdgeInsets.all(GnSpace.lg),
                      child: GnStatusView.error(
                        art: const Puff(state: PuffState.concerned, size: 120),
                        title: context.l10n.soundsNightFailedTitle,
                        message: context.l10n.soundsNightFailedMessage,
                        actionLabel: context.l10n.soundsBack,
                        onAction: context.pop,
                      ),
                    ),
                  ),
                  _ => const SizedBox.shrink(),
                },
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

class _List extends StatelessWidget {
  const _List({required this.night, required this.state});

  final Night night;
  final NightSoundsState state;

  @override
  Widget build(BuildContext context) {
    final c = context.gn;
    final l10n = context.l10n;
    final cubit = context.read<NightSoundsCubit>();
    final muted = GnType.bodySm.copyWith(color: c.inkMuted);
    final rows = state.listed;
    final clips = state.playableClips;
    final more = state.moreSounds;
    final title = night.titleOn(DateTime.now());
    final empty = state.emptyFilter;
    return ListView(
      padding: EdgeInsets.fromLTRB(
        GnSpace.gutter,
        0,
        GnSpace.gutter,
        28 + MediaQuery.paddingOf(context).bottom,
      ),
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Text(
            state.clipDeleted
                ? l10n.soundsHeaderClips(title, clips)
                : l10n.soundsHeaderSounds(title, state.groups.length),
            style: muted,
          ),
        ),
        const SizedBox(height: 12),
        if (state.clipsOff) ...[
          GnBanner.info(
            message: l10n.soundsClipsOff,
            link: l10n.soundsSettingsLink,
            onLink: () => context.push(Routes.settings),
          ),
          const SizedBox(height: 12),
        ],
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            spacing: 8,
            children: [
              GnChip.tag(
                l10n.soundsChipAll,
                selected: state.filter == null,
                onTap: () => cubit.filter(null),
              ),
              for (final kind in SoundKind.values)
                GnChip.tag(
                  chipName(l10n, kind),
                  selected: state.filter == kind,
                  onTap: () => cubit.filter(kind),
                ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        if (rows.isNotEmpty)
          GnListCard(
            children: [for (final group in rows) _row(context, group)],
          ),
        if (empty != null)
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 16, 12, 0),
            child: Text(
              noRowsOf(l10n, empty, heard: state.filterHeard),
              style: muted,
              textAlign: TextAlign.center,
            ),
          ),
        if (more > 0)
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 16, 12, 0),
            child: Text(
              l10n.soundsMore(more),
              style: muted,
              textAlign: TextAlign.center,
            ),
          ),
      ],
    );
  }

  Widget _row(BuildContext context, SoundGroup group) {
    final l10n = context.l10n;
    final row = GnListRow(
      leading: GnSoundGlyph(group.glyph),
      title: soundSpan(context, group, night),
      subtitle: group.line(l10n),
      muted: group.kind == SoundKind.noise,
      onTap: group.playable ? () => _play(context, group) : null,
      trailing: group.playable
          ? GnIconButton(
              icon: GnIcons.play,
              semanticLabel: l10n.soundsPlay,
              onPressed: () => _play(context, group),
            )
          : null,
    );
    if (!group.playable) return row;
    return GnSwipeAction(
      key: ValueKey(group.id),
      label: l10n.soundsDelete,
      icon: GnIcons.trash,
      onAction: () => _delete(context, group),
      child: row,
    );
  }

  Future<void> _play(BuildContext context, SoundGroup group) async {
    final rows = state.listed.where((g) => g.playable).toList();
    final deleted = await showClipSheet(
      context,
      night: night,
      rows: rows,
      start: rows.indexOf(group),
    );
    if (deleted == null || !context.mounted) return;
    await _delete(context, deleted);
  }

  /// Deletes at once; the snackbar's Undo takes it back, and its end
  /// deletes the files and the backup.
  Future<void> _delete(BuildContext context, SoundGroup group) async {
    final cubit = context.read<NightSoundsCubit>();
    if (!await cubit.delete(group) || !context.mounted) return;
    var undone = false;
    final count = group.clips.length;
    final snackbar = showGnSnackbar(
      context,
      context.l10n.soundsDeleted(count),
      actionLabel: context.l10n.soundsUndo,
      onAction: () {
        undone = true;
        cubit.undo(group);
      },
      kind: GnSnackbarKind.removal,
    );
    await snackbar.closed;
    if (!undone) await cubit.finish(group);
  }
}

/// Plays the best clips of [rows], all playable, from [start] in the clip
/// sheet; the row the user deleted there, if any. Deleting there deletes
/// the row's clips, and the button says how many when it is more than one.
Future<SoundGroup?> showClipSheet(
  BuildContext context, {
  required Night night,
  required List<SoundGroup> rows,
  required int start,
}) => presentGnSheet<SoundGroup>(
  context,
  builder: (sheetContext) => BlocProvider(
    create: (_) => ClipSheetCubit(
      [for (final row in rows) row.best!],
      start,
      sl(),
      sl(),
      sl(),
      sl(),
      sl(),
      sl(),
    )..start(),
    child: BlocBuilder<ClipSheetCubit, ClipSheetState>(
      builder: (context, state) {
        final cubit = context.read<ClipSheetCubit>();
        final clip = cubit.clip;
        final row = rows[state.index];
        final count = row.clips.length;
        final l10n = context.l10n;
        return GnClipSheet(
          sound: clip.glyph,
          title: kindName(l10n, clip.kind),
          subtitle: l10n.soundsClipPlace(
            soundClock(context, clip, night),
            state.index + 1,
            rows.length,
          ),
          levels: state.waveform,
          position: state.playback.position,
          length: state.playback.length == Duration.zero
              ? clip.length
              : state.playback.length,
          playing: state.playback.playing,
          error: state.failure == null ? null : l10n.soundsClipNotPlayed,
          onPlayPause: cubit.playPause,
          onPrevious: cubit.hasPrevious ? cubit.previous : null,
          onNext: cubit.hasNext ? cubit.next : null,
          deleteLabel: l10n.soundsDeleteSounds(count),
          onDelete: () => Navigator.pop(sheetContext, row),
          onClose: () => Navigator.pop(sheetContext),
        );
      },
    ),
  ),
);
