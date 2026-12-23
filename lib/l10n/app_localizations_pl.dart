// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get accountDeleteRemovesData => 'Twoje dane w aplikacji';

  @override
  String accountDeleteRemovesSignIn(String email) {
    return 'Twoje logowanie ($email)';
  }

  @override
  String get accountDeleteSubscriptionNote =>
      'To nie anuluje subskrypcji: płatności trwają w sklepie z aplikacjami, dopóki jej tam nie anulujesz.';

  @override
  String get accountDeleteTitle => 'Usuń konto';

  @override
  String get accountDeleteGuestTitle => 'Usuń moje dane';

  @override
  String get accountDeleteIntro =>
      'Trwale i od razu usuwamy z naszych serwerów:';

  @override
  String get accountDeleteAfter =>
      'Nastąpi wylogowanie. Tego nie da się cofnąć.';

  @override
  String get accountDeleteAlmostDone =>
      'Prawie gotowe: dane są usunięte, ale logowanie jeszcze nie. Spróbuj ponownie, by dokończyć.';

  @override
  String get accountDeleteFinish => 'Spróbuj ponownie';

  @override
  String get accountDeleteConfirmTitle => 'Usunąć wszystko?';

  @override
  String get accountDeleteConfirmBody => 'Twoje dane znikną na zawsze.';

  @override
  String get accountDeleteConfirmAppleBody =>
      'Twoje dane znikną na zawsze. Zaloguj się przez Apple, by potwierdzić.';

  @override
  String get accountDeleteConfirm => 'Usuń';

  @override
  String get accountDeleteSignInTitle => 'Potwierdź, że to ty';

  @override
  String get accountDeletePasswordBody => 'Wpisz hasło, by usunąć konto.';

  @override
  String get accountDeleteSignInBody =>
      'Zaloguj się ponownie, by usunąć konto.';

  @override
  String get accountDeleteSignInGoogleBody =>
      'Zaloguj się ponownie przez Google, by usunąć konto.';

  @override
  String get accountDeleteSignInAppleBody =>
      'Zaloguj się ponownie przez Apple, by usunąć konto.';

  @override
  String get accountDeleteSignInOr => 'lub';

  @override
  String get accountDeleteUnavailable =>
      'Usuwanie kont nie jest jeszcze dostępne, więc nic nie usunięto.';

  @override
  String get accountDeleteOffline =>
      'Jesteś offline, więc nic nie usunięto. Połącz się z internetem i spróbuj ponownie.';

  @override
  String get accountDeletePasswordWrong => 'Nieprawidłowe hasło';

  @override
  String get accountDeleteOtherAccount =>
      'To inne konto. Zaloguj się na to, którego używasz tutaj.';

  @override
  String get accountDeleteTooManyRequests => 'Zbyt wiele prób. Spróbuj później';

  @override
  String get accountDeleteFailed =>
      'Nie udało się usunąć danych. Spróbuj ponownie';

  @override
  String get accountPrivacyTitle => 'Prywatność';

  @override
  String get accountPrivacyShareUsage => 'Udostępniaj dane o użyciu';

  @override
  String get accountPrivacyShareUsageInfo =>
      'Użycie, raporty awarii i wyniki nocy';

  @override
  String get accountPrivacyPolicy => 'Polityka prywatności';

  @override
  String get accountPrivacySaveFailed =>
      'Nie udało się zapisać wyboru. Spróbuj ponownie';

  @override
  String get accountDeleteAlmostDoneTitle => 'Prawie gotowe';

  @override
  String get accountDeleteAlmostDoneBody =>
      'dane są usunięte, ale logowanie jeszcze nie. Spróbuj ponownie, by dokończyć.';

  @override
  String get accountKeepNightsTitle => 'Zachowaj swoje noce';

  @override
  String get accountKeepNightsMessage =>
      'Konto zachowa twoje noce, gdy zmienisz telefon.';

  @override
  String get accountDeletedTitle => 'Konto usunięte';

  @override
  String get accountDeletedMessage =>
      'Twoje noce zniknęły z tego telefonu i z naszego serwera.';

  @override
  String get accountDeletedStartAgain => 'Zacznij od nowa';

  @override
  String get accountSettingsTitle => 'Ustawienia';

  @override
  String get accountSettingsAccount => 'Konto';

  @override
  String get accountSettingsHelp => 'Pomoc';

  @override
  String get accountSettingsHelpFeedback => 'Pomoc i opinie';

  @override
  String get accountSettingsDataPrivacy => 'Dane i prywatność';

  @override
  String get accountCreate => 'Utwórz konto';

  @override
  String get accountCreateInfo => 'Zachowaj noce po zmianie telefonu';

  @override
  String get accountSignIn => 'Zaloguj się';

  @override
  String get accountSignedIn => 'Zalogowano';

  @override
  String get accountSignOut => 'Wyloguj się';

  @override
  String get accountMethodEmail => 'E-mail';

  @override
  String get accountShareAnalytics => 'Udostępniaj analitykę użycia';

  @override
  String get accountShareAnalyticsInfoAppleHealth =>
      'Nigdy wartości z Apple Health ani nagrania';

  @override
  String get accountShareAnalyticsInfoHealthConnect =>
      'Nigdy wartości z Health Connect ani nagrania';

  @override
  String get alarmNotificationTitle => 'Dzień dobry';

  @override
  String get alarmNotificationSnooze => 'Drzemka';

  @override
  String get alarmNotificationStop => 'Wyłącz';

  @override
  String get alarmChannel => 'Budzik';

  @override
  String get alarmSettingsUnreadable =>
      'Nie udało się odczytać ustawień budzika. Pokazujemy domyślne.';

  @override
  String get alarmSettingsNotSaved => 'Nie udało się zapisać ustawień budzika.';

  @override
  String get alarmSection => 'Budzik';

  @override
  String get alarmNotificationsOffLead => 'Powiadomienia są wyłączone:';

  @override
  String get alarmNotificationsOffMessage =>
      'Drzemka i Wyłącz tylko w aplikacji.';

  @override
  String get alarmTurnOn => 'Włącz';

  @override
  String get alarmSmartWindow => 'Okno budzenia';

  @override
  String get alarmSmartWindowOff => 'Dzwoni o twojej porze pobudki';

  @override
  String get alarmSmartWindowOn => 'Tu zaczyna się przygotowanie do nocy';

  @override
  String get alarmSmartWindowMessage =>
      'Tu co noc zaczyna się przygotowanie do nocy.';

  @override
  String get alarmSnooze => 'Drzemka';

  @override
  String get alarmSnoozeMessage => 'Po jakim czasie zadzwoni znowu.';

  @override
  String get alarmSnoozeLimit => 'Limit drzemek';

  @override
  String get alarmSnoozeLimitMessage =>
      'Po ostatniej drzemce budzik oferuje tylko Wyłącz.';

  @override
  String get alarmOff => 'Wył.';

  @override
  String get alarmNoLimit => 'Bez limitu';

  @override
  String alarmSnoozes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count drzemki',
      many: '$count drzemek',
      few: '$count drzemki',
      one: '1 drzemka',
    );
    return '$_temp0';
  }

  @override
  String get announcementsChannelName => 'Nowości z GoodNight';

  @override
  String get announcementsChannelDescription =>
      'Nowe dźwięki, funkcje i porady.';

  @override
  String get appTitle => 'GoodNight';

  @override
  String get appStartFailedTitle => 'Nie udało się uruchomić';

  @override
  String get appStartFailedMessage => 'Sprawdź połączenie i spróbuj ponownie.';

  @override
  String get appTryAgain => 'Spróbuj ponownie';

  @override
  String get authSignIn => 'Zaloguj się';

  @override
  String get authSignUp => 'Utwórz konto';

  @override
  String get authSignInWithEmail => 'Zaloguj się e-mailem';

  @override
  String get authEmail => 'E-mail';

  @override
  String get authPassword => 'Hasło';

  @override
  String get authForgotPassword => 'Nie pamiętasz hasła?';

  @override
  String get authSwitchToSignUp => 'Nie masz konta? Utwórz je';

  @override
  String get authSwitchToSignIn => 'Masz już konto? Zaloguj się';

  @override
  String get authContinueWithGoogle => 'Kontynuuj z Google';

  @override
  String get authContinueWithApple => 'Kontynuuj z Apple';

  @override
  String get authUseEmail => 'Użyj e-maila';

  @override
  String get authOtherOptions => 'Inne opcje';

  @override
  String get authContinueAsGuest => 'Kontynuuj jako gość';

  @override
  String get authSigningIn => 'Logowanie…';

  @override
  String authTerms(String terms, String privacy) {
    return 'Kontynuując, akceptujesz $terms i $privacy.';
  }

  @override
  String get authTermsLink => 'Regulamin';

  @override
  String get authPrivacyLink => 'Politykę prywatności';

  @override
  String get authInvalidEmail => 'Podaj poprawny e-mail';

  @override
  String get authShortPassword => 'Użyj co najmniej 6 znaków';

  @override
  String get authResetSent => 'Wysłano e-mail do resetu hasła';

  @override
  String get authSignInFailed =>
      'Logowanie nie zostało ukończone. Spróbuj ponownie.';

  @override
  String get authLinkFailed => 'Nie udało się zalogować. Spróbuj ponownie.';

  @override
  String get authNotNow => 'Nie teraz';

  @override
  String get authReplaceGuestTitle => 'Użyć istniejącego konta?';

  @override
  String get authReplaceGuestBody =>
      'Twoje noce na tym telefonie zostają. Od teraz obowiązują ustawienia konta.';

  @override
  String get authReplaceGuestConfirm => 'Użyj istniejącego konta';

  @override
  String get authVerifyEmailTitle => 'Sprawdź e-mail';

  @override
  String get authVerifyEmailBody =>
      'Kliknij wysłany link, by dokończyć tworzenie konta. Przejdziemy dalej, gdy tylko zostanie potwierdzony.';

  @override
  String get authSentTo => 'Wysłano na';

  @override
  String get authWaitingForVerification => 'Czekamy na potwierdzenie…';

  @override
  String get authResendEmail => 'Wyślij ponownie';

  @override
  String authResendIn(String seconds) {
    return 'Wyślij ponownie za $seconds s';
  }

  @override
  String get authEmailSent => 'E-mail wysłany';

  @override
  String get authUseAnotherAccount => 'Użyj innego e-maila';

  @override
  String get authChangeEmailTitle => 'Zmień e-mail';

  @override
  String get authChangeEmailBody =>
      'Wyślemy nowy link. Twoje dane zostają na tym koncie.';

  @override
  String get authNewEmail => 'Nowy e-mail';

  @override
  String get authSendLink => 'Wyślij link';

  @override
  String get authSignOutInstead => 'Wyloguj się';

  @override
  String get authVerificationFailed => 'Coś poszło nie tak. Spróbuj ponownie.';

  @override
  String get authTooManyEmails =>
      'Odczekaj minutę przed wysłaniem kolejnego e-maila.';

  @override
  String get authErrorWrongCredentials => 'Nieprawidłowy e-mail lub hasło';

  @override
  String get authErrorEmailInUse => 'Ten e-mail jest już zarejestrowany';

  @override
  String get authErrorWeakPassword => 'Hasło jest za słabe';

  @override
  String get authErrorInvalidEmail => 'Nieprawidłowy adres e-mail';

  @override
  String get authErrorRecentLogin => 'Zaloguj się ponownie, by kontynuować';

  @override
  String get authErrorSignIn => 'Nie udało się zalogować. Spróbuj ponownie';

  @override
  String get authErrorGeneric => 'Coś poszło nie tak. Spróbuj ponownie';

  @override
  String get authSignInWithApple => 'Zaloguj się przez Apple';

  @override
  String get authEmailHint => 'ty@example.com';

  @override
  String get authPasswordHint => 'Co najmniej 6 znaków';

  @override
  String get authOrWithEmail => 'lub e-mailem';

  @override
  String get backupNotYet => 'Jeszcze bez kopii';

  @override
  String get backupJustNow => 'Kopia · przed chwilą';

  @override
  String backupMinutesAgo(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Kopia · $minutes min temu',
      many: 'Kopia · $minutes min temu',
      few: 'Kopia · $minutes min temu',
      one: 'Kopia · 1 min temu',
    );
    return '$_temp0';
  }

  @override
  String backupHoursAgo(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Kopia · $hours h temu',
      many: 'Kopia · $hours h temu',
      few: 'Kopia · $hours h temu',
      one: 'Kopia · 1 h temu',
    );
    return '$_temp0';
  }

  @override
  String get backupYesterday => 'Kopia · wczoraj';

  @override
  String backupDaysAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Kopia · $days dnia temu',
      many: 'Kopia · $days dni temu',
      few: 'Kopia · $days dni temu',
      one: 'Kopia · 1 dzień temu',
    );
    return '$_temp0';
  }

  @override
  String get backupExport => 'Eksportuj moje noce';

  @override
  String get backupExportInfo => 'Podsumowanie każdej nocy w CSV i JSON';

  @override
  String get backupDeleteAll => 'Usuń wszystkie noce';

  @override
  String get backupDeleteAllTitle => 'Usunąć wszystkie noce?';

  @override
  String get backupDeleteAllMessage =>
      'Znikną wszystkie noce, nagrania i wpisy, na tym telefonie i na naszym serwerze. Konto i ustawienia zostają.';

  @override
  String get backupDeleteAllFailed =>
      'Nie udało się usunąć wszystkich nocy. Spróbuj ponownie.';

  @override
  String get backupExportFailed =>
      'Nie udało się wyeksportować nocy. Spróbuj ponownie.';

  @override
  String get backupDeletedAll => 'Usunięto wszystkie noce';

  @override
  String get captureNotificationChannel => 'Noc';

  @override
  String get captureNotificationTitle => 'Śledzimy twoją noc';

  @override
  String get captureMicrophoneOff => 'Mikrofon jest wyłączony.';

  @override
  String get captureMicrophoneOffMessage =>
      'Bez niego nie da się zmierzyć nocy.';

  @override
  String get captureAllowMicrophone => 'Zezwól na mikrofon';

  @override
  String get commonCancel => 'Anuluj';

  @override
  String get commonRetry => 'Ponów';

  @override
  String get coreStageAwake => 'Czuwanie';

  @override
  String get coreStageRem => 'REM';

  @override
  String get coreStageLight => 'Płytki';

  @override
  String get coreStageDeep => 'Głęboki';

  @override
  String coreStageDuration(String stage, String duration) {
    return '$stage $duration';
  }

  @override
  String coreStagesLabel(String summary) {
    return 'Fazy snu: $summary';
  }

  @override
  String coreStageShare(String stage, String percent, String duration) {
    return '$stage $percent, $duration';
  }

  @override
  String coreSharePercent(int percent) {
    return '$percent%';
  }

  @override
  String corePercent(int percent) {
    return '$percent%';
  }

  @override
  String get coreSoundSnoring => 'Chrapanie';

  @override
  String get coreSoundCough => 'Kaszel';

  @override
  String get coreSoundTalking => 'Mowa';

  @override
  String get coreSoundNoise => 'Hałas';

  @override
  String coreSoundHeard(String sound) {
    return '$sound, usłyszano';
  }

  @override
  String get coreBed => 'Sen';

  @override
  String get coreWake => 'Pobudka';

  @override
  String coreNightTime(String name, String time) {
    return '$name $time';
  }

  @override
  String coreNightTimeNote(String name, String time, String note) {
    return '$name $time, $note';
  }

  @override
  String get coreHoldLabel => 'Przytrzymaj, by zakończyć noc';

  @override
  String get coreHoldHint => 'Przytrzymaj, by zakończyć';

  @override
  String get coreHoldDone => 'Dzień dobry';

  @override
  String get coreHoldKeep => 'Trzymaj dalej…';

  @override
  String get coreClipDelete => 'Usuń';

  @override
  String coreClipPlayed(String position, String length) {
    return 'Odtworzono $position z $length';
  }

  @override
  String get coreClipPrevious => 'Poprzednie nagranie';

  @override
  String get coreClipNext => 'Następne nagranie';

  @override
  String get corePause => 'Wstrzymaj';

  @override
  String get corePlay => 'Odtwórz';

  @override
  String get coreClose => 'Zamknij';

  @override
  String get coreBack => 'Wróć';

  @override
  String get coreSettings => 'Ustawienia';

  @override
  String get coreTurnOn => 'Włącz';

  @override
  String get corePlacementLabel =>
      'Telefon na materacu przy poduszce, ekranem w dół';

  @override
  String get coreTabTonight => 'Dziś';

  @override
  String get coreTabJournal => 'Dziennik';

  @override
  String get coreTabInsights => 'Wnioski';

  @override
  String get coreTabSounds => 'Dźwięki';

  @override
  String get coreScoreNone => 'Brak wyniku.';

  @override
  String coreScoreNoneReason(String reason) {
    return 'Brak wyniku. $reason';
  }

  @override
  String coreScore(int score) {
    return 'Wynik $score';
  }

  @override
  String coreScoreWord(int score, String word) {
    return 'Wynik $score, $word';
  }

  @override
  String get coreSounds => 'Dźwięki';

  @override
  String get coreSoundsNone => 'Dźwięki: brak';

  @override
  String coreSoundsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dźwięki: $count w ciągu nocy',
      many: 'Dźwięki: $count w ciągu nocy',
      few: 'Dźwięki: $count w ciągu nocy',
      one: 'Dźwięki: 1 w ciągu nocy',
    );
    return '$_temp0';
  }

  @override
  String get corePlayMusic => 'Włącz muzykę';

  @override
  String get coreMuteMusic => 'Wycisz muzykę';

  @override
  String coreProgressSteps(int done, int steps) {
    return '$done z $steps';
  }

  @override
  String get coreMetricNoValue => 'brak wartości';

  @override
  String get coreMetricBetter => 'lepiej';

  @override
  String get coreMetricWorse => 'gorzej';

  @override
  String get coreHours => 'Godziny';

  @override
  String get coreMinutes => 'Minuty';

  @override
  String get coreHoursUnit => 'h';

  @override
  String get coreMinutesUnit => 'min';

  @override
  String get coreAmPm => 'AM czy PM';

  @override
  String get coreMoodAwful => 'Okropnie';

  @override
  String get coreMoodPoor => 'Słabo';

  @override
  String get coreMoodOkay => 'Nieźle';

  @override
  String get coreMoodGood => 'Dobrze';

  @override
  String get coreMoodGreat => 'Świetnie';

  @override
  String get coreMoodLabel => 'Jak się czujesz';

  @override
  String coreTimeRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get coreDeleteNightTitle => 'Usunąć tę noc?';

  @override
  String coreDeleteNightMessage(String day, String times) {
    return '$day, $times. Nie da się jej przywrócić.';
  }

  @override
  String get coreDeleteNight => 'Usuń noc';

  @override
  String get coreKeepIt => 'Zachowaj';

  @override
  String coreSunsetAt(String time) {
    return 'zachód $time';
  }

  @override
  String coreSunriseAt(String time) {
    return 'wschód $time';
  }

  @override
  String coreBpm(int bpm) {
    return '$bpm bpm';
  }

  @override
  String get coreSunset => 'Zachód słońca';

  @override
  String get coreSunrise => 'Wschód słońca';

  @override
  String coreSunsetTime(String time) {
    return 'Zachód słońca $time';
  }

  @override
  String coreSunriseTime(String time) {
    return 'Wschód słońca $time';
  }

  @override
  String get corePuffIdle => 'Puff, spokojny';

  @override
  String get corePuffSleepy => 'Puff, senny';

  @override
  String get corePuffAsleep => 'Puff, śpi';

  @override
  String get corePuffWaking => 'Puff, budzi się';

  @override
  String get corePuffHappy => 'Puff, szczęśliwy';

  @override
  String get corePuffConcerned => 'Puff, zmartwiony';

  @override
  String get corePuffCelebrating => 'Puff, świętuje';

  @override
  String get coreSleepWaveWaves =>
      'Sen przychodzi falami, mniej więcej co 90 minut.';

  @override
  String get coreSleepWaveLightDeep =>
      'Płytki, potem głęboki, potem znów płytki.';

  @override
  String get coreSleepWaveHeavy =>
      'To pobudka z głębokiego snu jest taka ciężka.';

  @override
  String coreSleepWaveWakeUpBy(String time) {
    return 'Budzisz się do $time. Noc płynie dalej.';
  }

  @override
  String coreSleepWaveValley(String time) {
    return 'Zwykły budzik o $time trafiłby w głęboką dolinę.';
  }

  @override
  String coreSleepWaveWaits(String time) {
    return 'Od $time czeka na twój najpłytszy sen.';
  }

  @override
  String get coreSleepWaveEarly =>
      'Trochę wcześniej, w płytkim śnie: lepszy poranek, a nie stracony sen.';

  @override
  String get coreSleepWaveWhatIf => 'A GDYBY';

  @override
  String coreSleepWavePlain(String time) {
    return 'Zwykły budzik o $time: ciężka pobudka';
  }

  @override
  String get coreSleepWavePlainAlarm => 'zwykły budzik';

  @override
  String coreSleepWaveWakeBy(String time) {
    return 'Pobudka do $time';
  }

  @override
  String get coreSleepWaveLight => 'płytki';

  @override
  String get coreSleepWaveDeep => 'głęboki';

  @override
  String get coreSleepWaveCycle => 'ok. 90 min';

  @override
  String get coreTourPhoneRests =>
      'Telefon leży na materacu, przy twojej poduszce.';

  @override
  String get coreTourFeelsBreathing =>
      'Wyczuwa twój równy oddech i drobne ruchy.';

  @override
  String get coreTourBecomeStages =>
      'Z nich powstają fazy snu: płytki, głęboki, czuwanie.';

  @override
  String get coreTourMicrophone => 'Mikrofon też słyszy noc.';

  @override
  String get coreTourSoundsKinds => 'Chrapanie, kaszel, kilka słów przez sen.';

  @override
  String get coreTourEachLands =>
      'Każdy dźwięk trafia na twoją noc, w swojej chwili.';

  @override
  String get coreTourBreathing => 'Oddech, ruch';

  @override
  String get coreTourStages => 'Fazy';

  @override
  String get coreTapToSkip => 'Dotknij, by pominąć';

  @override
  String get coreTourNightTitle => 'Noc, piątek';

  @override
  String get coreTourScoreWord => 'Dobry';

  @override
  String get coreTourSource => 'Telefon · szacowane fazy';

  @override
  String get coreTourHowWeMeasure => 'Jak mierzymy';

  @override
  String coreTourInBed(String duration) {
    return '$duration w łóżku';
  }

  @override
  String coreClips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nagrania',
      many: '$count nagrań',
      few: '$count nagrania',
      one: '1 nagranie',
    );
    return '$_temp0';
  }

  @override
  String get coreTourTimeAsleep => 'Czas snu';

  @override
  String get coreTourFellAsleepIn => 'Zasypianie';

  @override
  String get coreTourEfficiency => 'Efektywność';

  @override
  String get coreTourWokeUp => 'Wybudzenia';

  @override
  String coreTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count razy',
      many: '$count razy',
      few: '$count razy',
      one: '1 raz',
    );
    return '$_temp0';
  }

  @override
  String get coreSkip => 'Pomiń';

  @override
  String get coreAllSounds => 'Wszystkie dźwięki';

  @override
  String get coreOrbCloseLevel => 'Zamknij suwak';

  @override
  String get coreOrbSetLevel => 'Ustaw głośność';

  @override
  String coreOrbDownloading(String name) {
    return '$name, pobieranie';
  }

  @override
  String coreOrbInMix(String name) {
    return '$name, w twoim miksie';
  }

  @override
  String coreOrbNotInMix(String name) {
    return '$name, poza twoim miksem';
  }

  @override
  String coreOrbVolume(String name) {
    return '$name, głośność';
  }

  @override
  String get coreHowOften => 'Jak często';

  @override
  String coreHowOftenOf(int n, int count) {
    return 'Jak często, $n z $count';
  }

  @override
  String get feedbackTitle => 'Pomoc i opinie';

  @override
  String get feedbackMessage => 'Wiadomość';

  @override
  String get feedbackMessageHint =>
      'Opisz, co się stało lub czego potrzebujesz…';

  @override
  String get feedbackEmail => 'E-mail do odpowiedzi';

  @override
  String get feedbackNote =>
      'Dołączamy wersję aplikacji, urządzenie i ID konta, by szybciej pomóc.';

  @override
  String get feedbackSend => 'Wyślij';

  @override
  String get feedbackSent => 'Dzięki! Twoja wiadomość jest w drodze.';

  @override
  String get feedbackFailed =>
      'Nie udało się wysłać wiadomości. Spróbuj ponownie.';

  @override
  String get feedbackOffline => 'Brak połączenia z internetem';

  @override
  String get feedbackEmptyMessage => 'Najpierw napisz wiadomość';

  @override
  String get feedbackBadEmail => 'Podaj poprawny e-mail lub zostaw puste pole';

  @override
  String get feedbackEmailHint => 'ty@example.com';

  @override
  String formatMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String formatHours(int hours) {
    return '$hours h';
  }

  @override
  String formatHoursMinutes(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String get gateUpdateRequiredTitle => 'Czas na aktualizację';

  @override
  String get gateUpdateRequiredMessage =>
      'Ta wersja GoodNight nie jest już obsługiwana. Zaktualizuj, by dalej śledzić swoje noce.';

  @override
  String get gateUpdate => 'Aktualizuj';

  @override
  String get gateMaintenanceTitle => 'Trwa konserwacja';

  @override
  String get gateMaintenanceMessage =>
      'Wprowadzamy ulepszenia. Spróbuj ponownie za chwilę.';

  @override
  String get gateTryAgain => 'Spróbuj ponownie';

  @override
  String get gateChecking => 'Sprawdzam';

  @override
  String get gateUpdateAvailableTitle => 'Nowa wersja gotowa';

  @override
  String get gateUpdateAvailableMessage =>
      'Zaktualizuj GoodNight, by mieć najnowsze poprawki i ulepszenia.';

  @override
  String get gateLater => 'Później';

  @override
  String get hapticsNotSaved => 'Nie udało się zapisać wibracji.';

  @override
  String get hapticsTitle => 'Wibracje';

  @override
  String get hapticsSubtitle => 'Delikatne stuknięcia w ważnych chwilach';

  @override
  String healthNotReached(String source) {
    return 'Brak połączenia z $source.';
  }

  @override
  String get healthRowSubtitle => 'Noce z twojego zegarka';

  @override
  String get healthNotInstalled => 'Nie zainstalowano';

  @override
  String get healthOff => 'Wył.';

  @override
  String get healthNoData => 'Brak danych';

  @override
  String get healthReading => 'Odczyt';

  @override
  String get healthOpenHealthApp => 'Otwórz aplikację Zdrowie';

  @override
  String get healthOpenHealthConnect => 'Otwórz Health Connect';

  @override
  String get healthReadsSleep => 'Sen i jego fazy';

  @override
  String get healthReadsHeart => 'Tętno i HRV';

  @override
  String get healthReadsBreathing => 'Oddech i saturacja';

  @override
  String get healthReadsTemperature => 'Temperatura nadgarstka';

  @override
  String get healthReadsActivity => 'Kroki i treningi';

  @override
  String get healthOnlyReadsHealth =>
      'GoodNight tylko odczytuje. Nigdy nie zapisuje w Zdrowiu.';

  @override
  String get healthOnlyReadsHealthConnect =>
      'GoodNight tylko odczytuje. Nigdy nie zapisuje w Health Connect.';

  @override
  String get healthConnectNotInstalled =>
      'Na tym telefonie nie ma jeszcze Health Connect.';

  @override
  String get healthGetHealthConnect => 'Pobierz Health Connect';

  @override
  String get healthNothingFromHealth => 'Ze Zdrowia nic jeszcze nie przyszło.';

  @override
  String get healthNothingFromHealthConnect =>
      'Z Health Connect nic jeszcze nie przyszło.';

  @override
  String get healthNoDataIos =>
      'iOS nie mówi aplikacjom, na co zezwolono. Jeśli zezwolono na sen, kolejna noc z zegarka pojawi się tu rano. Jeśli nic nie przyjdzie, włącz GoodNight w aplikacji Zdrowie.';

  @override
  String get healthNoDataAndroid =>
      'Jeśli aplikacja zegarka zapisuje sen w Health Connect, kolejna noc pojawi się tu rano.';

  @override
  String get healthOffMessage =>
      'Noce z zegarka przychodzą co rano z fazami, a razem z nimi:';

  @override
  String healthConnect(String source) {
    return 'Połącz $source';
  }

  @override
  String get healthIosAsksNext => 'Teraz zapyta iOS.';

  @override
  String get healthHealthConnectAsksNext => 'Teraz zapyta Health Connect.';

  @override
  String healthLastNight(String source) {
    return 'Ostatnia noc z $source.';
  }

  @override
  String healthLastNightReadAt(String source, String time) {
    return 'Ostatnia noc z $source, odczytana o $time.';
  }

  @override
  String get insightsTitle => 'Wnioski';

  @override
  String get insightsFailedTitle => 'Nie udało się otworzyć nocy';

  @override
  String get insightsFailedMessage => 'Coś poszło nie tak na tym telefonie.';

  @override
  String get insightsTryAgain => 'Spróbuj ponownie';

  @override
  String get insightsWeek => 'Tydzień';

  @override
  String get insightsMonth => 'Miesiąc';

  @override
  String get insightsPreviousWeek => 'Poprzedni tydzień';

  @override
  String get insightsPreviousMonth => 'Poprzedni miesiąc';

  @override
  String get insightsNextWeek => 'Następny tydzień';

  @override
  String get insightsNextMonth => 'Następny miesiąc';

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
      other: '$count nocy',
      many: '$count nocy',
      few: '$count noce',
      one: '1 noc',
    );
    return '$_temp0';
  }

  @override
  String insightsPeriodNightsAgainst(int count, String period) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nocy',
      many: '$count nocy',
      few: '$count noce',
      one: '1 noc',
    );
    return '$_temp0 · wobec $period';
  }

  @override
  String insightsNightsToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Jeszcze trzy noce',
      many: 'Jeszcze trzy noce',
      few: 'Jeszcze trzy noce',
      two: 'Jeszcze dwie noce',
      one: 'Jeszcze jedna noc',
    );
    return '$_temp0';
  }

  @override
  String insightsFewNightsWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tylko $count nocy w tym tygodniu',
      many: 'Tylko $count nocy w tym tygodniu',
      few: 'Tylko $count noce w tym tygodniu',
      one: 'Tylko 1 noc w tym tygodniu',
      zero: 'Brak nocy w tym tygodniu',
    );
    return '$_temp0';
  }

  @override
  String insightsFewNightsMonth(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tylko $count nocy w tym miesiącu',
      many: 'Tylko $count nocy w tym miesiącu',
      few: 'Tylko $count noce w tym miesiącu',
      one: 'Tylko 1 noc w tym miesiącu',
      zero: 'Brak nocy w tym miesiącu',
    );
    return '$_temp0';
  }

  @override
  String get insightsFirstWeekMessage =>
      'Twój pierwszy tydzień pojawi się tu po trzech nocach.';

  @override
  String get insightsFirstMonthMessage =>
      'Twój pierwszy miesiąc pojawi się tu po trzech nocach.';

  @override
  String get insightsWeekNeedsNights => 'Tydzień pojawi się po trzech nocach.';

  @override
  String get insightsMonthNeedsNights => 'Miesiąc pojawi się po trzech nocach.';

  @override
  String get insightsScore => 'Wynik';

  @override
  String get insightsAverage => 'średnia';

  @override
  String get insightsTimeAsleep => 'Czas snu';

  @override
  String get insightsScoreSemantic => 'Wynik każdej nocy';

  @override
  String insightsScoreSemanticAverage(int average) {
    return 'Wynik każdej nocy, średnio $average';
  }

  @override
  String get insightsTimeAsleepSemantic =>
      'Czas snu każdej nocy wobec twojego celu';

  @override
  String get insightsScoreSameWeek => 'Tak samo jak tydzień wcześniej';

  @override
  String get insightsScoreSameMonth => 'Tak samo jak miesiąc wcześniej';

  @override
  String insightsScoreChangeWeek(String change) {
    return '$change wobec poprzedniego tygodnia';
  }

  @override
  String insightsScoreChangeMonth(String change) {
    return '$change wobec poprzedniego miesiąca';
  }

  @override
  String get insightsGoalExact => 'dokładnie twój cel';

  @override
  String insightsGoalUnder(String distance, String goal) {
    return '$distance poniżej celu $goal';
  }

  @override
  String insightsGoalOver(String distance, String goal) {
    return '$distance ponad cel $goal';
  }

  @override
  String insightsGoalReached(int reached, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nocy',
      many: '$count nocy',
      few: '$count nocy',
      one: '1 nocy',
    );
    return 'Cel osiągnięty w $reached z $_temp0.';
  }

  @override
  String get insightsBedAndWake => 'Sen i pobudka';

  @override
  String insightsTargets(String bed, String wake) {
    return 'cele $bed – $wake';
  }

  @override
  String insightsClockRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get insightsOnAverage => 'średnio';

  @override
  String insightsBedWakeSemantic(String bed, String wake) {
    return 'Pora snu i pobudki każdej nocy, średnio od $bed do $wake';
  }

  @override
  String get insightsSunTitle => 'Sen, pobudka i słońce';

  @override
  String insightsDaylightLength(String length) {
    return 'Światło dnia $length';
  }

  @override
  String insightsSunSemantic(String sunset, String sunrise) {
    return 'Pora snu i pobudki każdej nocy wobec światła dnia, zachód $sunset, wschód $sunrise';
  }

  @override
  String get insightsAsleep => 'Sen';

  @override
  String get insightsDaylight => 'Światło dnia';

  @override
  String get insightsWakeAroundSunrise => 'Budzisz się koło wschodu słońca.';

  @override
  String insightsWakeBeforeSunrise(String duration) {
    return 'Budzisz się ok. $duration przed wschodem słońca.';
  }

  @override
  String insightsWakeAfterSunrise(String duration) {
    return 'Budzisz się ok. $duration po wschodzie słońca.';
  }

  @override
  String insightsDaysAsLong(String day) {
    return 'Dni są tak długie jak $day.';
  }

  @override
  String insightsDaysShorter(String duration, String day) {
    return 'Dni są o $duration krótsze niż $day.';
  }

  @override
  String insightsDaysLonger(String duration, String day) {
    return 'Dni są o $duration dłuższe niż $day.';
  }

  @override
  String insightsDayInYear(String day, int year) {
    return '$day $year';
  }

  @override
  String get insightsRegularity => 'Regularność';

  @override
  String get insightsBedSpread => 'Rozrzut pory snu';

  @override
  String get insightsWakeSpread => 'Rozrzut pobudki';

  @override
  String insightsSpreadValue(String duration) {
    return '± $duration';
  }

  @override
  String get insightsSpreadSame => 'Tak stabilnie jak wcześniej';

  @override
  String insightsSpreadSteadier(String duration) {
    return '$duration stabilniej';
  }

  @override
  String insightsSpreadLessSteady(String duration) {
    return '$duration mniej stabilnie';
  }

  @override
  String get insightsSpreadNote =>
      'Jak bardzo noc odbiega od twojej średniej pory, w typową noc.';

  @override
  String get insightsStages => 'Fazy';

  @override
  String insightsStagesNote(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nocy',
      many: '$count nocy',
      few: '$count noce',
      one: '1 noc',
    );
    return '$_temp0 · przeciętna noc';
  }

  @override
  String get insightsSleepDebt => 'Dług snu';

  @override
  String get insightsDebtLastDays => 'ostatnie 14 dni';

  @override
  String get insightsDebtOverLastDays => 'w ostatnich 14 dniach';

  @override
  String get insightsDebtOverTheseDays => 'w tych 14 dniach';

  @override
  String insightsDebtSemanticLastDays(String debt) {
    return 'Dług snu w ostatnich 14 dniach: $debt';
  }

  @override
  String insightsDebtSemanticPeriod(String period, String debt) {
    return 'Dług snu w okresie $period: $debt';
  }

  @override
  String insightsDebtNote(String goal) {
    return 'Każda noc poniżej $goal go zwiększa; każda powyżej trochę spłaca.';
  }

  @override
  String get insightsFactors => 'Czynniki';

  @override
  String get insightsLast90Days => 'ostatnie 90 dni';

  @override
  String get insightsFactorsWaiting =>
      'Czynnik pojawi się po 5 nocach z nim i 5 bez niego w ostatnich 90 dniach.';

  @override
  String get insightsFactorsIntro =>
      'Twoje noce z danym czynnikiem wobec nocy bez niego. To nie przyczyna, tylko to, co się wydarzyło.';

  @override
  String get insightsFactorBarsScore =>
      'Słupki: wynik w te noce wobec nocy bez. Dotknij słupka, by go odczytać.';

  @override
  String get insightsFactorBarsTimeAsleep =>
      'Słupki: minuty snu w te noce wobec nocy bez. Dotknij słupka, by go odczytać.';

  @override
  String get insightsFactorActiveDay => 'Aktywny dzień';

  @override
  String get insightsFactorWorkout => 'Trening';

  @override
  String get insightsFactorLateWorkout => 'Późny trening';

  @override
  String get insightsTagCaffeineLate => 'Późna kofeina';

  @override
  String get insightsTagAlcohol => 'Alkohol';

  @override
  String get insightsTagLateMeal => 'Późny posiłek';

  @override
  String get insightsTagExercise => 'Ćwiczenia';

  @override
  String get insightsTagStress => 'Stres';

  @override
  String get insightsTagScreenInBed => 'Ekran w łóżku';

  @override
  String get insightsTagNap => 'Drzemka';

  @override
  String get insightsTagUnwell => 'Złe samopoczucie';

  @override
  String get insightsTagInSentenceCaffeineLate => 'późna kofeina';

  @override
  String get insightsTagInSentenceAlcohol => 'alkohol';

  @override
  String get insightsTagInSentenceLateMeal => 'późny posiłek';

  @override
  String get insightsTagInSentenceExercise => 'ćwiczenia';

  @override
  String get insightsTagInSentenceStress => 'stres';

  @override
  String get insightsTagInSentenceScreenInBed => 'ekran w łóżku';

  @override
  String get insightsTagInSentenceNap => 'drzemka';

  @override
  String get insightsTagInSentenceUnwell => 'złe samopoczucie';

  @override
  String get insightsNightsWithCaffeineLate => 'z późną kofeiną';

  @override
  String get insightsNightsWithAlcohol => 'z alkoholem';

  @override
  String get insightsNightsWithLateMeal => 'z późnym posiłkiem';

  @override
  String get insightsNightsWithExercise => 'z ćwiczeniami';

  @override
  String get insightsNightsWithStress => 'ze stresem';

  @override
  String get insightsNightsWithScreenInBed => 'z ekranem w łóżku';

  @override
  String get insightsNightsAfterNap => 'po drzemce';

  @override
  String get insightsNightsWhenUnwell => 'przy złym samopoczuciu';

  @override
  String get insightsNightsAfterActiveDay => 'po aktywnym dniu';

  @override
  String get insightsNightsAfterWorkout => 'po treningu';

  @override
  String get insightsNightsAfterLateWorkout => 'po późnym treningu';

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
      other: '$count nocy',
      many: '$count nocy',
      few: '$count noce',
      one: '1 noc',
    );
    String _temp1 = intl.Intl.selectLogic(score, {
      'lower': 'wynik był o $points niższy',
      'higher': 'wynik był o $points wyższy',
      'other': 'wynik był taki sam',
    });
    String _temp2 = intl.Intl.selectLogic(slept, {
      'less': 'sen trwał o $duration krócej',
      'more': 'sen trwał o $duration dłużej',
      'other': 'sen trwał tyle samo',
    });
    return 'W $_temp0 $nights $_temp1, a $_temp2.';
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
      other: '$count nocy',
      many: '$count nocy',
      few: '$count noce',
      one: '1 noc',
    );
    String _temp1 = intl.Intl.selectLogic(score, {
      'lower': 'wynik był o $points niższy',
      'higher': 'wynik był o $points wyższy',
      'other': 'wynik był taki sam',
    });
    String _temp2 = intl.Intl.selectLogic(slept, {
      'less': 'sen trwał o $duration krócej',
      'more': 'sen trwał o $duration dłużej',
      'other': 'sen trwał tyle samo',
    });
    return 'Z $source. W $_temp0 $nights $_temp1, a $_temp2.';
  }

  @override
  String insightsFactorProgressWith(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total nocy',
      many: '$total nocy',
      few: '$total nocy',
      one: '1 nocy',
    );
    return '$count z $_temp0 z nim';
  }

  @override
  String insightsFactorProgressWithout(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total nocy',
      many: '$total nocy',
      few: '$total nocy',
      one: '1 nocy',
    );
    return '$count z $_temp0 bez niego';
  }

  @override
  String insightsGatheringOne(String first) {
    return '$first wciąż zbiera noce.';
  }

  @override
  String insightsGatheringTwo(String first, String second) {
    return '$first i $second wciąż zbierają noce.';
  }

  @override
  String insightsGatheringMore(String first, String second, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'jeszcze $count tagu',
      many: 'jeszcze $count tagów',
      few: 'jeszcze $count tagi',
      one: 'jeszcze 1 tag',
    );
    return '$first, $second i $_temp0 wciąż zbierają noce.';
  }

  @override
  String get journalTitle => 'Dziennik';

  @override
  String get journalAddNight => 'Dodaj noc';

  @override
  String get journalDeleteFailed =>
      'Nie udało się usunąć nocy. Spróbuj ponownie.';

  @override
  String get journalLoadFailedTitle => 'Nie udało się otworzyć nocy';

  @override
  String get journalLoadFailedMessage => 'Coś poszło nie tak na tym telefonie.';

  @override
  String get journalTryAgain => 'Spróbuj ponownie';

  @override
  String get journalEmptyTitle => 'Jeszcze brak nocy';

  @override
  String get journalEmptyMessage =>
      'Twoje noce zbiorą się tutaj, jedna każdego ranka.';

  @override
  String journalMonthAverages(int score, String duration) {
    return 'Śr. $score · $duration';
  }

  @override
  String get journalDelete => 'Usuń';

  @override
  String get journalManual => 'Ręcznie';

  @override
  String get journalEditNight => 'Edytuj noc';

  @override
  String get journalAddNightMessage =>
      'Pora snu i pobudki dają częściowy wynik.';

  @override
  String get journalEditNightMessage => 'Dodane przez ciebie · wynik częściowy';

  @override
  String get journalSave => 'Zapisz';

  @override
  String get journalDeleteNight => 'Usuń noc';

  @override
  String get journalWakeNotAfterBed => 'Pobudka musi być po porze snu';

  @override
  String journalTooLong(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Noc może trwać najwyżej $hours godziny',
      many: 'Noc może trwać najwyżej $hours godzin',
      few: 'Noc może trwać najwyżej $hours godziny',
      one: 'Noc może trwać najwyżej 1 godzinę',
    );
    return '$_temp0';
  }

  @override
  String get journalInFuture => 'Ta noc jeszcze się nie skończyła';

  @override
  String get journalWokeUpOn => 'Dzień pobudki';

  @override
  String journalDayTaken(String day) {
    return 'Masz już noc w dniu $day';
  }

  @override
  String get journalOpenIt => 'Otwórz ją';

  @override
  String get journalBedTime => 'Pora snu';

  @override
  String get journalWakeTime => 'Pobudka';

  @override
  String journalInBed(String duration) {
    return '$duration w łóżku';
  }

  @override
  String get journalSaveFailed =>
      'Nie udało się zapisać nocy. Spróbuj ponownie.';

  @override
  String get journalWokeUpOnMessage =>
      'Noc należy do dnia, w którym się budzisz.';

  @override
  String get journalDone => 'Gotowe';

  @override
  String get journalToday => 'Dziś';

  @override
  String get journalYesterday => 'Wczoraj';

  @override
  String get languageTitle => 'Język';

  @override
  String get languagePhone => 'Język telefonu';

  @override
  String languagePhoneNow(String language) {
    return 'Język telefonu ($language)';
  }

  @override
  String get languageSaveFailed => 'Nie udało się zapisać języka.';

  @override
  String get nightTagCaffeineLate => 'Późna kofeina';

  @override
  String get nightTagAlcohol => 'Alkohol';

  @override
  String get nightTagLateMeal => 'Późny posiłek';

  @override
  String get nightTagExercise => 'Ćwiczenia';

  @override
  String get nightTagStress => 'Stres';

  @override
  String get nightTagScreenInBed => 'Ekran w łóżku';

  @override
  String get nightTagNap => 'Drzemka';

  @override
  String get nightTagUnwell => 'Złe samopoczucie';

  @override
  String get nightTargetsReadFailed =>
      'Nie udało się odczytać twoich celów snu.';

  @override
  String get nightTargetsSaveFailed =>
      'Nie udało się zapisać twoich celów snu.';

  @override
  String get nightSettingsSection => 'Sen';

  @override
  String get nightSleepGoal => 'Cel snu';

  @override
  String get nightWakeUpBy => 'Pobudka do';

  @override
  String nightWakeOutOfRange(String earliest, String latest) {
    return 'Pobudka musi być między $earliest a $latest.';
  }

  @override
  String nightGoalTooLong(String longest) {
    return 'Cel snu może wynosić najwyżej $longest.';
  }

  @override
  String get nightBed => 'Pora snu';

  @override
  String get nightBedSubtitle => 'Z twojego celu i okna budzenia';

  @override
  String get nightSave => 'Zapisz';

  @override
  String nightActivityWakeUpBy(String time) {
    return 'Pobudka do $time';
  }

  @override
  String nightActivitySmartFrom(String time) {
    return 'Budzenie od $time';
  }

  @override
  String get nightActivitySnoozed => 'Drzemka';

  @override
  String nightActivityRingsAgainAt(String time) {
    return 'Zadzwoni znowu o $time';
  }

  @override
  String get nightActivityGoodMorning => 'Dzień dobry';

  @override
  String nightActivityWakeUpByRangAt(String wake, String rang) {
    return 'Pobudka do $wake · dzwonił o $rang';
  }

  @override
  String get nightActivityTapToEnd => 'Dotknij, by zakończyć noc';

  @override
  String nightActivitySnooze(String duration) {
    return 'Drzemka $duration';
  }

  @override
  String get nightActivityStop => 'Wyłącz';

  @override
  String get onboardingContinue => 'Dalej';

  @override
  String get onboardingNotNow => 'Nie teraz';

  @override
  String get onboardingTryAgain => 'Spróbuj ponownie';

  @override
  String get onboardingSave => 'Zapisz';

  @override
  String get onboardingBack => 'Wróć';

  @override
  String get onboardingHaveAccount => 'Mam już konto';

  @override
  String onboardingSystemAsksNext(String system) {
    return 'Teraz zapyta $system.';
  }

  @override
  String get onboardingStoreAppleHealth => 'Apple Health';

  @override
  String get onboardingStoreHealthApp => 'Zdrowie';

  @override
  String get onboardingStoreHealthConnect => 'Health Connect';

  @override
  String get onboardingFinishSignInFailed =>
      'Nie udało się dokończyć logowania.';

  @override
  String get onboardingWelcomeTitle => 'Sen, mierzony łagodnie';

  @override
  String get onboardingWelcomeBody =>
      'Puff pozna twoje noce razem z tobą. Kilka pytań i zaczynasz już dziś.';

  @override
  String get onboardingWelcomeStart => 'Zaczynamy';

  @override
  String get onboardingReasonsTitle => 'Co cię tu sprowadza?';

  @override
  String get onboardingReasonsSubtitle =>
      'Wybierz wszystko, co pasuje. Na tej podstawie powstanie twój plan.';

  @override
  String get onboardingReasonFallingAsleep => 'Zasypianie';

  @override
  String get onboardingReasonSleepingThrough => 'Przesypianie nocy';

  @override
  String get onboardingReasonWakingRested => 'Wypoczęta pobudka';

  @override
  String get onboardingReasonUnderstandingSleep => 'Zrozumienie snu';

  @override
  String get onboardingReasonSnoring => 'Chrapanie';

  @override
  String get onboardingFactorsTitle => 'Co wpływa na twój sen?';

  @override
  String get onboardingFactorsSubtitle =>
      'Wybierz, co dotyczy ciebie. Od tego zależą porady i to, czego słucha Puff.';

  @override
  String get onboardingFactorStress => 'Stres';

  @override
  String get onboardingFactorSnoring => 'Chrapanie';

  @override
  String get onboardingFactorLateScreens => 'Ekrany do późna';

  @override
  String get onboardingFactorIrregularSchedule => 'Nieregularny rytm';

  @override
  String get onboardingFactorRacingThoughts => 'Gonitwa myśli';

  @override
  String get onboardingFactorTemperature => 'Temperatura';

  @override
  String get onboardingFactorPartner => 'Partner';

  @override
  String get onboardingFactorChildren => 'Dzieci';

  @override
  String get onboardingFactorPet => 'Zwierzę';

  @override
  String get onboardingFactorNoise => 'Hałas';

  @override
  String get onboardingFactorBathroomBreaks => 'Wizyty w toalecie';

  @override
  String get onboardingFactorCaffeine => 'Kofeina';

  @override
  String get onboardingFactorAlcohol => 'Alkohol';

  @override
  String get onboardingSexTitle => 'Jaka jest twoja płeć?';

  @override
  String get onboardingSexSubtitle =>
      'Sen zmienia się inaczej w ciągu życia. To tylko dostraja twoje wnioski.';

  @override
  String get onboardingSexFemale => 'Kobieta';

  @override
  String get onboardingSexMale => 'Mężczyzna';

  @override
  String get onboardingSexNotSaid => 'Wolę nie mówić';

  @override
  String get onboardingAgeTitle => 'Ile masz lat?';

  @override
  String get onboardingAgeSubtitle => 'Potrzeba snu zmienia się z wiekiem.';

  @override
  String onboardingAgeUnit(int age) {
    String _temp0 = intl.Intl.pluralLogic(
      age,
      locale: localeName,
      other: 'roku',
      many: 'lat',
      few: 'lata',
      one: 'rok',
    );
    return '$_temp0';
  }

  @override
  String get onboardingAgeNotSaid => 'Wolę nie mówić';

  @override
  String get onboardingConsentTitle => 'Twoje dane o śnie';

  @override
  String get onboardingConsentProcessTitle => 'Co przetwarzamy';

  @override
  String onboardingConsentProcessBody(String store) {
    return 'Jak się ruszasz i jak brzmi twój pokój w nocy, twoje odpowiedzi oraz, jeśli zezwolisz, $store.';
  }

  @override
  String get onboardingConsentWhereTitle => 'Dokąd trafiają';

  @override
  String get onboardingConsentWhereBody =>
      'Każda noc trafia do kopii na twoim koncie i pomaga trenować model snu GoodNight. Do trenowania trafiają też krótkie nagrania nocnych dźwięków, nawet gdy wyłączysz „Zapis nagrań”, oraz notatki techniczne, np. kiedy aplikacja była otwarta lub odtwarzała dźwięk, przerwania takie jak połączenia i głośność telefonu.';

  @override
  String get onboardingConsentAnalyticsTitle =>
      'Statystyki użycia i raporty awarii są włączone';

  @override
  String onboardingConsentAnalyticsBody(String store) {
    return 'Powiązane z losowym ID, nie z imieniem. Zgoda dodaje też wyniki nocy mierzonych przez telefon i źródło każdej nocy, nigdy wartości z $store ani nagrania. Możesz je wyłączyć w Ustawieniach.';
  }

  @override
  String get onboardingConsentAgree => 'Zgadzam się i dalej';

  @override
  String get onboardingConsentPolicy => 'Przeczytaj politykę prywatności';

  @override
  String get onboardingConsentReadOn => 'Czytaj dalej';

  @override
  String get onboardingConsentNotReady =>
      'Jeszcze nie? Twoje odpowiedzi zostaną na tym telefonie, dopóki się nie zgodzisz.';

  @override
  String get onboardingConsentFailed =>
      'Nie udało się zapisać zgody. Spróbuj ponownie.';

  @override
  String get onboardingHealthPastTitle => 'Twoje minione noce';

  @override
  String onboardingHealthPastBody(String store) {
    return 'GoodNight odczyta noce, które ma już $store, więc twój plan od nich zacznie.';
  }

  @override
  String get onboardingHealthStagesTitle => 'Fazy z zegarka';

  @override
  String get onboardingHealthStagesBodyApple =>
      'Śpij z Apple Watch, a dołączą jego fazy i tętno.';

  @override
  String get onboardingHealthStagesBodyAndroid =>
      'Śpij z zegarkiem lub opaską, a dołączą ich fazy i tętno.';

  @override
  String get onboardingHealthReadOnlyTitle => 'Tylko odczyt';

  @override
  String get onboardingHealthReadOnlyBody =>
      'Bez zegarka? GoodNight działa i bez niego.';

  @override
  String onboardingHealthAllow(String store) {
    return 'Zezwól na $store';
  }

  @override
  String get onboardingSleepSoFarTitle => 'Twój dotychczasowy sen';

  @override
  String onboardingSleepSoFarSubtitle(String store) {
    return 'Z $store. Dotknij godziny, by ją zmienić.';
  }

  @override
  String get onboardingSleepSoFarConfirm => 'Zgadza się';

  @override
  String get onboardingUsualSleepTitle => 'Kiedy zwykle śpisz?';

  @override
  String get onboardingUsualSleepSubtitle =>
      'Możesz je zmienić w każdej chwili.';

  @override
  String onboardingNoHistory(String store) {
    return 'Brak jeszcze historii snu z $store, więc zacznij od swoich zwykłych godzin.';
  }

  @override
  String get onboardingBedTime => 'Pora snu';

  @override
  String get onboardingWakeTime => 'Pobudka';

  @override
  String onboardingGoalLine(String goal) {
    return '$goal snu · twój cel';
  }

  @override
  String get onboardingGoalNote => 'Możesz go zmienić w Ustawieniach.';

  @override
  String onboardingHealthNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Twoje ostatnie $count nocy',
      many: 'Twoje ostatnie $count nocy',
      few: 'Twoje ostatnie $count noce',
      one: 'Twoja ostatnia noc',
    );
    return '$_temp0';
  }

  @override
  String onboardingHealthSource(String store, String source) {
    return '$store · $source';
  }

  @override
  String get onboardingInBedOnAverage => 'średnio w łóżku';

  @override
  String get onboardingUsualBedTime => 'Zwykła pora snu';

  @override
  String get onboardingUsualWakeTime => 'Zwykła pobudka';

  @override
  String onboardingChartNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ostatnie $count nocy',
      many: 'Ostatnie $count nocy',
      few: 'Ostatnie $count noce',
      one: 'Ostatnia noc',
    );
    return '$_temp0';
  }

  @override
  String onboardingChartSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pory snu i pobudki z ostatnich $count nocy',
      many: 'Pory snu i pobudki z ostatnich $count nocy',
      few: 'Pory snu i pobudki z ostatnich $count nocy',
      one: 'Pory snu i pobudki z ostatniej nocy',
    );
    return '$_temp0';
  }

  @override
  String onboardingHealthSays(String time) {
    return 'Dane zdrowotne: $time. Wybierz, co się zgadza.';
  }

  @override
  String onboardingTimeSemantics(String label, String time) {
    return '$label, $time';
  }

  @override
  String get onboardingWatchTitle => 'Śpisz z zegarkiem?';

  @override
  String onboardingWatchSubtitle(String store) {
    return 'GoodNight odczyta go z $store.';
  }

  @override
  String get onboardingWatchPhoneOnly => 'Nie, tylko telefon';

  @override
  String get onboardingWatchApple => 'Apple Watch';

  @override
  String get onboardingWatchOther => 'Inny zegarek lub opaska';

  @override
  String get onboardingWatchAny => 'Zegarek lub opaska';

  @override
  String get onboardingWatchNote =>
      'Z zegarkiem fazy pochodzą z niego, a dźwięki z telefonu.';

  @override
  String get onboardingTourMorningTitle => 'Co rano szybka powtórka';

  @override
  String get onboardingTourMorningBody =>
      'Twoja noc odtwarza się w kilka sekund, potem pojawia się raport.';

  @override
  String get onboardingListeningFailed => 'Nie udało się posłuchać pokoju.';

  @override
  String get onboardingListeningTitle => 'Posłuchajmy twojego pokoju';

  @override
  String get onboardingListeningTryIt =>
      'Spróbuj: powiedz coś albo klaśnij. Patrz, jak rośnie poziom.';

  @override
  String get onboardingListeningAllow => 'Zezwól na mikrofon';

  @override
  String get onboardingListeningRefusedTitle =>
      'Puff nie słyszy twojego pokoju';

  @override
  String get onboardingListeningRefusedBody =>
      'Bez mikrofonu telefon nie usłyszy twoich nocy. Możesz zezwolić później w Ustawieniach.';

  @override
  String get onboardingListeningPrompt =>
      'Zakaszl, powiedz coś lub zrób hałas.';

  @override
  String get onboardingRoomLevelUnknown => 'Poziom w pokoju nieznany';

  @override
  String onboardingRoomLevel(int level) {
    String _temp0 = intl.Intl.pluralLogic(
      level,
      locale: localeName,
      other: 'Poziom w pokoju $level decybela',
      many: 'Poziom w pokoju $level decybeli',
      few: 'Poziom w pokoju $level decybele',
      one: 'Poziom w pokoju 1 decybel',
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
  String get onboardingOpenSettings => 'Otwórz Ustawienia';

  @override
  String onboardingRoomRests(int level) {
    return 'Twój pokój w spoczynku: $level dB';
  }

  @override
  String get onboardingRoomRestsNote =>
      'W nocy Puff notuje to, co głośniejsze.';

  @override
  String get onboardingAlarmSaveFailed => 'Nie udało się zapisać budzika.';

  @override
  String get onboardingWakeUpBy => 'Pobudka do';

  @override
  String onboardingWakeUpBySemantics(String time) {
    return 'Pobudka do $time';
  }

  @override
  String get onboardingWindowOff => 'Wył.';

  @override
  String onboardingAlarmAtWake(String wake) {
    return 'O $wake, nawet w głębokim śnie.';
  }

  @override
  String onboardingAlarmBetween(String from, String wake) {
    return 'Między $from a $wake, w chwili najpłytszego snu.';
  }

  @override
  String onboardingBedStays(String bed, String goal) {
    return 'Pora snu zostaje o $bed, by dać ci $goal.';
  }

  @override
  String onboardingBedMoves(String bed, String goal) {
    return 'Pora snu przesuwa się na $bed, by wciąż dać ci $goal.';
  }

  @override
  String onboardingNeverAfter(String wake) {
    return 'Nigdy po $wake.';
  }

  @override
  String get onboardingSetAlarm => 'Ustaw budzik';

  @override
  String get onboardingWakeSheetMessage =>
      'Inteligentne budzenie może zadzwonić wcześniej, nigdy później.';

  @override
  String onboardingWakeOutOfRange(String earliest, String latest) {
    return 'Pobudka musi być między $earliest a $latest.';
  }

  @override
  String onboardingBedOutOfRange(String earliest, String latest) {
    return 'Pora snu musi być między $earliest a $latest.';
  }

  @override
  String get onboardingFirstMixTitle => 'To właśnie grało w tle.';

  @override
  String get onboardingFirstMixBody =>
      'Ustaw po swojemu: przeciągnij dźwięk do środka lub na zewnątrz, dotknij go, by ustawić głośność. Słyszysz to od razu, a zapisze się jako twój pierwszy miks.';

  @override
  String get onboardingNudgeOff => 'Przypomnienie wyłączone';

  @override
  String get onboardingNudgeTitle => 'Przypomnienie przed snem';

  @override
  String onboardingNudgeNoteTitle(String time) {
    return 'Cicha notka o $time';
  }

  @override
  String onboardingNudgeLeadHalfHour(String bed) {
    return 'Pół godziny przed snem o $bed.';
  }

  @override
  String onboardingNudgeLeadHour(String bed) {
    return 'Godzinę przed snem o $bed.';
  }

  @override
  String onboardingNudgeLeadMinutes(int minutes, String bed) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minuty przed snem o $bed.',
      many: '$minutes minut przed snem o $bed.',
      few: '$minutes minuty przed snem o $bed.',
      one: '1 minutę przed snem o $bed.',
    );
    return '$_temp0';
  }

  @override
  String get onboardingNudgeOnlyTitle => 'Tylko to jedno';

  @override
  String get onboardingNudgeOnlyBody =>
      'Bez nowości i ofert. Tylko ustawione przypomnienie.';

  @override
  String get onboardingNudgeChangeTitle => 'Ty decydujesz';

  @override
  String get onboardingNudgeChangeBody =>
      'Przesuń je lub wyłącz w każdej chwili w Ustawieniach.';

  @override
  String get onboardingNudgeAllow => 'Zezwól na powiadomienia';

  @override
  String get onboardingNudgeDeclined =>
      'Na razie bez przypomnień. Włącz je w każdej chwili w Ustawienia › Powiadomienia.';

  @override
  String get onboardingNudgeOffTitle => 'Powiadomienia są wyłączone';

  @override
  String onboardingNudgeOffBody(String system, String time) {
    return 'Wyłączono je przy budziku. Włącz je w Ustawieniach systemu $system, a przypomnienie przyjdzie o $time.';
  }

  @override
  String get onboardingNudgeTurnOn => 'Włącz';

  @override
  String get onboardingLocationRealTitle => 'Prawdziwe niebo';

  @override
  String get onboardingLocationRealBody =>
      'Wieczorna scena gaśnie z twoim zachodem słońca i budzi się z twoim wschodem.';

  @override
  String get onboardingLocationMorningTitle => 'Poranne światło';

  @override
  String get onboardingLocationMorningBody =>
      'Każdy poranek mówi, kiedy wstaje słońce, by łapać dzienne światło wcześnie.';

  @override
  String get onboardingLocationSeasonsTitle => 'Twoje pory roku';

  @override
  String get onboardingLocationSeasonsBody =>
      'Wnioski zestawiają długość twoich dni z twoim snem.';

  @override
  String get onboardingLocationFromZone => 'Wg strefy czasowej';

  @override
  String get onboardingLocationTitle => 'Twoje własne niebo';

  @override
  String get onboardingLocationAllow => 'Zezwól na lokalizację';

  @override
  String onboardingLocationPrivacy(String system) {
    return 'Tylko przybliżone położenie, które zostaje na tym telefonie. Teraz zapyta $system.';
  }

  @override
  String get onboardingLocationRefused =>
      'To też dobrze. Ustawienia › Wschód i zachód mogą później użyć lokalizacji.';

  @override
  String onboardingLocationRefusedCity(String city) {
    return 'To też dobrze. Wschód i zachód słońca wyznaczy twoja strefa czasowa, $city. Ustawienia › Wschód i zachód mogą później użyć lokalizacji.';
  }

  @override
  String onboardingLocationSkyLabel(String month, String dayLength) {
    return '$month · $dayLength';
  }

  @override
  String get onboardingBuildingTitle => 'Tworzymy twój plan';

  @override
  String get onboardingBuildingBody => 'Z twoich odpowiedzi, krok po kroku.';

  @override
  String get onboardingSeeMyPlan => 'Zobacz mój plan';

  @override
  String onboardingPlanTargets(String wake, String goal) {
    return 'Pobudka $wake, $goal snu';
  }

  @override
  String onboardingPlanTargetsResult(String bed, String lightsOut) {
    return 'do łóżka o $bed, światło zgaszone do $lightsOut';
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
      other: 'jeszcze $count',
      many: 'jeszcze $count',
      few: 'jeszcze $count',
      one: 'jeszcze 1',
    );
    return '$first, $second, $third i $_temp0';
  }

  @override
  String onboardingPlanConcernsResult(int count, String countWord) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'raport śledzi wszystkie $countWord',
      many: 'raport śledzi wszystkich $countWord',
      few: 'raport śledzi wszystkie $countWord',
      two: 'raport śledzi oba',
      one: 'raport to śledzi',
    );
    return '$_temp0';
  }

  @override
  String onboardingPlanCountWord(String count) {
    String _temp0 = intl.Intl.selectLogic(count, {
      '3': 'trzy',
      '4': 'cztery',
      '5': 'pięć',
      '6': 'sześć',
      '7': 'siedem',
      '8': 'osiem',
      '9': 'dziewięć',
      '10': 'dziesięć',
      'other': '$count',
    });
    return '$_temp0';
  }

  @override
  String onboardingPlanRoomResult(int level) {
    return 'Puff notuje dźwięki powyżej $level dB';
  }

  @override
  String onboardingPlanWatch(int count, String source) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$source, ostatnie $count nocy',
      many: '$source, ostatnie $count nocy',
      few: '$source, ostatnie $count noce',
      one: '$source, ostatnia noc',
    );
    return '$_temp0';
  }

  @override
  String onboardingPlanWatchAverage(String asleep) {
    return 'średnio $asleep';
  }

  @override
  String onboardingPlanWatchAverageGain(String asleep, String gain) {
    return 'średnio $asleep · do zyskania $gain';
  }

  @override
  String onboardingPlanSunrise(String time) {
    return 'Wschód słońca u ciebie: $time';
  }

  @override
  String onboardingPlanSmartWindow(String from, String wake) {
    return 'okno budzenia $from – $wake';
  }

  @override
  String onboardingPlanWakeAt(String wake) {
    return 'pobudka o $wake';
  }

  @override
  String get onboardingConcernFallingAsleep => 'zasypianie';

  @override
  String get onboardingConcernWakingAtNight => 'budzenie się w nocy';

  @override
  String get onboardingConcernWakingTired => 'zmęczenie rano';

  @override
  String get onboardingConcernSnoring => 'chrapanie';

  @override
  String get onboardingConcernUnderstandingSleep => 'zrozumienie swojego snu';

  @override
  String get onboardingConcernStress => 'stres';

  @override
  String get onboardingConcernLateScreens => 'ekrany do późna';

  @override
  String get onboardingConcernIrregularSchedule => 'nieregularny rytm';

  @override
  String get onboardingConcernRacingThoughts => 'gonitwa myśli';

  @override
  String get onboardingConcernTemperature => 'temperatura w pokoju';

  @override
  String get onboardingConcernPartner => 'partner';

  @override
  String get onboardingConcernChildren => 'dzieci';

  @override
  String get onboardingConcernPet => 'zwierzę';

  @override
  String get onboardingConcernNoise => 'hałas';

  @override
  String get onboardingConcernBathroomBreaks => 'wizyty w toalecie';

  @override
  String get onboardingConcernCaffeine => 'późna kofeina';

  @override
  String get onboardingConcernAlcohol => 'alkohol';

  @override
  String get onboardingSummaryChapter => 'ROZDZIAŁ 3 · TWÓJ PLAN';

  @override
  String get onboardingSummaryTitle => 'Twój plan';

  @override
  String onboardingSummaryReminder(String time) {
    return 'Przypomnienie o śnie o $time';
  }

  @override
  String get onboardingStagesApple => 'Fazy z twojego Apple Watch';

  @override
  String get onboardingStagesWatch => 'Fazy z twojego zegarka';

  @override
  String get onboardingSoundsPhone => 'Dźwięki z telefonu';

  @override
  String get onboardingMovementPhone => 'Ruch z telefonu na materacu';

  @override
  String get onboardingJournalNights => 'Noce dodane w Dzienniku';

  @override
  String get onboardingJournalMicOff =>
      'Mikrofon jest wyłączony, więc telefon nie mierzy';

  @override
  String get onboardingEveryNight => 'Co noc';

  @override
  String onboardingGoalPerNight(String goal) {
    return '$goal na noc';
  }

  @override
  String onboardingSmartFrom(String time) {
    return 'Budzenie od $time';
  }

  @override
  String get onboardingSignInFailed => 'Nie udało się zalogować.';

  @override
  String get onboardingSignInTitle => 'Zachowaj swoje noce';

  @override
  String get onboardingSignInBody =>
      'Twoje noce i subskrypcja zostają z twoim kontem, na tym telefonie i następnym.';

  @override
  String get onboardingSignInApple => 'Zaloguj się przez Apple';

  @override
  String get onboardingSignInGoogle => 'Kontynuuj z Google';

  @override
  String get onboardingSignInEmail => 'Kontynuuj z e-mailem';

  @override
  String get onboardingSoundsGathering => 'Zbieramy dźwięki nocy';

  @override
  String get onboardingSoundsOfflineTitle => 'Dźwięki wymagają połączenia';

  @override
  String get onboardingSoundsFailedTitle => 'Nie udało się wczytać dźwięków';

  @override
  String get onboardingSoundsOfflineBody =>
      'GoodNight pobiera swoje dźwięki nocy raz. Potem grają offline.';

  @override
  String get onboardingSoundsFailedBody =>
      'GoodNight za chwilę sam spróbuje ponownie.';

  @override
  String onboardingTrialTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pierwszych $count nocy jest za darmo',
      many: 'Pierwszych $count nocy jest za darmo',
      few: 'Pierwsze $count noce są za darmo',
      one: 'Pierwsza noc jest za darmo',
    );
    return '$_temp0';
  }

  @override
  String get onboardingTrialTonight => 'Dziś w nocy';

  @override
  String onboardingTrialNight(int night) {
    return 'Noc $night';
  }

  @override
  String get onboardingTrialOpensTitle => 'Dziś w nocy: wszystko się otwiera';

  @override
  String get onboardingTrialOpensLine => 'Dziś nic nie płacisz.';

  @override
  String onboardingTrialReminderTitle(int night) {
    return 'Noc $night: przypomnimy ci';
  }

  @override
  String get onboardingTrialReminderLine => 'Wiadomość dwa dni przed końcem.';

  @override
  String get onboardingTrialCheckDate => 'Sprawdź datę w Ustawieniach.';

  @override
  String onboardingTrialPlanTitle(int night) {
    return 'Po nocy $night: zaczyna się twój plan';
  }

  @override
  String get onboardingTrialPlanLine =>
      'Anuluj w dowolnym momencie wcześniej, a nic nie zostanie pobrane.';

  @override
  String onboardingTrialTryFor(String price) {
    return 'Wypróbuj za $price';
  }

  @override
  String onboardingTrialNightsLabel(int count, int reminder) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count darmowej nocy od dziś, z przypomnieniem w noc $reminder.',
      many: '$count darmowych nocy od dziś, z przypomnieniem w noc $reminder.',
      few: '$count darmowe noce od dziś, z przypomnieniem w noc $reminder.',
      one: '1 darmowa noc od dziś, z przypomnieniem w noc $reminder.',
    );
    return '$_temp0';
  }

  @override
  String onboardingTrialNightsLabelNoReminder(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count darmowej nocy od dziś.',
      many: '$count darmowych nocy od dziś.',
      few: '$count darmowe noce od dziś.',
      one: '1 darmowa noc od dziś.',
    );
    return '$_temp0';
  }

  @override
  String get reminderChannelName => 'Przypomnienie o śnie';

  @override
  String get reminderChannelDescription => 'Notka przed twoją porą snu.';

  @override
  String get reminderNotificationTitle => 'Czas się wyciszyć';

  @override
  String reminderNotificationBody(String time, String goal) {
    return 'Sen o $time utrzyma twój cel $goal.';
  }

  @override
  String get reminderUnreadable =>
      'Nie udało się odczytać przypomnienia. Pokazujemy domyślne.';

  @override
  String get reminderNotSaved => 'Nie udało się zapisać przypomnienia.';

  @override
  String get reminderSection => 'Powiadomienia';

  @override
  String get reminderTitle => 'Przypomnienie o śnie';

  @override
  String get reminderOff => 'Wył.';

  @override
  String get reminderNotificationsOff =>
      'Powiadomienia są wyłączone: przypomnienie się nie pokaże.';

  @override
  String reminderSheetMessage(String time) {
    return 'Przed snem o $time, wg pory pobudki i celu snu.';
  }

  @override
  String reminderAt(String time) {
    return 'O $time';
  }

  @override
  String get reminderRemindMe => 'Przypomnij mi';

  @override
  String reminderLeadBefore(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min przed',
      many: '$minutes min przed',
      few: '$minutes min przed',
      one: '1 min przed',
    );
    return '$_temp0';
  }

  @override
  String get reminderRefusedTitle => 'Powiadomienia są wyłączone';

  @override
  String reminderRefusedMessage(String system) {
    return 'Przypomnienie jest włączone, ale $system go nie pokaże, dopóki nie zezwolisz na powiadomienia.';
  }

  @override
  String get reminderTurnOn => 'Włącz';

  @override
  String get reminderNotNow => 'Nie teraz';

  @override
  String get reviewTitle => 'Podoba ci się GoodNight?';

  @override
  String get reviewMessage => 'Twoja odpowiedź pomoże nam być lepszymi.';

  @override
  String get reviewYes => 'Tak!';

  @override
  String get reviewNo => 'Nie bardzo';

  @override
  String get reviewClose => 'Zamknij';

  @override
  String get reviewThanksTitle => 'Dzięki, że nam mówisz';

  @override
  String get reviewThanksMessage =>
      'Napisz, co poprawić, a przyjrzymy się temu.';

  @override
  String get reviewWriteToUs => 'Napisz do nas';

  @override
  String get soundsSettingsUnreadable =>
      'Nie udało się odczytać Zapisu nagrań. Pokazujemy domyślne.';

  @override
  String get soundsSettingsNotSaved =>
      'Nie udało się zapisać ustawienia Zapis nagrań.';

  @override
  String get soundsSettingsSection => 'Dźwięki nocy';

  @override
  String get soundsSaveClips => 'Zapis nagrań';

  @override
  String get soundsSaveClipsSubtitle =>
      'Tak czy inaczej dźwięki są notowane, a nagrania wysyłane do trenowania GoodNight';

  @override
  String get soundsQuestionsTitle => 'Pomóż Puffowi się uczyć';

  @override
  String soundsQuestionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nie jesteśmy pewni $count dźwięków.',
      many: 'Nie jesteśmy pewni $count dźwięków.',
      few: 'Nie jesteśmy pewni trzech dźwięków.',
      two: 'Nie jesteśmy pewni dwóch dźwięków.',
      one: 'Nie jesteśmy pewni jednego dźwięku.',
    );
    return '$_temp0';
  }

  @override
  String get soundsStopClip => 'Zatrzymaj nagranie';

  @override
  String get soundsPlayClip => 'Odtwórz nagranie';

  @override
  String get soundsQuestionsThanks => 'Dzięki! To pomaga Puffowi się uczyć.';

  @override
  String get soundsYes => 'Tak';

  @override
  String get soundsNo => 'Nie';

  @override
  String get soundsWhatWasIt => 'Co to było?';

  @override
  String get soundsSomethingElse => 'Coś innego';

  @override
  String get soundsAskSnoring => 'Czy to było chrapanie?';

  @override
  String get soundsAskCough => 'Czy to był kaszel?';

  @override
  String get soundsAskSpeech => 'Czy to była mowa?';

  @override
  String get soundsAskNoise => 'Czy to był głośny hałas?';

  @override
  String get soundsKindSnoring => 'Chrapanie';

  @override
  String get soundsKindCough => 'Kaszel';

  @override
  String get soundsKindSpeech => 'Mowa';

  @override
  String get soundsKindNoise => 'Głośny hałas';

  @override
  String soundsSeconds(int seconds) {
    return '$seconds s';
  }

  @override
  String soundsGroupLine(String kind, String amount) {
    return '$kind · $amount';
  }

  @override
  String soundsGroupLineUnknown(String kind, String amount) {
    return '$kind · $amount · rodzaj nieznany';
  }

  @override
  String get soundsChipAll => 'Wszystko';

  @override
  String get soundsChipNoise => 'Hałas';

  @override
  String get soundsNoClipsSnoring => 'Brak nagrań chrapania.';

  @override
  String get soundsNoClipsCough => 'Brak nagrań kaszlu.';

  @override
  String get soundsNoClipsSpeech => 'Brak nagrań mowy.';

  @override
  String get soundsNoClipsNoise => 'Brak nagrań hałasu.';

  @override
  String get soundsNoneSnoring => 'Nie słychać było chrapania.';

  @override
  String get soundsNoneCough => 'Nie słychać było kaszlu.';

  @override
  String get soundsNoneSpeech => 'Nie słychać było mowy.';

  @override
  String get soundsNoneNoise => 'Nie słychać było głośnych hałasów.';

  @override
  String soundsSpan(String from, String to) {
    return '$from–$to';
  }

  @override
  String get soundsPageTitle => 'Dźwięki nocy';

  @override
  String get soundsDeleteFailed =>
      'Nie udało się usunąć nagrania. Spróbuj ponownie.';

  @override
  String get soundsNightGoneTitle => 'Tej nocy już nie ma';

  @override
  String get soundsNightGoneMessage => 'Mogła zostać usunięta.';

  @override
  String get soundsBack => 'Wróć';

  @override
  String get soundsNightFailedTitle => 'Nie udało się otworzyć nocy';

  @override
  String get soundsNightFailedMessage => 'Wróć i spróbuj ponownie.';

  @override
  String soundsHeaderClips(String night, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$night · $count nagrania',
      many: '$night · $count nagrań',
      few: '$night · $count nagrania',
      one: '$night · 1 nagranie',
    );
    return '$_temp0';
  }

  @override
  String soundsHeaderSounds(String night, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$night · $count dźwięku',
      many: '$night · $count dźwięków',
      few: '$night · $count dźwięki',
      one: '$night · 1 dźwięk',
    );
    return '$_temp0';
  }

  @override
  String get soundsClipsOff =>
      '„Zapis nagrań” jest wyłączony, więc tych dźwięków nie można odtworzyć.';

  @override
  String get soundsSettingsLink => 'Ustawienia';

  @override
  String soundsMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Jeszcze $count dźwięku.',
      many: 'Jeszcze $count dźwięków.',
      few: 'Jeszcze $count dźwięki.',
      one: 'Jeszcze 1 dźwięk.',
    );
    return '$_temp0';
  }

  @override
  String get soundsPlay => 'Odtwórz';

  @override
  String get soundsDelete => 'Usuń';

  @override
  String soundsDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Usunięto $count dźwięku',
      many: 'Usunięto $count dźwięków',
      few: 'Usunięto $count dźwięki',
      one: 'Usunięto nagranie',
    );
    return '$_temp0';
  }

  @override
  String get soundsUndo => 'Cofnij';

  @override
  String soundsClipPlace(String time, int index, int total) {
    return '$time · $index z $total';
  }

  @override
  String get soundsClipNotPlayed => 'Nie udało się odtworzyć nagrania.';

  @override
  String soundsDeleteSounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Usuń $count dźwięku',
      many: 'Usuń $count dźwięków',
      few: 'Usuń $count dźwięki',
      one: 'Usuń',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardTitle => 'Dźwięki';

  @override
  String soundsCardShaded(String spans) {
    return 'Zacieniowane: grały twoje dźwięki, $spans.';
  }

  @override
  String soundsCardPlayedSpan(String from, String to) {
    return '$from – $to';
  }

  @override
  String get soundsCardAllNight =>
      'Twoje dźwięki grały całą noc, więc nie nasłuchiwaliśmy dźwięków nocy.';

  @override
  String get soundsCardListen => 'Posłuchaj nocy';

  @override
  String get soundsCardSee => 'Zobacz dźwięki nocy';

  @override
  String soundsCardClips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nagrania',
      many: '$count nagrań',
      few: '$count nagrania',
      one: '1 nagranie',
    );
    return '$_temp0';
  }

  @override
  String soundsCardSounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dźwięku',
      many: '$count dźwięków',
      few: '$count dźwięki',
      one: '1 dźwięk',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardNone => 'Brak';

  @override
  String get soundsCardWearable =>
      'Aby usłyszeć chrapanie i mowę, zacznij noc na karcie Dziś z telefonem na łóżku.';

  @override
  String get soundsCardQuiet => 'Cicha noc. Bez chrapania, kaszlu i mowy.';

  @override
  String get soundsCardSnoring => 'Chrapanie';

  @override
  String soundsCardCoughs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kaszlnięcia',
      many: 'Kaszlnięć',
      few: 'Kaszlnięcia',
      one: 'Kaszel',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardTalking => 'Mowa';

  @override
  String soundsCardNoises(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Głośnego hałasu',
      many: 'Głośnych hałasów',
      few: 'Głośne hałasy',
      one: 'Głośny hałas',
    );
    return '$_temp0';
  }

  @override
  String soundsCardCount(String value, String label) {
    return '$value $label';
  }

  @override
  String get soundsActivityPause => 'Wstrzymaj';

  @override
  String get soundsActivityPlay => 'Odtwórz';

  @override
  String get soundsActivityStop => 'Zatrzymaj';

  @override
  String get soundscapeMixSaved => 'Miks zapisany.';

  @override
  String get soundscapeMixNotSaved => 'Nie udało się zapisać miksu.';

  @override
  String get soundscapeTryAgain => 'Spróbuj ponownie';

  @override
  String get soundscapeNotPlayed => 'Nie udało się odtworzyć dźwięków.';

  @override
  String soundscapeNotDownloadedNamed(String name) {
    return 'Nie udało się pobrać: $name.';
  }

  @override
  String get soundscapeNotDownloaded => 'Nie udało się pobrać dźwięków.';

  @override
  String get soundscapeGettingSounds => 'Pobieranie dźwięków';

  @override
  String get soundscapeStopSounds => 'Zatrzymaj dźwięki';

  @override
  String get soundscapePlaySounds => 'Odtwórz dźwięki';

  @override
  String get soundscapeSaveMix => 'Zapisz miks';

  @override
  String get soundscapeAllNight => 'Całą noc';

  @override
  String get soundscapeTimerTitle => 'Wyłącz dźwięki po';

  @override
  String get soundscapeAllSoundsTitle => 'Wszystkie dźwięki';

  @override
  String get soundscapeAllSoundsMessage =>
      'Dotknij dźwięku, by dodać go do miksu.';

  @override
  String get soundscapeMixFullLead => 'Twój miks jest pełny.';

  @override
  String soundscapeMixFullMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mieści $count dźwięku: usuń jeden z kręgu, by dodać inny.',
      many: 'Mieści $count dźwięków: usuń jeden z kręgu, by dodać inny.',
      few: 'Mieści $count dźwięki: usuń jeden z kręgu, by dodać inny.',
      one: 'Mieści $count dźwięk: usuń jeden z kręgu, by dodać inny.',
    );
    return '$_temp0';
  }

  @override
  String soundscapeMinutesLeft(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Zostało $minutes min',
      many: 'Zostało $minutes min',
      few: 'Zostały $minutes min',
      one: 'Została 1 min',
    );
    return '$_temp0';
  }

  @override
  String soundscapeControlLine(String title, String left) {
    return '$title · $left';
  }

  @override
  String soundscapeGetting(String title) {
    return 'Pobieranie: $title';
  }

  @override
  String soundscapePause(String title) {
    return 'Wstrzymaj: $title';
  }

  @override
  String soundscapePlay(String title) {
    return 'Odtwórz: $title';
  }

  @override
  String get soundscapeCardTitle => 'Dźwięki';

  @override
  String soundscapeCardOn(String title, String timer) {
    return 'Dźwięki: $title, $timer';
  }

  @override
  String soundscapeCardOffLabel(String title) {
    return 'Dźwięki: $title, wyłączone';
  }

  @override
  String get soundscapeCardOff => 'Wył.';

  @override
  String get soundscapeCardAllNight =>
      'Twoje dźwięki grają całą noc, więc dziś nie będziemy nasłuchiwać dźwięków nocy.';

  @override
  String get soundscapePageFailedTitle => 'Nie udało się otworzyć dźwięków';

  @override
  String get soundscapePageFailedMessage =>
      'Zamknij aplikację i otwórz ją ponownie.';

  @override
  String get soundscapePageLabel => 'DŹWIĘKI';

  @override
  String get soundscapePlaybackChannel => 'Dźwięki';

  @override
  String get soundscapePlaybackTitle => 'Twoje dźwięki grają';

  @override
  String get soundscapeSaveMixTitle => 'Zapisz miks';

  @override
  String get soundscapeSaveMixMessage => 'Nadaj swojemu miksowi nazwę.';

  @override
  String get soundscapeRenameMixTitle => 'Zmień nazwę miksu';

  @override
  String get soundscapeRenameMixMessage => 'Nadaj temu miksowi nową nazwę.';

  @override
  String get soundscapeMixNameLabel => 'Nazwa';

  @override
  String get soundscapeMixNameSave => 'Zapisz';

  @override
  String get soundscapeMixRename => 'Zmień nazwę';

  @override
  String get soundscapeMixDelete => 'Usuń';

  @override
  String get soundscapeMixDeleted => 'Miks usunięty.';

  @override
  String get soundscapeUndo => 'Cofnij';

  @override
  String get soundscapeMixNotDeleted => 'Nie udało się usunąć miksu.';

  @override
  String soundscapeMixesFull(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Masz $count zapisanego miksu. Usuń jeden, by zapisać inny.',
      many: 'Masz $count zapisanych miksów. Usuń jeden, by zapisać inny.',
      few: 'Masz $count zapisane miksy. Usuń jeden, by zapisać inny.',
      one: 'Masz $count zapisany miks. Usuń go, by zapisać inny.',
    );
    return '$_temp0';
  }

  @override
  String get soundscapeMixOptionsHint => 'Zmień nazwę lub usuń';

  @override
  String get subscriptionPlanMonthly => 'Miesięczny';

  @override
  String get subscriptionPlanYearly => 'Roczny';

  @override
  String get subscriptionPlanLifetime => 'Dożywotni';

  @override
  String subscriptionPerMonth(String price) {
    return '$price/mies.';
  }

  @override
  String subscriptionPerYear(String price) {
    return '$price/rok';
  }

  @override
  String get subscriptionTitle => 'Odblokuj GoodNight';

  @override
  String get subscriptionTitleTrial => 'Wypróbuj GoodNight za darmo';

  @override
  String get subscriptionSubscribe => 'Subskrybuj';

  @override
  String subscriptionTryFor(String price) {
    return 'Wypróbuj za $price';
  }

  @override
  String subscriptionTermsMonthly(String price) {
    return '$price. Odnawia się co miesiąc do anulowania.';
  }

  @override
  String subscriptionTermsYearly(String price) {
    return '$price. Odnawia się co rok do anulowania.';
  }

  @override
  String subscriptionTermsTrialMonthly(String trial, String price) {
    return '$trial za darmo, potem $price. Odnawia się co miesiąc do anulowania.';
  }

  @override
  String subscriptionTermsTrialYearly(String trial, String price) {
    return '$trial za darmo, potem $price. Odnawia się co rok do anulowania.';
  }

  @override
  String subscriptionDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dnia',
      many: '$count dni',
      few: '$count dni',
      one: '1 dzień',
    );
    return '$_temp0';
  }

  @override
  String subscriptionWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tygodnia',
      many: '$count tygodni',
      few: '$count tygodnie',
      one: '1 tydzień',
    );
    return '$_temp0';
  }

  @override
  String subscriptionMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count miesiąca',
      many: '$count miesięcy',
      few: '$count miesiące',
      one: '1 miesiąc',
    );
    return '$_temp0';
  }

  @override
  String subscriptionYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count roku',
      many: '$count lat',
      few: '$count lata',
      one: '1 rok',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTrialChip(String trial) {
    return '$trial gratis';
  }

  @override
  String get subscriptionNoTrial => 'bez okresu próbnego';

  @override
  String get subscriptionToday => 'Dziś';

  @override
  String get subscriptionTodayFree => 'Pełny dostęp za darmo';

  @override
  String subscriptionDay(int day) {
    return 'Dzień $day';
  }

  @override
  String get subscriptionReminderLine => 'Przypomnimy dwa dni przed końcem';

  @override
  String get subscriptionCheckDate => 'Sprawdź datę w Ustawieniach';

  @override
  String subscriptionChargeLine(String price) {
    return 'Płatność $price, chyba że anulujesz';
  }

  @override
  String subscriptionTodayPaid(String price) {
    return '$price, pełny dostęp';
  }

  @override
  String get subscriptionEveryMonth => 'Co miesiąc';

  @override
  String get subscriptionEveryYear => 'Co rok';

  @override
  String subscriptionRenewsLine(String price) {
    return '$price odnawia się do anulowania';
  }

  @override
  String subscriptionNothingBefore(int day) {
    return 'Anuluj w każdej chwili. Nic nie pobierzemy przed dniem $day.';
  }

  @override
  String get subscriptionCancelInSettings =>
      'Anuluj w każdej chwili w Ustawieniach.';

  @override
  String subscriptionFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count-dniowy okres próbny',
      many: '$count-dniowy okres próbny',
      few: '$count-dniowy okres próbny',
      one: 'darmowy dzień',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count-tygodniowy okres próbny',
      many: '$count-tygodniowy okres próbny',
      few: '$count-tygodniowy okres próbny',
      one: 'darmowy tydzień',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count-miesięczny okres próbny',
      many: '$count-miesięczny okres próbny',
      few: '$count-miesięczny okres próbny',
      one: 'darmowy miesiąc',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count-letni okres próbny',
      many: '$count-letni okres próbny',
      few: '$count-letni okres próbny',
      one: 'darmowy rok',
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
    return 'Plan $trialPlan ma $trial. Plan $plan startuje dziś za $price.';
  }

  @override
  String subscriptionWinBackElsewhere(
    String trialPlan,
    String length,
    String plan,
    String price,
  ) {
    return 'Plan $trialPlan daje $length za darmo. Plan $plan startuje dziś za $price.';
  }

  @override
  String get subscriptionShieldTitle => 'Bez opłat';

  @override
  String subscriptionShieldLine(int day) {
    return 'przed dniem $day';
  }

  @override
  String get subscriptionShieldCancelTitle => 'Anuluj';

  @override
  String get subscriptionShieldCancelLine => 'w każdej chwili';

  @override
  String subscriptionShieldRemind(int day, String price, int reminder) {
    return 'Za darmo do dnia $day, potem $price, chyba że anulujesz. Przypomnimy w dniu $reminder.';
  }

  @override
  String subscriptionShieldCheckDate(int day, String price) {
    return 'Za darmo do dnia $day, potem $price, chyba że anulujesz. Sprawdź datę w Ustawieniach.';
  }

  @override
  String subscriptionShieldFree(int day, String price) {
    return 'Za darmo do dnia $day, potem $price, chyba że anulujesz.';
  }

  @override
  String subscriptionShieldMonthly(String price) {
    return '$price dziś, potem co miesiąc do anulowania.';
  }

  @override
  String subscriptionShieldYearly(String price) {
    return '$price dziś, potem co rok do anulowania.';
  }

  @override
  String get subscriptionNothingToRestore =>
      'Nie znaleziono subskrypcji do przywrócenia.';

  @override
  String get subscriptionNotEntitled =>
      'Zakup się udał, ale nie jest jeszcze aktywny. Użyj Przywróć.';

  @override
  String get subscriptionPending =>
      'Czeka na zatwierdzenie. GoodNight otworzy się po zatwierdzeniu.';

  @override
  String get subscriptionOffline =>
      'Jesteś offline. Połącz się i spróbuj ponownie.';

  @override
  String get subscriptionStoreUnavailable =>
      'Zakupy nie są dostępne na tym urządzeniu.';

  @override
  String get subscriptionPlanUnavailable => 'Ten plan jest teraz niedostępny.';

  @override
  String get subscriptionAlreadyOwned => 'Masz już ten plan. Użyj Przywróć.';

  @override
  String get subscriptionFailed => 'Coś poszło nie tak. Spróbuj ponownie.';

  @override
  String get subscriptionFinishFailed =>
      'Nie udało się dokończyć. Spróbuj ponownie.';

  @override
  String get subscriptionTryAgain => 'Spróbuj ponownie';

  @override
  String get subscriptionLastStep => 'Ostatni krok';

  @override
  String get subscriptionLoadFailedTitle => 'Nie udało się wczytać planów';

  @override
  String get subscriptionLoadFailedMessage =>
      'Sprawdź połączenie i spróbuj ponownie.';

  @override
  String get subscriptionRestore => 'Przywróć';

  @override
  String get subscriptionRestoring => 'Przywracanie…';

  @override
  String get subscriptionTerms => 'Regulamin';

  @override
  String get subscriptionPrivacy => 'Prywatność';

  @override
  String get subscriptionReminderChannel => 'Przypomnienie o darmowym okresie';

  @override
  String get subscriptionReminderChannelInfo =>
      'Notka dwa dni przed końcem darmowego okresu.';

  @override
  String get subscriptionReminderTitle =>
      'Twój darmowy okres kończy się za dwa dni';

  @override
  String get subscriptionReminderBody =>
      'Nic nie zapłacisz, jeśli anulujesz dziś.';

  @override
  String subscriptionRowTitle(String plan) {
    return 'GoodNight $plan';
  }

  @override
  String subscriptionEnds(String date) {
    return 'Koniec $date';
  }

  @override
  String subscriptionFreeUntil(String date) {
    return 'Za darmo do $date';
  }

  @override
  String subscriptionFreeUntilThen(String date, String price) {
    return 'Za darmo do $date, potem $price';
  }

  @override
  String subscriptionRenews(String date) {
    return 'Odnowienie $date';
  }

  @override
  String subscriptionRenewsAt(String date, String price) {
    return 'Odnowienie $date za $price';
  }

  @override
  String get subscriptionBillingIssue =>
      'Sklep nie pobrał ostatniej płatności. Zaktualizuj ją w Zarządzaj subskrypcją.';

  @override
  String get subscriptionManageFailed =>
      'Nie udało się otworzyć subskrypcji w sklepie.';

  @override
  String get subscriptionSection => 'Subskrypcja';

  @override
  String get subscriptionManage => 'Zarządzaj subskrypcją';

  @override
  String get subscriptionDeleteTitle => 'Masz aktywną subskrypcję';

  @override
  String get subscriptionDeleteMessage =>
      'Usunięcie konta jej nie anuluje. Sklep pobiera opłaty, dopóki jej tam nie anulujesz.';

  @override
  String get subscriptionDeleteContinue => 'Przejdź do usuwania';

  @override
  String subscriptionStartFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zacznij $count darmowe dni',
      many: 'Zacznij $count darmowych dni',
      few: 'Zacznij $count darmowe dni',
      one: 'Zacznij darmowy dzień',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zacznij $count darmowe tygodnie',
      many: 'Zacznij $count darmowych tygodni',
      few: 'Zacznij $count darmowe tygodnie',
      one: 'Zacznij darmowy tydzień',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zacznij $count darmowe miesiące',
      many: 'Zacznij $count darmowych miesięcy',
      few: 'Zacznij $count darmowe miesiące',
      one: 'Zacznij darmowy miesiąc',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zacznij $count darmowe lata',
      many: 'Zacznij $count darmowych lat',
      few: 'Zacznij $count darmowe lata',
      one: 'Zacznij darmowy rok',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pełny dostęp, za darmo przez $count dnia',
      many: 'Pełny dostęp, za darmo przez $count dni',
      few: 'Pełny dostęp, za darmo przez $count dni',
      one: 'Pełny dostęp, za darmo przez dzień',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pełny dostęp, za darmo przez $count tygodnia',
      many: 'Pełny dostęp, za darmo przez $count tygodni',
      few: 'Pełny dostęp, za darmo przez $count tygodnie',
      one: 'Pełny dostęp, za darmo przez tydzień',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pełny dostęp, za darmo przez $count miesiąca',
      many: 'Pełny dostęp, za darmo przez $count miesięcy',
      few: 'Pełny dostęp, za darmo przez $count miesiące',
      one: 'Pełny dostęp, za darmo przez miesiąc',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pełny dostęp, za darmo przez $count roku',
      many: 'Pełny dostęp, za darmo przez $count lat',
      few: 'Pełny dostęp, za darmo przez $count lata',
      one: 'Pełny dostęp, za darmo przez rok',
    );
    return '$_temp0';
  }

  @override
  String subscriptionWinBackChip(String length) {
    return 'Witaj ponownie · $length gratis';
  }

  @override
  String subscriptionNothingBeforeDate(String date) {
    return 'Anuluj w każdej chwili. Nic nie pobierzemy przed $date.';
  }

  @override
  String subscriptionShieldLineDate(String date) {
    return 'przed $date';
  }

  @override
  String subscriptionShieldRemindDate(
    String date,
    String price,
    String reminder,
  ) {
    return 'Za darmo do $date, potem $price, chyba że anulujesz. Przypomnimy $reminder.';
  }

  @override
  String subscriptionShieldCheckSettingsDate(String date, String price) {
    return 'Za darmo do $date, potem $price, chyba że anulujesz. Sprawdź datę w Ustawieniach.';
  }

  @override
  String subscriptionShieldFreeDate(String date, String price) {
    return 'Za darmo do $date, potem $price, chyba że anulujesz.';
  }

  @override
  String sunUpSince(String time) {
    return 'Słońce wzeszło o $time.';
  }

  @override
  String sunUpSinceAbout(String time) {
    return 'Słońce wzeszło około $time.';
  }

  @override
  String sunSunriseAt(String time) {
    return 'Wschód słońca o $time.';
  }

  @override
  String sunSunriseAtAbout(String time) {
    return 'Wschód słońca około $time.';
  }

  @override
  String get sunDaylightNow =>
      'Dziesięć minut dziennego światła teraz pomoże ci zasnąć wieczorem.';

  @override
  String get sunDaylightSoon =>
      'Dziesięć minut dziennego światła wkrótce po wschodzie pomoże ci zasnąć wieczorem.';

  @override
  String get sunSection => 'Słońce i niebo';

  @override
  String get sunEstimated => 'Pory słońca są szacowane.';

  @override
  String get sunAllowLocationMessage =>
      'Zezwól na lokalizację, by znać swój wschód i zachód słońca.';

  @override
  String get sunAllowLocation => 'Zezwól na lokalizację';

  @override
  String get sunTimes => 'Wschód i zachód';

  @override
  String get sunNotKnownYet => 'Jeszcze nieznane';

  @override
  String get sunUpAllDay => 'Słońce cały dzień';

  @override
  String get sunDownAllDay => 'Bez słońca cały dzień';

  @override
  String sunAllDayFromTimeZone(String times) {
    return '$times, wg strefy czasowej';
  }

  @override
  String sunTimesFromTimeZone(String sunrise, String sunset) {
    return 'Około $sunrise i $sunset, wg strefy czasowej';
  }

  @override
  String get sunFromLocation => 'Wg twojej lokalizacji';

  @override
  String sunTimesValue(String sunrise, String sunset) {
    return '$sunrise · $sunset';
  }

  @override
  String get tonightGoodMorning => 'Dzień dobry';

  @override
  String get tonightGoodAfternoon => 'Dzień dobry';

  @override
  String get tonightGoodEvening => 'Dobry wieczór';

  @override
  String get tonightCheckIn => 'Jak minęła noc?';

  @override
  String get tonightSeeNight => 'Zobacz moją noc';

  @override
  String get tonightStartSleep => 'Zacznij sen';

  @override
  String tonightSourceAppleWatch(String source) {
    return 'Apple Watch · przez $source';
  }

  @override
  String tonightSourceWatch(String source) {
    return 'Twój zegarek · przez $source';
  }

  @override
  String get tonightTitle => 'Dziś';

  @override
  String tonightLastNightScore(int score) {
    return 'Ostatnia noc $score';
  }

  @override
  String get tonightAllowMicrophone => 'Zezwól na mikrofon';

  @override
  String tonightNoPhoneWatch(String link) {
    return 'Twoje noce pochodzą z zegarka. $link, by mierzyć też telefonem.';
  }

  @override
  String tonightNoPhoneJournal(String link) {
    return 'Twoje noce pochodzą z Dziennika. $link, by mierzyć telefonem.';
  }

  @override
  String get tonightLastNight => 'Ostatnia noc';

  @override
  String tonightTimeRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get tonightAsleep => 'snu';

  @override
  String get tonightInBed => 'w łóżku';

  @override
  String get tonightToFallAsleep => 'do zaśnięcia';

  @override
  String get tonightEstimated => 'Szacunek z telefonu';

  @override
  String get tonightTargetsSaveFailed =>
      'Nie udało się zapisać twoich celów snu.';

  @override
  String get tonightBedSheetTitle => 'Pora snu';

  @override
  String tonightBedOutOfRange(String earliest, String latest) {
    return 'Pora snu musi być między $earliest a $latest.';
  }

  @override
  String get tonightSave => 'Zapisz';

  @override
  String get trackedNightWakeUpBy => 'Pobudka do';

  @override
  String trackedNightWakeUpByTime(String time) {
    return 'Pobudka do $time';
  }

  @override
  String get trackedNightAlarmOff => 'Wył.';

  @override
  String get trackedNightAlarmTonight => 'Budzik dziś w nocy';

  @override
  String get trackedNightWindowOff => 'Wył.';

  @override
  String trackedNightAlarmTooLate(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Może dzwonić najpóźniej $hours godziny po starcie.',
      many: 'Może dzwonić najpóźniej $hours godzin po starcie.',
      few: 'Może dzwonić najpóźniej $hours godziny po starcie.',
      one: 'Może dzwonić najpóźniej 1 godzinę po starcie.',
    );
    return '$_temp0';
  }

  @override
  String trackedNightSmartWindow(String from, String wake) {
    return 'Między $from a $wake, w chwili najpłytszego snu.';
  }

  @override
  String get trackedNightAlarmNotificationsOff =>
      'Powiadomienia są wyłączone: Drzemka i Wyłącz tylko w aplikacji.';

  @override
  String get trackedNightNoAlarmTonight =>
      'Dziś bez budzika. Rano zakończ noc samodzielnie.';

  @override
  String get trackedNightWakeSheetMessage =>
      'Inteligentne budzenie może zadzwonić wcześniej, nigdy później.';

  @override
  String trackedNightWakeTooLate(int hours, String latest) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other:
          'Może dzwonić najpóźniej $hours godziny po starcie. Teraz najpóźniej o $latest.',
      many:
          'Może dzwonić najpóźniej $hours godzin po starcie. Teraz najpóźniej o $latest.',
      few:
          'Może dzwonić najpóźniej $hours godziny po starcie. Teraz najpóźniej o $latest.',
      one:
          'Może dzwonić najpóźniej 1 godzinę po starcie. Teraz najpóźniej o $latest.',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightSave => 'Zapisz';

  @override
  String get trackedNightCheckInOpenFailedTitle =>
      'Nie udało się otworzyć nocy';

  @override
  String get trackedNightCheckInOpenFailedMessage => 'Wróć i spróbuj ponownie.';

  @override
  String get trackedNightBack => 'Wróć';

  @override
  String get trackedNightFinishFailed =>
      'Nie udało się zakończyć nocy. Spróbuj ponownie.';

  @override
  String get trackedNightFinishFailedLater =>
      'Nie udało się zakończyć nocy. Spróbuj ponownie lub wróć: zakończy się przy następnym otwarciu GoodNight.';

  @override
  String get trackedNightBackToTonight => 'Wróć do Dziś';

  @override
  String get trackedNightGoodMorning => 'Dzień dobry';

  @override
  String get trackedNightHowDoYouFeel => 'Jak się czujesz?';

  @override
  String trackedNightCheckInNight(String night, String start, String end) {
    return '$night · $start – $end';
  }

  @override
  String get trackedNightNoteLabel => 'Notatka';

  @override
  String get trackedNightNoteHint => 'Coś o tej nocy? (opcjonalnie)';

  @override
  String get trackedNightSeeMyNight => 'Zobacz moją noc';

  @override
  String get trackedNightTagsTonight => 'Dziś';

  @override
  String trackedNightTagsHealthSource(String store) {
    return 'Treningi i kroki pochodzą z $store.';
  }

  @override
  String get trackedNightTagsTitle => 'Tagi';

  @override
  String get trackedNightTagsEdit => 'Edytuj';

  @override
  String get trackedNightTagsNone => 'Brak tagów dla tej nocy.';

  @override
  String trackedNightWorkoutAt(String time) {
    return 'Trening $time';
  }

  @override
  String trackedNightWorkoutFrom(String time, String store) {
    return 'Trening o $time pochodzi z $store.';
  }

  @override
  String get trackedNightDone => 'Gotowe';

  @override
  String get trackedNightDeleteFailed =>
      'Nie udało się usunąć nocy. Spróbuj ponownie.';

  @override
  String get trackedNightAnswerSaveFailed =>
      'Nie udało się zapisać odpowiedzi. Spróbuj ponownie.';

  @override
  String get trackedNightTagsSaveFailed =>
      'Nie udało się zapisać tagów. Spróbuj ponownie.';

  @override
  String get trackedNightGoneTitle => 'Tej nocy już nie ma';

  @override
  String get trackedNightGoneMessage => 'Mogła zostać usunięta.';

  @override
  String trackedNightStoppedPartial(String time) {
    return 'Przerwano o $time · noc częściowa';
  }

  @override
  String get trackedNightWhy => 'Dlaczego';

  @override
  String get trackedNightSources => 'Źródła';

  @override
  String get trackedNightHowWeMeasure => 'Jak mierzymy';

  @override
  String trackedNightInterruptedBanner(String time) {
    return 'GoodNight przerwał pomiar o $time, więc reszty nocy nie zmierzono. Oto, co zarejestrował.';
  }

  @override
  String get trackedNightNoMovementTitle => 'Nie wyczuto ruchu';

  @override
  String get trackedNightNoMovementMessage =>
      'Dziś połóż telefon na materacu przy poduszce, ekranem w dół.';

  @override
  String get trackedNightStages => 'Fazy';

  @override
  String trackedNightMeasuredSpan(String start, String end) {
    return 'Zmierzono $start – $end';
  }

  @override
  String trackedNightInBed(String duration) {
    return '$duration w łóżku';
  }

  @override
  String get trackedNightFeltAwful => 'Okropne samopoczucie';

  @override
  String get trackedNightFeltPoor => 'Słabe samopoczucie';

  @override
  String get trackedNightFeltOkay => 'Niezłe samopoczucie';

  @override
  String get trackedNightFeltGood => 'Dobre samopoczucie';

  @override
  String get trackedNightFeltGreat => 'Świetne samopoczucie';

  @override
  String get trackedNightDeleteNight => 'Usuń noc';

  @override
  String trackedNightAsleepUntil(String time) {
    return 'Sen do $time';
  }

  @override
  String get trackedNightTimeAsleep => 'Czas snu';

  @override
  String get trackedNightFellAsleepIn => 'Zasypianie';

  @override
  String get trackedNightNotRecorded => 'Nie zarejestrowano';

  @override
  String get trackedNightNeverSettled => 'Bez zaśnięcia';

  @override
  String get trackedNightEfficiency => 'Efektywność';

  @override
  String trackedNightEfficiencyValue(int percent) {
    return '$percent%';
  }

  @override
  String get trackedNightWokeUp => 'Wybudzenia';

  @override
  String trackedNightAwakenings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count razy',
      many: '$count razy',
      few: '$count razy',
      one: '1 raz',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightLowestHeartRate => 'Najniższe tętno';

  @override
  String trackedNightHeartRateValue(int rate) {
    return '$rate bpm';
  }

  @override
  String get trackedNightHeartRateVariability => 'Zmienność tętna';

  @override
  String trackedNightHrvValue(int milliseconds) {
    return '$milliseconds ms';
  }

  @override
  String get trackedNightHowWeMeasureMessage => 'Fazy z telefonu to szacunki.';

  @override
  String get trackedNightGotIt => 'Rozumiem';

  @override
  String get trackedNightMovementTitle => 'Ruch';

  @override
  String get trackedNightMovementBody =>
      'Na materacu telefon wyczuwa, jak się obracasz. Długie okresy bezruchu liczą się jako sen płytki lub głęboki.';

  @override
  String get trackedNightSoundTitle => 'Dźwięk';

  @override
  String get trackedNightSoundBody =>
      'Mikrofon słyszy, jak głośno jest w pokoju.';

  @override
  String get trackedNightEstimateTitle => 'Szacunek, nie diagnoza';

  @override
  String get trackedNightEstimateBody =>
      'Telefon nie widzi fazy REM. Zegarek z czujnikiem tętna mierzy dokładniej.';

  @override
  String trackedNightSourcesMessage(String watch, String store) {
    return 'Tę noc zmierzył $watch. GoodNight odczytał ją z $store.';
  }

  @override
  String trackedNightSourcesStages(String watch) {
    return 'Z $watch, który mierzy na podstawie tętna.';
  }

  @override
  String trackedNightSourcesTimesOnly(String watch) {
    return '$watch podał tylko godziny snu, bez faz.';
  }

  @override
  String get trackedNightSourcesHeartRateTitle => 'Tętno';

  @override
  String trackedNightSourcesHeartRate(String watch, String store) {
    return 'Z $watch, odczytane z $store.';
  }

  @override
  String get trackedNightSourcesSoundsTitle => 'Dźwięki';

  @override
  String get trackedNightSourcesSoundsPhone => 'Z telefonu na twoim łóżku.';

  @override
  String get trackedNightSourcesSoundsNone =>
      'Zacznij noc na karcie Dziś z telefonem na łóżku, by usłyszeć chrapanie i mówienie przez sen.';

  @override
  String get trackedNightSourcePhoneLowSignal =>
      'Telefon · tylko godziny, bez faz';

  @override
  String get trackedNightSourcePhoneTimes => 'Telefon · tylko godziny';

  @override
  String get trackedNightSourcePhoneStages => 'Telefon · szacowane fazy';

  @override
  String get trackedNightSourceManual => 'Ręcznie · tylko godziny';

  @override
  String trackedNightSourceHealthTimes(String store) {
    return '$store · tylko godziny';
  }

  @override
  String trackedNightSourceWatch(String watch, String store) {
    return '$watch · przez $store';
  }

  @override
  String trackedNightSourceWatchTimes(String watch, String store) {
    return '$watch · przez $store · tylko godziny';
  }

  @override
  String trackedNightTitle(String weekday) {
    return 'Noc, $weekday';
  }

  @override
  String trackedNightOlderTitle(String weekday, String date) {
    return '$date, $weekday';
  }

  @override
  String get trackedNightScorePartial => 'Częściowy';

  @override
  String get trackedNightScorePoor => 'Słaby';

  @override
  String get trackedNightScoreFair => 'Średni';

  @override
  String get trackedNightScoreGood => 'Dobry';

  @override
  String get trackedNightScoreGreat => 'Świetny';

  @override
  String get trackedNightScoreTooShort => 'Za krótki';

  @override
  String get trackedNightMicrophoneDenied =>
      'Włącz mikrofon w Ustawieniach, by zmierzyć noc.';

  @override
  String get trackedNightAlarmUnsupported =>
      'Ten telefon nie może ustawić budzika. Wyłącz go na dziś.';

  @override
  String get trackedNightStartFailed =>
      'Nie udało się rozpocząć nocy. Spróbuj ponownie.';

  @override
  String get trackedNightNotificationsOffTitle => 'Powiadomienia są wyłączone';

  @override
  String get trackedNightNotificationsOffMessage =>
      'Budzik i tak zadzwoni, ale zablokowany telefon nie pokaże Drzemki ani Wyłącz. Włącz je, by wyłączać budzik z ekranu blokady.';

  @override
  String get trackedNightTurnOn => 'Włącz';

  @override
  String get trackedNightStartAnyway => 'Zacznij mimo to';

  @override
  String get trackedNightSetupTitle => 'Przed snem';

  @override
  String get trackedNightPlacementTitle => 'Telefon na materacu';

  @override
  String get trackedNightPlacementMessage =>
      'Przy poduszce, ekranem w dół. Wyczuwa twój ruch i słyszy pokój.';

  @override
  String get trackedNightCharging => 'Ładuje się. Wszystko gotowe na noc.';

  @override
  String get trackedNightPlugInTitle => 'Podłącz ładowarkę';

  @override
  String get trackedNightPlugInMessage =>
      'Pomiar przez całą noc zużywa sporo baterii.';

  @override
  String get trackedNightStart => 'Start';

  @override
  String get trackedNightShortTitle => 'Krótka noc';

  @override
  String trackedNightShortMessage(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minuty to za mało, by zmierzyć noc. Odrzucić ją?',
      many: '$minutes minut to za mało, by zmierzyć noc. Odrzucić ją?',
      few: '$minutes minuty to za mało, by zmierzyć noc. Odrzucić ją?',
      one: '1 minuta to za mało, by zmierzyć noc. Odrzucić ją?',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightDiscard => 'Odrzuć';

  @override
  String get trackedNightKeepIt => 'Zachowaj';

  @override
  String get trackedNightDiscardFailed => 'Nie udało się odrzucić nocy.';

  @override
  String trackedNightNotKept(String day) {
    return 'Nie zachowano: masz już noc w dniu $day';
  }

  @override
  String get trackedNightNoAlarm => 'Bez budzika';

  @override
  String trackedNightSmartFrom(String time) {
    return 'Budzenie od $time';
  }

  @override
  String trackedNightRingsAgainAt(String time) {
    return 'Zadzwoni znowu o $time';
  }

  @override
  String trackedNightWakeUpByRangAt(String wake, String rang) {
    return 'Pobudka do $wake · dzwonił o $rang';
  }

  @override
  String trackedNightRangAt(String time) {
    return 'dzwonił o $time';
  }

  @override
  String get trackedNightSnoozed => 'Drzemka';

  @override
  String trackedNightSnooze(String duration) {
    return 'Drzemka $duration';
  }

  @override
  String get trackedNightNoSnoozesLeft => 'Koniec drzemek';

  @override
  String get trackedNightHoldToStop => 'Przytrzymaj, by wyłączyć';
}
