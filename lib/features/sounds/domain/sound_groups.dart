import 'package:forge_core/forge_core.dart';

import 'sound_event.dart';

/// Sounds of one kind, each less than [soundGroupGap] after the one
/// before it of that kind, whatever came between: one row of the sounds
/// list.
class SoundGroup extends Equatable {
  SoundGroup(this.events) : assert(events.isNotEmpty);

  /// In night order, all of [kind].
  final List<SoundEvent> events;

  SoundKind get kind => events.first.kind;

  /// Its first sound's, unique within the night.
  String get id => events.first.id;

  /// When its first sound began, in UTC.
  DateTime get at => events.first.at;

  /// When its last sound ended, in UTC.
  DateTime get end => events.last.at.add(events.last.length);

  /// How long its sounds lasted together, the quiet between them left out.
  Duration get length => events.fold(Duration.zero, (sum, e) => sum + e.length);

  /// The clip it plays: of its playable sounds, the one the classifier was
  /// surest of, then the loudest; null when none is playable.
  SoundEvent? get best {
    SoundEvent? best;
    for (final e in events) {
      if (e.playable && (best == null || _better(e, best))) best = e;
    }
    return best;
  }

  bool get playable => best != null;

  /// Its sounds whose clips can be played, which deleting the row deletes.
  List<SoundEvent> get clips => [
    for (final e in events)
      if (e.playable) e,
  ];

  static bool _better(SoundEvent a, SoundEvent b) {
    final (p, q) = (a.confidence ?? -1, b.confidence ?? -1);
    return p != q ? p > q : a.peak > b.peak;
  }

  @override
  List<Object?> get props => [events];
}

/// Sounds of a kind closer than this, from the end of one to the start of
/// the next, are one row.
const soundGroupGap = Duration(minutes: 2);

/// A noise quieter than this, in dBFS, is quiet noise ([isQuietNoise]).
const listedNoisePeak = -50.0;

/// Quiet noise is no row of the list and keeps no clip: its file is
/// deleted once the morning pass has classified the night, and it is never
/// backed up. It stays an event (the lane, the analysis).
bool isQuietNoise(SoundEvent e) =>
    e.kind == SoundKind.noise && e.peak < listedNoisePeak;

/// The rows of the sounds list from a night's [events] in night order:
/// every event but quiet noise, each kind grouped on its own, the rows in
/// order of their start.
List<SoundGroup> groupSounds(List<SoundEvent> events) {
  final groups = <List<SoundEvent>>[];
  final open = <SoundKind, List<SoundEvent>>{};
  for (final e in events) {
    if (isQuietNoise(e)) continue;
    final group = open[e.kind];
    final last = group?.last;
    if (group != null &&
        e.at.difference(last!.at.add(last.length)) < soundGroupGap) {
      group.add(e);
    } else {
      groups.add(open[e.kind] = [e]);
    }
  }
  return [for (final g in groups) SoundGroup(g)];
}
