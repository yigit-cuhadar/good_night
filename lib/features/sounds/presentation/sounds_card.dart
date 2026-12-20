import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/router.dart';
import '../../../core/design/design.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/widgets/widgets.dart';
import '../../night/domain/night.dart';
import '../../tracked_night/presentation/night_figures.dart';
import '../domain/sound_event.dart';
import '../domain/sound_groups.dart';
import 'sound_figures.dart';
import 'sounds_card_cubit.dart';

/// What the report's Sounds card shows.
enum SoundsCardKind {
  /// A wearable's night: the phone did not listen, so the card suggests it.
  wearable,

  /// Nothing heard: an empty lane and one line.
  quiet,

  /// The lane, the counts and the way to the night's sounds.
  heard,

  /// The summary's counts, with no lane: a night whose events are not on
  /// this device (restored, with the way to its kept clips; or not kept).
  /// A restored night's sounds played show above them, on a lane of their
  /// own.
  counts,

  /// The app's sounds played all night, so nothing was listened for.
  playedAllNight,
}

/// The card [night] gets with the device's [events]; null for none (a
/// manual night, or a phone night from before sounds were kept). Heard
/// means the sounds list has rows: quiet noise alone is not. A restored
/// night's events are only its kept clips: it shows counts.
SoundsCardKind? soundsCardKind(Night night, List<SoundEvent> events) {
  if (night.source == NightSource.health) return SoundsCardKind.wearable;
  final summary = night.sounds;
  if (night.source == NightSource.manual || summary == null) return null;
  if (night.restored) return SoundsCardKind.counts;
  if (playedAllNight(night, events)) return SoundsCardKind.playedAllNight;
  if (groupSounds(events).isNotEmpty) return SoundsCardKind.heard;
  return _quiet(summary) ? SoundsCardKind.quiet : SoundsCardKind.counts;
}

/// Whether [night]'s card says the sounds played all night: they did, and
/// nothing was heard, neither in the device's [events] nor the summary.
bool playedAllNight(Night night, List<SoundEvent> events) =>
    night.soundsPlayedAllNight &&
    events.isEmpty &&
    (night.sounds == null || _quiet(night.sounds!));

bool _quiet(SoundSummary summary) =>
    summary.snoringMinutes + summary.coughs + summary.talking == 0;

/// Night report's Sounds card. A night that was not [kept] shows its
/// summary only: the device's events of its day are another night's. A
/// kept one reads its events from the page's [SoundsCardCubit].
class SoundsCard extends StatelessWidget {
  const SoundsCard({super.key, required this.night, required this.kept});

  final Night night;
  final bool kept;

  @override
  Widget build(BuildContext context) {
    if (!kept) return _Card(night: night, events: const []);
    final events = context.watch<SoundsCardCubit>().state;
    if (events == null) return const SizedBox.shrink();
    return _Card(night: night, events: events);
  }
}

class _Card extends StatelessWidget {
  const _Card({required this.night, required this.events});

  final Night night;
  final List<SoundEvent> events;

  @override
  Widget build(BuildContext context) {
    final kind = soundsCardKind(night, events);
    if (kind == null) return const SizedBox.shrink();
    final c = context.gn;
    final l10n = context.l10n;
    final note = GnType.bodySm.copyWith(color: c.ink);
    // Counted as the sounds list lists them; the lane marks every event.
    final groups = groupSounds(events);
    final clips = groups.where((g) => g.playable).length;
    double place(DateTime at) {
      final span = night.end.difference(night.start).inMilliseconds;
      return span <= 0 ? 0 : at.difference(night.start).inMilliseconds / span;
    }

    GnSoundLane laneOf(List<GnSoundMark> marks) => GnSoundLane(
      marks: marks,
      shaded: [
        for (final p in night.soundsPlayed) (place(p.from), place(p.to)),
      ],
      start: clockOf(night.localStart),
      length: night.end.difference(night.start),
    );
    final lane = laneOf([
      for (final e in events) GnSoundMark(e.glyph, e.placeIn(night)),
    ]);
    String clock(DateTime at) =>
        formatClock(context, at.add(night.startOffset));
    final played = night.soundsPlayed.isEmpty
        ? null
        : Text(
            l10n.soundsCardShaded(
              night.soundsPlayed
                  .map(
                    (p) =>
                        l10n.soundsCardPlayedSpan(clock(p.from), clock(p.to)),
                  )
                  .join(', '),
            ),
            style: GnType.bodySm.copyWith(
              fontSize: 12,
              height: 16 / 12,
              color: c.inkMuted,
            ),
          );
    final allNight = Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 10,
      children: [
        GnIcon(GnIcons.note, size: 22, color: c.inkSubtle),
        Expanded(child: Text(l10n.soundsCardAllNight, style: note)),
      ],
    );
    final listen = DecoratedBox(
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: c.line)),
      ),
      child: GnListRow(
        icon: clips > 0 ? GnIcons.play : GnIcons.clock,
        title: clips > 0 ? l10n.soundsCardListen : l10n.soundsCardSee,
        value: clips > 0 ? l10n.soundsCardClips(clips) : '${groups.length}',
        onTap: () => context.push(Routes.nightSounds(night.day)),
      ),
    );
    return GnCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 10,
        children: [
          GnCardHead(
            title: l10n.soundsCardTitle,
            note: switch (kind) {
              SoundsCardKind.quiet => l10n.soundsCardNone,
              SoundsCardKind.heard => l10n.soundsCardSounds(groups.length),
              _ => '',
            },
          ),
          ...switch (kind) {
            SoundsCardKind.wearable => [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 10,
                children: [
                  GnIcon(GnIcons.mic, size: 22, color: c.inkSubtle),
                  Expanded(child: Text(l10n.soundsCardWearable, style: note)),
                ],
              ),
            ],
            SoundsCardKind.playedAllNight => [allNight],
            SoundsCardKind.quiet => [
              lane,
              ?played,
              Row(
                spacing: 10,
                children: [
                  const GnSoundGlyph(GnSound.snoring, size: 26, muted: true),
                  Expanded(child: Text(l10n.soundsCardQuiet, style: note)),
                ],
              ),
            ],
            SoundsCardKind.counts => [
              // A restored night's sounds played, without its events (RS A).
              if (night.restored && night.soundsPlayed.isNotEmpty) ...[
                laneOf(const []),
                if (playedAllNight(night, events)) allNight else ?played,
              ],
              _Counts(night: night),
              if (clips > 0) listen,
            ],
            SoundsCardKind.heard => [
              lane,
              ?played,
              _Counts(night: night, groups: groups),
              listen,
            ],
          },
        ],
      ),
    );
  }
}

/// Snoring in minutes, coughs, talking and, with the night's [groups],
/// its loud noises as the list's rows.
class _Counts extends StatelessWidget {
  const _Counts({required this.night, this.groups});

  final Night night;
  final List<SoundGroup>? groups;

  @override
  Widget build(BuildContext context) {
    final c = context.gn;
    final l10n = context.l10n;
    final summary = night.sounds!;
    final noises = groups?.where((g) => g.kind == SoundKind.noise).length;
    final counts = [
      (
        GnSound.snoring,
        gnFormatMinutes(summary.snoringMinutes),
        l10n.soundsCardSnoring,
      ),
      (
        GnSound.cough,
        '${summary.coughs}',
        l10n.soundsCardCoughs(summary.coughs),
      ),
      (GnSound.talking, '${summary.talking}', l10n.soundsCardTalking),
      if (noises != null)
        (GnSound.noise, '$noises', l10n.soundsCardNoises(noises)),
    ];
    const gap = 4.0;
    final caption = GnType.bodySm.copyWith(
      fontSize: 12,
      height: 15 / 12,
      color: c.inkMuted,
    );
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: LayoutBuilder(
        builder: (context, box) {
          // One size for every caption, at which the longest word of the
          // language's names fits a column.
          final share = gnWordFit(
            context,
            [for (final (_, _, label) in counts) label],
            caption,
            (box.maxWidth - gap * (counts.length - 1)) / counts.length,
          );
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: gap,
            children: [
              for (final (sound, value, label) in counts)
                Expanded(
                  child: Semantics(
                    label: l10n.soundsCardCount(value, label),
                    excludeSemantics: true,
                    child: Column(
                      spacing: 2,
                      children: [
                        GnSoundGlyph(sound, size: 30),
                        Text(
                          value,
                          textAlign: TextAlign.center,
                          style: GnType.title.copyWith(
                            fontSize: 18,
                            height: 22 / 18,
                            color: c.ink,
                          ),
                        ),
                        Text(
                          label,
                          textAlign: TextAlign.center,
                          style: caption.copyWith(
                            fontSize: caption.fontSize! * share,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
