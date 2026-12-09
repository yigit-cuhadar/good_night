import 'dart:math' as math;

/// How long one soft flash of the Storm scene lasts.
const stormFlashLength = Duration(seconds: 1);

/// How bright the Storm scene's flash is [seconds] into it, 0 to 1: a
/// quick rise, a dip and a second, weaker pulse that fades out by
/// [stormFlashLength], as thunder light flickers under the clouds.
double stormFlashAt(double seconds) {
  for (var i = 1; i < _keys.length; i++) {
    final (at, value) = _keys[i];
    if (seconds <= at) {
      final (from, start) = _keys[i - 1];
      if (seconds <= from) return start;
      return start + (value - start) * (seconds - from) / (at - from);
    }
  }
  return 0;
}

const _keys = [(0.0, 0.0), (.09, 1.0), (.225, .2), (.36, .7), (1.0, 0.0)];

/// When the Storm scene flashes while thunder plays. The sound engine
/// tells no one when a rumble plays, so the flashes keep the thunder
/// layer's own rhythm instead: the first within [minGap] of the start,
/// the rest [minGap] to [maxGap] apart (near_thunder's gaps in
/// `content/sounds.json`).
class StormFlashes {
  StormFlashes(this._random);

  static const minGap = Duration(seconds: 20);
  static const maxGap = Duration(seconds: 60);

  /// The first flash comes no sooner than this, so the scene settles
  /// first.
  static const settle = Duration(seconds: 3);

  final math.Random _random;
  var _started = false;

  /// The wait before the next flash.
  Duration next() {
    final first = !_started;
    _started = true;
    return first ? _between(settle, minGap) : _between(minGap, maxGap);
  }

  /// Starts over: the next flash is a first one again.
  void reset() => _started = false;

  Duration _between(Duration min, Duration max) =>
      min + (max - min) * _random.nextDouble();
}
