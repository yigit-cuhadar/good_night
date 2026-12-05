import 'package:good_night/features/sounds/domain/sound_event.dart';

final soundDay = DateTime.utc(2026, 12, 6);

/// A sound of the night of [soundDay], [minute] minutes after 23:00 UTC.
SoundEvent sound(
  String id, {
  SoundKind kind = SoundKind.snoring,
  int minute = 60,
  String? clip = 'clip.m4a',
  bool clipDeleted = false,
  bool backedUp = false,
}) => SoundEvent(
  day: soundDay,
  id: id,
  at: DateTime.utc(2026, 12, 5, 23).add(Duration(minutes: minute)),
  length: const Duration(seconds: 12),
  kind: kind,
  peak: -30,
  clip: clip,
  clipDeleted: clipDeleted,
  backedUp: backedUp,
);
