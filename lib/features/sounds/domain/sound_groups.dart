import 'package:forge_core/forge_core.dart';

import 'sound_event.dart';

/// Sounds of one kind in a row of the night, each less than [soundGroupGap]
/// after the one before: one row of the sounds list.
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

/// A noise quieter than this, in dBFS, is not a row of the list; it stays
/// an event (the lane, the analysis).
const listedNoisePeak = -50.0;

/// The rows of the sounds list from a night's [events] in night order:
/// every event but quiet noise, consecutive ones of a kind grouped.
List<SoundGroup> groupSounds(List<SoundEvent> events) {
  final groups = <List<SoundEvent>>[];
  for (final e in events) {
    if (e.kind == SoundKind.noise && e.peak < listedNoisePeak) continue;
    final last = groups.lastOrNull?.last;
    if (last != null &&
        last.kind == e.kind &&
        e.at.difference(last.at.add(last.length)) < soundGroupGap) {
      groups.last.add(e);
    } else {
      groups.add([e]);
    }
  }
  return [for (final g in groups) SoundGroup(g)];
}
