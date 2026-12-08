import 'dart:io';
import 'dart:math' as math;

import 'package:drift/drift.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_device/forge_device.dart';

import '../../../core/database/app_database.dart';
import '../../night/domain/night.dart';
import '../domain/sound_event.dart';
import '../domain/sound_groups.dart';
import '../domain/sound_repositories.dart';

/// The events in the `sound_events` table; their clips are files in the
/// folder [_folder] gives, beside the night logs. [settleDeletedNights]
/// reads the `nights` table for the days with a phone night. A folder
/// [keepRestored] makes is left out of the device's own backup, as
/// capture leaves out the one it makes.
class DriftSoundEventRepository implements SoundEventRepository {
  const DriftSoundEventRepository(
    this._db, {
    required this._folder,
    this._backup = const BackupExclusion(),
  });

  final AppDatabase _db;
  final Future<String> Function() _folder;
  final BackupExclusion _backup;

  @override
  Stream<List<SoundEvent>> watchNight(DateTime day) {
    final query = _db.select(_db.soundEvents)
      ..where((e) => e.day.equals(_key(day)) & e.nightDeleted.not())
      ..orderBy([(e) => OrderingTerm.asc(e.at), (e) => OrderingTerm.asc(e.id)]);
    return query.watch().map((rows) => rows.map(_toEvent).toList());
  }

  @override
  Future<Result<List<SoundEvent>>> replaceNight(
    DateTime day,
    List<SoundEvent> events,
  ) => guard(
    () => _db.transaction(() async {
      final key = _key(day);
      await _retire((e) => e.day.equals(key));
      final held = await (_db.select(
        _db.soundEvents,
      )..where((e) => e.day.equals(key))).get();
      final next = held.fold(-1, (n, row) => math.max(n, _number(row.id))) + 1;
      final written = [
        for (final e in events)
          next == 0 ? e : e.copyWith(id: _id(_number(e.id) + next)),
      ];
      await _db.batch(
        (batch) =>
            batch.insertAll(_db.soundEvents, written.map(_toRow).toList()),
      );
      return written;
    }),
  );

  static int _number(String id) => int.parse(id.substring(1));

  static String _id(int number) => 'e${number.toString().padLeft(3, '0')}';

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
  Future<Result<void>> setLabel(SoundEvent event, SoundKind label) => guard(
    () => _db.transaction(() async {
      Expression<bool> row($SoundEventsTable e) =>
          e.day.equals(_key(event.day)) & e.id.equals(event.id);
      await (_db.update(
        _db.soundEvents,
      )..where(row)).write(SoundEventsCompanion(label: Value(label)));
      // A kept clip's event is backed up again, now with its label.
      await (_db.update(_db.soundEvents)
            ..where((e) => row(e) & e.clip.isNotNull() & e.clipDeleted.not()))
          .write(const SoundEventsCompanion(backedUp: Value(false)));
    }),
  );

  @override
  Future<Result<void>> setBackedUp(SoundEvent event, bool backedUp) => guard(
    () => _db.transaction(() async {
      Expression<bool> row($SoundEventsTable e) =>
          e.day.equals(_key(event.day)) & e.id.equals(event.id);
      // Not when the label changed since [event] was read: the backup
      // holds the old one, so it stays due.
      Expression<bool> same($SoundEventsTable e) => switch (event.label) {
        final label? => e.label.equalsValue(label),
        null => e.label.isNull(),
      };
      await (_db.update(_db.soundEvents)
            ..where((e) => backedUp ? row(e) & same(e) : row(e)))
          .write(SoundEventsCompanion(backedUp: Value(backedUp)));
      // A deleted night's event has nothing left to keep.
      if (!backedUp) {
        await (_db.delete(
          _db.soundEvents,
        )..where((e) => row(e) & e.nightDeleted)).go();
      }
    }),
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
    // Any of them may be on its way to the backup.
    () =>
        (_db.update(_db.soundEvents)..where(
              (e) => _quiet(e) & e.clip.isNotNull() & e.clipDeleted.not(),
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
    final clips = await _db.transaction(() async {
      final rows = await (_db.select(
        _db.soundEvents,
      )..where((e) => e.day.equals(key) & e.clip.isNotNull())).get();
      await _retire((e) => e.day.equals(key));
      return [for (final row in rows) row.clip!];
    });
    // A file a failure leaves goes with the night's log.
    final folder = await _folder();
    for (final clip in clips) {
      await _deleteFile('$folder/$clip');
    }
  });

  @override
  Future<Result<void>> settleDeletedNights() => guard(
    () => _db.transaction(
      () => _retire(
        (e) => e.day.isNotInQuery(
          _db.selectOnly(_db.nights)
            ..addColumns([_db.nights.day])
            ..where(
              _db.nights.deleted.not() &
                  _db.nights.source.isInValues([
                    NightSource.phone,
                    NightSource.merged,
                  ]),
            ),
        ),
      ),
    ),
  );

  /// Takes the events [scope] picks as a deleted night's: each one a
  /// backup may hold stays without its clip and in no night, noted backed
  /// up or not, until its backup is removed ([backupsDue]); the
  /// others go. Their files
  /// are left to the caller, or to the night's log, which holds them.
  Future<void> _retire(
    Expression<bool> Function($SoundEventsTable e) scope,
  ) async {
    await (_db.update(_db.soundEvents)..where(
          (e) =>
              scope(e) &
              e.nightDeleted.not() &
              ((e.clip.isNotNull() &
                      (e.clipDeleted & e.backedUp.not() & _quiet(e)).not()) |
                  (e.clipDeleted & e.backedUp)),
        ))
        .write(
          const SoundEventsCompanion(
            clip: Value(null),
            clipDeleted: Value(true),
            nightDeleted: Value(true),
          ),
        );
    await (_db.delete(
      _db.soundEvents,
    )..where((e) => scope(e) & e.nightDeleted.not())).go();
  }

  /// [isQuietNoise] in SQL.
  static Expression<bool> _quiet($SoundEventsTable e) =>
      e.kind.equalsValue(SoundKind.noise) &
      e.peak.isSmallerThanValue(listedNoisePeak);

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
                  (e.clip.isNull() & e.clipDeleted & e.backedUp) |
                  e.nightDeleted,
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

  @override
  Future<Result<bool>> holdsDay(DateTime day) => guard(() async {
    final row =
        await (_db.select(_db.soundEvents)
              ..where((e) => e.day.equals(_key(day)))
              ..limit(1))
            .getSingleOrNull();
    return row != null;
  });

  @override
  Future<Result<bool>> keepRestored(DateTime day, List<RestoredClip> clips) =>
      guard(() async {
        final key = _key(day);
        final folder = await _folder();
        final kept = await _db.transaction(() async {
          final held = await (_db.select(
            _db.soundEvents,
          )..where((e) => e.day.equals(key))).get();
          if (held.isNotEmpty) return false;
          if (!await Directory(folder).exists()) {
            await Directory(folder).create(recursive: true);
            if (await _backup.exclude(folder) case Err(:final failure)) {
              Log.e(
                'sounds',
                'clips folder kept in backup: ${failure.message}',
              );
            }
          }
          final rows = <SoundEventsCompanion>[];
          for (final (:event, :file) in clips) {
            final name = 'restored-$key-${event.id}.m4a';
            await File(file).rename('$folder/$name');
            rows.add(
              _toRow(
                event.copyWith(
                  clip: () => name,
                  clipDeleted: false,
                  backedUp: true,
                ),
              ),
            );
          }
          await _db.batch((batch) => batch.insertAll(_db.soundEvents, rows));
          return true;
        });
        if (!kept) {
          for (final (:file, event: _) in clips) {
            await _deleteFile(file);
          }
        }
        return kept;
      });

  @override
  Future<Result<void>> forgetBackups() => guard(
    () => _db.transaction(() async {
      await (_db.delete(_db.soundEvents)..where((e) => e.nightDeleted)).go();
      // A deleted clip whose file is gone has nothing left to remove.
      await (_db.update(
        _db.soundEvents,
      )..where((e) => e.clip.isNull() & e.clipDeleted & e.backedUp)).write(
        const SoundEventsCompanion(
          clipDeleted: Value(false),
          backedUp: Value(false),
        ),
      );
      await (_db.update(_db.soundEvents)..where((e) => e.backedUp)).write(
        const SoundEventsCompanion(backedUp: Value(false)),
      );
    }),
  );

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
        model: Value(e.model),
        label: Value(e.label),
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
    model: row.model,
    label: row.label,
    clip: row.clip,
    clipDeleted: row.clipDeleted,
    backedUp: row.backedUp,
  );
}
