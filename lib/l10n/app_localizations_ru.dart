// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get accountDeleteRemovesData => 'Твои данные в приложении';

  @override
  String accountDeleteRemovesSignIn(String email) {
    return 'Твой вход ($email)';
  }

  @override
  String get accountDeleteSubscriptionNote =>
      'Подписка при этом не отменяется: оплата продолжается через магазин приложений, пока ты не отменишь её там.';

  @override
  String get accountDeleteTitle => 'Удалить аккаунт';

  @override
  String get accountDeleteGuestTitle => 'Удалить мои данные';

  @override
  String get accountDeleteIntro =>
      'Это сразу и навсегда удаляет с наших серверов:';

  @override
  String get accountDeleteAfter =>
      'Ты выйдешь из аккаунта. Это нельзя отменить.';

  @override
  String get accountDeleteAlmostDone =>
      'Почти готово: данные удалены, но вход — ещё нет. Попробуй ещё раз, чтобы завершить.';

  @override
  String get accountDeleteFinish => 'Ещё раз';

  @override
  String get accountDeleteConfirmTitle => 'Удалить всё?';

  @override
  String get accountDeleteConfirmBody => 'Твои данные исчезнут навсегда.';

  @override
  String get accountDeleteConfirmAppleBody =>
      'Твои данные исчезнут навсегда. Войди через Apple, чтобы подтвердить.';

  @override
  String get accountDeleteConfirm => 'Удалить';

  @override
  String get accountDeleteSignInTitle => 'Подтверди, что это ты';

  @override
  String get accountDeletePasswordBody =>
      'Введи пароль, чтобы удалить аккаунт.';

  @override
  String get accountDeleteSignInBody => 'Войди ещё раз, чтобы удалить аккаунт.';

  @override
  String get accountDeleteSignInGoogleBody =>
      'Войди ещё раз через Google, чтобы удалить аккаунт.';

  @override
  String get accountDeleteSignInAppleBody =>
      'Войди ещё раз через Apple, чтобы удалить аккаунт.';

  @override
  String get accountDeleteSignInOr => 'или';

  @override
  String get accountDeleteUnavailable =>
      'Удаление аккаунтов пока недоступно, поэтому ничего не удалено.';

  @override
  String get accountDeleteOffline =>
      'Нет подключения, поэтому ничего не удалено. Подключись к интернету и попробуй ещё раз.';

  @override
  String get accountDeletePasswordWrong => 'Неверный пароль';

  @override
  String get accountDeleteOtherAccount =>
      'Это другой аккаунт. Войди в тот, которым пользуешься здесь.';

  @override
  String get accountDeleteTooManyRequests =>
      'Слишком много попыток. Попробуй позже';

  @override
  String get accountDeleteFailed =>
      'Не удалось удалить данные. Попробуй ещё раз';

  @override
  String get accountPrivacyTitle => 'Конфиденциальность';

  @override
  String get accountPrivacyShareUsage => 'Делиться данными об использовании';

  @override
  String get accountPrivacyShareUsageInfo =>
      'Использование, отчёты о сбоях и результаты ночей';

  @override
  String get accountPrivacyPolicy => 'Политика конфиденциальности';

  @override
  String get accountPrivacySaveFailed =>
      'Не удалось сохранить выбор. Попробуй ещё раз';

  @override
  String get accountDeleteAlmostDoneTitle => 'Почти готово';

  @override
  String get accountDeleteAlmostDoneBody =>
      'данные удалены, но вход — ещё нет. Попробуй ещё раз, чтобы завершить.';

  @override
  String get accountKeepNightsTitle => 'Сохрани свои ночи';

  @override
  String get accountKeepNightsMessage =>
      'Аккаунт сохранит твои ночи, если ты сменишь телефон.';

  @override
  String get accountDeletedTitle => 'Аккаунт удалён';

  @override
  String get accountDeletedMessage =>
      'Твои ночи удалены с этого телефона и с нашего сервера.';

  @override
  String get accountDeletedStartAgain => 'Начать заново';

  @override
  String get accountSettingsTitle => 'Настройки';

  @override
  String get accountSettingsAccount => 'Аккаунт';

  @override
  String get accountSettingsHelp => 'Помощь';

  @override
  String get accountSettingsHelpFeedback => 'Помощь и отзывы';

  @override
  String get accountSettingsDataPrivacy => 'Данные и конфиденциальность';

  @override
  String get accountCreate => 'Создать аккаунт';

  @override
  String get accountCreateInfo => 'Сохрани ночи, если сменишь телефон';

  @override
  String get accountSignIn => 'Войти';

  @override
  String get accountSignedIn => 'Вход выполнен';

  @override
  String get accountSignOut => 'Выйти';

  @override
  String get accountMethodEmail => 'Email';

  @override
  String get accountShareAnalytics => 'Делиться аналитикой';

  @override
  String get accountShareAnalyticsInfoAppleHealth =>
      'Никаких значений из Apple Health и записей';

  @override
  String get accountShareAnalyticsInfoHealthConnect =>
      'Никаких значений из Health Connect и записей';

  @override
  String get alarmNotificationTitle => 'Доброе утро';

  @override
  String get alarmNotificationSnooze => 'Отложить';

  @override
  String get alarmNotificationStop => 'Стоп';

  @override
  String get alarmChannel => 'Будильник';

  @override
  String get alarmSettingsUnreadable =>
      'Не удалось прочитать настройки будильника. Показаны стандартные.';

  @override
  String get alarmSettingsNotSaved =>
      'Не удалось сохранить настройки будильника.';

  @override
  String get alarmSection => 'Будильник';

  @override
  String get alarmNotificationsOffLead => 'Уведомления выключены:';

  @override
  String get alarmNotificationsOffMessage =>
      '«Отложить» и «Стоп» только в приложении.';

  @override
  String get alarmTurnOn => 'Включить';

  @override
  String get alarmSmartWindow => 'Умное окно';

  @override
  String get alarmSmartWindowOff => 'Звонит во время подъёма';

  @override
  String get alarmSmartWindowOn => 'Отсюда начинается «Подготовка ко сну»';

  @override
  String get alarmSmartWindowMessage =>
      '«Подготовка ко сну» каждую ночь начинается отсюда.';

  @override
  String get alarmSnooze => 'Повтор сигнала';

  @override
  String get alarmSnoozeMessage => 'Через сколько он зазвонит снова.';

  @override
  String get alarmSnoozeLimit => 'Лимит повторов';

  @override
  String get alarmSnoozeLimitMessage =>
      'После последнего повтора будильник предлагает только «Стоп».';

  @override
  String get alarmOff => 'Выкл.';

  @override
  String get alarmNoLimit => 'Без лимита';

  @override
  String alarmSnoozes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count повтора',
      many: '$count повторов',
      few: '$count повтора',
      one: '$count повтор',
    );
    return '$_temp0';
  }

  @override
  String get announcementsChannelName => 'Новости от GoodNight';

  @override
  String get announcementsChannelDescription =>
      'Новые звуки, функции и советы.';

  @override
  String get appTitle => 'GoodNight';

  @override
  String get appStartFailedTitle => 'Не удалось запустить';

  @override
  String get appStartFailedMessage => 'Проверь подключение и попробуй ещё раз.';

  @override
  String get appTryAgain => 'Ещё раз';

  @override
  String get authSignIn => 'Войти';

  @override
  String get authSignUp => 'Создать аккаунт';

  @override
  String get authSignInWithEmail => 'Войти через email';

  @override
  String get authEmail => 'Email';

  @override
  String get authPassword => 'Пароль';

  @override
  String get authForgotPassword => 'Не помнишь пароль?';

  @override
  String get authSwitchToSignUp => 'Нет аккаунта? Создай';

  @override
  String get authSwitchToSignIn => 'Уже есть аккаунт? Войди';

  @override
  String get authContinueWithGoogle => 'Продолжить с Google';

  @override
  String get authContinueWithApple => 'Продолжить с Apple';

  @override
  String get authUseEmail => 'Войти через email';

  @override
  String get authOtherOptions => 'Другие варианты';

  @override
  String get authContinueAsGuest => 'Продолжить как гость';

  @override
  String get authSigningIn => 'Входим…';

  @override
  String authTerms(String terms, String privacy) {
    return 'Продолжая, ты принимаешь $terms и $privacy.';
  }

  @override
  String get authTermsLink => 'Условия';

  @override
  String get authPrivacyLink => 'Политику конфиденциальности';

  @override
  String get authInvalidEmail => 'Введи правильный email';

  @override
  String get authShortPassword => 'Минимум 6 символов';

  @override
  String get authResetSent => 'Письмо для сброса пароля отправлено';

  @override
  String get authSignInFailed => 'Вход не завершился. Попробуй ещё раз.';

  @override
  String get authLinkFailed => 'Не удалось войти. Попробуй ещё раз.';

  @override
  String get authNotNow => 'Не сейчас';

  @override
  String get authReplaceGuestTitle => 'Использовать существующий аккаунт?';

  @override
  String get authReplaceGuestBody =>
      'Ночи на этом телефоне останутся. С этого момента действуют настройки аккаунта.';

  @override
  String get authReplaceGuestConfirm => 'Использовать аккаунт';

  @override
  String get authVerifyEmailTitle => 'Проверь почту';

  @override
  String get authVerifyEmailBody =>
      'Нажми на ссылку, которую мы отправили, чтобы завершить создание аккаунта. Мы продолжим, как только он будет подтверждён.';

  @override
  String get authSentTo => 'Отправлено на';

  @override
  String get authWaitingForVerification => 'Ждём подтверждения…';

  @override
  String get authResendEmail => 'Отправить ещё раз';

  @override
  String authResendIn(String seconds) {
    return 'Ещё раз через $seconds с';
  }

  @override
  String get authEmailSent => 'Письмо отправлено';

  @override
  String get authUseAnotherAccount => 'Другой email';

  @override
  String get authChangeEmailTitle => 'Сменить email';

  @override
  String get authChangeEmailBody =>
      'Мы отправим новую ссылку. Твои данные останутся в этом аккаунте.';

  @override
  String get authNewEmail => 'Новый email';

  @override
  String get authSendLink => 'Отправить ссылку';

  @override
  String get authSignOutInstead => 'Лучше выйти';

  @override
  String get authVerificationFailed => 'Что-то пошло не так. Попробуй ещё раз.';

  @override
  String get authTooManyEmails =>
      'Подожди минуту, прежде чем отправлять ещё одно письмо.';

  @override
  String get authErrorWrongCredentials => 'Неверный email или пароль';

  @override
  String get authErrorEmailInUse => 'Этот email уже зарегистрирован';

  @override
  String get authErrorWeakPassword => 'Слишком слабый пароль';

  @override
  String get authErrorInvalidEmail => 'Неверный адрес email';

  @override
  String get authErrorRecentLogin => 'Войди ещё раз, чтобы продолжить';

  @override
  String get authErrorSignIn => 'Не удалось войти. Попробуй ещё раз';

  @override
  String get authErrorGeneric => 'Что-то пошло не так. Попробуй ещё раз';

  @override
  String get authSignInWithApple => 'Войти через Apple';

  @override
  String get authEmailHint => 'you@example.com';

  @override
  String get authPasswordHint => 'Минимум 6 символов';

  @override
  String get authOrWithEmail => 'или через email';

  @override
  String get backupNotYet => 'Копии ещё нет';

  @override
  String get backupJustNow => 'Сохранено · только что';

  @override
  String backupMinutesAgo(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Сохранено · $minutes мин назад',
      many: 'Сохранено · $minutes мин назад',
      few: 'Сохранено · $minutes мин назад',
      one: 'Сохранено · $minutes мин назад',
    );
    return '$_temp0';
  }

  @override
  String backupHoursAgo(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Сохранено · $hours ч назад',
      many: 'Сохранено · $hours ч назад',
      few: 'Сохранено · $hours ч назад',
      one: 'Сохранено · $hours ч назад',
    );
    return '$_temp0';
  }

  @override
  String get backupYesterday => 'Сохранено · вчера';

  @override
  String backupDaysAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Сохранено · $days дня назад',
      many: 'Сохранено · $days дней назад',
      few: 'Сохранено · $days дня назад',
      one: 'Сохранено · $days день назад',
    );
    return '$_temp0';
  }

  @override
  String get backupExport => 'Экспортировать ночи';

  @override
  String get backupExportInfo => 'Итоги каждой ночи в CSV и JSON';

  @override
  String get backupDeleteAll => 'Удалить все ночи';

  @override
  String get backupDeleteAllTitle => 'Удалить все ночи?';

  @override
  String get backupDeleteAllMessage =>
      'Все ночи, записи и журналы будут удалены с этого телефона и с нашего сервера. Аккаунт и настройки останутся.';

  @override
  String get backupDeleteAllFailed =>
      'Не удалось удалить все ночи. Попробуй ещё раз.';

  @override
  String get backupExportFailed =>
      'Не удалось экспортировать ночи. Попробуй ещё раз.';

  @override
  String get backupDeletedAll => 'Все ночи удалены';

  @override
  String get captureNotificationChannel => 'Ночь';

  @override
  String get captureNotificationTitle => 'Отслеживаем твою ночь';

  @override
  String get captureMicrophoneOff => 'Микрофон выключен.';

  @override
  String get captureMicrophoneOffMessage => 'Без него ночь не измерить.';

  @override
  String get captureAllowMicrophone => 'Разрешить микрофон';

  @override
  String get commonCancel => 'Отменить';

  @override
  String get commonRetry => 'Повторить';

  @override
  String get coreStageAwake => 'Бодрствование';

  @override
  String get coreStageRem => 'REM';

  @override
  String get coreStageLight => 'Лёгкий';

  @override
  String get coreStageDeep => 'Глубокий';

  @override
  String coreStageDuration(String stage, String duration) {
    return '$stage $duration';
  }

  @override
  String coreStagesLabel(String summary) {
    return 'Фазы сна: $summary';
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
  String get coreSoundSnoring => 'Храп';

  @override
  String get coreSoundCough => 'Кашель';

  @override
  String get coreSoundTalking => 'Разговор';

  @override
  String get coreSoundNoise => 'Шум';

  @override
  String coreSoundHeard(String sound) {
    return '$sound, услышано';
  }

  @override
  String get coreBed => 'Отбой';

  @override
  String get coreWake => 'Подъём';

  @override
  String coreNightTime(String name, String time) {
    return '$name $time';
  }

  @override
  String coreNightTimeNote(String name, String time, String note) {
    return '$name $time, $note';
  }

  @override
  String get coreHoldLabel => 'Удерживай, чтобы завершить ночь';

  @override
  String get coreHoldHint => 'Удерживай, чтобы завершить';

  @override
  String get coreHoldDone => 'Доброе утро';

  @override
  String get coreHoldKeep => 'Удерживай дальше…';

  @override
  String get coreClipDelete => 'Удалить';

  @override
  String coreClipPlayed(String position, String length) {
    return 'Воспроизведено $position из $length';
  }

  @override
  String get coreClipPrevious => 'Предыдущая запись';

  @override
  String get coreClipNext => 'Следующая запись';

  @override
  String get corePause => 'Пауза';

  @override
  String get corePlay => 'Воспроизвести';

  @override
  String get coreClose => 'Закрыть';

  @override
  String get coreBack => 'Назад';

  @override
  String get coreSettings => 'Настройки';

  @override
  String get coreTurnOn => 'Включить';

  @override
  String get corePlacementLabel => 'Телефон на матрасе у подушки, экраном вниз';

  @override
  String get coreTabTonight => 'Сегодня';

  @override
  String get coreTabJournal => 'Журнал';

  @override
  String get coreTabInsights => 'Анализ';

  @override
  String get coreTabSounds => 'Звуки';

  @override
  String get coreScoreNone => 'Без оценки.';

  @override
  String coreScoreNoneReason(String reason) {
    return 'Без оценки. $reason';
  }

  @override
  String coreScore(int score) {
    return 'Оценка $score';
  }

  @override
  String coreScoreWord(int score, String word) {
    return 'Оценка $score, $word';
  }

  @override
  String get coreSounds => 'Звуки';

  @override
  String get coreSoundsNone => 'Звуки: нет';

  @override
  String coreSoundsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Звуки: $count за ночь',
      many: 'Звуки: $count за ночь',
      few: 'Звуки: $count за ночь',
      one: 'Звуки: $count за ночь',
    );
    return '$_temp0';
  }

  @override
  String get corePlayMusic => 'Включить музыку';

  @override
  String get coreMuteMusic => 'Выключить музыку';

  @override
  String coreProgressSteps(int done, int steps) {
    return '$done из $steps';
  }

  @override
  String get coreMetricNoValue => 'нет значения';

  @override
  String get coreMetricBetter => 'лучше';

  @override
  String get coreMetricWorse => 'хуже';

  @override
  String get coreHours => 'Часы';

  @override
  String get coreMinutes => 'Минуты';

  @override
  String get coreHoursUnit => 'ч';

  @override
  String get coreMinutesUnit => 'мин';

  @override
  String get coreAmPm => 'AM или PM';

  @override
  String get coreMoodAwful => 'Ужасно';

  @override
  String get coreMoodPoor => 'Плохо';

  @override
  String get coreMoodOkay => 'Нормально';

  @override
  String get coreMoodGood => 'Хорошо';

  @override
  String get coreMoodGreat => 'Отлично';

  @override
  String get coreMoodLabel => 'Как ты себя чувствуешь';

  @override
  String coreTimeRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get coreDeleteNightTitle => 'Удалить эту ночь?';

  @override
  String coreDeleteNightMessage(String day, String times) {
    return '$day, $times. Её нельзя будет вернуть.';
  }

  @override
  String get coreDeleteNight => 'Удалить ночь';

  @override
  String get coreKeepIt => 'Оставить';

  @override
  String coreSunsetAt(String time) {
    return 'закат $time';
  }

  @override
  String coreSunriseAt(String time) {
    return 'восход $time';
  }

  @override
  String coreBpm(int bpm) {
    return '$bpm уд/мин';
  }

  @override
  String get coreSunset => 'Закат';

  @override
  String get coreSunrise => 'Восход';

  @override
  String coreSunsetTime(String time) {
    return 'Закат $time';
  }

  @override
  String coreSunriseTime(String time) {
    return 'Восход $time';
  }

  @override
  String get corePuffIdle => 'Puff, спокоен';

  @override
  String get corePuffSleepy => 'Puff, сонный';

  @override
  String get corePuffAsleep => 'Puff, спит';

  @override
  String get corePuffWaking => 'Puff, просыпается';

  @override
  String get corePuffHappy => 'Puff, доволен';

  @override
  String get corePuffConcerned => 'Puff, обеспокоен';

  @override
  String get corePuffCelebrating => 'Puff, празднует';

  @override
  String get coreSleepWaveWaves =>
      'Сон идёт волнами, примерно каждые 90 минут.';

  @override
  String get coreSleepWaveLightDeep =>
      'Лёгкий, потом глубокий, потом снова лёгкий.';

  @override
  String get coreSleepWaveHeavy =>
      'Тяжело именно тогда, когда просыпаешься из глубокого сна.';

  @override
  String coreSleepWaveWakeUpBy(String time) {
    return 'Ты просыпаешься к $time. Ночь течёт дальше.';
  }

  @override
  String coreSleepWaveValley(String time) {
    return 'Обычный будильник в $time попал бы в глубокую впадину.';
  }

  @override
  String coreSleepWaveWaits(String time) {
    return 'С $time он ждёт твоего самого лёгкого момента.';
  }

  @override
  String get coreSleepWaveEarly =>
      'Чуть раньше, в лёгком сне: лучшее утро, а не потерянный сон.';

  @override
  String get coreSleepWaveWhatIf => 'А ЧТО ЕСЛИ';

  @override
  String coreSleepWavePlain(String time) {
    return 'Обычный будильник в $time: разбитость';
  }

  @override
  String get coreSleepWavePlainAlarm => 'обычный будильник';

  @override
  String coreSleepWaveWakeBy(String time) {
    return 'Подъём к $time';
  }

  @override
  String get coreSleepWaveLight => 'лёгкий';

  @override
  String get coreSleepWaveDeep => 'глубокий';

  @override
  String get coreSleepWaveCycle => 'около 90 мин';

  @override
  String get coreTourPhoneRests => 'Телефон лежит на матрасе у твоей подушки.';

  @override
  String get coreTourFeelsBreathing =>
      'Он чувствует твоё ровное дыхание и лёгкие движения.';

  @override
  String get coreTourBecomeStages =>
      'Из них складываются фазы сна: лёгкий, глубокий, бодрствование.';

  @override
  String get coreTourMicrophone => 'Микрофон тоже слушает ночь.';

  @override
  String get coreTourSoundsKinds => 'Храп, кашель, пара слов во сне.';

  @override
  String get coreTourEachLands =>
      'Каждый звук ложится на твою ночь в своё время.';

  @override
  String get coreTourBreathing => 'Дыхание, движения';

  @override
  String get coreTourStages => 'Фазы';

  @override
  String get coreTapToSkip => 'Коснись, чтобы пропустить';

  @override
  String get coreTourNightTitle => 'Ночь, пятница';

  @override
  String get coreTourScoreWord => 'Хорошо';

  @override
  String get coreTourSource => 'Телефон · фазы примерные';

  @override
  String get coreTourHowWeMeasure => 'Как мы измеряем';

  @override
  String coreTourInBed(String duration) {
    return '$duration в постели';
  }

  @override
  String coreClips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count записи',
      many: '$count записей',
      few: '$count записи',
      one: '$count запись',
    );
    return '$_temp0';
  }

  @override
  String get coreTourTimeAsleep => 'Время сна';

  @override
  String get coreTourFellAsleepIn => 'Засыпание';

  @override
  String get coreTourEfficiency => 'Эффективность';

  @override
  String get coreTourWokeUp => 'Пробуждения';

  @override
  String coreTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count раза',
      many: '$count раз',
      few: '$count раза',
      one: '$count раз',
    );
    return '$_temp0';
  }

  @override
  String get coreSkip => 'Пропустить';

  @override
  String get coreAllSounds => 'Все звуки';

  @override
  String get coreOrbCloseLevel => 'Закрыть громкость';

  @override
  String get coreOrbSetLevel => 'Настроить громкость';

  @override
  String coreOrbDownloading(String name) {
    return '$name, загружается';
  }

  @override
  String coreOrbInMix(String name) {
    return '$name, в твоём миксе';
  }

  @override
  String coreOrbNotInMix(String name) {
    return '$name, не в миксе';
  }

  @override
  String coreOrbVolume(String name) {
    return '$name, громкость';
  }

  @override
  String get coreHowOften => 'Как часто';

  @override
  String coreHowOftenOf(int n, int count) {
    return 'Как часто, $n из $count';
  }

  @override
  String get feedbackTitle => 'Помощь и отзывы';

  @override
  String get feedbackMessage => 'Сообщение';

  @override
  String get feedbackMessageHint =>
      'Расскажи, что случилось или чего тебе хочется…';

  @override
  String get feedbackEmail => 'Email для ответа';

  @override
  String get feedbackNote =>
      'Мы добавляем версию приложения, устройство и ID аккаунта, чтобы помочь быстрее.';

  @override
  String get feedbackSend => 'Отправить';

  @override
  String get feedbackSent => 'Спасибо! Твоё сообщение уже в пути.';

  @override
  String get feedbackFailed =>
      'Не удалось отправить сообщение. Попробуй ещё раз.';

  @override
  String get feedbackOffline => 'Нет подключения к интернету';

  @override
  String get feedbackEmptyMessage => 'Сначала напиши сообщение';

  @override
  String get feedbackBadEmail =>
      'Введи правильный email или оставь поле пустым';

  @override
  String get feedbackEmailHint => 'you@example.com';

  @override
  String formatMinutes(int minutes) {
    return '$minutes мин';
  }

  @override
  String formatHours(int hours) {
    return '$hours ч';
  }

  @override
  String formatHoursMinutes(int hours, int minutes) {
    return '$hours ч $minutes мин';
  }

  @override
  String get gateUpdateRequiredTitle => 'Пора обновиться';

  @override
  String get gateUpdateRequiredMessage =>
      'Эта версия GoodNight больше не поддерживается. Обнови приложение, чтобы и дальше отслеживать ночи.';

  @override
  String get gateUpdate => 'Обновить';

  @override
  String get gateMaintenanceTitle => 'Технические работы';

  @override
  String get gateMaintenanceMessage =>
      'Мы кое-что улучшаем. Попробуй ещё раз чуть позже.';

  @override
  String get gateTryAgain => 'Ещё раз';

  @override
  String get gateChecking => 'Проверяем';

  @override
  String get gateUpdateAvailableTitle => 'Готова новая версия';

  @override
  String get gateUpdateAvailableMessage =>
      'Обнови GoodNight, чтобы получить свежие исправления и улучшения.';

  @override
  String get gateLater => 'Позже';

  @override
  String get hapticsNotSaved => 'Не удалось сохранить виброотклик.';

  @override
  String get hapticsTitle => 'Виброотклик';

  @override
  String get hapticsSubtitle => 'Лёгкие касания в важные моменты';

  @override
  String healthNotReached(String source) {
    return 'Не удалось связаться с $source.';
  }

  @override
  String get healthRowSubtitle => 'Ночи с твоих часов';

  @override
  String get healthNotInstalled => 'Не установлено';

  @override
  String get healthOff => 'Выкл.';

  @override
  String get healthNoData => 'Данных пока нет';

  @override
  String get healthReading => 'Читаем';

  @override
  String get healthOpenHealthApp => 'Открыть «Здоровье»';

  @override
  String get healthOpenHealthConnect => 'Открыть Health Connect';

  @override
  String get healthReadsSleep => 'Сон и его фазы';

  @override
  String get healthReadsHeart => 'Пульс и ВСР';

  @override
  String get healthReadsBreathing => 'Частота дыхания и кислород в крови';

  @override
  String get healthReadsTemperature => 'Температура запястья';

  @override
  String get healthReadsActivity => 'Шаги и тренировки';

  @override
  String get healthOnlyReadsHealth =>
      'GoodNight только читает. Он никогда не записывает в «Здоровье».';

  @override
  String get healthOnlyReadsHealthConnect =>
      'GoodNight только читает. Он никогда не записывает в Health Connect.';

  @override
  String get healthConnectNotInstalled =>
      'Health Connect пока нет на этом телефоне.';

  @override
  String get healthGetHealthConnect => 'Установить Health Connect';

  @override
  String get healthNothingFromHealth => 'Из «Здоровья» пока ничего не пришло.';

  @override
  String get healthNothingFromHealthConnect =>
      'Из Health Connect пока ничего не пришло.';

  @override
  String get healthNoDataIos =>
      'iOS не сообщает приложениям, какие разрешения выданы. Если доступ ко сну разрешён, следующая ночь с часов появится здесь утром. Если ничего не приходит, включи GoodNight в приложении «Здоровье».';

  @override
  String get healthNoDataAndroid =>
      'Если приложение твоих часов записывает сон в Health Connect, следующая ночь появится здесь утром.';

  @override
  String get healthOffMessage =>
      'Ночи с твоих часов приходят каждое утро вместе с фазами, а с ними:';

  @override
  String healthConnect(String source) {
    return 'Подключить $source';
  }

  @override
  String get healthIosAsksNext => 'Дальше спросит iOS.';

  @override
  String get healthHealthConnectAsksNext => 'Дальше спросит Health Connect.';

  @override
  String healthLastNight(String source) {
    return 'Прошлая ночь из $source.';
  }

  @override
  String healthLastNightReadAt(String source, String time) {
    return 'Прошлая ночь из $source, прочитано в $time.';
  }

  @override
  String get insightsTitle => 'Анализ';

  @override
  String get insightsFailedTitle => 'Не удалось открыть ночи';

  @override
  String get insightsFailedMessage => 'На этом телефоне что-то пошло не так.';

  @override
  String get insightsTryAgain => 'Ещё раз';

  @override
  String get insightsWeek => 'Неделя';

  @override
  String get insightsMonth => 'Месяц';

  @override
  String get insightsPreviousWeek => 'Предыдущая неделя';

  @override
  String get insightsPreviousMonth => 'Предыдущий месяц';

  @override
  String get insightsNextWeek => 'Следующая неделя';

  @override
  String get insightsNextMonth => 'Следующий месяц';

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
      other: '$count ночи',
      many: '$count ночей',
      few: '$count ночи',
      one: '$count ночь',
    );
    return '$_temp0';
  }

  @override
  String insightsPeriodNightsAgainst(int count, String period) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ночи',
      many: '$count ночей',
      few: '$count ночи',
      one: '$count ночь',
    );
    return '$_temp0 · в сравнении с $period';
  }

  @override
  String insightsNightsToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ещё $count ночи',
      many: 'Ещё $count ночей',
      few: 'Ещё $count ночи',
      one: 'Ещё $count ночь',
    );
    return '$_temp0';
  }

  @override
  String insightsFewNightsWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Только $count ночи на этой неделе',
      many: 'Только $count ночей на этой неделе',
      few: 'Только $count ночи на этой неделе',
      one: 'Только $count ночь на этой неделе',
      zero: 'На этой неделе ночей нет',
    );
    return '$_temp0';
  }

  @override
  String insightsFewNightsMonth(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Только $count ночи в этом месяце',
      many: 'Только $count ночей в этом месяце',
      few: 'Только $count ночи в этом месяце',
      one: 'Только $count ночь в этом месяце',
      zero: 'В этом месяце ночей нет',
    );
    return '$_temp0';
  }

  @override
  String get insightsFirstWeekMessage =>
      'Твоя первая неделя появится здесь после трёх ночей.';

  @override
  String get insightsFirstMonthMessage =>
      'Твой первый месяц появится здесь после трёх ночей.';

  @override
  String get insightsWeekNeedsNights =>
      'Чтобы показать неделю, нужно три ночи.';

  @override
  String get insightsMonthNeedsNights =>
      'Чтобы показать месяц, нужно три ночи.';

  @override
  String get insightsScore => 'Оценка';

  @override
  String get insightsAverage => 'среднее';

  @override
  String get insightsTimeAsleep => 'Время сна';

  @override
  String get insightsScoreSemantic => 'Оценка за каждую ночь';

  @override
  String insightsScoreSemanticAverage(int average) {
    return 'Оценка за каждую ночь, в среднем $average';
  }

  @override
  String get insightsTimeAsleepSemantic =>
      'Время сна за каждую ночь в сравнении с целью';

  @override
  String get insightsScoreSameWeek => 'Как и на прошлой неделе';

  @override
  String get insightsScoreSameMonth => 'Как и в прошлом месяце';

  @override
  String insightsScoreChangeWeek(String change) {
    return '$change к прошлой неделе';
  }

  @override
  String insightsScoreChangeMonth(String change) {
    return '$change к прошлому месяцу';
  }

  @override
  String get insightsGoalExact => 'ровно по цели';

  @override
  String insightsGoalUnder(String distance, String goal) {
    return 'на $distance меньше цели $goal';
  }

  @override
  String insightsGoalOver(String distance, String goal) {
    return 'на $distance больше цели $goal';
  }

  @override
  String insightsGoalReached(int reached, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ночи',
      many: '$count ночей',
      few: '$count ночей',
      one: '$count ночи',
    );
    return 'Цели достигли $reached из $_temp0.';
  }

  @override
  String get insightsBedAndWake => 'Отбой и подъём';

  @override
  String insightsTargets(String bed, String wake) {
    return 'цели $bed – $wake';
  }

  @override
  String insightsClockRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get insightsOnAverage => 'в среднем';

  @override
  String insightsBedWakeSemantic(String bed, String wake) {
    return 'Время отбоя и подъёма за каждую ночь, в среднем с $bed до $wake';
  }

  @override
  String get insightsSunTitle => 'Отбой, подъём и солнце';

  @override
  String insightsDaylightLength(String length) {
    return 'Световой день $length';
  }

  @override
  String insightsSunSemantic(String sunset, String sunrise) {
    return 'Время отбоя и подъёма за каждую ночь в сравнении со световым днём, закат $sunset, восход $sunrise';
  }

  @override
  String get insightsAsleep => 'Сон';

  @override
  String get insightsDaylight => 'Световой день';

  @override
  String get insightsWakeAroundSunrise => 'Ты просыпаешься около восхода.';

  @override
  String insightsWakeBeforeSunrise(String duration) {
    return 'Ты просыпаешься примерно за $duration до восхода.';
  }

  @override
  String insightsWakeAfterSunrise(String duration) {
    return 'Ты просыпаешься примерно через $duration после восхода.';
  }

  @override
  String insightsDaysAsLong(String day) {
    return 'Дни такие же длинные, как $day.';
  }

  @override
  String insightsDaysShorter(String duration, String day) {
    return 'Дни на $duration короче, чем $day.';
  }

  @override
  String insightsDaysLonger(String duration, String day) {
    return 'Дни на $duration длиннее, чем $day.';
  }

  @override
  String insightsDayInYear(String day, int year) {
    return '$day $year';
  }

  @override
  String get insightsRegularity => 'Регулярность';

  @override
  String get insightsBedSpread => 'Разброс отбоя';

  @override
  String get insightsWakeSpread => 'Разброс подъёма';

  @override
  String insightsSpreadValue(String duration) {
    return '± $duration';
  }

  @override
  String get insightsSpreadSame => 'Так же стабильно';

  @override
  String insightsSpreadSteadier(String duration) {
    return 'На $duration стабильнее';
  }

  @override
  String insightsSpreadLessSteady(String duration) {
    return 'На $duration менее стабильно';
  }

  @override
  String get insightsSpreadNote =>
      'Насколько обычная ночь отклоняется от твоего среднего времени.';

  @override
  String get insightsStages => 'Фазы';

  @override
  String insightsStagesNote(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ночи',
      many: '$count ночей',
      few: '$count ночи',
      one: '$count ночь',
    );
    return '$_temp0 · средняя ночь';
  }

  @override
  String get insightsSleepDebt => 'Недосып';

  @override
  String get insightsDebtLastDays => 'последние 14 дней';

  @override
  String get insightsDebtOverLastDays => 'за последние 14 дней';

  @override
  String get insightsDebtOverTheseDays => 'за эти 14 дней';

  @override
  String insightsDebtSemanticLastDays(String debt) {
    return 'Недосып за последние 14 дней: $debt';
  }

  @override
  String insightsDebtSemanticPeriod(String period, String debt) {
    return 'Недосып за $period: $debt';
  }

  @override
  String insightsDebtNote(String goal) {
    return 'Каждая ночь меньше $goal увеличивает его, каждая ночь сверх этого немного возвращает.';
  }

  @override
  String get insightsFactors => 'Факторы';

  @override
  String get insightsLast90Days => 'последние 90 дней';

  @override
  String get insightsFactorsWaiting =>
      'Фактор появится, когда за последние 90 дней наберётся 5 ночей с ним и 5 без него.';

  @override
  String get insightsFactorsIntro =>
      'Твои ночи с каждым фактором в сравнении с ночами без него. Не причина, только то, что было.';

  @override
  String get insightsFactorBarsScore =>
      'Столбцы: оценка в эти ночи в сравнении с ночами без фактора. Коснись столбца, чтобы прочитать.';

  @override
  String get insightsFactorBarsTimeAsleep =>
      'Столбцы: минуты сна в эти ночи в сравнении с ночами без фактора. Коснись столбца, чтобы прочитать.';

  @override
  String get insightsFactorActiveDay => 'Активный день';

  @override
  String get insightsFactorWorkout => 'Тренировка';

  @override
  String get insightsFactorLateWorkout => 'Поздняя тренировка';

  @override
  String get insightsTagCaffeineLate => 'Поздний кофеин';

  @override
  String get insightsTagAlcohol => 'Алкоголь';

  @override
  String get insightsTagLateMeal => 'Поздний ужин';

  @override
  String get insightsTagExercise => 'Спорт';

  @override
  String get insightsTagStress => 'Стресс';

  @override
  String get insightsTagScreenInBed => 'Экран в постели';

  @override
  String get insightsTagNap => 'Дневной сон';

  @override
  String get insightsTagUnwell => 'Недомогание';

  @override
  String get insightsTagInSentenceCaffeineLate => 'поздний кофеин';

  @override
  String get insightsTagInSentenceAlcohol => 'алкоголь';

  @override
  String get insightsTagInSentenceLateMeal => 'поздний ужин';

  @override
  String get insightsTagInSentenceExercise => 'спорт';

  @override
  String get insightsTagInSentenceStress => 'стресс';

  @override
  String get insightsTagInSentenceScreenInBed => 'экран в постели';

  @override
  String get insightsTagInSentenceNap => 'дневной сон';

  @override
  String get insightsTagInSentenceUnwell => 'недомогание';

  @override
  String get insightsNightsWithCaffeineLate => 'с поздним кофеином';

  @override
  String get insightsNightsWithAlcohol => 'с алкоголем';

  @override
  String get insightsNightsWithLateMeal => 'с поздним ужином';

  @override
  String get insightsNightsWithExercise => 'со спортом';

  @override
  String get insightsNightsWithStress => 'со стрессом';

  @override
  String get insightsNightsWithScreenInBed => 'с экраном в постели';

  @override
  String get insightsNightsAfterNap => 'после дневного сна';

  @override
  String get insightsNightsWhenUnwell => 'при недомогании';

  @override
  String get insightsNightsAfterActiveDay => 'после активного дня';

  @override
  String get insightsNightsAfterWorkout => 'после тренировки';

  @override
  String get insightsNightsAfterLateWorkout => 'после поздней тренировки';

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
      other: '$count ночи',
      many: '$count ночей',
      few: '$count ночи',
      one: '$count ночь',
    );
    String _temp1 = intl.Intl.selectLogic(score, {
      'lower': 'твоя оценка была на $points ниже',
      'higher': 'твоя оценка была на $points выше',
      'other': 'твоя оценка не изменилась',
    });
    String _temp2 = intl.Intl.selectLogic(slept, {
      'less': 'сна было на $duration меньше',
      'more': 'сна было на $duration больше',
      'other': 'сна было столько же',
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
      other: '$count ночи',
      many: '$count ночей',
      few: '$count ночи',
      one: '$count ночь',
    );
    String _temp1 = intl.Intl.selectLogic(score, {
      'lower': 'твоя оценка была на $points ниже',
      'higher': 'твоя оценка была на $points выше',
      'other': 'твоя оценка не изменилась',
    });
    String _temp2 = intl.Intl.selectLogic(slept, {
      'less': 'сна было на $duration меньше',
      'more': 'сна было на $duration больше',
      'other': 'сна было столько же',
    });
    return 'Данные из $source. За $_temp0 $nights $_temp1, а $_temp2.';
  }

  @override
  String insightsFactorProgressWith(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total ночи',
      many: '$total ночей',
      few: '$total ночей',
      one: '$total ночи',
    );
    return '$count из $_temp0 с ним';
  }

  @override
  String insightsFactorProgressWithout(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total ночи',
      many: '$total ночей',
      few: '$total ночей',
      one: '$total ночи',
    );
    return '$count из $_temp0 без него';
  }

  @override
  String insightsGatheringOne(String first) {
    return '$first: ночи ещё набираются.';
  }

  @override
  String insightsGatheringTwo(String first, String second) {
    return '$first и $second: ночи ещё набираются.';
  }

  @override
  String insightsGatheringMore(String first, String second, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count метки',
      many: '$count меток',
      few: '$count метки',
      one: '$count метка',
    );
    return '$first, $second и ещё $_temp0: ночи ещё набираются.';
  }

  @override
  String get journalTitle => 'Журнал';

  @override
  String get journalAddNight => 'Добавить ночь';

  @override
  String get journalDeleteFailed =>
      'Не удалось удалить ночь. Попробуй ещё раз.';

  @override
  String get journalLoadFailedTitle => 'Не удалось открыть ночи';

  @override
  String get journalLoadFailedMessage =>
      'На этом телефоне что-то пошло не так.';

  @override
  String get journalTryAgain => 'Ещё раз';

  @override
  String get journalEmptyTitle => 'Ночей пока нет';

  @override
  String get journalEmptyMessage =>
      'Твои ночи будут собираться здесь, по одной каждое утро.';

  @override
  String journalMonthAverages(int score, String duration) {
    return 'Ср. $score · $duration';
  }

  @override
  String get journalDelete => 'Удалить';

  @override
  String get journalManual => 'Вручную';

  @override
  String get journalEditNight => 'Изменить ночь';

  @override
  String get journalAddNightMessage =>
      'Время отбоя и подъёма даёт частичную оценку.';

  @override
  String get journalEditNightMessage => 'Добавлено тобой · частичная оценка';

  @override
  String get journalSave => 'Сохранить';

  @override
  String get journalDeleteNight => 'Удалить ночь';

  @override
  String get journalWakeNotAfterBed => 'Подъём должен быть позже отбоя';

  @override
  String journalTooLong(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Ночь может длиться не больше $hours часа',
      many: 'Ночь может длиться не больше $hours часов',
      few: 'Ночь может длиться не больше $hours часов',
      one: 'Ночь может длиться не больше $hours часа',
    );
    return '$_temp0';
  }

  @override
  String get journalInFuture => 'Эта ночь ещё не закончилась';

  @override
  String get journalWokeUpOn => 'День пробуждения';

  @override
  String journalDayTaken(String day) {
    return 'На $day у тебя уже есть ночь';
  }

  @override
  String get journalOpenIt => 'Открыть';

  @override
  String get journalBedTime => 'Отбой';

  @override
  String get journalWakeTime => 'Подъём';

  @override
  String journalInBed(String duration) {
    return '$duration в постели';
  }

  @override
  String get journalSaveFailed =>
      'Не удалось сохранить ночь. Попробуй ещё раз.';

  @override
  String get journalWokeUpOnMessage => 'Ночь относится ко дню пробуждения.';

  @override
  String get journalDone => 'Готово';

  @override
  String get journalToday => 'Сегодня';

  @override
  String get journalYesterday => 'Вчера';

  @override
  String get languageTitle => 'Язык';

  @override
  String get languagePhone => 'Язык телефона';

  @override
  String languagePhoneNow(String language) {
    return 'Язык телефона ($language)';
  }

  @override
  String get languageSaveFailed => 'Не удалось сохранить язык.';

  @override
  String get nightTagCaffeineLate => 'Поздний кофеин';

  @override
  String get nightTagAlcohol => 'Алкоголь';

  @override
  String get nightTagLateMeal => 'Поздний ужин';

  @override
  String get nightTagExercise => 'Спорт';

  @override
  String get nightTagStress => 'Стресс';

  @override
  String get nightTagScreenInBed => 'Экран в постели';

  @override
  String get nightTagNap => 'Дневной сон';

  @override
  String get nightTagUnwell => 'Недомогание';

  @override
  String get nightTargetsReadFailed => 'Не удалось прочитать твои цели сна.';

  @override
  String get nightTargetsSaveFailed => 'Не удалось сохранить твои цели сна.';

  @override
  String get nightSettingsSection => 'Сон';

  @override
  String get nightSleepGoal => 'Цель сна';

  @override
  String get nightWakeUpBy => 'Подъём к';

  @override
  String nightWakeOutOfRange(String earliest, String latest) {
    return 'Подъём должен быть между $earliest и $latest.';
  }

  @override
  String nightGoalTooLong(String longest) {
    return 'Цель сна — не больше $longest.';
  }

  @override
  String get nightBed => 'Отбой';

  @override
  String get nightBedSubtitle => 'По твоей цели и умному окну';

  @override
  String get nightSave => 'Сохранить';

  @override
  String nightActivityWakeUpBy(String time) {
    return 'Подъём к $time';
  }

  @override
  String nightActivitySmartFrom(String time) {
    return 'Умное окно с $time';
  }

  @override
  String get nightActivitySnoozed => 'Отложен';

  @override
  String nightActivityRingsAgainAt(String time) {
    return 'Снова в $time';
  }

  @override
  String get nightActivityGoodMorning => 'Доброе утро';

  @override
  String nightActivityWakeUpByRangAt(String wake, String rang) {
    return 'Подъём к $wake · звонил в $rang';
  }

  @override
  String get nightActivityTapToEnd => 'Коснись, чтобы завершить ночь';

  @override
  String nightActivitySnooze(String duration) {
    return 'Отложить на $duration';
  }

  @override
  String get nightActivityStop => 'Стоп';

  @override
  String get onboardingContinue => 'Далее';

  @override
  String get onboardingNotNow => 'Не сейчас';

  @override
  String get onboardingTryAgain => 'Ещё раз';

  @override
  String get onboardingSave => 'Сохранить';

  @override
  String get onboardingBack => 'Назад';

  @override
  String get onboardingHaveAccount => 'У меня уже есть аккаунт';

  @override
  String onboardingSystemAsksNext(String system) {
    return 'Дальше спросит $system.';
  }

  @override
  String get onboardingStoreAppleHealth => 'Apple Health';

  @override
  String get onboardingStoreHealthApp => 'Здоровье';

  @override
  String get onboardingStoreHealthConnect => 'Health Connect';

  @override
  String get onboardingFinishSignInFailed => 'Не удалось завершить вход.';

  @override
  String get onboardingWelcomeTitle => 'Сон, измеренный бережно';

  @override
  String get onboardingWelcomeBody =>
      'Puff будет узнавать твои ночи вместе с тобой. Несколько вопросов — и начинаешь уже сегодня.';

  @override
  String get onboardingWelcomeStart => 'Начать';

  @override
  String get onboardingReasonsTitle => 'Что привело тебя сюда?';

  @override
  String get onboardingReasonsSubtitle =>
      'Выбери всё, что подходит. На этом построим твой план.';

  @override
  String get onboardingReasonFallingAsleep => 'Засыпание';

  @override
  String get onboardingReasonSleepingThrough =>
      'Спать всю ночь без пробуждений';

  @override
  String get onboardingReasonWakingRested => 'Бодрое пробуждение';

  @override
  String get onboardingReasonUnderstandingSleep => 'Понять свой сон';

  @override
  String get onboardingReasonSnoring => 'Храп';

  @override
  String get onboardingFactorsTitle => 'Что влияет на твой сон?';

  @override
  String get onboardingFactorsSubtitle =>
      'Выбери всё, что касается тебя. С этого начнутся советы и то, что будет слушать Puff.';

  @override
  String get onboardingFactorStress => 'Стресс';

  @override
  String get onboardingFactorSnoring => 'Храп';

  @override
  String get onboardingFactorLateScreens => 'Экраны допоздна';

  @override
  String get onboardingFactorIrregularSchedule => 'Нерегулярный график';

  @override
  String get onboardingFactorRacingThoughts => 'Навязчивые мысли';

  @override
  String get onboardingFactorTemperature => 'Температура';

  @override
  String get onboardingFactorPartner => 'Партнёр';

  @override
  String get onboardingFactorChildren => 'Дети';

  @override
  String get onboardingFactorPet => 'Питомец';

  @override
  String get onboardingFactorNoise => 'Шум';

  @override
  String get onboardingFactorBathroomBreaks => 'Походы в туалет';

  @override
  String get onboardingFactorCaffeine => 'Кофеин';

  @override
  String get onboardingFactorAlcohol => 'Алкоголь';

  @override
  String get onboardingSexTitle => 'Твой пол?';

  @override
  String get onboardingSexSubtitle =>
      'Сон меняется с годами по-разному. Это только уточняет твой анализ.';

  @override
  String get onboardingSexFemale => 'Женский';

  @override
  String get onboardingSexMale => 'Мужской';

  @override
  String get onboardingSexNotSaid => 'Не указывать';

  @override
  String get onboardingAgeTitle => 'Сколько тебе лет?';

  @override
  String get onboardingAgeSubtitle =>
      'Потребность во сне меняется с возрастом.';

  @override
  String onboardingAgeUnit(int age) {
    String _temp0 = intl.Intl.pluralLogic(
      age,
      locale: localeName,
      other: 'года',
      many: 'лет',
      few: 'года',
      one: 'год',
    );
    return '$_temp0';
  }

  @override
  String get onboardingAgeNotSaid => 'Не указывать';

  @override
  String get onboardingConsentTitle => 'Твои данные о сне';

  @override
  String get onboardingConsentProcessTitle => 'Что мы обрабатываем';

  @override
  String onboardingConsentProcessBody(String store) {
    return 'Как ты двигаешься и как звучит твоя комната ночью, твои ответы и, если разрешишь, $store.';
  }

  @override
  String get onboardingConsentWhereTitle => 'Куда это идёт';

  @override
  String get onboardingConsentWhereBody =>
      'Каждая ночь сохраняется в твоём аккаунте и помогает обучать модель сна GoodNight. Для обучения передаются и короткие записи ночных звуков, даже если выключить «Сохранять записи», и технические заметки: например, когда приложение было открыто или воспроизводило звук, прерывания вроде звонков и громкость телефона.';

  @override
  String get onboardingConsentAnalyticsTitle =>
      'Аналитика и отчёты о сбоях включены';

  @override
  String onboardingConsentAnalyticsBody(String store) {
    return 'Привязаны к случайному ID, а не к имени. Соглашаясь, ты добавляешь и результаты ночей, которые измеряет телефон, и источник каждой ночи, но никогда значения из $store или записи. Их можно выключить в Настройках.';
  }

  @override
  String get onboardingConsentAgree => 'Согласиться и продолжить';

  @override
  String get onboardingConsentPolicy => 'Прочитать политику конфиденциальности';

  @override
  String get onboardingConsentReadOn => 'Читать дальше';

  @override
  String get onboardingConsentNotReady =>
      'Пока не время? Твои ответы остаются на этом телефоне, пока ты не согласишься.';

  @override
  String get onboardingConsentFailed =>
      'Не удалось сохранить согласие. Попробуй ещё раз.';

  @override
  String get onboardingHealthPastTitle => 'Твои прошлые ночи';

  @override
  String onboardingHealthPastBody(String store) {
    return 'GoodNight прочитает ночи, которые уже есть в приложении $store, и твой план начнётся с них.';
  }

  @override
  String get onboardingHealthStagesTitle => 'Фазы с часов';

  @override
  String get onboardingHealthStagesBodyApple =>
      'Спи с Apple Watch — и добавятся фазы и пульс.';

  @override
  String get onboardingHealthStagesBodyAndroid =>
      'Спи с часами или браслетом — и добавятся фазы и пульс.';

  @override
  String get onboardingHealthReadOnlyTitle => 'Только чтение';

  @override
  String get onboardingHealthReadOnlyBody =>
      'Нет часов? GoodNight работает и без них.';

  @override
  String onboardingHealthAllow(String store) {
    return 'Разрешить $store';
  }

  @override
  String get onboardingSleepSoFarTitle => 'Твой сон до сих пор';

  @override
  String onboardingSleepSoFarSubtitle(String store) {
    return 'Из $store. Коснись времени, чтобы изменить.';
  }

  @override
  String get onboardingSleepSoFarConfirm => 'Всё верно';

  @override
  String get onboardingUsualSleepTitle => 'Когда ты обычно спишь?';

  @override
  String get onboardingUsualSleepSubtitle =>
      'Это можно изменить в любой момент.';

  @override
  String onboardingNoHistory(String store) {
    return 'В $store пока нет истории сна, так что начни со своего обычного времени.';
  }

  @override
  String get onboardingBedTime => 'Отбой';

  @override
  String get onboardingWakeTime => 'Подъём';

  @override
  String onboardingGoalLine(String goal) {
    return '$goal сна · твоя цель';
  }

  @override
  String get onboardingGoalNote => 'Её можно изменить в Настройках.';

  @override
  String onboardingHealthNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Твой сон за $count ночи',
      many: 'Твой сон за $count ночей',
      few: 'Твой сон за $count ночи',
      one: 'Твой сон за $count ночь',
    );
    return '$_temp0';
  }

  @override
  String onboardingHealthSource(String store, String source) {
    return '$store · $source';
  }

  @override
  String get onboardingInBedOnAverage => 'в постели в среднем';

  @override
  String get onboardingUsualBedTime => 'Обычный отбой';

  @override
  String get onboardingUsualWakeTime => 'Обычный подъём';

  @override
  String onboardingChartNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'За $count ночи',
      many: 'За $count ночей',
      few: 'За $count ночи',
      one: 'За $count ночь',
    );
    return '$_temp0';
  }

  @override
  String onboardingChartSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Время отбоя и подъёма за $count ночи',
      many: 'Время отбоя и подъёма за $count ночей',
      few: 'Время отбоя и подъёма за $count ночи',
      one: 'Время отбоя и подъёма за $count ночь',
    );
    return '$_temp0';
  }

  @override
  String onboardingHealthSays(String time) {
    return 'Данные о здоровье: $time. Выбери, что ближе к правде.';
  }

  @override
  String onboardingTimeSemantics(String label, String time) {
    return '$label, $time';
  }

  @override
  String get onboardingWatchTitle => 'Ты спишь с часами?';

  @override
  String onboardingWatchSubtitle(String store) {
    return 'GoodNight берёт их данные из $store.';
  }

  @override
  String get onboardingWatchPhoneOnly => 'Нет, только телефон';

  @override
  String get onboardingWatchApple => 'Apple Watch';

  @override
  String get onboardingWatchOther => 'Другие часы или браслет';

  @override
  String get onboardingWatchAny => 'Часы или браслет';

  @override
  String get onboardingWatchNote =>
      'С часами фазы берутся с них, а звуки — с телефона.';

  @override
  String get onboardingTourMorningTitle => 'Каждое утро — короткий повтор';

  @override
  String get onboardingTourMorningBody =>
      'Твоя ночь прокручивается за несколько секунд, а потом появляется отчёт.';

  @override
  String get onboardingListeningFailed => 'Не удалось послушать комнату.';

  @override
  String get onboardingListeningTitle => 'Послушаем твою комнату';

  @override
  String get onboardingListeningTryIt =>
      'Попробуй сейчас: скажи что-нибудь или хлопни. Смотри, как растёт уровень.';

  @override
  String get onboardingListeningAllow => 'Разрешить микрофон';

  @override
  String get onboardingListeningRefusedTitle => 'Puff не слышит твою комнату';

  @override
  String get onboardingListeningRefusedBody =>
      'Без микрофона телефон не слышит твои ночи. Разрешить его можно позже в Настройках.';

  @override
  String get onboardingListeningPrompt =>
      'Кашляни, скажи что-нибудь или пошуми.';

  @override
  String get onboardingRoomLevelUnknown => 'Уровень шума неизвестен';

  @override
  String onboardingRoomLevel(int level) {
    String _temp0 = intl.Intl.pluralLogic(
      level,
      locale: localeName,
      other: 'Уровень шума $level децибела',
      many: 'Уровень шума $level децибел',
      few: 'Уровень шума $level децибела',
      one: 'Уровень шума $level децибел',
    );
    return '$_temp0';
  }

  @override
  String get onboardingLevelUnknown => '– дБ';

  @override
  String onboardingLevel(int level) {
    return '$level дБ';
  }

  @override
  String get onboardingOpenSettings => 'Открыть Настройки';

  @override
  String onboardingRoomRests(int level) {
    return 'Фон комнаты — $level дБ';
  }

  @override
  String get onboardingRoomRestsNote => 'Ночью Puff отмечает всё, что громче.';

  @override
  String get onboardingAlarmSaveFailed => 'Не удалось сохранить будильник.';

  @override
  String get onboardingWakeUpBy => 'Подъём к';

  @override
  String onboardingWakeUpBySemantics(String time) {
    return 'Подъём к $time';
  }

  @override
  String get onboardingWindowOff => 'Выкл.';

  @override
  String onboardingAlarmAtWake(String wake) {
    return 'В $wake, даже в глубоком сне.';
  }

  @override
  String onboardingAlarmBetween(String from, String wake) {
    return 'Между $from и $wake, в твой самый лёгкий момент.';
  }

  @override
  String onboardingBedStays(String bed, String goal) {
    return 'Отбой остаётся в $bed — как раз на $goal сна.';
  }

  @override
  String onboardingBedMoves(String bed, String goal) {
    return 'Отбой сдвигается на $bed, чтобы сна по-прежнему было $goal.';
  }

  @override
  String onboardingNeverAfter(String wake) {
    return 'Никогда позже $wake.';
  }

  @override
  String get onboardingSetAlarm => 'Поставить будильник';

  @override
  String get onboardingWakeSheetMessage =>
      'Умное пробуждение может зазвонить раньше, но не позже.';

  @override
  String onboardingWakeOutOfRange(String earliest, String latest) {
    return 'Подъём должен быть между $earliest и $latest.';
  }

  @override
  String onboardingBedOutOfRange(String earliest, String latest) {
    return 'Отбой должен быть между $earliest и $latest.';
  }

  @override
  String get onboardingFirstMixTitle => 'Вот что сейчас играло.';

  @override
  String get onboardingFirstMixBody =>
      'Сделай его своим: перетащи звук внутрь или наружу, коснись, чтобы настроить громкость. Ты слышишь изменения сразу, и это сохранится как твой первый микс.';

  @override
  String get onboardingNudgeOff => 'Напоминание выключено';

  @override
  String get onboardingNudgeTitle => 'Напоминание перед сном';

  @override
  String onboardingNudgeNoteTitle(String time) {
    return 'Тихое напоминание в $time';
  }

  @override
  String onboardingNudgeLeadHalfHour(String bed) {
    return 'За полчаса до отбоя в $bed.';
  }

  @override
  String onboardingNudgeLeadHour(String bed) {
    return 'За час до отбоя в $bed.';
  }

  @override
  String onboardingNudgeLeadMinutes(int minutes, String bed) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'За $minutes минуты до отбоя в $bed.',
      many: 'За $minutes минут до отбоя в $bed.',
      few: 'За $minutes минуты до отбоя в $bed.',
      one: 'За $minutes минуту до отбоя в $bed.',
    );
    return '$_temp0';
  }

  @override
  String get onboardingNudgeOnlyTitle => 'Только это';

  @override
  String get onboardingNudgeOnlyBody =>
      'Никаких новостей и предложений. Только напоминание, которое ты задаёшь.';

  @override
  String get onboardingNudgeChangeTitle => 'Всё в твоих руках';

  @override
  String get onboardingNudgeChangeBody =>
      'Переноси или выключай его в любой момент в Настройках.';

  @override
  String get onboardingNudgeAllow => 'Разрешить уведомления';

  @override
  String get onboardingNudgeDeclined =>
      'Пока без напоминаний. Включи в любой момент в Настройки › Уведомления.';

  @override
  String get onboardingNudgeOffTitle => 'Уведомления выключены';

  @override
  String onboardingNudgeOffBody(String system, String time) {
    return 'Они выключены на шаге будильника. Включи их в настройках $system, и напоминание придёт в $time.';
  }

  @override
  String get onboardingNudgeTurnOn => 'Включить';

  @override
  String get onboardingLocationRealTitle => 'Настоящее небо';

  @override
  String get onboardingLocationRealBody =>
      'Сцена «Сегодня» гаснет с твоим закатом и просыпается с твоим восходом.';

  @override
  String get onboardingLocationMorningTitle => 'Утренний свет';

  @override
  String get onboardingLocationMorningBody =>
      'Каждое утро ты узнаешь, когда взошло солнце, чтобы пораньше поймать дневной свет.';

  @override
  String get onboardingLocationSeasonsTitle => 'Твои времена года';

  @override
  String get onboardingLocationSeasonsBody =>
      '«Анализ» показывает длину твоих дней рядом со сном.';

  @override
  String get onboardingLocationFromZone => 'По твоему часовому поясу';

  @override
  String get onboardingLocationTitle => 'Твоё собственное небо';

  @override
  String get onboardingLocationAllow => 'Разрешить геолокацию';

  @override
  String onboardingLocationPrivacy(String system) {
    return 'Только примерное место, и оно остаётся на этом телефоне. Дальше спросит $system.';
  }

  @override
  String get onboardingLocationRefused =>
      'Так тоже можно. Позже в Настройки › Восход и закат можно включить геолокацию.';

  @override
  String onboardingLocationRefusedCity(String city) {
    return 'Так тоже можно. Восход и закат будут определяться по твоему часовому поясу, $city. Позже в Настройки › Восход и закат можно включить геолокацию.';
  }

  @override
  String onboardingLocationSkyLabel(String month, String dayLength) {
    return '$month · $dayLength';
  }

  @override
  String get onboardingBuildingTitle => 'Составляем твой план';

  @override
  String get onboardingBuildingBody => 'По твоим ответам, шаг за шагом.';

  @override
  String get onboardingSeeMyPlan => 'Мой план';

  @override
  String onboardingPlanTargets(String wake, String goal) {
    return 'Подъём $wake, $goal сна';
  }

  @override
  String onboardingPlanTargetsResult(String bed, String lightsOut) {
    return 'отбой в $bed, свет выключить к $lightsOut';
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
    return '$first, $second, $third и ещё $_temp0';
  }

  @override
  String onboardingPlanConcernsResult(int count, String countWord) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'твой отчёт следит за всеми $countWord',
      many: 'твой отчёт следит за всеми $countWord',
      few: 'твой отчёт следит за всеми $countWord',
      one: 'твой отчёт следит за этим',
      two: 'твой отчёт следит за обоими',
    );
    return '$_temp0';
  }

  @override
  String onboardingPlanCountWord(String count) {
    String _temp0 = intl.Intl.selectLogic(count, {
      '3': 'тремя',
      '4': 'четырьмя',
      '5': 'пятью',
      '6': 'шестью',
      '7': 'семью',
      '8': 'восемью',
      '9': 'девятью',
      '10': 'десятью',
      'other': '$count',
    });
    return '$_temp0';
  }

  @override
  String onboardingPlanRoomResult(int level) {
    return 'Puff отмечает звуки громче $level дБ';
  }

  @override
  String onboardingPlanWatch(int count, String source) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$source, $count ночи',
      many: '$source, $count ночей',
      few: '$source, $count ночи',
      one: '$source, $count ночь',
    );
    return '$_temp0';
  }

  @override
  String onboardingPlanWatchAverage(String asleep) {
    return '$asleep в среднем';
  }

  @override
  String onboardingPlanWatchAverageGain(String asleep, String gain) {
    return '$asleep в среднем · ещё $gain до цели';
  }

  @override
  String onboardingPlanSunrise(String time) {
    return 'Восход в $time у тебя';
  }

  @override
  String onboardingPlanSmartWindow(String from, String wake) {
    return 'умное окно $from – $wake';
  }

  @override
  String onboardingPlanWakeAt(String wake) {
    return 'подъём в $wake';
  }

  @override
  String get onboardingConcernFallingAsleep => 'засыпание';

  @override
  String get onboardingConcernWakingAtNight => 'ночные пробуждения';

  @override
  String get onboardingConcernWakingTired => 'утренняя усталость';

  @override
  String get onboardingConcernSnoring => 'храп';

  @override
  String get onboardingConcernUnderstandingSleep => 'понимание своего сна';

  @override
  String get onboardingConcernStress => 'стресс';

  @override
  String get onboardingConcernLateScreens => 'экраны допоздна';

  @override
  String get onboardingConcernIrregularSchedule => 'нерегулярный график';

  @override
  String get onboardingConcernRacingThoughts => 'навязчивые мысли';

  @override
  String get onboardingConcernTemperature => 'температура в комнате';

  @override
  String get onboardingConcernPartner => 'партнёр';

  @override
  String get onboardingConcernChildren => 'дети';

  @override
  String get onboardingConcernPet => 'питомец';

  @override
  String get onboardingConcernNoise => 'шум';

  @override
  String get onboardingConcernBathroomBreaks => 'походы в туалет';

  @override
  String get onboardingConcernCaffeine => 'поздний кофеин';

  @override
  String get onboardingConcernAlcohol => 'алкоголь';

  @override
  String get onboardingSummaryChapter => 'ГЛАВА 3 · ТВОЙ ПЛАН';

  @override
  String get onboardingSummaryTitle => 'Твой план';

  @override
  String onboardingSummaryReminder(String time) {
    return 'Напоминание о сне в $time';
  }

  @override
  String get onboardingStagesApple => 'Фазы с твоих Apple Watch';

  @override
  String get onboardingStagesWatch => 'Фазы с твоих часов';

  @override
  String get onboardingSoundsPhone => 'Звуки с телефона';

  @override
  String get onboardingMovementPhone => 'Движения с телефона на матрасе';

  @override
  String get onboardingJournalNights => 'Ночи, которые ты добавляешь в Журнал';

  @override
  String get onboardingJournalMicOff =>
      'Микрофон выключен, поэтому телефон не измеряет';

  @override
  String get onboardingEveryNight => 'Каждую ночь';

  @override
  String onboardingGoalPerNight(String goal) {
    return '$goal за ночь';
  }

  @override
  String onboardingSmartFrom(String time) {
    return 'Умное окно с $time';
  }

  @override
  String get onboardingSignInFailed => 'Не удалось войти.';

  @override
  String get onboardingSignInTitle => 'Сохрани свои ночи';

  @override
  String get onboardingSignInBody =>
      'Твои ночи и подписка остаются с аккаунтом — на этом телефоне и на следующем.';

  @override
  String get onboardingSignInApple => 'Войти через Apple';

  @override
  String get onboardingSignInGoogle => 'Продолжить с Google';

  @override
  String get onboardingSignInEmail => 'Продолжить с email';

  @override
  String get onboardingSoundsGathering => 'Собираем звуки ночи';

  @override
  String get onboardingSoundsOfflineTitle => 'Для звуков нужен интернет';

  @override
  String get onboardingSoundsFailedTitle => 'Не удалось загрузить звуки';

  @override
  String get onboardingSoundsOfflineBody =>
      'GoodNight загружает звуки ночи один раз. Потом они играют офлайн.';

  @override
  String get onboardingSoundsFailedBody =>
      'GoodNight сам попробует ещё раз через мгновение.';

  @override
  String onboardingTrialTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Первые $count ночи бесплатно',
      many: 'Первые $count ночей бесплатно',
      few: 'Первые $count ночи бесплатно',
      one: 'Первые $count ночь бесплатно',
    );
    return '$_temp0';
  }

  @override
  String get onboardingTrialTonight => 'Сегодня ночью';

  @override
  String onboardingTrialNight(int night) {
    return 'Ночь $night';
  }

  @override
  String get onboardingTrialOpensTitle => 'Сегодня ночью: всё открыто';

  @override
  String get onboardingTrialOpensLine => 'Сегодня ты ничего не платишь.';

  @override
  String onboardingTrialReminderTitle(int night) {
    return 'Ночь $night: мы напомним';
  }

  @override
  String get onboardingTrialReminderLine => 'Сообщение за два дня до конца.';

  @override
  String get onboardingTrialCheckDate => 'Проверь дату в Настройках.';

  @override
  String onboardingTrialPlanTitle(int night) {
    return 'После ночи $night: начинается подписка';
  }

  @override
  String get onboardingTrialPlanLine =>
      'Отмени в любой момент до этого, и ничего не спишется.';

  @override
  String onboardingTrialTryFor(String price) {
    return 'Попробовать за $price';
  }

  @override
  String onboardingTrialNightsLabel(int count, int reminder) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count бесплатной ночи с сегодняшней, с напоминанием в ночь $reminder.',
      many:
          '$count бесплатных ночей с сегодняшней, с напоминанием в ночь $reminder.',
      few:
          '$count бесплатные ночи с сегодняшней, с напоминанием в ночь $reminder.',
      one:
          '$count бесплатная ночь с сегодняшней, с напоминанием в ночь $reminder.',
    );
    return '$_temp0';
  }

  @override
  String onboardingTrialNightsLabelNoReminder(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count бесплатной ночи с сегодняшней.',
      many: '$count бесплатных ночей с сегодняшней.',
      few: '$count бесплатные ночи с сегодняшней.',
      one: '$count бесплатная ночь с сегодняшней.',
    );
    return '$_temp0';
  }

  @override
  String get reminderChannelName => 'Напоминание о сне';

  @override
  String get reminderChannelDescription =>
      'Напоминание перед запланированным отбоем.';

  @override
  String get reminderNotificationTitle => 'Пора успокоиться';

  @override
  String reminderNotificationBody(String time, String goal) {
    return 'Ляжешь в $time — и достигнешь цели $goal.';
  }

  @override
  String get reminderUnreadable =>
      'Не удалось прочитать напоминание о сне. Показано стандартное.';

  @override
  String get reminderNotSaved => 'Не удалось сохранить напоминание о сне.';

  @override
  String get reminderSection => 'Уведомления';

  @override
  String get reminderTitle => 'Напоминание о сне';

  @override
  String get reminderOff => 'Выкл.';

  @override
  String get reminderNotificationsOff =>
      'Уведомления выключены: напоминание не появится.';

  @override
  String reminderSheetMessage(String time) {
    return 'Перед сном в $time, по твоему времени подъёма и цели сна.';
  }

  @override
  String reminderAt(String time) {
    return 'В $time';
  }

  @override
  String get reminderRemindMe => 'Напомнить';

  @override
  String reminderLeadBefore(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'За $minutes мин',
      many: 'За $minutes мин',
      few: 'За $minutes мин',
      one: 'За $minutes мин',
    );
    return '$_temp0';
  }

  @override
  String get reminderRefusedTitle => 'Уведомления выключены';

  @override
  String reminderRefusedMessage(String system) {
    return 'Напоминание включено, но $system не покажет его, пока не разрешишь уведомления.';
  }

  @override
  String get reminderTurnOn => 'Включить';

  @override
  String get reminderNotNow => 'Не сейчас';

  @override
  String get reviewTitle => 'Нравится GoodNight?';

  @override
  String get reviewMessage => 'Твой ответ поможет нам стать лучше.';

  @override
  String get reviewYes => 'Да!';

  @override
  String get reviewNo => 'Не очень';

  @override
  String get reviewClose => 'Закрыть';

  @override
  String get reviewThanksTitle => 'Спасибо за ответ';

  @override
  String get reviewThanksMessage =>
      'Расскажи, что улучшить, и мы этим займёмся.';

  @override
  String get reviewWriteToUs => 'Написать нам';

  @override
  String get soundsSettingsUnreadable =>
      'Не удалось прочитать «Сохранять записи». Показано стандартное.';

  @override
  String get soundsSettingsNotSaved =>
      'Не удалось сохранить «Сохранять записи».';

  @override
  String get soundsSettingsSection => 'Звуки ночи';

  @override
  String get soundsSaveClips => 'Сохранять записи';

  @override
  String get soundsSaveClipsSubtitle =>
      'В любом случае звуки отмечаются, а записи отправляются для обучения GoodNight';

  @override
  String get soundsQuestionsTitle => 'Помоги Puff учиться';

  @override
  String soundsQuestionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count звука, в которых мы не уверены.',
      many: '$count звуков, в которых мы не уверены.',
      few: '$count звука, в которых мы не уверены.',
      one: 'Один звук, в котором мы не уверены.',
    );
    return '$_temp0';
  }

  @override
  String get soundsStopClip => 'Остановить запись';

  @override
  String get soundsPlayClip => 'Воспроизвести запись';

  @override
  String get soundsQuestionsThanks => 'Спасибо! Это помогает Puff учиться.';

  @override
  String get soundsYes => 'Да';

  @override
  String get soundsNo => 'Нет';

  @override
  String get soundsWhatWasIt => 'Что это было?';

  @override
  String get soundsSomethingElse => 'Что-то другое';

  @override
  String get soundsAskSnoring => 'Это был храп?';

  @override
  String get soundsAskCough => 'Это был кашель?';

  @override
  String get soundsAskSpeech => 'Это был разговор?';

  @override
  String get soundsAskNoise => 'Это был громкий звук?';

  @override
  String get soundsKindSnoring => 'Храп';

  @override
  String get soundsKindCough => 'Кашель';

  @override
  String get soundsKindSpeech => 'Разговор';

  @override
  String get soundsKindNoise => 'Громкий звук';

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
    return '$kind · $amount · тип неизвестен';
  }

  @override
  String get soundsChipAll => 'Все';

  @override
  String get soundsChipNoise => 'Шум';

  @override
  String get soundsNoClipsSnoring => 'Записей храпа не осталось.';

  @override
  String get soundsNoClipsCough => 'Записей кашля не осталось.';

  @override
  String get soundsNoClipsSpeech => 'Записей разговоров не осталось.';

  @override
  String get soundsNoClipsNoise => 'Записей громких звуков не осталось.';

  @override
  String get soundsNoneSnoring => 'Храпа не слышно.';

  @override
  String get soundsNoneCough => 'Кашля не слышно.';

  @override
  String get soundsNoneSpeech => 'Разговоров не слышно.';

  @override
  String get soundsNoneNoise => 'Громких звуков не слышно.';

  @override
  String soundsSpan(String from, String to) {
    return '$from–$to';
  }

  @override
  String get soundsPageTitle => 'Звуки ночи';

  @override
  String get soundsDeleteFailed =>
      'Не удалось удалить запись. Попробуй ещё раз.';

  @override
  String get soundsNightGoneTitle => 'Этой ночи больше нет';

  @override
  String get soundsNightGoneMessage => 'Возможно, она удалена.';

  @override
  String get soundsBack => 'Назад';

  @override
  String get soundsNightFailedTitle => 'Не удалось открыть ночь';

  @override
  String get soundsNightFailedMessage => 'Вернись и попробуй ещё раз.';

  @override
  String soundsHeaderClips(String night, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$night · $count записи',
      many: '$night · $count записей',
      few: '$night · $count записи',
      one: '$night · $count запись',
    );
    return '$_temp0';
  }

  @override
  String soundsHeaderSounds(String night, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$night · $count звука',
      many: '$night · $count звуков',
      few: '$night · $count звука',
      one: '$night · $count звук',
    );
    return '$_temp0';
  }

  @override
  String get soundsClipsOff =>
      'Параметр «Сохранять записи» выключен, поэтому эти звуки нельзя прослушать.';

  @override
  String get soundsSettingsLink => 'Настройки';

  @override
  String soundsMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ещё $count звука.',
      many: 'Ещё $count звуков.',
      few: 'Ещё $count звука.',
      one: 'Ещё $count звук.',
    );
    return '$_temp0';
  }

  @override
  String get soundsPlay => 'Воспроизвести';

  @override
  String get soundsDelete => 'Удалить';

  @override
  String soundsDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count звука удалено',
      many: '$count звуков удалено',
      few: '$count звука удалено',
      one: '$count звук удалён',
    );
    return '$_temp0';
  }

  @override
  String get soundsUndo => 'Отменить';

  @override
  String soundsClipPlace(String time, int index, int total) {
    return '$time · $index из $total';
  }

  @override
  String get soundsClipNotPlayed => 'Не удалось воспроизвести запись.';

  @override
  String soundsDeleteSounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Удалить $count звука',
      many: 'Удалить $count звуков',
      few: 'Удалить $count звука',
      one: 'Удалить $count звук',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardTitle => 'Звуки';

  @override
  String soundsCardShaded(String spans) {
    return 'Затенено: играли твои звуки, $spans.';
  }

  @override
  String soundsCardPlayedSpan(String from, String to) {
    return '$from – $to';
  }

  @override
  String get soundsCardAllNight =>
      'Твои звуки играли всю ночь, поэтому звуки ночи не прослушивались.';

  @override
  String get soundsCardListen => 'Послушать ночь';

  @override
  String get soundsCardSee => 'Звуки ночи';

  @override
  String soundsCardClips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count записи',
      many: '$count записей',
      few: '$count записи',
      one: '$count запись',
    );
    return '$_temp0';
  }

  @override
  String soundsCardSounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count звука',
      many: '$count звуков',
      few: '$count звука',
      one: '$count звук',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardNone => 'Нет';

  @override
  String get soundsCardWearable =>
      'Чтобы слышать храп и разговоры, начни ночь на вкладке «Сегодня», положив телефон на кровать.';

  @override
  String get soundsCardQuiet =>
      'Тихая ночь. Ни храпа, ни кашля, ни разговоров.';

  @override
  String get soundsCardSnoring => 'Храп';

  @override
  String soundsCardCoughs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Покашливания',
      many: 'Покашливаний',
      few: 'Покашливания',
      one: 'Покашливание',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardTalking => 'Разговор';

  @override
  String soundsCardNoises(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Громкого звука',
      many: 'Громких звуков',
      few: 'Громких звука',
      one: 'Громкий звук',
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
  String get soundsActivityPlay => 'Воспроизвести';

  @override
  String get soundsActivityStop => 'Стоп';

  @override
  String get soundscapeMixSaved => 'Микс сохранён.';

  @override
  String get soundscapeMixNotSaved => 'Не удалось сохранить микс.';

  @override
  String get soundscapeTryAgain => 'Ещё раз';

  @override
  String get soundscapeNotPlayed => 'Не удалось воспроизвести звуки.';

  @override
  String soundscapeNotDownloadedNamed(String name) {
    return 'Не удалось загрузить «$name».';
  }

  @override
  String get soundscapeNotDownloaded => 'Не удалось загрузить звуки.';

  @override
  String get soundscapeGettingSounds => 'Загружаем звуки';

  @override
  String get soundscapeStopSounds => 'Остановить звуки';

  @override
  String get soundscapePlaySounds => 'Включить звуки';

  @override
  String get soundscapeSaveMix => 'Сохранить микс';

  @override
  String get soundscapeAllNight => 'Всю ночь';

  @override
  String get soundscapeTimerTitle => 'Выключить звуки через';

  @override
  String get soundscapeAllSoundsTitle => 'Все звуки';

  @override
  String get soundscapeAllSoundsMessage =>
      'Коснись звука, чтобы добавить его в микс.';

  @override
  String get soundscapeMixFullLead => 'Микс заполнен.';

  @override
  String soundscapeMixFullMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'В нём $count звука: убери один из кольца, чтобы добавить другой.',
      many: 'В нём $count звуков: убери один из кольца, чтобы добавить другой.',
      few: 'В нём $count звука: убери один из кольца, чтобы добавить другой.',
      one: 'В нём $count звук: убери один из кольца, чтобы добавить другой.',
    );
    return '$_temp0';
  }

  @override
  String soundscapeMinutesLeft(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Осталось $minutes мин',
      many: 'Осталось $minutes мин',
      few: 'Осталось $minutes мин',
      one: 'Осталась $minutes мин',
    );
    return '$_temp0';
  }

  @override
  String soundscapeControlLine(String title, String left) {
    return '$title · $left';
  }

  @override
  String soundscapeGetting(String title) {
    return 'Загружаем «$title»';
  }

  @override
  String soundscapePause(String title) {
    return 'Пауза: $title';
  }

  @override
  String soundscapePlay(String title) {
    return 'Воспроизвести: $title';
  }

  @override
  String get soundscapeCardTitle => 'Звуки';

  @override
  String soundscapeCardOn(String title, String timer) {
    return 'Звуки: $title, $timer';
  }

  @override
  String soundscapeCardOffLabel(String title) {
    return 'Звуки: $title, выключены';
  }

  @override
  String get soundscapeCardOff => 'Выкл.';

  @override
  String get soundscapeCardAllNight =>
      'Твои звуки будут играть всю ночь, поэтому звуки этой ночи не будут прослушиваться.';

  @override
  String get soundscapePageFailedTitle => 'Не удалось открыть звуки';

  @override
  String get soundscapePageFailedMessage =>
      'Закрой приложение и открой его снова.';

  @override
  String get soundscapePageLabel => 'ЗВУКИ';

  @override
  String get soundscapePlaybackChannel => 'Звуки';

  @override
  String get soundscapePlaybackTitle => 'Играют твои звуки';

  @override
  String get soundscapeSaveMixTitle => 'Сохранить микс';

  @override
  String get soundscapeSaveMixMessage => 'Дай своему миксу название.';

  @override
  String get soundscapeRenameMixTitle => 'Переименовать микс';

  @override
  String get soundscapeRenameMixMessage => 'Дай этому миксу новое название.';

  @override
  String get soundscapeMixNameLabel => 'Название';

  @override
  String get soundscapeMixNameSave => 'Сохранить';

  @override
  String get soundscapeMixRename => 'Переименовать';

  @override
  String get soundscapeMixDelete => 'Удалить';

  @override
  String get soundscapeMixDeleted => 'Микс удалён.';

  @override
  String get soundscapeUndo => 'Отменить';

  @override
  String get soundscapeMixNotDeleted => 'Не удалось удалить микс.';

  @override
  String soundscapeMixesFull(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'У тебя $count сохранённого микса. Удали один, чтобы сохранить другой.',
      many:
          'У тебя $count сохранённых миксов. Удали один, чтобы сохранить другой.',
      few:
          'У тебя $count сохранённых микса. Удали один, чтобы сохранить другой.',
      one: 'У тебя $count сохранённый микс. Удали его, чтобы сохранить другой.',
    );
    return '$_temp0';
  }

  @override
  String get soundscapeMixOptionsHint => 'Переименовать или удалить';

  @override
  String get subscriptionPlanMonthly => 'Месячный';

  @override
  String get subscriptionPlanYearly => 'Годовой';

  @override
  String get subscriptionPlanLifetime => 'Навсегда';

  @override
  String subscriptionPerMonth(String price) {
    return '$price/мес.';
  }

  @override
  String subscriptionPerYear(String price) {
    return '$price/год';
  }

  @override
  String get subscriptionTitle => 'Получи GoodNight';

  @override
  String get subscriptionTitleTrial => 'Попробуй GoodNight бесплатно';

  @override
  String get subscriptionSubscribe => 'Подписаться';

  @override
  String subscriptionTryFor(String price) {
    return 'Попробовать за $price';
  }

  @override
  String subscriptionTermsMonthly(String price) {
    return '$price. Продлевается каждый месяц до отмены.';
  }

  @override
  String subscriptionTermsYearly(String price) {
    return '$price. Продлевается каждый год до отмены.';
  }

  @override
  String subscriptionTermsTrialMonthly(String trial, String price) {
    return '$trial бесплатно, потом $price. Продлевается каждый месяц до отмены.';
  }

  @override
  String subscriptionTermsTrialYearly(String trial, String price) {
    return '$trial бесплатно, потом $price. Продлевается каждый год до отмены.';
  }

  @override
  String subscriptionDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дня',
      many: '$count дней',
      few: '$count дня',
      one: '$count день',
    );
    return '$_temp0';
  }

  @override
  String subscriptionWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count недели',
      many: '$count недель',
      few: '$count недели',
      one: '$count неделя',
    );
    return '$_temp0';
  }

  @override
  String subscriptionMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count месяца',
      many: '$count месяцев',
      few: '$count месяца',
      one: '$count месяц',
    );
    return '$_temp0';
  }

  @override
  String subscriptionYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count года',
      many: '$count лет',
      few: '$count года',
      one: '$count год',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTrialChip(String trial) {
    return '$trial бесплатно';
  }

  @override
  String get subscriptionNoTrial => 'без пробного периода';

  @override
  String get subscriptionToday => 'Сегодня';

  @override
  String get subscriptionTodayFree => 'Полный доступ, бесплатно';

  @override
  String subscriptionDay(int day) {
    return 'День $day';
  }

  @override
  String get subscriptionReminderLine => 'Напомним за два дня до конца';

  @override
  String get subscriptionCheckDate => 'Проверь дату в Настройках';

  @override
  String subscriptionChargeLine(String price) {
    return '$price, если не отменишь';
  }

  @override
  String subscriptionTodayPaid(String price) {
    return '$price, полный доступ';
  }

  @override
  String get subscriptionEveryMonth => 'Каждый месяц';

  @override
  String get subscriptionEveryYear => 'Каждый год';

  @override
  String subscriptionRenewsLine(String price) {
    return '$price продлевается, пока не отменишь';
  }

  @override
  String subscriptionNothingBefore(int day) {
    return 'Отмена в любой момент. До дня $day ничего не списывается.';
  }

  @override
  String get subscriptionCancelInSettings =>
      'Отменить можно в любой момент в Настройках.';

  @override
  String subscriptionFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count бесплатного дня',
      many: '$count бесплатных дней',
      few: '$count бесплатных дня',
      one: '$count бесплатный день',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count бесплатной недели',
      many: '$count бесплатных недель',
      few: '$count бесплатные недели',
      one: '$count бесплатную неделю',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count бесплатного месяца',
      many: '$count бесплатных месяцев',
      few: '$count бесплатных месяца',
      one: '$count бесплатный месяц',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count бесплатного года',
      many: '$count бесплатных лет',
      few: '$count бесплатных года',
      one: '$count бесплатный год',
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
    return 'Тариф «$trialPlan» включает $trial. «$plan» начинается сегодня: $price.';
  }

  @override
  String subscriptionWinBackElsewhere(
    String trialPlan,
    String length,
    String plan,
    String price,
  ) {
    return 'С тарифом «$trialPlan» — $length бесплатно. «$plan» начинается сегодня: $price.';
  }

  @override
  String get subscriptionShieldTitle => 'Без списаний';

  @override
  String subscriptionShieldLine(int day) {
    return 'до дня $day';
  }

  @override
  String get subscriptionShieldCancelTitle => 'Отмена';

  @override
  String get subscriptionShieldCancelLine => 'в любой момент';

  @override
  String subscriptionShieldRemind(int day, String price, int reminder) {
    return 'Бесплатно до дня $day, потом $price, если не отменишь. Напомним в день $reminder.';
  }

  @override
  String subscriptionShieldCheckDate(int day, String price) {
    return 'Бесплатно до дня $day, потом $price, если не отменишь. Проверь дату в Настройках.';
  }

  @override
  String subscriptionShieldFree(int day, String price) {
    return 'Бесплатно до дня $day, потом $price, если не отменишь.';
  }

  @override
  String subscriptionShieldMonthly(String price) {
    return '$price сегодня, потом каждый месяц, пока не отменишь.';
  }

  @override
  String subscriptionShieldYearly(String price) {
    return '$price сегодня, потом каждый год, пока не отменишь.';
  }

  @override
  String get subscriptionNothingToRestore => 'Нет подписки для восстановления.';

  @override
  String get subscriptionNotEntitled =>
      'Покупка прошла, но ещё не активна. Попробуй «Восстановить».';

  @override
  String get subscriptionPending =>
      'Ожидает одобрения. GoodNight откроется, как только покупку одобрят.';

  @override
  String get subscriptionOffline =>
      'Нет подключения. Подключись и попробуй ещё раз.';

  @override
  String get subscriptionStoreUnavailable =>
      'Покупки недоступны на этом устройстве.';

  @override
  String get subscriptionPlanUnavailable => 'Этот тариф сейчас недоступен.';

  @override
  String get subscriptionAlreadyOwned =>
      'У тебя уже есть этот тариф. Попробуй «Восстановить».';

  @override
  String get subscriptionFailed => 'Что-то пошло не так. Попробуй ещё раз.';

  @override
  String get subscriptionFinishFailed =>
      'Не удалось завершить. Попробуй ещё раз.';

  @override
  String get subscriptionTryAgain => 'Ещё раз';

  @override
  String get subscriptionLastStep => 'Последний шаг';

  @override
  String get subscriptionLoadFailedTitle => 'Не удалось загрузить тарифы';

  @override
  String get subscriptionLoadFailedMessage =>
      'Проверь подключение и попробуй ещё раз.';

  @override
  String get subscriptionRestore => 'Восстановить';

  @override
  String get subscriptionRestoring => 'Восстанавливаем…';

  @override
  String get subscriptionTerms => 'Условия';

  @override
  String get subscriptionPrivacy => 'Конфиденциальность';

  @override
  String get subscriptionReminderChannel => 'Напоминание о бесплатном периоде';

  @override
  String get subscriptionReminderChannelInfo =>
      'Напоминание за два дня до конца бесплатного периода.';

  @override
  String get subscriptionReminderTitle =>
      'Бесплатный период заканчивается через два дня';

  @override
  String get subscriptionReminderBody =>
      'Если отменишь сегодня, ничего не спишется.';

  @override
  String subscriptionRowTitle(String plan) {
    return 'GoodNight $plan';
  }

  @override
  String subscriptionEnds(String date) {
    return 'Заканчивается $date';
  }

  @override
  String subscriptionFreeUntil(String date) {
    return 'Бесплатно до $date';
  }

  @override
  String subscriptionFreeUntilThen(String date, String price) {
    return 'Бесплатно до $date, потом $price';
  }

  @override
  String subscriptionRenews(String date) {
    return 'Продление $date';
  }

  @override
  String subscriptionRenewsAt(String date, String price) {
    return 'Продление $date за $price';
  }

  @override
  String get subscriptionBillingIssue =>
      'Магазину не удалось списать последний платёж. Обнови способ оплаты в «Управлять подпиской».';

  @override
  String get subscriptionManageFailed =>
      'Не удалось открыть подписки в магазине.';

  @override
  String get subscriptionSection => 'Подписка';

  @override
  String get subscriptionManage => 'Управлять подпиской';

  @override
  String get subscriptionDeleteTitle => 'У тебя активная подписка';

  @override
  String get subscriptionDeleteMessage =>
      'Удаление аккаунта её не отменяет. Магазин будет списывать оплату, пока ты не отменишь её там.';

  @override
  String get subscriptionDeleteContinue => 'Всё равно удалить';

  @override
  String subscriptionStartFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Получить $count бесплатного дня',
      many: 'Получить $count бесплатных дней',
      few: 'Получить $count бесплатных дня',
      one: 'Получить $count бесплатный день',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Получить $count бесплатной недели',
      many: 'Получить $count бесплатных недель',
      few: 'Получить $count бесплатные недели',
      one: 'Получить $count бесплатную неделю',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Получить $count бесплатного месяца',
      many: 'Получить $count бесплатных месяцев',
      few: 'Получить $count бесплатных месяца',
      one: 'Получить $count бесплатный месяц',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Получить $count бесплатного года',
      many: 'Получить $count бесплатных лет',
      few: 'Получить $count бесплатных года',
      one: 'Получить $count бесплатный год',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Полный доступ, бесплатно $count дня',
      many: 'Полный доступ, бесплатно $count дней',
      few: 'Полный доступ, бесплатно $count дня',
      one: 'Полный доступ, бесплатно $count день',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Полный доступ, бесплатно $count недели',
      many: 'Полный доступ, бесплатно $count недель',
      few: 'Полный доступ, бесплатно $count недели',
      one: 'Полный доступ, бесплатно $count неделю',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Полный доступ, бесплатно $count месяца',
      many: 'Полный доступ, бесплатно $count месяцев',
      few: 'Полный доступ, бесплатно $count месяца',
      one: 'Полный доступ, бесплатно $count месяц',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Полный доступ, бесплатно $count года',
      many: 'Полный доступ, бесплатно $count лет',
      few: 'Полный доступ, бесплатно $count года',
      one: 'Полный доступ, бесплатно $count год',
    );
    return '$_temp0';
  }

  @override
  String subscriptionWinBackChip(String length) {
    return 'С возвращением · $length бесплатно';
  }

  @override
  String subscriptionNothingBeforeDate(String date) {
    return 'Отмена в любой момент. До $date ничего не списывается.';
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
    return 'Бесплатно до $date, потом $price, если не отменишь. $reminder пришлём напоминание.';
  }

  @override
  String subscriptionShieldCheckSettingsDate(String date, String price) {
    return 'Бесплатно до $date, потом $price, если не отменишь. Проверь дату в Настройках.';
  }

  @override
  String subscriptionShieldFreeDate(String date, String price) {
    return 'Бесплатно до $date, потом $price, если не отменишь.';
  }

  @override
  String sunUpSince(String time) {
    return 'Солнце взошло в $time.';
  }

  @override
  String sunUpSinceAbout(String time) {
    return 'Солнце взошло примерно в $time.';
  }

  @override
  String sunSunriseAt(String time) {
    return 'Восход в $time.';
  }

  @override
  String sunSunriseAtAbout(String time) {
    return 'Восход примерно в $time.';
  }

  @override
  String get sunDaylightNow =>
      'Десять минут дневного света сейчас помогут тебе уснуть ночью.';

  @override
  String get sunDaylightSoon =>
      'Десять минут дневного света вскоре после него помогут тебе уснуть ночью.';

  @override
  String get sunSection => 'Солнце и небо';

  @override
  String get sunEstimated => 'Время солнца примерное.';

  @override
  String get sunAllowLocationMessage =>
      'Разреши геолокацию, чтобы видеть свой восход и закат.';

  @override
  String get sunAllowLocation => 'Разрешить геолокацию';

  @override
  String get sunTimes => 'Восход и закат';

  @override
  String get sunNotKnownYet => 'Пока неизвестно';

  @override
  String get sunUpAllDay => 'Солнце весь день';

  @override
  String get sunDownAllDay => 'Без солнца весь день';

  @override
  String sunAllDayFromTimeZone(String times) {
    return '$times, по твоему часовому поясу';
  }

  @override
  String sunTimesFromTimeZone(String sunrise, String sunset) {
    return 'Около $sunrise и $sunset, по твоему часовому поясу';
  }

  @override
  String get sunFromLocation => 'По твоей геолокации';

  @override
  String sunTimesValue(String sunrise, String sunset) {
    return '$sunrise · $sunset';
  }

  @override
  String get tonightGoodMorning => 'Доброе утро';

  @override
  String get tonightGoodAfternoon => 'Добрый день';

  @override
  String get tonightGoodEvening => 'Добрый вечер';

  @override
  String get tonightCheckIn => 'Как спалось?';

  @override
  String get tonightSeeNight => 'Моя ночь';

  @override
  String get tonightStartSleep => 'Начать сон';

  @override
  String tonightSourceAppleWatch(String source) {
    return 'Apple Watch · через $source';
  }

  @override
  String tonightSourceWatch(String source) {
    return 'Твои часы · через $source';
  }

  @override
  String get tonightTitle => 'Сегодня';

  @override
  String tonightLastNightScore(int score) {
    return 'Прошлая ночь $score';
  }

  @override
  String get tonightAllowMicrophone => 'Разреши микрофон';

  @override
  String tonightNoPhoneWatch(String link) {
    return 'Твои ночи приходят с часов. $link, чтобы измерять и телефоном.';
  }

  @override
  String tonightNoPhoneJournal(String link) {
    return 'Твои ночи приходят из Журнала. $link, чтобы измерять телефоном.';
  }

  @override
  String get tonightLastNight => 'Прошлая ночь';

  @override
  String tonightTimeRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get tonightAsleep => 'сна';

  @override
  String get tonightInBed => 'в постели';

  @override
  String get tonightToFallAsleep => 'на засыпание';

  @override
  String get tonightEstimated => 'Оценка с телефона';

  @override
  String get tonightTargetsSaveFailed => 'Не удалось сохранить твои цели сна.';

  @override
  String get tonightBedSheetTitle => 'Отбой';

  @override
  String tonightBedOutOfRange(String earliest, String latest) {
    return 'Отбой должен быть между $earliest и $latest.';
  }

  @override
  String get tonightSave => 'Сохранить';

  @override
  String get trackedNightWakeUpBy => 'Подъём к';

  @override
  String trackedNightWakeUpByTime(String time) {
    return 'Подъём к $time';
  }

  @override
  String get trackedNightAlarmOff => 'Выкл.';

  @override
  String get trackedNightAlarmTonight => 'Будильник на эту ночь';

  @override
  String get trackedNightWindowOff => 'Выкл.';

  @override
  String trackedNightAlarmTooLate(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Может зазвонить не позже чем через $hours часа после старта.',
      many: 'Может зазвонить не позже чем через $hours часов после старта.',
      few: 'Может зазвонить не позже чем через $hours часа после старта.',
      one: 'Может зазвонить не позже чем через $hours час после старта.',
    );
    return '$_temp0';
  }

  @override
  String trackedNightSmartWindow(String from, String wake) {
    return 'Между $from и $wake, в твой самый лёгкий момент.';
  }

  @override
  String get trackedNightAlarmNotificationsOff =>
      'Уведомления выключены: «Отложить» и «Стоп» только в приложении.';

  @override
  String get trackedNightNoAlarmTonight =>
      'Этой ночью без будильника. Утром заверши ночь сам.';

  @override
  String get trackedNightWakeSheetMessage =>
      'Умное пробуждение может зазвонить раньше, но не позже.';

  @override
  String trackedNightWakeTooLate(int hours, String latest) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other:
          'Может зазвонить не позже чем через $hours часа после старта. Сейчас самое позднее время — $latest.',
      many:
          'Может зазвонить не позже чем через $hours часов после старта. Сейчас самое позднее время — $latest.',
      few:
          'Может зазвонить не позже чем через $hours часа после старта. Сейчас самое позднее время — $latest.',
      one:
          'Может зазвонить не позже чем через $hours час после старта. Сейчас самое позднее время — $latest.',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightSave => 'Сохранить';

  @override
  String get trackedNightCheckInOpenFailedTitle => 'Не удалось открыть ночь';

  @override
  String get trackedNightCheckInOpenFailedMessage =>
      'Вернись и попробуй ещё раз.';

  @override
  String get trackedNightBack => 'Назад';

  @override
  String get trackedNightFinishFailed =>
      'Не удалось завершить ночь. Попробуй ещё раз.';

  @override
  String get trackedNightFinishFailedLater =>
      'Не удалось завершить ночь. Попробуй ещё раз или вернись: она завершится, когда GoodNight откроется в следующий раз.';

  @override
  String get trackedNightBackToTonight => 'К «Сегодня»';

  @override
  String get trackedNightGoodMorning => 'Доброе утро';

  @override
  String get trackedNightHowDoYouFeel => 'Как ты себя чувствуешь?';

  @override
  String trackedNightCheckInNight(String night, String start, String end) {
    return '$night · $start – $end';
  }

  @override
  String get trackedNightNoteLabel => 'Заметка';

  @override
  String get trackedNightNoteHint => 'Что-нибудь об этой ночи? (необязательно)';

  @override
  String get trackedNightSeeMyNight => 'Моя ночь';

  @override
  String get trackedNightTagsTonight => 'Сегодня';

  @override
  String trackedNightTagsHealthSource(String store) {
    return 'Тренировки и шаги приходят из $store.';
  }

  @override
  String get trackedNightTagsTitle => 'Метки';

  @override
  String get trackedNightTagsEdit => 'Изменить';

  @override
  String get trackedNightTagsNone => 'У этой ночи нет меток.';

  @override
  String trackedNightWorkoutAt(String time) {
    return 'Тренировка $time';
  }

  @override
  String trackedNightWorkoutFrom(String time, String store) {
    return 'Тренировка в $time пришла из $store.';
  }

  @override
  String get trackedNightDone => 'Готово';

  @override
  String get trackedNightDeleteFailed =>
      'Не удалось удалить ночь. Попробуй ещё раз.';

  @override
  String get trackedNightAnswerSaveFailed =>
      'Не удалось сохранить ответ. Попробуй ещё раз.';

  @override
  String get trackedNightTagsSaveFailed =>
      'Не удалось сохранить метки. Попробуй ещё раз.';

  @override
  String get trackedNightGoneTitle => 'Этой ночи больше нет';

  @override
  String get trackedNightGoneMessage => 'Возможно, она удалена.';

  @override
  String trackedNightStoppedPartial(String time) {
    return 'Остановлено в $time · неполная ночь';
  }

  @override
  String get trackedNightWhy => 'Почему';

  @override
  String get trackedNightSources => 'Источники';

  @override
  String get trackedNightHowWeMeasure => 'Как мы измеряем';

  @override
  String trackedNightInterruptedBanner(String time) {
    return 'GoodNight остановился в $time, поэтому остаток ночи не измерен. Вот что удалось зафиксировать.';
  }

  @override
  String get trackedNightNoMovementTitle => 'Движений не обнаружено';

  @override
  String get trackedNightNoMovementMessage =>
      'Сегодня положи телефон на матрас у подушки, экраном вниз.';

  @override
  String get trackedNightStages => 'Фазы';

  @override
  String trackedNightMeasuredSpan(String start, String end) {
    return 'Измерено $start – $end';
  }

  @override
  String trackedNightInBed(String duration) {
    return '$duration в постели';
  }

  @override
  String get trackedNightFeltAwful => 'Тебе было ужасно';

  @override
  String get trackedNightFeltPoor => 'Тебе было плохо';

  @override
  String get trackedNightFeltOkay => 'Тебе было нормально';

  @override
  String get trackedNightFeltGood => 'Тебе было хорошо';

  @override
  String get trackedNightFeltGreat => 'Тебе было отлично';

  @override
  String get trackedNightDeleteNight => 'Удалить ночь';

  @override
  String trackedNightAsleepUntil(String time) {
    return 'Сон до $time';
  }

  @override
  String get trackedNightTimeAsleep => 'Время сна';

  @override
  String get trackedNightFellAsleepIn => 'Засыпание';

  @override
  String get trackedNightNotRecorded => 'Не записано';

  @override
  String get trackedNightNeverSettled => 'Сна не было';

  @override
  String get trackedNightEfficiency => 'Эффективность';

  @override
  String trackedNightEfficiencyValue(int percent) {
    return '$percent %';
  }

  @override
  String get trackedNightWokeUp => 'Пробуждения';

  @override
  String trackedNightAwakenings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count раза',
      many: '$count раз',
      few: '$count раза',
      one: '$count раз',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightLowestHeartRate => 'Самый низкий пульс';

  @override
  String trackedNightHeartRateValue(int rate) {
    return '$rate уд/мин';
  }

  @override
  String get trackedNightHeartRateVariability =>
      'Вариабельность сердечного ритма';

  @override
  String trackedNightHrvValue(int milliseconds) {
    return '$milliseconds мс';
  }

  @override
  String get trackedNightHowWeMeasureMessage => 'Фазы с телефона — это оценка.';

  @override
  String get trackedNightGotIt => 'Понятно';

  @override
  String get trackedNightMovementTitle => 'Движение';

  @override
  String get trackedNightMovementBody =>
      'На матрасе телефон чувствует, как ты ворочаешься. Долгие спокойные отрезки считаются лёгким или глубоким сном.';

  @override
  String get trackedNightSoundTitle => 'Звук';

  @override
  String get trackedNightSoundBody =>
      'Микрофон слышит, насколько громко в комнате.';

  @override
  String get trackedNightEstimateTitle => 'Оценка, а не диагноз';

  @override
  String get trackedNightEstimateBody =>
      'Телефон не видит фазу REM. Часы с датчиком пульса измеряют точнее.';

  @override
  String trackedNightSourcesMessage(String watch, String store) {
    return 'Эту ночь измерило устройство $watch. GoodNight прочитал её из $store.';
  }

  @override
  String trackedNightSourcesStages(String watch) {
    return 'С устройства $watch, которое измеряет по пульсу.';
  }

  @override
  String trackedNightSourcesTimesOnly(String watch) {
    return 'Устройство $watch передало только время сна, без фаз.';
  }

  @override
  String get trackedNightSourcesHeartRateTitle => 'Пульс';

  @override
  String trackedNightSourcesHeartRate(String watch, String store) {
    return 'С устройства $watch, прочитано из $store.';
  }

  @override
  String get trackedNightSourcesSoundsTitle => 'Звуки';

  @override
  String get trackedNightSourcesSoundsPhone => 'С телефона на твоей кровати.';

  @override
  String get trackedNightSourcesSoundsNone =>
      'Начни ночь на вкладке «Сегодня» с телефоном на кровати, чтобы слышать храп и разговоры.';

  @override
  String get trackedNightSourcePhoneLowSignal =>
      'Телефон · только время, без фаз';

  @override
  String get trackedNightSourcePhoneTimes => 'Телефон · только время';

  @override
  String get trackedNightSourcePhoneStages => 'Телефон · фазы примерные';

  @override
  String get trackedNightSourceManual => 'Вручную · только время';

  @override
  String trackedNightSourceHealthTimes(String store) {
    return '$store · только время';
  }

  @override
  String trackedNightSourceWatch(String watch, String store) {
    return '$watch · через $store';
  }

  @override
  String trackedNightSourceWatchTimes(String watch, String store) {
    return '$watch · через $store · только время';
  }

  @override
  String trackedNightTitle(String weekday) {
    return 'Ночь, $weekday';
  }

  @override
  String trackedNightOlderTitle(String weekday, String date) {
    return '$weekday, $date';
  }

  @override
  String get trackedNightScorePartial => 'Частично';

  @override
  String get trackedNightScorePoor => 'Плохо';

  @override
  String get trackedNightScoreFair => 'Средне';

  @override
  String get trackedNightScoreGood => 'Хорошо';

  @override
  String get trackedNightScoreGreat => 'Отлично';

  @override
  String get trackedNightScoreTooShort => 'Слишком коротко';

  @override
  String get trackedNightMicrophoneDenied =>
      'Включи микрофон в Настройках, чтобы измерить ночь.';

  @override
  String get trackedNightAlarmUnsupported =>
      'Этот телефон не может поставить будильник. Выключи его на эту ночь.';

  @override
  String get trackedNightStartFailed =>
      'Не удалось начать ночь. Попробуй ещё раз.';

  @override
  String get trackedNightNotificationsOffTitle => 'Уведомления выключены';

  @override
  String get trackedNightNotificationsOffMessage =>
      'Будильник всё равно зазвонит, но на заблокированном телефоне не будет «Отложить» и «Стоп». Включи уведомления, чтобы выключать его с экрана блокировки.';

  @override
  String get trackedNightTurnOn => 'Включить';

  @override
  String get trackedNightStartAnyway => 'Всё равно начать';

  @override
  String get trackedNightSetupTitle => 'Перед сном';

  @override
  String get trackedNightPlacementTitle => 'Телефон на матрасе';

  @override
  String get trackedNightPlacementMessage =>
      'У подушки, экраном вниз. Он чувствует твои движения и слышит комнату.';

  @override
  String get trackedNightCharging => 'Заряжается. Всё готово к ночи.';

  @override
  String get trackedNightPlugInTitle => 'Подключи зарядку';

  @override
  String get trackedNightPlugInMessage =>
      'Измерение всю ночь расходует много заряда.';

  @override
  String get trackedNightStart => 'Начать';

  @override
  String get trackedNightShortTitle => 'Слишком коротко';

  @override
  String trackedNightShortMessage(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other:
          '$minutes минуты — слишком мало, чтобы измерить ночь. Отбросить её?',
      many: '$minutes минут — слишком мало, чтобы измерить ночь. Отбросить её?',
      few: '$minutes минуты — слишком мало, чтобы измерить ночь. Отбросить её?',
      one: '$minutes минута — слишком мало, чтобы измерить ночь. Отбросить её?',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightDiscard => 'Отбросить';

  @override
  String get trackedNightKeepIt => 'Оставить';

  @override
  String get trackedNightDiscardFailed => 'Не удалось отбросить ночь.';

  @override
  String trackedNightNotKept(String day) {
    return 'Не сохранено: на $day у тебя уже есть ночь';
  }

  @override
  String get trackedNightNoAlarm => 'Без будильника';

  @override
  String trackedNightSmartFrom(String time) {
    return 'Умное окно с $time';
  }

  @override
  String trackedNightRingsAgainAt(String time) {
    return 'Снова в $time';
  }

  @override
  String trackedNightWakeUpByRangAt(String wake, String rang) {
    return 'Подъём к $wake · звонил в $rang';
  }

  @override
  String trackedNightRangAt(String time) {
    return 'звонил в $time';
  }

  @override
  String get trackedNightSnoozed => 'Отложен';

  @override
  String trackedNightSnooze(String duration) {
    return 'Отложить на $duration';
  }

  @override
  String get trackedNightNoSnoozesLeft => 'Повторов больше нет';

  @override
  String get trackedNightHoldToStop => 'Удерживай, чтобы выключить';
}
