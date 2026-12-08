import 'dart:async';

import 'package:forge_auth/forge_auth.dart';
import 'package:forge_core/forge_core.dart';

import '../domain/backup_usecases.dart';

/// Keeps the cloud backup in step for the app's lifetime: a full run
/// ([SyncBackup] with a pull) for each user that signs in, the guest at
/// launch included; a run that only sends, [settle] after the device's
/// nights or synced settings change.
class BackupFollower {
  BackupFollower(
    this._watchUser,
    this._watchChanges,
    this._sync, {
    this.settle = const Duration(seconds: 2),
  });

  final WatchAuthUser _watchUser;
  final WatchBackupChanges _watchChanges;
  final SyncBackup _sync;
  final Duration settle;
  StreamSubscription<String?>? _user;
  StreamSubscription<void>? _changes;
  Timer? _settling;
  String? _uid;

  void start() {
    _user ??= _watchUser()
        .map((user) => user?.id)
        .distinct()
        .listen(_userChanged);
    _changes ??= _watchChanges().listen((_) {
      _settling?.cancel();
      _settling = Timer(settle, () => _run(pull: false));
    });
  }

  void _userChanged(String? uid) {
    _uid = uid;
    _run(pull: true);
  }

  Future<void> _run({required bool pull}) async {
    final uid = _uid;
    if (uid == null) return;
    final result = await _sync((uid: uid, pull: pull));
    if (result.failureOrNull case final failure?) {
      Log.e('backup', 'backup not in step: ${failure.message}');
    }
  }

  Future<void> stop() async {
    _settling?.cancel();
    await _user?.cancel();
    await _changes?.cancel();
    _user = null;
    _changes = null;
  }
}
