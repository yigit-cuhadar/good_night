import 'dart:async';

import 'package:firebase_core/firebase_core.dart';
// firebase_core's own stand-in for its platform side.
// ignore: depend_on_referenced_packages
import 'package:firebase_core_platform_interface/test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_auth/forge_auth.dart';
import 'package:get_it/get_it.dart';
import 'package:good_night/features/sounds/domain/sound_repositories.dart';
import 'package:good_night/features/sounds/sounds_module.dart';
import 'package:good_night/features/training/domain/training_repositories.dart';
import 'package:good_night/features/training/training_module.dart';
import 'package:mocktail/mocktail.dart';

class _MockWatchUser extends Mock implements WatchAuthUser {}

class _Core extends MockFirebaseApp {
  @override
  Future<List<CoreInitializeResponse>> initializeCore() async => [];

  @override
  Future<CoreInitializeResponse> initializeApp(
    String appName,
    CoreFirebaseOptions options,
  ) async => CoreInitializeResponse(
    name: appName,
    options: options,
    pluginConstants: {},
  );
}

void main() {
  test('the clip backup and the training store are made before BackupModule '
      'registers: TrackedNightModule makes them as it does', () async {
    TestWidgetsFlutterBinding.ensureInitialized();
    TestFirebaseCoreHostApi.setUp(_Core());
    await Firebase.initializeApp(
      options: const FirebaseOptions(
        apiKey: 'key',
        appId: 'app',
        messagingSenderId: 'sender',
        projectId: 'project',
        storageBucket: 'project',
      ),
    );
    final user = _MockWatchUser();
    // Nobody yet, so nothing registered starts by itself.
    final users = StreamController<AuthUser?>.broadcast();
    when(user.call).thenAnswer((_) => users.stream);
    final sl = GetIt.asNewInstance()..registerSingleton<WatchAuthUser>(user);
    const SoundsModule().register(sl);
    const TrainingModule().register(sl);

    expect(sl<ClipBackupRepository>(), isNotNull);
    expect(sl<TrainingStoreRepository>(), isNotNull);
  });
}
