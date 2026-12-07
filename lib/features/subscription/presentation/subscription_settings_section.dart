import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_purchases/forge_purchases.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/design/design.dart';
import '../../../core/widgets/widgets.dart';
import 'subscription_settings_cubit.dart';
import 'subscription_status_text.dart';

/// Settings › Subscription (GoodNight Studio › Settings, P2 A): the plan
/// and its status, a line while the store cannot charge, and Manage
/// subscription opening the store's page. Nothing while the user has no
/// entitlement the store knows of. Needs `EntitlementCubit` and
/// [SubscriptionSettingsCubit] above it.
class SubscriptionSettingsSection extends StatelessWidget {
  const SubscriptionSettingsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final entitlement = switch (context.watch<EntitlementCubit>().state) {
      EntitlementActive(:final entitlement) => entitlement,
      _ => null,
    };
    if (entitlement == null) return const SizedBox.shrink();
    final cubit = context.watch<SubscriptionSettingsCubit>();
    final row = subscriptionRow(
      entitlement,
      cubit.state.planOf(entitlement.productId),
      now: DateTime.now(),
    );
    return BlocListener<SubscriptionSettingsCubit, SubscriptionSettingsState>(
      listenWhen: (before, now) => now.manageFailed > before.manageFailed,
      listener: (context, _) => showGnSnackbar(
        context,
        "Couldn't open your store's subscriptions.",
        error: true,
      ),
      child: Padding(
        padding: const EdgeInsets.only(top: GnSpace.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const GnSectionLabel('Subscription'),
            const SizedBox(height: GnSpace.sm),
            GnListCard(
              children: [
                GnListRow(
                  icon: GnIcons.star,
                  title: row.title,
                  subtitle: row.line,
                ),
                if (entitlement.hasBillingIssue) const _BillingIssue(),
                GnListRow(title: 'Manage subscription', onTap: cubit.manage),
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
              billingIssueLine,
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
  final choice = await showGnDialog<bool>(
    context,
    title: 'You have an active subscription',
    message:
        "Deleting your account doesn't cancel it. Your store keeps billing "
        'until you cancel it there.',
    actionsBuilder: (dialogContext) => [
      GnButton(
        label: 'Manage subscription',
        fullWidth: true,
        onPressed: () => Navigator.pop(dialogContext, false),
      ),
      GnButton(
        label: 'Continue to delete',
        kind: GnButtonKind.text,
        onPressed: () => Navigator.pop(dialogContext, true),
      ),
    ],
  );
  if (choice == false) await manage();
  return choice ?? false;
}
