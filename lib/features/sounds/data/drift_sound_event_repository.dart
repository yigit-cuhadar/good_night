import 'dart:io';

import 'package:drift/drift.dart';
import 'package:forge_core/forge_core.dart';

import '../../../core/database/app_database.dart';
import '../domain/sound_event.dart';
import '../domain/sound_groups.dart';
import '../domain/sound_repositories.dart';

/// The events in the `sound_events` table; their clips are files in the
/// folder [_folder] gives, beside the night logs.
class DriftSoundEventRepository implements SoundEventRepository {
  const DriftSoundEventRepository(this._db, {required this._folder});

  final AppDatabase _db;
  final Future<String> Function() _folder;

  @override
  Stream<List<SoundEvent>> watchNight(DateTime day) {
    final query = _db.select(_db.soundEvents)
      ..where((e) => e.day.equals(_key(day)))
      ..orderBy([(e) => OrderingTerm.asc(e.at), (e) => OrderingTerm.asc(e.id)]);
    return query.watch().map((rows) => rows.map(_toEvent).toList());
  }

  @override
  Future<Result<void>> replaceNight(DateTime day, List<SoundEvent> events) =>
      guard(
        () => _db.transaction(() async {
          await (_db.delete(
            _db.soundEvents,
          )..where((e) => e.day.equals(_key(day)))).go();
          await _db.batch(
            (batch) =>
                batch.insertAll(_db.soundEvents, events.map(_toRow).toList()),
          );
        }),
      );

  @override
  Future<Result<void>> setClipDeleted(List<SoundEvent> events, bool deleted) =>
      guard(
        // A clip whose file is gone cannot come back.
        () async {
          if (events.isEmpty) return;
          await (_db.update(_db.soundEvents)
                ..where((e) => _among(e, events) & e.clip.isNotNull()))
              .write(SoundEventsCompanion(clipDeleted: Value(deleted)));
        },
      );

  @override
  Future<Result<void>> setBackedUp(SoundEvent event, bool backedUp) => guard(
    () =>
        (_db.update(_db.soundEvents)..where(
              (e) => e.day.equals(_key(event.day)) & e.id.equals(event.id),
            ))
            .write(SoundEventsCompanion(backedUp: Value(backedUp))),
  );

  @override
  Future<Result<void>> purgeDeletedClips([List<SoundEvent>? events]) =>
      guard(() async {
        if (events?.isEmpty ?? false) return;
        await _purge(events == null ? null : (e) => _among(e, events));
      });

  /// [events], all of one night.
  static Expression<bool> _among(
    $SoundEventsTable e,
    List<SoundEvent> events,
  ) =>
      e.day.equals(_key(events.first.day)) &
      e.id.isIn([for (final event in events) event.id]);

  @override
  Future<Result<void>> dropDeletedClips(List<SoundEvent> events) =>
      guard(() async {
        if (events.isEmpty) return;
        final rows =
            await (_db.select(_db.soundEvents)..where(
                  (e) =>
                      _among(e, events) &
                      e.clipDeleted &
                      e.clip.isNotNull() &
                      e.backedUp.not(),
                ))
                .get();
        if (rows.isEmpty) return;
        final folder = await _folder();
        for (final row in rows) {
          await _deleteFile('$folder/${row.clip}');
        }
        await (_db.update(_db.soundEvents)..where(
              (e) =>
                  e.day.equals(rows.first.day) &
                  e.id.isIn([for (final row in rows) row.id]),
            ))
            .write(
              const SoundEventsCompanion(
                clip: Value(null),
                clipDeleted: Value(false),
              ),
            );
      });

  @override
  Future<Result<void>> deleteKeptQuietClips() => guard(
    // [isQuietNoise] in SQL. Any of them may be on its way to the backup.
    () =>
        (_db.update(_db.soundEvents)..where(
              (e) =>
                  e.kind.equalsValue(SoundKind.noise) &
                  e.peak.isSmallerThanValue(listedNoisePeak) &
                  e.clip.isNotNull() &
                  e.clipDeleted.not(),
            ))
            .write(
              const SoundEventsCompanion(
                clipDeleted: Value(true),
                backedUp: Value(true),
              ),
            ),
  );

  @override
  Future<Result<void>> deleteNight(DateTime day) => guard(() async {
    final key = _key(day);
    // Marked first, so a file a failure leaves is purged at the next launch.
    // A kept clip may be on its way to the backup.
    await (_db.update(_db.soundEvents)..where(
          (e) => e.day.equals(key) & e.clip.isNotNull() & e.clipDeleted.not(),
        ))
        .write(
          const SoundEventsCompanion(
            clipDeleted: Value(true),
            backedUp: Value(true),
          ),
        );
    await _purge((e) => e.day.equals(key));
    await (_db.delete(_db.soundEvents)..where(
          (e) =>
              e.day.equals(key) &
              e.clip.isNull() &
              (e.clipDeleted & e.backedUp).not(),
        ))
        .go();
  });

  /// Deletes the files of deleted clips, of those [only] picks if given.
  /// Quiet noise's that no backup saw are dropped as [dropDeletedClips]
  /// drops them.
  Future<void> _purge(
    Expression<bool> Function($SoundEventsTable e)? only,
  ) async {
    final query = _db.select(_db.soundEvents)
      ..where((e) => e.clipDeleted & e.clip.isNotNull());
    if (only != null) query.where(only);
    final folder = await _folder();
    for (final row in await query.get()) {
      await _deleteFile('$folder/${row.clip}');
      final unseen = !row.backedUp && isQuietNoise(_toEvent(row));
      await (_db.update(
        _db.soundEvents,
      )..where((e) => e.day.equals(row.day) & e.id.equals(row.id))).write(
        unseen
            ? const SoundEventsCompanion(
                clip: Value(null),
                clipDeleted: Value(false),
              )
            // Its upload may have reached Storage without being noted (the
            // event's write failed), so its backup is removed either way.
            : const SoundEventsCompanion(
                clip: Value(null),
                backedUp: Value(true),
              ),
      );
    }
  }

  @override
  Future<Result<void>> deleteClipFiles(List<String> clips) => guard(() async {
    final folder = await _folder();
    for (final clip in clips) {
      await _deleteFile('$folder/$clip');
    }
  });

  @override
  Future<Result<List<SoundEvent>>> backupsDue() => guard(() async {
    final rows =
        await (_db.select(_db.soundEvents)..where(
              (e) =>
                  (e.clip.isNotNull() &
                      e.clipDeleted.not() &
                      e.backedUp.not()) |
                  (e.clip.isNull() & e.clipDeleted & e.backedUp),
            ))
            .get();
    return rows.map(_toEvent).toList();
  });

  @override
  Future<Result<String>> clipFile(SoundEvent event) => guard(() async {
    final clip = event.clip;
    if (clip == null) throw const NotFoundFailure('The clip has no file');
    final path = '${await _folder()}/$clip';
    if (!await File(path).exists()) {
      throw NotFoundFailure('No clip file at $path');
    }
    return path;
  });

  static Future<void> _deleteFile(String path) async {
    final file = File(path);
    if (await file.exists()) await file.delete();
  }

  static String _key(DateTime day) =>
      '${day.year.toString().padLeft(4, '0')}-'
      '${day.month.toString().padLeft(2, '0')}-'
      '${day.day.toString().padLeft(2, '0')}';

  static SoundEventsCompanion _toRow(SoundEvent e) =>
      SoundEventsCompanion.insert(
        day: _key(e.day),
        id: e.id,
        at: e.at,
        lengthMs: e.length.inMilliseconds,
        kind: e.kind,
        peak: e.peak,
        confidence: Value(e.confidence),
        clip: Value(e.clip),
        clipDeleted: Value(e.clipDeleted),
        backedUp: Value(e.backedUp),
      );

  static SoundEvent _toEvent(SoundEventRow row) => SoundEvent(
    day: DateTime.parse('${row.day}T00:00:00Z'),
    id: row.id,
    at: row.at,
    length: Duration(milliseconds: row.lengthMs),
    kind: row.kind,
    peak: row.peak,
    confidence: row.confidence,
    clip: row.clip,
    clipDeleted: row.clipDeleted,
    backedUp: row.backedUp,
  );
}
