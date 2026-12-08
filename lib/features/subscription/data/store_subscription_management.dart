import 'package:forge_core/forge_core.dart';
import 'package:forge_purchases/forge_purchases.dart';
import 'package:url_launcher/url_launcher.dart';

import '../domain/subscription_repositories.dart';

/// Opens a URL outside the app; whether it opened.
typedef OpenExternalUrl = Future<bool> Function(Uri url);

Future<bool> _launchExternal(Uri url) =>
    launchUrl(url, mode: LaunchMode.externalApplication);

/// [SubscriptionManagementRepository] over the store: RevenueCat's
/// Customer Center where it runs, else the platform's subscriptions page.
class StoreSubscriptionManagement implements SubscriptionManagementRepository {
  const StoreSubscriptionManagement(
    this._purchases, {
    this._openUrl = _launchExternal,
  });

  final PurchasesRepository _purchases;
  final OpenExternalUrl _openUrl;

  @override
  Future<Result<void>> open() async {
    if ((await _purchases.presentCustomerCenter()).valueOrNull ?? false) {
      return const Ok(null);
    }
    final Uri url;
    switch (await _purchases.managementUrl()) {
      case Ok(:final value):
        url = value;
      case Err(:final failure):
        return Err(failure);
    }
    final opened = await guard(() => _openUrl(url));
    return switch (opened) {
      Ok(value: true) => const Ok(null),
      Ok() => Err(UnknownFailure('Could not open $url')),
      Err(:final failure) => Err(failure),
    };
  }
}
