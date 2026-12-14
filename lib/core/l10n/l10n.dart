import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart' show Bidi;

import '../../l10n/app_localizations.dart';

export '../../l10n/app_localizations.dart';

/// The app's strings in widgets: `context.l10n.journalTitle`.
extension L10nContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);

  /// An arrow pointing onward in the text's direction: → or, right to
  /// left, ←.
  String get onwardArrow =>
      Directionality.of(this) == TextDirection.rtl ? '←' : '→';
}

/// The language code picked in Settings › Language, or null to follow the
/// phone. The language feature keeps it as stored (`LanguageFollower`);
/// the app's `MaterialApp` and [currentLocalizations] read it.
final pickedLanguage = ValueNotifier<String?>(null);

/// The locales the app runs in: gen-l10n's without bare `zh`, which exists
/// only because gen-l10n needs it beside `zh_TW`. So every Chinese phone,
/// mainland and Hong Kong ones too, gets Traditional Chinese.
final List<Locale> appLocales = [
  for (final locale in AppLocalizations.supportedLocales)
    if (locale != const Locale('zh')) locale,
];

/// The app's code of [locale]'s language (`AppLanguage.code`): the stored
/// setting, the catalog's `l10n.<code>` and the announcement topics.
/// Traditional Chinese is `zh-Hant`.
String languageCodeOf(Locale locale) =>
    locale.languageCode == 'zh' ? 'zh-Hant' : locale.languageCode;

extension AppLanguageCodeOf on AppLocalizations {
  /// The app's code of these strings' language ([languageCodeOf]).
  String get languageCode => languageCodeOf(Locale(localeName.split('_')[0]));
}

/// The locale `MaterialApp` is given for [code]: the supported locale it
/// resolves to, or null to let `MaterialApp` pick from the phone's.
/// Traditional Chinese runs as `zh_TW`, so intl's dates and Material's own
/// texts are Traditional too.
Locale? pickedLocale(String? code) => code == null
    ? null
    : basicLocaleListResolution([
        code == 'zh-Hant' ? const Locale('zh', 'TW') : Locale(code),
      ], appLocales);

/// The phone's first language the app has, else English, as `MaterialApp`
/// picks it with no language picked.
Locale phoneLocale() =>
    basicLocaleListResolution(PlatformDispatcher.instance.locales, appLocales);

/// The direction a painter lays out [text] in, a chart's label or a
/// picture's caption: right to left when it holds Arabic or Hebrew.
TextDirection textDirectionOf(String text) =>
    Bidi.detectRtlDirectionality(text) ? TextDirection.rtl : TextDirection.ltr;

/// The app's language now: the picked one, else [phoneLocale].
Locale currentLocale() => pickedLocale(pickedLanguage.value) ?? phoneLocale();

/// The app's strings in its language now, for text made outside any widget:
/// cubits, modules, notifications, the alarm and the formatters. Read it at
/// the moment the text is made, never once at start, so it follows a
/// change of language. Widgets use `context.l10n`.
AppLocalizations currentLocalizations() =>
    lookupAppLocalizations(currentLocale());
