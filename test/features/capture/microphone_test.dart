import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:good_night/features/analytics/domain/analytics.dart';
import 'package:good_night/features/capture/domain/capture_usecases.dart';
import 'package:good_night/features/capture/domain/night_capture_repository.dart';
import 'package:good_night/features/capture/presentation/microphone_cubit.dart';
import 'package:mocktail/mocktail.dart';

import '../analytics/recording_telemetry.dart';
import '../sun/sun_fakes.dart';

class _MockCapture extends Mock implements NightCaptureRepository {}

void main() {
  late _MockCapture capture;
  late MockOpenAppSettings settings;
  late RecordingTelemetry telemetry;

  setUp(() {
    telemetry = RecordingTelemetry();
    capture = _MockCapture();
    settings = MockOpenAppSettings();
    when(() => settings()).thenAnswer((_) async => const Ok(null));
  });

  void micIs({required bool asked, required bool granted}) {
    when(() => capture.microphoneAsked()).thenAnswer((_) async => Ok(asked));
    when(() => capture.microphoneGranted())
        .thenAnswer((_) async => Ok(granted));
  }

  group('MicrophoneRefused', () {
    test('only when asked and not granted', () async {
      final refused = MicrophoneRefused(capture);
      micIs(asked: false, granted: false);
      expect((await refused()).valueOrNull, isFalse);
      micIs(asked: true, granted: true);
      expect((await refused()).valueOrNull, isFalse);
      micIs(asked: true, granted: false);
      expect((await refused()).valueOrNull, isTrue);
    });
  });

  group('MicrophoneBlocked', () {
    void askable(bool askable) =>
        when(() => capture.microphoneAskable())
            .thenAnswer((_) async => Ok(askable));

    test('only when not granted and the system no longer prompts', () async {
      final blocked = MicrophoneBlocked(capture);
      micIs(asked: true, granted: false);
      askable(true);
      expect((await blocked()).valueOrNull, isFalse);
      askable(false);
      expect((await blocked()).valueOrNull, isTrue);
      micIs(asked: true, granted: true);
      expect((await blocked()).valueOrNull, isFalse);
    });
  });

  group('AllowMicrophone', () {
    void askable(bool askable) =>
        when(() => capture.microphoneAskable())
            .thenAnswer((_) async => Ok(askable));

    setUp(() => micIs(asked: true, granted: false));

    AllowMicrophone allow() =>
        AllowMicrophone(capture, settings, Analytics(telemetry));

    test('while the system prompts: the prompt, never the settings, and '
        'its answer logged where it was asked', () async {
      askable(true);
      when(() => capture.requestMicrophone())
          .thenAnswer((_) async => const Ok(false));
      expect((await allow()(PermissionWhere.tonight)).valueOrNull, isFalse);
      verify(() => capture.requestMicrophone()).called(1);
      verifyNever(() => settings());
      expect(telemetry.of('permission_result'), [
        {'permission': 'microphone', 'result': 'refused', 'where': 'tonight'},
      ]);
    });

    test(
      'once it no longer prompts: the system settings, nothing logged',
      () async {
        askable(false);
        expect((await allow()(PermissionWhere.settings)).valueOrNull, isFalse);
        verify(() => settings()).called(1);
        verifyNever(() => capture.requestMicrophone());
        expect(telemetry.events, isEmpty);
      },
    );

    test('already granted: nothing', () async {
      micIs(asked: true, granted: true);
      expect((await allow()(PermissionWhere.settings)).valueOrNull, isTrue);
      expect(telemetry.events, isEmpty);
      verifyNever(() => capture.requestMicrophone());
      verifyNever(() => settings());
    });
  });

  group('MicrophoneCubit', () {
    MicrophoneCubit build() => MicrophoneCubit(
      MicrophoneRefused(capture),
      AllowMicrophone(capture, settings, Analytics(telemetry)),
    );

    blocTest<MicrophoneCubit, bool>(
      'shows the banner while refused and hides it once allowed',
      setUp: () {
        micIs(asked: true, granted: false);
        when(() => capture.microphoneAskable())
            .thenAnswer((_) async => const Ok(true));
      },
      build: build,
      act: (cubit) async {
        await cubit.check();
        when(() => capture.requestMicrophone()).thenAnswer((_) async {
          micIs(asked: true, granted: true);
          return const Ok(true);
        });
        await cubit.allow();
      },
      expect: () => [true, false],
    );

    blocTest<MicrophoneCubit, bool>(
      'an unreadable state shows no banner',
      setUp: () =>
          when(() => capture.microphoneAsked())
              .thenAnswer((_) async => const Err(UnknownFailure('x'))),
      build: build,
      act: (cubit) => cubit.check(),
      expect: () => [false],
    );
  });
}
