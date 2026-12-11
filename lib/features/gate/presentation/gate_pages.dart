import 'package:forge_app_gate/forge_app_gate.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/design/design.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/mascot/puff.dart';
import '../../../core/widgets/widgets.dart';

/// The gate's text that forge_app_gate shows itself: the maintenance line
/// when the server sends none. The app draws the rest.
AppGateStrings gateStrings(AppLocalizations l10n) =>
    AppGateStrings(maintenanceMessage: l10n.gateMaintenanceMessage);

/// In place of the app while its version is below the minimum (Studio ›
/// App gate · update required); a null [onUpdate] turns Update off.
class GateUpdateRequiredPage extends StatelessWidget {
  const GateUpdateRequiredPage({super.key, required this.onUpdate});

  final VoidCallback? onUpdate;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return _GatePage(
      child: GnStatusView.empty(
        art: const Puff(state: PuffState.idle, size: 120),
        title: l10n.gateUpdateRequiredTitle,
        message: l10n.gateUpdateRequiredMessage,
        actionLabel: l10n.gateUpdate,
        onAction: onUpdate,
      ),
    );
  }
}

/// In place of the app during maintenance, with the server's [message] or
/// the app's, and Try again, checking while [retrying] (Studio › App gate ·
/// maintenance).
class GateMaintenancePage extends StatelessWidget {
  const GateMaintenancePage({
    super.key,
    required this.message,
    required this.retrying,
    required this.onRetry,
  });

  final String message;
  final bool retrying;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return _GatePage(
      child: GnStatusView.error(
        art: const Puff(state: PuffState.concerned, size: 120),
        title: l10n.gateMaintenanceTitle,
        message: message,
        actionLabel: retrying ? l10n.gateChecking : l10n.gateTryAgain,
        onAction: onRetry,
        busy: retrying,
      ),
    );
  }
}

class _GatePage extends StatelessWidget {
  const _GatePage({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(GnSpace.gutter),
          child: child,
        ),
      ),
    ),
  );
}

/// The sheet offering a recommended version over the app (Studio › App
/// gate · update available); a null [onUpdate] turns Update off.
class GateUpdateSheet extends StatelessWidget {
  const GateUpdateSheet({
    super.key,
    required this.onUpdate,
    required this.onLater,
  });

  final VoidCallback? onUpdate;
  final VoidCallback onLater;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return GnBottomSheet(
      title: l10n.gateUpdateAvailableTitle,
      message: l10n.gateUpdateAvailableMessage,
      actionLabel: l10n.gateUpdate,
      onAction: onUpdate,
      secondaryAction: GnButton(
        label: l10n.gateLater,
        kind: GnButtonKind.text,
        onPressed: onLater,
      ),
    );
  }
}
