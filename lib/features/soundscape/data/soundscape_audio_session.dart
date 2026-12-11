import 'dart:io';

import 'package:audio_session/audio_session.dart';
import 'package:flutter/services.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_soundscape/forge_soundscape.dart';

import '../../../core/l10n/l10n.dart';
import '../../capture/domain/night_capture_repository.dart';

/// The OS side of playing: [take] as the sounds start, [giveUp] once they
/// have stopped.
abstract interface class PlaybackAudio {
  Future<void> take();

  Future<void> giveUp();
}

/// The sounds' session, left alone while a night records (or its session
/// cannot be read): the night's recording holds it, and on Android the
/// night's foreground service keeps the app (Feature notes ›
/// Soundscapes).
class SoundscapeAudioSession implements SoundscapeSession {
  const SoundscapeAudioSession(this._audio, this._capture);

  final PlaybackAudio _audio;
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

/// The platform's [PlaybackAudio]: iOS's session, Android's foreground
/// service.
PlaybackAudio platformPlaybackAudio() => Platform.isIOS
    ? const IosPlaybackAudio()
    : const AndroidPlaybackAudio(PlaybackService());

/// On iOS, the `playback` category, which plays with the silent switch on
/// (D6 B) and the phone locked, and `soloAmbient`, the app's default, once
/// given up, so other apps' audio resumes and a part of the app that
/// restores the session it found does not restore this one.
class IosPlaybackAudio implements PlaybackAudio {
  const IosPlaybackAudio();

  @override
  Future<void> take() async {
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

/// On Android, the media playback foreground service, started as the
/// sounds start from the app's screen: without it Android 17 silences the
/// app in the background. The media stream plays whatever the ringer
/// mode, so there is no session to set. A service refused still lets the
/// sounds play while the app is in front.
class AndroidPlaybackAudio implements PlaybackAudio {
  const AndroidPlaybackAudio(this._service);

  final PlaybackService _service;

  @override
  Future<void> take() async {
    final l10n = currentLocalizations();
    try {
      await _service.start(
        channelName: l10n.soundscapePlaybackChannel,
        title: l10n.soundscapePlaybackTitle,
        androidIcon: 'ic_notification',
      );
    } on PlatformException catch (error) {
      Log.e('soundscape', 'Playback service not started', error);
    }
  }

  @override
  Future<void> giveUp() => _service.stop();
}
