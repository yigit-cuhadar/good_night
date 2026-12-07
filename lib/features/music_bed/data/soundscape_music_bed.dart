import 'dart:io';

import 'package:audio_session/audio_session.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_soundscape/forge_soundscape.dart';

import '../../capture/domain/night_capture_repository.dart';
import '../domain/music_bed_repository.dart';

/// The bed through `forge_soundscape`: it fades in over the engine's
/// layer fade (2 s) and out over its stop fade (1 s).
class SoundscapeMusicBed implements MusicBedRepository {
  SoundscapeMusicBed(this._engine);

  final SoundscapeEngine _engine;

  /// The synthesized draft (D7 C), until feature 13's Night garden theme.
  static final bed = [
    MixLayer(
      LoopLayer(
        'onboarding_draft_bed',
        takes: const ['assets/sounds/onboarding_draft_bed.flac'],
      ),
      1,
    ),
  ];

  @override
  Future<Result<void>> play() => _engine.play(bed);

  @override
  Future<Result<void>> stop() => _engine.stop();
}

/// The OS audio session calls [MusicBedSession] makes; [IosBedAudio] in
/// the app.
abstract interface class BedAudio {
  /// Takes the session for playback with the silent switch on (D6 B).
  Future<void> take();

  /// Gives the session up so other apps' audio resumes, and leaves it as
  /// the app found it, so a part of the app that sets its own session and
  /// later restores it does not restore the bed's.
  Future<void> giveUp();
}

/// The bed's audio session, left alone while a night records (or its
/// session cannot be read): the night's recording holds it.
class MusicBedSession implements SoundscapeSession {
  const MusicBedSession(this._audio, this._capture);

  final BedAudio _audio;
  final NightCaptureRepository _capture;

  Future<bool> _night() async =>
      (await _capture.session()).valueOrNull?.running ?? true;

  @override
  Future<void> activate() async {
    if (!await _night()) await _audio.take();
  }

  @override
  Future<void> deactivate() async {
    if (!await _night()) await _audio.giveUp();
  }
}

/// On iOS, the `playback` category, and `soloAmbient`, the app's default,
/// once deactivated. Android plays on the media stream, which the ringer
/// mode leaves alone, and has no session to set.
class IosBedAudio implements BedAudio {
  const IosBedAudio();

  @override
  Future<void> take() async {
    if (!Platform.isIOS) return;
    final session = AVAudioSession();
    await session.setCategory(
      AVAudioSessionCategory.playback,
      AVAudioSessionCategoryOptions.none,
      AVAudioSessionMode.defaultMode,
    );
    await session.setActive(true);
  }

  @override
  Future<void> giveUp() async {
    if (!Platform.isIOS) return;
    final session = AVAudioSession();
    await session.setActive(
      false,
      avOptions: AVAudioSessionSetActiveOptions.notifyOthersOnDeactivation,
    );
    await session.setCategory(
      AVAudioSessionCategory.soloAmbient,
      AVAudioSessionCategoryOptions.none,
      AVAudioSessionMode.defaultMode,
    );
  }
}
