/// The languages GoodNight is written for (SPEC › Decisions), and
/// [automatic], which follows the phone. Settings › Language offers only
/// those the app has strings for.
enum AppLanguage {
  automatic(null, ''),
  english('en', 'English'),
  turkish('tr', 'Türkçe'),
  spanish('es', 'Español'),
  german('de', 'Deutsch'),
  french('fr', 'Français'),
  portuguese('pt', 'Português'),
  italian('it', 'Italiano'),
  japanese('ja', '日本語'),
  korean('ko', '한국어'),
  chineseSimplified('zh-Hans', '简体中文'),
  chineseTraditional('zh-Hant', '繁體中文'),
  polish('pl', 'Polski'),
  dutch('nl', 'Nederlands'),
  arabic('ar', 'العربية'),
  hebrew('he', 'עברית'),
  indonesian('id', 'Bahasa Indonesia'),
  vietnamese('vi', 'Tiếng Việt'),
  thai('th', 'ไทย'),
  swedish('sv', 'Svenska'),
  danish('da', 'Dansk'),
  norwegian('nb', 'Norsk bokmål'),
  czech('cs', 'Čeština'),
  romanian('ro', 'Română'),
  ukrainian('uk', 'Українська'),
  hungarian('hu', 'Magyar'),
  russian('ru', 'Русский'),
  finnish('fi', 'Suomi'),
  greek('el', 'Ελληνικά'),
  croatian('hr', 'Hrvatski'),
  slovak('sk', 'Slovenčina'),
  malay('ms', 'Bahasa Melayu'),
  hindi('hi', 'हिन्दी'),
  catalan('ca', 'Català');

  const AppLanguage(this.code, this.ownName);

  /// The app's code of the language (the stored setting, the catalog's
  /// `l10n.<code>`, the announcement topics): ISO 639-1, but `zh-Hans` and `zh-Hant`;
  /// null for [automatic].
  final String? code;

  /// The language's name in itself, never translated; empty for
  /// [automatic].
  final String ownName;

  /// The language of [code], or [automatic] for null or a code not listed.
  static AppLanguage of(String? code) =>
      values.firstWhere((l) => l.code == code, orElse: () => automatic);
}
