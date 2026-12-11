import 'dart:async';

import 'package:forge_core/forge_core.dart';

import '../../../core/l10n/l10n.dart';
import '../domain/app_language.dart';
import '../domain/language_usecases.dart';

/// Keeps [pickedLanguage] as the language stored, for the app's lifetime;
/// a setting that cannot be read follows the phone.
class LanguageFollower {
  LanguageFollower(this._watch);

  final WatchLanguage _watch;
  StreamSubscription<AppLanguage>? _language;

  /// Completes once [pickedLanguage] is the language stored now.
  Future<void> start() {
    if (_language != null) return Future.value();
    final read = Completer<void>();
    void follow(AppLanguage language) {
      pickedLanguage.value = language.code;
      if (!read.isCompleted) read.complete();
    }

    _language = _watch().listen(
      follow,
      onError: (Object error, StackTrace stack) {
        Log.e('language', 'setting not read', error, stack);
        follow(AppLanguage.automatic);
      },
    );
    return read.future;
  }

  Future<void> stop() async {
    await _language?.cancel();
    _language = null;
  }
}
