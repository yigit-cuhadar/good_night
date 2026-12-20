import 'package:forge_core/forge_core.dart';

import 'soundscape.dart';

/// The sound library downloaded from Cloud Storage's `sounds/`: its
/// catalog, read once a run, and its files, kept on the device once
/// downloaded.
abstract interface class SoundLibraryRepository {
  Future<Result<SoundLibrary>> library();

  /// The library's files that are on the device.
  Future<Result<SoundFiles>> onDevice();

  /// Downloads those of [files] not on the device yet, emitting the share
  /// of their bytes landed (0 to 1); closes once all are there, or ends
  /// with a [Failure] as its error. Cancelling stops what no other call
  /// waits for.
  Stream<double> download(SoundFiles files);

  /// The library a newer catalog brings, null when there is none; it is
  /// played from once [settle] has succeeded, at the next launch.
  Future<Result<SoundLibrary?>> update();

  /// Downloads [files] of the [update]'s library, then settles on it: the
  /// files neither catalog names are deleted. Nothing without an update.
  Future<Result<void>> settle(SoundFiles files);

  /// The path of [theme]'s scene picture on the device; null when it has
  /// none or it is not downloaded.
  Future<Result<String?>> scenePicture(String theme);
}

/// The mix and timer kept on the device, in the `settings` table.
abstract interface class SavedSoundsRepository {
  /// No mix and the default timer when nothing is saved.
  Future<Result<SavedSounds>> saved();

  /// Keeps [mix] to open on; [named]: the id of the named mix it is.
  Future<Result<void>> saveMix(SoundMix mix, {String? named});

  Future<Result<void>> saveTimer(Duration? timer);
}

/// The user's named mixes, on the device (the `named_mixes` table).
abstract interface class NamedMixRepository {
  /// Newest first; one that cannot be read is left out.
  Future<Result<List<NamedMix>>> mixes();

  /// [mixes] now, then on every change, wherever it is made (another
  /// mixer, the backup).
  Stream<List<NamedMix>> watch();

  /// Keeps [mix] under [name] with a new id, made now.
  Future<Result<NamedMix>> create(String name, SoundMix mix);

  /// Writes [mix] over the one with its id; nothing when there is none
  /// (deleted meanwhile).
  Future<Result<void>> update(NamedMix mix);

  /// Keeps [mix] again as it is, over the one with its id if any (Undo,
  /// the backup).
  Future<Result<void>> restore(NamedMix mix);

  Future<Result<void>> delete(String id);
}

/// The one player of the app's sounds: the Sounds tab, onboarding's music
/// bed and the night share it. Playing takes the audio session (with the
/// silent switch on, the phone locked) unless a night records, whose
/// session it then plays through.
abstract interface class SoundscapePlayer {
  SoundPlayback get playback;

  /// [playback] on every change.
  Stream<SoundPlayback> get playbacks;

  /// Plays [mix] with [timer] (null: until stopped), or turns the playing
  /// mix into it, counting the timer again from now.
  Future<Result<void>> play(SoundMix mix, Duration? timer);

  /// Turns the playing mix into [mix] at once: layers kept play on, added
  /// ones fade in, removed ones fade out. Stopped, nothing plays.
  Future<Result<void>> change(SoundMix mix);

  /// The timer, counted from now while playing.
  Future<Result<void>> setTimer(Duration? timer);

  /// Fades out briefly and stops.
  Future<Result<void>> stop();

  /// Plays louder while a night [records], whose session plays the sounds
  /// quieter than they were mixed, and as mixed once it does not. It holds
  /// through [play] and [stop] until set again.
  Future<Result<void>> setNightLevel(bool records);
}

/// When the sounds played during the night of the log named [log]; an
/// open span ([to] null) plays still.
typedef NightPlays = ({
  String log,
  List<({DateTime from, DateTime? to})> spans,
});

/// The last night's [NightPlays], kept until the next night's replace them.
abstract interface class NightPlaysRepository {
  /// Null when none were kept.
  Future<Result<NightPlays?>> get();

  Future<Result<void>> save(NightPlays plays);
}
