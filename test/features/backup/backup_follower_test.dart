import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_auth/forge_auth.dart';
import 'package:forge_core/forge_core.dart';
import 'package:good_night/features/backup/domain/backup_usecases.dart';
import 'package:good_night/features/backup/presentation/backup_follower.dart';
import 'package:mocktail/mocktail.dart';

class _MockWatchUser extends Mock implements WatchAuthUser {}

class _MockWatchChanges extends Mock implements WatchBackupChanges {}

class _MockSync extends Mock implements SyncBackup {}

void main() {
  late StreamController<AuthUser?> users;
  late StreamController<void> changes;
  late _MockSync sync;
  late BackupFollower follower;

  setUpAll(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    registerFallbackValue((uid: '', pull: false));
  });

  setUp(() {
    users = StreamController<AuthUser?>();
    changes = StreamController<void>();
    sync = _MockSync();
    final watchUser = _MockWatchUser();
    final watchChanges = _MockWatchChanges();
    when(watchUser.call).thenAnswer((_) => users.stream);
    when(watchChanges.call).thenAnswer((_) => changes.stream);
    when(() => sync(any())).thenAnswer((_) async => const Ok(null));
    follower = BackupFollower(
      watchUser,
      watchChanges,
      sync,
      settle: const Duration(milliseconds: 20),
    );
  });

  tearDown(() => follower.stop());

  /// The app leaves the screen and comes back.
  Future<void> comeBack() async {
    for (final state in [
      AppLifecycleState.inactive,
      AppLifecycleState.resumed,
    ]) {
      WidgetsBinding.instance.handleAppLifecycleStateChanged(state);
    }
    await pumpEventQueue();
  }

  test('a run that failed, as offline, is tried again at the return to the '
      'app; one that did not is not', () async {
    follower.start();
    await comeBack();
    verifyNever(() => sync(any()));

    when(() => sync(any()))
        .thenAnswer((_) async => const Err(NetworkFailure()));
    users.add(const AuthUser(id: 'a1'));
    await pumpEventQueue();
    await comeBack();
    verify(() => sync((uid: 'a1', pull: true))).called(2);

    when(() => sync(any())).thenAnswer((_) async => const Ok(null));
    await comeBack();
    await comeBack();
    verify(() => sync((uid: 'a1', pull: true))).called(1);
  });

  test('each user that signs in gets a run that pulls', () async {
    follower.start();
    users
      ..add(null)
      ..add(const AuthUser(id: 'g1', isAnonymous: true))
      ..add(const AuthUser(id: 'g1', isAnonymous: true, email: 'x'))
      ..add(const AuthUser(id: 'a1'));
    await pumpEventQueue();
    verifyInOrder([
      () => sync((uid: 'g1', pull: true)),
      () => sync((uid: 'a1', pull: true)),
    ]);
    verifyNoMoreInteractions(sync);
  });

  test('changes on the device send once they settle', () async {
    follower.start();
    changes.add(null);
    await pumpEventQueue();
    await Future<void>.delayed(const Duration(milliseconds: 40));
    // Nobody yet: nothing to send.
    verifyNever(() => sync(any()));

    users.add(const AuthUser(id: 'g1', isAnonymous: true));
    await pumpEventQueue();
    changes
      ..add(null)
      ..add(null);
    await pumpEventQueue();
    await Future<void>.delayed(const Duration(milliseconds: 40));
    verifyInOrder([
      () => sync((uid: 'g1', pull: true)),
      () => sync((uid: 'g1', pull: false)),
    ]);
    verifyNoMoreInteractions(sync);
  });
}
