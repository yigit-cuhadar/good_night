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
  korean('ko', '한국어');

  const AppLanguage(this.code, this.ownName);

  /// The language code; null for [automatic].
  final String? code;

  /// The language's name in itself, never translated; empty for
  /// [automatic].
  final String ownName;

  /// The language of [code], or [automatic] for null or a code not listed.
  static AppLanguage of(String? code) =>
      values.firstWhere((l) => l.code == code, orElse: () => automatic);
}
