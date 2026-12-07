import 'dart:io';

import 'package:audio_session/audio_session.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_soundscape/forge_soundscape.dart';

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

/// On iOS, a playback session, which sounds with the silent switch on
/// (D6 B), given up when the bed stops so other apps' audio resumes.
/// Android plays on the media stream, which the ringer mode leaves alone.
class MusicBedSession implements SoundscapeSession {
  const MusicBedSession();

  @override
  Future<void> activate() async {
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
  Future<void> deactivate() async {
    if (!Platform.isIOS) return;
    await AVAudioSession().setActive(
      false,
      avOptions: AVAudioSessionSetActiveOptions.notifyOthersOnDeactivation,
    );
  }
}
