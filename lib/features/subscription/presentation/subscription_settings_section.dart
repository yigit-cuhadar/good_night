import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_purchases/forge_purchases.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/design/design.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/widgets/widgets.dart';
import 'subscription_settings_cubit.dart';
import 'subscription_status_text.dart';

/// Settings › Subscription (GoodNight Studio › Settings, P2 A): the plan
/// and its status, a line while the store cannot charge, and Manage
/// subscription opening the store's page. Nothing while the user has no
/// entitlement the store knows of. Once signed out ([signedIn]) it stays as
/// it was until the router leaves Settings, so the page does not move.
/// Needs `EntitlementCubit` and [SubscriptionSettingsCubit] above it.
class SubscriptionSettingsSection extends StatelessWidget {
  const SubscriptionSettingsSection({super.key, required this.signedIn});

  final ValueGetter<bool> signedIn;

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<EntitlementCubit, EntitlementState>(
        buildWhen: (_, _) => signedIn(),
        builder: _section,
      );

  static Widget _section(BuildContext context, EntitlementState state) {
    final entitlement = switch (state) {
      EntitlementActive(:final entitlement) => entitlement,
      _ => null,
    };
    if (entitlement == null) return const SizedBox.shrink();
    final cubit = context.watch<SubscriptionSettingsCubit>();
    final row = subscriptionRow(
      entitlement,
      cubit.state.planOf(entitlement.productId),
      context.l10n,
      now: DateTime.now(),
    );
    return BlocListener<SubscriptionSettingsCubit, SubscriptionSettingsState>(
      listenWhen: (before, now) => now.manageFailed > before.manageFailed,
      listener: (context, _) => showGnSnackbar(
        context,
        context.l10n.subscriptionManageFailed,
        kind: GnSnackbarKind.error,
      ),
      child: Padding(
        padding: const EdgeInsets.only(top: GnSpace.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            GnSectionLabel(context.l10n.subscriptionSection),
            const SizedBox(height: GnSpace.sm),
            GnListCard(
              children: [
                GnListRow(
                  icon: GnIcons.star,
                  title: row.title,
                  subtitle: row.line,
                ),
                if (entitlement.hasBillingIssue) const _BillingIssue(),
                GnListRow(
                  title: context.l10n.subscriptionManage,
                  onTap: cubit.manage,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _BillingIssue extends StatelessWidget {
  const _BillingIssue();

  @override
  Widget build(BuildContext context) {
    final c = context.gn;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 8,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 1),
            child: GnIcon(GnIcons.info, size: 18, color: c.danger),
          ),
          Expanded(
            child: Text(
              context.l10n.subscriptionBillingIssue,
              style: GnType.bodySm.copyWith(color: c.inkMuted),
            ),
          ),
        ],
      ),
    );
  }
}

/// Before the delete-account page (P3 A): a subscriber whose plan renews
/// is told deleting does not cancel it, and offered Manage subscription
/// first. Whether to go on to the page. Needs `EntitlementCubit` and
/// [SubscriptionSettingsCubit] above [context].
Future<bool> confirmDeleteWithSubscription(BuildContext context) async {
  final renews = switch (context.read<EntitlementCubit>().state) {
    EntitlementActive(:final entitlement) => entitlement.willRenew,
    _ => false,
  };
  if (!renews) return true;
  final manage = context.read<SubscriptionSettingsCubit>().manage;
  final l10n = context.l10n;
  final choice = await showGnDialog<bool>(
    context,
    title: l10n.subscriptionDeleteTitle,
    message: l10n.subscriptionDeleteMessage,
    actionsBuilder: (dialogContext) => [
      GnButton(
        label: l10n.subscriptionManage,
        fullWidth: true,
        onPressed: () => Navigator.pop(dialogContext, false),
      ),
      GnButton(
        label: l10n.subscriptionDeleteContinue,
        kind: GnButtonKind.text,
        onPressed: () => Navigator.pop(dialogContext, true),
      ),
    ],
  );
  if (choice == false) await manage();
  return choice ?? false;
}
