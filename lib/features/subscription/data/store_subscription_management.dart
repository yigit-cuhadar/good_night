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
    // Written without a definite-assignment switch or a switch expression:
    // Dart 3.14's AOT compiler crashed allocating registers for them here.
    final management = await _purchases.managementUrl();
    if (management is Err<Uri>) return Err(management.failure);
    final url = (management as Ok<Uri>).value;
    final opened = await guard(() => _openUrl(url));
    if (opened is Err<bool>) return Err(opened.failure);
    if ((opened as Ok<bool>).value) return const Ok(null);
    return Err(UnknownFailure('Could not open $url'));
  }
}
