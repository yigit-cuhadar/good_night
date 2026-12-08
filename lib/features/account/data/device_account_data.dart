import 'dart:io';

import 'package:forge_account/forge_account.dart';
import 'package:forge_core/forge_core.dart';

import '../../../core/database/app_database.dart';
import '../../backup/domain/backup_usecases.dart';
import '../../capture/data/device_night_capture_repository.dart';
import '../../sun/data/device_sun_repository.dart';
import 'drift_account_deleted_repository.dart';

/// What this device keeps and sends of a user. The cloud backup is held
/// while the account is deleted, once a run under way ends; once the
/// server deleted it, the phone is cleared too (Studio › AD4 A): every
/// table and the [_folders]: the night logs and clips, and what waited
/// for the training store, which the server deleted with the account. Account deleted shows
/// until the user starts again ([DriftAccountDeletedRepository]); with the
/// onboarding row gone, that is at Welcome.
class DeviceAccountData implements LocalAccountData {
  const DeviceAccountData(this._hold, this._sync, this._db, this._folders);

  /// Rows that mirror what the system remembers of its permission prompts,
  /// not the user's data: they stay, as the prompts will not show again.
  static const kept = {
    DeviceNightCaptureRepository.askedKey,
    DeviceSunRepository.refusedKey,
  };

  final BackupHold _hold;
  final SyncBackup _sync;
  final AppDatabase _db;
  final List<Future<String> Function()> _folders;

  @override
  Future<void> holdWrites(String uid) async {
    _hold.hold(uid);
    await _sync.idle;
  }

  @override
  Future<void> releaseWrites(String uid) async => _hold.release(uid);

  /// The hold on [uid] stays: nothing of the deleted user goes out again.
  @override
  Future<Result<void>> clear(String uid) => guard(() async {
    await _db.transaction(() async {
      for (final table in _db.allTables) {
        if (table == _db.settings) {
          await (_db.delete(
            _db.settings,
          )..where((s) => s.key.isNotIn(kept))).go();
        } else {
          await _db.delete(table).go();
        }
      }
      await _db
          .into(_db.settings)
          .insertOnConflictUpdate(
            SettingsCompanion.insert(
              key: DriftAccountDeletedRepository.key,
              value: 'true',
            ),
          );
    });
    for (final path in _folders) {
      final folder = Directory(await path());
      if (await folder.exists()) await folder.delete(recursive: true);
    }
  });
}
