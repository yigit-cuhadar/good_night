import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';

import '../../music_bed/domain/music_bed_usecases.dart';
import '../../soundscape/domain/soundscape.dart';
import '../../soundscape/domain/soundscape_usecases.dart';
import '../domain/sounds_activity_usecases.dart';
import '../domain/sounds_lock_screen.dart';

/// Keeps the sounds on the lock screen ([SoundsLockScreen]) for the app's
/// run, following the one player wherever it was played from but the music
/// bed: shown as they start playing, updated as their mix or timer
/// changes, kept through the timer's fade and removed once they stop. The
/// state is what it was last asked to show (null: nothing). The first sync
/// removes one left from an earlier run, as nothing plays at launch. A
/// failed call is logged once and the same content not tried again until
/// [shown].
///
/// Its buttons go through the player's own calls, so the Sounds page, the
/// timer and the night's log of the sounds follow, one press after
/// another: Pause stops the sounds but keeps them shown, paused, with the
/// time their timer had left; Play plays the mix the app keeps now (the
/// Sounds page's, changed or not meanwhile) for that time; Stop stops them
/// and removes them. A press that no longer fits (Play with nothing
/// paused) shows again what is true.
///
/// Mixes are named in memory ([nameSoundMix]), from the named mixes as
/// they change and the library read once; only a mix alike several named
/// mixes reads which one is kept as picked.
class SoundsLockScreenCubit extends Cubit<SoundsActivity?> {
  SoundsLockScreenCubit(
    this._watch,
    this._play,
    this._stop,
    this._saved,
    WatchNamedMixes named,
    this._bed,
    this._show,
    this._clear,
    WatchSoundsLockScreenPresses presses, {
    this._now = DateTime.now,
  }) : super(null) {
    _following = _watch().listen(_follow);
    _presses = presses().listen(
      (press) => _pressed = _pressed.then((_) => _applyPress(press)),
    );
    // A named mix saved, renamed or deleted may title the mix playing.
    _namedMixes = named().listen(
      (mixes) {
        _mixes = mixes;
        if (_watch.now.status == SoundPlaybackStatus.playing) {
          _follow(_watch.now);
        }
      },
      onError: (Object error) =>
          Log.e('sounds activity', 'Named mixes not watched', error),
    );
    _follow(_watch.now);
  }

  final WatchSounds _watch;
  final PlaySounds _play;
  final StopSounds _stop;
  final GetSavedSounds _saved;
  final IsMusicBedPlaying _bed;
  final ShowSoundsOnLockScreen _show;
  final ClearSoundsLockScreen _clear;
  final DateTime Function() _now;
  late final StreamSubscription<SoundPlayback> _following;
  late final StreamSubscription<SoundsActivityPress> _presses;
  late final StreamSubscription<List<NamedMix>> _namedMixes;

  /// Playbacks are followed one after another, as naming a mix waits.
  Future<void> _followed = Future.value();

  /// Whether the state was asked of the lock screen yet.
  bool _known = false;

  /// Calls run one after another, so the last one wins.
  Future<void> _calls = Future.value();
  bool _failing = false;

  /// Presses are applied one after another.
  Future<void> _pressed = Future.value();

  /// Paused from the lock screen: the mix playing then, played again if
  /// the app keeps none, and what shows.
  ({SoundMix mix, SoundsActivity shown})? _paused;

  /// The named mixes as they change, newest first.
  var _mixes = const <NamedMix>[];

  /// Read once it can be.
  SoundLibrary? _library;

  /// The app came to the front: shown again, so one swiped away or ended
  /// by the system after its 8 hours comes back (only possible in front).
  void shown() {
    final shown = state;
    if (_known && shown != null) _sync(shown, again: true);
  }

  void _follow(SoundPlayback playback) =>
      _followed = _followed.then((_) => _apply(playback));

  Future<void> _apply(SoundPlayback playback) async {
    if (isClosed) return;
    switch (playback.status) {
      case SoundPlaybackStatus.playing:
        final mix = playback.mix;
        _paused = null;
        if (mix == null || _bed()) return _sync(null);
        final name = await _nameOf(mix);
        if (isClosed) return;
        _sync(SoundsActivity.playing(name: name, endsAt: playback.endsAt));
      // Shown as it was until the fade ends.
      case SoundPlaybackStatus.fadingOut when _known:
        return;
      case SoundPlaybackStatus.fadingOut || SoundPlaybackStatus.stopped:
        _sync(_paused?.shown);
    }
  }

  Future<SoundMixName> _nameOf(SoundMix mix) async {
    String? picked;
    final alike = _mixes.where((m) => m.mix == mix).length > 1;
    if (_library == null || alike) {
      switch (await _saved()) {
        case Ok(:final value):
          _library = value.library;
          picked = value.named;
        case Err(:final failure):
          Log.e('sounds activity', 'Mix not named', failure);
      }
    }
    return nameSoundMix(mix, library: _library, mixes: _mixes, picked: picked);
  }

  void _sync(SoundsActivity? activity, {bool again = false}) {
    if (isClosed) return;
    if (_known && activity == state && !again) return;
    _known = true;
    emit(activity);
    _calls = _calls.then((_) async {
      final result = await (activity == null ? _clear() : _show(activity));
      switch (result) {
        case Ok():
          _failing = false;
        case Err(:final failure):
          if (!_failing) {
            Log.e('sounds activity', 'Not shown: ${failure.message}');
          }
          _failing = true;
      }
    });
  }

  /// Never throws: the presses after it would wait for it forever.
  Future<void> _applyPress(SoundsActivityPress press) async {
    try {
      await _onPress(press);
    } catch (e, s) {
      Log.e('sounds activity', '${press.action.name} not applied', e, s);
    } finally {
      press.handled();
    }
  }

  Future<void> _onPress(SoundsActivityPress press) async {
    final playback = _watch.now;
    final shown = state;
    final mix = playback.mix;
    final paused = _paused;
    switch (press.action) {
      case SoundsActivityAction.pause
          when playback.status == SoundPlaybackStatus.playing &&
              mix != null &&
              shown?.phase == SoundsActivityPhase.playing:
        final left = playback.endsAt?.difference(_now());
        final pausedShown = SoundsActivity.paused(
          name: shown!.name,
          left: left != null && left.isNegative ? Duration.zero : left,
        );
        _paused = (mix: mix, shown: pausedShown);
        _sync(pausedShown);
        if (await _stop() case Err(:final failure)) {
          Log.e('sounds activity', 'Not paused', failure);
          _paused = null;
          _follow(_watch.now);
        }
      case SoundsActivityAction.play when paused != null:
        final kept = await _saved();
        if (kept case Err(:final failure)) {
          Log.e('sounds activity', 'Kept mix not read', failure);
        }
        final played = await _play((
          mix: kept.valueOrNull?.mix ?? paused.mix,
          timer: paused.shown.left,
        ));
        switch (played) {
          case Ok():
            _paused = null;
          case Err(:final failure):
            Log.e('sounds activity', 'Not played', failure);
            _sync(paused.shown, again: true);
        }
      case SoundsActivityAction.stop:
        _paused = null;
        _sync(null);
        if (playback.playing) {
          if (await _stop() case Err(:final failure)) {
            Log.e('sounds activity', 'Not stopped', failure);
          }
        }
      case SoundsActivityAction.pause || SoundsActivityAction.play:
        _sync(shown, again: true);
    }
  }

  @override
  Future<void> close() async {
    await _following.cancel();
    await _presses.cancel();
    await _namedMixes.cancel();
    return super.close();
  }
}
