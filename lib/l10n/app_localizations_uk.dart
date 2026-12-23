// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get accountDeleteRemovesData => 'Твої дані в застосунку';

  @override
  String accountDeleteRemovesSignIn(String email) {
    return 'Твій вхід ($email)';
  }

  @override
  String get accountDeleteSubscriptionNote =>
      'Це не скасовує підписку: оплата триває через магазин застосунків, доки ти не скасуєш її там.';

  @override
  String get accountDeleteTitle => 'Видалити акаунт';

  @override
  String get accountDeleteGuestTitle => 'Видалити мої дані';

  @override
  String get accountDeleteIntro =>
      'Це одразу й назавжди видаляє з наших серверів:';

  @override
  String get accountDeleteAfter =>
      'Ти вийдеш з акаунта. Це не можна скасувати.';

  @override
  String get accountDeleteAlmostDone =>
      'Майже готово: дані видалено, але вхід — ще ні. Спробуй ще раз, щоб завершити.';

  @override
  String get accountDeleteFinish => 'Спробувати ще';

  @override
  String get accountDeleteConfirmTitle => 'Видалити все?';

  @override
  String get accountDeleteConfirmBody => 'Твої дані зникнуть назавжди.';

  @override
  String get accountDeleteConfirmAppleBody =>
      'Твої дані зникнуть назавжди. Увійди через Apple, щоб підтвердити.';

  @override
  String get accountDeleteConfirm => 'Видалити';

  @override
  String get accountDeleteSignInTitle => 'Підтверди, що це ти';

  @override
  String get accountDeletePasswordBody => 'Введи пароль, щоб видалити акаунт.';

  @override
  String get accountDeleteSignInBody => 'Увійди ще раз, щоб видалити акаунт.';

  @override
  String get accountDeleteSignInGoogleBody =>
      'Увійди ще раз через Google, щоб видалити акаунт.';

  @override
  String get accountDeleteSignInAppleBody =>
      'Увійди ще раз через Apple, щоб видалити акаунт.';

  @override
  String get accountDeleteSignInOr => 'або';

  @override
  String get accountDeleteUnavailable =>
      'Видалення акаунтів поки недоступне, тож нічого не видалено.';

  @override
  String get accountDeleteOffline =>
      'Немає з’єднання, тож нічого не видалено. Під’єднайся до інтернету й спробуй ще раз.';

  @override
  String get accountDeletePasswordWrong => 'Неправильний пароль';

  @override
  String get accountDeleteOtherAccount =>
      'Це інший акаунт. Увійди в той, яким користуєшся тут.';

  @override
  String get accountDeleteTooManyRequests => 'Забагато спроб. Спробуй пізніше';

  @override
  String get accountDeleteFailed => 'Не вдалося видалити дані. Спробуй ще раз';

  @override
  String get accountPrivacyTitle => 'Конфіденційність';

  @override
  String get accountPrivacyShareUsage => 'Ділитися даними використання';

  @override
  String get accountPrivacyShareUsageInfo =>
      'Використання, звіти про збої й результати ночей';

  @override
  String get accountPrivacyPolicy => 'Політика конфіденційності';

  @override
  String get accountPrivacySaveFailed =>
      'Не вдалося зберегти вибір. Спробуй ще раз';

  @override
  String get accountDeleteAlmostDoneTitle => 'Майже готово';

  @override
  String get accountDeleteAlmostDoneBody =>
      'дані видалено, але вхід — ще ні. Спробуй ще раз, щоб завершити.';

  @override
  String get accountKeepNightsTitle => 'Збережи свої ночі';

  @override
  String get accountKeepNightsMessage =>
      'Акаунт зберігає твої ночі, якщо зміниш телефон.';

  @override
  String get accountDeletedTitle => 'Акаунт видалено';

  @override
  String get accountDeletedMessage =>
      'Твої ночі видалено з цього телефона й з нашого сервера.';

  @override
  String get accountDeletedStartAgain => 'Почати знову';

  @override
  String get accountSettingsTitle => 'Налаштування';

  @override
  String get accountSettingsAccount => 'Акаунт';

  @override
  String get accountSettingsHelp => 'Допомога';

  @override
  String get accountSettingsHelpFeedback => 'Допомога й відгуки';

  @override
  String get accountSettingsDataPrivacy => 'Дані й конфіденційність';

  @override
  String get accountCreate => 'Створити акаунт';

  @override
  String get accountCreateInfo => 'Збережи ночі, якщо зміниш телефон';

  @override
  String get accountSignIn => 'Увійти';

  @override
  String get accountSignedIn => 'Вхід виконано';

  @override
  String get accountSignOut => 'Вийти';

  @override
  String get accountMethodEmail => 'Email';

  @override
  String get accountShareAnalytics => 'Ділитися аналітикою';

  @override
  String get accountShareAnalyticsInfoAppleHealth =>
      'Жодних значень з Apple Health і записів';

  @override
  String get accountShareAnalyticsInfoHealthConnect =>
      'Жодних значень з Health Connect і записів';

  @override
  String get alarmNotificationTitle => 'Доброго ранку';

  @override
  String get alarmNotificationSnooze => 'Відкласти';

  @override
  String get alarmNotificationStop => 'Стоп';

  @override
  String get alarmChannel => 'Будильник';

  @override
  String get alarmSettingsUnreadable =>
      'Не вдалося прочитати налаштування будильника. Показуємо типові.';

  @override
  String get alarmSettingsNotSaved =>
      'Не вдалося зберегти налаштування будильника.';

  @override
  String get alarmSection => 'Будильник';

  @override
  String get alarmNotificationsOffLead => 'Сповіщення вимкнено:';

  @override
  String get alarmNotificationsOffMessage =>
      '«Відкласти» і «Стоп» лише в застосунку.';

  @override
  String get alarmTurnOn => 'Увімкнути';

  @override
  String get alarmSmartWindow => 'Розумне вікно';

  @override
  String get alarmSmartWindowOff => 'Дзвонить у час підйому';

  @override
  String get alarmSmartWindowOn => 'Звідси стартує «Підготовка до сну»';

  @override
  String get alarmSmartWindowMessage =>
      '«Підготовка до сну» щоночі починається звідси.';

  @override
  String get alarmSnooze => 'Відкладення';

  @override
  String get alarmSnoozeMessage => 'Через скільки він задзвонить знову.';

  @override
  String get alarmSnoozeLimit => 'Ліміт відкладень';

  @override
  String get alarmSnoozeLimitMessage =>
      'Після останнього відкладення будильник пропонує лише «Стоп».';

  @override
  String get alarmOff => 'Вимк.';

  @override
  String get alarmNoLimit => 'Без ліміту';

  @override
  String alarmSnoozes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count відкладення',
      many: '$count відкладень',
      few: '$count відкладення',
      one: '$count відкладення',
    );
    return '$_temp0';
  }

  @override
  String get announcementsChannelName => 'Новини від GoodNight';

  @override
  String get announcementsChannelDescription =>
      'Нові звуки, функції та поради.';

  @override
  String get appTitle => 'GoodNight';

  @override
  String get appStartFailedTitle => 'Не вдалося запустити';

  @override
  String get appStartFailedMessage => 'Перевір з’єднання і спробуй ще раз.';

  @override
  String get appTryAgain => 'Спробувати ще';

  @override
  String get authSignIn => 'Увійти';

  @override
  String get authSignUp => 'Створити акаунт';

  @override
  String get authSignInWithEmail => 'Увійти через email';

  @override
  String get authEmail => 'Email';

  @override
  String get authPassword => 'Пароль';

  @override
  String get authForgotPassword => 'Забув пароль?';

  @override
  String get authSwitchToSignUp => 'Немає акаунта? Створи';

  @override
  String get authSwitchToSignIn => 'Уже є акаунт? Увійди';

  @override
  String get authContinueWithGoogle => 'Продовжити з Google';

  @override
  String get authContinueWithApple => 'Продовжити з Apple';

  @override
  String get authUseEmail => 'Увійти через email';

  @override
  String get authOtherOptions => 'Інші варіанти';

  @override
  String get authContinueAsGuest => 'Продовжити як гість';

  @override
  String get authSigningIn => 'Входимо…';

  @override
  String authTerms(String terms, String privacy) {
    return 'Продовжуючи, ти приймаєш $terms і $privacy.';
  }

  @override
  String get authTermsLink => 'Умови';

  @override
  String get authPrivacyLink => 'Політику конфіденційності';

  @override
  String get authInvalidEmail => 'Введи правильний email';

  @override
  String get authShortPassword => 'Щонайменше 6 символів';

  @override
  String get authResetSent => 'Лист для скидання пароля надіслано';

  @override
  String get authSignInFailed => 'Вхід не завершився. Спробуй ще раз.';

  @override
  String get authLinkFailed => 'Не вдалося увійти. Спробуй ще раз.';

  @override
  String get authNotNow => 'Не зараз';

  @override
  String get authReplaceGuestTitle => 'Використати наявний акаунт?';

  @override
  String get authReplaceGuestBody =>
      'Ночі на цьому телефоні залишаться. Відтепер діятимуть налаштування акаунта.';

  @override
  String get authReplaceGuestConfirm => 'Використати акаунт';

  @override
  String get authVerifyEmailTitle => 'Перевір пошту';

  @override
  String get authVerifyEmailBody =>
      'Натисни посилання, яке ми надіслали, щоб завершити створення акаунта. Ми продовжимо, щойно його буде підтверджено.';

  @override
  String get authSentTo => 'Надіслано на';

  @override
  String get authWaitingForVerification => 'Чекаємо на підтвердження…';

  @override
  String get authResendEmail => 'Надіслати ще раз';

  @override
  String authResendIn(String seconds) {
    return 'Ще раз через $seconds с';
  }

  @override
  String get authEmailSent => 'Лист надіслано';

  @override
  String get authUseAnotherAccount => 'Інший email';

  @override
  String get authChangeEmailTitle => 'Змінити email';

  @override
  String get authChangeEmailBody =>
      'Ми надішлемо нове посилання. Твої дані залишаться в цьому акаунті.';

  @override
  String get authNewEmail => 'Новий email';

  @override
  String get authSendLink => 'Надіслати посилання';

  @override
  String get authSignOutInstead => 'Краще вийти';

  @override
  String get authVerificationFailed => 'Щось пішло не так. Спробуй ще раз.';

  @override
  String get authTooManyEmails =>
      'Зачекай хвилину, перш ніж надсилати ще один лист.';

  @override
  String get authErrorWrongCredentials => 'Неправильний email або пароль';

  @override
  String get authErrorEmailInUse => 'Цей email уже зареєстровано';

  @override
  String get authErrorWeakPassword => 'Пароль надто слабкий';

  @override
  String get authErrorInvalidEmail => 'Неправильна адреса email';

  @override
  String get authErrorRecentLogin => 'Увійди ще раз, щоб продовжити';

  @override
  String get authErrorSignIn => 'Не вдалося увійти. Спробуй ще раз';

  @override
  String get authErrorGeneric => 'Щось пішло не так. Спробуй ще раз';

  @override
  String get authSignInWithApple => 'Увійти через Apple';

  @override
  String get authEmailHint => 'ty@example.com';

  @override
  String get authPasswordHint => 'Щонайменше 6 символів';

  @override
  String get authOrWithEmail => 'або через email';

  @override
  String get backupNotYet => 'Копії ще немає';

  @override
  String get backupJustNow => 'Збережено · щойно';

  @override
  String backupMinutesAgo(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Збережено · $minutes хв тому',
      many: 'Збережено · $minutes хв тому',
      few: 'Збережено · $minutes хв тому',
      one: 'Збережено · $minutes хв тому',
    );
    return '$_temp0';
  }

  @override
  String backupHoursAgo(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Збережено · $hours год тому',
      many: 'Збережено · $hours год тому',
      few: 'Збережено · $hours год тому',
      one: 'Збережено · $hours год тому',
    );
    return '$_temp0';
  }

  @override
  String get backupYesterday => 'Збережено · учора';

  @override
  String backupDaysAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Збережено · $days дня тому',
      many: 'Збережено · $days днів тому',
      few: 'Збережено · $days дні тому',
      one: 'Збережено · $days день тому',
    );
    return '$_temp0';
  }

  @override
  String get backupExport => 'Експортувати ночі';

  @override
  String get backupExportInfo => 'Підсумок кожної ночі у CSV та JSON';

  @override
  String get backupDeleteAll => 'Видалити всі ночі';

  @override
  String get backupDeleteAllTitle => 'Видалити всі ночі?';

  @override
  String get backupDeleteAllMessage =>
      'Усі ночі, записи та журнали буде видалено з цього телефона й нашого сервера. Акаунт і налаштування залишаться.';

  @override
  String get backupDeleteAllFailed =>
      'Не вдалося видалити всі ночі. Спробуй ще раз.';

  @override
  String get backupExportFailed =>
      'Не вдалося експортувати ночі. Спробуй ще раз.';

  @override
  String get backupDeletedAll => 'Усі ночі видалено';

  @override
  String get captureNotificationChannel => 'Ніч';

  @override
  String get captureNotificationTitle => 'Відстежуємо твою ніч';

  @override
  String get captureMicrophoneOff => 'Мікрофон вимкнено.';

  @override
  String get captureMicrophoneOffMessage => 'Без нього ніч не виміряти.';

  @override
  String get captureAllowMicrophone => 'Дозволити мікрофон';

  @override
  String get commonCancel => 'Скасувати';

  @override
  String get commonRetry => 'Повторити';

  @override
  String get coreStageAwake => 'Неспання';

  @override
  String get coreStageRem => 'REM';

  @override
  String get coreStageLight => 'Легкий';

  @override
  String get coreStageDeep => 'Глибокий';

  @override
  String coreStageDuration(String stage, String duration) {
    return '$stage $duration';
  }

  @override
  String coreStagesLabel(String summary) {
    return 'Фази сну: $summary';
  }

  @override
  String coreStageShare(String stage, String percent, String duration) {
    return '$stage $percent, $duration';
  }

  @override
  String coreSharePercent(int percent) {
    return '$percent %';
  }

  @override
  String corePercent(int percent) {
    return '$percent%';
  }

  @override
  String get coreSoundSnoring => 'Хропіння';

  @override
  String get coreSoundCough => 'Кашель';

  @override
  String get coreSoundTalking => 'Розмова';

  @override
  String get coreSoundNoise => 'Шум';

  @override
  String coreSoundHeard(String sound) {
    return '$sound, почуто';
  }

  @override
  String get coreBed => 'Відбій';

  @override
  String get coreWake => 'Підйом';

  @override
  String coreNightTime(String name, String time) {
    return '$name $time';
  }

  @override
  String coreNightTimeNote(String name, String time, String note) {
    return '$name $time, $note';
  }

  @override
  String get coreHoldLabel => 'Утримуй, щоб завершити ніч';

  @override
  String get coreHoldHint => 'Утримуй, щоб завершити';

  @override
  String get coreHoldDone => 'Доброго ранку';

  @override
  String get coreHoldKeep => 'Утримуй далі…';

  @override
  String get coreClipDelete => 'Видалити';

  @override
  String coreClipPlayed(String position, String length) {
    return 'Відтворено $position з $length';
  }

  @override
  String get coreClipPrevious => 'Попередній запис';

  @override
  String get coreClipNext => 'Наступний запис';

  @override
  String get corePause => 'Пауза';

  @override
  String get corePlay => 'Відтворити';

  @override
  String get coreClose => 'Закрити';

  @override
  String get coreBack => 'Назад';

  @override
  String get coreSettings => 'Налаштування';

  @override
  String get coreTurnOn => 'Увімкнути';

  @override
  String get corePlacementLabel =>
      'Телефон на матраці біля подушки, екраном донизу';

  @override
  String get coreTabTonight => 'Сьогодні';

  @override
  String get coreTabJournal => 'Журнал';

  @override
  String get coreTabInsights => 'Аналіз';

  @override
  String get coreTabSounds => 'Звуки';

  @override
  String get coreScoreNone => 'Без оцінки.';

  @override
  String coreScoreNoneReason(String reason) {
    return 'Без оцінки. $reason';
  }

  @override
  String coreScore(int score) {
    return 'Оцінка $score';
  }

  @override
  String coreScoreWord(int score, String word) {
    return 'Оцінка $score, $word';
  }

  @override
  String get coreSounds => 'Звуки';

  @override
  String get coreSoundsNone => 'Звуки: немає';

  @override
  String coreSoundsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Звуки: $count за ніч',
      many: 'Звуки: $count за ніч',
      few: 'Звуки: $count за ніч',
      one: 'Звуки: $count за ніч',
    );
    return '$_temp0';
  }

  @override
  String get corePlayMusic => 'Увімкнути музику';

  @override
  String get coreMuteMusic => 'Вимкнути музику';

  @override
  String coreProgressSteps(int done, int steps) {
    return '$done з $steps';
  }

  @override
  String get coreMetricNoValue => 'немає значення';

  @override
  String get coreMetricBetter => 'краще';

  @override
  String get coreMetricWorse => 'гірше';

  @override
  String get coreHours => 'Години';

  @override
  String get coreMinutes => 'Хвилини';

  @override
  String get coreHoursUnit => 'год';

  @override
  String get coreMinutesUnit => 'хв';

  @override
  String get coreAmPm => 'AM чи PM';

  @override
  String get coreMoodAwful => 'Жахливо';

  @override
  String get coreMoodPoor => 'Погано';

  @override
  String get coreMoodOkay => 'Нормально';

  @override
  String get coreMoodGood => 'Добре';

  @override
  String get coreMoodGreat => 'Чудово';

  @override
  String get coreMoodLabel => 'Як почуваєшся';

  @override
  String coreTimeRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get coreDeleteNightTitle => 'Видалити цю ніч?';

  @override
  String coreDeleteNightMessage(String day, String times) {
    return '$day, $times. Її не можна буде повернути.';
  }

  @override
  String get coreDeleteNight => 'Видалити ніч';

  @override
  String get coreKeepIt => 'Залишити';

  @override
  String coreSunsetAt(String time) {
    return 'захід $time';
  }

  @override
  String coreSunriseAt(String time) {
    return 'схід $time';
  }

  @override
  String coreBpm(int bpm) {
    return '$bpm уд/хв';
  }

  @override
  String get coreSunset => 'Захід сонця';

  @override
  String get coreSunrise => 'Схід сонця';

  @override
  String coreSunsetTime(String time) {
    return 'Захід сонця $time';
  }

  @override
  String coreSunriseTime(String time) {
    return 'Схід сонця $time';
  }

  @override
  String get corePuffIdle => 'Puff, спокійний';

  @override
  String get corePuffSleepy => 'Puff, сонний';

  @override
  String get corePuffAsleep => 'Puff, спить';

  @override
  String get corePuffWaking => 'Puff, прокидається';

  @override
  String get corePuffHappy => 'Puff, щасливий';

  @override
  String get corePuffConcerned => 'Puff, стурбований';

  @override
  String get corePuffCelebrating => 'Puff, святкує';

  @override
  String get coreSleepWaveWaves =>
      'Сон накочується хвилями, приблизно кожні 90 хвилин.';

  @override
  String get coreSleepWaveLightDeep =>
      'Легкий, потім глибокий, потім знову легкий.';

  @override
  String get coreSleepWaveHeavy =>
      'Важко саме тоді, коли прокидаєшся з глибокого сну.';

  @override
  String coreSleepWaveWakeUpBy(String time) {
    return 'Ти прокидаєшся до $time. Ніч тече далі.';
  }

  @override
  String coreSleepWaveValley(String time) {
    return 'Звичайний будильник о $time влучив би в глибоку западину.';
  }

  @override
  String coreSleepWaveWaits(String time) {
    return 'Від $time він чекає на твій найлегший момент.';
  }

  @override
  String get coreSleepWaveEarly =>
      'Трохи раніше, у легкому сні: кращий ранок, а не втрачений сон.';

  @override
  String get coreSleepWaveWhatIf => 'А ЩО ЯКБИ';

  @override
  String coreSleepWavePlain(String time) {
    return 'Звичайний будильник о $time: розбитість';
  }

  @override
  String get coreSleepWavePlainAlarm => 'звичайний будильник';

  @override
  String coreSleepWaveWakeBy(String time) {
    return 'Підйом до $time';
  }

  @override
  String get coreSleepWaveLight => 'легкий';

  @override
  String get coreSleepWaveDeep => 'глибокий';

  @override
  String get coreSleepWaveCycle => 'близько 90 хв';

  @override
  String get coreTourPhoneRests => 'Телефон лежить на матраці біля подушки.';

  @override
  String get coreTourFeelsBreathing =>
      'Він відчуває твоє рівне дихання й легкі рухи.';

  @override
  String get coreTourBecomeStages =>
      'З них складаються фази сну: легкий, глибокий, неспання.';

  @override
  String get coreTourMicrophone => 'Мікрофон теж слухає ніч.';

  @override
  String get coreTourSoundsKinds => 'Хропіння, кашель, кілька слів уві сні.';

  @override
  String get coreTourEachLands => 'Кожен звук лягає на твою ніч у свій час.';

  @override
  String get coreTourBreathing => 'Дихання, рухи';

  @override
  String get coreTourStages => 'Фази';

  @override
  String get coreTapToSkip => 'Торкнись, щоб пропустити';

  @override
  String get coreTourNightTitle => 'Ніч, п’ятниця';

  @override
  String get coreTourScoreWord => 'Добре';

  @override
  String get coreTourSource => 'Телефон · фази приблизні';

  @override
  String get coreTourHowWeMeasure => 'Як ми вимірюємо';

  @override
  String coreTourInBed(String duration) {
    return '$duration у ліжку';
  }

  @override
  String coreClips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count запису',
      many: '$count записів',
      few: '$count записи',
      one: '$count запис',
    );
    return '$_temp0';
  }

  @override
  String get coreTourTimeAsleep => 'Час сну';

  @override
  String get coreTourFellAsleepIn => 'Засинання';

  @override
  String get coreTourEfficiency => 'Ефективність';

  @override
  String get coreTourWokeUp => 'Пробудження';

  @override
  String coreTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count разу',
      many: '$count разів',
      few: '$count рази',
      one: '$count раз',
    );
    return '$_temp0';
  }

  @override
  String get coreSkip => 'Пропустити';

  @override
  String get coreAllSounds => 'Усі звуки';

  @override
  String get coreOrbCloseLevel => 'Закрити гучність';

  @override
  String get coreOrbSetLevel => 'Налаштувати гучність';

  @override
  String coreOrbDownloading(String name) {
    return '$name, завантажується';
  }

  @override
  String coreOrbInMix(String name) {
    return '$name, у твоєму міксі';
  }

  @override
  String coreOrbNotInMix(String name) {
    return '$name, не в міксі';
  }

  @override
  String coreOrbVolume(String name) {
    return '$name, гучність';
  }

  @override
  String get coreHowOften => 'Як часто';

  @override
  String coreHowOftenOf(int n, int count) {
    return 'Як часто, $n з $count';
  }

  @override
  String get feedbackTitle => 'Допомога й відгуки';

  @override
  String get feedbackMessage => 'Повідомлення';

  @override
  String get feedbackMessageHint =>
      'Розкажи, що сталося або чого тобі хочеться…';

  @override
  String get feedbackEmail => 'Email для відповіді';

  @override
  String get feedbackNote =>
      'Ми додаємо версію застосунку, пристрій і ID акаунта, щоб допомогти швидше.';

  @override
  String get feedbackSend => 'Надіслати';

  @override
  String get feedbackSent => 'Дякуємо! Твоє повідомлення вже в дорозі.';

  @override
  String get feedbackFailed =>
      'Не вдалося надіслати повідомлення. Спробуй ще раз.';

  @override
  String get feedbackOffline => 'Немає з’єднання з інтернетом';

  @override
  String get feedbackEmptyMessage => 'Спершу напиши повідомлення';

  @override
  String get feedbackBadEmail =>
      'Введи правильний email або залиш поле порожнім';

  @override
  String get feedbackEmailHint => 'ty@example.com';

  @override
  String formatMinutes(int minutes) {
    return '$minutes хв';
  }

  @override
  String formatHours(int hours) {
    return '$hours год';
  }

  @override
  String formatHoursMinutes(int hours, int minutes) {
    return '$hours год $minutes хв';
  }

  @override
  String get gateUpdateRequiredTitle => 'Час оновитися';

  @override
  String get gateUpdateRequiredMessage =>
      'Ця версія GoodNight більше не підтримується. Онови застосунок, щоб і далі відстежувати ночі.';

  @override
  String get gateUpdate => 'Оновити';

  @override
  String get gateMaintenanceTitle => 'Технічні роботи';

  @override
  String get gateMaintenanceMessage =>
      'Ми дещо покращуємо. Спробуй ще раз трохи згодом.';

  @override
  String get gateTryAgain => 'Спробувати ще';

  @override
  String get gateChecking => 'Перевіряємо';

  @override
  String get gateUpdateAvailableTitle => 'Готова нова версія';

  @override
  String get gateUpdateAvailableMessage =>
      'Онови GoodNight, щоб отримати свіжі виправлення й покращення.';

  @override
  String get gateLater => 'Пізніше';

  @override
  String get hapticsNotSaved => 'Не вдалося зберегти вібровідгук.';

  @override
  String get hapticsTitle => 'Вібровідгук';

  @override
  String get hapticsSubtitle => 'Легкі дотики у важливі моменти';

  @override
  String healthNotReached(String source) {
    return 'Не вдалося з’єднатися з $source.';
  }

  @override
  String get healthRowSubtitle => 'Ночі з твого годинника';

  @override
  String get healthNotInstalled => 'Не встановлено';

  @override
  String get healthOff => 'Вимк.';

  @override
  String get healthNoData => 'Даних ще немає';

  @override
  String get healthReading => 'Читаємо';

  @override
  String get healthOpenHealthApp => 'Відкрити «Здоров’я»';

  @override
  String get healthOpenHealthConnect => 'Відкрити Health Connect';

  @override
  String get healthReadsSleep => 'Сон і його фази';

  @override
  String get healthReadsHeart => 'Пульс і ВСР';

  @override
  String get healthReadsBreathing => 'Частота дихання й кисень у крові';

  @override
  String get healthReadsTemperature => 'Температура зап’ястя';

  @override
  String get healthReadsActivity => 'Кроки й тренування';

  @override
  String get healthOnlyReadsHealth =>
      'GoodNight лише читає. Він ніколи не записує в «Здоров’я».';

  @override
  String get healthOnlyReadsHealthConnect =>
      'GoodNight лише читає. Він ніколи не записує в Health Connect.';

  @override
  String get healthConnectNotInstalled =>
      'Health Connect ще немає на цьому телефоні.';

  @override
  String get healthGetHealthConnect => 'Встановити Health Connect';

  @override
  String get healthNothingFromHealth => 'Із «Здоров’я» ще нічого не надійшло.';

  @override
  String get healthNothingFromHealthConnect =>
      'Із Health Connect ще нічого не надійшло.';

  @override
  String get healthNoDataIos =>
      'iOS не повідомляє застосункам, які дозволи ти надав. Якщо доступ до сну надано, наступна ніч із годинника з’явиться тут уранці. Якщо нічого не надходить, увімкни GoodNight у застосунку «Здоров’я».';

  @override
  String get healthNoDataAndroid =>
      'Якщо застосунок твого годинника записує сон у Health Connect, його наступна ніч з’явиться тут уранці.';

  @override
  String get healthOffMessage =>
      'Ночі з твого годинника надходять щоранку разом із фазами, а з ними:';

  @override
  String healthConnect(String source) {
    return 'Під’єднати $source';
  }

  @override
  String get healthIosAsksNext => 'Далі запитає iOS.';

  @override
  String get healthHealthConnectAsksNext => 'Далі запитає Health Connect.';

  @override
  String healthLastNight(String source) {
    return 'Минула ніч із $source.';
  }

  @override
  String healthLastNightReadAt(String source, String time) {
    return 'Минула ніч із $source, прочитано о $time.';
  }

  @override
  String get insightsTitle => 'Аналіз';

  @override
  String get insightsFailedTitle => 'Не вдалося відкрити ночі';

  @override
  String get insightsFailedMessage => 'На цьому телефоні щось пішло не так.';

  @override
  String get insightsTryAgain => 'Спробувати ще';

  @override
  String get insightsWeek => 'Тиждень';

  @override
  String get insightsMonth => 'Місяць';

  @override
  String get insightsPreviousWeek => 'Попередній тиждень';

  @override
  String get insightsPreviousMonth => 'Попередній місяць';

  @override
  String get insightsNextWeek => 'Наступний тиждень';

  @override
  String get insightsNextMonth => 'Наступний місяць';

  @override
  String insightsPeriodSameMonth(int firstDay, String last) {
    return '$firstDay – $last';
  }

  @override
  String insightsPeriod(String first, String last) {
    return '$first – $last';
  }

  @override
  String insightsPeriodAcrossYears(
    String first,
    int firstYear,
    String last,
    int lastYear,
  ) {
    return '$first $firstYear – $last $lastYear';
  }

  @override
  String insightsNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ночі',
      many: '$count ночей',
      few: '$count ночі',
      one: '$count ніч',
    );
    return '$_temp0';
  }

  @override
  String insightsPeriodNightsAgainst(int count, String period) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ночі',
      many: '$count ночей',
      few: '$count ночі',
      one: '$count ніч',
    );
    return '$_temp0 · порівняно з $period';
  }

  @override
  String insightsNightsToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ще $count ночі',
      many: 'Ще $count ночей',
      few: 'Ще $count ночі',
      one: 'Ще $count ніч',
    );
    return '$_temp0';
  }

  @override
  String insightsFewNightsWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Лише $count ночі цього тижня',
      many: 'Лише $count ночей цього тижня',
      few: 'Лише $count ночі цього тижня',
      one: 'Лише $count ніч цього тижня',
      zero: 'Цього тижня ночей немає',
    );
    return '$_temp0';
  }

  @override
  String insightsFewNightsMonth(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Лише $count ночі цього місяця',
      many: 'Лише $count ночей цього місяця',
      few: 'Лише $count ночі цього місяця',
      one: 'Лише $count ніч цього місяця',
      zero: 'Цього місяця ночей немає',
    );
    return '$_temp0';
  }

  @override
  String get insightsFirstWeekMessage =>
      'Твій перший тиждень з’явиться тут після трьох ночей.';

  @override
  String get insightsFirstMonthMessage =>
      'Твій перший місяць з’явиться тут після трьох ночей.';

  @override
  String get insightsWeekNeedsNights =>
      'Щоб показати тиждень, потрібно три ночі.';

  @override
  String get insightsMonthNeedsNights =>
      'Щоб показати місяць, потрібно три ночі.';

  @override
  String get insightsScore => 'Оцінка';

  @override
  String get insightsAverage => 'середнє';

  @override
  String get insightsTimeAsleep => 'Час сну';

  @override
  String get insightsScoreSemantic => 'Оцінка за кожну ніч';

  @override
  String insightsScoreSemanticAverage(int average) {
    return 'Оцінка за кожну ніч, у середньому $average';
  }

  @override
  String get insightsTimeAsleepSemantic =>
      'Час сну за кожну ніч порівняно з метою';

  @override
  String get insightsScoreSameWeek => 'Як і минулого тижня';

  @override
  String get insightsScoreSameMonth => 'Як і минулого місяця';

  @override
  String insightsScoreChangeWeek(String change) {
    return '$change порівняно з минулим тижнем';
  }

  @override
  String insightsScoreChangeMonth(String change) {
    return '$change порівняно з минулим місяцем';
  }

  @override
  String get insightsGoalExact => 'точно за метою';

  @override
  String insightsGoalUnder(String distance, String goal) {
    return 'на $distance менше за мету $goal';
  }

  @override
  String insightsGoalOver(String distance, String goal) {
    return 'на $distance більше за мету $goal';
  }

  @override
  String insightsGoalReached(int reached, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ночі',
      many: '$count ночей',
      few: '$count ночей',
      one: '$count ночі',
    );
    return 'Мети досягли $reached з $_temp0.';
  }

  @override
  String get insightsBedAndWake => 'Відбій і підйом';

  @override
  String insightsTargets(String bed, String wake) {
    return 'цілі $bed – $wake';
  }

  @override
  String insightsClockRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get insightsOnAverage => 'у середньому';

  @override
  String insightsBedWakeSemantic(String bed, String wake) {
    return 'Час відбою й підйому за кожну ніч, у середньому з $bed до $wake';
  }

  @override
  String get insightsSunTitle => 'Відбій, підйом і сонце';

  @override
  String insightsDaylightLength(String length) {
    return 'Світловий день $length';
  }

  @override
  String insightsSunSemantic(String sunset, String sunrise) {
    return 'Час відбою й підйому за кожну ніч порівняно зі світловим днем, захід $sunset, схід $sunrise';
  }

  @override
  String get insightsAsleep => 'Сон';

  @override
  String get insightsDaylight => 'Світловий день';

  @override
  String get insightsWakeAroundSunrise => 'Ти прокидаєшся близько світанку.';

  @override
  String insightsWakeBeforeSunrise(String duration) {
    return 'Ти прокидаєшся приблизно за $duration до світанку.';
  }

  @override
  String insightsWakeAfterSunrise(String duration) {
    return 'Ти прокидаєшся приблизно через $duration після світанку.';
  }

  @override
  String insightsDaysAsLong(String day) {
    return 'Дні такі ж довгі, як $day.';
  }

  @override
  String insightsDaysShorter(String duration, String day) {
    return 'Дні на $duration коротші, ніж $day.';
  }

  @override
  String insightsDaysLonger(String duration, String day) {
    return 'Дні на $duration довші, ніж $day.';
  }

  @override
  String insightsDayInYear(String day, int year) {
    return '$day $year';
  }

  @override
  String get insightsRegularity => 'Регулярність';

  @override
  String get insightsBedSpread => 'Розкид часу відбою';

  @override
  String get insightsWakeSpread => 'Розкид часу підйому';

  @override
  String insightsSpreadValue(String duration) {
    return '± $duration';
  }

  @override
  String get insightsSpreadSame => 'Так само стабільно';

  @override
  String insightsSpreadSteadier(String duration) {
    return 'На $duration стабільніше';
  }

  @override
  String insightsSpreadLessSteady(String duration) {
    return 'На $duration менш стабільно';
  }

  @override
  String get insightsSpreadNote =>
      'Наскільки звичайна ніч відхиляється від твого середнього часу.';

  @override
  String get insightsStages => 'Фази';

  @override
  String insightsStagesNote(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ночі',
      many: '$count ночей',
      few: '$count ночі',
      one: '$count ніч',
    );
    return '$_temp0 · середня ніч';
  }

  @override
  String get insightsSleepDebt => 'Борг сну';

  @override
  String get insightsDebtLastDays => 'останні 14 днів';

  @override
  String get insightsDebtOverLastDays => 'за останні 14 днів';

  @override
  String get insightsDebtOverTheseDays => 'за ці 14 днів';

  @override
  String insightsDebtSemanticLastDays(String debt) {
    return 'Борг сну за останні 14 днів: $debt';
  }

  @override
  String insightsDebtSemanticPeriod(String period, String debt) {
    return 'Борг сну за $period: $debt';
  }

  @override
  String insightsDebtNote(String goal) {
    return 'Кожна ніч менше $goal збільшує його; кожна ніч понад це трохи повертає.';
  }

  @override
  String get insightsFactors => 'Чинники';

  @override
  String get insightsLast90Days => 'останні 90 днів';

  @override
  String get insightsFactorsWaiting =>
      'Чинник з’явиться, коли за останні 90 днів набереться 5 ночей із ним і 5 без нього.';

  @override
  String get insightsFactorsIntro =>
      'Твої ночі з кожним чинником порівняно з ночами без нього. Не причина, лише те, що було.';

  @override
  String get insightsFactorBarsScore =>
      'Стовпці: оцінка в ці ночі порівняно з ночами без чинника. Торкнись, щоб прочитати.';

  @override
  String get insightsFactorBarsTimeAsleep =>
      'Стовпці: хвилини сну в ці ночі порівняно з ночами без чинника. Торкнись, щоб прочитати.';

  @override
  String get insightsFactorActiveDay => 'Активний день';

  @override
  String get insightsFactorWorkout => 'Тренування';

  @override
  String get insightsFactorLateWorkout => 'Пізнє тренування';

  @override
  String get insightsTagCaffeineLate => 'Пізній кофеїн';

  @override
  String get insightsTagAlcohol => 'Алкоголь';

  @override
  String get insightsTagLateMeal => 'Пізня вечеря';

  @override
  String get insightsTagExercise => 'Спорт';

  @override
  String get insightsTagStress => 'Стрес';

  @override
  String get insightsTagScreenInBed => 'Екран у ліжку';

  @override
  String get insightsTagNap => 'Денний сон';

  @override
  String get insightsTagUnwell => 'Нездужання';

  @override
  String get insightsTagInSentenceCaffeineLate => 'пізній кофеїн';

  @override
  String get insightsTagInSentenceAlcohol => 'алкоголь';

  @override
  String get insightsTagInSentenceLateMeal => 'пізня вечеря';

  @override
  String get insightsTagInSentenceExercise => 'спорт';

  @override
  String get insightsTagInSentenceStress => 'стрес';

  @override
  String get insightsTagInSentenceScreenInBed => 'екран у ліжку';

  @override
  String get insightsTagInSentenceNap => 'денний сон';

  @override
  String get insightsTagInSentenceUnwell => 'нездужання';

  @override
  String get insightsNightsWithCaffeineLate => 'з пізнім кофеїном';

  @override
  String get insightsNightsWithAlcohol => 'з алкоголем';

  @override
  String get insightsNightsWithLateMeal => 'з пізньою вечерею';

  @override
  String get insightsNightsWithExercise => 'зі спортом';

  @override
  String get insightsNightsWithStress => 'зі стресом';

  @override
  String get insightsNightsWithScreenInBed => 'з екраном у ліжку';

  @override
  String get insightsNightsAfterNap => 'після денного сну';

  @override
  String get insightsNightsWhenUnwell => 'під час нездужання';

  @override
  String get insightsNightsAfterActiveDay => 'після активного дня';

  @override
  String get insightsNightsAfterWorkout => 'після тренування';

  @override
  String get insightsNightsAfterLateWorkout => 'після пізнього тренування';

  @override
  String insightsFactorSentence(
    int count,
    String nights,
    String score,
    int points,
    String slept,
    String duration,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ночі',
      many: '$count ночей',
      few: '$count ночі',
      one: '$count ніч',
    );
    String _temp1 = intl.Intl.selectLogic(score, {
      'lower': 'твоя оцінка була на $points нижчою',
      'higher': 'твоя оцінка була на $points вищою',
      'other': 'твоя оцінка не змінилася',
    });
    String _temp2 = intl.Intl.selectLogic(slept, {
      'less': 'сну було на $duration менше',
      'more': 'сну було на $duration більше',
      'other': 'сну було стільки ж',
    });
    return 'За $_temp0 $nights $_temp1, а $_temp2.';
  }

  @override
  String insightsFactorSentenceFromSource(
    int count,
    String nights,
    String score,
    int points,
    String slept,
    String duration,
    String source,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ночі',
      many: '$count ночей',
      few: '$count ночі',
      one: '$count ніч',
    );
    String _temp1 = intl.Intl.selectLogic(score, {
      'lower': 'твоя оцінка була на $points нижчою',
      'higher': 'твоя оцінка була на $points вищою',
      'other': 'твоя оцінка не змінилася',
    });
    String _temp2 = intl.Intl.selectLogic(slept, {
      'less': 'сну було на $duration менше',
      'more': 'сну було на $duration більше',
      'other': 'сну було стільки ж',
    });
    return 'Дані з $source. За $_temp0 $nights $_temp1, а $_temp2.';
  }

  @override
  String insightsFactorProgressWith(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total ночі',
      many: '$total ночей',
      few: '$total ночей',
      one: '$total ночі',
    );
    return '$count з $_temp0 із ним';
  }

  @override
  String insightsFactorProgressWithout(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total ночі',
      many: '$total ночей',
      few: '$total ночей',
      one: '$total ночі',
    );
    return '$count з $_temp0 без нього';
  }

  @override
  String insightsGatheringOne(String first) {
    return '$first ще збирає ночі.';
  }

  @override
  String insightsGatheringTwo(String first, String second) {
    return '$first і $second ще збирають ночі.';
  }

  @override
  String insightsGatheringMore(String first, String second, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count мітки',
      many: '$count міток',
      few: '$count мітки',
      one: '$count мітка',
    );
    return '$first, $second та ще $_temp0 поки збирають ночі.';
  }

  @override
  String get journalTitle => 'Журнал';

  @override
  String get journalAddNight => 'Додати ніч';

  @override
  String get journalDeleteFailed => 'Не вдалося видалити ніч. Спробуй ще раз.';

  @override
  String get journalLoadFailedTitle => 'Не вдалося відкрити ночі';

  @override
  String get journalLoadFailedMessage => 'На цьому телефоні щось пішло не так.';

  @override
  String get journalTryAgain => 'Спробувати ще';

  @override
  String get journalEmptyTitle => 'Ще немає ночей';

  @override
  String get journalEmptyMessage =>
      'Твої ночі збиратимуться тут, щоранку по одній.';

  @override
  String journalMonthAverages(int score, String duration) {
    return 'Сер. $score · $duration';
  }

  @override
  String get journalDelete => 'Видалити';

  @override
  String get journalManual => 'Вручну';

  @override
  String get journalEditNight => 'Змінити ніч';

  @override
  String get journalAddNightMessage =>
      'Час відбою й підйому дає часткову оцінку.';

  @override
  String get journalEditNightMessage => 'Додано тобою · часткова оцінка';

  @override
  String get journalSave => 'Зберегти';

  @override
  String get journalDeleteNight => 'Видалити ніч';

  @override
  String get journalWakeNotAfterBed => 'Підйом має бути пізніше за відбій';

  @override
  String journalTooLong(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Ніч може тривати щонайбільше $hours години',
      many: 'Ніч може тривати щонайбільше $hours годин',
      few: 'Ніч може тривати щонайбільше $hours години',
      one: 'Ніч може тривати щонайбільше $hours годину',
    );
    return '$_temp0';
  }

  @override
  String get journalInFuture => 'Ця ніч ще не закінчилася';

  @override
  String get journalWokeUpOn => 'День пробудження';

  @override
  String journalDayTaken(String day) {
    return 'У тебе вже є ніч $day';
  }

  @override
  String get journalOpenIt => 'Відкрити';

  @override
  String get journalBedTime => 'Відбій';

  @override
  String get journalWakeTime => 'Підйом';

  @override
  String journalInBed(String duration) {
    return '$duration у ліжку';
  }

  @override
  String get journalSaveFailed => 'Не вдалося зберегти ніч. Спробуй ще раз.';

  @override
  String get journalWokeUpOnMessage => 'Ніч належить дню твого пробудження.';

  @override
  String get journalDone => 'Готово';

  @override
  String get journalToday => 'Сьогодні';

  @override
  String get journalYesterday => 'Учора';

  @override
  String get languageTitle => 'Мова';

  @override
  String get languagePhone => 'Мова телефона';

  @override
  String languagePhoneNow(String language) {
    return 'Мова телефона ($language)';
  }

  @override
  String get languageSaveFailed => 'Не вдалося зберегти мову.';

  @override
  String get nightTagCaffeineLate => 'Пізній кофеїн';

  @override
  String get nightTagAlcohol => 'Алкоголь';

  @override
  String get nightTagLateMeal => 'Пізня вечеря';

  @override
  String get nightTagExercise => 'Спорт';

  @override
  String get nightTagStress => 'Стрес';

  @override
  String get nightTagScreenInBed => 'Екран у ліжку';

  @override
  String get nightTagNap => 'Денний сон';

  @override
  String get nightTagUnwell => 'Нездужання';

  @override
  String get nightTargetsReadFailed => 'Не вдалося прочитати твої цілі сну.';

  @override
  String get nightTargetsSaveFailed => 'Не вдалося зберегти твої цілі сну.';

  @override
  String get nightSettingsSection => 'Сон';

  @override
  String get nightSleepGoal => 'Мета сну';

  @override
  String get nightWakeUpBy => 'Підйом до';

  @override
  String nightWakeOutOfRange(String earliest, String latest) {
    return 'Підйом має бути між $earliest і $latest.';
  }

  @override
  String nightGoalTooLong(String longest) {
    return 'Мета сну — не більше $longest.';
  }

  @override
  String get nightBed => 'Відбій';

  @override
  String get nightBedSubtitle => 'За твоєю метою та розумним вікном';

  @override
  String get nightSave => 'Зберегти';

  @override
  String nightActivityWakeUpBy(String time) {
    return 'Підйом до $time';
  }

  @override
  String nightActivitySmartFrom(String time) {
    return 'Розумне вікно з $time';
  }

  @override
  String get nightActivitySnoozed => 'Відкладено';

  @override
  String nightActivityRingsAgainAt(String time) {
    return 'Знову о $time';
  }

  @override
  String get nightActivityGoodMorning => 'Доброго ранку';

  @override
  String nightActivityWakeUpByRangAt(String wake, String rang) {
    return 'Підйом до $wake · дзвонив о $rang';
  }

  @override
  String get nightActivityTapToEnd => 'Торкнись, щоб завершити ніч';

  @override
  String nightActivitySnooze(String duration) {
    return 'Відкласти на $duration';
  }

  @override
  String get nightActivityStop => 'Стоп';

  @override
  String get onboardingContinue => 'Далі';

  @override
  String get onboardingNotNow => 'Не зараз';

  @override
  String get onboardingTryAgain => 'Спробувати ще';

  @override
  String get onboardingSave => 'Зберегти';

  @override
  String get onboardingBack => 'Назад';

  @override
  String get onboardingHaveAccount => 'У мене вже є акаунт';

  @override
  String onboardingSystemAsksNext(String system) {
    return 'Далі запитає $system.';
  }

  @override
  String get onboardingStoreAppleHealth => 'Apple Health';

  @override
  String get onboardingStoreHealthApp => 'Здоров’я';

  @override
  String get onboardingStoreHealthConnect => 'Health Connect';

  @override
  String get onboardingFinishSignInFailed => 'Не вдалося завершити вхід.';

  @override
  String get onboardingWelcomeTitle => 'Сон, виміряний дбайливо';

  @override
  String get onboardingWelcomeBody =>
      'Puff пізнаватиме твої ночі разом із тобою. Кілька запитань — і починаєш уже сьогодні.';

  @override
  String get onboardingWelcomeStart => 'Почати';

  @override
  String get onboardingReasonsTitle => 'Що привело тебе сюди?';

  @override
  String get onboardingReasonsSubtitle =>
      'Обери все, що підходить. На цьому побудуємо твій план.';

  @override
  String get onboardingReasonFallingAsleep => 'Засинання';

  @override
  String get onboardingReasonSleepingThrough => 'Спати всю ніч без пробуджень';

  @override
  String get onboardingReasonWakingRested => 'Бадьорі пробудження';

  @override
  String get onboardingReasonUnderstandingSleep => 'Зрозуміти свій сон';

  @override
  String get onboardingReasonSnoring => 'Хропіння';

  @override
  String get onboardingFactorsTitle => 'Що впливає на твій сон?';

  @override
  String get onboardingFactorsSubtitle =>
      'Обери все, що стосується тебе. З цього почнуться поради й те, що слухатиме Puff.';

  @override
  String get onboardingFactorStress => 'Стрес';

  @override
  String get onboardingFactorSnoring => 'Хропіння';

  @override
  String get onboardingFactorLateScreens => 'Екрани допізна';

  @override
  String get onboardingFactorIrregularSchedule => 'Нерегулярний графік';

  @override
  String get onboardingFactorRacingThoughts => 'Нав’язливі думки';

  @override
  String get onboardingFactorTemperature => 'Температура';

  @override
  String get onboardingFactorPartner => 'Партнер';

  @override
  String get onboardingFactorChildren => 'Діти';

  @override
  String get onboardingFactorPet => 'Тварина';

  @override
  String get onboardingFactorNoise => 'Шум';

  @override
  String get onboardingFactorBathroomBreaks => 'Походи в туалет';

  @override
  String get onboardingFactorCaffeine => 'Кофеїн';

  @override
  String get onboardingFactorAlcohol => 'Алкоголь';

  @override
  String get onboardingSexTitle => 'Твоя стать?';

  @override
  String get onboardingSexSubtitle =>
      'Сон змінюється протягом життя по-різному. Це лише уточнює твій аналіз.';

  @override
  String get onboardingSexFemale => 'Жіноча';

  @override
  String get onboardingSexMale => 'Чоловіча';

  @override
  String get onboardingSexNotSaid => 'Не вказувати';

  @override
  String get onboardingAgeTitle => 'Скільки тобі років?';

  @override
  String get onboardingAgeSubtitle => 'Потреба у сні змінюється з віком.';

  @override
  String onboardingAgeUnit(int age) {
    String _temp0 = intl.Intl.pluralLogic(
      age,
      locale: localeName,
      other: 'року',
      many: 'років',
      few: 'роки',
      one: 'рік',
    );
    return '$_temp0';
  }

  @override
  String get onboardingAgeNotSaid => 'Не вказувати';

  @override
  String get onboardingConsentTitle => 'Твої дані про сон';

  @override
  String get onboardingConsentProcessTitle => 'Що ми обробляємо';

  @override
  String onboardingConsentProcessBody(String store) {
    return 'Як ти рухаєшся і як звучить твоя кімната вночі, твої відповіді та, якщо дозволиш, $store.';
  }

  @override
  String get onboardingConsentWhereTitle => 'Куди це йде';

  @override
  String get onboardingConsentWhereBody =>
      'Кожна ніч зберігається у твоєму акаунті й допомагає навчати модель сну GoodNight. Для навчання передаються й короткі записи нічних звуків, навіть якщо вимкнути «Зберігати записи», і технічні нотатки: наприклад, коли застосунок був відкритий або відтворював звук, переривання на кшталт дзвінків і гучність телефона.';

  @override
  String get onboardingConsentAnalyticsTitle =>
      'Аналітику та звіти про збої увімкнено';

  @override
  String onboardingConsentAnalyticsBody(String store) {
    return 'Прив’язані до випадкового ID, а не до імені. Погоджуючись, ти додаєш і результати ночей, які вимірює телефон, і джерело кожної ночі, але ніколи значення з $store чи записи. Їх можна вимкнути в Налаштуваннях.';
  }

  @override
  String get onboardingConsentAgree => 'Погодитися й продовжити';

  @override
  String get onboardingConsentPolicy => 'Прочитати політику конфіденційності';

  @override
  String get onboardingConsentReadOn => 'Читати далі';

  @override
  String get onboardingConsentNotReady =>
      'Ще не час? Твої відповіді залишаються на цьому телефоні, доки не погодишся.';

  @override
  String get onboardingConsentFailed =>
      'Не вдалося зберегти згоду. Спробуй ще раз.';

  @override
  String get onboardingHealthPastTitle => 'Твої минулі ночі';

  @override
  String onboardingHealthPastBody(String store) {
    return 'GoodNight прочитає ночі, які вже є в $store, і твій план почнеться з них.';
  }

  @override
  String get onboardingHealthStagesTitle => 'Фази з годинника';

  @override
  String get onboardingHealthStagesBodyApple =>
      'Спи з Apple Watch — і додадуться фази та пульс.';

  @override
  String get onboardingHealthStagesBodyAndroid =>
      'Спи з годинником чи браслетом — і додадуться фази та пульс.';

  @override
  String get onboardingHealthReadOnlyTitle => 'Лише читання';

  @override
  String get onboardingHealthReadOnlyBody =>
      'Немає годинника? GoodNight працює і без нього.';

  @override
  String onboardingHealthAllow(String store) {
    return 'Дозволити $store';
  }

  @override
  String get onboardingSleepSoFarTitle => 'Твій сон досі';

  @override
  String onboardingSleepSoFarSubtitle(String store) {
    return 'З $store. Торкнись часу, щоб змінити.';
  }

  @override
  String get onboardingSleepSoFarConfirm => 'Усе правильно';

  @override
  String get onboardingUsualSleepTitle => 'Коли ти зазвичай спиш?';

  @override
  String get onboardingUsualSleepSubtitle => 'Це можна змінити будь-коли.';

  @override
  String onboardingNoHistory(String store) {
    return 'У $store ще немає історії сну, тож почни зі свого звичного часу.';
  }

  @override
  String get onboardingBedTime => 'Відбій';

  @override
  String get onboardingWakeTime => 'Підйом';

  @override
  String onboardingGoalLine(String goal) {
    return '$goal сну · твоя мета';
  }

  @override
  String get onboardingGoalNote => 'Її можна змінити в Налаштуваннях.';

  @override
  String onboardingHealthNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Твої $count останньої ночі',
      many: 'Твої $count останніх ночей',
      few: 'Твої $count останні ночі',
      one: 'Твоя $count остання ніч',
    );
    return '$_temp0';
  }

  @override
  String onboardingHealthSource(String store, String source) {
    return '$store · $source';
  }

  @override
  String get onboardingInBedOnAverage => 'у ліжку в середньому';

  @override
  String get onboardingUsualBedTime => 'Звичний відбій';

  @override
  String get onboardingUsualWakeTime => 'Звичний підйом';

  @override
  String onboardingChartNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count останньої ночі',
      many: '$count останніх ночей',
      few: '$count останні ночі',
      one: '$count остання ніч',
    );
    return '$_temp0';
  }

  @override
  String onboardingChartSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Час відбою й підйому за $count останньої ночі',
      many: 'Час відбою й підйому за $count останніх ночей',
      few: 'Час відбою й підйому за $count останні ночі',
      one: 'Час відбою й підйому за $count останню ніч',
    );
    return '$_temp0';
  }

  @override
  String onboardingHealthSays(String time) {
    return 'Дані здоров’я: $time. Обери, що ближче до правди.';
  }

  @override
  String onboardingTimeSemantics(String label, String time) {
    return '$label, $time';
  }

  @override
  String get onboardingWatchTitle => 'Ти спиш із годинником?';

  @override
  String onboardingWatchSubtitle(String store) {
    return 'GoodNight читає його дані з $store.';
  }

  @override
  String get onboardingWatchPhoneOnly => 'Ні, лише телефон';

  @override
  String get onboardingWatchApple => 'Apple Watch';

  @override
  String get onboardingWatchOther => 'Інший годинник чи браслет';

  @override
  String get onboardingWatchAny => 'Годинник чи браслет';

  @override
  String get onboardingWatchNote =>
      'З годинником фази беруться з нього, а звуки — з телефона.';

  @override
  String get onboardingTourMorningTitle => 'Щоранку — короткий повтор';

  @override
  String get onboardingTourMorningBody =>
      'Твоя ніч прокручується за кілька секунд, а потім з’являється звіт.';

  @override
  String get onboardingListeningFailed => 'Не вдалося послухати кімнату.';

  @override
  String get onboardingListeningTitle => 'Послухаймо твою кімнату';

  @override
  String get onboardingListeningTryIt =>
      'Спробуй зараз: скажи щось або плесни. Стеж, як росте рівень.';

  @override
  String get onboardingListeningAllow => 'Дозволити мікрофон';

  @override
  String get onboardingListeningRefusedTitle => 'Puff не чує твою кімнату';

  @override
  String get onboardingListeningRefusedBody =>
      'Без мікрофона телефон не чує твої ночі. Дозволити його можна пізніше в Налаштуваннях.';

  @override
  String get onboardingListeningPrompt => 'Кашляни, скажи щось або пошуми.';

  @override
  String get onboardingRoomLevelUnknown => 'Рівень шуму невідомий';

  @override
  String onboardingRoomLevel(int level) {
    String _temp0 = intl.Intl.pluralLogic(
      level,
      locale: localeName,
      other: 'Рівень шуму $level децибела',
      many: 'Рівень шуму $level децибелів',
      few: 'Рівень шуму $level децибели',
      one: 'Рівень шуму $level децибел',
    );
    return '$_temp0';
  }

  @override
  String get onboardingLevelUnknown => '– dB';

  @override
  String onboardingLevel(int level) {
    return '$level dB';
  }

  @override
  String get onboardingOpenSettings => 'Відкрити Налаштування';

  @override
  String onboardingRoomRests(int level) {
    return 'Фон кімнати — $level dB';
  }

  @override
  String get onboardingRoomRestsNote => 'Уночі Puff відзначає все, що гучніше.';

  @override
  String get onboardingAlarmSaveFailed => 'Не вдалося зберегти будильник.';

  @override
  String get onboardingWakeUpBy => 'Підйом до';

  @override
  String onboardingWakeUpBySemantics(String time) {
    return 'Підйом до $time';
  }

  @override
  String get onboardingWindowOff => 'Вимк.';

  @override
  String onboardingAlarmAtWake(String wake) {
    return 'О $wake, навіть у глибокому сні.';
  }

  @override
  String onboardingAlarmBetween(String from, String wake) {
    return 'Між $from і $wake, у твій найлегший момент.';
  }

  @override
  String onboardingBedStays(String bed, String goal) {
    return 'Відбій залишається о $bed для твоїх $goal.';
  }

  @override
  String onboardingBedMoves(String bed, String goal) {
    return 'Відбій зсувається на $bed, щоб сну й далі було $goal.';
  }

  @override
  String onboardingNeverAfter(String wake) {
    return 'Ніколи пізніше $wake.';
  }

  @override
  String get onboardingSetAlarm => 'Поставити будильник';

  @override
  String get onboardingWakeSheetMessage =>
      'Розумне пробудження може задзвонити раніше, але не пізніше.';

  @override
  String onboardingWakeOutOfRange(String earliest, String latest) {
    return 'Підйом має бути між $earliest і $latest.';
  }

  @override
  String onboardingBedOutOfRange(String earliest, String latest) {
    return 'Відбій має бути між $earliest і $latest.';
  }

  @override
  String get onboardingFirstMixTitle => 'Ось що зараз грало.';

  @override
  String get onboardingFirstMixBody =>
      'Зроби його своїм: перетягни звук усередину чи назовні, торкнись, щоб налаштувати гучність. Ти чуєш зміни одразу, і це збережеться як твій перший мікс.';

  @override
  String get onboardingNudgeOff => 'Нагадування вимкнено';

  @override
  String get onboardingNudgeTitle => 'Нагадування перед сном';

  @override
  String onboardingNudgeNoteTitle(String time) {
    return 'Тихе нагадування о $time';
  }

  @override
  String onboardingNudgeLeadHalfHour(String bed) {
    return 'За пів години до відбою о $bed.';
  }

  @override
  String onboardingNudgeLeadHour(String bed) {
    return 'За годину до відбою о $bed.';
  }

  @override
  String onboardingNudgeLeadMinutes(int minutes, String bed) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'За $minutes хвилини до відбою о $bed.',
      many: 'За $minutes хвилин до відбою о $bed.',
      few: 'За $minutes хвилини до відбою о $bed.',
      one: 'За $minutes хвилину до відбою о $bed.',
    );
    return '$_temp0';
  }

  @override
  String get onboardingNudgeOnlyTitle => 'Тільки це';

  @override
  String get onboardingNudgeOnlyBody =>
      'Жодних новин і пропозицій. Лише нагадування, яке ти задаєш.';

  @override
  String get onboardingNudgeChangeTitle => 'Ти керуєш';

  @override
  String get onboardingNudgeChangeBody =>
      'Переміщуй або вимикай його будь-коли в Налаштуваннях.';

  @override
  String get onboardingNudgeAllow => 'Дозволити сповіщення';

  @override
  String get onboardingNudgeDeclined =>
      'Поки без нагадувань. Увімкни будь-коли в Налаштування › Сповіщення.';

  @override
  String get onboardingNudgeOffTitle => 'Сповіщення вимкнено';

  @override
  String onboardingNudgeOffBody(String system, String time) {
    return 'Їх вимкнено на кроці будильника. Увімкни їх у налаштуваннях $system, і нагадування прийде о $time.';
  }

  @override
  String get onboardingNudgeTurnOn => 'Увімкнути';

  @override
  String get onboardingLocationRealTitle => 'Справжнє небо';

  @override
  String get onboardingLocationRealBody =>
      'Сцена «Сьогодні» гасне з твоїм заходом сонця й прокидається з твоїм світанком.';

  @override
  String get onboardingLocationMorningTitle => 'Ранкове світло';

  @override
  String get onboardingLocationMorningBody =>
      'Щоранку ти знатимеш, коли зійшло сонце, щоб рано зловити денне світло.';

  @override
  String get onboardingLocationSeasonsTitle => 'Твої пори року';

  @override
  String get onboardingLocationSeasonsBody =>
      '«Аналіз» показує тривалість твоїх днів поруч зі сном.';

  @override
  String get onboardingLocationFromZone => 'За твоїм часовим поясом';

  @override
  String get onboardingLocationTitle => 'Твоє власне небо';

  @override
  String get onboardingLocationAllow => 'Дозволити геолокацію';

  @override
  String onboardingLocationPrivacy(String system) {
    return 'Лише приблизне місце, і воно залишається на цьому телефоні. Далі запитає $system.';
  }

  @override
  String get onboardingLocationRefused =>
      'Так теж можна. Пізніше в Налаштування › Схід і захід можна ввімкнути геолокацію.';

  @override
  String onboardingLocationRefusedCity(String city) {
    return 'Так теж можна. Схід і захід сонця визначатимуться за твоїм часовим поясом, $city. Пізніше в Налаштування › Схід і захід можна ввімкнути геолокацію.';
  }

  @override
  String onboardingLocationSkyLabel(String month, String dayLength) {
    return '$month · $dayLength';
  }

  @override
  String get onboardingBuildingTitle => 'Створюємо твій план';

  @override
  String get onboardingBuildingBody => 'З твоїх відповідей, крок за кроком.';

  @override
  String get onboardingSeeMyPlan => 'Мій план';

  @override
  String onboardingPlanTargets(String wake, String goal) {
    return 'Підйом $wake, $goal сну';
  }

  @override
  String onboardingPlanTargetsResult(String bed, String lightsOut) {
    return 'відбій о $bed, світло вимкнути до $lightsOut';
  }

  @override
  String onboardingPlanConcernsTwo(String first, String second) {
    return '$first, $second';
  }

  @override
  String onboardingPlanConcernsThree(
    String first,
    String second,
    String third,
  ) {
    return '$first, $second, $third';
  }

  @override
  String onboardingPlanConcernsMore(
    String first,
    String second,
    String third,
    int count,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count',
      many: '$count',
      few: '$count',
      one: '$count',
    );
    return '$first, $second, $third і ще $_temp0';
  }

  @override
  String onboardingPlanConcernsResult(int count, String countWord) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'твій звіт стежить за всіма $countWord',
      many: 'твій звіт стежить за всіма $countWord',
      few: 'твій звіт стежить за всіма $countWord',
      one: 'твій звіт стежить за цим',
      two: 'твій звіт стежить за обома',
    );
    return '$_temp0';
  }

  @override
  String onboardingPlanCountWord(String count) {
    String _temp0 = intl.Intl.selectLogic(count, {
      '3': 'трьома',
      '4': 'чотирма',
      '5': 'п’ятьма',
      '6': 'шістьма',
      '7': 'сімома',
      '8': 'вісьмома',
      '9': 'дев’ятьма',
      '10': 'десятьма',
      'other': '$count',
    });
    return '$_temp0';
  }

  @override
  String onboardingPlanRoomResult(int level) {
    return 'Puff відзначає звуки, гучніші за $level dB';
  }

  @override
  String onboardingPlanWatch(int count, String source) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$source, $count останньої ночі',
      many: '$source, $count останніх ночей',
      few: '$source, $count останні ночі',
      one: '$source, $count остання ніч',
    );
    return '$_temp0';
  }

  @override
  String onboardingPlanWatchAverage(String asleep) {
    return '$asleep у середньому';
  }

  @override
  String onboardingPlanWatchAverageGain(String asleep, String gain) {
    return '$asleep у середньому · ще $gain до мети';
  }

  @override
  String onboardingPlanSunrise(String time) {
    return 'Світанок о $time у тебе';
  }

  @override
  String onboardingPlanSmartWindow(String from, String wake) {
    return 'розумне вікно $from – $wake';
  }

  @override
  String onboardingPlanWakeAt(String wake) {
    return 'підйом о $wake';
  }

  @override
  String get onboardingConcernFallingAsleep => 'засинання';

  @override
  String get onboardingConcernWakingAtNight => 'нічні пробудження';

  @override
  String get onboardingConcernWakingTired => 'ранкова втома';

  @override
  String get onboardingConcernSnoring => 'хропіння';

  @override
  String get onboardingConcernUnderstandingSleep => 'розуміння свого сну';

  @override
  String get onboardingConcernStress => 'стрес';

  @override
  String get onboardingConcernLateScreens => 'екрани допізна';

  @override
  String get onboardingConcernIrregularSchedule => 'нерегулярний графік';

  @override
  String get onboardingConcernRacingThoughts => 'нав’язливі думки';

  @override
  String get onboardingConcernTemperature => 'температура в кімнаті';

  @override
  String get onboardingConcernPartner => 'партнер';

  @override
  String get onboardingConcernChildren => 'діти';

  @override
  String get onboardingConcernPet => 'домашня тварина';

  @override
  String get onboardingConcernNoise => 'шум';

  @override
  String get onboardingConcernBathroomBreaks => 'походи в туалет';

  @override
  String get onboardingConcernCaffeine => 'пізній кофеїн';

  @override
  String get onboardingConcernAlcohol => 'алкоголь';

  @override
  String get onboardingSummaryChapter => 'РОЗДІЛ 3 · ТВІЙ ПЛАН';

  @override
  String get onboardingSummaryTitle => 'Твій план';

  @override
  String onboardingSummaryReminder(String time) {
    return 'Нагадування про сон о $time';
  }

  @override
  String get onboardingStagesApple => 'Фази з твого Apple Watch';

  @override
  String get onboardingStagesWatch => 'Фази з твого годинника';

  @override
  String get onboardingSoundsPhone => 'Звуки з телефона';

  @override
  String get onboardingMovementPhone => 'Рухи з телефона на матраці';

  @override
  String get onboardingJournalNights => 'Ночі, які ти додаєш у Журнал';

  @override
  String get onboardingJournalMicOff =>
      'Мікрофон вимкнено, тож телефон не вимірює';

  @override
  String get onboardingEveryNight => 'Щоночі';

  @override
  String onboardingGoalPerNight(String goal) {
    return '$goal за ніч';
  }

  @override
  String onboardingSmartFrom(String time) {
    return 'Розумне вікно з $time';
  }

  @override
  String get onboardingSignInFailed => 'Не вдалося увійти.';

  @override
  String get onboardingSignInTitle => 'Збережи свої ночі';

  @override
  String get onboardingSignInBody =>
      'Твої ночі й підписка залишаються з акаунтом — на цьому телефоні й на наступному.';

  @override
  String get onboardingSignInApple => 'Увійти через Apple';

  @override
  String get onboardingSignInGoogle => 'Продовжити з Google';

  @override
  String get onboardingSignInEmail => 'Продовжити з email';

  @override
  String get onboardingSoundsGathering => 'Збираємо звуки ночі';

  @override
  String get onboardingSoundsOfflineTitle => 'Для звуків потрібен інтернет';

  @override
  String get onboardingSoundsFailedTitle => 'Не вдалося завантажити звуки';

  @override
  String get onboardingSoundsOfflineBody =>
      'GoodNight завантажує звуки ночі один раз. Потім вони грають офлайн.';

  @override
  String get onboardingSoundsFailedBody =>
      'GoodNight сам спробує ще раз за мить.';

  @override
  String onboardingTrialTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Перші $count ночі безплатні',
      many: 'Перші $count ночей безплатні',
      few: 'Перші $count ночі безплатні',
      one: 'Перші $count ніч безплатні',
    );
    return '$_temp0';
  }

  @override
  String get onboardingTrialTonight => 'Сьогодні вночі';

  @override
  String onboardingTrialNight(int night) {
    return 'Ніч $night';
  }

  @override
  String get onboardingTrialOpensTitle => 'Сьогодні вночі: усе відкрито';

  @override
  String get onboardingTrialOpensLine => 'Сьогодні ти нічого не платиш.';

  @override
  String onboardingTrialReminderTitle(int night) {
    return 'Ніч $night: ми нагадаємо';
  }

  @override
  String get onboardingTrialReminderLine => 'Повідомлення за два дні до кінця.';

  @override
  String get onboardingTrialCheckDate => 'Перевір дату в Налаштуваннях.';

  @override
  String onboardingTrialPlanTitle(int night) {
    return 'Після ночі $night: починається підписка';
  }

  @override
  String get onboardingTrialPlanLine =>
      'Скасуй будь-коли до цього, і нічого не буде списано.';

  @override
  String onboardingTrialTryFor(String price) {
    return 'Спробувати за $price';
  }

  @override
  String onboardingTrialNightsLabel(int count, int reminder) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count безплатної ночі від сьогодні, з нагадуванням у ніч $reminder.',
      many:
          '$count безплатних ночей від сьогодні, з нагадуванням у ніч $reminder.',
      few:
          '$count безплатні ночі від сьогодні, з нагадуванням у ніч $reminder.',
      one: '$count безплатна ніч від сьогодні, з нагадуванням у ніч $reminder.',
    );
    return '$_temp0';
  }

  @override
  String onboardingTrialNightsLabelNoReminder(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count безплатної ночі від сьогодні.',
      many: '$count безплатних ночей від сьогодні.',
      few: '$count безплатні ночі від сьогодні.',
      one: '$count безплатна ніч від сьогодні.',
    );
    return '$_temp0';
  }

  @override
  String get reminderChannelName => 'Нагадування про сон';

  @override
  String get reminderChannelDescription =>
      'Нагадування перед запланованим часом сну.';

  @override
  String get reminderNotificationTitle => 'Час заспокоїтися';

  @override
  String reminderNotificationBody(String time, String goal) {
    return 'Ляжеш о $time — і досягнеш мети $goal.';
  }

  @override
  String get reminderUnreadable =>
      'Не вдалося прочитати нагадування про сон. Показуємо типове.';

  @override
  String get reminderNotSaved => 'Не вдалося зберегти нагадування про сон.';

  @override
  String get reminderSection => 'Сповіщення';

  @override
  String get reminderTitle => 'Нагадування про сон';

  @override
  String get reminderOff => 'Вимк.';

  @override
  String get reminderNotificationsOff =>
      'Сповіщення вимкнено: нагадування не з’явиться.';

  @override
  String reminderSheetMessage(String time) {
    return 'Перед сном о $time, за твоїм часом підйому й метою сну.';
  }

  @override
  String reminderAt(String time) {
    return 'О $time';
  }

  @override
  String get reminderRemindMe => 'Нагадати';

  @override
  String reminderLeadBefore(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'За $minutes хв',
      many: 'За $minutes хв',
      few: 'За $minutes хв',
      one: 'За $minutes хв',
    );
    return '$_temp0';
  }

  @override
  String get reminderRefusedTitle => 'Сповіщення вимкнено';

  @override
  String reminderRefusedMessage(String system) {
    return 'Нагадування увімкнене, але $system не покаже його, доки не дозволиш сповіщення.';
  }

  @override
  String get reminderTurnOn => 'Увімкнути';

  @override
  String get reminderNotNow => 'Не зараз';

  @override
  String get reviewTitle => 'Подобається GoodNight?';

  @override
  String get reviewMessage => 'Твоя відповідь допоможе нам стати кращими.';

  @override
  String get reviewYes => 'Так!';

  @override
  String get reviewNo => 'Не дуже';

  @override
  String get reviewClose => 'Закрити';

  @override
  String get reviewThanksTitle => 'Дякуємо за відповідь';

  @override
  String get reviewThanksMessage => 'Скажи, що покращити, і ми цим займемося.';

  @override
  String get reviewWriteToUs => 'Написати нам';

  @override
  String get soundsSettingsUnreadable =>
      'Не вдалося прочитати «Зберігати записи». Показуємо типове.';

  @override
  String get soundsSettingsNotSaved =>
      'Не вдалося зберегти «Зберігати записи».';

  @override
  String get soundsSettingsSection => 'Звуки ночі';

  @override
  String get soundsSaveClips => 'Зберігати записи';

  @override
  String get soundsSaveClipsSubtitle =>
      'У будь-якому разі звуки фіксуються, а записи надсилаються для навчання GoodNight';

  @override
  String get soundsQuestionsTitle => 'Допоможи Puff навчитися';

  @override
  String soundsQuestionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count звуку, у яких ми не впевнені.',
      many: '$count звуків, у яких ми не впевнені.',
      few: '$count звуки, у яких ми не впевнені.',
      one: '$count звук, у якому ми не впевнені.',
    );
    return '$_temp0';
  }

  @override
  String get soundsStopClip => 'Зупинити запис';

  @override
  String get soundsPlayClip => 'Відтворити запис';

  @override
  String get soundsQuestionsThanks => 'Дякуємо! Це допомагає Puff навчатися.';

  @override
  String get soundsYes => 'Так';

  @override
  String get soundsNo => 'Ні';

  @override
  String get soundsWhatWasIt => 'Що це було?';

  @override
  String get soundsSomethingElse => 'Щось інше';

  @override
  String get soundsAskSnoring => 'Це було хропіння?';

  @override
  String get soundsAskCough => 'Це був кашель?';

  @override
  String get soundsAskSpeech => 'Це була розмова?';

  @override
  String get soundsAskNoise => 'Це був гучний звук?';

  @override
  String get soundsKindSnoring => 'Хропіння';

  @override
  String get soundsKindCough => 'Кашель';

  @override
  String get soundsKindSpeech => 'Розмова';

  @override
  String get soundsKindNoise => 'Гучний звук';

  @override
  String soundsSeconds(int seconds) {
    return '$seconds с';
  }

  @override
  String soundsGroupLine(String kind, String amount) {
    return '$kind · $amount';
  }

  @override
  String soundsGroupLineUnknown(String kind, String amount) {
    return '$kind · $amount · тип невідомий';
  }

  @override
  String get soundsChipAll => 'Усі';

  @override
  String get soundsChipNoise => 'Шум';

  @override
  String get soundsNoClipsSnoring => 'Записів хропіння не залишилося.';

  @override
  String get soundsNoClipsCough => 'Записів кашлю не залишилося.';

  @override
  String get soundsNoClipsSpeech => 'Записів розмов не залишилося.';

  @override
  String get soundsNoClipsNoise => 'Записів гучних звуків не залишилося.';

  @override
  String get soundsNoneSnoring => 'Хропіння не чути.';

  @override
  String get soundsNoneCough => 'Кашлю не чути.';

  @override
  String get soundsNoneSpeech => 'Розмов не чути.';

  @override
  String get soundsNoneNoise => 'Гучних звуків не чути.';

  @override
  String soundsSpan(String from, String to) {
    return '$from–$to';
  }

  @override
  String get soundsPageTitle => 'Звуки ночі';

  @override
  String get soundsDeleteFailed => 'Не вдалося видалити запис. Спробуй ще раз.';

  @override
  String get soundsNightGoneTitle => 'Цієї ночі вже немає';

  @override
  String get soundsNightGoneMessage => 'Можливо, її видалено.';

  @override
  String get soundsBack => 'Назад';

  @override
  String get soundsNightFailedTitle => 'Не вдалося відкрити ніч';

  @override
  String get soundsNightFailedMessage => 'Повернися й спробуй ще раз.';

  @override
  String soundsHeaderClips(String night, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$night · $count запису',
      many: '$night · $count записів',
      few: '$night · $count записи',
      one: '$night · $count запис',
    );
    return '$_temp0';
  }

  @override
  String soundsHeaderSounds(String night, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$night · $count звуку',
      many: '$night · $count звуків',
      few: '$night · $count звуки',
      one: '$night · $count звук',
    );
    return '$_temp0';
  }

  @override
  String get soundsClipsOff =>
      'Параметр «Зберігати записи» вимкнено, тож ці звуки не можна відтворити.';

  @override
  String get soundsSettingsLink => 'Налаштування';

  @override
  String soundsMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ще $count звуку.',
      many: 'Ще $count звуків.',
      few: 'Ще $count звуки.',
      one: 'Ще $count звук.',
    );
    return '$_temp0';
  }

  @override
  String get soundsPlay => 'Відтворити';

  @override
  String get soundsDelete => 'Видалити';

  @override
  String soundsDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count звуку видалено',
      many: '$count звуків видалено',
      few: '$count звуки видалено',
      one: '$count запис видалено',
    );
    return '$_temp0';
  }

  @override
  String get soundsUndo => 'Скасувати';

  @override
  String soundsClipPlace(String time, int index, int total) {
    return '$time · $index з $total';
  }

  @override
  String get soundsClipNotPlayed => 'Не вдалося відтворити запис.';

  @override
  String soundsDeleteSounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Видалити $count звуку',
      many: 'Видалити $count звуків',
      few: 'Видалити $count звуки',
      one: 'Видалити $count звук',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardTitle => 'Звуки';

  @override
  String soundsCardShaded(String spans) {
    return 'Затінено: грали твої звуки, $spans.';
  }

  @override
  String soundsCardPlayedSpan(String from, String to) {
    return '$from – $to';
  }

  @override
  String get soundsCardAllNight =>
      'Твої звуки грали всю ніч, тож звуки ночі не прослуховувалися.';

  @override
  String get soundsCardListen => 'Послухати ніч';

  @override
  String get soundsCardSee => 'Звуки ночі';

  @override
  String soundsCardClips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count запису',
      many: '$count записів',
      few: '$count записи',
      one: '$count запис',
    );
    return '$_temp0';
  }

  @override
  String soundsCardSounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count звуку',
      many: '$count звуків',
      few: '$count звуки',
      one: '$count звук',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardNone => 'Немає';

  @override
  String get soundsCardWearable =>
      'Щоб чути хропіння й розмови, почни ніч на вкладці «Сьогодні», поклавши телефон на ліжко.';

  @override
  String get soundsCardQuiet => 'Тиха ніч. Ні хропіння, ні кашлю, ні розмов.';

  @override
  String get soundsCardSnoring => 'Хропіння';

  @override
  String soundsCardCoughs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Покашлювання',
      many: 'Покашлювань',
      few: 'Покашлювання',
      one: 'Покашлювання',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardTalking => 'Розмова';

  @override
  String soundsCardNoises(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Гучного звуку',
      many: 'Гучних звуків',
      few: 'Гучні звуки',
      one: 'Гучний звук',
    );
    return '$_temp0';
  }

  @override
  String soundsCardCount(String value, String label) {
    return '$value $label';
  }

  @override
  String get soundsActivityPause => 'Пауза';

  @override
  String get soundsActivityPlay => 'Відтворити';

  @override
  String get soundsActivityStop => 'Стоп';

  @override
  String get soundscapeMixSaved => 'Мікс збережено.';

  @override
  String get soundscapeMixNotSaved => 'Не вдалося зберегти мікс.';

  @override
  String get soundscapeTryAgain => 'Спробувати ще';

  @override
  String get soundscapeNotPlayed => 'Не вдалося відтворити звуки.';

  @override
  String soundscapeNotDownloadedNamed(String name) {
    return 'Не вдалося завантажити «$name».';
  }

  @override
  String get soundscapeNotDownloaded => 'Не вдалося завантажити звуки.';

  @override
  String get soundscapeGettingSounds => 'Завантажуємо звуки';

  @override
  String get soundscapeStopSounds => 'Зупинити звуки';

  @override
  String get soundscapePlaySounds => 'Увімкнути звуки';

  @override
  String get soundscapeSaveMix => 'Зберегти мікс';

  @override
  String get soundscapeAllNight => 'Усю ніч';

  @override
  String get soundscapeTimerTitle => 'Вимкнути звуки через';

  @override
  String get soundscapeAllSoundsTitle => 'Усі звуки';

  @override
  String get soundscapeAllSoundsMessage =>
      'Торкнись звуку, щоб додати його до міксу.';

  @override
  String get soundscapeMixFullLead => 'Мікс заповнено.';

  @override
  String soundscapeMixFullMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'У ньому $count звуку: прибери один із кільця, щоб додати інший.',
      many: 'У ньому $count звуків: прибери один із кільця, щоб додати інший.',
      few: 'У ньому $count звуки: прибери один із кільця, щоб додати інший.',
      one: 'У ньому $count звук: прибери один із кільця, щоб додати інший.',
    );
    return '$_temp0';
  }

  @override
  String soundscapeMinutesLeft(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Залишилося $minutes хв',
      many: 'Залишилося $minutes хв',
      few: 'Залишилося $minutes хв',
      one: 'Залишилася $minutes хв',
    );
    return '$_temp0';
  }

  @override
  String soundscapeControlLine(String title, String left) {
    return '$title · $left';
  }

  @override
  String soundscapeGetting(String title) {
    return 'Завантажуємо «$title»';
  }

  @override
  String soundscapePause(String title) {
    return 'Пауза: $title';
  }

  @override
  String soundscapePlay(String title) {
    return 'Відтворити: $title';
  }

  @override
  String get soundscapeCardTitle => 'Звуки';

  @override
  String soundscapeCardOn(String title, String timer) {
    return 'Звуки: $title, $timer';
  }

  @override
  String soundscapeCardOffLabel(String title) {
    return 'Звуки: $title, вимкнено';
  }

  @override
  String get soundscapeCardOff => 'Вимк.';

  @override
  String get soundscapeCardAllNight =>
      'Твої звуки гратимуть усю ніч, тож звуки цієї ночі не прослуховуватимуться.';

  @override
  String get soundscapePageFailedTitle => 'Не вдалося відкрити звуки';

  @override
  String get soundscapePageFailedMessage =>
      'Закрий застосунок і відкрий його знову.';

  @override
  String get soundscapePageLabel => 'ЗВУКИ';

  @override
  String get soundscapePlaybackChannel => 'Звуки';

  @override
  String get soundscapePlaybackTitle => 'Грають твої звуки';

  @override
  String get soundscapeSaveMixTitle => 'Зберегти мікс';

  @override
  String get soundscapeSaveMixMessage => 'Дай своєму міксу назву.';

  @override
  String get soundscapeRenameMixTitle => 'Перейменувати мікс';

  @override
  String get soundscapeRenameMixMessage => 'Дай цьому міксу нову назву.';

  @override
  String get soundscapeMixNameLabel => 'Назва';

  @override
  String get soundscapeMixNameSave => 'Зберегти';

  @override
  String get soundscapeMixRename => 'Перейменувати';

  @override
  String get soundscapeMixDelete => 'Видалити';

  @override
  String get soundscapeMixDeleted => 'Мікс видалено.';

  @override
  String get soundscapeUndo => 'Скасувати';

  @override
  String get soundscapeMixNotDeleted => 'Не вдалося видалити мікс.';

  @override
  String soundscapeMixesFull(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'У тебе $count збереженого міксу. Видали один, щоб зберегти інший.',
      many: 'У тебе $count збережених міксів. Видали один, щоб зберегти інший.',
      few: 'У тебе $count збережені мікси. Видали один, щоб зберегти інший.',
      one: 'У тебе $count збережений мікс. Видали його, щоб зберегти інший.',
    );
    return '$_temp0';
  }

  @override
  String get soundscapeMixOptionsHint => 'Перейменувати або видалити';

  @override
  String get subscriptionPlanMonthly => 'Місячний';

  @override
  String get subscriptionPlanYearly => 'Річний';

  @override
  String get subscriptionPlanLifetime => 'Назавжди';

  @override
  String subscriptionPerMonth(String price) {
    return '$price/міс.';
  }

  @override
  String subscriptionPerYear(String price) {
    return '$price/рік';
  }

  @override
  String get subscriptionTitle => 'Отримай GoodNight';

  @override
  String get subscriptionTitleTrial => 'Спробуй GoodNight безкоштовно';

  @override
  String get subscriptionSubscribe => 'Підписатися';

  @override
  String subscriptionTryFor(String price) {
    return 'Спробувати за $price';
  }

  @override
  String subscriptionTermsMonthly(String price) {
    return '$price. Поновлюється щомісяця до скасування.';
  }

  @override
  String subscriptionTermsYearly(String price) {
    return '$price. Поновлюється щороку до скасування.';
  }

  @override
  String subscriptionTermsTrialMonthly(String trial, String price) {
    return '$trial безкоштовно, потім $price. Поновлюється щомісяця до скасування.';
  }

  @override
  String subscriptionTermsTrialYearly(String trial, String price) {
    return '$trial безкоштовно, потім $price. Поновлюється щороку до скасування.';
  }

  @override
  String subscriptionDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дня',
      many: '$count днів',
      few: '$count дні',
      one: '$count день',
    );
    return '$_temp0';
  }

  @override
  String subscriptionWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count тижня',
      many: '$count тижнів',
      few: '$count тижні',
      one: '$count тиждень',
    );
    return '$_temp0';
  }

  @override
  String subscriptionMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count місяця',
      many: '$count місяців',
      few: '$count місяці',
      one: '$count місяць',
    );
    return '$_temp0';
  }

  @override
  String subscriptionYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count року',
      many: '$count років',
      few: '$count роки',
      one: '$count рік',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTrialChip(String trial) {
    return '$trial безкоштовно';
  }

  @override
  String get subscriptionNoTrial => 'без пробного';

  @override
  String get subscriptionToday => 'Сьогодні';

  @override
  String get subscriptionTodayFree => 'Повний доступ, безкоштовно';

  @override
  String subscriptionDay(int day) {
    return 'День $day';
  }

  @override
  String get subscriptionReminderLine => 'Нагадаємо за два дні до кінця';

  @override
  String get subscriptionCheckDate => 'Перевір дату в Налаштуваннях';

  @override
  String subscriptionChargeLine(String price) {
    return '$price, якщо не скасуєш';
  }

  @override
  String subscriptionTodayPaid(String price) {
    return '$price, повний доступ';
  }

  @override
  String get subscriptionEveryMonth => 'Щомісяця';

  @override
  String get subscriptionEveryYear => 'Щороку';

  @override
  String subscriptionRenewsLine(String price) {
    return '$price поновлюється, доки не скасуєш';
  }

  @override
  String subscriptionNothingBefore(int day) {
    return 'Скасуй будь-коли. До дня $day нічого не списується.';
  }

  @override
  String get subscriptionCancelInSettings =>
      'Скасуй будь-коли в Налаштуваннях.';

  @override
  String subscriptionFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'безкоштовний період на $count дня',
      many: 'безкоштовний період на $count днів',
      few: 'безкоштовний період на $count дні',
      one: 'безкоштовний період на $count день',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'безкоштовний період на $count тижня',
      many: 'безкоштовний період на $count тижнів',
      few: 'безкоштовний період на $count тижні',
      one: 'безкоштовний період на $count тиждень',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'безкоштовний період на $count місяця',
      many: 'безкоштовний період на $count місяців',
      few: 'безкоштовний період на $count місяці',
      one: 'безкоштовний період на $count місяць',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'безкоштовний період на $count року',
      many: 'безкоштовний період на $count років',
      few: 'безкоштовний період на $count роки',
      one: 'безкоштовний період на $count рік',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTrialElsewhere(
    String trial,
    String trialPlan,
    String plan,
    String price,
  ) {
    return 'План «$trialPlan» має $trial. План «$plan» починається сьогодні за $price.';
  }

  @override
  String subscriptionWinBackElsewhere(
    String trialPlan,
    String length,
    String plan,
    String price,
  ) {
    return 'З планом «$trialPlan» — $length безкоштовно. План «$plan» починається сьогодні за $price.';
  }

  @override
  String get subscriptionShieldTitle => 'Без списань';

  @override
  String subscriptionShieldLine(int day) {
    return 'до дня $day';
  }

  @override
  String get subscriptionShieldCancelTitle => 'Скасування';

  @override
  String get subscriptionShieldCancelLine => 'будь-коли';

  @override
  String subscriptionShieldRemind(int day, String price, int reminder) {
    return 'Безкоштовно до дня $day, потім $price, якщо не скасуєш. Нагадаємо в день $reminder.';
  }

  @override
  String subscriptionShieldCheckDate(int day, String price) {
    return 'Безкоштовно до дня $day, потім $price, якщо не скасуєш. Перевір дату в Налаштуваннях.';
  }

  @override
  String subscriptionShieldFree(int day, String price) {
    return 'Безкоштовно до дня $day, потім $price, якщо не скасуєш.';
  }

  @override
  String subscriptionShieldMonthly(String price) {
    return '$price сьогодні, потім щомісяця, доки не скасуєш.';
  }

  @override
  String subscriptionShieldYearly(String price) {
    return '$price сьогодні, потім щороку, доки не скасуєш.';
  }

  @override
  String get subscriptionNothingToRestore => 'Немає підписки для відновлення.';

  @override
  String get subscriptionNotEntitled =>
      'Покупку здійснено, але вона ще не активна. Спробуй «Відновити».';

  @override
  String get subscriptionPending =>
      'Очікує схвалення. GoodNight відкриється, щойно його буде схвалено.';

  @override
  String get subscriptionOffline =>
      'Немає з’єднання. Під’єднайся й спробуй ще раз.';

  @override
  String get subscriptionStoreUnavailable =>
      'Покупки недоступні на цьому пристрої.';

  @override
  String get subscriptionPlanUnavailable => 'Цей план зараз недоступний.';

  @override
  String get subscriptionAlreadyOwned =>
      'У тебе вже є цей план. Спробуй «Відновити».';

  @override
  String get subscriptionFailed => 'Щось пішло не так. Спробуй ще раз.';

  @override
  String get subscriptionFinishFailed =>
      'Не вдалося завершити. Спробуй ще раз.';

  @override
  String get subscriptionTryAgain => 'Спробувати ще';

  @override
  String get subscriptionLastStep => 'Останній крок';

  @override
  String get subscriptionLoadFailedTitle => 'Не вдалося завантажити плани';

  @override
  String get subscriptionLoadFailedMessage =>
      'Перевір з’єднання і спробуй ще раз.';

  @override
  String get subscriptionRestore => 'Відновити';

  @override
  String get subscriptionRestoring => 'Відновлюємо…';

  @override
  String get subscriptionTerms => 'Умови';

  @override
  String get subscriptionPrivacy => 'Конфіденційність';

  @override
  String get subscriptionReminderChannel =>
      'Нагадування про безкоштовний період';

  @override
  String get subscriptionReminderChannelInfo =>
      'Нагадування за два дні до кінця безкоштовного періоду.';

  @override
  String get subscriptionReminderTitle =>
      'Безкоштовний період закінчується через два дні';

  @override
  String get subscriptionReminderBody =>
      'Якщо скасуєш сьогодні, нічого не списується.';

  @override
  String subscriptionRowTitle(String plan) {
    return 'GoodNight $plan';
  }

  @override
  String subscriptionEnds(String date) {
    return 'Закінчується $date';
  }

  @override
  String subscriptionFreeUntil(String date) {
    return 'Безкоштовно до $date';
  }

  @override
  String subscriptionFreeUntilThen(String date, String price) {
    return 'Безкоштовно до $date, потім $price';
  }

  @override
  String subscriptionRenews(String date) {
    return 'Поновлення $date';
  }

  @override
  String subscriptionRenewsAt(String date, String price) {
    return 'Поновлення $date за $price';
  }

  @override
  String get subscriptionBillingIssue =>
      'Магазин не зміг списати останній платіж. Онови спосіб оплати в «Керувати підпискою».';

  @override
  String get subscriptionManageFailed =>
      'Не вдалося відкрити підписки в магазині.';

  @override
  String get subscriptionSection => 'Підписка';

  @override
  String get subscriptionManage => 'Керувати підпискою';

  @override
  String get subscriptionDeleteTitle => 'У тебе активна підписка';

  @override
  String get subscriptionDeleteMessage =>
      'Видалення акаунта її не скасовує. Магазин списуватиме оплату, доки ти не скасуєш її там.';

  @override
  String get subscriptionDeleteContinue => 'Усе одно видалити';

  @override
  String subscriptionStartFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Почати $count безкоштовного дня',
      many: 'Почати $count безкоштовних днів',
      few: 'Почати $count безкоштовні дні',
      one: 'Почати $count безкоштовний день',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Почати $count безкоштовного тижня',
      many: 'Почати $count безкоштовних тижнів',
      few: 'Почати $count безкоштовні тижні',
      one: 'Почати $count безкоштовний тиждень',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Почати $count безкоштовного місяця',
      many: 'Почати $count безкоштовних місяців',
      few: 'Почати $count безкоштовні місяці',
      one: 'Почати $count безкоштовний місяць',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Почати $count безкоштовного року',
      many: 'Почати $count безкоштовних років',
      few: 'Почати $count безкоштовні роки',
      one: 'Почати $count безкоштовний рік',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Повний доступ, безкоштовно $count дня',
      many: 'Повний доступ, безкоштовно $count днів',
      few: 'Повний доступ, безкоштовно $count дні',
      one: 'Повний доступ, безкоштовно $count день',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Повний доступ, безкоштовно $count тижня',
      many: 'Повний доступ, безкоштовно $count тижнів',
      few: 'Повний доступ, безкоштовно $count тижні',
      one: 'Повний доступ, безкоштовно $count тиждень',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Повний доступ, безкоштовно $count місяця',
      many: 'Повний доступ, безкоштовно $count місяців',
      few: 'Повний доступ, безкоштовно $count місяці',
      one: 'Повний доступ, безкоштовно $count місяць',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Повний доступ, безкоштовно $count року',
      many: 'Повний доступ, безкоштовно $count років',
      few: 'Повний доступ, безкоштовно $count роки',
      one: 'Повний доступ, безкоштовно $count рік',
    );
    return '$_temp0';
  }

  @override
  String subscriptionWinBackChip(String length) {
    return 'З поверненням · $length безкоштовно';
  }

  @override
  String subscriptionNothingBeforeDate(String date) {
    return 'Скасуй будь-коли. До $date нічого не списується.';
  }

  @override
  String subscriptionShieldLineDate(String date) {
    return 'до $date';
  }

  @override
  String subscriptionShieldRemindDate(
    String date,
    String price,
    String reminder,
  ) {
    return 'Безкоштовно до $date, потім $price, якщо не скасуєш. $reminder надішлемо нагадування.';
  }

  @override
  String subscriptionShieldCheckSettingsDate(String date, String price) {
    return 'Безкоштовно до $date, потім $price, якщо не скасуєш. Перевір дату в Налаштуваннях.';
  }

  @override
  String subscriptionShieldFreeDate(String date, String price) {
    return 'Безкоштовно до $date, потім $price, якщо не скасуєш.';
  }

  @override
  String sunUpSince(String time) {
    return 'Сонце зійшло о $time.';
  }

  @override
  String sunUpSinceAbout(String time) {
    return 'Сонце зійшло приблизно о $time.';
  }

  @override
  String sunSunriseAt(String time) {
    return 'Схід сонця о $time.';
  }

  @override
  String sunSunriseAtAbout(String time) {
    return 'Схід сонця приблизно о $time.';
  }

  @override
  String get sunDaylightNow =>
      'Десять хвилин денного світла зараз допоможуть тобі заснути вночі.';

  @override
  String get sunDaylightSoon =>
      'Десять хвилин денного світла невдовзі після нього допоможуть тобі заснути вночі.';

  @override
  String get sunSection => 'Сонце й небо';

  @override
  String get sunEstimated => 'Час сонця приблизний.';

  @override
  String get sunAllowLocationMessage =>
      'Дозволь геолокацію, щоб бачити свій схід і захід сонця.';

  @override
  String get sunAllowLocation => 'Дозволити геолокацію';

  @override
  String get sunTimes => 'Схід і захід';

  @override
  String get sunNotKnownYet => 'Ще невідомо';

  @override
  String get sunUpAllDay => 'Сонце весь день';

  @override
  String get sunDownAllDay => 'Без сонця весь день';

  @override
  String sunAllDayFromTimeZone(String times) {
    return '$times, за твоїм часовим поясом';
  }

  @override
  String sunTimesFromTimeZone(String sunrise, String sunset) {
    return 'Близько $sunrise і $sunset, за твоїм часовим поясом';
  }

  @override
  String get sunFromLocation => 'За твоєю геолокацією';

  @override
  String sunTimesValue(String sunrise, String sunset) {
    return '$sunrise · $sunset';
  }

  @override
  String get tonightGoodMorning => 'Доброго ранку';

  @override
  String get tonightGoodAfternoon => 'Доброго дня';

  @override
  String get tonightGoodEvening => 'Доброго вечора';

  @override
  String get tonightCheckIn => 'Як спалося?';

  @override
  String get tonightSeeNight => 'Моя ніч';

  @override
  String get tonightStartSleep => 'Почати сон';

  @override
  String tonightSourceAppleWatch(String source) {
    return 'Apple Watch · через $source';
  }

  @override
  String tonightSourceWatch(String source) {
    return 'Твій годинник · через $source';
  }

  @override
  String get tonightTitle => 'Сьогодні';

  @override
  String tonightLastNightScore(int score) {
    return 'Минула ніч $score';
  }

  @override
  String get tonightAllowMicrophone => 'Дозволь мікрофон';

  @override
  String tonightNoPhoneWatch(String link) {
    return 'Твої ночі надходять із годинника. $link, щоб вимірювати й телефоном.';
  }

  @override
  String tonightNoPhoneJournal(String link) {
    return 'Твої ночі надходять із Журналу. $link, щоб вимірювати телефоном.';
  }

  @override
  String get tonightLastNight => 'Минула ніч';

  @override
  String tonightTimeRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get tonightAsleep => 'сну';

  @override
  String get tonightInBed => 'у ліжку';

  @override
  String get tonightToFallAsleep => 'до засинання';

  @override
  String get tonightEstimated => 'Оцінка з телефона';

  @override
  String get tonightTargetsSaveFailed => 'Не вдалося зберегти твої цілі сну.';

  @override
  String get tonightBedSheetTitle => 'Відбій';

  @override
  String tonightBedOutOfRange(String earliest, String latest) {
    return 'Відбій має бути між $earliest і $latest.';
  }

  @override
  String get tonightSave => 'Зберегти';

  @override
  String get trackedNightWakeUpBy => 'Підйом до';

  @override
  String trackedNightWakeUpByTime(String time) {
    return 'Підйом до $time';
  }

  @override
  String get trackedNightAlarmOff => 'Вимк.';

  @override
  String get trackedNightAlarmTonight => 'Будильник на цю ніч';

  @override
  String get trackedNightWindowOff => 'Вимк.';

  @override
  String trackedNightAlarmTooLate(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Може дзвонити щонайпізніше через $hours години після старту.',
      many: 'Може дзвонити щонайпізніше через $hours годин після старту.',
      few: 'Може дзвонити щонайпізніше через $hours години після старту.',
      one: 'Може дзвонити щонайпізніше через $hours годину після старту.',
    );
    return '$_temp0';
  }

  @override
  String trackedNightSmartWindow(String from, String wake) {
    return 'Між $from і $wake, у твій найлегший момент.';
  }

  @override
  String get trackedNightAlarmNotificationsOff =>
      'Сповіщення вимкнено: «Відкласти» і «Стоп» лише в застосунку.';

  @override
  String get trackedNightNoAlarmTonight =>
      'Цієї ночі без будильника. Уранці заверши ніч власноруч.';

  @override
  String get trackedNightWakeSheetMessage =>
      'Розумне пробудження може задзвонити раніше, але не пізніше.';

  @override
  String trackedNightWakeTooLate(int hours, String latest) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other:
          'Може дзвонити щонайпізніше через $hours години після старту. Зараз найпізніший час — $latest.',
      many:
          'Може дзвонити щонайпізніше через $hours годин після старту. Зараз найпізніший час — $latest.',
      few:
          'Може дзвонити щонайпізніше через $hours години після старту. Зараз найпізніший час — $latest.',
      one:
          'Може дзвонити щонайпізніше через $hours годину після старту. Зараз найпізніший час — $latest.',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightSave => 'Зберегти';

  @override
  String get trackedNightCheckInOpenFailedTitle => 'Не вдалося відкрити ніч';

  @override
  String get trackedNightCheckInOpenFailedMessage =>
      'Повернися й спробуй ще раз.';

  @override
  String get trackedNightBack => 'Назад';

  @override
  String get trackedNightFinishFailed =>
      'Не вдалося завершити ніч. Спробуй ще раз.';

  @override
  String get trackedNightFinishFailedLater =>
      'Не вдалося завершити ніч. Спробуй ще раз або повернися: її буде завершено, коли GoodNight відкриється наступного разу.';

  @override
  String get trackedNightBackToTonight => 'До «Сьогодні»';

  @override
  String get trackedNightGoodMorning => 'Доброго ранку';

  @override
  String get trackedNightHowDoYouFeel => 'Як почуваєшся?';

  @override
  String trackedNightCheckInNight(String night, String start, String end) {
    return '$night · $start – $end';
  }

  @override
  String get trackedNightNoteLabel => 'Нотатка';

  @override
  String get trackedNightNoteHint => 'Щось про цю ніч? (необов’язково)';

  @override
  String get trackedNightSeeMyNight => 'Моя ніч';

  @override
  String get trackedNightTagsTonight => 'Сьогодні';

  @override
  String trackedNightTagsHealthSource(String store) {
    return 'Тренування й кроки надходять із $store.';
  }

  @override
  String get trackedNightTagsTitle => 'Мітки';

  @override
  String get trackedNightTagsEdit => 'Змінити';

  @override
  String get trackedNightTagsNone => 'Для цієї ночі міток немає.';

  @override
  String trackedNightWorkoutAt(String time) {
    return 'Тренування $time';
  }

  @override
  String trackedNightWorkoutFrom(String time, String store) {
    return 'Тренування о $time надійшло з $store.';
  }

  @override
  String get trackedNightDone => 'Готово';

  @override
  String get trackedNightDeleteFailed =>
      'Не вдалося видалити ніч. Спробуй ще раз.';

  @override
  String get trackedNightAnswerSaveFailed =>
      'Не вдалося зберегти відповідь. Спробуй ще раз.';

  @override
  String get trackedNightTagsSaveFailed =>
      'Не вдалося зберегти мітки. Спробуй ще раз.';

  @override
  String get trackedNightGoneTitle => 'Цієї ночі вже немає';

  @override
  String get trackedNightGoneMessage => 'Можливо, її видалено.';

  @override
  String trackedNightStoppedPartial(String time) {
    return 'Зупинено о $time · неповна ніч';
  }

  @override
  String get trackedNightWhy => 'Чому';

  @override
  String get trackedNightSources => 'Джерела';

  @override
  String get trackedNightHowWeMeasure => 'Як ми вимірюємо';

  @override
  String trackedNightInterruptedBanner(String time) {
    return 'GoodNight зупинився о $time, тож решту ночі не виміряно. Ось що вдалося зафіксувати.';
  }

  @override
  String get trackedNightNoMovementTitle => 'Рухів не відчуто';

  @override
  String get trackedNightNoMovementMessage =>
      'Сьогодні поклади телефон на матрац біля подушки, екраном донизу.';

  @override
  String get trackedNightStages => 'Фази';

  @override
  String trackedNightMeasuredSpan(String start, String end) {
    return 'Виміряно $start – $end';
  }

  @override
  String trackedNightInBed(String duration) {
    return '$duration у ліжку';
  }

  @override
  String get trackedNightFeltAwful => 'Тобі було жахливо';

  @override
  String get trackedNightFeltPoor => 'Тобі було погано';

  @override
  String get trackedNightFeltOkay => 'Тобі було нормально';

  @override
  String get trackedNightFeltGood => 'Тобі було добре';

  @override
  String get trackedNightFeltGreat => 'Тобі було чудово';

  @override
  String get trackedNightDeleteNight => 'Видалити ніч';

  @override
  String trackedNightAsleepUntil(String time) {
    return 'Сон до $time';
  }

  @override
  String get trackedNightTimeAsleep => 'Час сну';

  @override
  String get trackedNightFellAsleepIn => 'Засинання';

  @override
  String get trackedNightNotRecorded => 'Не записано';

  @override
  String get trackedNightNeverSettled => 'Сну не було';

  @override
  String get trackedNightEfficiency => 'Ефективність';

  @override
  String trackedNightEfficiencyValue(int percent) {
    return '$percent %';
  }

  @override
  String get trackedNightWokeUp => 'Пробудження';

  @override
  String trackedNightAwakenings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count разу',
      many: '$count разів',
      few: '$count рази',
      one: '$count раз',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightLowestHeartRate => 'Найнижчий пульс';

  @override
  String trackedNightHeartRateValue(int rate) {
    return '$rate уд/хв';
  }

  @override
  String get trackedNightHeartRateVariability =>
      'Варіабельність серцевого ритму';

  @override
  String trackedNightHrvValue(int milliseconds) {
    return '$milliseconds мс';
  }

  @override
  String get trackedNightHowWeMeasureMessage => 'Фази з телефона — це оцінка.';

  @override
  String get trackedNightGotIt => 'Зрозуміло';

  @override
  String get trackedNightMovementTitle => 'Рух';

  @override
  String get trackedNightMovementBody =>
      'На матраці телефон відчуває, як ти повертаєшся. Довгі спокійні проміжки вважаються легким або глибоким сном.';

  @override
  String get trackedNightSoundTitle => 'Звук';

  @override
  String get trackedNightSoundBody =>
      'Мікрофон чує, наскільки гучно в кімнаті.';

  @override
  String get trackedNightEstimateTitle => 'Оцінка, а не діагноз';

  @override
  String get trackedNightEstimateBody =>
      'Телефон не бачить фазу REM. Годинник із датчиком пульсу вимірює точніше.';

  @override
  String trackedNightSourcesMessage(String watch, String store) {
    return 'Цю ніч виміряв $watch. GoodNight прочитав її з $store.';
  }

  @override
  String trackedNightSourcesStages(String watch) {
    return 'З $watch, що вимірює за пульсом.';
  }

  @override
  String trackedNightSourcesTimesOnly(String watch) {
    return '$watch передав лише час сну, без фаз.';
  }

  @override
  String get trackedNightSourcesHeartRateTitle => 'Пульс';

  @override
  String trackedNightSourcesHeartRate(String watch, String store) {
    return 'З $watch, прочитано з $store.';
  }

  @override
  String get trackedNightSourcesSoundsTitle => 'Звуки';

  @override
  String get trackedNightSourcesSoundsPhone => 'З телефона на твоєму ліжку.';

  @override
  String get trackedNightSourcesSoundsNone =>
      'Почни ніч на вкладці «Сьогодні» з телефоном на ліжку, щоб чути хропіння й розмови.';

  @override
  String get trackedNightSourcePhoneLowSignal => 'Телефон · лише час, без фаз';

  @override
  String get trackedNightSourcePhoneTimes => 'Телефон · лише час';

  @override
  String get trackedNightSourcePhoneStages => 'Телефон · фази приблизні';

  @override
  String get trackedNightSourceManual => 'Вручну · лише час';

  @override
  String trackedNightSourceHealthTimes(String store) {
    return '$store · лише час';
  }

  @override
  String trackedNightSourceWatch(String watch, String store) {
    return '$watch · через $store';
  }

  @override
  String trackedNightSourceWatchTimes(String watch, String store) {
    return '$watch · через $store · лише час';
  }

  @override
  String trackedNightTitle(String weekday) {
    return 'Ніч, $weekday';
  }

  @override
  String trackedNightOlderTitle(String weekday, String date) {
    return '$weekday, $date';
  }

  @override
  String get trackedNightScorePartial => 'Частково';

  @override
  String get trackedNightScorePoor => 'Погано';

  @override
  String get trackedNightScoreFair => 'Посередньо';

  @override
  String get trackedNightScoreGood => 'Добре';

  @override
  String get trackedNightScoreGreat => 'Чудово';

  @override
  String get trackedNightScoreTooShort => 'Закоротко';

  @override
  String get trackedNightMicrophoneDenied =>
      'Увімкни мікрофон у Налаштуваннях, щоб виміряти ніч.';

  @override
  String get trackedNightAlarmUnsupported =>
      'Цей телефон не може поставити будильник. Вимкни його на цю ніч.';

  @override
  String get trackedNightStartFailed =>
      'Не вдалося почати ніч. Спробуй ще раз.';

  @override
  String get trackedNightNotificationsOffTitle => 'Сповіщення вимкнено';

  @override
  String get trackedNightNotificationsOffMessage =>
      'Будильник однаково задзвонить, але на заблокованому телефоні не буде «Відкласти» і «Стоп». Увімкни сповіщення, щоб вимикати його з екрана блокування.';

  @override
  String get trackedNightTurnOn => 'Увімкнути';

  @override
  String get trackedNightStartAnyway => 'Однаково почати';

  @override
  String get trackedNightSetupTitle => 'Перед сном';

  @override
  String get trackedNightPlacementTitle => 'Телефон на матраці';

  @override
  String get trackedNightPlacementMessage =>
      'Біля подушки, екраном донизу. Він відчуває твої рухи й чує кімнату.';

  @override
  String get trackedNightCharging => 'Заряджається. Усе готово до ночі.';

  @override
  String get trackedNightPlugInTitle => 'Підключи зарядку';

  @override
  String get trackedNightPlugInMessage =>
      'Вимірювання всю ніч витрачає багато заряду.';

  @override
  String get trackedNightStart => 'Почати';

  @override
  String get trackedNightShortTitle => 'Закоротко';

  @override
  String trackedNightShortMessage(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes хвилини — замало, щоб виміряти ніч. Відкинути її?',
      many: '$minutes хвилин — замало, щоб виміряти ніч. Відкинути її?',
      few: '$minutes хвилини — замало, щоб виміряти ніч. Відкинути її?',
      one: '$minutes хвилина — замало, щоб виміряти ніч. Відкинути її?',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightDiscard => 'Відкинути';

  @override
  String get trackedNightKeepIt => 'Залишити';

  @override
  String get trackedNightDiscardFailed => 'Не вдалося відкинути ніч.';

  @override
  String trackedNightNotKept(String day) {
    return 'Не збережено: у тебе вже є ніч $day';
  }

  @override
  String get trackedNightNoAlarm => 'Без будильника';

  @override
  String trackedNightSmartFrom(String time) {
    return 'Розумне вікно з $time';
  }

  @override
  String trackedNightRingsAgainAt(String time) {
    return 'Знову о $time';
  }

  @override
  String trackedNightWakeUpByRangAt(String wake, String rang) {
    return 'Підйом до $wake · дзвонив о $rang';
  }

  @override
  String trackedNightRangAt(String time) {
    return 'дзвонив о $time';
  }

  @override
  String get trackedNightSnoozed => 'Відкладено';

  @override
  String trackedNightSnooze(String duration) {
    return 'Відкласти на $duration';
  }

  @override
  String get trackedNightNoSnoozesLeft => 'Відкладень більше немає';

  @override
  String get trackedNightHoldToStop => 'Утримуй, щоб вимкнути';
}
