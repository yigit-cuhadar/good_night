import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/features/analytics/domain/analytics.dart';
import 'package:good_night/features/capture/domain/capture_entities.dart';
import 'package:good_night/features/night/domain/night.dart';
import 'package:good_night/features/onboarding/domain/onboarding.dart';

import '../night/night_fixtures.dart';
import 'recording_telemetry.dart';

/// A night of [source] waking on 6 December, eight hours long, with
/// stages.
Night _night(
  NightSource source, {
  bool lowSignal = false,
  bool interrupted = false,
  int? latency = 14,
}) {
  final base = manualNight(DateTime.utc(2026, 12, 6));
  return Night(
    day: base.day,
    start: base.start,
    startOffset: base.startOffset,
    end: base.end,
    endOffset: base.endOffset,
    source: source,
    minutesAsleep: 440,
    latencyMinutes: latency,
    awakeMinutes: 40,
    lightMinutes: 250,
    deepMinutes: 90,
    remMinutes: 100,
    lowSignal: lowSignal,
    interrupted: interrupted,
    score: base.score,
    scoreVersion: base.scoreVersion,
    updatedAt: base.updatedAt,
  );
}

void main() {
  late RecordingTelemetry telemetry;
  late Analytics analytics;

  setUp(() {
    telemetry = RecordingTelemetry();
    analytics = Analytics(telemetry);
  });

  group('night_kept: only what the phone measured', () {
    const heard = (sounds: 6, snores: 2);

    test('a phone night sends the figures its report shows', () async {
      await analytics.nightKept(_night(NightSource.phone), heard: heard);
      expect(telemetry.of('night_kept'), [
        {
          'source': 'phone',
          'score': 100,
          'sleep_min': 440,
          'onset_min': 14,
          'awake_min': 40,
          // 90 of 480 staged minutes.
          'deep_pct': 19,
          'sounds': 6,
          'snores': 2,
        },
      ]);
    });

    test('never a value of a Health, merged or manual night, whatever it '
        'holds', () async {
      for (final source in [
        NightSource.health,
        NightSource.merged,
        NightSource.manual,
      ]) {
        await analytics.nightKept(_night(source), heard: heard);
      }
      expect(telemetry.of('night_kept'), [
        {'source': 'health'},
        {'source': 'merged'},
        {'source': 'manual'},
      ]);
    });

    test('a figure the night lacks is left out', () async {
      await analytics.nightKept(
        _night(NightSource.phone, lowSignal: true, interrupted: true),
      );
      await analytics.nightKept(_night(NightSource.phone, latency: null));
      expect(telemetry.of('night_kept'), [
        {'source': 'phone'},
        {
          'source': 'phone',
          'score': 100,
          'sleep_min': 440,
          'awake_min': 40,
          'deep_pct': 19,
        },
      ]);
    });
  });

  test('Watch counts as Your sleep so far, and leaves no gap', () async {
    await analytics.onboardingStep(OnboardingStep.sleepSoFar);
    await analytics.onboardingStep(OnboardingStep.watch);
    await analytics.onboardingStep(OnboardingStep.tourNight);
    await analytics.onboardingStep(OnboardingStep.signIn);
    expect(telemetry.of('onboarding_step'), [
      {'step': 'sleep_so_far', 'index': 7},
      {'step': 'sleep_so_far', 'index': 7},
      {'step': 'tour_night', 'index': 8},
      {'step': 'sign_in', 'index': OnboardingStep.values.length - 2},
    ]);
  });

  test('the trial step logs as the step after sign-in', () async {
    await analytics.onboardingStep(OnboardingStep.signIn);
    await analytics.onboardingTrialStep();
    expect(telemetry.of('onboarding_step'), [
      {'step': 'sign_in', 'index': OnboardingStep.values.length - 2},
      {'step': 'trial', 'index': OnboardingStep.values.length - 1},
    ]);
  });

  test('codes, never free text: onboarding steps in snake_case with their '
      'place, flags as strings', () async {
    await analytics.onboardingStep(OnboardingStep.sleepSoFar);
    await analytics.nightStart(alarm: true, smartWake: false);
    await analytics.nightStartFail(
      const CaptureFailure(CaptureFailureReason.microphoneDenied),
    );
    await analytics.soundPlay(
      theme: 'storm',
      custom: false,
      where: SoundPlace.sleepMode,
      timer: null,
    );
    expect(
      [
        for (final (name, parameters) in telemetry.events) [name, parameters],
      ],
      [
        [
          'onboarding_step',
          {'step': 'sleep_so_far', 'index': 7},
        ],
        [
          'night_start',
          {'alarm': 'true', 'smart_wake': 'false'},
        ],
        [
          'night_start_fail',
          {'reason': 'microphone_denied'},
        ],
        [
          'sound_play',
          {
            'theme': 'storm',
            'custom': 'false',
            'where': 'sleep_mode',
            'timer': 'all_night',
          },
        ],
      ],
    );
  });

  test('user properties', () async {
    await analytics.premium(PremiumTier.lapsed);
    await analytics.phoneMeasure(on: false);
    await analytics.reminder(on: true);
    await analytics.appLanguage('zh-Hans');
    expect(telemetry.properties, {
      'premium': 'lapsed',
      'phone_measure': 'off',
      'reminder': 'on',
      'app_language': 'zh-Hans',
    });
  });
}
