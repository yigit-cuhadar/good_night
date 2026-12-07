import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/design/design.dart';
import '../../../../core/widgets/widgets.dart';
import '../onboarding_cubit.dart';

/// A step's place until its own slice builds it: the title and the button
/// that moves on.
class StubStep extends StatelessWidget {
  const StubStep({super.key, required this.title, this.action = 'Continue'});

  final String title;
  final String action;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: GnSpace.gutter),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: GnSpace.md),
        Text(title, style: GnType.heading.copyWith(color: context.gn.ink)),
        const Spacer(),
        GnButton(
          label: action,
          fullWidth: true,
          onPressed: () => context.read<OnboardingCubit>().next(),
        ),
        const SizedBox(height: GnSpace.md),
      ],
    ),
  );
}
