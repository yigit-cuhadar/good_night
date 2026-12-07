import 'dart:async';

/// Runs one holder at a time, in call order: a night being kept holds it
/// from writing its sounds until the night is saved, so that
/// [SettleDeletedNightSounds], which holds it too, never takes those
/// sounds for a deleted night's in between. One per app.
class NightSoundsLock {
  Future<void> _last = Future.value();

  Future<T> hold<T>(Future<T> Function() body) {
    final turn = _last.then((_) => body());
    _last = turn.then<void>((_) {}, onError: (Object _) {});
    return turn;
  }
}
