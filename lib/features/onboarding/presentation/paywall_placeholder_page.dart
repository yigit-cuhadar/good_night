import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/design/design.dart';
import '../../../core/widgets/widgets.dart';
import 'paywall_placeholder_cubit.dart';

/// Where the paywall comes after sign-in (feature 15). Until then Continue
/// finishes onboarding and the router goes home.
class PaywallPlaceholderPage extends StatelessWidget {
  const PaywallPlaceholderPage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => sl<PaywallPlaceholderCubit>(),
    child: BlocConsumer<PaywallPlaceholderCubit, PaywallPlaceholderState>(
      listenWhen: (before, now) =>
          now.failure != null && before.failure != now.failure,
      listener: (context, _) =>
          showGnSnackbar(context, 'Could not finish. Try again.', error: true),
      builder: (context, state) => Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(GnSpace.gutter),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Paywall',
                  style: GnType.heading.copyWith(color: context.gn.ink),
                ),
                const Spacer(),
                GnButton(
                  label: 'Continue',
                  fullWidth: true,
                  busy: state.busy,
                  onPressed: context.read<PaywallPlaceholderCubit>().finish,
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}
