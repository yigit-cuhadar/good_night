import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/router.dart';
import '../../../core/design/design.dart';
import '../../../core/widgets/widgets.dart';

/// Where the paywall comes after onboarding (feature 15); until then it
/// goes home.
class PaywallPlaceholderPage extends StatelessWidget {
  const PaywallPlaceholderPage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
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
              onPressed: () => context.go(Routes.home),
            ),
          ],
        ),
      ),
    ),
  );
}
