import 'package:forge_account/forge_account.dart';
import 'package:forge_core/forge_core.dart';

import '../../backup/domain/backup_usecases.dart';

/// What this device sends of a user: the cloud backup of the nights,
/// settings and clips, held while the account is deleted and once a run
/// under way ends. The device's own nights stay; the next user's backup
/// takes them.
class DeviceAccountData implements LocalAccountData {
  const DeviceAccountData(this._hold, this._sync);

  final BackupHold _hold;
  final SyncBackup _sync;

  @override
  Future<void> holdWrites(String uid) async {
    _hold.hold(uid);
    await _sync.idle;
  }

  @override
  Future<void> releaseWrites(String uid) async => _hold.release(uid);

  @override
  Future<Result<void>> clear(String uid) async => const Ok(null);
}
