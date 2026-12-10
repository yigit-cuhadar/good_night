import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';

import '../../../core/l10n/l10n.dart';
import '../domain/app_language.dart';
import '../domain/language_usecases.dart';

class LanguageSettingsState extends Equatable {
  const LanguageSettingsState({this.language, this.failure});

  /// Null until read.
  final AppLanguage? language;

  /// The last save that failed; a new one replaces it.
  final Failure? failure;

  @override
  List<Object?> get props => [language, failure];
}

/// Settings › Language: the language picked, saved at once and taken back
/// when saving fails. The app follows the saved one ([LanguageFollower]).
class LanguageSettingsCubit extends Cubit<LanguageSettingsState> {
  LanguageSettingsCubit(this._watch, this._save)
    : super(const LanguageSettingsState());

  final WatchLanguage _watch;
  final SaveLanguage _save;
  StreamSubscription<AppLanguage>? _language;

  /// A setting that cannot be read shows as the phone's, as the app uses it.
  void start() => _language ??= _watch().listen(
    (language) =>
        emit(LanguageSettingsState(language: language, failure: state.failure)),
    onError: (Object error, StackTrace stack) {
      Log.e('language', 'setting not read', error, stack);
      emit(
        LanguageSettingsState(
          language: AppLanguage.automatic,
          failure: state.failure,
        ),
      );
    },
  );

  Future<void> pick(AppLanguage language) async {
    final before = state.language;
    if (before == null || before == language) return;
    emit(LanguageSettingsState(language: language, failure: state.failure));
    final result = await _save(language);
    if (isClosed) return;
    if (result case Err(:final failure)) {
      emit(LanguageSettingsState(language: before, failure: failure));
    }
  }

  @override
  Future<void> close() async {
    await _language?.cancel();
    return super.close();
  }
}

/// The languages Settings offers: the phone's, then each the app has
/// strings for, in [AppLanguage]'s order.
List<AppLanguage> offeredLanguages() => [
  for (final language in AppLanguage.values)
    if (language.code == null ||
        AppLocalizations.supportedLocales.any(
          (locale) => locale.languageCode == language.code,
        ))
      language,
];

/// The language [language] gives now: itself, or the phone's for
/// [AppLanguage.automatic].
AppLanguage shownLanguage(AppLanguage language) =>
    language == AppLanguage.automatic
    ? AppLanguage.of(phoneLocale().languageCode)
    : language;
