import 'package:good_night/features/sounds/domain/sound_event.dart';

final soundDay = DateTime.utc(2026, 12, 6);

/// A sound of the night of [day], by default [soundDay], [minute] minutes
/// after 23:00 UTC the evening before [soundDay].
SoundEvent sound(
  String id, {
  DateTime? day,
  SoundKind kind = SoundKind.snoring,
  int minute = 60,
  double peak = -30,
  double? confidence,
  SoundKind? label,
  String? clip = 'clip.m4a',
  bool clipDeleted = false,
  bool backedUp = false,
}) => SoundEvent(
  day: day ?? soundDay,
  id: id,
  at: DateTime.utc(2026, 12, 5, 23).add(Duration(minutes: minute)),
  length: const Duration(seconds: 12),
  kind: kind,
  peak: peak,
  confidence: confidence,
  label: label,
  clip: clip,
  clipDeleted: clipDeleted,
  backedUp: backedUp,
);
