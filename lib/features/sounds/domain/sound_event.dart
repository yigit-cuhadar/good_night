import 'package:forge_core/forge_core.dart';

/// What a sound was; [noise] is a loud sound the classifier could not name.
enum SoundKind { snoring, cough, speech, noise }

/// One sound of a night, and its clip when one was kept.
class SoundEvent extends Equatable {
  const SoundEvent({
    required this.day,
    required this.id,
    required this.at,
    required this.length,
    required this.kind,
    required this.peak,
    this.confidence,
    this.model,
    this.label,
    this.clip,
    this.clipDeleted = false,
    this.backedUp = false,
  });

  /// The night's day, a UTC midnight.
  final DateTime day;

  /// Unique within its day: `e` and its place in the night log, after the
  /// numbers the day holds for a deleted night's backups still to remove.
  final String id;

  /// When it began, in UTC.
  final DateTime at;
  final Duration length;
  final SoundKind kind;

  /// Its loudest moment, in dBFS.
  final double peak;

  /// How sure the classifier was of [kind], 0-1; null for noise.
  final double? confidence;

  /// The id of the model that named [kind] (`apple-sound-v1`, iOS's
  /// built-in one, or a downloaded one); null for sounds kept before
  /// events recorded it.
  final String? model;

  /// What the user said it was, answering the report's question; [noise]
  /// for none of the kinds. Null until answered.
  final SoundKind? label;

  /// The clip's file name beside the night log; null when none was kept
  /// (clips were off, or its file was missing) or the deleted clip's file
  /// is gone.
  final String? clip;

  /// Its clip was deleted: by the user, whose Undo can take it back until
  /// [clip] is null, or as quiet noise when the night was kept, until its
  /// file is gone.
  final bool clipDeleted;

  /// The clip and this event are in the cloud backup. Once a deleted
  /// clip's file is gone, it means its backup, if any, is still to go.
  final bool backedUp;

  /// It has a clip to play.
  bool get playable => clip != null && !clipDeleted;

  SoundEvent copyWith({
    String? id,
    SoundKind? label,
    String? Function()? clip,
    bool? clipDeleted,
    bool? backedUp,
  }) => SoundEvent(
    day: day,
    id: id ?? this.id,
    at: at,
    length: length,
    kind: kind,
    peak: peak,
    confidence: confidence,
    model: model,
    label: label ?? this.label,
    clip: clip == null ? this.clip : clip(),
    clipDeleted: clipDeleted ?? this.clipDeleted,
    backedUp: backedUp ?? this.backedUp,
  );

  @override
  List<Object?> get props => [
    day,
    id,
    at,
    length,
    kind,
    peak,
    confidence,
    model,
    label,
    clip,
    clipDeleted,
    backedUp,
  ];
}

/// Whether new nights keep clips. Their events are noted either way.
class SoundSettings extends Equatable {
  const SoundSettings({this.saveClips = true});

  final bool saveClips;

  @override
  List<Object?> get props => [saveClips];
}

/// A clip playing, paused or done: where it is, and how long it is (zero
/// until known).
class ClipPlayback extends Equatable {
  const ClipPlayback({
    this.playing = false,
    this.position = Duration.zero,
    this.length = Duration.zero,
  });

  final bool playing;
  final Duration position;
  final Duration length;

  @override
  List<Object?> get props => [playing, position, length];
}
