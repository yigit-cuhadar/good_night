import 'package:material_ui/material_ui.dart';

import '../../../core/design/design.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/mascot/puff.dart';
import '../../../core/widgets/widgets.dart';

/// Where deleting the account ends (GoodNight Studio › Delete account,
/// AD4 A); [onStartAgain] leaves it for Welcome.
class AccountDeletedPage extends StatelessWidget {
  const AccountDeletedPage({super.key, required this.onStartAgain});

  final VoidCallback onStartAgain;

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(GnSpace.lg),
          child: GnStatusView.empty(
            art: const Puff(state: PuffState.idle, size: 120),
            title: context.l10n.accountDeletedTitle,
            message: context.l10n.accountDeletedMessage,
            actionLabel: context.l10n.accountDeletedStartAgain,
            onAction: onStartAgain,
          ),
        ),
      ),
    ),
  );
}
