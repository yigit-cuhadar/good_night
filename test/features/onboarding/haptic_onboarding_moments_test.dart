import 'package:flutter_test/flutter_test.dart';
import 'package:forge_haptics/forge_haptics.dart';
import 'package:good_night/features/haptics/domain/haptic_moments.dart';
import 'package:good_night/features/haptics/domain/haptics_usecases.dart';
import 'package:good_night/features/haptics/presentation/haptics.dart';
import 'package:good_night/features/haptics/presentation/haptics_switch_follower.dart';
import 'package:good_night/features/onboarding/data/haptic_onboarding_moments.dart';
import 'package:good_night/features/onboarding/domain/onboarding_moments.dart';
import 'package:mocktail/mocktail.dart';

class _MockWatch extends Mock implements WatchHapticsOn {}

void main() {
  late FakeHapticPlayer player;
  late HapticOnboardingMoments moments;

  setUp(() {
    player = FakeHapticPlayer();
    moments = HapticOnboardingMoments(Haptics(player));
  });

  test('each moment plays its haptic (H2-H8)', () {
    expect(
      {
        for (final moment in OnboardingMoment.values)
          moment: HapticOnboardingMoments.hapticOf(moment),
      },
      {
        OnboardingMoment.phoneRing: const PhoneRing(),
        OnboardingMoment.soundLands: const SoundLands(),
        OnboardingMoment.hardRing: const HardRing(),
        OnboardingMoment.dawnCurtain: const DawnOpens(),
        OnboardingMoment.puffWakes: const PuffWakes(),
        OnboardingMoment.selectionTick: const SelectionTick(),
        OnboardingMoment.planRow: const PlanRow(),
        OnboardingMoment.summaryOpens: const SummaryOpens(),
        OnboardingMoment.askPanel: const AskSlidesUp(),
        OnboardingMoment.trialNight: const TrialNightLights(),
      },
    );
  });

  test('plays on the player as Haptics draws each moment', () async {
    moments
      ..play(OnboardingMoment.phoneRing)
      ..play(OnboardingMoment.selectionTick)
      ..play(OnboardingMoment.puffWakes)
      ..play(OnboardingMoment.planRow);
    await pumpEventQueue();
    expect(player.played, [
      HapticTap.light,
      HapticTap.selection,
      Haptics.wake,
      HapticTap.light,
    ]);
  });

  test('plays nothing with the Haptics switch off', () async {
    final watch = _MockWatch();
    when(() => watch()).thenAnswer((_) => Stream.value(false));
    final follower = HapticsSwitchFollower(watch, player);
    await follower.start();
    for (final moment in OnboardingMoment.values) {
      moments.play(moment);
    }
    await pumpEventQueue();
    expect(player.played, isEmpty);
    await follower.stop();
  });
}
