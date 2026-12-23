// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Romanian Moldavian Moldovan (`ro`).
class AppLocalizationsRo extends AppLocalizations {
  AppLocalizationsRo([String locale = 'ro']) : super(locale);

  @override
  String get accountDeleteRemovesData => 'Datele tale din aplicație';

  @override
  String accountDeleteRemovesSignIn(String email) {
    return 'Conectarea ta ($email)';
  }

  @override
  String get accountDeleteSubscriptionNote =>
      'Abonamentul nu se anulează astfel: plata continuă prin magazinul de aplicații până îl anulezi acolo.';

  @override
  String get accountDeleteTitle => 'Șterge contul';

  @override
  String get accountDeleteGuestTitle => 'Șterge-mi datele';

  @override
  String get accountDeleteIntro =>
      'Se șterg definitiv de pe serverele noastre, imediat:';

  @override
  String get accountDeleteAfter =>
      'Te vom deconecta. Acțiunea nu poate fi anulată.';

  @override
  String get accountDeleteAlmostDone =>
      'Aproape gata: datele sunt șterse, dar conectarea încă nu. Încearcă din nou ca să termini.';

  @override
  String get accountDeleteFinish => 'Încearcă din nou';

  @override
  String get accountDeleteConfirmTitle => 'Ștergi tot?';

  @override
  String get accountDeleteConfirmBody => 'Datele tale vor dispărea definitiv.';

  @override
  String get accountDeleteConfirmAppleBody =>
      'Datele tale vor dispărea definitiv. Conectează-te cu Apple pentru confirmare.';

  @override
  String get accountDeleteConfirm => 'Șterge';

  @override
  String get accountDeleteSignInTitle => 'Confirmă că ești tu';

  @override
  String get accountDeletePasswordBody => 'Introdu parola ca să ștergi contul.';

  @override
  String get accountDeleteSignInBody =>
      'Conectează-te din nou ca să ștergi contul.';

  @override
  String get accountDeleteSignInGoogleBody =>
      'Conectează-te din nou cu Google ca să ștergi contul.';

  @override
  String get accountDeleteSignInAppleBody =>
      'Conectează-te din nou cu Apple ca să ștergi contul.';

  @override
  String get accountDeleteSignInOr => 'sau';

  @override
  String get accountDeleteUnavailable =>
      'Ștergerea conturilor nu e disponibilă încă, așa că nu s-a șters nimic.';

  @override
  String get accountDeleteOffline =>
      'Nu ai conexiune, așa că nu s-a șters nimic. Conectează-te la internet și încearcă din nou.';

  @override
  String get accountDeletePasswordWrong => 'Parola e greșită';

  @override
  String get accountDeleteOtherAccount =>
      'Acesta e alt cont. Conectează-te cu cel pe care îl folosești aici.';

  @override
  String get accountDeleteTooManyRequests =>
      'Prea multe încercări. Încearcă mai târziu';

  @override
  String get accountDeleteFailed =>
      'Nu am putut șterge datele. Încearcă din nou';

  @override
  String get accountPrivacyTitle => 'Confidențialitate';

  @override
  String get accountPrivacyShareUsage => 'Trimite date de utilizare';

  @override
  String get accountPrivacyShareUsageInfo =>
      'Utilizare, rapoarte de erori și rezultatele nopților';

  @override
  String get accountPrivacyPolicy => 'Politica de confidențialitate';

  @override
  String get accountPrivacySaveFailed =>
      'Nu am putut salva alegerea. Încearcă din nou';

  @override
  String get accountDeleteAlmostDoneTitle => 'Aproape gata';

  @override
  String get accountDeleteAlmostDoneBody =>
      'datele sunt șterse, dar conectarea încă nu. Încearcă din nou ca să termini.';

  @override
  String get accountKeepNightsTitle => 'Păstrează-ți nopțile';

  @override
  String get accountKeepNightsMessage =>
      'Un cont îți păstrează nopțile dacă schimbi telefonul.';

  @override
  String get accountDeletedTitle => 'Cont șters';

  @override
  String get accountDeletedMessage =>
      'Nopțile tale au dispărut de pe acest telefon și de pe serverul nostru.';

  @override
  String get accountDeletedStartAgain => 'Începe din nou';

  @override
  String get accountSettingsTitle => 'Setări';

  @override
  String get accountSettingsAccount => 'Cont';

  @override
  String get accountSettingsHelp => 'Ajutor';

  @override
  String get accountSettingsHelpFeedback => 'Ajutor și feedback';

  @override
  String get accountSettingsDataPrivacy => 'Date și confidențialitate';

  @override
  String get accountCreate => 'Creează un cont';

  @override
  String get accountCreateInfo => 'Păstrează-ți nopțile dacă schimbi telefonul';

  @override
  String get accountSignIn => 'Conectează-te';

  @override
  String get accountSignedIn => 'Conectat';

  @override
  String get accountSignOut => 'Deconectează-te';

  @override
  String get accountMethodEmail => 'E-mail';

  @override
  String get accountShareAnalytics => 'Trimite date de analiză';

  @override
  String get accountShareAnalyticsInfoAppleHealth =>
      'Niciodată valori din Apple Health sau înregistrări';

  @override
  String get accountShareAnalyticsInfoHealthConnect =>
      'Niciodată valori din Health Connect sau înregistrări';

  @override
  String get alarmNotificationTitle => 'Bună dimineața';

  @override
  String get alarmNotificationSnooze => 'Amână';

  @override
  String get alarmNotificationStop => 'Oprește';

  @override
  String get alarmChannel => 'Alarmă';

  @override
  String get alarmSettingsUnreadable =>
      'Nu am putut citi setările alarmei. Afișăm valorile implicite.';

  @override
  String get alarmSettingsNotSaved => 'Nu am putut salva setările alarmei.';

  @override
  String get alarmSection => 'Alarmă';

  @override
  String get alarmNotificationsOffLead => 'Notificările sunt oprite:';

  @override
  String get alarmNotificationsOffMessage =>
      'Amână și Oprește doar în aplicație.';

  @override
  String get alarmTurnOn => 'Activează';

  @override
  String get alarmSmartWindow => 'Fereastră inteligentă';

  @override
  String get alarmSmartWindowOff => 'Sună la ora de trezire';

  @override
  String get alarmSmartWindowOn =>
      'Punctul de pornire pentru Pregătirea nopții';

  @override
  String get alarmSmartWindowMessage =>
      'Pregătirea nopții pornește de aici în fiecare seară.';

  @override
  String get alarmSnooze => 'Amânare';

  @override
  String get alarmSnoozeMessage => 'Cât până sună din nou.';

  @override
  String get alarmSnoozeLimit => 'Limită de amânări';

  @override
  String get alarmSnoozeLimitMessage =>
      'După ultima amânare, alarma oferă doar Oprește.';

  @override
  String get alarmOff => 'Oprit';

  @override
  String get alarmNoLimit => 'Fără limită';

  @override
  String alarmSnoozes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de amânări',
      few: '$count amânări',
      one: 'o amânare',
    );
    return '$_temp0';
  }

  @override
  String get announcementsChannelName => 'Noutăți de la GoodNight';

  @override
  String get announcementsChannelDescription =>
      'Sunete noi, funcții și sfaturi.';

  @override
  String get appTitle => 'GoodNight';

  @override
  String get appStartFailedTitle => 'Nu a putut porni';

  @override
  String get appStartFailedMessage =>
      'Verifică-ți conexiunea și încearcă din nou.';

  @override
  String get appTryAgain => 'Încearcă din nou';

  @override
  String get authSignIn => 'Conectează-te';

  @override
  String get authSignUp => 'Creează cont';

  @override
  String get authSignInWithEmail => 'Conectează-te cu e-mail';

  @override
  String get authEmail => 'E-mail';

  @override
  String get authPassword => 'Parolă';

  @override
  String get authForgotPassword => 'Ai uitat parola?';

  @override
  String get authSwitchToSignUp => 'Nu ai cont? Creează unul';

  @override
  String get authSwitchToSignIn => 'Ai deja cont? Conectează-te';

  @override
  String get authContinueWithGoogle => 'Continuă cu Google';

  @override
  String get authContinueWithApple => 'Continuă cu Apple';

  @override
  String get authUseEmail => 'Folosește e-mailul';

  @override
  String get authOtherOptions => 'Alte opțiuni';

  @override
  String get authContinueAsGuest => 'Continuă ca invitat';

  @override
  String get authSigningIn => 'Se conectează…';

  @override
  String authTerms(String terms, String privacy) {
    return 'Continuând, ești de acord cu $terms și $privacy.';
  }

  @override
  String get authTermsLink => 'Termenii';

  @override
  String get authPrivacyLink => 'Politica de confidențialitate';

  @override
  String get authInvalidEmail => 'Introdu un e-mail valid';

  @override
  String get authShortPassword => 'Folosește cel puțin 6 caractere';

  @override
  String get authResetSent => 'E-mailul de resetare a parolei a fost trimis';

  @override
  String get authSignInFailed =>
      'Conectarea nu s-a încheiat. Încearcă din nou.';

  @override
  String get authLinkFailed => 'Nu am putut să te conectăm. Încearcă din nou.';

  @override
  String get authNotNow => 'Nu acum';

  @override
  String get authReplaceGuestTitle => 'Folosești contul existent?';

  @override
  String get authReplaceGuestBody =>
      'Nopțile de pe acest telefon rămân. De acum se folosesc setările contului.';

  @override
  String get authReplaceGuestConfirm => 'Folosește contul existent';

  @override
  String get authVerifyEmailTitle => 'Verifică-ți e-mailul';

  @override
  String get authVerifyEmailBody =>
      'Atinge linkul trimis ca să termini crearea contului. Continuăm imediat ce e confirmat.';

  @override
  String get authSentTo => 'Trimis la';

  @override
  String get authWaitingForVerification => 'Așteptăm confirmarea…';

  @override
  String get authResendEmail => 'Retrimite e-mailul';

  @override
  String authResendIn(String seconds) {
    return 'Retrimite în $seconds s';
  }

  @override
  String get authEmailSent => 'E-mail trimis';

  @override
  String get authUseAnotherAccount => 'Folosește alt e-mail';

  @override
  String get authChangeEmailTitle => 'Schimbă e-mailul';

  @override
  String get authChangeEmailBody =>
      'Îți trimitem un link nou. Datele tale rămân în acest cont.';

  @override
  String get authNewEmail => 'E-mail nou';

  @override
  String get authSendLink => 'Trimite linkul';

  @override
  String get authSignOutInstead => 'Mai bine deconectează-te';

  @override
  String get authVerificationFailed => 'Ceva n-a mers bine. Încearcă din nou.';

  @override
  String get authTooManyEmails =>
      'Așteaptă un minut înainte să trimiți alt e-mail.';

  @override
  String get authErrorWrongCredentials => 'E-mailul sau parola sunt greșite';

  @override
  String get authErrorEmailInUse => 'Acest e-mail e deja înregistrat';

  @override
  String get authErrorWeakPassword => 'Parola e prea slabă';

  @override
  String get authErrorInvalidEmail => 'Adresa de e-mail nu e validă';

  @override
  String get authErrorRecentLogin => 'Conectează-te din nou ca să continui';

  @override
  String get authErrorSignIn => 'Nu am putut să te conectăm. Încearcă din nou';

  @override
  String get authErrorGeneric => 'Ceva n-a mers bine. Încearcă din nou';

  @override
  String get authSignInWithApple => 'Conectează-te cu Apple';

  @override
  String get authEmailHint => 'tu@exemplu.com';

  @override
  String get authPasswordHint => 'Cel puțin 6 caractere';

  @override
  String get authOrWithEmail => 'sau cu e-mail';

  @override
  String get backupNotYet => 'Fără copie de rezervă încă';

  @override
  String get backupJustNow => 'Salvat · chiar acum';

  @override
  String backupMinutesAgo(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Salvat · acum $minutes min',
      few: 'Salvat · acum $minutes min',
      one: 'Salvat · acum $minutes min',
    );
    return '$_temp0';
  }

  @override
  String backupHoursAgo(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Salvat · acum $hours h',
      few: 'Salvat · acum $hours h',
      one: 'Salvat · acum $hours h',
    );
    return '$_temp0';
  }

  @override
  String get backupYesterday => 'Salvat · ieri';

  @override
  String backupDaysAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Salvat · acum $days de zile',
      few: 'Salvat · acum $days zile',
      one: 'Salvat · acum $days zi',
    );
    return '$_temp0';
  }

  @override
  String get backupExport => 'Exportă nopțile';

  @override
  String get backupExportInfo => 'Rezumatul fiecărei nopți, în CSV și JSON';

  @override
  String get backupDeleteAll => 'Șterge toate nopțile';

  @override
  String get backupDeleteAllTitle => 'Ștergi toate nopțile?';

  @override
  String get backupDeleteAllMessage =>
      'Fiecare noapte, înregistrare și jurnal dispare, de pe acest telefon și de pe serverul nostru. Contul și setările rămân.';

  @override
  String get backupDeleteAllFailed =>
      'Nu am putut șterge toate nopțile. Încearcă din nou.';

  @override
  String get backupExportFailed =>
      'Nu am putut exporta nopțile. Încearcă din nou.';

  @override
  String get backupDeletedAll => 'Toate nopțile au fost șterse';

  @override
  String get captureNotificationChannel => 'Noapte';

  @override
  String get captureNotificationTitle => 'Îți urmărim noaptea';

  @override
  String get captureMicrophoneOff => 'Microfonul e oprit.';

  @override
  String get captureMicrophoneOffMessage =>
      'Fără el, noaptea nu poate fi măsurată.';

  @override
  String get captureAllowMicrophone => 'Permite microfonul';

  @override
  String get commonCancel => 'Anulează';

  @override
  String get commonRetry => 'Reîncearcă';

  @override
  String get coreStageAwake => 'Treaz';

  @override
  String get coreStageRem => 'REM';

  @override
  String get coreStageLight => 'Ușor';

  @override
  String get coreStageDeep => 'Profund';

  @override
  String coreStageDuration(String stage, String duration) {
    return '$stage $duration';
  }

  @override
  String coreStagesLabel(String summary) {
    return 'Fazele somnului: $summary';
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
  String get coreSoundSnoring => 'Sforăit';

  @override
  String get coreSoundCough => 'Tuse';

  @override
  String get coreSoundTalking => 'Vorbit';

  @override
  String get coreSoundNoise => 'Zgomot';

  @override
  String coreSoundHeard(String sound) {
    return '$sound, auzit';
  }

  @override
  String get coreBed => 'Culcare';

  @override
  String get coreWake => 'Trezire';

  @override
  String coreNightTime(String name, String time) {
    return '$name $time';
  }

  @override
  String coreNightTimeNote(String name, String time, String note) {
    return '$name $time, $note';
  }

  @override
  String get coreHoldLabel => 'Ține apăsat ca să închei noaptea';

  @override
  String get coreHoldHint => 'Ține apăsat ca să închei';

  @override
  String get coreHoldDone => 'Bună dimineața';

  @override
  String get coreHoldKeep => 'Mai ține…';

  @override
  String get coreClipDelete => 'Șterge';

  @override
  String coreClipPlayed(String position, String length) {
    return 'Redat $position din $length';
  }

  @override
  String get coreClipPrevious => 'Înregistrarea anterioară';

  @override
  String get coreClipNext => 'Înregistrarea următoare';

  @override
  String get corePause => 'Pauză';

  @override
  String get corePlay => 'Redă';

  @override
  String get coreClose => 'Închide';

  @override
  String get coreBack => 'Înapoi';

  @override
  String get coreSettings => 'Setări';

  @override
  String get coreTurnOn => 'Activează';

  @override
  String get corePlacementLabel =>
      'Telefonul pe saltea, lângă pernă, cu ecranul în jos';

  @override
  String get coreTabTonight => 'Diseară';

  @override
  String get coreTabJournal => 'Jurnal';

  @override
  String get coreTabInsights => 'Analize';

  @override
  String get coreTabSounds => 'Sunete';

  @override
  String get coreScoreNone => 'Fără scor.';

  @override
  String coreScoreNoneReason(String reason) {
    return 'Fără scor. $reason';
  }

  @override
  String coreScore(int score) {
    return 'Scor $score';
  }

  @override
  String coreScoreWord(int score, String word) {
    return 'Scor $score, $word';
  }

  @override
  String get coreSounds => 'Sunete';

  @override
  String get coreSoundsNone => 'Sunete: niciunul';

  @override
  String coreSoundsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sunete: $count în timpul nopții',
      few: 'Sunete: $count în timpul nopții',
      one: 'Sunete: unul în timpul nopții',
    );
    return '$_temp0';
  }

  @override
  String get corePlayMusic => 'Pornește muzica';

  @override
  String get coreMuteMusic => 'Oprește muzica';

  @override
  String coreProgressSteps(int done, int steps) {
    return '$done din $steps';
  }

  @override
  String get coreMetricNoValue => 'fără valoare';

  @override
  String get coreMetricBetter => 'mai bine';

  @override
  String get coreMetricWorse => 'mai rău';

  @override
  String get coreHours => 'Ore';

  @override
  String get coreMinutes => 'Minute';

  @override
  String get coreHoursUnit => 'h';

  @override
  String get coreMinutesUnit => 'min';

  @override
  String get coreAmPm => 'AM sau PM';

  @override
  String get coreMoodAwful => 'Groaznic';

  @override
  String get coreMoodPoor => 'Rău';

  @override
  String get coreMoodOkay => 'Așa și așa';

  @override
  String get coreMoodGood => 'Bine';

  @override
  String get coreMoodGreat => 'Excelent';

  @override
  String get coreMoodLabel => 'Cum te simți';

  @override
  String coreTimeRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get coreDeleteNightTitle => 'Ștergi această noapte?';

  @override
  String coreDeleteNightMessage(String day, String times) {
    return '$day, $times. Nu mai poate fi recuperată.';
  }

  @override
  String get coreDeleteNight => 'Șterge noaptea';

  @override
  String get coreKeepIt => 'Păstreaz-o';

  @override
  String coreSunsetAt(String time) {
    return 'apus $time';
  }

  @override
  String coreSunriseAt(String time) {
    return 'răsărit $time';
  }

  @override
  String coreBpm(int bpm) {
    return '$bpm bpm';
  }

  @override
  String get coreSunset => 'Apus';

  @override
  String get coreSunrise => 'Răsărit';

  @override
  String coreSunsetTime(String time) {
    return 'Apus $time';
  }

  @override
  String coreSunriseTime(String time) {
    return 'Răsărit $time';
  }

  @override
  String get corePuffIdle => 'Puff, liniștit';

  @override
  String get corePuffSleepy => 'Puff, somnoros';

  @override
  String get corePuffAsleep => 'Puff, adormit';

  @override
  String get corePuffWaking => 'Puff, se trezește';

  @override
  String get corePuffHappy => 'Puff, fericit';

  @override
  String get corePuffConcerned => 'Puff, îngrijorat';

  @override
  String get corePuffCelebrating => 'Puff, sărbătorește';

  @override
  String get coreSleepWaveWaves =>
      'Somnul vine în valuri, cam la fiecare 90 de minute.';

  @override
  String get coreSleepWaveLightDeep => 'Ușor, apoi profund, apoi din nou ușor.';

  @override
  String get coreSleepWaveHeavy =>
      'Trezirea din somnul profund e cea care se simte grea.';

  @override
  String coreSleepWaveWakeUpBy(String time) {
    return 'Te trezești până la $time. Noaptea curge mai departe.';
  }

  @override
  String coreSleepWaveValley(String time) {
    return 'O alarmă obișnuită la $time ar cădea într-o vale adâncă.';
  }

  @override
  String coreSleepWaveWaits(String time) {
    return 'De la $time, așteaptă momentul tău cel mai ușor.';
  }

  @override
  String get coreSleepWaveEarly =>
      'Puțin mai devreme, în somn ușor: o dimineață mai bună, nu somn pierdut.';

  @override
  String get coreSleepWaveWhatIf => 'CE-AR FI DACĂ';

  @override
  String coreSleepWavePlain(String time) {
    return 'O alarmă obișnuită la $time: amețeală';
  }

  @override
  String get coreSleepWavePlainAlarm => 'o alarmă obișnuită';

  @override
  String coreSleepWaveWakeBy(String time) {
    return 'Trezire până la $time';
  }

  @override
  String get coreSleepWaveLight => 'ușor';

  @override
  String get coreSleepWaveDeep => 'profund';

  @override
  String get coreSleepWaveCycle => 'cam 90 min';

  @override
  String get coreTourPhoneRests => 'Telefonul stă pe saltea, lângă perna ta.';

  @override
  String get coreTourFeelsBreathing =>
      'Simte respirația ta regulată și mișcările mici.';

  @override
  String get coreTourBecomeStages =>
      'Din ele ies fazele somnului: ușor, profund, treaz.';

  @override
  String get coreTourMicrophone => 'Și microfonul ascultă noaptea.';

  @override
  String get coreTourSoundsKinds =>
      'Sforăit, o tuse, câteva cuvinte prin somn.';

  @override
  String get coreTourEachLands => 'Fiecare apare pe noaptea ta, la ora lui.';

  @override
  String get coreTourBreathing => 'Respirație, mișcare';

  @override
  String get coreTourStages => 'Faze';

  @override
  String get coreTapToSkip => 'Atinge ca să sari';

  @override
  String get coreTourNightTitle => 'Noaptea de vineri';

  @override
  String get coreTourScoreWord => 'Bun';

  @override
  String get coreTourSource => 'Telefon · faze estimate';

  @override
  String get coreTourHowWeMeasure => 'Cum măsurăm';

  @override
  String coreTourInBed(String duration) {
    return '$duration în pat';
  }

  @override
  String coreClips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de înregistrări',
      few: '$count înregistrări',
      one: 'o înregistrare',
    );
    return '$_temp0';
  }

  @override
  String get coreTourTimeAsleep => 'Timp de somn';

  @override
  String get coreTourFellAsleepIn => 'Adormire în';

  @override
  String get coreTourEfficiency => 'Eficiență';

  @override
  String get coreTourWokeUp => 'Treziri';

  @override
  String coreTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'de $count de ori',
      few: 'de $count ori',
      one: 'o dată',
    );
    return '$_temp0';
  }

  @override
  String get coreSkip => 'Sari peste';

  @override
  String get coreAllSounds => 'Toate sunetele';

  @override
  String get coreOrbCloseLevel => 'Închide volumul';

  @override
  String get coreOrbSetLevel => 'Setează volumul';

  @override
  String coreOrbDownloading(String name) {
    return '$name, se descarcă';
  }

  @override
  String coreOrbInMix(String name) {
    return '$name, în mixul tău';
  }

  @override
  String coreOrbNotInMix(String name) {
    return '$name, nu e în mix';
  }

  @override
  String coreOrbVolume(String name) {
    return 'Volum $name';
  }

  @override
  String get coreHowOften => 'Cât de des';

  @override
  String coreHowOftenOf(int n, int count) {
    return 'Cât de des, $n din $count';
  }

  @override
  String get feedbackTitle => 'Ajutor și feedback';

  @override
  String get feedbackMessage => 'Mesaj';

  @override
  String get feedbackMessageHint =>
      'Spune-ne ce s-a întâmplat sau ce ți-ai dori…';

  @override
  String get feedbackEmail => 'E-mail pentru răspuns';

  @override
  String get feedbackNote =>
      'Adăugăm versiunea aplicației, dispozitivul și ID-ul contului ca să te putem ajuta mai repede.';

  @override
  String get feedbackSend => 'Trimite';

  @override
  String get feedbackSent => 'Mulțumim! Mesajul tău e pe drum.';

  @override
  String get feedbackFailed => 'Nu am putut trimite mesajul. Încearcă din nou.';

  @override
  String get feedbackOffline => 'Nu există conexiune la internet';

  @override
  String get feedbackEmptyMessage => 'Scrie mai întâi un mesaj';

  @override
  String get feedbackBadEmail => 'Introdu un e-mail valid sau lasă câmpul gol';

  @override
  String get feedbackEmailHint => 'tu@exemplu.com';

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
  String get gateUpdateRequiredTitle => 'E timpul pentru actualizare';

  @override
  String get gateUpdateRequiredMessage =>
      'Această versiune GoodNight nu mai este acceptată. Actualizează ca să-ți urmărești în continuare nopțile.';

  @override
  String get gateUpdate => 'Actualizează';

  @override
  String get gateMaintenanceTitle => 'Lucrări de mentenanță';

  @override
  String get gateMaintenanceMessage =>
      'Facem câteva îmbunătățiri. Încearcă din nou puțin mai târziu.';

  @override
  String get gateTryAgain => 'Încearcă din nou';

  @override
  String get gateChecking => 'Verificăm';

  @override
  String get gateUpdateAvailableTitle => 'O versiune nouă e gata';

  @override
  String get gateUpdateAvailableMessage =>
      'Actualizează GoodNight pentru cele mai noi remedieri și îmbunătățiri.';

  @override
  String get gateLater => 'Mai târziu';

  @override
  String get hapticsNotSaved => 'Nu am putut salva Vibrațiile.';

  @override
  String get hapticsTitle => 'Vibrații';

  @override
  String get hapticsSubtitle => 'Atingeri fine în momentele-cheie';

  @override
  String healthNotReached(String source) {
    return 'Nu am putut accesa $source.';
  }

  @override
  String get healthRowSubtitle => 'Nopți de la ceasul tău';

  @override
  String get healthNotInstalled => 'Neinstalat';

  @override
  String get healthOff => 'Oprit';

  @override
  String get healthNoData => 'Încă fără date';

  @override
  String get healthReading => 'Se citește';

  @override
  String get healthOpenHealthApp => 'Deschide aplicația Sănătate';

  @override
  String get healthOpenHealthConnect => 'Deschide Health Connect';

  @override
  String get healthReadsSleep => 'Somnul și fazele lui';

  @override
  String get healthReadsHeart => 'Puls și VFC';

  @override
  String get healthReadsBreathing => 'Ritm respirator și oxigen din sânge';

  @override
  String get healthReadsTemperature => 'Temperatura încheieturii';

  @override
  String get healthReadsActivity => 'Pași și antrenamente';

  @override
  String get healthOnlyReadsHealth =>
      'GoodNight doar citește. Nu scrie niciodată în Sănătate.';

  @override
  String get healthOnlyReadsHealthConnect =>
      'GoodNight doar citește. Nu scrie niciodată în Health Connect.';

  @override
  String get healthConnectNotInstalled =>
      'Health Connect nu e încă pe acest telefon.';

  @override
  String get healthGetHealthConnect => 'Instalează Health Connect';

  @override
  String get healthNothingFromHealth => 'Încă nu a venit nimic din Sănătate.';

  @override
  String get healthNothingFromHealthConnect =>
      'Încă nu a venit nimic din Health Connect.';

  @override
  String get healthNoDataIos =>
      'iOS nu le spune aplicațiilor ce ai permis. Dacă ai permis somnul, următoarea noapte de la ceas apare aici dimineața. Dacă nu vine nimic, activează GoodNight în aplicația Sănătate.';

  @override
  String get healthNoDataAndroid =>
      'Dacă aplicația ceasului scrie somnul în Health Connect, următoarea noapte apare aici dimineața.';

  @override
  String get healthOffMessage =>
      'Nopțile de la ceas vin în fiecare dimineață cu fazele lor și, odată cu ele:';

  @override
  String healthConnect(String source) {
    return 'Conectează $source';
  }

  @override
  String get healthIosAsksNext => 'Urmează întrebarea iOS.';

  @override
  String get healthHealthConnectAsksNext =>
      'Urmează întrebarea Health Connect.';

  @override
  String healthLastNight(String source) {
    return 'Noaptea trecută din $source.';
  }

  @override
  String healthLastNightReadAt(String source, String time) {
    return 'Noaptea trecută din $source, citită la $time.';
  }

  @override
  String get insightsTitle => 'Analize';

  @override
  String get insightsFailedTitle => 'Nu am putut deschide nopțile';

  @override
  String get insightsFailedMessage => 'Ceva n-a mers bine pe acest telefon.';

  @override
  String get insightsTryAgain => 'Încearcă din nou';

  @override
  String get insightsWeek => 'Săptămână';

  @override
  String get insightsMonth => 'Lună';

  @override
  String get insightsPreviousWeek => 'Săptămâna anterioară';

  @override
  String get insightsPreviousMonth => 'Luna anterioară';

  @override
  String get insightsNextWeek => 'Săptămâna următoare';

  @override
  String get insightsNextMonth => 'Luna următoare';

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
      other: '$count de nopți',
      few: '$count nopți',
      one: 'o noapte',
    );
    return '$_temp0';
  }

  @override
  String insightsPeriodNightsAgainst(int count, String period) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de nopți',
      few: '$count nopți',
      one: 'o noapte',
    );
    return '$_temp0 · față de $period';
  }

  @override
  String insightsNightsToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Încă trei nopți',
      few: 'Încă trei nopți',
      two: 'Încă două nopți',
      one: 'Încă o noapte',
    );
    return '$_temp0';
  }

  @override
  String insightsFewNightsWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Doar $count de nopți săptămâna asta',
      few: 'Doar $count nopți săptămâna asta',
      one: 'Doar o noapte săptămâna asta',
      zero: 'Nicio noapte săptămâna asta',
    );
    return '$_temp0';
  }

  @override
  String insightsFewNightsMonth(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Doar $count de nopți luna asta',
      few: 'Doar $count nopți luna asta',
      one: 'Doar o noapte luna asta',
      zero: 'Nicio noapte luna asta',
    );
    return '$_temp0';
  }

  @override
  String get insightsFirstWeekMessage =>
      'Prima ta săptămână apare aici după trei nopți.';

  @override
  String get insightsFirstMonthMessage =>
      'Prima ta lună apare aici după trei nopți.';

  @override
  String get insightsWeekNeedsNights =>
      'O săptămână are nevoie de trei nopți ca să apară.';

  @override
  String get insightsMonthNeedsNights =>
      'O lună are nevoie de trei nopți ca să apară.';

  @override
  String get insightsScore => 'Scor';

  @override
  String get insightsAverage => 'medie';

  @override
  String get insightsTimeAsleep => 'Timp de somn';

  @override
  String get insightsScoreSemantic => 'Scor pe noapte';

  @override
  String insightsScoreSemanticAverage(int average) {
    return 'Scor pe noapte, medie $average';
  }

  @override
  String get insightsTimeAsleepSemantic =>
      'Timp de somn pe noapte față de obiectiv';

  @override
  String get insightsScoreSameWeek => 'La fel ca săptămâna trecută';

  @override
  String get insightsScoreSameMonth => 'La fel ca luna trecută';

  @override
  String insightsScoreChangeWeek(String change) {
    return '$change față de săptămâna trecută';
  }

  @override
  String insightsScoreChangeMonth(String change) {
    return '$change față de luna trecută';
  }

  @override
  String get insightsGoalExact => 'exact obiectivul tău';

  @override
  String insightsGoalUnder(String distance, String goal) {
    return 'cu $distance sub obiectivul de $goal';
  }

  @override
  String insightsGoalOver(String distance, String goal) {
    return 'cu $distance peste obiectivul de $goal';
  }

  @override
  String insightsGoalReached(int reached, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de nopți',
      few: '$count nopți',
      one: '$count noapte',
    );
    return '$reached din $_temp0 au atins obiectivul.';
  }

  @override
  String get insightsBedAndWake => 'Culcare și trezire';

  @override
  String insightsTargets(String bed, String wake) {
    return 'obiective $bed – $wake';
  }

  @override
  String insightsClockRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get insightsOnAverage => 'în medie';

  @override
  String insightsBedWakeSemantic(String bed, String wake) {
    return 'Orele de culcare și trezire pe noapte, în medie de la $bed la $wake';
  }

  @override
  String get insightsSunTitle => 'Culcare, trezire și soare';

  @override
  String insightsDaylightLength(String length) {
    return 'Lumină naturală $length';
  }

  @override
  String insightsSunSemantic(String sunset, String sunrise) {
    return 'Orele de culcare și trezire pe noapte față de lumina zilei, apus $sunset, răsărit $sunrise';
  }

  @override
  String get insightsAsleep => 'Somn';

  @override
  String get insightsDaylight => 'Lumina zilei';

  @override
  String get insightsWakeAroundSunrise => 'Te trezești în jurul răsăritului.';

  @override
  String insightsWakeBeforeSunrise(String duration) {
    return 'Te trezești cu circa $duration înainte de răsărit.';
  }

  @override
  String insightsWakeAfterSunrise(String duration) {
    return 'Te trezești la circa $duration după răsărit.';
  }

  @override
  String insightsDaysAsLong(String day) {
    return 'Zilele sunt la fel de lungi ca pe $day.';
  }

  @override
  String insightsDaysShorter(String duration, String day) {
    return 'Zilele sunt cu $duration mai scurte decât pe $day.';
  }

  @override
  String insightsDaysLonger(String duration, String day) {
    return 'Zilele sunt cu $duration mai lungi decât pe $day.';
  }

  @override
  String insightsDayInYear(String day, int year) {
    return '$day $year';
  }

  @override
  String get insightsRegularity => 'Regularitate';

  @override
  String get insightsBedSpread => 'Variația orei de culcare';

  @override
  String get insightsWakeSpread => 'Variația orei de trezire';

  @override
  String insightsSpreadValue(String duration) {
    return '± $duration';
  }

  @override
  String get insightsSpreadSame => 'La fel de constant';

  @override
  String insightsSpreadSteadier(String duration) {
    return 'Cu $duration mai constant';
  }

  @override
  String insightsSpreadLessSteady(String duration) {
    return 'Cu $duration mai puțin constant';
  }

  @override
  String get insightsSpreadNote =>
      'Cât se abate o noapte obișnuită de la ora ta medie.';

  @override
  String get insightsStages => 'Faze';

  @override
  String insightsStagesNote(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de nopți',
      few: '$count nopți',
      one: 'o noapte',
    );
    return '$_temp0 · noapte medie';
  }

  @override
  String get insightsSleepDebt => 'Datorie de somn';

  @override
  String get insightsDebtLastDays => 'ultimele 14 zile';

  @override
  String get insightsDebtOverLastDays => 'în ultimele 14 zile';

  @override
  String get insightsDebtOverTheseDays => 'în aceste 14 zile';

  @override
  String insightsDebtSemanticLastDays(String debt) {
    return 'Datorie de somn în ultimele 14 zile: $debt';
  }

  @override
  String insightsDebtSemanticPeriod(String period, String debt) {
    return 'Datorie de somn în $period: $debt';
  }

  @override
  String insightsDebtNote(String goal) {
    return 'Fiecare noapte sub $goal o mărește; fiecare noapte peste o mai micșorează.';
  }

  @override
  String get insightsFactors => 'Factori';

  @override
  String get insightsLast90Days => 'ultimele 90 de zile';

  @override
  String get insightsFactorsWaiting =>
      'Un factor apare când are 5 nopți cu el și 5 fără, în ultimele 90 de zile.';

  @override
  String get insightsFactorsIntro =>
      'Nopțile tale cu fiecare factor, față de nopțile fără el. Nu o cauză, doar ce s-a întâmplat.';

  @override
  String get insightsFactorBarsScore =>
      'Bare: scorul în acele nopți, față de nopțile fără. Atinge una ca s-o citești.';

  @override
  String get insightsFactorBarsTimeAsleep =>
      'Bare: minute de somn în acele nopți, față de nopțile fără. Atinge una ca s-o citești.';

  @override
  String get insightsFactorActiveDay => 'Zi activă';

  @override
  String get insightsFactorWorkout => 'Antrenament';

  @override
  String get insightsFactorLateWorkout => 'Antrenament târziu';

  @override
  String get insightsTagCaffeineLate => 'Cofeină târziu';

  @override
  String get insightsTagAlcohol => 'Alcool';

  @override
  String get insightsTagLateMeal => 'Masă târzie';

  @override
  String get insightsTagExercise => 'Sport';

  @override
  String get insightsTagStress => 'Stres';

  @override
  String get insightsTagScreenInBed => 'Ecran în pat';

  @override
  String get insightsTagNap => 'Somn de zi';

  @override
  String get insightsTagUnwell => 'Indispoziție';

  @override
  String get insightsTagInSentenceCaffeineLate => 'cofeină târziu';

  @override
  String get insightsTagInSentenceAlcohol => 'alcool';

  @override
  String get insightsTagInSentenceLateMeal => 'masă târzie';

  @override
  String get insightsTagInSentenceExercise => 'sport';

  @override
  String get insightsTagInSentenceStress => 'stres';

  @override
  String get insightsTagInSentenceScreenInBed => 'ecran în pat';

  @override
  String get insightsTagInSentenceNap => 'somn de zi';

  @override
  String get insightsTagInSentenceUnwell => 'indispoziție';

  @override
  String get insightsNightsWithCaffeineLate => 'cu cofeină târziu';

  @override
  String get insightsNightsWithAlcohol => 'cu alcool';

  @override
  String get insightsNightsWithLateMeal => 'cu o masă târzie';

  @override
  String get insightsNightsWithExercise => 'cu sport';

  @override
  String get insightsNightsWithStress => 'cu stres';

  @override
  String get insightsNightsWithScreenInBed => 'cu ecran în pat';

  @override
  String get insightsNightsAfterNap => 'după un somn de zi';

  @override
  String get insightsNightsWhenUnwell => 'când nu te-ai simțit bine';

  @override
  String get insightsNightsAfterActiveDay => 'după o zi activă';

  @override
  String get insightsNightsAfterWorkout => 'după un antrenament';

  @override
  String get insightsNightsAfterLateWorkout => 'după un antrenament târziu';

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
      other: 'cele $count de nopți',
      few: 'cele $count nopți',
      one: 'singura noapte',
    );
    String _temp1 = intl.Intl.selectLogic(score, {
      'lower': 'scorul a fost cu $points mai mic',
      'higher': 'scorul a fost cu $points mai mare',
      'other': 'scorul a fost același',
    });
    String _temp2 = intl.Intl.selectLogic(slept, {
      'less': 'ai dormit cu $duration mai puțin',
      'more': 'ai dormit cu $duration mai mult',
      'other': 'ai dormit la fel de mult',
    });
    return 'În $_temp0 $nights, $_temp1 și $_temp2.';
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
      other: 'cele $count de nopți',
      few: 'cele $count nopți',
      one: 'singura noapte',
    );
    String _temp1 = intl.Intl.selectLogic(score, {
      'lower': 'scorul a fost cu $points mai mic',
      'higher': 'scorul a fost cu $points mai mare',
      'other': 'scorul a fost același',
    });
    String _temp2 = intl.Intl.selectLogic(slept, {
      'less': 'ai dormit cu $duration mai puțin',
      'more': 'ai dormit cu $duration mai mult',
      'other': 'ai dormit la fel de mult',
    });
    return 'Din $source. În $_temp0 $nights, $_temp1 și $_temp2.';
  }

  @override
  String insightsFactorProgressWith(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total de nopți',
      few: '$total nopți',
      one: '$total noapte',
    );
    return '$count din $_temp0 cu';
  }

  @override
  String insightsFactorProgressWithout(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total de nopți',
      few: '$total nopți',
      one: '$total noapte',
    );
    return '$count din $_temp0 fără';
  }

  @override
  String insightsGatheringOne(String first) {
    return '$first încă adună nopți.';
  }

  @override
  String insightsGatheringTwo(String first, String second) {
    return '$first și $second încă adună nopți.';
  }

  @override
  String insightsGatheringMore(String first, String second, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'alte $count de etichete',
      few: 'alte $count etichete',
      one: 'încă o etichetă',
    );
    return '$first, $second și $_temp0 încă adună nopți.';
  }

  @override
  String get journalTitle => 'Jurnal';

  @override
  String get journalAddNight => 'Adaugă noapte';

  @override
  String get journalDeleteFailed =>
      'Nu am putut șterge noaptea. Încearcă din nou.';

  @override
  String get journalLoadFailedTitle => 'Nu am putut deschide nopțile';

  @override
  String get journalLoadFailedMessage => 'Ceva n-a mers bine pe acest telefon.';

  @override
  String get journalTryAgain => 'Încearcă din nou';

  @override
  String get journalEmptyTitle => 'Încă nicio noapte';

  @override
  String get journalEmptyMessage =>
      'Nopțile tale se vor aduna aici, câte una în fiecare dimineață.';

  @override
  String journalMonthAverages(int score, String duration) {
    return 'Medie $score · $duration';
  }

  @override
  String get journalDelete => 'Șterge';

  @override
  String get journalManual => 'Manual';

  @override
  String get journalEditNight => 'Editează noaptea';

  @override
  String get journalAddNightMessage =>
      'Orele de culcare și trezire dau un scor parțial.';

  @override
  String get journalEditNightMessage => 'Adăugată de tine · scor parțial';

  @override
  String get journalSave => 'Salvează';

  @override
  String get journalDeleteNight => 'Șterge noaptea';

  @override
  String get journalWakeNotAfterBed => 'Trezirea trebuie să fie după culcare';

  @override
  String journalTooLong(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'O noapte poate dura cel mult $hours de ore',
      few: 'O noapte poate dura cel mult $hours ore',
      one: 'O noapte poate dura cel mult o oră',
    );
    return '$_temp0';
  }

  @override
  String get journalInFuture => 'Această noapte nu s-a încheiat încă';

  @override
  String get journalWokeUpOn => 'Ziua trezirii';

  @override
  String journalDayTaken(String day) {
    return 'Ai deja o noapte pe $day';
  }

  @override
  String get journalOpenIt => 'Deschide-o';

  @override
  String get journalBedTime => 'Ora de culcare';

  @override
  String get journalWakeTime => 'Ora de trezire';

  @override
  String journalInBed(String duration) {
    return '$duration în pat';
  }

  @override
  String get journalSaveFailed =>
      'Nu am putut salva noaptea. Încearcă din nou.';

  @override
  String get journalWokeUpOnMessage =>
      'Noaptea aparține zilei în care te-ai trezit.';

  @override
  String get journalDone => 'Gata';

  @override
  String get journalToday => 'Azi';

  @override
  String get journalYesterday => 'Ieri';

  @override
  String get languageTitle => 'Limbă';

  @override
  String get languagePhone => 'Limba telefonului';

  @override
  String languagePhoneNow(String language) {
    return 'Limba telefonului ($language)';
  }

  @override
  String get languageSaveFailed => 'Nu am putut salva limba.';

  @override
  String get nightTagCaffeineLate => 'Cofeină târziu';

  @override
  String get nightTagAlcohol => 'Alcool';

  @override
  String get nightTagLateMeal => 'Masă târzie';

  @override
  String get nightTagExercise => 'Sport';

  @override
  String get nightTagStress => 'Stres';

  @override
  String get nightTagScreenInBed => 'Ecran în pat';

  @override
  String get nightTagNap => 'Somn de zi';

  @override
  String get nightTagUnwell => 'Indispoziție';

  @override
  String get nightTargetsReadFailed => 'Nu am putut citi obiectivele de somn.';

  @override
  String get nightTargetsSaveFailed => 'Nu am putut salva obiectivele de somn.';

  @override
  String get nightSettingsSection => 'Somn';

  @override
  String get nightSleepGoal => 'Obiectiv de somn';

  @override
  String get nightWakeUpBy => 'Trezire până la';

  @override
  String nightWakeOutOfRange(String earliest, String latest) {
    return 'Ora de trezire trebuie să fie între $earliest și $latest.';
  }

  @override
  String nightGoalTooLong(String longest) {
    return 'Obiectivul de somn poate fi de cel mult $longest.';
  }

  @override
  String get nightBed => 'Culcare';

  @override
  String get nightBedSubtitle => 'După obiectiv și fereastra inteligentă';

  @override
  String get nightSave => 'Salvează';

  @override
  String nightActivityWakeUpBy(String time) {
    return 'Trezire până la $time';
  }

  @override
  String nightActivitySmartFrom(String time) {
    return 'Trezire inteligentă de la $time';
  }

  @override
  String get nightActivitySnoozed => 'Amânată';

  @override
  String nightActivityRingsAgainAt(String time) {
    return 'Sună din nou la $time';
  }

  @override
  String get nightActivityGoodMorning => 'Bună dimineața';

  @override
  String nightActivityWakeUpByRangAt(String wake, String rang) {
    return 'Trezire până la $wake · a sunat la $rang';
  }

  @override
  String get nightActivityTapToEnd => 'Atinge ca să-ți închei noaptea';

  @override
  String nightActivitySnooze(String duration) {
    return 'Amână $duration';
  }

  @override
  String get nightActivityStop => 'Oprește';

  @override
  String get onboardingContinue => 'Continuă';

  @override
  String get onboardingNotNow => 'Nu acum';

  @override
  String get onboardingTryAgain => 'Încearcă din nou';

  @override
  String get onboardingSave => 'Salvează';

  @override
  String get onboardingBack => 'Înapoi';

  @override
  String get onboardingHaveAccount => 'Am deja un cont';

  @override
  String onboardingSystemAsksNext(String system) {
    return 'Urmează întrebarea $system.';
  }

  @override
  String get onboardingStoreAppleHealth => 'Apple Health';

  @override
  String get onboardingStoreHealthApp => 'Sănătate';

  @override
  String get onboardingStoreHealthConnect => 'Health Connect';

  @override
  String get onboardingFinishSignInFailed => 'Nu am putut finaliza conectarea.';

  @override
  String get onboardingWelcomeTitle => 'Somn, măsurat cu blândețe';

  @override
  String get onboardingWelcomeBody =>
      'Puff îți va învăța nopțile împreună cu tine. Câteva întrebări și începi chiar de diseară.';

  @override
  String get onboardingWelcomeStart => 'Să începem';

  @override
  String get onboardingReasonsTitle => 'Ce te aduce aici?';

  @override
  String get onboardingReasonsSubtitle =>
      'Alege tot ce se potrivește. Planul tău pornește de la ele.';

  @override
  String get onboardingReasonFallingAsleep => 'Adormirea';

  @override
  String get onboardingReasonSleepingThrough =>
      'Somn neîntrerupt toată noaptea';

  @override
  String get onboardingReasonWakingRested => 'Trezire odihnitoare';

  @override
  String get onboardingReasonUnderstandingSleep => 'Să-mi înțeleg somnul';

  @override
  String get onboardingReasonSnoring => 'Sforăitul';

  @override
  String get onboardingFactorsTitle => 'Ce îți afectează somnul?';

  @override
  String get onboardingFactorsSubtitle =>
      'Alege ce se aplică. Sfaturile tale și ce ascultă Puff pornesc de aici.';

  @override
  String get onboardingFactorStress => 'Stres';

  @override
  String get onboardingFactorSnoring => 'Sforăit';

  @override
  String get onboardingFactorLateScreens => 'Ecrane seara târziu';

  @override
  String get onboardingFactorIrregularSchedule => 'Program neregulat';

  @override
  String get onboardingFactorRacingThoughts => 'Gânduri care nu se opresc';

  @override
  String get onboardingFactorTemperature => 'Temperatură';

  @override
  String get onboardingFactorPartner => 'Partener';

  @override
  String get onboardingFactorChildren => 'Copii';

  @override
  String get onboardingFactorPet => 'Animal de companie';

  @override
  String get onboardingFactorNoise => 'Zgomot';

  @override
  String get onboardingFactorBathroomBreaks => 'Drumuri la baie';

  @override
  String get onboardingFactorCaffeine => 'Cofeină';

  @override
  String get onboardingFactorAlcohol => 'Alcool';

  @override
  String get onboardingSexTitle => 'Care e sexul tău?';

  @override
  String get onboardingSexSubtitle =>
      'Somnul se schimbă diferit de-a lungul vieții. Asta doar îți ajustează analizele.';

  @override
  String get onboardingSexFemale => 'Feminin';

  @override
  String get onboardingSexMale => 'Masculin';

  @override
  String get onboardingSexNotSaid => 'Prefer să nu spun';

  @override
  String get onboardingAgeTitle => 'Câți ani ai?';

  @override
  String get onboardingAgeSubtitle =>
      'Cât somn îți trebuie se schimbă cu vârsta.';

  @override
  String onboardingAgeUnit(int age) {
    String _temp0 = intl.Intl.pluralLogic(
      age,
      locale: localeName,
      other: 'de ani',
      few: 'ani',
      one: 'an',
    );
    return '$_temp0';
  }

  @override
  String get onboardingAgeNotSaid => 'Prefer să nu spun';

  @override
  String get onboardingConsentTitle => 'Datele tale de somn';

  @override
  String get onboardingConsentProcessTitle => 'Ce prelucrăm';

  @override
  String onboardingConsentProcessBody(String store) {
    return 'Cum te miști și cum sună camera ta noaptea, răspunsurile tale și, dacă permiți, $store.';
  }

  @override
  String get onboardingConsentWhereTitle => 'Unde ajung';

  @override
  String get onboardingConsentWhereBody =>
      'Fiecare noapte e salvată în contul tău și ajută la antrenarea modelului de somn GoodNight. La antrenare ajung și înregistrări scurte ale sunetelor nopții, chiar dacă dezactivezi „Salvează înregistrările”, precum și note tehnice, de exemplu când aplicația a fost deschisă sau a redat un sunet, întreruperi precum apelurile și volumul telefonului tău.';

  @override
  String get onboardingConsentAnalyticsTitle =>
      'Analizele de utilizare și rapoartele de erori sunt active';

  @override
  String onboardingConsentAnalyticsBody(String store) {
    return 'Legate de un ID aleatoriu, nu de numele tău. Acordul adaugă și rezultatele nopților măsurate de telefonul tău și sursa fiecărei nopți, niciodată valori din $store sau înregistrări. Le poți opri din Setări.';
  }

  @override
  String get onboardingConsentAgree => 'Accept și continui';

  @override
  String get onboardingConsentPolicy => 'Citește politica de confidențialitate';

  @override
  String get onboardingConsentReadOn => 'Citește mai departe';

  @override
  String get onboardingConsentNotReady =>
      'Încă nu? Răspunsurile tale rămân pe acest telefon până ești de acord.';

  @override
  String get onboardingConsentFailed =>
      'Nu am putut salva acordul. Încearcă din nou.';

  @override
  String get onboardingHealthPastTitle => 'Nopțile tale trecute';

  @override
  String onboardingHealthPastBody(String store) {
    return 'GoodNight citește nopțile pe care $store le are deja, ca planul tău să pornească de la ele.';
  }

  @override
  String get onboardingHealthStagesTitle => 'Faze de la ceas';

  @override
  String get onboardingHealthStagesBodyApple =>
      'Poartă un Apple Watch în pat și se adaugă fazele și pulsul lui.';

  @override
  String get onboardingHealthStagesBodyAndroid =>
      'Poartă un ceas sau o brățară în pat și se adaugă fazele și pulsul.';

  @override
  String get onboardingHealthReadOnlyTitle => 'Doar citire';

  @override
  String get onboardingHealthReadOnlyBody =>
      'Fără ceas? GoodNight merge și fără.';

  @override
  String onboardingHealthAllow(String store) {
    return 'Permite $store';
  }

  @override
  String get onboardingSleepSoFarTitle => 'Somnul tău de până acum';

  @override
  String onboardingSleepSoFarSubtitle(String store) {
    return 'Din $store. Atinge o oră ca s-o schimbi.';
  }

  @override
  String get onboardingSleepSoFarConfirm => 'Pare corect';

  @override
  String get onboardingUsualSleepTitle => 'Când dormi de obicei?';

  @override
  String get onboardingUsualSleepSubtitle => 'Le poți schimba oricând.';

  @override
  String onboardingNoHistory(String store) {
    return 'Încă nu există istoric de somn în $store, așa că pornește de la orele tale obișnuite.';
  }

  @override
  String get onboardingBedTime => 'Ora de culcare';

  @override
  String get onboardingWakeTime => 'Ora de trezire';

  @override
  String onboardingGoalLine(String goal) {
    return '$goal de somn · obiectivul tău';
  }

  @override
  String get onboardingGoalNote => 'Îl poți schimba în Setări.';

  @override
  String onboardingHealthNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ultimele tale $count de nopți',
      few: 'Ultimele tale $count nopți',
      one: 'Ultima ta noapte',
    );
    return '$_temp0';
  }

  @override
  String onboardingHealthSource(String store, String source) {
    return '$store · $source';
  }

  @override
  String get onboardingInBedOnAverage => 'în pat, în medie';

  @override
  String get onboardingUsualBedTime => 'Ora obișnuită de culcare';

  @override
  String get onboardingUsualWakeTime => 'Ora obișnuită de trezire';

  @override
  String onboardingChartNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ultimele $count de nopți',
      few: 'Ultimele $count nopți',
      one: 'Noaptea trecută',
    );
    return '$_temp0';
  }

  @override
  String onboardingChartSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Orele de culcare și trezire ale ultimelor $count de nopți',
      few: 'Orele de culcare și trezire ale ultimelor $count nopți',
      one: 'Orele de culcare și trezire ale ultimei nopți',
    );
    return '$_temp0';
  }

  @override
  String onboardingHealthSays(String time) {
    return 'Sănătate indică $time. Alege ce ți se pare adevărat.';
  }

  @override
  String onboardingTimeSemantics(String label, String time) {
    return '$label, $time';
  }

  @override
  String get onboardingWatchTitle => 'Porți ceas în pat?';

  @override
  String onboardingWatchSubtitle(String store) {
    return 'GoodNight îl citește din $store.';
  }

  @override
  String get onboardingWatchPhoneOnly => 'Nu, doar telefonul';

  @override
  String get onboardingWatchApple => 'Apple Watch';

  @override
  String get onboardingWatchOther => 'Alt ceas sau o brățară';

  @override
  String get onboardingWatchAny => 'Un ceas sau o brățară';

  @override
  String get onboardingWatchNote =>
      'Cu un ceas, fazele vin de la el, iar sunetele de la telefon.';

  @override
  String get onboardingTourMorningTitle =>
      'În fiecare dimineață, o reluare scurtă';

  @override
  String get onboardingTourMorningBody =>
      'Noaptea ta se derulează în câteva secunde, apoi raportul se așază.';

  @override
  String get onboardingListeningFailed => 'Nu am putut asculta camera.';

  @override
  String get onboardingListeningTitle => 'Hai să ascultăm camera ta';

  @override
  String get onboardingListeningTryIt =>
      'Încearcă acum: spune ceva sau bate din palme. Urmărește cum crește nivelul.';

  @override
  String get onboardingListeningAllow => 'Permite microfonul';

  @override
  String get onboardingListeningRefusedTitle => 'Puff nu îți aude camera';

  @override
  String get onboardingListeningRefusedBody =>
      'Fără microfon, telefonul nu îți aude nopțile. Îl poți permite mai târziu în Setări.';

  @override
  String get onboardingListeningPrompt => 'Tușește, vorbește sau fă un zgomot.';

  @override
  String get onboardingRoomLevelUnknown => 'Nivelul camerei necunoscut';

  @override
  String onboardingRoomLevel(int level) {
    String _temp0 = intl.Intl.pluralLogic(
      level,
      locale: localeName,
      other: 'Nivelul camerei: $level de decibeli',
      few: 'Nivelul camerei: $level decibeli',
      one: 'Nivelul camerei: un decibel',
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
  String get onboardingOpenSettings => 'Deschide Setări';

  @override
  String onboardingRoomRests(int level) {
    return 'Camera ta stă la $level dB';
  }

  @override
  String get onboardingRoomRestsNote =>
      'Noaptea, Puff notează ce trece peste acest nivel.';

  @override
  String get onboardingAlarmSaveFailed => 'Nu am putut salva alarma.';

  @override
  String get onboardingWakeUpBy => 'Trezire până la';

  @override
  String onboardingWakeUpBySemantics(String time) {
    return 'Trezire până la $time';
  }

  @override
  String get onboardingWindowOff => 'Oprită';

  @override
  String onboardingAlarmAtWake(String wake) {
    return 'La $wake, chiar și în somn profund.';
  }

  @override
  String onboardingAlarmBetween(String from, String wake) {
    return 'Între $from și $wake, în momentul tău cel mai ușor.';
  }

  @override
  String onboardingBedStays(String bed, String goal) {
    return 'Culcarea rămâne la $bed pentru obiectivul de $goal.';
  }

  @override
  String onboardingBedMoves(String bed, String goal) {
    return 'Culcarea se mută la $bed, ca să ai în continuare $goal.';
  }

  @override
  String onboardingNeverAfter(String wake) {
    return 'Niciodată după $wake.';
  }

  @override
  String get onboardingSetAlarm => 'Setează alarma';

  @override
  String get onboardingWakeSheetMessage =>
      'Trezirea inteligentă poate suna mai devreme, niciodată mai târziu.';

  @override
  String onboardingWakeOutOfRange(String earliest, String latest) {
    return 'Ora de trezire trebuie să fie între $earliest și $latest.';
  }

  @override
  String onboardingBedOutOfRange(String earliest, String latest) {
    return 'Ora de culcare trebuie să fie între $earliest și $latest.';
  }

  @override
  String get onboardingFirstMixTitle => 'Asta s-a auzit până acum.';

  @override
  String get onboardingFirstMixBody =>
      'Fă-l al tău: trage un sunet înăuntru sau afară, atinge-l ca să-i setezi volumul. Îl auzi imediat și se salvează ca primul tău mix.';

  @override
  String get onboardingNudgeOff => 'Memento de culcare oprit';

  @override
  String get onboardingNudgeTitle => 'Un memento înainte de culcare';

  @override
  String onboardingNudgeNoteTitle(String time) {
    return 'Un mesaj discret la $time';
  }

  @override
  String onboardingNudgeLeadHalfHour(String bed) {
    return 'Cu o jumătate de oră înainte de culcarea de la $bed.';
  }

  @override
  String onboardingNudgeLeadHour(String bed) {
    return 'Cu o oră înainte de culcarea de la $bed.';
  }

  @override
  String onboardingNudgeLeadMinutes(int minutes, String bed) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Cu $minutes de minute înainte de culcarea de la $bed.',
      few: 'Cu $minutes minute înainte de culcarea de la $bed.',
      one: 'Cu un minut înainte de culcarea de la $bed.',
    );
    return '$_temp0';
  }

  @override
  String get onboardingNudgeOnlyTitle => 'Doar acesta';

  @override
  String get onboardingNudgeOnlyBody =>
      'Fără noutăți și fără oferte. Doar mementoul pe care îl setezi.';

  @override
  String get onboardingNudgeChangeTitle => 'Îl schimbi cum vrei';

  @override
  String get onboardingNudgeChangeBody =>
      'Mută-l sau oprește-l oricând din Setări.';

  @override
  String get onboardingNudgeAllow => 'Permite notificările';

  @override
  String get onboardingNudgeDeclined =>
      'Fără memento deocamdată. Îl poți activa oricând din Setări › Notificări.';

  @override
  String get onboardingNudgeOffTitle => 'Notificările sunt oprite';

  @override
  String onboardingNudgeOffBody(String system, String time) {
    return 'Le-ai oprit la pasul alarmei. Activează-le în Setările $system și mementoul vine la $time.';
  }

  @override
  String get onboardingNudgeTurnOn => 'Activează';

  @override
  String get onboardingLocationRealTitle => 'Cerul adevărat';

  @override
  String get onboardingLocationRealBody =>
      'Scena din Diseară apune odată cu apusul tău și se trezește odată cu răsăritul tău.';

  @override
  String get onboardingLocationMorningTitle => 'Lumina dimineții';

  @override
  String get onboardingLocationMorningBody =>
      'În fiecare dimineață afli când a răsărit soarele, ca să prinzi lumina devreme.';

  @override
  String get onboardingLocationSeasonsTitle => 'Anotimpurile tale';

  @override
  String get onboardingLocationSeasonsBody =>
      'Analize pune lungimea zilelor tale lângă somnul tău.';

  @override
  String get onboardingLocationFromZone => 'După fusul tău orar';

  @override
  String get onboardingLocationTitle => 'Cerul tău';

  @override
  String get onboardingLocationAllow => 'Permite locația';

  @override
  String onboardingLocationPrivacy(String system) {
    return 'Doar aproximativ unde ești, și rămâne pe acest telefon. Urmează întrebarea $system.';
  }

  @override
  String get onboardingLocationRefused =>
      'Merge și așa. Setări › Orele soarelui poate folosi locația mai târziu.';

  @override
  String onboardingLocationRefusedCity(String city) {
    return 'Merge și așa. Răsăritul și apusul vor veni din fusul tău orar, $city. Setări › Orele soarelui poate folosi locația mai târziu.';
  }

  @override
  String onboardingLocationSkyLabel(String month, String dayLength) {
    return '$month · $dayLength';
  }

  @override
  String get onboardingBuildingTitle => 'Îți construim planul';

  @override
  String get onboardingBuildingBody => 'Din răspunsurile tale, pas cu pas.';

  @override
  String get onboardingSeeMyPlan => 'Vezi planul';

  @override
  String onboardingPlanTargets(String wake, String goal) {
    return 'Trezire $wake, $goal de somn';
  }

  @override
  String onboardingPlanTargetsResult(String bed, String lightsOut) {
    return 'culcare la $bed, lumina stinsă până la $lightsOut';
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
      other: 'încă $count',
      few: 'încă $count',
      one: 'încă unul',
    );
    return '$first, $second, $third și $_temp0';
  }

  @override
  String onboardingPlanConcernsResult(int count, String countWord) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'raportul tău le urmărește pe toate cele $countWord',
      few: 'raportul tău le urmărește pe toate cele $countWord',
      two: 'raportul tău le urmărește pe amândouă',
      one: 'raportul tău urmărește asta',
    );
    return '$_temp0';
  }

  @override
  String onboardingPlanCountWord(String count) {
    String _temp0 = intl.Intl.selectLogic(count, {
      '3': 'trei',
      '4': 'patru',
      '5': 'cinci',
      '6': 'șase',
      '7': 'șapte',
      '8': 'opt',
      '9': 'nouă',
      '10': 'zece',
      'other': '$count',
    });
    return '$_temp0';
  }

  @override
  String onboardingPlanRoomResult(int level) {
    return 'Puff notează sunetele de peste $level dB';
  }

  @override
  String onboardingPlanWatch(int count, String source) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$source, ultimele $count de nopți',
      few: '$source, ultimele $count nopți',
      one: '$source, noaptea trecută',
    );
    return '$_temp0';
  }

  @override
  String onboardingPlanWatchAverage(String asleep) {
    return '$asleep în medie';
  }

  @override
  String onboardingPlanWatchAverageGain(String asleep, String gain) {
    return '$asleep în medie · $gain de câștigat';
  }

  @override
  String onboardingPlanSunrise(String time) {
    return 'Răsăritul la $time, acolo unde ești';
  }

  @override
  String onboardingPlanSmartWindow(String from, String wake) {
    return 'fereastră inteligentă $from – $wake';
  }

  @override
  String onboardingPlanWakeAt(String wake) {
    return 'trezire la $wake';
  }

  @override
  String get onboardingConcernFallingAsleep => 'adormirea';

  @override
  String get onboardingConcernWakingAtNight => 'trezirile din timpul nopții';

  @override
  String get onboardingConcernWakingTired => 'oboseala la trezire';

  @override
  String get onboardingConcernSnoring => 'sforăitul';

  @override
  String get onboardingConcernUnderstandingSleep => 'înțelegerea somnului';

  @override
  String get onboardingConcernStress => 'stresul';

  @override
  String get onboardingConcernLateScreens => 'ecranele seara târziu';

  @override
  String get onboardingConcernIrregularSchedule => 'un program neregulat';

  @override
  String get onboardingConcernRacingThoughts => 'gândurile care nu se opresc';

  @override
  String get onboardingConcernTemperature => 'temperatura camerei';

  @override
  String get onboardingConcernPartner => 'un partener';

  @override
  String get onboardingConcernChildren => 'copiii';

  @override
  String get onboardingConcernPet => 'un animal de companie';

  @override
  String get onboardingConcernNoise => 'zgomotul';

  @override
  String get onboardingConcernBathroomBreaks => 'drumurile la baie';

  @override
  String get onboardingConcernCaffeine => 'cofeina târziu';

  @override
  String get onboardingConcernAlcohol => 'alcoolul';

  @override
  String get onboardingSummaryChapter => 'CAPITOLUL 3 · PLANUL TĂU';

  @override
  String get onboardingSummaryTitle => 'Planul tău';

  @override
  String onboardingSummaryReminder(String time) {
    return 'Memento de culcare la $time';
  }

  @override
  String get onboardingStagesApple => 'Faze de la Apple Watch';

  @override
  String get onboardingStagesWatch => 'Faze de la ceasul tău';

  @override
  String get onboardingSoundsPhone => 'Sunete de la telefon';

  @override
  String get onboardingMovementPhone => 'Mișcare de la telefonul de pe saltea';

  @override
  String get onboardingJournalNights => 'Nopțile pe care le adaugi în Jurnal';

  @override
  String get onboardingJournalMicOff =>
      'Microfonul e oprit, așa că telefonul nu măsoară';

  @override
  String get onboardingEveryNight => 'În fiecare noapte';

  @override
  String onboardingGoalPerNight(String goal) {
    return '$goal pe noapte';
  }

  @override
  String onboardingSmartFrom(String time) {
    return 'Trezire inteligentă de la $time';
  }

  @override
  String get onboardingSignInFailed => 'Nu am putut să te conectăm.';

  @override
  String get onboardingSignInTitle => 'Păstrează-ți nopțile';

  @override
  String get onboardingSignInBody =>
      'Nopțile și abonamentul rămân în contul tău, pe acest telefon și pe următorul.';

  @override
  String get onboardingSignInApple => 'Conectează-te cu Apple';

  @override
  String get onboardingSignInGoogle => 'Continuă cu Google';

  @override
  String get onboardingSignInEmail => 'Continuă cu e-mail';

  @override
  String get onboardingSoundsGathering => 'Adunăm sunetele nopții';

  @override
  String get onboardingSoundsOfflineTitle => 'Sunetele au nevoie de conexiune';

  @override
  String get onboardingSoundsFailedTitle => 'Sunetele nu s-au putut încărca';

  @override
  String get onboardingSoundsOfflineBody =>
      'GoodNight își aduce sunetele de noapte o singură dată. Apoi merg offline.';

  @override
  String get onboardingSoundsFailedBody =>
      'GoodNight încearcă din nou singur în câteva clipe.';

  @override
  String onboardingTrialTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Primele tale $count de nopți sunt gratuite',
      few: 'Primele tale $count nopți sunt gratuite',
      one: 'Prima ta noapte e gratuită',
    );
    return '$_temp0';
  }

  @override
  String get onboardingTrialTonight => 'La noapte';

  @override
  String onboardingTrialNight(int night) {
    return 'Noaptea $night';
  }

  @override
  String get onboardingTrialOpensTitle => 'La noapte: totul se deschide';

  @override
  String get onboardingTrialOpensLine => 'Azi nu plătești nimic.';

  @override
  String onboardingTrialReminderTitle(int night) {
    return 'Noaptea $night: îți amintim';
  }

  @override
  String get onboardingTrialReminderLine =>
      'Un mesaj cu două zile înainte de final.';

  @override
  String get onboardingTrialCheckDate => 'Verifică data în Setări.';

  @override
  String onboardingTrialPlanTitle(int night) {
    return 'După noaptea $night: începe planul tău';
  }

  @override
  String get onboardingTrialPlanLine =>
      'Anulează oricând înainte și nu se încasează nimic.';

  @override
  String onboardingTrialTryFor(String price) {
    return 'Încearcă pentru $price';
  }

  @override
  String onboardingTrialNightsLabel(int count, int reminder) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count de nopți gratuite de la noapte, cu un memento în noaptea $reminder.',
      few:
          '$count nopți gratuite de la noapte, cu un memento în noaptea $reminder.',
      one:
          '1 noapte gratuită de la noapte, cu un memento în noaptea $reminder.',
    );
    return '$_temp0';
  }

  @override
  String onboardingTrialNightsLabelNoReminder(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de nopți gratuite de la noapte.',
      few: '$count nopți gratuite de la noapte.',
      one: '1 noapte gratuită de la noapte.',
    );
    return '$_temp0';
  }

  @override
  String get reminderChannelName => 'Memento de culcare';

  @override
  String get reminderChannelDescription =>
      'Un mesaj înainte de ora de culcare.';

  @override
  String get reminderNotificationTitle => 'E timpul să te liniștești';

  @override
  String reminderNotificationBody(String time, String goal) {
    return 'Culcarea la $time îți păstrează obiectivul de $goal.';
  }

  @override
  String get reminderUnreadable =>
      'Nu am putut citi mementoul de culcare. Afișăm valoarea implicită.';

  @override
  String get reminderNotSaved => 'Nu am putut salva mementoul de culcare.';

  @override
  String get reminderSection => 'Notificări';

  @override
  String get reminderTitle => 'Memento de culcare';

  @override
  String get reminderOff => 'Oprit';

  @override
  String get reminderNotificationsOff =>
      'Notificările sunt oprite: mementoul nu poate apărea.';

  @override
  String reminderSheetMessage(String time) {
    return 'Înainte de culcare la $time, după ora de trezire și obiectivul de somn.';
  }

  @override
  String reminderAt(String time) {
    return 'La $time';
  }

  @override
  String get reminderRemindMe => 'Amintește-mi';

  @override
  String reminderLeadBefore(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Cu $minutes min înainte',
      few: 'Cu $minutes min înainte',
      one: 'Cu $minutes min înainte',
    );
    return '$_temp0';
  }

  @override
  String get reminderRefusedTitle => 'Notificările sunt oprite';

  @override
  String reminderRefusedMessage(String system) {
    return 'Mementoul e activ, dar $system nu îl va afișa până nu permiți notificările.';
  }

  @override
  String get reminderTurnOn => 'Activează';

  @override
  String get reminderNotNow => 'Nu acum';

  @override
  String get reviewTitle => 'Îți place GoodNight?';

  @override
  String get reviewMessage => 'Răspunsul tău ne ajută să ne îmbunătățim.';

  @override
  String get reviewYes => 'Da!';

  @override
  String get reviewNo => 'Nu prea';

  @override
  String get reviewClose => 'Închide';

  @override
  String get reviewThanksTitle => 'Mulțumim că ne-ai spus';

  @override
  String get reviewThanksMessage => 'Spune-ne ce să îmbunătățim și ne uităm.';

  @override
  String get reviewWriteToUs => 'Scrie-ne';

  @override
  String get soundsSettingsUnreadable =>
      'Nu am putut citi Salvează înregistrările. Afișăm valoarea implicită.';

  @override
  String get soundsSettingsNotSaved =>
      'Nu am putut salva Salvează înregistrările.';

  @override
  String get soundsSettingsSection => 'Sunetele nopții';

  @override
  String get soundsSaveClips => 'Salvează înregistrările';

  @override
  String get soundsSaveClipsSubtitle =>
      'În ambele cazuri, sunetele sunt notate, iar înregistrările sunt trimise pentru antrenarea GoodNight';

  @override
  String get soundsQuestionsTitle => 'Ajută-l pe Puff să învețe';

  @override
  String soundsQuestionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Trei sunete de care nu suntem siguri.',
      few: 'Trei sunete de care nu suntem siguri.',
      two: 'Două sunete de care nu suntem siguri.',
      one: 'Un sunet de care nu suntem siguri.',
    );
    return '$_temp0';
  }

  @override
  String get soundsStopClip => 'Oprește înregistrarea';

  @override
  String get soundsPlayClip => 'Redă înregistrarea';

  @override
  String get soundsQuestionsThanks =>
      'Mulțumim! Asta îl ajută pe Puff să învețe.';

  @override
  String get soundsYes => 'Da';

  @override
  String get soundsNo => 'Nu';

  @override
  String get soundsWhatWasIt => 'Ce a fost?';

  @override
  String get soundsSomethingElse => 'Altceva';

  @override
  String get soundsAskSnoring => 'A fost sforăit?';

  @override
  String get soundsAskCough => 'A fost o tuse?';

  @override
  String get soundsAskSpeech => 'A fost vorbit?';

  @override
  String get soundsAskNoise => 'A fost un zgomot puternic?';

  @override
  String get soundsKindSnoring => 'Sforăit';

  @override
  String get soundsKindCough => 'Tuse';

  @override
  String get soundsKindSpeech => 'Vorbit';

  @override
  String get soundsKindNoise => 'Zgomot puternic';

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
    return '$kind · $amount · tip necunoscut';
  }

  @override
  String get soundsChipAll => 'Toate';

  @override
  String get soundsChipNoise => 'Zgomot';

  @override
  String get soundsNoClipsSnoring => 'Nu mai sunt înregistrări cu sforăit.';

  @override
  String get soundsNoClipsCough => 'Nu mai sunt înregistrări cu tuse.';

  @override
  String get soundsNoClipsSpeech => 'Nu mai sunt înregistrări cu vorbit.';

  @override
  String get soundsNoClipsNoise =>
      'Nu mai sunt înregistrări cu zgomote puternice.';

  @override
  String get soundsNoneSnoring => 'Niciun sforăit auzit.';

  @override
  String get soundsNoneCough => 'Nicio tuse auzită.';

  @override
  String get soundsNoneSpeech => 'Niciun vorbit auzit.';

  @override
  String get soundsNoneNoise => 'Niciun zgomot puternic auzit.';

  @override
  String soundsSpan(String from, String to) {
    return '$from–$to';
  }

  @override
  String get soundsPageTitle => 'Sunetele nopții';

  @override
  String get soundsDeleteFailed =>
      'Nu am putut șterge înregistrarea. Încearcă din nou.';

  @override
  String get soundsNightGoneTitle => 'Această noapte nu mai există';

  @override
  String get soundsNightGoneMessage => 'Poate a fost ștearsă.';

  @override
  String get soundsBack => 'Înapoi';

  @override
  String get soundsNightFailedTitle => 'Nu am putut deschide noaptea';

  @override
  String get soundsNightFailedMessage => 'Întoarce-te și încearcă din nou.';

  @override
  String soundsHeaderClips(String night, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$night · $count de înregistrări',
      few: '$night · $count înregistrări',
      one: '$night · o înregistrare',
    );
    return '$_temp0';
  }

  @override
  String soundsHeaderSounds(String night, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$night · $count de sunete',
      few: '$night · $count sunete',
      one: '$night · un sunet',
    );
    return '$_temp0';
  }

  @override
  String get soundsClipsOff =>
      '„Salvează înregistrările” este oprit, așa că aceste sunete nu pot fi redate.';

  @override
  String get soundsSettingsLink => 'Setări';

  @override
  String soundsMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Încă $count de sunete.',
      few: 'Încă $count sunete.',
      one: 'Încă un sunet.',
    );
    return '$_temp0';
  }

  @override
  String get soundsPlay => 'Redă';

  @override
  String get soundsDelete => 'Șterge';

  @override
  String soundsDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de sunete șterse',
      few: '$count sunete șterse',
      one: 'Înregistrare ștearsă',
    );
    return '$_temp0';
  }

  @override
  String get soundsUndo => 'Anulează';

  @override
  String soundsClipPlace(String time, int index, int total) {
    return '$time · $index din $total';
  }

  @override
  String get soundsClipNotPlayed => 'Nu am putut reda această înregistrare.';

  @override
  String soundsDeleteSounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Șterge $count de sunete',
      few: 'Șterge $count sunete',
      one: 'Șterge',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardTitle => 'Sunete';

  @override
  String soundsCardShaded(String spans) {
    return 'Umbrit: sunetele tale rulau, $spans.';
  }

  @override
  String soundsCardPlayedSpan(String from, String to) {
    return '$from – $to';
  }

  @override
  String get soundsCardAllNight =>
      'Sunetele tale au rulat toată noaptea, așa că sunetele nopții nu au fost ascultate.';

  @override
  String get soundsCardListen => 'Ascultă noaptea';

  @override
  String get soundsCardSee => 'Vezi sunetele nopții';

  @override
  String soundsCardClips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de înregistrări',
      few: '$count înregistrări',
      one: 'o înregistrare',
    );
    return '$_temp0';
  }

  @override
  String soundsCardSounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de sunete',
      few: '$count sunete',
      one: 'un sunet',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardNone => 'Niciunul';

  @override
  String get soundsCardWearable =>
      'Ca să auzi sforăitul și vorbitul, începe noaptea din Diseară, cu telefonul pe pat.';

  @override
  String get soundsCardQuiet =>
      'O noapte liniștită. Fără sforăit, tuse sau vorbit.';

  @override
  String get soundsCardSnoring => 'Sforăit';

  @override
  String soundsCardCoughs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tuse',
      few: 'Tuse',
      one: 'Tuse',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardTalking => 'Vorbit';

  @override
  String soundsCardNoises(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zgomote puternice',
      few: 'Zgomote puternice',
      one: 'Zgomot puternic',
    );
    return '$_temp0';
  }

  @override
  String soundsCardCount(String value, String label) {
    return '$value $label';
  }

  @override
  String get soundsActivityPause => 'Pauză';

  @override
  String get soundsActivityPlay => 'Redă';

  @override
  String get soundsActivityStop => 'Oprește';

  @override
  String get soundscapeMixSaved => 'Mix salvat.';

  @override
  String get soundscapeMixNotSaved => 'Nu am putut salva mixul.';

  @override
  String get soundscapeTryAgain => 'Încearcă din nou';

  @override
  String get soundscapeNotPlayed => 'Nu am putut reda sunetele.';

  @override
  String soundscapeNotDownloadedNamed(String name) {
    return 'Nu am putut descărca $name.';
  }

  @override
  String get soundscapeNotDownloaded => 'Nu am putut descărca sunetele.';

  @override
  String get soundscapeGettingSounds => 'Se descarcă sunetele';

  @override
  String get soundscapeStopSounds => 'Oprește sunetele';

  @override
  String get soundscapePlaySounds => 'Redă sunetele';

  @override
  String get soundscapeSaveMix => 'Salvează mixul';

  @override
  String get soundscapeAllNight => 'Toată noaptea';

  @override
  String get soundscapeTimerTitle => 'Oprește sunetele după';

  @override
  String get soundscapeAllSoundsTitle => 'Toate sunetele';

  @override
  String get soundscapeAllSoundsMessage =>
      'Atinge un sunet ca să-l adaugi în mix.';

  @override
  String get soundscapeMixFullLead => 'Mixul tău e plin.';

  @override
  String soundscapeMixFullMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Încap $count de sunete: scoate unul din cerc ca să adaugi altul.',
      few: 'Încap $count sunete: scoate unul din cerc ca să adaugi altul.',
      one: 'Încape un singur sunet: scoate-l din cerc ca să adaugi altul.',
    );
    return '$_temp0';
  }

  @override
  String soundscapeMinutesLeft(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Au mai rămas $minutes min',
      few: 'Au mai rămas $minutes min',
      one: 'A mai rămas $minutes min',
    );
    return '$_temp0';
  }

  @override
  String soundscapeControlLine(String title, String left) {
    return '$title · $left';
  }

  @override
  String soundscapeGetting(String title) {
    return 'Se descarcă $title';
  }

  @override
  String soundscapePause(String title) {
    return 'Pauză $title';
  }

  @override
  String soundscapePlay(String title) {
    return 'Redă $title';
  }

  @override
  String get soundscapeCardTitle => 'Sunete';

  @override
  String soundscapeCardOn(String title, String timer) {
    return 'Sunete: $title, $timer';
  }

  @override
  String soundscapeCardOffLabel(String title) {
    return 'Sunete: $title, oprite';
  }

  @override
  String get soundscapeCardOff => 'Oprit';

  @override
  String get soundscapeCardAllNight =>
      'Sunetele tale rulează toată noaptea, așa că sunetele din noaptea asta nu vor fi ascultate.';

  @override
  String get soundscapePageFailedTitle => 'Sunetele nu s-au putut deschide';

  @override
  String get soundscapePageFailedMessage =>
      'Închide aplicația și deschide-o din nou.';

  @override
  String get soundscapePageLabel => 'SUNETE';

  @override
  String get soundscapePlaybackChannel => 'Sunete';

  @override
  String get soundscapePlaybackTitle => 'Sunetele tale rulează';

  @override
  String get soundscapeSaveMixTitle => 'Salvează mixul';

  @override
  String get soundscapeSaveMixMessage => 'Dă-i un nume mixului tău.';

  @override
  String get soundscapeRenameMixTitle => 'Redenumește mixul';

  @override
  String get soundscapeRenameMixMessage => 'Dă-i acestui mix un nume nou.';

  @override
  String get soundscapeMixNameLabel => 'Nume';

  @override
  String get soundscapeMixNameSave => 'Salvează';

  @override
  String get soundscapeMixRename => 'Redenumește';

  @override
  String get soundscapeMixDelete => 'Șterge';

  @override
  String get soundscapeMixDeleted => 'Mix șters.';

  @override
  String get soundscapeUndo => 'Anulează';

  @override
  String get soundscapeMixNotDeleted => 'Nu am putut șterge mixul.';

  @override
  String soundscapeMixesFull(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ai $count de mixuri salvate. Șterge unul ca să salvezi altul.',
      few: 'Ai $count mixuri salvate. Șterge unul ca să salvezi altul.',
      one: 'Ai un singur mix salvat. Șterge-l ca să salvezi altul.',
    );
    return '$_temp0';
  }

  @override
  String get soundscapeMixOptionsHint => 'Redenumește sau șterge';

  @override
  String get subscriptionPlanMonthly => 'Lunar';

  @override
  String get subscriptionPlanYearly => 'Anual';

  @override
  String get subscriptionPlanLifetime => 'Pe viață';

  @override
  String subscriptionPerMonth(String price) {
    return '$price/lună';
  }

  @override
  String subscriptionPerYear(String price) {
    return '$price/an';
  }

  @override
  String get subscriptionTitle => 'Obține GoodNight';

  @override
  String get subscriptionTitleTrial => 'Încearcă GoodNight gratis';

  @override
  String get subscriptionSubscribe => 'Abonează-te';

  @override
  String subscriptionTryFor(String price) {
    return 'Încearcă pentru $price';
  }

  @override
  String subscriptionTermsMonthly(String price) {
    return '$price. Se reînnoiește lunar până la anulare.';
  }

  @override
  String subscriptionTermsYearly(String price) {
    return '$price. Se reînnoiește anual până la anulare.';
  }

  @override
  String subscriptionTermsTrialMonthly(String trial, String price) {
    return '$trial gratis, apoi $price. Se reînnoiește lunar până la anulare.';
  }

  @override
  String subscriptionTermsTrialYearly(String trial, String price) {
    return '$trial gratis, apoi $price. Se reînnoiește anual până la anulare.';
  }

  @override
  String subscriptionDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de zile',
      few: '$count zile',
      one: 'o zi',
    );
    return '$_temp0';
  }

  @override
  String subscriptionWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de săptămâni',
      few: '$count săptămâni',
      one: 'o săptămână',
    );
    return '$_temp0';
  }

  @override
  String subscriptionMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de luni',
      few: '$count luni',
      one: 'o lună',
    );
    return '$_temp0';
  }

  @override
  String subscriptionYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de ani',
      few: '$count ani',
      one: 'un an',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTrialChip(String trial) {
    return '$trial gratis';
  }

  @override
  String get subscriptionNoTrial => 'fără probă';

  @override
  String get subscriptionToday => 'Azi';

  @override
  String get subscriptionTodayFree => 'Acces complet, gratis';

  @override
  String subscriptionDay(int day) {
    return 'Ziua $day';
  }

  @override
  String get subscriptionReminderLine =>
      'Îți amintim cu două zile înainte de final';

  @override
  String get subscriptionCheckDate => 'Verifică data în Setări';

  @override
  String subscriptionChargeLine(String price) {
    return 'Se percepe $price, dacă nu anulezi';
  }

  @override
  String subscriptionTodayPaid(String price) {
    return '$price, acces complet';
  }

  @override
  String get subscriptionEveryMonth => 'În fiecare lună';

  @override
  String get subscriptionEveryYear => 'În fiecare an';

  @override
  String subscriptionRenewsLine(String price) {
    return '$price se reînnoiește, până anulezi';
  }

  @override
  String subscriptionNothingBefore(int day) {
    return 'Anulezi oricând. Nu se percepe nimic înainte de ziua $day.';
  }

  @override
  String get subscriptionCancelInSettings => 'Anulezi oricând din Setări.';

  @override
  String subscriptionFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'o perioadă gratuită de $count de zile',
      few: 'o perioadă gratuită de $count zile',
      one: 'o zi gratuită',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'o perioadă gratuită de $count de săptămâni',
      few: 'o perioadă gratuită de $count săptămâni',
      one: 'o săptămână gratuită',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'o perioadă gratuită de $count de luni',
      few: 'o perioadă gratuită de $count luni',
      one: 'o lună gratuită',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'o perioadă gratuită de $count de ani',
      few: 'o perioadă gratuită de $count ani',
      one: 'un an gratuit',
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
    return 'Planul $trialPlan include $trial. Planul $plan începe azi la $price.';
  }

  @override
  String subscriptionWinBackElsewhere(
    String trialPlan,
    String length,
    String plan,
    String price,
  ) {
    return 'Planul $trialPlan include $length gratis. Planul $plan începe azi la $price.';
  }

  @override
  String get subscriptionShieldTitle => 'Nimic de plată';

  @override
  String subscriptionShieldLine(int day) {
    return 'înainte de ziua $day';
  }

  @override
  String get subscriptionShieldCancelTitle => 'Anulezi';

  @override
  String get subscriptionShieldCancelLine => 'oricând';

  @override
  String subscriptionShieldRemind(int day, String price, int reminder) {
    return 'Gratis până în ziua $day, apoi $price dacă nu anulezi. Îți amintim în ziua $reminder.';
  }

  @override
  String subscriptionShieldCheckDate(int day, String price) {
    return 'Gratis până în ziua $day, apoi $price dacă nu anulezi. Verifică data în Setări.';
  }

  @override
  String subscriptionShieldFree(int day, String price) {
    return 'Gratis până în ziua $day, apoi $price dacă nu anulezi.';
  }

  @override
  String subscriptionShieldMonthly(String price) {
    return '$price azi, apoi în fiecare lună până anulezi.';
  }

  @override
  String subscriptionShieldYearly(String price) {
    return '$price azi, apoi în fiecare an până anulezi.';
  }

  @override
  String get subscriptionNothingToRestore =>
      'Nu am găsit niciun abonament de restaurat.';

  @override
  String get subscriptionNotEntitled =>
      'Achiziția a reușit, dar nu e activă încă. Încearcă Restaurează.';

  @override
  String get subscriptionPending =>
      'Se așteaptă aprobarea. GoodNight se deschide imediat ce e aprobată.';

  @override
  String get subscriptionOffline =>
      'Nu ai conexiune. Conectează-te și încearcă din nou.';

  @override
  String get subscriptionStoreUnavailable =>
      'Achizițiile nu sunt disponibile pe acest dispozitiv.';

  @override
  String get subscriptionPlanUnavailable => 'Acest plan nu e disponibil acum.';

  @override
  String get subscriptionAlreadyOwned =>
      'Ai deja acest plan. Încearcă Restaurează.';

  @override
  String get subscriptionFailed => 'Ceva n-a mers bine. Încearcă din nou.';

  @override
  String get subscriptionFinishFailed =>
      'Nu am putut finaliza. Încearcă din nou.';

  @override
  String get subscriptionTryAgain => 'Încearcă din nou';

  @override
  String get subscriptionLastStep => 'Ultimul pas';

  @override
  String get subscriptionLoadFailedTitle => 'Nu am putut încărca planurile';

  @override
  String get subscriptionLoadFailedMessage =>
      'Verifică-ți conexiunea și încearcă din nou.';

  @override
  String get subscriptionRestore => 'Restaurează';

  @override
  String get subscriptionRestoring => 'Se restaurează…';

  @override
  String get subscriptionTerms => 'Termeni';

  @override
  String get subscriptionPrivacy => 'Confidențialitate';

  @override
  String get subscriptionReminderChannel => 'Memento perioadă gratuită';

  @override
  String get subscriptionReminderChannelInfo =>
      'Un mesaj cu două zile înainte să se încheie perioada gratuită.';

  @override
  String get subscriptionReminderTitle =>
      'Perioada gratuită se încheie în două zile';

  @override
  String get subscriptionReminderBody => 'Nu plătești nimic dacă anulezi azi.';

  @override
  String subscriptionRowTitle(String plan) {
    return 'GoodNight $plan';
  }

  @override
  String subscriptionEnds(String date) {
    return 'Se încheie pe $date';
  }

  @override
  String subscriptionFreeUntil(String date) {
    return 'Gratis până pe $date';
  }

  @override
  String subscriptionFreeUntilThen(String date, String price) {
    return 'Gratis până pe $date, apoi $price';
  }

  @override
  String subscriptionRenews(String date) {
    return 'Se reînnoiește pe $date';
  }

  @override
  String subscriptionRenewsAt(String date, String price) {
    return 'Se reînnoiește pe $date la $price';
  }

  @override
  String get subscriptionBillingIssue =>
      'Magazinul nu a putut încasa ultima plată. Actualizeaz-o în Gestionează abonamentul.';

  @override
  String get subscriptionManageFailed =>
      'Nu am putut deschide abonamentele din magazin.';

  @override
  String get subscriptionSection => 'Abonament';

  @override
  String get subscriptionManage => 'Gestionează abonamentul';

  @override
  String get subscriptionDeleteTitle => 'Ai un abonament activ';

  @override
  String get subscriptionDeleteMessage =>
      'Ștergerea contului nu îl anulează. Magazinul continuă să te taxeze până îl anulezi acolo.';

  @override
  String get subscriptionDeleteContinue => 'Continuă cu ștergerea';

  @override
  String subscriptionStartFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Începe $count de zile gratuite',
      few: 'Începe $count zile gratuite',
      one: 'Începe ziua gratuită',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Începe $count de săptămâni gratuite',
      few: 'Începe $count săptămâni gratuite',
      one: 'Începe săptămâna gratuită',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Începe $count de luni gratuite',
      few: 'Începe $count luni gratuite',
      one: 'Începe luna gratuită',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Începe $count de ani gratuiți',
      few: 'Începe $count ani gratuiți',
      one: 'Începe anul gratuit',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Acces complet, gratis $count de zile',
      few: 'Acces complet, gratis $count zile',
      one: 'Acces complet, gratis o zi',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Acces complet, gratis $count de săptămâni',
      few: 'Acces complet, gratis $count săptămâni',
      one: 'Acces complet, gratis o săptămână',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Acces complet, gratis $count de luni',
      few: 'Acces complet, gratis $count luni',
      one: 'Acces complet, gratis o lună',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Acces complet, gratis $count de ani',
      few: 'Acces complet, gratis $count ani',
      one: 'Acces complet, gratis un an',
    );
    return '$_temp0';
  }

  @override
  String subscriptionWinBackChip(String length) {
    return 'Bine ai revenit · $length gratis';
  }

  @override
  String subscriptionNothingBeforeDate(String date) {
    return 'Anulezi oricând. Până pe $date nu se percepe nimic.';
  }

  @override
  String subscriptionShieldLineDate(String date) {
    return 'înainte de $date';
  }

  @override
  String subscriptionShieldRemindDate(
    String date,
    String price,
    String reminder,
  ) {
    return 'Gratis până pe $date, apoi $price dacă nu anulezi. Pe $reminder îți amintim.';
  }

  @override
  String subscriptionShieldCheckSettingsDate(String date, String price) {
    return 'Gratis până pe $date, apoi $price dacă nu anulezi. Verifică data în Setări.';
  }

  @override
  String subscriptionShieldFreeDate(String date, String price) {
    return 'Gratis până pe $date, apoi $price dacă nu anulezi.';
  }

  @override
  String sunUpSince(String time) {
    return 'Soarele a răsărit la $time.';
  }

  @override
  String sunUpSinceAbout(String time) {
    return 'Soarele a răsărit pe la $time.';
  }

  @override
  String sunSunriseAt(String time) {
    return 'Răsăritul la $time.';
  }

  @override
  String sunSunriseAtAbout(String time) {
    return 'Răsăritul pe la $time.';
  }

  @override
  String get sunDaylightNow =>
      'Zece minute de lumină naturală acum te ajută să dormi la noapte.';

  @override
  String get sunDaylightSoon =>
      'Zece minute de lumină naturală curând după răsărit te ajută să dormi la noapte.';

  @override
  String get sunSection => 'Soare și cer';

  @override
  String get sunEstimated => 'Orele soarelui sunt estimate.';

  @override
  String get sunAllowLocationMessage =>
      'Permite locația pentru răsăritul și apusul tău.';

  @override
  String get sunAllowLocation => 'Permite locația';

  @override
  String get sunTimes => 'Orele soarelui';

  @override
  String get sunNotKnownYet => 'Încă necunoscut';

  @override
  String get sunUpAllDay => 'Soare toată ziua';

  @override
  String get sunDownAllDay => 'Fără soare toată ziua';

  @override
  String sunAllDayFromTimeZone(String times) {
    return '$times, după fusul tău orar';
  }

  @override
  String sunTimesFromTimeZone(String sunrise, String sunset) {
    return 'Pe la $sunrise și $sunset, după fusul tău orar';
  }

  @override
  String get sunFromLocation => 'După locația ta';

  @override
  String sunTimesValue(String sunrise, String sunset) {
    return '$sunrise · $sunset';
  }

  @override
  String get tonightGoodMorning => 'Bună dimineața';

  @override
  String get tonightGoodAfternoon => 'Bună ziua';

  @override
  String get tonightGoodEvening => 'Bună seara';

  @override
  String get tonightCheckIn => 'Cum ai dormit?';

  @override
  String get tonightSeeNight => 'Vezi noaptea';

  @override
  String get tonightStartSleep => 'Începe somnul';

  @override
  String tonightSourceAppleWatch(String source) {
    return 'Apple Watch · prin $source';
  }

  @override
  String tonightSourceWatch(String source) {
    return 'Ceasul tău · prin $source';
  }

  @override
  String get tonightTitle => 'Diseară';

  @override
  String tonightLastNightScore(int score) {
    return 'Noaptea trecută $score';
  }

  @override
  String get tonightAllowMicrophone => 'Permite microfonul';

  @override
  String tonightNoPhoneWatch(String link) {
    return 'Nopțile tale vin de la ceas. $link ca să măsori și cu telefonul.';
  }

  @override
  String tonightNoPhoneJournal(String link) {
    return 'Nopțile tale vin din Jurnal. $link ca să măsori cu telefonul.';
  }

  @override
  String get tonightLastNight => 'Noaptea trecută';

  @override
  String tonightTimeRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get tonightAsleep => 'de somn';

  @override
  String get tonightInBed => 'în pat';

  @override
  String get tonightToFallAsleep => 'până la adormire';

  @override
  String get tonightEstimated => 'Estimat de telefon';

  @override
  String get tonightTargetsSaveFailed =>
      'Nu am putut salva obiectivele de somn.';

  @override
  String get tonightBedSheetTitle => 'Ora de culcare';

  @override
  String tonightBedOutOfRange(String earliest, String latest) {
    return 'Ora de culcare trebuie să fie între $earliest și $latest.';
  }

  @override
  String get tonightSave => 'Salvează';

  @override
  String get trackedNightWakeUpBy => 'Trezire până la';

  @override
  String trackedNightWakeUpByTime(String time) {
    return 'Trezire până la $time';
  }

  @override
  String get trackedNightAlarmOff => 'Oprită';

  @override
  String get trackedNightAlarmTonight => 'Alarmă în noaptea asta';

  @override
  String get trackedNightWindowOff => 'Oprită';

  @override
  String trackedNightAlarmTooLate(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Poate suna cel mult la $hours de ore după început.',
      few: 'Poate suna cel mult la $hours ore după început.',
      one: 'Poate suna cel mult la o oră după început.',
    );
    return '$_temp0';
  }

  @override
  String trackedNightSmartWindow(String from, String wake) {
    return 'Între $from și $wake, în momentul tău cel mai ușor.';
  }

  @override
  String get trackedNightAlarmNotificationsOff =>
      'Notificările sunt oprite: Amână și Oprește doar în aplicație.';

  @override
  String get trackedNightNoAlarmTonight =>
      'Fără alarmă în noaptea asta. Închei tu noaptea dimineață.';

  @override
  String get trackedNightWakeSheetMessage =>
      'Trezirea inteligentă poate suna mai devreme, niciodată mai târziu.';

  @override
  String trackedNightWakeTooLate(int hours, String latest) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other:
          'Poate suna cel mult la $hours de ore după început. Acum, cel târziu la $latest.',
      few:
          'Poate suna cel mult la $hours ore după început. Acum, cel târziu la $latest.',
      one:
          'Poate suna cel mult la o oră după început. Acum, cel târziu la $latest.',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightSave => 'Salvează';

  @override
  String get trackedNightCheckInOpenFailedTitle =>
      'Nu am putut deschide noaptea';

  @override
  String get trackedNightCheckInOpenFailedMessage =>
      'Întoarce-te și încearcă din nou.';

  @override
  String get trackedNightBack => 'Înapoi';

  @override
  String get trackedNightFinishFailed =>
      'Nu am putut încheia noaptea. Încearcă din nou.';

  @override
  String get trackedNightFinishFailedLater =>
      'Nu am putut încheia noaptea. Încearcă din nou sau întoarce-te: se încheie data viitoare când deschizi GoodNight.';

  @override
  String get trackedNightBackToTonight => 'Înapoi la Diseară';

  @override
  String get trackedNightGoodMorning => 'Bună dimineața';

  @override
  String get trackedNightHowDoYouFeel => 'Cum te simți?';

  @override
  String trackedNightCheckInNight(String night, String start, String end) {
    return '$night · $start – $end';
  }

  @override
  String get trackedNightNoteLabel => 'Notă';

  @override
  String get trackedNightNoteHint => 'Ceva despre noapte? (opțional)';

  @override
  String get trackedNightSeeMyNight => 'Vezi noaptea';

  @override
  String get trackedNightTagsTonight => 'Diseară';

  @override
  String trackedNightTagsHealthSource(String store) {
    return 'Antrenamentele și pașii vin din $store.';
  }

  @override
  String get trackedNightTagsTitle => 'Etichete';

  @override
  String get trackedNightTagsEdit => 'Editează';

  @override
  String get trackedNightTagsNone => 'Nicio etichetă pentru această noapte.';

  @override
  String trackedNightWorkoutAt(String time) {
    return 'Antrenament $time';
  }

  @override
  String trackedNightWorkoutFrom(String time, String store) {
    return 'Antrenamentul de la $time a venit din $store.';
  }

  @override
  String get trackedNightDone => 'Gata';

  @override
  String get trackedNightDeleteFailed =>
      'Nu am putut șterge noaptea. Încearcă din nou.';

  @override
  String get trackedNightAnswerSaveFailed =>
      'Nu am putut salva răspunsul. Încearcă din nou.';

  @override
  String get trackedNightTagsSaveFailed =>
      'Nu am putut salva etichetele. Încearcă din nou.';

  @override
  String get trackedNightGoneTitle => 'Această noapte nu mai există';

  @override
  String get trackedNightGoneMessage => 'Poate a fost ștearsă.';

  @override
  String trackedNightStoppedPartial(String time) {
    return 'Oprit la $time · noapte parțială';
  }

  @override
  String get trackedNightWhy => 'De ce';

  @override
  String get trackedNightSources => 'Surse';

  @override
  String get trackedNightHowWeMeasure => 'Cum măsurăm';

  @override
  String trackedNightInterruptedBanner(String time) {
    return 'GoodNight s-a oprit la $time, așa că restul nopții nu a fost măsurat. Asta a prins.';
  }

  @override
  String get trackedNightNoMovementTitle => 'Nicio mișcare simțită';

  @override
  String get trackedNightNoMovementMessage =>
      'Diseară, pune telefonul pe saltea, lângă pernă, cu ecranul în jos.';

  @override
  String get trackedNightStages => 'Faze';

  @override
  String trackedNightMeasuredSpan(String start, String end) {
    return '$start – $end măsurat';
  }

  @override
  String trackedNightInBed(String duration) {
    return '$duration în pat';
  }

  @override
  String get trackedNightFeltAwful => 'Te-ai simțit groaznic';

  @override
  String get trackedNightFeltPoor => 'Te-ai simțit rău';

  @override
  String get trackedNightFeltOkay => 'Te-ai simțit așa și așa';

  @override
  String get trackedNightFeltGood => 'Te-ai simțit bine';

  @override
  String get trackedNightFeltGreat => 'Te-ai simțit excelent';

  @override
  String get trackedNightDeleteNight => 'Șterge noaptea';

  @override
  String trackedNightAsleepUntil(String time) {
    return 'Somn până la $time';
  }

  @override
  String get trackedNightTimeAsleep => 'Timp de somn';

  @override
  String get trackedNightFellAsleepIn => 'Adormire în';

  @override
  String get trackedNightNotRecorded => 'Neînregistrat';

  @override
  String get trackedNightNeverSettled => 'Fără adormire';

  @override
  String get trackedNightEfficiency => 'Eficiență';

  @override
  String trackedNightEfficiencyValue(int percent) {
    return '$percent %';
  }

  @override
  String get trackedNightWokeUp => 'Treziri';

  @override
  String trackedNightAwakenings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'de $count de ori',
      few: 'de $count ori',
      one: 'o dată',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightLowestHeartRate => 'Pulsul minim';

  @override
  String trackedNightHeartRateValue(int rate) {
    return '$rate bpm';
  }

  @override
  String get trackedNightHeartRateVariability =>
      'Variabilitatea frecvenței cardiace';

  @override
  String trackedNightHrvValue(int milliseconds) {
    return '$milliseconds ms';
  }

  @override
  String get trackedNightHowWeMeasureMessage =>
      'Fazele de pe telefon sunt estimări.';

  @override
  String get trackedNightGotIt => 'Am înțeles';

  @override
  String get trackedNightMovementTitle => 'Mișcare';

  @override
  String get trackedNightMovementBody =>
      'Pe saltea, telefonul simte când te întorci. Perioadele lungi de liniște contează ca somn ușor sau profund.';

  @override
  String get trackedNightSoundTitle => 'Sunet';

  @override
  String get trackedNightSoundBody =>
      'Microfonul aude cât de zgomotoasă e camera.';

  @override
  String get trackedNightEstimateTitle => 'O estimare, nu un diagnostic';

  @override
  String get trackedNightEstimateBody =>
      'Un telefon nu poate vedea somnul REM. Un ceas cu senzor de puls măsoară mai precis.';

  @override
  String trackedNightSourcesMessage(String watch, String store) {
    return '$watch a măsurat această noapte. GoodNight a citit-o din $store.';
  }

  @override
  String trackedNightSourcesStages(String watch) {
    return 'De la $watch, care măsoară după puls.';
  }

  @override
  String trackedNightSourcesTimesOnly(String watch) {
    return '$watch a dat orele somnului, fără faze.';
  }

  @override
  String get trackedNightSourcesHeartRateTitle => 'Puls';

  @override
  String trackedNightSourcesHeartRate(String watch, String store) {
    return 'De la $watch, citit din $store.';
  }

  @override
  String get trackedNightSourcesSoundsTitle => 'Sunete';

  @override
  String get trackedNightSourcesSoundsPhone => 'De la telefonul de pe pat.';

  @override
  String get trackedNightSourcesSoundsNone =>
      'Începe noaptea din Diseară, cu telefonul pe pat, ca să auzi sforăitul și vorbitul.';

  @override
  String get trackedNightSourcePhoneLowSignal =>
      'Telefon · doar ore, fără faze';

  @override
  String get trackedNightSourcePhoneTimes => 'Telefon · doar ore';

  @override
  String get trackedNightSourcePhoneStages => 'Telefon · faze estimate';

  @override
  String get trackedNightSourceManual => 'Manual · doar ore';

  @override
  String trackedNightSourceHealthTimes(String store) {
    return '$store · doar ore';
  }

  @override
  String trackedNightSourceWatch(String watch, String store) {
    return '$watch · prin $store';
  }

  @override
  String trackedNightSourceWatchTimes(String watch, String store) {
    return '$watch · prin $store · doar ore';
  }

  @override
  String trackedNightTitle(String weekday) {
    return 'Noaptea de $weekday';
  }

  @override
  String trackedNightOlderTitle(String weekday, String date) {
    return '$weekday, $date';
  }

  @override
  String get trackedNightScorePartial => 'Parțial';

  @override
  String get trackedNightScorePoor => 'Slab';

  @override
  String get trackedNightScoreFair => 'Acceptabil';

  @override
  String get trackedNightScoreGood => 'Bun';

  @override
  String get trackedNightScoreGreat => 'Excelent';

  @override
  String get trackedNightScoreTooShort => 'Prea scurt';

  @override
  String get trackedNightMicrophoneDenied =>
      'Activează microfonul în Setări ca să măsori noaptea.';

  @override
  String get trackedNightAlarmUnsupported =>
      'Acest telefon nu poate seta alarma. Oprește-o în noaptea asta.';

  @override
  String get trackedNightStartFailed =>
      'Nu am putut începe noaptea. Încearcă din nou.';

  @override
  String get trackedNightNotificationsOffTitle => 'Notificările sunt oprite';

  @override
  String get trackedNightNotificationsOffMessage =>
      'Alarma tot sună, dar pe telefonul blocat nu vor apărea Amână sau Oprește. Activează-le ca s-o oprești din ecranul de blocare.';

  @override
  String get trackedNightTurnOn => 'Activează';

  @override
  String get trackedNightStartAnyway => 'Începe oricum';

  @override
  String get trackedNightSetupTitle => 'Înainte de somn';

  @override
  String get trackedNightPlacementTitle => 'Telefonul pe saltea';

  @override
  String get trackedNightPlacementMessage =>
      'Lângă pernă, cu ecranul în jos. Îți simte mișcările și aude camera.';

  @override
  String get trackedNightCharging => 'Se încarcă. Totul e gata pentru noapte.';

  @override
  String get trackedNightPlugInTitle => 'Pune încărcătorul';

  @override
  String get trackedNightPlugInMessage =>
      'Măsurarea toată noaptea consumă multă baterie.';

  @override
  String get trackedNightStart => 'Începe';

  @override
  String get trackedNightShortTitle => 'Una scurtă';

  @override
  String trackedNightShortMessage(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other:
          '$minutes de minute sunt prea puțin ca să măsori o noapte. Renunți la ea?',
      few:
          '$minutes minute sunt prea puțin ca să măsori o noapte. Renunți la ea?',
      one: 'Un minut e prea puțin ca să măsori o noapte. Renunți la ea?',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightDiscard => 'Renunță';

  @override
  String get trackedNightKeepIt => 'Păstreaz-o';

  @override
  String get trackedNightDiscardFailed => 'Nu am putut renunța la noapte.';

  @override
  String trackedNightNotKept(String day) {
    return 'Nu am păstrat-o: ai deja o noapte pe $day';
  }

  @override
  String get trackedNightNoAlarm => 'Fără alarmă';

  @override
  String trackedNightSmartFrom(String time) {
    return 'Trezire inteligentă de la $time';
  }

  @override
  String trackedNightRingsAgainAt(String time) {
    return 'Sună din nou la $time';
  }

  @override
  String trackedNightWakeUpByRangAt(String wake, String rang) {
    return 'Trezire până la $wake · a sunat la $rang';
  }

  @override
  String trackedNightRangAt(String time) {
    return 'a sunat la $time';
  }

  @override
  String get trackedNightSnoozed => 'Amânată';

  @override
  String trackedNightSnooze(String duration) {
    return 'Amână $duration';
  }

  @override
  String get trackedNightNoSnoozesLeft => 'Nu mai sunt amânări';

  @override
  String get trackedNightHoldToStop => 'Ține apăsat ca s-o oprești';
}
