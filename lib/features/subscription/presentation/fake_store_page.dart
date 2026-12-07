import 'package:forge_core/forge_core.dart';
import 'package:forge_purchases/forge_purchases.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/design/design.dart';
import '../../../core/widgets/widgets.dart';
import '../domain/paywall_variant.dart';

/// A debug tool, not in the studio: steers the fake store for checks on
/// the simulator before the store products exist. Debug and profile
/// builds only; it says so on another store.
class FakeStorePage extends StatefulWidget {
  const FakeStorePage({super.key});

  @override
  State<FakeStorePage> createState() => _FakeStorePageState();
}

class _FakeStorePageState extends State<FakeStorePage> {
  final _store = sl.isRegistered<FakePurchasesRepository>()
      ? sl<FakePurchasesRepository>()
      : null;

  static const _failures = <String, Failure?>{
    'Succeed': null,
    'Cancel': PurchaseFailure(PurchaseFailureReason.cancelled),
    'Pending': PurchaseFailure(PurchaseFailureReason.pending),
    'Store unavailable': PurchaseFailure(
      PurchaseFailureReason.storeUnavailable,
    ),
    'No network': NetworkFailure(),
  };

  @override
  Widget build(BuildContext context) {
    final store = _store;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            GnTopBar(title: 'Fake store', onLeading: context.pop),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(
                  GnSpace.gutter,
                  GnSpace.xs,
                  GnSpace.gutter,
                  GnSpace.lg,
                ),
                children: store == null
                    ? [
                        const GnStatusView.empty(
                          title: 'Not the fake store',
                          message: 'This build buys through RevenueCat.',
                        ),
                      ]
                    : _controls(store),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _controls(FakePurchasesRepository store) => [
    const GnSectionLabel('Paywall'),
    const SizedBox(height: GnSpace.sm),
    GnChoiceList<PaywallVariant>.single(
      options: const [
        GnChoiceOption(value: PaywallVariant.timeline, label: 'A: timeline'),
        GnChoiceOption(value: PaywallVariant.shield, label: 'C: shield'),
      ],
      value: paywallVariantOf(store.metadata),
      onChanged: (variant) =>
          setState(() => store.metadata = {paywallVariantKey: variant.name}),
    ),
    const SizedBox(height: GnSpace.md),
    const GnSectionLabel('Store calls'),
    const SizedBox(height: GnSpace.sm),
    GnChoiceList<String>.single(
      options: [
        for (final name in _failures.keys)
          GnChoiceOption(value: name, label: name),
      ],
      value: _failures.entries
          .firstWhere(
            (entry) => entry.value == store.failure,
            orElse: () => _failures.entries.first,
          )
          .key,
      onChanged: (name) => setState(() => store.failure = _failures[name]),
    ),
    const SizedBox(height: GnSpace.md),
    const GnSectionLabel('Subscription'),
    const SizedBox(height: GnSpace.sm),
    GnListCard(
      children: [
        GnListRow(
          icon: GnIcons.check,
          title: 'Approve pending purchase',
          onTap: store.approvePending,
        ),
        GnListRow(
          icon: GnIcons.repeat,
          title: 'Turn off auto-renew',
          onTap: store.cancelRenewal,
        ),
        GnListRow(
          icon: GnIcons.close,
          title: 'End subscription now',
          onTap: store.lapse,
        ),
      ],
    ),
  ];
}
