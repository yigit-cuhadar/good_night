import 'dart:math' as math;

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/design/design.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../soundscape/presentation/sound_mix_cubit.dart';
import '../../../soundscape/presentation/sound_mix_widgets.dart';
import '../../domain/onboarding_moments.dart';
import '../onboarding_cubit.dart';

/// First mix (Studio › Onboarding · First mix): the Sounds tab's mixer on
/// the stars, opening on what the music bed has been playing, Night
/// garden. A change is heard at once through the bed, plays on for the
/// rest of onboarding and is saved as the first mix. The orbs play their
/// own haptics (H5 C); a theme picked from the chips ticks (H6 B).
class FirstMixStep extends StatelessWidget {
  const FirstMixStep({super.key});

  /// Where the orbs may begin: under the theme chips, with a gap.
  static const _chipsClear = 36.0;

  /// The orbs' canvas reaches above the step by its empty headroom, so
  /// the ring sits high, yet its highest orb floats clear of the chips at
  /// whatever scale the canvas fits the step.
  static double _orbsTop(BoxConstraints box) {
    const size = SoundOrbsGeometry.size;
    final headroom = SoundOrbsGeometry.headroom;
    final scale = [
      1.0,
      box.maxWidth / size.width,
      (box.maxHeight - _chipsClear) / (size.height - headroom),
    ].reduce(math.min);
    return _chipsClear - headroom * scale;
  }

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => sl<SoundMixCubit>(param1: true)..load(),
    child: Builder(
      builder: (context) {
        final c = context.gn;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: LayoutBuilder(
                builder: (context, box) => Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Positioned(
                      left: 0,
                      right: 0,
                      top: _orbsTop(box),
                      bottom: 0,
                      child: const MixOrbs(),
                    ),
                    Positioned(
                      left: 0,
                      right: 0,
                      top: 0,
                      child: BlocListener<SoundMixCubit, SoundMixState>(
                        listenWhen: (previous, current) =>
                            previous.mix != null &&
                            current.mix != null &&
                            previous.mix!.theme != current.mix!.theme,
                        listener: (context, _) => context
                            .read<OnboardingMoments>()
                            .play(OnboardingMoment.selectionTick),
                        child: const ThemeChips(onScene: true),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: GnSpace.gutter),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: GnSpace.sm,
                children: [
                  Text(
                    "This is what's been playing.",
                    style: GnType.heading.copyWith(
                      color: c.ink,
                      fontSize: 24,
                      height: 30 / 24,
                    ),
                  ),
                  Text(
                    "Make it yours: drag a sound in or out, pinch it to set "
                    "its volume. You hear it at once, and it's saved as your "
                    'first mix.',
                    style: GnType.body.copyWith(color: c.inkMuted),
                  ),
                ],
              ),
            ),
            BottomActions(
              children: [
                GnButton(
                  label: 'Continue',
                  fullWidth: true,
                  onPressed: () => context.read<OnboardingCubit>().next(),
                ),
              ],
            ),
          ],
        );
      },
    ),
  );
}
