import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:drift/native.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:good_night/features/analytics/domain/analytics.dart';
import 'package:good_night/core/database/app_database.dart';
import 'package:good_night/core/l10n/l10n.dart';
import 'package:good_night/features/language/data/drift_language_settings_repository.dart';
import 'package:good_night/features/language/domain/app_language.dart';
import 'package:good_night/features/language/domain/language_usecases.dart';
import 'package:good_night/features/language/presentation/language_follower.dart';
import 'package:good_night/features/language/presentation/language_settings_cubit.dart';
import 'package:mocktail/mocktail.dart';

import '../analytics/recording_telemetry.dart';

class _MockWatch extends Mock implements WatchLanguage {}

class _MockSave extends Mock implements SaveLanguage {}

const _failure = UnknownFailure('disk');

final telemetry = RecordingTelemetry();

void main() {
  setUpAll(() => registerFallbackValue(AppLanguage.automatic));

  tearDown(() => pickedLanguage.value = null);

  group('DriftLanguageSettingsRepository', () {
    late AppDatabase db;
    late DriftLanguageSettingsRepository repository;

    setUp(() {
      db = AppDatabase(NativeDatabase.memory());
      repository = DriftLanguageSettingsRepository(db);
    });

    tearDown(() => db.close());

    test('the phone\'s until one is picked, each change, and unreadable or '
        'unknown as the phone\'s', () async {
      final seen = <AppLanguage>[];
      final subscription = repository.watch().listen(seen.add);
      await pumpEventQueue();
      expect((await repository.save(AppLanguage.turkish)).isOk, isTrue);
      await pumpEventQueue();
      await repository.save(AppLanguage.automatic);
      await pumpEventQueue();
      await repository.save(AppLanguage.japanese);
      await pumpEventQueue();
      for (final value in ['not json', '{"code": "xx"}']) {
        await db
            .into(db.settings)
            .insertOnConflictUpdate(
              SettingsCompanion.insert(
                key: DriftLanguageSettingsRepository.key,
                value: value,
              ),
            );
        await pumpEventQueue();
      }
      await subscription.cancel();
      expect(seen, [
        AppLanguage.automatic,
        AppLanguage.turkish,
        AppLanguage.automatic,
        AppLanguage.japanese,
        AppLanguage.automatic,
        AppLanguage.automatic,
      ]);
    });
  });

  group('LanguageFollower', () {
    test('keeps the picked language as stored', () async {
      final languages = StreamController<AppLanguage>();
      final watch = _MockWatch();
      when(() => watch()).thenAnswer((_) => languages.stream);
      final follower = LanguageFollower(watch);
      final started = follower.start();
      languages.add(AppLanguage.german);
      await started;
      expect(pickedLanguage.value, 'de');
      languages.add(AppLanguage.automatic);
      await pumpEventQueue();
      expect(pickedLanguage.value, isNull);
      await follower.stop();
      await languages.close();
    });

    test('a setting that cannot be read follows the phone', () async {
      pickedLanguage.value = 'de';
      final watch = _MockWatch();
      when(() => watch()).thenAnswer((_) => Stream.error(StateError('db')));
      final follower = LanguageFollower(watch);
      await follower.start();
      expect(pickedLanguage.value, isNull);
      await follower.stop();
    });
  });

  group('the app\'s locale', () {
    test('a picked language gives its strings, an unknown one English', () {
      expect(pickedLocale('tr'), const Locale('tr'));
      expect(pickedLocale('xx'), const Locale('en'));
      expect(pickedLocale(null), isNull);
      pickedLanguage.value = 'ko';
      addTearDown(() => pickedLanguage.value = null);
      expect(currentLocalizations().localeName, 'ko');
    });

    test('Traditional Chinese runs as zh_TW, Simplified as zh_Hans, and no '
        'phone gets bare zh', () {
      const simplified = Locale.fromSubtags(
        languageCode: 'zh',
        scriptCode: 'Hans',
      );
      expect(pickedLocale('zh-Hant'), const Locale('zh', 'TW'));
      expect(pickedLocale('zh-Hans'), simplified);
      expect(appLocales, isNot(contains(const Locale('zh'))));
      expect(appLocales, containsAll([const Locale('zh', 'TW'), simplified]));
      expect(languageCodeOf(const Locale('zh', 'TW')), 'zh-Hant');
      expect(languageCodeOf(simplified), 'zh-Hans');
      expect(languageCodeOf(const Locale('nb')), 'nb');
      pickedLanguage.value = 'zh-Hant';
      addTearDown(() => pickedLanguage.value = null);
      expect(currentLocalizations().localeName, 'zh_TW');
      expect(currentLocalizations().languageCode, 'zh-Hant');
      pickedLanguage.value = 'zh-Hans';
      expect(currentLocalizations().localeName, 'zh_Hans');
      expect(currentLocalizations().languageCode, 'zh-Hans');
    });

    test('a Chinese phone gets the script it writes', () {
      Locale chinese(String? script, String? country) => resolvePhoneLocale([
        Locale.fromSubtags(
          languageCode: 'zh',
          scriptCode: script,
          countryCode: country,
        ),
      ]);
      const simplified = Locale.fromSubtags(
        languageCode: 'zh',
        scriptCode: 'Hans',
      );
      const traditional = Locale('zh', 'TW');
      expect(chinese('Hans', 'CN'), simplified);
      expect(chinese('Hans', 'SG'), simplified);
      expect(chinese('Hant', 'TW'), traditional);
      expect(chinese('Hant', 'HK'), traditional);
      expect(chinese(null, 'HK'), traditional);
      expect(chinese(null, 'CN'), simplified);
      expect(chinese(null, null), simplified);
      expect(
        resolvePhoneLocale(const [Locale('xx'), Locale('hi', 'IN')]),
        const Locale('hi'),
      );
      expect(resolvePhoneLocale(null), const Locale('en'));
    });

    test('a label in Arabic or Hebrew is laid out right to left', () {
      expect(textDirectionOf('7 h 5 min'), TextDirection.ltr);
      expect(textDirectionOf('٢٩ نوفمبر'), TextDirection.rtl);
      expect(textDirectionOf('29 בנוב׳'), TextDirection.rtl);
    });

    test('Settings offers the phone\'s and each language with strings', () {
      expect(offeredLanguages(), AppLanguage.values);
      expect(shownLanguage(AppLanguage.automatic), AppLanguage.english);
      expect(shownLanguage(AppLanguage.korean), AppLanguage.korean);
    });
  });

  group('LanguageSettingsCubit', () {
    late _MockWatch watch;
    late _MockSave save;
    late StreamController<AppLanguage> languages;

    setUp(() {
      watch = _MockWatch();
      save = _MockSave();
      languages = StreamController<AppLanguage>.broadcast();
      when(() => watch()).thenAnswer((_) => languages.stream);
      when(() => save(any())).thenAnswer((_) async => const Ok(null));
    });

    tearDown(() => languages.close());

    blocTest<LanguageSettingsCubit, LanguageSettingsState>(
      'shows the language and saves a pick at once',
      build: () => LanguageSettingsCubit(watch, save, Analytics(telemetry)),
      act: (cubit) async {
        cubit.start();
        languages.add(AppLanguage.automatic);
        await pumpEventQueue();
        await cubit.pick(AppLanguage.english);
        await cubit.pick(AppLanguage.english);
      },
      expect: () => const [
        LanguageSettingsState(language: AppLanguage.automatic),
        LanguageSettingsState(language: AppLanguage.english),
      ],
      verify: (_) => verify(() => save(AppLanguage.english)).called(1),
    );

    blocTest<LanguageSettingsCubit, LanguageSettingsState>(
      'a pick before the setting is read does nothing',
      build: () => LanguageSettingsCubit(watch, save, Analytics(telemetry)),
      act: (cubit) => cubit.pick(AppLanguage.english),
      expect: () => const <LanguageSettingsState>[],
      verify: (_) => verifyNever(() => save(any())),
    );

    blocTest<LanguageSettingsCubit, LanguageSettingsState>(
      'a save that fails is taken back',
      build: () => LanguageSettingsCubit(watch, save, Analytics(telemetry)),
      setUp: () =>
          when(() => save(any())).thenAnswer((_) async => const Err(_failure)),
      act: (cubit) async {
        cubit.start();
        languages.add(AppLanguage.automatic);
        await pumpEventQueue();
        await cubit.pick(AppLanguage.english);
      },
      skip: 2,
      expect: () => const [
        LanguageSettingsState(
          language: AppLanguage.automatic,
          failure: _failure,
        ),
      ],
    );
  });
}
