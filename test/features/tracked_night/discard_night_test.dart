import 'dart:async';
import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_night_capture/forge_night_capture.dart';
import 'package:good_night/core/database/app_database.dart';
import 'package:good_night/features/alarm/domain/alarm_repository.dart';
import 'package:good_night/features/capture/data/device_night_capture_repository.dart';
import 'package:good_night/features/capture/domain/sound_model_repository.dart';
import 'package:good_night/features/tracked_night/domain/tracked_night_usecases.dart';
import 'package:mocktail/mocktail.dart';

import '../soundscape/fakes.dart';

class _MockNightCapture extends Mock implements NightCapture {}

class _MockSoundModels extends Mock implements SoundModelRepository {}

class _MockAlarm extends Mock implements AlarmRepository {}

/// [DiscardNight] over the device's night folder, across two runs of the
/// app.
void main() {
  late Directory folder;
  late AppDatabase db;
  late _MockSoundModels soundModels;

  /// The repository of one run of the app, over its own plugin.
  DeviceNightCaptureRepository run(NightCapture plugin) {
    when(() => plugin.useBuiltInSoundModel()).thenAnswer((_) async {});
    return DeviceNightCaptureRepository(
      plugin,
      db,
      soundModels,
      folder: () async => folder.path,
      notification: () => const CaptureNotification(
        channelName: 'Night',
        title: 'T',
        androidIcon: 'i',
      ),
      share: (_) async {},
      android: false,
    );
  }

  List<String> files() =>
      folder.listSync().map((e) => e.uri.pathSegments.last).toList()..sort();

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    folder = await Directory.systemTemp.createTemp('discard_night_test');
    soundModels = _MockSoundModels();
    when(() => soundModels.kept()).thenAnswer((_) async => const Ok(null));
  });

  tearDown(() async {
    await db.close();
    await folder.delete(recursive: true);
  });

  test('a night discarded as the app ends is deleted at the next launch, '
      'not recovered', () async {
    final path = '${folder.path}/night-20261205-230000.jsonl';
    for (final name in [
      'night-20261205-230000.jsonl',
      'night-20261205-230000-s0001.m4a',
    ]) {
      await File('${folder.path}/$name').writeAsString('x');
    }
    final alarm = _MockAlarm();
    when(() => alarm.cancel()).thenAnswer((_) async => const Ok(null));

    // Capture stops, and the app is ended while the night's sounds are
    // still classified: the stop never completes.
    final plugin = _MockNightCapture();
    final stopping = Completer<void>();
    when(() => plugin.status())
        .thenAnswer((_) async => CaptureStatus(running: true, logPath: path));
    when(() => plugin.stop()).thenAnswer((_) {
      stopping.complete();
      return Completer<void>().future;
    });
    unawaited(DiscardNight(run(plugin), alarm, FakePlayer())());
    await stopping.future;

    // The next launch, whose plugin ends every log left open.
    final relaunched = _MockNightCapture();
    when(() => relaunched.status())
        .thenAnswer((_) async => const CaptureStatus(running: false));
    when(() => relaunched.recover(any())).thenAnswer(
      (_) async => [
        for (final name in files())
          if (name.endsWith('.jsonl')) '${folder.path}/$name',
      ],
    );
    expect((await run(relaunched).recover()).valueOrNull, isEmpty);
    expect(files(), isEmpty);
  });
}
