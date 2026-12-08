import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/router.dart';
import '../../../core/design/design.dart';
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
            GnTopBar(title: 'Night sounds', onLeading: context.pop),
            Expanded(
              child: BlocConsumer<NightSoundsCubit, NightSoundsState>(
                listenWhen: (before, now) =>
                    now.failure != null && now.failure != before.failure,
                listener: (context, _) => showGnSnackbar(
                  context,
                  'Could not delete the clip. Try again.',
                  error: true,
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
                        title: 'This night is gone',
                        message: 'It may have been deleted.',
                        actionLabel: 'Back',
                        onAction: context.pop,
                      ),
                    ),
                  ),
                  NightSoundsState(status: NightSoundsStatus.failed) => Center(
                    child: Padding(
                      padding: const EdgeInsets.all(GnSpace.lg),
                      child: GnStatusView.error(
                        art: const Puff(state: PuffState.concerned, size: 120),
                        title: 'Could not open the night',
                        message: 'Go back and try again.',
                        actionLabel: 'Back',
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
                ? '$title · $clips ${clips == 1 ? 'clip' : 'clips'}'
                : '$title · ${state.groups.length} '
                      '${state.groups.length == 1 ? 'sound' : 'sounds'}',
            style: muted,
          ),
        ),
        const SizedBox(height: 12),
        if (state.clipsOff) ...[
          GnBanner.info(
            message: 'Clips are off, so these sounds have no recording.',
            link: 'Settings',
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
                'All',
                selected: state.filter == null,
                onTap: () => cubit.filter(null),
              ),
              for (final kind in SoundKind.values)
                GnChip.tag(
                  chipName(kind),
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
              noRowsOf(empty, heard: state.filterHeard),
              style: muted,
              textAlign: TextAlign.center,
            ),
          ),
        if (more > 0)
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 16, 12, 0),
            child: Text(
              more == 1 ? '1 more sound.' : '$more more sounds.',
              style: muted,
              textAlign: TextAlign.center,
            ),
          ),
      ],
    );
  }

  Widget _row(BuildContext context, SoundGroup group) {
    final row = GnListRow(
      leading: GnSoundGlyph(group.glyph),
      title: soundSpan(context, group, night),
      subtitle: group.line,
      muted: group.kind == SoundKind.noise,
      onTap: group.playable ? () => _play(context, group) : null,
      trailing: group.playable
          ? GnIconButton(
              icon: GnIcons.play,
              semanticLabel: 'Play',
              onPressed: () => _play(context, group),
            )
          : null,
    );
    if (!group.playable) return row;
    return GnSwipeAction(
      key: ValueKey(group.id),
      label: 'Delete',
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
      count == 1 ? 'Clip deleted' : '$count sounds deleted',
      actionLabel: 'Undo',
      onAction: () {
        undone = true;
        cubit.undo(group);
      },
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
        return GnClipSheet(
          sound: clip.glyph,
          title: kindName(clip.kind),
          subtitle:
              '${soundClock(context, clip, night)} · '
              '${state.index + 1} of ${rows.length}',
          levels: state.waveform,
          position: state.playback.position,
          length: state.playback.length == Duration.zero
              ? clip.length
              : state.playback.length,
          playing: state.playback.playing,
          error: state.failure == null ? null : 'Could not play this clip.',
          onPlayPause: cubit.playPause,
          onPrevious: cubit.hasPrevious ? cubit.previous : null,
          onNext: cubit.hasNext ? cubit.next : null,
          deleteLabel: count == 1 ? 'Delete' : 'Delete $count sounds',
          onDelete: () => Navigator.pop(sheetContext, row),
          onClose: () => Navigator.pop(sheetContext),
        );
      },
    ),
  ),
);
