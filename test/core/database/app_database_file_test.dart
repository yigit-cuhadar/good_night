import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_device/forge_device.dart';
import 'package:good_night/core/database/app_database.dart';
import 'package:mocktail/mocktail.dart';

class MockBackupExclusion extends Mock implements BackupExclusion {}

void main() {
  late Directory directory;
  late MockBackupExclusion backup;

  setUp(() {
    directory = Directory.systemTemp.createTempSync('app_database_file');
    backup = MockBackupExclusion();
    when(() => backup.exclude(any())).thenAnswer((_) async => const Ok(null));
  });

  tearDown(() => directory.deleteSync(recursive: true));

  Future<String> open() =>
      AppDatabase.excludedFile(() async => directory, backup);

  test('creates a new file and excludes it from backup', () async {
    final path = await open();

    expect(path, '${directory.path}/good_night.sqlite');
    expect(File(path).existsSync(), isTrue);
    verify(() => backup.exclude(path)).called(1);
  });

  test('excludes it again on every open and keeps its content', () async {
    final path = await open();
    File(path).writeAsStringSync('nights');

    expect(await open(), path);
    expect(File(path).readAsStringSync(), 'nights');
    verify(() => backup.exclude(path)).called(2);
  });

  test('a failed exclusion still opens the database', () async {
    when(() => backup.exclude(any()))
        .thenAnswer((_) async => const Err(UnknownFailure('no flag')));

    expect(await open(), '${directory.path}/good_night.sqlite');
  });
}
