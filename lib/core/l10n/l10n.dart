import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

import '../../l10n/app_localizations.dart';

export '../../l10n/app_localizations.dart';

/// The app's strings in widgets: `context.l10n.journalTitle`.
extension L10nContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}

/// The language code picked in Settings › Language, or null to follow the
/// phone. The language feature keeps it as stored (`LanguageFollower`);
/// the app's `MaterialApp` and [currentLocalizations] read it.
final pickedLanguage = ValueNotifier<String?>(null);

/// The locale `MaterialApp` is given for [code]: the supported locale it
/// resolves to, or null to let `MaterialApp` pick from the phone's.
Locale? pickedLocale(String? code) => code == null
    ? null
    : basicLocaleListResolution([
        Locale(code),
      ], AppLocalizations.supportedLocales);

/// The phone's first language the app has, else English, as `MaterialApp`
/// picks it with no language picked.
Locale phoneLocale() => basicLocaleListResolution(
  PlatformDispatcher.instance.locales,
  AppLocalizations.supportedLocales,
);

/// The app's language now: the picked one, else [phoneLocale].
Locale currentLocale() => pickedLocale(pickedLanguage.value) ?? phoneLocale();

/// The app's strings in its language now, for text made outside any widget:
/// cubits, modules, notifications, the alarm and the formatters. Read it at
/// the moment the text is made, never once at start, so it follows a
/// change of language. Widgets use `context.l10n`.
AppLocalizations currentLocalizations() =>
    lookupAppLocalizations(currentLocale());
