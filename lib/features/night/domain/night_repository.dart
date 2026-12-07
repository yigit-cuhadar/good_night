import 'package:forge_core/forge_core.dart';

import 'night.dart';

/// The device's nights. Days are UTC midnights ([Night.day]); a deleted
/// night stays as a tombstone that no read returns.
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

  /// Leaves a tombstone on [day] and writes [night], in one transaction.
  Future<Result<void>> replace(DateTime day, Night night);

  Future<Result<void>> delete(DateTime day);
}
