import 'package:url_launcher/url_launcher.dart';

/// The legal pages hosted from `legal/` on goodnight-prod, which every
/// build links: the stores list the same addresses.
enum LegalPage {
  privacy('https://goodnight-prod.web.app/privacy'),
  terms('https://goodnight-prod.web.app/terms');

  const LegalPage(this._url);

  final String _url;

  /// Opens the page in the system browser.
  Future<void> open() =>
      launchUrl(Uri.parse(_url), mode: LaunchMode.externalApplication);
}
