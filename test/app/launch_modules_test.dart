import 'dart:async';
import 'dart:io';

import 'package:firebase_core/firebase_core.dart';
// firebase_core's own stand-in for its platform side.
// ignore: depend_on_referenced_packages
import 'package:firebase_core_platform_interface/test.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_auth/forge_auth.dart';
import 'package:forge_core/forge_core.dart';
import 'package:good_night/app/bootstrap.dart';
import 'package:good_night/features/backup/domain/backup_usecases.dart';
import 'package:good_night/features/sounds/domain/sound_repositories.dart';
import 'package:good_night/features/training/domain/training_repositories.dart';
import 'package:mocktail/mocktail.dart';
// ignore: depend_on_referenced_packages
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
// ignore: depend_on_referenced_packages
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

import '../features/analytics/recording_telemetry.dart';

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

class _MockAuth extends Mock implements AuthRepository {}

void main() {
  const user = AuthUser(id: 'a1', email: 'a@b.c');
  late Directory folder;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    folder = Directory.systemTemp.createTempSync('launch');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('plugins.flutter.io/path_provider'),
          (_) async => folder.path,
        );
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.withData({'forge_auth.installed': true});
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
  });

  tearDownAll(() => folder.deleteSync(recursive: true));

  test('the modules register in their order with a user signed in already: '
      'what each starts finds all it needs, and what sends for the user '
      'beside the backup stops with it', () async {
    final auth = _MockAuth();
    when(() => auth.currentUser).thenReturn(user);
    when(auth.watchUser)
        .thenAnswer((_) => Stream.multi((users) => users.add(user)));
    // The plugins have no other side here, so what a module starts may fail
    // later on: then only a class asked for that is not registered counts.
    final missing = <Object>[];
    void note(Object error, StackTrace _) {
      if ('$error'.contains('is not registered inside GetIt')) {
        missing.add(error);
      }
    }

    await runZonedGuarded(() async {
      sl
        ..registerSingleton<AppEnv>(AppEnv.dev)
        ..registerSingleton<Telemetry>(RecordingTelemetry());
      // At once, as the app does: nothing runs between two modules.
      for (final module in appModules) {
        try {
          module.register(sl);
        } on Object catch (error) {
          missing.add('${module.runtimeType}: $error');
        }
        if (module is AuthModule) {
          sl
            ..allowReassignment = true
            ..registerSingleton<AuthRepository>(auth)
            ..allowReassignment = false;
        }
      }
      await Future<void>.delayed(const Duration(seconds: 1));
    }, note);
    expect(missing, isEmpty);

    final clips = sl<ClipBackupRepository>();
    final training = sl<TrainingStoreRepository>();
    expect((clips.user, training.signedIn), (user.id, true));
    sl<BackupHold>().hold(user.id);
    expect((clips.user, training.signedIn), (null, false));
  });
}
