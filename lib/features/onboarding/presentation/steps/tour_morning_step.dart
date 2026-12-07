import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/design/design.dart';
import '../../../../core/scene/tour_vignette.dart';
import '../../../../core/widgets/widgets.dart';
import '../onboarding_cubit.dart';

/// The tour's last beat, the morning report (O15 A): a night's replay
/// looping in a small phone, its line, and Continue. Scrolls when the
/// screen is too short.
class TourMorningStep extends StatelessWidget {
  const TourMorningStep({super.key});

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(
            GnSpace.gutter,
            0,
            GnSpace.gutter,
            GnSpace.md,
          ),
          sliver: SliverFillRemaining(
            hasScrollBody: false,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Center(child: TourVignette()),
                const SizedBox(height: GnSpace.md),
                Text(
                  'Every morning, a quick replay',
                  textAlign: TextAlign.center,
                  style: GnType.heading.copyWith(color: gn.ink),
                ),
                const SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: GnSpace.sm),
                  child: Text(
                    'Your night plays back in a few seconds, then the report '
                    'settles. Tap to skip it.',
                    textAlign: TextAlign.center,
                    style: GnType.body.copyWith(color: gn.inkMuted),
                  ),
                ),
                const Spacer(),
                const SizedBox(height: 12),
                GnButton(
                  label: 'Continue',
                  fullWidth: true,
                  onPressed: () => context.read<OnboardingCubit>().next(),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
