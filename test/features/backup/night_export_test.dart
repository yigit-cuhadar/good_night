import 'dart:convert';
import 'dart:io';

import 'package:archive/archive.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_health/domain.dart' show SleepVitals;
import 'package:good_night/features/analytics/domain/analytics.dart';
import 'package:good_night/core/database/app_database.dart';
import 'package:good_night/features/backup/data/zip_night_export_repository.dart';
import 'package:good_night/features/backup/domain/backup_repositories.dart';
import 'package:good_night/features/backup/domain/backup_usecases.dart';
import 'package:good_night/features/backup/presentation/night_data_cubit.dart';
import 'package:good_night/features/night/data/drift_night_repository.dart';
import 'package:mocktail/mocktail.dart';

import '../night/night_fixtures.dart';
import 'backup_fixtures.dart';

import '../analytics/recording_telemetry.dart';

class _MockExport extends Mock implements NightExportRepository {}

class _MockExportNights extends Mock implements ExportNights {}

class _MockDeleteAllNights extends Mock implements DeleteAllNights {}

final telemetry = RecordingTelemetry();

void main() {
  final monday = DateTime.utc(2026, 12, 7);
  final tuesday = DateTime.utc(2026, 12, 8);
  const vitals = SleepVitals(lowestHeartRate: 51, averageHeartRate: 58);

  setUpAll(() {
    registerFallbackValue(<ExportedNight>[]);
    registerFallbackValue(const NoParams());
  });

  test('ExportNights shares the live nights with their vitals, oldest '
      'first', () async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final nights = DriftNightRepository(db);
    await nights.upsert(tuesday, (_, _) => fullNight(tuesday), vitals: vitals);
    await nights.save(manualNight(monday));
    await nights.save(manualNight(DateTime.utc(2026, 12, 6)));
    await nights.delete(DateTime.utc(2026, 12, 6));
    final export = _MockExport();
    when(() => export.share(any())).thenAnswer((_) async => const Ok(null));

    expect((await ExportNights(nights, export)()).isOk, isTrue);
    final shared =
        verify(() => export.share(captureAny())).captured.single
            as List<ExportedNight>;
    expect([for (final n in shared) n.night.day], [monday, tuesday]);
    expect([for (final n in shared) n.vitals], [null, vitals]);
  });

  test('the zip holds one CSV row per night on its own clock and the full '
      'summaries as JSON, and is shared', () async {
    final folder = Directory.systemTemp.createTempSync('export');
    addTearDown(() => folder.deleteSync(recursive: true));
    String? sharedPath;
    final repository = ZipNightExportRepository(
      temporary: () async => folder.path,
      share: (path) async => sharedPath = path,
    );
    final full = fullNight(tuesday);

    final result = await repository.share([
      (night: manualNight(monday), vitals: null),
      (night: full, vitals: vitals),
    ]);

    expect(result.isOk, isTrue);
    expect(sharedPath, '${folder.path}/goodnight-export.zip');
    final zip = ZipDecoder().decodeBytes(File(sharedPath!).readAsBytesSync());
    String text(String name) => utf8.decode(zip.findFile(name)!.content);

    final rows = text('nights.csv').split('\r\n');
    expect(rows, hasLength(4));
    expect(rows.last, isEmpty);
    expect(rows[0], startsWith('day,bedtime,wake,source,asleep_minutes,score'));
    expect(
      rows[1],
      '2026-12-07,2026-12-06 23:00,2026-12-07 07:00,manual,480,100,'
      ',,,,,,,,,,,,,,',
    );
    expect(
      rows[2],
      '2026-12-08,2026-12-07 23:30,2026-12-08 07:30,merged,440,84,40,250,'
      '90,100,15,3,0.917,3,2,1,4,caffeineLate stress,Coffee after 4 pm.,'
      '51,58',
    );

    final json = jsonDecode(text('nights.json')) as Map<String, dynamic>;
    final nights = (json['nights'] as List).cast<Map<String, dynamic>>();
    expect(nights.map((n) => n['day']), ['2026-12-07', '2026-12-08']);
    expect(nights[0].containsKey('vitals'), isFalse);
    expect(nights[1]['vitals'], {
      'lowestHeartRate': 51,
      'averageHeartRate': 58,
    });
    expect(nights[1]['start'], full.start.toIso8601String());
    expect(nights[1]['score']['total'], 84);
    expect(nights[1]['civilDawn'], full.civilDawn!.toIso8601String());
    expect(nights[1]['civilDusk'], full.civilDusk!.toIso8601String());
    expect(nights[1]['sounds']['coughs'], 2);
    expect(nights[1]['timeline'], hasLength(2));
    expect(nights[1].containsKey('deleted'), isFalse);
  });

  test('a cell with a comma or quote is quoted', () {
    final night = manualNight(monday)
        .withCheckIn(mood: 3, note: 'Late, "loud" party', updatedAt: monday);
    expect(
      ZipNightExportRepository.csv([(night: night, vitals: null)]),
      contains(',"Late, ""loud"" party",'),
    );
  });

  group('NightDataCubit', () {
    late _MockExportNights export;
    late _MockDeleteAllNights deleteAll;

    setUp(() {
      export = _MockExportNights();
      deleteAll = _MockDeleteAllNights();
    });

    blocTest<NightDataCubit, NightDataState>(
      'counts each deletion of every night',
      setUp: () {
        when(() => deleteAll(any())).thenAnswer((_) async => const Ok(null));
      },
      build: () => NightDataCubit(export, deleteAll, Analytics(telemetry)),
      act: (cubit) => cubit.deleteAll(),
      expect: () => const [
        NightDataState(running: NightDataAction.deleteAll),
        NightDataState(deletions: 1),
      ],
    );

    blocTest<NightDataCubit, NightDataState>(
      'runs one action at a time and counts each failure',
      setUp: () {
        when(() => export(any())).thenAnswer((_) async => const Ok(null));
        when(() => deleteAll(any()))
            .thenAnswer((_) async => const Err(NetworkFailure()));
      },
      build: () => NightDataCubit(export, deleteAll, Analytics(telemetry)),
      act: (cubit) async {
        await Future.wait([cubit.export(), cubit.deleteAll()]);
        await cubit.deleteAll();
      },
      expect: () => const [
        NightDataState(running: NightDataAction.export),
        NightDataState(),
        NightDataState(running: NightDataAction.deleteAll),
        NightDataState(failed: NightDataAction.deleteAll, failures: 1),
      ],
      verify: (_) {
        verify(() => export(any())).called(1);
        verify(() => deleteAll(any())).called(1);
      },
    );
  });
}
