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
/// only because gen-l10n needs it beside `zh_Hans` and `zh_TW`.
final List<Locale> appLocales = [
  for (final locale in AppLocalizations.supportedLocales)
    if (locale != const Locale('zh')) locale,
];

/// Simplified Chinese, code `zh-Hans`.
const _simplifiedChinese = Locale.fromSubtags(
  languageCode: 'zh',
  scriptCode: 'Hans',
);

/// Traditional Chinese, code `zh-Hant`, runs as `zh_TW`, so intl's dates and
/// Material's own texts are Traditional too.
const _traditionalChinese = Locale('zh', 'TW');

/// The app's code of [locale]'s language (`AppLanguage.code`): the stored
/// setting, the catalog's `l10n.<code>` and the announcement topics.
/// Chinese is `zh-Hans` or `zh-Hant`.
String languageCodeOf(Locale locale) => locale.languageCode != 'zh'
    ? locale.languageCode
    : locale.scriptCode == 'Hans'
    ? 'zh-Hans'
    : 'zh-Hant';

extension AppLanguageCodeOf on AppLocalizations {
  /// The app's code of these strings' language ([languageCodeOf]).
  String get languageCode {
    final [language, ...rest] = localeName.split('_');
    return languageCodeOf(
      Locale.fromSubtags(
        languageCode: language,
        scriptCode: rest.firstOrNull?.length == 4 ? rest.first : null,
      ),
    );
  }

  /// Whether these strings' language is written right to left, as a view
  /// outside Flutter (the Live Activity) lays them out.
  bool get rightToLeft => Bidi.isRtlLanguage(localeName);
}

/// The locale `MaterialApp` is given for [code]: the supported locale it
/// resolves to, or null to let `MaterialApp` pick from the phone's.
Locale? pickedLocale(String? code) => code == null
    ? null
    : basicLocaleListResolution([
        switch (code) {
          'zh-Hans' => _simplifiedChinese,
          'zh-Hant' => _traditionalChinese,
          _ => Locale(code),
        },
      ], appLocales);

/// The app's locale for the phone's [languages], in its order: the first
/// the app has, else English. A Chinese one is Simplified or Traditional by
/// its script, or by its region when it names none (Taiwan, Hong Kong and
/// Macau write Traditional). `MaterialApp` resolves with it too.
Locale resolvePhoneLocale(List<Locale>? languages) =>
    basicLocaleListResolution([
      for (final locale in languages ?? const <Locale>[])
        if (locale.languageCode != 'zh')
          locale
        else if (locale.scriptCode == 'Hant' ||
            (locale.scriptCode == null &&
                const {'TW', 'HK', 'MO'}.contains(locale.countryCode)))
          _traditionalChinese
        else
          _simplifiedChinese,
    ], appLocales);

/// The phone's first language the app has, else English, as `MaterialApp`
/// picks it with no language picked.
Locale phoneLocale() => resolvePhoneLocale(PlatformDispatcher.instance.locales);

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
