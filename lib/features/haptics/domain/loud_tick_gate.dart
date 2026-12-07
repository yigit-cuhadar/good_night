/// What the listening demo does with one level reading ([LoudTickGate]).
enum LevelStep {
  /// Show the level.
  show,

  /// Show the level and play `LoudTick`.
  tick,

  /// Keep the readout as it is: the reading may be the tick's own vibration.
  hold,
}

/// H4′ A: the listening demo ticks when the room's level crosses
/// [threshold] from below, at most once every [spacing], and ignores the
/// level for [hold] after each tick. A crossing within [spacing] of the last
/// tick is not ticked. The first reading counts as crossing from below.
class LoudTickGate {
  static const threshold = 60.0;
  static const spacing = Duration(seconds: 2);
  static const hold = Duration(milliseconds: 300);

  double? _level;
  Duration? _tickAt;

  /// Takes the level [db] read at [at], counted from the demo's start, in
  /// the order read.
  LevelStep read(double db, Duration at) {
    final sinceTick = _tickAt == null ? null : at - _tickAt!;
    if (sinceTick != null && sinceTick < hold) return LevelStep.hold;
    final crossed = db >= threshold && (_level ?? 0) < threshold;
    _level = db;
    if (!crossed || (sinceTick != null && sinceTick < spacing)) {
      return LevelStep.show;
    }
    _tickAt = at;
    return LevelStep.tick;
  }
}
