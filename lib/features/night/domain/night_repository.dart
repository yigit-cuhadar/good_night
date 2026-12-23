import 'package:forge_core/forge_core.dart';
import 'package:forge_health/domain.dart' show SleepVitals;

import 'night.dart';

/// The device's nights and their vitals. Days are UTC midnights
/// ([Night.day]); a deleted night stays as a tombstone that no read but
/// [deletedPhoneStarts] and [deletion] returns, and its vitals go. A
/// tombstone keeps only the night's day, times and source.
abstract interface class NightRepository {
  /// The nights of [month] (1-12), newest first.
  Stream<List<Night>> watchMonth(int year, int month);

  /// The months that hold a night, newest first.
  Stream<List<NightMonth>> watchMonthsWithNights();

  /// The day of the oldest night that shows a score ([Night.scored]);
  /// null with none.
  Stream<DateTime?> watchFirstScoredDay();

  /// The nights from [day] on, newest first.
  Stream<List<Night>> watchSince(DateTime day);

  /// [NotFoundFailure] when [day] has no night.
  Future<Result<Night>> get(DateTime day);

  /// Writes [night] over whatever its day holds.
  Future<Result<void>> save(Night night);

  /// Reads the night of [day] (null without one, with its [NightDeletion]
  /// when [day] holds a tombstone) and writes what [change] makes of it,
  /// with [vitals] when given and without any when [dropVitals], in one
  /// transaction, so nothing written between the read and the write is
  /// lost. A phone's night, or one of other sleep than the day's
  /// ([Night.overlapsMostly]), does not take its vitals over. Writes
  /// nothing when [change] gives null. The night written, or null.
  Future<Result<Night?>> upsert(
    DateTime day,
    Night? Function(Night? existing, NightDeletion? deletion) change, {
    SleepVitals? vitals,
    bool dropVitals = false,
  });

  /// The vitals of the night of [day]; null when none were read for it.
  Future<Result<SleepVitals?>> vitals(DateTime day);

  /// Leaves a tombstone on [day] and writes [night], in one transaction.
  Future<Result<void>> replace(DateTime day, Night night);

  Future<Result<void>> delete(DateTime day);

  /// When the phone session of each deleted phone or merged night started:
  /// its log has the same start.
  Future<Result<List<DateTime>>> deletedPhoneStarts();

  /// The source and times of the night [day] holds as a tombstone and when
  /// it was deleted; null when [day] holds none.
  Future<Result<NightDeletion?>> deletion(DateTime day);

  /// Every day's night, tombstones included, oldest first.
  Future<Result<List<NightEntry>>> entries();

  /// Fires whenever a night is written or deleted.
  Stream<void> watchChanges();
}

/// A day's night or its tombstone, as the device and the cloud backup
/// hold it.
sealed class NightEntry extends Equatable {
  const NightEntry();

  DateTime get day;

  /// When it was last written; the later of two wins.
  DateTime get updatedAt;
}

final class LiveNight extends NightEntry {
  const LiveNight(this.night);

  final Night night;

  @override
  DateTime get day => night.day;

  @override
  DateTime get updatedAt => night.updatedAt;

  @override
  List<Object?> get props => [night];
}

final class DeletedNight extends NightEntry {
  const DeletedNight(this.day, this.deletion);

  @override
  final DateTime day;
  final NightDeletion deletion;

  @override
  DateTime get updatedAt => deletion.at;

  @override
  List<Object?> get props => [day, deletion];
}

typedef NightDeletion = ({
  NightSource source,
  DateTime at,
  DateTime start,
  DateTime end,
});
