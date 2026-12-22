import 'package:forge_core/forge_core.dart';

import 'sound_event.dart';
import 'sound_groups.dart';

/// The device's sound events and their clip files. Days are UTC midnights.
abstract interface class SoundEventRepository {
  /// The night's events in night order; never a deleted night's.
  Stream<List<SoundEvent>> watchNight(DateTime day);

  /// Writes [events] in place of whatever the night of [day] held, which
  /// is taken as a deleted night's (see [deleteNight]) but for its files,
  /// and gives them as written: numbered after the ids the day still holds
  /// for backups to remove, so that no id names two clips in the backup.
  Future<Result<List<SoundEvent>>> replaceNight(
    DateTime day,
    List<SoundEvent> events,
  );

  /// Marks the clips of [events], of one night, deleted, or takes that
  /// back.
  Future<Result<void>> setClipDeleted(List<SoundEvent> events, bool deleted);

  /// Notes what the user said [event] was ([SoundEvent.label]); a kept
  /// clip's event is then due for backup again ([backupsDue]).
  Future<Result<void>> setLabel(SoundEvent event, SoundKind label);

  /// Notes whether an event and its clip are in the cloud backup; a
  /// deleted night's event out of it is gone. Backed up holds only while
  /// the event's label is still [event]'s: a label set meanwhile is not
  /// in the backup yet.
  Future<Result<void>> setBackedUp(SoundEvent event, bool backedUp);

  /// Deletes the files of deleted clips (all of them without [events], of
  /// one night) and forgets their names, so they cannot be undone any more.
  /// Each one's backup is then due for removal, whether or not it was noted
  /// as backed up; but quiet noise's deleted clips not backed up were never
  /// seen by a backup ([deleteKeptQuietClips]), and are dropped as
  /// [dropDeletedClips] drops them.
  Future<Result<void>> purgeDeletedClips([List<SoundEvent>? events]);

  /// Deletes the files of the deleted clips of [events], of one night, that
  /// no backup ever saw, and forgets them: they end with no clip, and no
  /// backup is due. A file a failure leaves is purged at the next launch
  /// ([purgeDeletedClips]).
  Future<Result<void>> dropDeletedClips(List<SoundEvent> events);

  /// Marks the clips quiet noise still keeps ([isQuietNoise]) deleted, as
  /// backed up: any of them may be on its way to the backup, so each one's
  /// backup is removed once it is purged.
  Future<Result<void>> deleteKeptQuietClips();

  /// Deletes the events of the night of [day] and their clip files. An
  /// event whose clip a backup may hold (an upload of it may be under way)
  /// stays, without its clip and in no night, with its removal due
  /// ([backupsDue]) until its backup is removed
  /// ([setBackedUp] false).
  Future<Result<void>> deleteNight(DateTime day);

  /// Deletes, as [deleteNight] does, the events of every day without a
  /// phone or merged night (a night deleted while its events could not
  /// be), but
  /// for their files, which go with the night's log.
  Future<Result<void>> settleDeletedNights();

  /// Deletes clip files that were never kept as clips.
  Future<Result<void>> deleteClipFiles(List<String> clips);

  /// The events whose backup is behind: a kept clip not backed up, a
  /// deleted one that still is, or a deleted night's.
  Future<Result<List<SoundEvent>>> backupsDue();

  /// The clip file of a [SoundEvent.playable] event.
  Future<Result<String>> clipFile(SoundEvent event);

  /// Whether the day holds any event, a deleted night's included.
  Future<Result<bool>> holdsDay(DateTime day);

  /// Keeps [clips], the kept clips of a night restored from the backup,
  /// as the night of [day]'s events, backed up, moving their files beside
  /// the night logs; unless the day holds events by then, when their files
  /// are deleted. Whether they were kept.
  Future<Result<bool>> keepRestored(DateTime day, List<RestoredClip> clips);

  /// Forgets what the backup of another user held: every kept clip is due
  /// for upload, and nothing is due for removal any more.
  Future<Result<void>> forgetBackups();
}

/// A kept clip's event from the backup and its downloaded file.
typedef RestoredClip = ({SoundEvent event, String file});

abstract interface class SoundSettingsRepository {
  /// The saved settings, or the defaults when none were saved.
  Future<Result<SoundSettings>> get();

  Future<Result<void>> save(SoundSettings settings);
}

/// The user's cloud copy of their kept clips, each with its event.
abstract interface class ClipBackupRepository {
  /// Whose copy this device writes now; null for nobody's.
  String? get user;

  /// Uploads [file] as the clip of [event] and writes the event.
  Future<Result<void>> upload(SoundEvent event, String file);

  /// Ends the [upload] or [remove] under way, which fails: offline it may
  /// never end by itself.
  void cancel();

  /// Deletes the clip of [event] and marks the event deleted; nothing when
  /// the copy holds another night's sound under its id.
  Future<Result<void>> remove(SoundEvent event);

  /// Downloads the kept clips of the night of [day] heard since [from],
  /// each with its event, to temporary files.
  Future<Result<List<RestoredClip>>> restore(DateTime day, {DateTime? from});
}

/// Plays one clip at a time.
abstract interface class ClipPlayerRepository {
  /// [bars] levels of the clip at [file], 0-1, spread over its length.
  Future<Result<List<double>>> waveform(String file, int bars);

  /// Plays [file] from its start.
  Future<Result<void>> play(String file);
  Future<Result<void>> pause();
  Future<Result<void>> resume();
  Future<Result<void>> stop();
  Stream<ClipPlayback> watch();
}
