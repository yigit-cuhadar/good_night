import 'package:forge_core/forge_core.dart';

import '../../sounds/domain/sound_event.dart';

/// Where a queued night's sound segments stand: it has none (a wearable's
/// night, or none could be packed), they wait on the phone, or they are in
/// the training store and gone from the phone.
enum TrainingAudio { none, pending, uploaded }

/// A night queued for the training store, by its day (a UTC midnight).
class TrainingUpload extends Equatable {
  const TrainingUpload({
    required this.day,
    required this.queuedAt,
    required this.audio,
    this.manifestUploadedAt,
    this.manifestHash,
  });

  /// How long the store lets a night's manifest be written again
  /// (`storage.training.rules`).
  static const manifestOpen = Duration(days: 7);

  /// How long a night waits for Wi-Fi before it goes over cellular too.
  static const wifiWait = Duration(days: 3);

  final DateTime day;
  final DateTime queuedAt;
  final TrainingAudio audio;

  /// When its manifest first reached the store; null before.
  final DateTime? manifestUploadedAt;

  /// The hash of the manifest last uploaded.
  final String? manifestHash;

  /// Whether its manifest can still be written in the store at [now].
  bool manifestOpenAt(DateTime now) {
    final at = manifestUploadedAt;
    return at == null || now.difference(at) < manifestOpen;
  }

  /// Nothing more goes up: its segments are not waiting and its manifest
  /// is uploaded and closed.
  bool doneAt(DateTime now) =>
      audio != TrainingAudio.pending &&
      manifestUploadedAt != null &&
      !manifestOpenAt(now);

  /// Whether it may go up over [network] at [now]: Wi-Fi, or cellular once
  /// it has waited [wifiWait].
  bool mayUploadOver(NetworkKind network, DateTime now) => switch (network) {
    NetworkKind.none => false,
    NetworkKind.unmetered => true,
    NetworkKind.cellular => now.difference(queuedAt) >= wifiWait,
  };

  @override
  List<Object?> get props => [
    day,
    queuedAt,
    audio,
    manifestUploadedAt,
    manifestHash,
  ];
}

/// The connection uploads would go over; [unmetered] is Wi-Fi or a wire.
enum NetworkKind { none, cellular, unmetered }

/// A night's sound as the training store gets it: the event and what the
/// user said it was.
class TrainingSound extends Equatable {
  const TrainingSound({required this.event, this.model, this.label});

  final SoundEvent event;

  /// The id of the model that named the event's kind; null when unknown.
  final String? model;

  /// The user's answer to the report's question; null when not asked or
  /// not answered.
  final SoundKind? label;

  @override
  List<Object?> get props => [event, model, label];
}

/// The `yyyy-mm-dd` of [day], a UTC midnight.
String trainingDay(DateTime day) =>
    '${day.year.toString().padLeft(4, '0')}-'
    '${day.month.toString().padLeft(2, '0')}-'
    '${day.day.toString().padLeft(2, '0')}';
