// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Catalan Valencian (`ca`).
class AppLocalizationsCa extends AppLocalizations {
  AppLocalizationsCa([String locale = 'ca']) : super(locale);

  @override
  String get accountDeleteRemovesData => 'Les teves dades a l\'app';

  @override
  String accountDeleteRemovesSignIn(String email) {
    return 'El teu inici de sessió ($email)';
  }

  @override
  String get accountDeleteSubscriptionNote =>
      'Això no cancel·la la subscripció: se\'t continuarà cobrant a través de la botiga d\'apps fins que la cancel·lis allà.';

  @override
  String get accountDeleteTitle => 'Elimina el compte';

  @override
  String get accountDeleteGuestTitle => 'Elimina les meves dades';

  @override
  String get accountDeleteIntro =>
      'Això elimina de manera permanent dels nostres servidors, immediatament:';

  @override
  String get accountDeleteAfter =>
      'Es tancarà la sessió. Això no es pot desfer.';

  @override
  String get accountDeleteAlmostDone =>
      'Gairebé fet: les teves dades s\'han eliminat, però l\'inici de sessió encara no. Torna-ho a provar per acabar.';

  @override
  String get accountDeleteFinish => 'Torna-ho a provar';

  @override
  String get accountDeleteConfirmTitle => 'Vols eliminar-ho tot?';

  @override
  String get accountDeleteConfirmBody =>
      'Les teves dades desapareixeran per sempre.';

  @override
  String get accountDeleteConfirmAppleBody =>
      'Les teves dades desapareixeran per sempre. Inicia sessió amb Apple per confirmar-ho.';

  @override
  String get accountDeleteConfirm => 'Elimina';

  @override
  String get accountDeleteSignInTitle => 'Confirma que ets tu';

  @override
  String get accountDeletePasswordBody =>
      'Introdueix la contrasenya per eliminar el compte.';

  @override
  String get accountDeleteSignInBody =>
      'Torna a iniciar sessió per eliminar el compte.';

  @override
  String get accountDeleteSignInGoogleBody =>
      'Torna a iniciar sessió amb Google per eliminar el compte.';

  @override
  String get accountDeleteSignInAppleBody =>
      'Torna a iniciar sessió amb Apple per eliminar el compte.';

  @override
  String get accountDeleteSignInOr => 'o';

  @override
  String get accountDeleteUnavailable =>
      'Encara no es poden eliminar comptes, així que no s\'ha eliminat res.';

  @override
  String get accountDeleteOffline =>
      'No tens connexió, així que no s\'ha eliminat res. Connecta\'t a internet i torna-ho a provar.';

  @override
  String get accountDeletePasswordWrong => 'La contrasenya no és correcta';

  @override
  String get accountDeleteOtherAccount =>
      'Aquest és un altre compte. Inicia sessió amb el que fas servir aquí.';

  @override
  String get accountDeleteTooManyRequests =>
      'Massa intents. Torna-ho a provar més tard';

  @override
  String get accountDeleteFailed =>
      'No s\'han pogut eliminar les dades. Torna-ho a provar';

  @override
  String get accountPrivacyTitle => 'Privadesa';

  @override
  String get accountPrivacyShareUsage => 'Comparteix dades d\'ús';

  @override
  String get accountPrivacyShareUsageInfo =>
      'Ús, informes d\'errors i resultats de les nits';

  @override
  String get accountPrivacyPolicy => 'Política de privadesa';

  @override
  String get accountPrivacySaveFailed =>
      'No s\'ha pogut desar la teva elecció. Torna-ho a provar';

  @override
  String get accountDeleteAlmostDoneTitle => 'Gairebé fet';

  @override
  String get accountDeleteAlmostDoneBody =>
      'les teves dades s\'han eliminat, però l\'inici de sessió encara no. Torna-ho a provar per acabar.';

  @override
  String get accountKeepNightsTitle => 'Conserva les teves nits';

  @override
  String get accountKeepNightsMessage =>
      'Amb un compte conserves les nits si canvies de telèfon.';

  @override
  String get accountDeletedTitle => 'Compte eliminat';

  @override
  String get accountDeletedMessage =>
      'Les teves nits ja no són en aquest telèfon ni al nostre servidor.';

  @override
  String get accountDeletedStartAgain => 'Torna a començar';

  @override
  String get accountSettingsTitle => 'Ajustos';

  @override
  String get accountSettingsAccount => 'Compte';

  @override
  String get accountSettingsHelp => 'Ajuda';

  @override
  String get accountSettingsHelpFeedback => 'Ajuda i comentaris';

  @override
  String get accountSettingsDataPrivacy => 'Dades i privadesa';

  @override
  String get accountCreate => 'Crea un compte';

  @override
  String get accountCreateInfo => 'Conserva les nits si canvies de telèfon';

  @override
  String get accountSignIn => 'Inicia sessió';

  @override
  String get accountSignedIn => 'Sessió iniciada';

  @override
  String get accountSignOut => 'Tanca la sessió';

  @override
  String get accountMethodEmail => 'Correu';

  @override
  String get accountShareAnalytics => 'Comparteix analítiques d\'ús';

  @override
  String get accountShareAnalyticsInfoAppleHealth =>
      'Mai valors d\'Apple Health ni gravacions';

  @override
  String get accountShareAnalyticsInfoHealthConnect =>
      'Mai valors de Health Connect ni gravacions';

  @override
  String get alarmNotificationTitle => 'Bon dia';

  @override
  String get alarmNotificationSnooze => 'Posposa';

  @override
  String get alarmNotificationStop => 'Atura';

  @override
  String get alarmChannel => 'Alarma';

  @override
  String get alarmSettingsUnreadable =>
      'No s\'han pogut llegir els ajustos de l\'alarma. Es mostren els predeterminats.';

  @override
  String get alarmSettingsNotSaved =>
      'No s\'han pogut desar els ajustos de l\'alarma.';

  @override
  String get alarmSection => 'Alarma';

  @override
  String get alarmNotificationsOffLead =>
      'Les notificacions estan desactivades:';

  @override
  String get alarmNotificationsOffMessage => 'Posposa i Atura només a l\'app.';

  @override
  String get alarmTurnOn => 'Activa';

  @override
  String get alarmSmartWindow => 'Finestra intel·ligent';

  @override
  String get alarmSmartWindowOff => 'Sona a la teva hora de despertar';

  @override
  String get alarmSmartWindowOn => 'Valor inicial d\'Abans de dormir';

  @override
  String get alarmSmartWindowMessage =>
      'Abans de dormir comença amb aquest valor cada nit.';

  @override
  String get alarmSnooze => 'Posposa';

  @override
  String get alarmSnoozeMessage => 'Quant triga a tornar a sonar.';

  @override
  String get alarmSnoozeLimit => 'Límit de posposicions';

  @override
  String get alarmSnoozeLimitMessage =>
      'Després de l\'última posposició, l\'alarma només ofereix Atura.';

  @override
  String get alarmOff => 'Cap';

  @override
  String get alarmNoLimit => 'Sense límit';

  @override
  String alarmSnoozes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count posposicions',
      one: '1 posposició',
    );
    return '$_temp0';
  }

  @override
  String get announcementsChannelName => 'Novetats de GoodNight';

  @override
  String get announcementsChannelDescription =>
      'Sons nous, funcions i consells.';

  @override
  String get appTitle => 'GoodNight';

  @override
  String get appStartFailedTitle => 'No s\'ha pogut iniciar';

  @override
  String get appStartFailedMessage =>
      'Comprova la connexió i torna-ho a provar.';

  @override
  String get appTryAgain => 'Torna-ho a provar';

  @override
  String get authSignIn => 'Inicia sessió';

  @override
  String get authSignUp => 'Crea un compte';

  @override
  String get authSignInWithEmail => 'Inicia sessió amb el correu';

  @override
  String get authEmail => 'Correu';

  @override
  String get authPassword => 'Contrasenya';

  @override
  String get authForgotPassword => 'Has oblidat la contrasenya?';

  @override
  String get authSwitchToSignUp => 'No tens compte? Crea\'n un';

  @override
  String get authSwitchToSignIn => 'Ja tens compte? Inicia sessió';

  @override
  String get authContinueWithGoogle => 'Continua amb Google';

  @override
  String get authContinueWithApple => 'Continua amb Apple';

  @override
  String get authUseEmail => 'Fes servir el correu';

  @override
  String get authOtherOptions => 'Altres opcions';

  @override
  String get authContinueAsGuest => 'Continua com a convidat';

  @override
  String get authSigningIn => 'Iniciant sessió…';

  @override
  String authTerms(String terms, String privacy) {
    return 'Si continues, acceptes les $terms i la $privacy.';
  }

  @override
  String get authTermsLink => 'Condicions';

  @override
  String get authPrivacyLink => 'Política de privadesa';

  @override
  String get authInvalidEmail => 'Introdueix un correu vàlid';

  @override
  String get authShortPassword => 'Fes servir almenys 6 caràcters';

  @override
  String get authResetSent =>
      'S\'ha enviat el correu per restablir la contrasenya';

  @override
  String get authSignInFailed =>
      'No s\'ha completat l\'inici de sessió. Torna-ho a provar.';

  @override
  String get authLinkFailed =>
      'No s\'ha pogut iniciar sessió. Torna-ho a provar.';

  @override
  String get authNotNow => 'Ara no';

  @override
  String get authReplaceGuestTitle => 'Vols fer servir el teu compte existent?';

  @override
  String get authReplaceGuestBody =>
      'Les nits d\'aquest telèfon es mantenen. A partir d\'ara s\'utilitzen els ajustos del compte.';

  @override
  String get authReplaceGuestConfirm => 'Fes servir el compte existent';

  @override
  String get authVerifyEmailTitle => 'Revisa el correu';

  @override
  String get authVerifyEmailBody =>
      'Toca l\'enllaç que t\'hem enviat per acabar de crear el compte. Continuarem tan aviat com es confirmi.';

  @override
  String get authSentTo => 'Enviat a';

  @override
  String get authWaitingForVerification => 'Esperant la confirmació…';

  @override
  String get authResendEmail => 'Torna a enviar el correu';

  @override
  String authResendIn(String seconds) {
    return 'Torna a enviar d\'aquí a $seconds s';
  }

  @override
  String get authEmailSent => 'Correu enviat';

  @override
  String get authUseAnotherAccount => 'Fes servir un altre correu';

  @override
  String get authChangeEmailTitle => 'Canvia el correu';

  @override
  String get authChangeEmailBody =>
      'T\'enviarem un enllaç nou. Les teves dades es queden en aquest compte.';

  @override
  String get authNewEmail => 'Correu nou';

  @override
  String get authSendLink => 'Envia l\'enllaç';

  @override
  String get authSignOutInstead => 'Millor tanca la sessió';

  @override
  String get authVerificationFailed =>
      'Alguna cosa ha fallat. Torna-ho a provar.';

  @override
  String get authTooManyEmails =>
      'Espera un minut abans d\'enviar un altre correu.';

  @override
  String get authErrorWrongCredentials =>
      'El correu o la contrasenya no són correctes';

  @override
  String get authErrorEmailInUse => 'Aquest correu ja està registrat';

  @override
  String get authErrorWeakPassword => 'La contrasenya és massa feble';

  @override
  String get authErrorInvalidEmail => 'L\'adreça de correu no és vàlida';

  @override
  String get authErrorRecentLogin => 'Torna a iniciar sessió per continuar';

  @override
  String get authErrorSignIn =>
      'No s\'ha pogut iniciar sessió. Torna-ho a provar';

  @override
  String get authErrorGeneric => 'Alguna cosa ha fallat. Torna-ho a provar';

  @override
  String get authSignInWithApple => 'Inicia sessió amb Apple';

  @override
  String get authEmailHint => 'tu@exemple.com';

  @override
  String get authPasswordHint => 'Almenys 6 caràcters';

  @override
  String get authOrWithEmail => 'o amb el correu';

  @override
  String get backupNotYet => 'Encara sense còpia de seguretat';

  @override
  String get backupJustNow => 'Còpia feta · ara mateix';

  @override
  String backupMinutesAgo(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Còpia feta · fa $minutes min',
      one: 'Còpia feta · fa 1 min',
    );
    return '$_temp0';
  }

  @override
  String backupHoursAgo(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Còpia feta · fa $hours h',
      one: 'Còpia feta · fa 1 h',
    );
    return '$_temp0';
  }

  @override
  String get backupYesterday => 'Còpia feta · ahir';

  @override
  String backupDaysAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Còpia feta · fa $days dies',
      one: 'Còpia feta · fa 1 dia',
    );
    return '$_temp0';
  }

  @override
  String get backupExport => 'Exporta les meves nits';

  @override
  String get backupExportInfo => 'El resum de cada nit, en CSV i JSON';

  @override
  String get backupDeleteAll => 'Elimina totes les nits';

  @override
  String get backupDeleteAllTitle => 'Vols eliminar totes les nits?';

  @override
  String get backupDeleteAllMessage =>
      'S\'esborren totes les nits, clips i registres, en aquest telèfon i al nostre servidor. El compte i els ajustos es mantenen.';

  @override
  String get backupDeleteAllFailed =>
      'No s\'han pogut eliminar totes les nits. Torna-ho a provar.';

  @override
  String get backupExportFailed =>
      'No s\'han pogut exportar les nits. Torna-ho a provar.';

  @override
  String get backupDeletedAll => 'S\'han eliminat totes les nits';

  @override
  String get captureNotificationChannel => 'Nit';

  @override
  String get captureNotificationTitle => 'Registrant la teva nit';

  @override
  String get captureMicrophoneOff => 'El micròfon està desactivat.';

  @override
  String get captureMicrophoneOffMessage =>
      'Sense el micròfon no es pot mesurar la nit.';

  @override
  String get captureAllowMicrophone => 'Permet el micròfon';

  @override
  String get commonCancel => 'Cancel·la';

  @override
  String get commonRetry => 'Torna-ho a provar';

  @override
  String get coreStageAwake => 'Despert';

  @override
  String get coreStageRem => 'REM';

  @override
  String get coreStageLight => 'Lleuger';

  @override
  String get coreStageDeep => 'Profund';

  @override
  String coreStageDuration(String stage, String duration) {
    return '$stage $duration';
  }

  @override
  String coreStagesLabel(String summary) {
    return 'Fases del son: $summary';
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
    return '$percent %';
  }

  @override
  String get coreSoundSnoring => 'Roncs';

  @override
  String get coreSoundCough => 'Tos';

  @override
  String get coreSoundTalking => 'Parla';

  @override
  String get coreSoundNoise => 'Soroll';

  @override
  String coreSoundHeard(String sound) {
    return '$sound: s\'ha detectat';
  }

  @override
  String get coreBed => 'Dormir';

  @override
  String get coreWake => 'Despertar';

  @override
  String coreNightTime(String name, String time) {
    return '$name $time';
  }

  @override
  String coreNightTimeNote(String name, String time, String note) {
    return '$name $time, $note';
  }

  @override
  String get coreHoldLabel => 'Mantén premut per acabar la nit';

  @override
  String get coreHoldHint => 'Mantén per acabar';

  @override
  String get coreHoldDone => 'Bon dia';

  @override
  String get coreHoldKeep => 'Continua prement…';

  @override
  String get coreClipDelete => 'Elimina';

  @override
  String coreClipPlayed(String position, String length) {
    return 'Reproduït $position de $length';
  }

  @override
  String get coreClipPrevious => 'Clip anterior';

  @override
  String get coreClipNext => 'Clip següent';

  @override
  String get corePause => 'Pausa';

  @override
  String get corePlay => 'Reprodueix';

  @override
  String get coreClose => 'Tanca';

  @override
  String get coreBack => 'Enrere';

  @override
  String get coreSettings => 'Ajustos';

  @override
  String get coreTurnOn => 'Activa';

  @override
  String get corePlacementLabel =>
      'El telèfon sobre el matalàs, al costat del coixí, cap per avall';

  @override
  String get coreTabTonight => 'Aquesta nit';

  @override
  String get coreTabJournal => 'Diari';

  @override
  String get coreTabInsights => 'Anàlisi';

  @override
  String get coreTabSounds => 'Sons';

  @override
  String get coreScoreNone => 'Sense puntuació.';

  @override
  String coreScoreNoneReason(String reason) {
    return 'Sense puntuació. $reason';
  }

  @override
  String coreScore(int score) {
    return 'Puntuació $score';
  }

  @override
  String coreScoreWord(int score, String word) {
    return 'Puntuació $score, $word';
  }

  @override
  String get coreSounds => 'Sons';

  @override
  String get coreSoundsNone => 'Sons: cap';

  @override
  String coreSoundsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sons: $count durant la nit',
      one: 'Sons: 1 durant la nit',
    );
    return '$_temp0';
  }

  @override
  String get corePlayMusic => 'Reprodueix música';

  @override
  String get coreMuteMusic => 'Silencia la música';

  @override
  String coreProgressSteps(int done, int steps) {
    return '$done de $steps';
  }

  @override
  String get coreMetricNoValue => 'sense valor';

  @override
  String get coreMetricBetter => 'millor';

  @override
  String get coreMetricWorse => 'pitjor';

  @override
  String get coreHours => 'Hores';

  @override
  String get coreMinutes => 'Minuts';

  @override
  String get coreHoursUnit => 'h';

  @override
  String get coreMinutesUnit => 'min';

  @override
  String get coreAmPm => 'a. m. o p. m.';

  @override
  String get coreMoodAwful => 'Fatal';

  @override
  String get coreMoodPoor => 'Malament';

  @override
  String get coreMoodOkay => 'Regular';

  @override
  String get coreMoodGood => 'Bé';

  @override
  String get coreMoodGreat => 'Genial';

  @override
  String get coreMoodLabel => 'Com et sents';

  @override
  String coreTimeRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get coreDeleteNightTitle => 'Vols eliminar aquesta nit?';

  @override
  String coreDeleteNightMessage(String day, String times) {
    return '$day, $times. No es podrà recuperar.';
  }

  @override
  String get coreDeleteNight => 'Elimina la nit';

  @override
  String get coreKeepIt => 'Conserva-la';

  @override
  String coreSunsetAt(String time) {
    return 'posta $time';
  }

  @override
  String coreSunriseAt(String time) {
    return 'sortida del sol $time';
  }

  @override
  String coreBpm(int bpm) {
    return '$bpm ppm';
  }

  @override
  String get coreSunset => 'Posta de sol';

  @override
  String get coreSunrise => 'Sortida del sol';

  @override
  String coreSunsetTime(String time) {
    return 'Posta de sol $time';
  }

  @override
  String coreSunriseTime(String time) {
    return 'Sortida del sol $time';
  }

  @override
  String get corePuffIdle => 'Puff, tranquil';

  @override
  String get corePuffSleepy => 'Puff, amb son';

  @override
  String get corePuffAsleep => 'Puff, dormint';

  @override
  String get corePuffWaking => 'Puff, despertant-se';

  @override
  String get corePuffHappy => 'Puff, content';

  @override
  String get corePuffConcerned => 'Puff, preocupat';

  @override
  String get corePuffCelebrating => 'Puff, celebrant-ho';

  @override
  String get coreSleepWaveWaves =>
      'El son arriba en onades, aproximadament cada 90 minuts.';

  @override
  String get coreSleepWaveLightDeep =>
      'Lleuger, després profund i després lleuger un altre cop.';

  @override
  String get coreSleepWaveHeavy =>
      'El que fa sentir feixuc és despertar-se del son profund.';

  @override
  String coreSleepWaveWakeUpBy(String time) {
    return 'Et despertes abans de les $time. La nit segueix el seu curs.';
  }

  @override
  String coreSleepWaveValley(String time) {
    return 'Una alarma normal a les $time cauria en una vall profunda.';
  }

  @override
  String coreSleepWaveWaits(String time) {
    return 'Des de les $time, espera el teu moment més lleuger.';
  }

  @override
  String get coreSleepWaveEarly =>
      'Una mica abans, en son lleuger: un matí millor, no son perdut.';

  @override
  String get coreSleepWaveWhatIf => 'I SI…?';

  @override
  String coreSleepWavePlain(String time) {
    return 'Una alarma normal a les $time: atordit';
  }

  @override
  String get coreSleepWavePlainAlarm => 'una alarma normal';

  @override
  String coreSleepWaveWakeBy(String time) {
    return 'Despertar abans de les $time';
  }

  @override
  String get coreSleepWaveLight => 'lleuger';

  @override
  String get coreSleepWaveDeep => 'profund';

  @override
  String get coreSleepWaveCycle => 'uns 90 min';

  @override
  String get coreTourPhoneRests =>
      'El telèfon reposa sobre el matalàs, al costat del coixí.';

  @override
  String get coreTourFeelsBreathing =>
      'Percep la teva respiració tranquil·la i els petits moviments.';

  @override
  String get coreTourBecomeStages =>
      'Es converteixen en les fases del son: lleuger, profund, despert.';

  @override
  String get coreTourMicrophone => 'El micròfon també escolta la nit.';

  @override
  String get coreTourSoundsKinds => 'Roncs, una tos, unes paraules en somnis.';

  @override
  String get coreTourEachLands =>
      'Cadascun apareix a la teva nit, a la seva hora.';

  @override
  String get coreTourBreathing => 'Respiració, moviment';

  @override
  String get coreTourStages => 'Fases';

  @override
  String get coreTapToSkip => 'Toca per ometre';

  @override
  String get coreTourNightTitle => 'Nit de divendres';

  @override
  String get coreTourScoreWord => 'Bona';

  @override
  String get coreTourSource => 'Telèfon · fases estimades';

  @override
  String get coreTourHowWeMeasure => 'Com mesurem';

  @override
  String coreTourInBed(String duration) {
    return '$duration al llit';
  }

  @override
  String coreClips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count clips',
      one: '1 clip',
    );
    return '$_temp0';
  }

  @override
  String get coreTourTimeAsleep => 'Temps dormint';

  @override
  String get coreTourFellAsleepIn => 'T\'has adormit en';

  @override
  String get coreTourEfficiency => 'Eficiència';

  @override
  String get coreTourWokeUp => 'T\'has despertat';

  @override
  String coreTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vegades',
      one: '1 vegada',
    );
    return '$_temp0';
  }

  @override
  String get coreSkip => 'Omet';

  @override
  String get coreAllSounds => 'Tots els sons';

  @override
  String get coreOrbCloseLevel => 'Tanca el nivell';

  @override
  String get coreOrbSetLevel => 'Ajusta el nivell';

  @override
  String coreOrbDownloading(String name) {
    return '$name, baixant';
  }

  @override
  String coreOrbInMix(String name) {
    return '$name, a la teva mescla';
  }

  @override
  String coreOrbNotInMix(String name) {
    return '$name, no és a la teva mescla';
  }

  @override
  String coreOrbVolume(String name) {
    return 'Volum de $name';
  }

  @override
  String get coreHowOften => 'Freqüència';

  @override
  String coreHowOftenOf(int n, int count) {
    return 'Freqüència, $n de $count';
  }

  @override
  String get feedbackTitle => 'Ajuda i comentaris';

  @override
  String get feedbackMessage => 'Missatge';

  @override
  String get feedbackMessageHint =>
      'Explica\'ns què ha passat o què t\'agradaria…';

  @override
  String get feedbackEmail => 'Correu per respondre\'t';

  @override
  String get feedbackNote =>
      'Afegim la versió de l\'app, el dispositiu i l\'ID del compte per ajudar-te més de pressa.';

  @override
  String get feedbackSend => 'Envia';

  @override
  String get feedbackSent => 'Gràcies! El teu missatge ja és en camí.';

  @override
  String get feedbackFailed =>
      'No s\'ha pogut enviar el missatge. Torna-ho a provar.';

  @override
  String get feedbackOffline => 'Sense connexió a internet';

  @override
  String get feedbackEmptyMessage => 'Primer escriu un missatge';

  @override
  String get feedbackBadEmail => 'Introdueix un correu vàlid o deixa-ho buit';

  @override
  String get feedbackEmailHint => 'tu@exemple.com';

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
  String get gateUpdateRequiredTitle => 'Cal actualitzar';

  @override
  String get gateUpdateRequiredMessage =>
      'Aquesta versió de GoodNight ja no és compatible. Actualitza-la per continuar registrant les teves nits.';

  @override
  String get gateUpdate => 'Actualitza';

  @override
  String get gateMaintenanceTitle => 'En manteniment';

  @override
  String get gateMaintenanceMessage =>
      'Estem fent algunes millores. Torna-ho a provar d\'aquí a una estona.';

  @override
  String get gateTryAgain => 'Torna-ho a provar';

  @override
  String get gateChecking => 'Comprovant';

  @override
  String get gateUpdateAvailableTitle => 'Hi ha una versió nova';

  @override
  String get gateUpdateAvailableMessage =>
      'Actualitza GoodNight per tenir les darreres correccions i millores.';

  @override
  String get gateLater => 'Més tard';

  @override
  String get hapticsNotSaved => 'No s\'ha pogut desar Vibració hàptica.';

  @override
  String get hapticsTitle => 'Vibració hàptica';

  @override
  String get hapticsSubtitle => 'Tocs suaus als moments clau';

  @override
  String healthNotReached(String source) {
    return 'No s\'ha pogut connectar amb $source.';
  }

  @override
  String get healthRowSubtitle => 'Nits del teu rellotge';

  @override
  String get healthNotInstalled => 'No instal·lat';

  @override
  String get healthOff => 'Desactivat';

  @override
  String get healthNoData => 'Encara sense dades';

  @override
  String get healthReading => 'Llegint';

  @override
  String get healthOpenHealthApp => 'Obre l\'app Salut';

  @override
  String get healthOpenHealthConnect => 'Obre Health Connect';

  @override
  String get healthReadsSleep => 'El son i les seves fases';

  @override
  String get healthReadsHeart => 'Freqüència cardíaca i VFC';

  @override
  String get healthReadsBreathing => 'Freqüència respiratòria i oxigen en sang';

  @override
  String get healthReadsTemperature => 'Temperatura del canell';

  @override
  String get healthReadsActivity => 'Passos i entrenaments';

  @override
  String get healthOnlyReadsHealth =>
      'GoodNight només llegeix. Mai escriu a Salut.';

  @override
  String get healthOnlyReadsHealthConnect =>
      'GoodNight només llegeix. Mai escriu a Health Connect.';

  @override
  String get healthConnectNotInstalled =>
      'Health Connect encara no és en aquest telèfon.';

  @override
  String get healthGetHealthConnect => 'Obtén Health Connect';

  @override
  String get healthNothingFromHealth => 'Encara no ha arribat res de Salut.';

  @override
  String get healthNothingFromHealthConnect =>
      'Encara no ha arribat res de Health Connect.';

  @override
  String get healthNoDataIos =>
      'L\'iOS no diu a les apps què has permès. Si has permès el son, la propera nit del rellotge apareixerà aquí al matí. Si no arriba res, activa GoodNight a l\'app Salut.';

  @override
  String get healthNoDataAndroid =>
      'Si l\'app del rellotge escriu el son a Health Connect, la propera nit apareixerà aquí al matí.';

  @override
  String get healthOffMessage =>
      'Les nits del rellotge arriben cada matí amb les seves fases i, amb elles:';

  @override
  String healthConnect(String source) {
    return 'Connecta $source';
  }

  @override
  String get healthIosAsksNext => 'Tot seguit, l\'iOS t\'ho preguntarà.';

  @override
  String get healthHealthConnectAsksNext =>
      'Tot seguit, Health Connect t\'ho preguntarà.';

  @override
  String healthLastNight(String source) {
    return 'Ahir a la nit, des de $source.';
  }

  @override
  String healthLastNightReadAt(String source, String time) {
    return 'Ahir a la nit, des de $source, llegida a les $time.';
  }

  @override
  String get insightsTitle => 'Anàlisi';

  @override
  String get insightsFailedTitle => 'No s\'han pogut obrir les teves nits';

  @override
  String get insightsFailedMessage =>
      'Alguna cosa ha fallat en aquest telèfon.';

  @override
  String get insightsTryAgain => 'Torna-ho a provar';

  @override
  String get insightsWeek => 'Setmana';

  @override
  String get insightsMonth => 'Mes';

  @override
  String get insightsPreviousWeek => 'Setmana anterior';

  @override
  String get insightsPreviousMonth => 'Mes anterior';

  @override
  String get insightsNextWeek => 'Setmana següent';

  @override
  String get insightsNextMonth => 'Mes següent';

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
      other: '$count nits',
      one: '1 nit',
    );
    return '$_temp0';
  }

  @override
  String insightsPeriodNightsAgainst(int count, String period) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nits',
      one: '1 nit',
    );
    return '$_temp0 · respecte a $period';
  }

  @override
  String insightsNightsToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tres nits més',
      two: 'Dues nits més',
      one: 'Una nit més',
    );
    return '$_temp0';
  }

  @override
  String insightsFewNightsWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Només $count nits aquesta setmana',
      one: 'Només 1 nit aquesta setmana',
      zero: 'Cap nit aquesta setmana',
    );
    return '$_temp0';
  }

  @override
  String insightsFewNightsMonth(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Només $count nits aquest mes',
      one: 'Només 1 nit aquest mes',
      zero: 'Cap nit aquest mes',
    );
    return '$_temp0';
  }

  @override
  String get insightsFirstWeekMessage =>
      'La teva primera setmana apareixerà aquí després de tres nits.';

  @override
  String get insightsFirstMonthMessage =>
      'El teu primer mes apareixerà aquí després de tres nits.';

  @override
  String get insightsWeekNeedsNights =>
      'Una setmana necessita tres nits per aparèixer.';

  @override
  String get insightsMonthNeedsNights =>
      'Un mes necessita tres nits per aparèixer.';

  @override
  String get insightsScore => 'Puntuació';

  @override
  String get insightsAverage => 'mitjana';

  @override
  String get insightsTimeAsleep => 'Temps dormint';

  @override
  String get insightsScoreSemantic => 'Puntuació per nit';

  @override
  String insightsScoreSemanticAverage(int average) {
    return 'Puntuació per nit, mitjana $average';
  }

  @override
  String get insightsTimeAsleepSemantic =>
      'Temps dormint per nit respecte al teu objectiu';

  @override
  String get insightsScoreSameWeek => 'Igual que la setmana anterior';

  @override
  String get insightsScoreSameMonth => 'Igual que el mes anterior';

  @override
  String insightsScoreChangeWeek(String change) {
    return '$change respecte a la setmana anterior';
  }

  @override
  String insightsScoreChangeMonth(String change) {
    return '$change respecte al mes anterior';
  }

  @override
  String get insightsGoalExact => 'just el teu objectiu';

  @override
  String insightsGoalUnder(String distance, String goal) {
    return '$distance per sota del teu objectiu de $goal';
  }

  @override
  String insightsGoalOver(String distance, String goal) {
    return '$distance per sobre del teu objectiu de $goal';
  }

  @override
  String insightsGoalReached(int reached, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nits',
      one: '1 nit',
    );
    return '$reached de $_temp0 han arribat al teu objectiu.';
  }

  @override
  String get insightsBedAndWake => 'Dormir i despertar';

  @override
  String insightsTargets(String bed, String wake) {
    return 'objectius $bed – $wake';
  }

  @override
  String insightsClockRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get insightsOnAverage => 'de mitjana';

  @override
  String insightsBedWakeSemantic(String bed, String wake) {
    return 'Hores d\'anar a dormir i de despertar per nit, de mitjana de $bed a $wake';
  }

  @override
  String get insightsSunTitle => 'Dormir, despertar i el sol';

  @override
  String insightsDaylightLength(String length) {
    return 'Llum del dia $length';
  }

  @override
  String insightsSunSemantic(String sunset, String sunrise) {
    return 'Hores d\'anar a dormir i de despertar per nit respecte a la llum del dia, posta de sol $sunset, sortida del sol $sunrise';
  }

  @override
  String get insightsAsleep => 'Dormint';

  @override
  String get insightsDaylight => 'Llum del dia';

  @override
  String get insightsWakeAroundSunrise =>
      'Et despertes cap a la sortida del sol.';

  @override
  String insightsWakeBeforeSunrise(String duration) {
    return 'Et despertes uns $duration abans de la sortida del sol.';
  }

  @override
  String insightsWakeAfterSunrise(String duration) {
    return 'Et despertes uns $duration després de la sortida del sol.';
  }

  @override
  String insightsDaysAsLong(String day) {
    return 'Els dies duren el mateix que el dia $day.';
  }

  @override
  String insightsDaysShorter(String duration, String day) {
    return 'Els dies són $duration més curts que el dia $day.';
  }

  @override
  String insightsDaysLonger(String duration, String day) {
    return 'Els dies són $duration més llargs que el dia $day.';
  }

  @override
  String insightsDayInYear(String day, int year) {
    return '$day de $year';
  }

  @override
  String get insightsRegularity => 'Regularitat';

  @override
  String get insightsBedSpread => 'Variació en anar a dormir';

  @override
  String get insightsWakeSpread => 'Variació en despertar';

  @override
  String insightsSpreadValue(String duration) {
    return '± $duration';
  }

  @override
  String get insightsSpreadSame => 'Tan constant com abans';

  @override
  String insightsSpreadSteadier(String duration) {
    return '$duration més constant';
  }

  @override
  String insightsSpreadLessSteady(String duration) {
    return '$duration menys constant';
  }

  @override
  String get insightsSpreadNote =>
      'Quant s\'allunya una nit de la teva hora mitjana, en una nit normal.';

  @override
  String get insightsStages => 'Fases';

  @override
  String insightsStagesNote(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nits',
      one: '1 nit',
    );
    return '$_temp0 · nit mitjana';
  }

  @override
  String get insightsSleepDebt => 'Deute de son';

  @override
  String get insightsDebtLastDays => 'últims 14 dies';

  @override
  String get insightsDebtOverLastDays => 'en els últims 14 dies';

  @override
  String get insightsDebtOverTheseDays => 'en aquests 14 dies';

  @override
  String insightsDebtSemanticLastDays(String debt) {
    return 'Deute de son en els últims 14 dies: $debt';
  }

  @override
  String insightsDebtSemanticPeriod(String period, String debt) {
    return 'Deute de son, $period: $debt';
  }

  @override
  String insightsDebtNote(String goal) {
    return 'Cada nit per sota de $goal l\'augmenta; cada nit per sobre el redueix una mica.';
  }

  @override
  String get insightsFactors => 'Factors';

  @override
  String get insightsLast90Days => 'últims 90 dies';

  @override
  String get insightsFactorsWaiting =>
      'Un factor apareix quan té 5 nits amb ell i 5 sense, en els últims 90 dies.';

  @override
  String get insightsFactorsIntro =>
      'Les teves nits amb cadascun, respecte a les nits sense. No és una causa, només el que ha passat.';

  @override
  String get insightsFactorBarsScore =>
      'Barres: puntuació en aquestes nits, respecte a les nits sense. Toca\'n una per llegir-la.';

  @override
  String get insightsFactorBarsTimeAsleep =>
      'Barres: minuts dormint en aquestes nits, respecte a les nits sense. Toca\'n una per llegir-la.';

  @override
  String get insightsFactorActiveDay => 'Dia actiu';

  @override
  String get insightsFactorWorkout => 'Entrenament';

  @override
  String get insightsFactorLateWorkout => 'Entrenament tard';

  @override
  String get insightsTagCaffeineLate => 'Cafeïna tard';

  @override
  String get insightsTagAlcohol => 'Alcohol';

  @override
  String get insightsTagLateMeal => 'Sopar tard';

  @override
  String get insightsTagExercise => 'Exercici';

  @override
  String get insightsTagStress => 'Estrès';

  @override
  String get insightsTagScreenInBed => 'Pantalla al llit';

  @override
  String get insightsTagNap => 'Migdiada';

  @override
  String get insightsTagUnwell => 'Malestar';

  @override
  String get insightsTagInSentenceCaffeineLate => 'cafeïna tard';

  @override
  String get insightsTagInSentenceAlcohol => 'alcohol';

  @override
  String get insightsTagInSentenceLateMeal => 'sopar tard';

  @override
  String get insightsTagInSentenceExercise => 'exercici';

  @override
  String get insightsTagInSentenceStress => 'estrès';

  @override
  String get insightsTagInSentenceScreenInBed => 'pantalla al llit';

  @override
  String get insightsTagInSentenceNap => 'migdiada';

  @override
  String get insightsTagInSentenceUnwell => 'malestar';

  @override
  String get insightsNightsWithCaffeineLate => 'amb cafeïna tard';

  @override
  String get insightsNightsWithAlcohol => 'amb alcohol';

  @override
  String get insightsNightsWithLateMeal => 'amb un sopar tard';

  @override
  String get insightsNightsWithExercise => 'amb exercici';

  @override
  String get insightsNightsWithStress => 'amb estrès';

  @override
  String get insightsNightsWithScreenInBed => 'amb pantalla al llit';

  @override
  String get insightsNightsAfterNap => 'després d\'una migdiada';

  @override
  String get insightsNightsWhenUnwell => 'en què et vas trobar malament';

  @override
  String get insightsNightsAfterActiveDay => 'després d\'un dia actiu';

  @override
  String get insightsNightsAfterWorkout => 'després d\'un entrenament';

  @override
  String get insightsNightsAfterLateWorkout => 'després d\'un entrenament tard';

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
      other: 'les $count nits',
      one: 'l\'única nit',
    );
    String _temp1 = intl.Intl.selectLogic(score, {
      'lower': 'la teva puntuació va ser $points més baixa',
      'higher': 'la teva puntuació va ser $points més alta',
      'other': 'la teva puntuació va ser la mateixa',
    });
    String _temp2 = intl.Intl.selectLogic(slept, {
      'less': 'vas dormir $duration menys',
      'more': 'vas dormir $duration més',
      'other': 'vas dormir el mateix',
    });
    return 'En $_temp0 $nights, $_temp1 i $_temp2.';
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
      other: 'les $count nits',
      one: 'l\'única nit',
    );
    String _temp1 = intl.Intl.selectLogic(score, {
      'lower': 'la teva puntuació va ser $points més baixa',
      'higher': 'la teva puntuació va ser $points més alta',
      'other': 'la teva puntuació va ser la mateixa',
    });
    String _temp2 = intl.Intl.selectLogic(slept, {
      'less': 'vas dormir $duration menys',
      'more': 'vas dormir $duration més',
      'other': 'vas dormir el mateix',
    });
    return 'De $source. En $_temp0 $nights, $_temp1 i $_temp2.';
  }

  @override
  String insightsFactorProgressWith(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total nits',
      one: '1 nit',
    );
    return '$count de $_temp0 amb';
  }

  @override
  String insightsFactorProgressWithout(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total nits',
      one: '1 nit',
    );
    return '$count de $_temp0 sense';
  }

  @override
  String insightsGatheringOne(String first) {
    return '$first encara està reunint nits.';
  }

  @override
  String insightsGatheringTwo(String first, String second) {
    return '$first i $second encara estan reunint nits.';
  }

  @override
  String insightsGatheringMore(String first, String second, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count etiquetes més',
      one: '1 etiqueta més',
    );
    return '$first, $second i $_temp0 encara estan reunint nits.';
  }

  @override
  String get journalTitle => 'Diari';

  @override
  String get journalAddNight => 'Afegeix una nit';

  @override
  String get journalDeleteFailed =>
      'No s\'ha pogut eliminar la nit. Torna-ho a provar.';

  @override
  String get journalLoadFailedTitle => 'No s\'han pogut obrir les teves nits';

  @override
  String get journalLoadFailedMessage =>
      'Alguna cosa ha fallat en aquest telèfon.';

  @override
  String get journalTryAgain => 'Torna-ho a provar';

  @override
  String get journalEmptyTitle => 'Encara no hi ha nits';

  @override
  String get journalEmptyMessage =>
      'Les teves nits s\'aniran aplegant aquí, una cada matí.';

  @override
  String journalMonthAverages(int score, String duration) {
    return 'Mitj. $score · $duration';
  }

  @override
  String get journalDelete => 'Elimina';

  @override
  String get journalManual => 'Manual';

  @override
  String get journalEditNight => 'Edita la nit';

  @override
  String get journalAddNightMessage =>
      'Amb l\'hora d\'anar a dormir i la de despertar s\'obté una puntuació parcial.';

  @override
  String get journalEditNightMessage => 'Afegida per tu · puntuació parcial';

  @override
  String get journalSave => 'Desa';

  @override
  String get journalDeleteNight => 'Elimina la nit';

  @override
  String get journalWakeNotAfterBed =>
      'L\'hora de despertar ha de ser posterior a la d\'anar a dormir';

  @override
  String journalTooLong(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Una nit pot durar com a màxim $hours hores',
      one: 'Una nit pot durar com a màxim 1 hora',
    );
    return '$_temp0';
  }

  @override
  String get journalInFuture => 'Aquesta nit encara no s\'ha acabat';

  @override
  String get journalWokeUpOn => 'Et vas despertar el';

  @override
  String journalDayTaken(String day) {
    return 'Ja tens una nit aquest dia: $day';
  }

  @override
  String get journalOpenIt => 'Obre-la';

  @override
  String get journalBedTime => 'Hora d\'anar a dormir';

  @override
  String get journalWakeTime => 'Hora de despertar';

  @override
  String journalInBed(String duration) {
    return '$duration al llit';
  }

  @override
  String get journalSaveFailed =>
      'No s\'ha pogut desar la nit. Torna-ho a provar.';

  @override
  String get journalWokeUpOnMessage =>
      'La nit pertany al dia en què et vas despertar.';

  @override
  String get journalDone => 'Fet';

  @override
  String get journalToday => 'Avui';

  @override
  String get journalYesterday => 'Ahir';

  @override
  String get languageTitle => 'Idioma';

  @override
  String get languagePhone => 'Idioma del telèfon';

  @override
  String languagePhoneNow(String language) {
    return 'Idioma del telèfon ($language)';
  }

  @override
  String get languageSaveFailed => 'No s\'ha pogut desar l\'idioma.';

  @override
  String get nightTagCaffeineLate => 'Cafeïna tard';

  @override
  String get nightTagAlcohol => 'Alcohol';

  @override
  String get nightTagLateMeal => 'Sopar tard';

  @override
  String get nightTagExercise => 'Exercici';

  @override
  String get nightTagStress => 'Estrès';

  @override
  String get nightTagScreenInBed => 'Pantalla al llit';

  @override
  String get nightTagNap => 'Migdiada';

  @override
  String get nightTagUnwell => 'Malestar';

  @override
  String get nightTargetsReadFailed =>
      'No s\'han pogut llegir els teus objectius de son.';

  @override
  String get nightTargetsSaveFailed =>
      'No s\'han pogut desar els teus objectius de son.';

  @override
  String get nightSettingsSection => 'Son';

  @override
  String get nightSleepGoal => 'Objectiu de son';

  @override
  String get nightWakeUpBy => 'Despertar abans de';

  @override
  String nightWakeOutOfRange(String earliest, String latest) {
    return 'L\'hora de despertar ha de ser entre les $earliest i les $latest.';
  }

  @override
  String nightGoalTooLong(String longest) {
    return 'L\'objectiu de son pot ser de $longest com a màxim.';
  }

  @override
  String get nightBed => 'Anar a dormir';

  @override
  String get nightBedSubtitle =>
      'Segons el teu objectiu i la finestra intel·ligent';

  @override
  String get nightSave => 'Desa';

  @override
  String nightActivityWakeUpBy(String time) {
    return 'Despertar abans de les $time';
  }

  @override
  String nightActivitySmartFrom(String time) {
    return 'Intel·ligent des de les $time';
  }

  @override
  String get nightActivitySnoozed => 'Posposada';

  @override
  String nightActivityRingsAgainAt(String time) {
    return 'Torna a sonar a les $time';
  }

  @override
  String get nightActivityGoodMorning => 'Bon dia';

  @override
  String nightActivityWakeUpByRangAt(String wake, String rang) {
    return 'Despertar abans de les $wake · ha sonat a les $rang';
  }

  @override
  String get nightActivityTapToEnd => 'Toca per acabar la nit';

  @override
  String nightActivitySnooze(String duration) {
    return 'Posposa $duration';
  }

  @override
  String get nightActivityStop => 'Atura';

  @override
  String get onboardingContinue => 'Continua';

  @override
  String get onboardingNotNow => 'Ara no';

  @override
  String get onboardingTryAgain => 'Torna-ho a provar';

  @override
  String get onboardingSave => 'Desa';

  @override
  String get onboardingBack => 'Enrere';

  @override
  String get onboardingHaveAccount => 'Ja tinc un compte';

  @override
  String onboardingSystemAsksNext(String system) {
    return 'Tot seguit, $system t\'ho preguntarà.';
  }

  @override
  String get onboardingStoreAppleHealth => 'Apple Health';

  @override
  String get onboardingStoreHealthApp => 'Salut';

  @override
  String get onboardingStoreHealthConnect => 'Health Connect';

  @override
  String get onboardingFinishSignInFailed =>
      'No s\'ha pogut acabar d\'iniciar la sessió.';

  @override
  String get onboardingWelcomeTitle => 'El teu son, mesurat amb calma';

  @override
  String get onboardingWelcomeBody =>
      'Puff coneixerà les teves nits amb tu. Unes quantes preguntes i comences aquesta nit.';

  @override
  String get onboardingWelcomeStart => 'Comença';

  @override
  String get onboardingReasonsTitle => 'Què et porta per aquí?';

  @override
  String get onboardingReasonsSubtitle =>
      'Tria tot el que encaixi. El teu pla s\'hi adapta.';

  @override
  String get onboardingReasonFallingAsleep => 'Adormir-me';

  @override
  String get onboardingReasonSleepingThrough => 'Dormir tota la nit';

  @override
  String get onboardingReasonWakingRested => 'Despertar-me descansat';

  @override
  String get onboardingReasonUnderstandingSleep => 'Entendre el meu son';

  @override
  String get onboardingReasonSnoring => 'Roncs';

  @override
  String get onboardingFactorsTitle => 'Què afecta el teu son?';

  @override
  String get onboardingFactorsSubtitle =>
      'Tria el que hi correspongui. Els teus consells i el que escolta Puff comencen aquí.';

  @override
  String get onboardingFactorStress => 'Estrès';

  @override
  String get onboardingFactorSnoring => 'Roncs';

  @override
  String get onboardingFactorLateScreens => 'Pantalles tard';

  @override
  String get onboardingFactorIrregularSchedule => 'Horari irregular';

  @override
  String get onboardingFactorRacingThoughts => 'Ment accelerada';

  @override
  String get onboardingFactorTemperature => 'Temperatura';

  @override
  String get onboardingFactorPartner => 'Parella';

  @override
  String get onboardingFactorChildren => 'Fills';

  @override
  String get onboardingFactorPet => 'Mascota';

  @override
  String get onboardingFactorNoise => 'Soroll';

  @override
  String get onboardingFactorBathroomBreaks => 'Anar al lavabo';

  @override
  String get onboardingFactorCaffeine => 'Cafeïna';

  @override
  String get onboardingFactorAlcohol => 'Alcohol';

  @override
  String get onboardingSexTitle => 'Quin és el teu sexe?';

  @override
  String get onboardingSexSubtitle =>
      'El son canvia de maneres diferents al llarg de la vida. Això només ajusta la teva anàlisi.';

  @override
  String get onboardingSexFemale => 'Dona';

  @override
  String get onboardingSexMale => 'Home';

  @override
  String get onboardingSexNotSaid => 'Prefereixo no dir-ho';

  @override
  String get onboardingAgeTitle => 'Quants anys tens?';

  @override
  String get onboardingAgeSubtitle =>
      'El son que necessites canvia amb l\'edat.';

  @override
  String onboardingAgeUnit(int age) {
    String _temp0 = intl.Intl.pluralLogic(
      age,
      locale: localeName,
      other: 'anys',
      one: 'any',
    );
    return '$_temp0';
  }

  @override
  String get onboardingAgeNotSaid => 'Prefereixo no dir-ho';

  @override
  String get onboardingConsentTitle => 'Les teves dades de son';

  @override
  String get onboardingConsentProcessTitle => 'Què processem';

  @override
  String onboardingConsentProcessBody(String store) {
    return 'Com et mous i com sona la teva habitació a la nit, les teves respostes i, si ho permets, $store.';
  }

  @override
  String get onboardingConsentWhereTitle => 'On van';

  @override
  String get onboardingConsentWhereBody =>
      'Cada nit es desa en una còpia de seguretat al teu compte i ajuda a entrenar el model de son de GoodNight. L\'entrenament també rep gravacions curtes dels sons de la nit, encara que desactivis «Desa clips», i notes tècniques, com ara quan l\'app estava oberta o reproduïa un so, interrupcions com les trucades i el volum del teu telèfon.';

  @override
  String get onboardingConsentAnalyticsTitle =>
      'Informes d\'ús i d\'errors activats';

  @override
  String onboardingConsentAnalyticsBody(String store) {
    return 'Vinculats a un ID aleatori, no al teu nom. Si acceptes, també inclouen els resultats de les nits que mesura el telèfon i d\'on ve cada nit, mai valors llegits a $store ni gravacions. Els pots desactivar a Ajustos.';
  }

  @override
  String get onboardingConsentAgree => 'Accepta i continua';

  @override
  String get onboardingConsentPolicy => 'Llegeix la política de privadesa';

  @override
  String get onboardingConsentReadOn => 'Continua llegint';

  @override
  String get onboardingConsentNotReady =>
      'Encara no? Les teves respostes es queden en aquest telèfon fins que acceptis.';

  @override
  String get onboardingConsentFailed =>
      'No s\'ha pogut desar el teu consentiment. Torna-ho a provar.';

  @override
  String get onboardingHealthPastTitle => 'Les teves nits anteriors';

  @override
  String onboardingHealthPastBody(String store) {
    return 'GoodNight llegeix les nits que ja té $store, perquè el teu pla en parteixi.';
  }

  @override
  String get onboardingHealthStagesTitle => 'Fases des del rellotge';

  @override
  String get onboardingHealthStagesBodyApple =>
      'Dorm amb un Apple Watch i s\'hi sumen les seves fases i la teva freqüència cardíaca.';

  @override
  String get onboardingHealthStagesBodyAndroid =>
      'Dorm amb un rellotge o una polsera i s\'hi sumen les seves fases i la teva freqüència cardíaca.';

  @override
  String get onboardingHealthReadOnlyTitle => 'Només lectura';

  @override
  String get onboardingHealthReadOnlyBody =>
      'No tens rellotge? GoodNight funciona sense.';

  @override
  String onboardingHealthAllow(String store) {
    return 'Permet $store';
  }

  @override
  String get onboardingSleepSoFarTitle => 'El teu son fins ara';

  @override
  String onboardingSleepSoFarSubtitle(String store) {
    return 'De $store. Toca una hora per canviar-la.';
  }

  @override
  String get onboardingSleepSoFarConfirm => 'És correcte';

  @override
  String get onboardingUsualSleepTitle => 'Quan sols dormir?';

  @override
  String get onboardingUsualSleepSubtitle => 'Ho pots canviar quan vulguis.';

  @override
  String onboardingNoHistory(String store) {
    return 'Encara no hi ha historial de son de $store, així que comença amb les teves hores habituals.';
  }

  @override
  String get onboardingBedTime => 'Hora d\'anar a dormir';

  @override
  String get onboardingWakeTime => 'Hora de despertar';

  @override
  String onboardingGoalLine(String goal) {
    return '$goal de son · el teu objectiu';
  }

  @override
  String get onboardingGoalNote => 'Ho pots canviar a Ajustos.';

  @override
  String onboardingHealthNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Les teves últimes $count nits',
      one: 'La teva última nit',
    );
    return '$_temp0';
  }

  @override
  String onboardingHealthSource(String store, String source) {
    return '$store · $source';
  }

  @override
  String get onboardingInBedOnAverage => 'al llit de mitjana';

  @override
  String get onboardingUsualBedTime => 'Hora habitual d\'anar a dormir';

  @override
  String get onboardingUsualWakeTime => 'Hora habitual de despertar';

  @override
  String onboardingChartNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Últimes $count nits',
      one: 'Última nit',
    );
    return '$_temp0';
  }

  @override
  String onboardingChartSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hores d\'anar a dormir i de despertar de les últimes $count nits',
      one: 'Hores d\'anar a dormir i de despertar de l\'última nit',
    );
    return '$_temp0';
  }

  @override
  String onboardingHealthSays(String time) {
    return 'Salut indica $time. Tria el que et sembli real.';
  }

  @override
  String onboardingTimeSemantics(String label, String time) {
    return '$label, $time';
  }

  @override
  String get onboardingWatchTitle => 'Dorms amb rellotge?';

  @override
  String onboardingWatchSubtitle(String store) {
    return 'GoodNight el llegeix de $store.';
  }

  @override
  String get onboardingWatchPhoneOnly => 'No, només el telèfon';

  @override
  String get onboardingWatchApple => 'Apple Watch';

  @override
  String get onboardingWatchOther => 'Un altre rellotge o polsera';

  @override
  String get onboardingWatchAny => 'Un rellotge o polsera';

  @override
  String get onboardingWatchNote =>
      'Amb un rellotge, les fases vénen d\'ell i els sons, del telèfon.';

  @override
  String get onboardingTourMorningTitle => 'Cada matí, un repàs ràpid';

  @override
  String get onboardingTourMorningBody =>
      'La teva nit es reprodueix en uns segons i després apareix l\'informe.';

  @override
  String get onboardingListeningFailed =>
      'No s\'ha pogut escoltar la teva habitació.';

  @override
  String get onboardingListeningTitle => 'Escoltem la teva habitació';

  @override
  String get onboardingListeningTryIt =>
      'Prova-ho ara: digues alguna cosa o pica de mans. Mira com puja el nivell.';

  @override
  String get onboardingListeningAllow => 'Permet el micròfon';

  @override
  String get onboardingListeningRefusedTitle =>
      'Puff no pot sentir la teva habitació';

  @override
  String get onboardingListeningRefusedBody =>
      'Sense el micròfon, el telèfon no pot sentir les teves nits. Ho pots permetre més endavant a Ajustos.';

  @override
  String get onboardingListeningPrompt => 'Tus, parla o fes algun soroll.';

  @override
  String get onboardingRoomLevelUnknown => 'Nivell de l\'habitació desconegut';

  @override
  String onboardingRoomLevel(int level) {
    String _temp0 = intl.Intl.pluralLogic(
      level,
      locale: localeName,
      other: 'Nivell de l\'habitació: $level decibels',
      one: 'Nivell de l\'habitació: 1 decibel',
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
  String get onboardingOpenSettings => 'Obre Ajustos';

  @override
  String onboardingRoomRests(int level) {
    return 'La teva habitació en calma és a $level dB';
  }

  @override
  String get onboardingRoomRestsNote =>
      'A la nit, Puff anota el que superi aquest nivell.';

  @override
  String get onboardingAlarmSaveFailed => 'No s\'ha pogut desar l\'alarma.';

  @override
  String get onboardingWakeUpBy => 'Despertar abans de';

  @override
  String onboardingWakeUpBySemantics(String time) {
    return 'Despertar abans de les $time';
  }

  @override
  String get onboardingWindowOff => 'Cap';

  @override
  String onboardingAlarmAtWake(String wake) {
    return 'A les $wake, encara que siguis en son profund.';
  }

  @override
  String onboardingAlarmBetween(String from, String wake) {
    return 'Entre les $from i les $wake, en el teu moment més lleuger.';
  }

  @override
  String onboardingBedStays(String bed, String goal) {
    return 'L\'hora d\'anar a dormir continua a les $bed per a les teves $goal.';
  }

  @override
  String onboardingBedMoves(String bed, String goal) {
    return 'L\'hora d\'anar a dormir passa a les $bed, perquè continuïs dormint $goal.';
  }

  @override
  String onboardingNeverAfter(String wake) {
    return 'Mai després de les $wake.';
  }

  @override
  String get onboardingSetAlarm => 'Posa l\'alarma';

  @override
  String get onboardingWakeSheetMessage =>
      'El despertador intel·ligent pot sonar abans, mai després.';

  @override
  String onboardingWakeOutOfRange(String earliest, String latest) {
    return 'L\'hora de despertar ha de ser entre les $earliest i les $latest.';
  }

  @override
  String onboardingBedOutOfRange(String earliest, String latest) {
    return 'L\'hora d\'anar a dormir ha de ser entre les $earliest i les $latest.';
  }

  @override
  String get onboardingFirstMixTitle => 'Això és el que estava sonant.';

  @override
  String get onboardingFirstMixBody =>
      'Fes-la teva: arrossega un so per afegir-lo o treure\'l i toca\'l per ajustar-ne el volum. L\'escoltes a l\'instant i es desa com la teva primera mescla.';

  @override
  String get onboardingNudgeOff => 'Avís per dormir desactivat';

  @override
  String get onboardingNudgeTitle => 'Un avís abans de dormir';

  @override
  String onboardingNudgeNoteTitle(String time) {
    return 'Una nota discreta a les $time';
  }

  @override
  String onboardingNudgeLeadHalfHour(String bed) {
    return 'Mitja hora abans d\'anar a dormir a les $bed.';
  }

  @override
  String onboardingNudgeLeadHour(String bed) {
    return 'Una hora abans d\'anar a dormir a les $bed.';
  }

  @override
  String onboardingNudgeLeadMinutes(int minutes, String bed) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minuts abans d\'anar a dormir a les $bed.',
      one: '1 minut abans d\'anar a dormir a les $bed.',
    );
    return '$_temp0';
  }

  @override
  String get onboardingNudgeOnlyTitle => 'Només aquest';

  @override
  String get onboardingNudgeOnlyBody =>
      'Ni notícies ni ofertes. Només l\'avís que configuris.';

  @override
  String get onboardingNudgeChangeTitle => 'Tu decideixes';

  @override
  String get onboardingNudgeChangeBody =>
      'Canvia\'l o desactiva\'l quan vulguis a Ajustos.';

  @override
  String get onboardingNudgeAllow => 'Permet les notificacions';

  @override
  String get onboardingNudgeDeclined =>
      'De moment, sense avís. Activa\'l quan vulguis a Ajustos › Notificacions.';

  @override
  String get onboardingNudgeOffTitle => 'Les notificacions estan desactivades';

  @override
  String onboardingNudgeOffBody(String system, String time) {
    return 'Les has desactivat a l\'alarma. Activa-les als Ajustos de $system i l\'avís arribarà a les $time.';
  }

  @override
  String get onboardingNudgeTurnOn => 'Activa';

  @override
  String get onboardingLocationRealTitle => 'El cel real';

  @override
  String get onboardingLocationRealBody =>
      'L\'escena d\'aquesta nit es pon amb la teva posta de sol i es desperta amb la teva sortida del sol.';

  @override
  String get onboardingLocationMorningTitle => 'Llum del matí';

  @override
  String get onboardingLocationMorningBody =>
      'Cada matí et diu quan ha sortit el sol, perquè prenguis llum natural d\'hora.';

  @override
  String get onboardingLocationSeasonsTitle => 'Les teves estacions';

  @override
  String get onboardingLocationSeasonsBody =>
      'Anàlisi mostra la durada dels teus dies al costat del teu son.';

  @override
  String get onboardingLocationFromZone => 'Segons la teva zona horària';

  @override
  String get onboardingLocationTitle => 'El teu propi cel';

  @override
  String get onboardingLocationAllow => 'Permet la ubicació';

  @override
  String onboardingLocationPrivacy(String system) {
    return 'Només on ets aproximadament, i es queda en aquest telèfon. Tot seguit, $system t\'ho preguntarà.';
  }

  @override
  String get onboardingLocationRefused =>
      'També està bé. Ajustos › Hores del sol pot fer servir la teva ubicació més endavant.';

  @override
  String onboardingLocationRefusedCity(String city) {
    return 'També està bé. La sortida i la posta del sol vindran de la teva zona horària, $city. Ajustos › Hores del sol pot fer servir la teva ubicació més endavant.';
  }

  @override
  String onboardingLocationSkyLabel(String month, String dayLength) {
    return '$month · $dayLength';
  }

  @override
  String get onboardingBuildingTitle => 'Creant el teu pla';

  @override
  String get onboardingBuildingBody =>
      'A partir de les teves respostes, pas a pas.';

  @override
  String get onboardingSeeMyPlan => 'Mira el meu pla';

  @override
  String onboardingPlanTargets(String wake, String goal) {
    return 'Despertar a les $wake, $goal de son';
  }

  @override
  String onboardingPlanTargetsResult(String bed, String lightsOut) {
    return 'anar a dormir a les $bed, llums apagats a les $lightsOut';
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
      other: '$count més',
      one: '1 més',
    );
    return '$first, $second, $third i $_temp0';
  }

  @override
  String onboardingPlanConcernsResult(int count, String countWord) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'el teu informe segueix tots $countWord',
      two: 'el teu informe segueix tots dos',
      one: 'el teu informe ho segueix',
    );
    return '$_temp0';
  }

  @override
  String onboardingPlanCountWord(String count) {
    String _temp0 = intl.Intl.selectLogic(count, {
      '3': 'tres',
      '4': 'quatre',
      '5': 'cinc',
      '6': 'sis',
      '7': 'set',
      '8': 'vuit',
      '9': 'nou',
      '10': 'deu',
      'other': '$count',
    });
    return '$_temp0';
  }

  @override
  String onboardingPlanRoomResult(int level) {
    return 'Puff anota els sons per sobre de $level dB';
  }

  @override
  String onboardingPlanWatch(int count, String source) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$source, últimes $count nits',
      one: '$source, última nit',
    );
    return '$_temp0';
  }

  @override
  String onboardingPlanWatchAverage(String asleep) {
    return '$asleep de mitjana';
  }

  @override
  String onboardingPlanWatchAverageGain(String asleep, String gain) {
    return '$asleep de mitjana · $gain per guanyar';
  }

  @override
  String onboardingPlanSunrise(String time) {
    return 'Sortida del sol a les $time on ets';
  }

  @override
  String onboardingPlanSmartWindow(String from, String wake) {
    return 'finestra intel·ligent $from – $wake';
  }

  @override
  String onboardingPlanWakeAt(String wake) {
    return 'despertar a les $wake';
  }

  @override
  String get onboardingConcernFallingAsleep => 'adormir-te';

  @override
  String get onboardingConcernWakingAtNight => 'despertar-te a la nit';

  @override
  String get onboardingConcernWakingTired => 'despertar-te cansat';

  @override
  String get onboardingConcernSnoring => 'els roncs';

  @override
  String get onboardingConcernUnderstandingSleep => 'entendre el teu son';

  @override
  String get onboardingConcernStress => 'l\'estrès';

  @override
  String get onboardingConcernLateScreens => 'les pantalles tard';

  @override
  String get onboardingConcernIrregularSchedule => 'un horari irregular';

  @override
  String get onboardingConcernRacingThoughts => 'la ment accelerada';

  @override
  String get onboardingConcernTemperature => 'la temperatura de l\'habitació';

  @override
  String get onboardingConcernPartner => 'la parella';

  @override
  String get onboardingConcernChildren => 'els fills';

  @override
  String get onboardingConcernPet => 'una mascota';

  @override
  String get onboardingConcernNoise => 'el soroll';

  @override
  String get onboardingConcernBathroomBreaks => 'anar al lavabo';

  @override
  String get onboardingConcernCaffeine => 'la cafeïna tard';

  @override
  String get onboardingConcernAlcohol => 'l\'alcohol';

  @override
  String get onboardingSummaryChapter => 'CAPÍTOL 3 · EL TEU PLA';

  @override
  String get onboardingSummaryTitle => 'El teu pla';

  @override
  String onboardingSummaryReminder(String time) {
    return 'Recordatori per anar a dormir a les $time';
  }

  @override
  String get onboardingStagesApple => 'Fases des del teu Apple Watch';

  @override
  String get onboardingStagesWatch => 'Fases des del teu rellotge';

  @override
  String get onboardingSoundsPhone => 'Sons des del telèfon';

  @override
  String get onboardingMovementPhone =>
      'Moviment des del telèfon sobre el matalàs';

  @override
  String get onboardingJournalNights => 'Nits que afegeixes al Diari';

  @override
  String get onboardingJournalMicOff =>
      'El micròfon està desactivat, així que el telèfon no mesura';

  @override
  String get onboardingEveryNight => 'Cada nit';

  @override
  String onboardingGoalPerNight(String goal) {
    return '$goal per nit';
  }

  @override
  String onboardingSmartFrom(String time) {
    return 'Intel·ligent des de les $time';
  }

  @override
  String get onboardingSignInFailed => 'No s\'ha pogut iniciar la sessió.';

  @override
  String get onboardingSignInTitle => 'Conserva les teves nits';

  @override
  String get onboardingSignInBody =>
      'Les teves nits i la subscripció es queden amb el teu compte, en aquest telèfon i en el següent.';

  @override
  String get onboardingSignInApple => 'Inicia sessió amb Apple';

  @override
  String get onboardingSignInGoogle => 'Continua amb Google';

  @override
  String get onboardingSignInEmail => 'Continua amb el correu';

  @override
  String get onboardingSoundsGathering => 'Reunint els sons de la nit';

  @override
  String get onboardingSoundsOfflineTitle => 'Els sons necessiten connexió';

  @override
  String get onboardingSoundsFailedTitle => 'No s\'han pogut carregar els sons';

  @override
  String get onboardingSoundsOfflineBody =>
      'GoodNight baixa els seus sons nocturns una vegada. Després sonen sense connexió.';

  @override
  String get onboardingSoundsFailedBody =>
      'GoodNight ho tornarà a provar automàticament d\'aquí a un moment.';

  @override
  String onboardingTrialTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Les primeres $count nits són gratis',
      one: 'La primera nit és gratis',
    );
    return '$_temp0';
  }

  @override
  String get onboardingTrialTonight => 'Aquesta nit';

  @override
  String onboardingTrialNight(int night) {
    return 'Nit $night';
  }

  @override
  String get onboardingTrialOpensTitle => 'Aquesta nit: tot s\'obre';

  @override
  String get onboardingTrialOpensLine => 'Avui no pagues res.';

  @override
  String onboardingTrialReminderTitle(int night) {
    return 'Nit $night: t\'ho recordem';
  }

  @override
  String get onboardingTrialReminderLine =>
      'Un avís dos dies abans que s\'acabi.';

  @override
  String get onboardingTrialCheckDate => 'Consulta la data a Ajustos.';

  @override
  String onboardingTrialPlanTitle(int night) {
    return 'Després de la nit $night: comença el teu pla';
  }

  @override
  String get onboardingTrialPlanLine =>
      'Cancel·la quan vulguis abans i no es cobra res.';

  @override
  String onboardingTrialTryFor(String price) {
    return 'Prova per $price';
  }

  @override
  String onboardingTrialNightsLabel(int count, int reminder) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count nits gratis, des d\'aquesta nit, amb un avís la nit $reminder.',
      one: '1 nit gratis, des d\'aquesta nit, amb un avís la nit $reminder.',
    );
    return '$_temp0';
  }

  @override
  String onboardingTrialNightsLabelNoReminder(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nits gratis, des d\'aquesta nit.',
      one: '1 nit gratis, des d\'aquesta nit.',
    );
    return '$_temp0';
  }

  @override
  String get reminderChannelName => 'Recordatori per anar a dormir';

  @override
  String get reminderChannelDescription =>
      'Un avís abans de la teva hora objectiu per anar a dormir.';

  @override
  String get reminderNotificationTitle => 'Hora de relaxar-te';

  @override
  String reminderNotificationBody(String time, String goal) {
    return 'Si te\'n vas a dormir a les $time, compliràs l\'objectiu de $goal.';
  }

  @override
  String get reminderUnreadable =>
      'No s\'ha pogut llegir el recordatori per anar a dormir. Es mostra el predeterminat.';

  @override
  String get reminderNotSaved =>
      'No s\'ha pogut desar el recordatori per anar a dormir.';

  @override
  String get reminderSection => 'Notificacions';

  @override
  String get reminderTitle => 'Recordatori per anar a dormir';

  @override
  String get reminderOff => 'Desactivat';

  @override
  String get reminderNotificationsOff =>
      'Les notificacions estan desactivades: el recordatori no es pot mostrar.';

  @override
  String reminderSheetMessage(String time) {
    return 'Abans d\'anar a dormir a les $time, segons la teva hora de despertar i l\'objectiu de son.';
  }

  @override
  String reminderAt(String time) {
    return 'A les $time';
  }

  @override
  String get reminderRemindMe => 'Recorda-m\'ho';

  @override
  String reminderLeadBefore(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min abans',
      one: '1 min abans',
    );
    return '$_temp0';
  }

  @override
  String get reminderRefusedTitle => 'Les notificacions estan desactivades';

  @override
  String reminderRefusedMessage(String system) {
    return 'El recordatori està activat, però $system no el mostrarà fins que permetis les notificacions.';
  }

  @override
  String get reminderTurnOn => 'Activa';

  @override
  String get reminderNotNow => 'Ara no';

  @override
  String get reviewTitle => 'T\'agrada GoodNight?';

  @override
  String get reviewMessage => 'La teva resposta ens ajuda a millorar.';

  @override
  String get reviewYes => 'Sí!';

  @override
  String get reviewNo => 'No gaire';

  @override
  String get reviewClose => 'Tanca';

  @override
  String get reviewThanksTitle => 'Gràcies per dir-nos-ho';

  @override
  String get reviewThanksMessage =>
      'Digues-nos què hem de millorar i ho revisarem.';

  @override
  String get reviewWriteToUs => 'Escriu-nos';

  @override
  String get soundsSettingsUnreadable =>
      'No s\'ha pogut llegir Desa clips. Es mostra el valor predeterminat.';

  @override
  String get soundsSettingsNotSaved => 'No s\'ha pogut desar Desa clips.';

  @override
  String get soundsSettingsSection => 'Sons nocturns';

  @override
  String get soundsSaveClips => 'Desa clips';

  @override
  String get soundsSaveClipsSubtitle =>
      'En tots dos casos, els sons s\'anoten i les gravacions s\'envien per entrenar GoodNight';

  @override
  String get soundsQuestionsTitle => 'Ajuda Puff a aprendre';

  @override
  String soundsQuestionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tres sons dels quals no estàvem segurs.',
      two: 'Dos sons dels quals no estàvem segurs.',
      one: 'Un so del qual no estàvem segurs.',
    );
    return '$_temp0';
  }

  @override
  String get soundsStopClip => 'Atura el clip';

  @override
  String get soundsPlayClip => 'Reprodueix el clip';

  @override
  String get soundsQuestionsThanks => 'Gràcies! Això ajuda Puff a aprendre.';

  @override
  String get soundsYes => 'Sí';

  @override
  String get soundsNo => 'No';

  @override
  String get soundsWhatWasIt => 'Què era?';

  @override
  String get soundsSomethingElse => 'Una altra cosa';

  @override
  String get soundsAskSnoring => 'Era un ronc?';

  @override
  String get soundsAskCough => 'Era tos?';

  @override
  String get soundsAskSpeech => 'Era algú parlant?';

  @override
  String get soundsAskNoise => 'Era un soroll fort?';

  @override
  String get soundsKindSnoring => 'Roncs';

  @override
  String get soundsKindCough => 'Tos';

  @override
  String get soundsKindSpeech => 'Parla';

  @override
  String get soundsKindNoise => 'Soroll fort';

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
    return '$kind · $amount · tipus desconegut';
  }

  @override
  String get soundsChipAll => 'Tots';

  @override
  String get soundsChipNoise => 'Soroll';

  @override
  String get soundsNoClipsSnoring => 'No queden clips de roncs.';

  @override
  String get soundsNoClipsCough => 'No queden clips de tos.';

  @override
  String get soundsNoClipsSpeech => 'No queden clips de parla.';

  @override
  String get soundsNoClipsNoise => 'No queden clips de sorolls forts.';

  @override
  String get soundsNoneSnoring => 'No s\'han detectat roncs.';

  @override
  String get soundsNoneCough => 'No s\'ha detectat tos.';

  @override
  String get soundsNoneSpeech => 'No s\'ha detectat parla.';

  @override
  String get soundsNoneNoise => 'No s\'han detectat sorolls forts.';

  @override
  String soundsSpan(String from, String to) {
    return '$from–$to';
  }

  @override
  String get soundsPageTitle => 'Sons nocturns';

  @override
  String get soundsDeleteFailed =>
      'No s\'ha pogut eliminar el clip. Torna-ho a provar.';

  @override
  String get soundsNightGoneTitle => 'Aquesta nit ja no hi és';

  @override
  String get soundsNightGoneMessage => 'Potser s\'ha eliminat.';

  @override
  String get soundsBack => 'Enrere';

  @override
  String get soundsNightFailedTitle => 'No s\'ha pogut obrir la nit';

  @override
  String get soundsNightFailedMessage => 'Torna enrere i torna-ho a provar.';

  @override
  String soundsHeaderClips(String night, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$night · $count clips',
      one: '$night · 1 clip',
    );
    return '$_temp0';
  }

  @override
  String soundsHeaderSounds(String night, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$night · $count sons',
      one: '$night · 1 so',
    );
    return '$_temp0';
  }

  @override
  String get soundsClipsOff =>
      'Els clips estan desactivats, així que aquests sons no es poden reproduir.';

  @override
  String get soundsSettingsLink => 'Ajustos';

  @override
  String soundsMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sons més.',
      one: '1 so més.',
    );
    return '$_temp0';
  }

  @override
  String get soundsPlay => 'Reprodueix';

  @override
  String get soundsDelete => 'Elimina';

  @override
  String soundsDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sons eliminats',
      one: 'Clip eliminat',
    );
    return '$_temp0';
  }

  @override
  String get soundsUndo => 'Desfés';

  @override
  String soundsClipPlace(String time, int index, int total) {
    return '$time · $index de $total';
  }

  @override
  String get soundsClipNotPlayed => 'No s\'ha pogut reproduir aquest clip.';

  @override
  String soundsDeleteSounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Elimina $count sons',
      one: 'Elimina',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardTitle => 'Sons';

  @override
  String soundsCardShaded(String spans) {
    return 'Ombrejat: sonaven els teus sons, $spans.';
  }

  @override
  String soundsCardPlayedSpan(String from, String to) {
    return '$from – $to';
  }

  @override
  String get soundsCardAllNight =>
      'Els teus sons van sonar tota la nit, així que no es van escoltar els sons de la nit.';

  @override
  String get soundsCardListen => 'Escolta la nit';

  @override
  String get soundsCardSee => 'Mira els sons de la nit';

  @override
  String soundsCardClips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count clips',
      one: '1 clip',
    );
    return '$_temp0';
  }

  @override
  String soundsCardSounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sons',
      one: '1 so',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardNone => 'Cap';

  @override
  String get soundsCardWearable =>
      'Per detectar roncs i parla, comença la nit a Aquesta nit amb el telèfon al llit.';

  @override
  String get soundsCardQuiet =>
      'Una nit tranquil·la. No s\'han detectat roncs, tos ni parla.';

  @override
  String get soundsCardSnoring => 'Roncs';

  @override
  String soundsCardCoughs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Estossecs',
      one: 'Estossec',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardTalking => 'Parla';

  @override
  String soundsCardNoises(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sorolls forts',
      one: 'Soroll fort',
    );
    return '$_temp0';
  }

  @override
  String soundsCardCount(String value, String label) {
    return '$value $label';
  }

  @override
  String get soundsActivityPause => 'Pausa';

  @override
  String get soundsActivityPlay => 'Reprodueix';

  @override
  String get soundsActivityStop => 'Atura';

  @override
  String get soundscapeMixSaved => 'Mescla desada.';

  @override
  String get soundscapeMixNotSaved => 'No s\'ha pogut desar la mescla.';

  @override
  String get soundscapeTryAgain => 'Torna-ho a provar';

  @override
  String get soundscapeNotPlayed => 'No s\'han pogut reproduir els sons.';

  @override
  String soundscapeNotDownloadedNamed(String name) {
    return 'No s\'ha pogut baixar $name.';
  }

  @override
  String get soundscapeNotDownloaded => 'No s\'han pogut baixar els sons.';

  @override
  String get soundscapeGettingSounds => 'Obtenint els sons';

  @override
  String get soundscapeStopSounds => 'Atura els sons';

  @override
  String get soundscapePlaySounds => 'Reprodueix els sons';

  @override
  String get soundscapeSaveMix => 'Desa la mescla';

  @override
  String get soundscapeAllNight => 'Tota la nit';

  @override
  String get soundscapeTimerTitle => 'Atura els sons després de';

  @override
  String get soundscapeAllSoundsTitle => 'Tots els sons';

  @override
  String get soundscapeAllSoundsMessage =>
      'Toca un so per afegir-lo a la mescla.';

  @override
  String get soundscapeMixFullLead => 'La mescla és plena.';

  @override
  String soundscapeMixFullMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Admet $count sons: treu-ne un de l\'anell per afegir-ne un altre.',
    );
    return '$_temp0';
  }

  @override
  String soundscapeMinutesLeft(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Queden $minutes min',
      one: 'Queda 1 min',
    );
    return '$_temp0';
  }

  @override
  String soundscapeControlLine(String title, String left) {
    return '$title · $left';
  }

  @override
  String soundscapeGetting(String title) {
    return 'Obtenint $title';
  }

  @override
  String soundscapePause(String title) {
    return 'Posa en pausa $title';
  }

  @override
  String soundscapePlay(String title) {
    return 'Reprodueix $title';
  }

  @override
  String get soundscapeCardTitle => 'Sons';

  @override
  String soundscapeCardOn(String title, String timer) {
    return 'Sons: $title, $timer';
  }

  @override
  String soundscapeCardOffLabel(String title) {
    return 'Sons: $title, apagats';
  }

  @override
  String get soundscapeCardOff => 'Apagats';

  @override
  String get soundscapeCardAllNight =>
      'Els teus sons sonen tota la nit, així que aquesta nit no s\'escoltaran els sons.';

  @override
  String get soundscapePageFailedTitle => 'No s\'han pogut obrir els sons';

  @override
  String get soundscapePageFailedMessage => 'Tanca l\'app i torna-la a obrir.';

  @override
  String get soundscapePageLabel => 'SONS';

  @override
  String get soundscapePlaybackChannel => 'Sons';

  @override
  String get soundscapePlaybackTitle => 'Els teus sons estan sonant';

  @override
  String get soundscapeSaveMixTitle => 'Desa la mescla';

  @override
  String get soundscapeSaveMixMessage => 'Posa un nom a la teva mescla.';

  @override
  String get soundscapeRenameMixTitle => 'Canvia el nom de la mescla';

  @override
  String get soundscapeRenameMixMessage => 'Posa un nom nou a aquesta mescla.';

  @override
  String get soundscapeMixNameLabel => 'Nom';

  @override
  String get soundscapeMixNameSave => 'Desa';

  @override
  String get soundscapeMixRename => 'Canvia el nom';

  @override
  String get soundscapeMixDelete => 'Elimina';

  @override
  String get soundscapeMixDeleted => 'S\'ha eliminat la mescla.';

  @override
  String get soundscapeUndo => 'Desfés';

  @override
  String get soundscapeMixNotDeleted => 'No s\'ha pogut eliminar la mescla.';

  @override
  String soundscapeMixesFull(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Tens $count mescles desades. Elimina\'n una per desar-ne una altra.',
      one: 'Tens $count mescla desada. Elimina-la per desar-ne una altra.',
    );
    return '$_temp0';
  }

  @override
  String get soundscapeMixOptionsHint => 'Canvia el nom o elimina';

  @override
  String get subscriptionPlanMonthly => 'Mensual';

  @override
  String get subscriptionPlanYearly => 'Anual';

  @override
  String get subscriptionPlanLifetime => 'Vitalici';

  @override
  String subscriptionPerMonth(String price) {
    return '$price/mes';
  }

  @override
  String subscriptionPerYear(String price) {
    return '$price/any';
  }

  @override
  String get subscriptionTitle => 'Aconsegueix GoodNight';

  @override
  String get subscriptionTitleTrial => 'Prova GoodNight gratis';

  @override
  String get subscriptionSubscribe => 'Subscriu-t\'hi';

  @override
  String subscriptionTryFor(String price) {
    return 'Prova per $price';
  }

  @override
  String subscriptionTermsMonthly(String price) {
    return '$price. Es renova cada mes fins que la cancel·lis.';
  }

  @override
  String subscriptionTermsYearly(String price) {
    return '$price. Es renova cada any fins que la cancel·lis.';
  }

  @override
  String subscriptionTermsTrialMonthly(String trial, String price) {
    return '$trial gratis, després $price. Es renova cada mes fins que la cancel·lis.';
  }

  @override
  String subscriptionTermsTrialYearly(String trial, String price) {
    return '$trial gratis, després $price. Es renova cada any fins que la cancel·lis.';
  }

  @override
  String subscriptionDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dies',
      one: '1 dia',
    );
    return '$_temp0';
  }

  @override
  String subscriptionWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count setmanes',
      one: '1 setmana',
    );
    return '$_temp0';
  }

  @override
  String subscriptionMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mesos',
      one: '1 mes',
    );
    return '$_temp0';
  }

  @override
  String subscriptionYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count anys',
      one: '1 any',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTrialChip(String trial) {
    return '$trial gratis';
  }

  @override
  String get subscriptionNoTrial => 'sense prova';

  @override
  String get subscriptionToday => 'Avui';

  @override
  String get subscriptionTodayFree => 'Accés complet, gratis';

  @override
  String subscriptionDay(int day) {
    return 'Dia $day';
  }

  @override
  String get subscriptionReminderLine =>
      'T\'avisem dos dies abans que s\'acabi';

  @override
  String get subscriptionCheckDate => 'Consulta la data a Ajustos';

  @override
  String subscriptionChargeLine(String price) {
    return 'Comença $price, tret que la cancel·lis';
  }

  @override
  String subscriptionTodayPaid(String price) {
    return '$price, accés complet';
  }

  @override
  String get subscriptionEveryMonth => 'Cada mes';

  @override
  String get subscriptionEveryYear => 'Cada any';

  @override
  String subscriptionRenewsLine(String price) {
    return 'Es renova per $price fins que la cancel·lis';
  }

  @override
  String subscriptionNothingBefore(int day) {
    return 'Cancel·la-la quan vulguis. No es cobra res abans del dia $day.';
  }

  @override
  String get subscriptionCancelInSettings =>
      'Cancel·la-la quan vulguis a Ajustos.';

  @override
  String subscriptionFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'prova gratuïta de $count dies',
      one: 'prova gratuïta d\'un dia',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'prova gratuïta de $count setmanes',
      one: 'prova gratuïta d\'una setmana',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'prova gratuïta de $count mesos',
      one: 'prova gratuïta d\'un mes',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'prova gratuïta de $count anys',
      one: 'prova gratuïta d\'un any',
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
    return 'La $trial ve amb el pla $trialPlan. El pla $plan comença avui per $price.';
  }

  @override
  String subscriptionWinBackElsewhere(
    String trialPlan,
    String length,
    String plan,
    String price,
  ) {
    return 'El pla $trialPlan inclou $length gratis. El pla $plan comença avui per $price.';
  }

  @override
  String get subscriptionShieldTitle => 'Sense càrrecs';

  @override
  String subscriptionShieldLine(int day) {
    return 'abans del dia $day';
  }

  @override
  String get subscriptionShieldCancelTitle => 'Cancel·la';

  @override
  String get subscriptionShieldCancelLine => 'quan vulguis';

  @override
  String subscriptionShieldRemind(int day, String price, int reminder) {
    return 'Gratis fins al dia $day, després $price tret que la cancel·lis. T\'ho recordem el dia $reminder.';
  }

  @override
  String subscriptionShieldCheckDate(int day, String price) {
    return 'Gratis fins al dia $day, després $price tret que la cancel·lis. Consulta la data a Ajustos.';
  }

  @override
  String subscriptionShieldFree(int day, String price) {
    return 'Gratis fins al dia $day, després $price tret que la cancel·lis.';
  }

  @override
  String subscriptionShieldMonthly(String price) {
    return '$price avui i després cada mes fins que la cancel·lis.';
  }

  @override
  String subscriptionShieldYearly(String price) {
    return '$price avui i després cada any fins que la cancel·lis.';
  }

  @override
  String get subscriptionNothingToRestore =>
      'No s\'ha trobat cap subscripció per restaurar.';

  @override
  String get subscriptionNotEntitled =>
      'La compra s\'ha fet, però encara no està activa. Prova Restaura.';

  @override
  String get subscriptionPending =>
      'Esperant l\'aprovació. GoodNight s\'obrirà quan s\'aprovi.';

  @override
  String get subscriptionOffline =>
      'No tens connexió. Connecta\'t i torna-ho a provar.';

  @override
  String get subscriptionStoreUnavailable =>
      'Les compres no estan disponibles en aquest dispositiu.';

  @override
  String get subscriptionPlanUnavailable =>
      'Aquest pla no està disponible ara mateix.';

  @override
  String get subscriptionAlreadyOwned => 'Ja tens aquest pla. Prova Restaura.';

  @override
  String get subscriptionFailed => 'Alguna cosa ha fallat. Torna-ho a provar.';

  @override
  String get subscriptionFinishFailed =>
      'No s\'ha pogut acabar. Torna-ho a provar.';

  @override
  String get subscriptionTryAgain => 'Torna-ho a provar';

  @override
  String get subscriptionLastStep => 'Últim pas';

  @override
  String get subscriptionLoadFailedTitle =>
      'No s\'han pogut carregar els plans';

  @override
  String get subscriptionLoadFailedMessage =>
      'Comprova la connexió i torna-ho a provar.';

  @override
  String get subscriptionRestore => 'Restaura';

  @override
  String get subscriptionRestoring => 'Restaurant…';

  @override
  String get subscriptionTerms => 'Condicions';

  @override
  String get subscriptionPrivacy => 'Privadesa';

  @override
  String get subscriptionReminderChannel => 'Recordatori del període gratuït';

  @override
  String get subscriptionReminderChannelInfo =>
      'Un avís dos dies abans que s\'acabi el període gratuït.';

  @override
  String get subscriptionReminderTitle =>
      'El període gratuït s\'acaba d\'aquí a dos dies';

  @override
  String get subscriptionReminderBody =>
      'No se\'t cobrarà res si la cancel·les avui.';

  @override
  String subscriptionRowTitle(String plan) {
    return 'GoodNight $plan';
  }

  @override
  String subscriptionEnds(String date) {
    return 'S\'acaba el dia $date';
  }

  @override
  String subscriptionFreeUntil(String date) {
    return 'Gratis fins al dia $date';
  }

  @override
  String subscriptionFreeUntilThen(String date, String price) {
    return 'Gratis fins al dia $date, després $price';
  }

  @override
  String subscriptionRenews(String date) {
    return 'Es renova el dia $date';
  }

  @override
  String subscriptionRenewsAt(String date, String price) {
    return 'Es renova el dia $date per $price';
  }

  @override
  String get subscriptionBillingIssue =>
      'La botiga no ha pogut cobrar l\'últim pagament. Actualitza\'l a Gestiona la subscripció.';

  @override
  String get subscriptionManageFailed =>
      'No s\'han pogut obrir les subscripcions de la botiga.';

  @override
  String get subscriptionSection => 'Subscripció';

  @override
  String get subscriptionManage => 'Gestiona la subscripció';

  @override
  String get subscriptionDeleteTitle => 'Tens una subscripció activa';

  @override
  String get subscriptionDeleteMessage =>
      'Eliminar el compte no la cancel·la. La botiga continua cobrant fins que la cancel·lis allà.';

  @override
  String get subscriptionDeleteContinue => 'Continua i elimina';

  @override
  String subscriptionStartFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Comença $count dies gratis',
      one: 'Comença el dia gratis',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Comença $count setmanes gratis',
      one: 'Comença la setmana gratis',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Comença $count mesos gratis',
      one: 'Comença el mes gratis',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Comença $count anys gratis',
      one: 'Comença l\'any gratis',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Accés complet, gratis durant $count dies',
      one: 'Accés complet, gratis durant un dia',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Accés complet, gratis durant $count setmanes',
      one: 'Accés complet, gratis durant una setmana',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Accés complet, gratis durant $count mesos',
      one: 'Accés complet, gratis durant un mes',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Accés complet, gratis durant $count anys',
      one: 'Accés complet, gratis durant un any',
    );
    return '$_temp0';
  }

  @override
  String subscriptionWinBackChip(String length) {
    return 'Hola de nou · $length gratis';
  }

  @override
  String subscriptionNothingBeforeDate(String date) {
    return 'Cancel·la-la quan vulguis. Abans del dia $date no es cobra res.';
  }

  @override
  String subscriptionShieldLineDate(String date) {
    return 'abans del dia $date';
  }

  @override
  String subscriptionShieldRemindDate(
    String date,
    String price,
    String reminder,
  ) {
    return 'Gratis fins al dia $date, després $price tret que la cancel·lis. El dia $reminder t\'ho recordem.';
  }

  @override
  String subscriptionShieldCheckSettingsDate(String date, String price) {
    return 'Gratis fins al dia $date, després $price tret que la cancel·lis. Consulta la data a Ajustos.';
  }

  @override
  String subscriptionShieldFreeDate(String date, String price) {
    return 'Gratis fins al dia $date, després $price tret que la cancel·lis.';
  }

  @override
  String sunUpSince(String time) {
    return 'El sol ha sortit a les $time.';
  }

  @override
  String sunUpSinceAbout(String time) {
    return 'El sol ha sortit cap a les $time.';
  }

  @override
  String sunSunriseAt(String time) {
    return 'Surt el sol a les $time.';
  }

  @override
  String sunSunriseAtAbout(String time) {
    return 'Surt el sol cap a les $time.';
  }

  @override
  String get sunDaylightNow =>
      'Deu minuts de llum natural ara t\'ajuden a dormir aquesta nit.';

  @override
  String get sunDaylightSoon =>
      'Deu minuts de llum natural poc després t\'ajuden a dormir aquesta nit.';

  @override
  String get sunSection => 'Sol i cel';

  @override
  String get sunEstimated => 'Les hores del sol són estimades.';

  @override
  String get sunAllowLocationMessage =>
      'Permet la ubicació per veure la teva sortida i posta del sol.';

  @override
  String get sunAllowLocation => 'Permet la ubicació';

  @override
  String get sunTimes => 'Hores del sol';

  @override
  String get sunNotKnownYet => 'Encara no se sap';

  @override
  String get sunUpAllDay => 'Sol tot el dia';

  @override
  String get sunDownAllDay => 'Sense sol tot el dia';

  @override
  String sunAllDayFromTimeZone(String times) {
    return '$times, segons la teva zona horària';
  }

  @override
  String sunTimesFromTimeZone(String sunrise, String sunset) {
    return 'Cap a les $sunrise i les $sunset, segons la teva zona horària';
  }

  @override
  String get sunFromLocation => 'Segons la teva ubicació';

  @override
  String sunTimesValue(String sunrise, String sunset) {
    return '$sunrise · $sunset';
  }

  @override
  String get tonightGoodMorning => 'Bon dia';

  @override
  String get tonightGoodAfternoon => 'Bona tarda';

  @override
  String get tonightGoodEvening => 'Bon vespre';

  @override
  String get tonightCheckIn => 'Com has dormit?';

  @override
  String get tonightSeeNight => 'Mira la meva nit';

  @override
  String get tonightStartSleep => 'Comença a dormir';

  @override
  String tonightSourceAppleWatch(String source) {
    return 'Apple Watch · a través de $source';
  }

  @override
  String tonightSourceWatch(String source) {
    return 'El teu rellotge · a través de $source';
  }

  @override
  String get tonightTitle => 'Aquesta nit';

  @override
  String tonightLastNightScore(int score) {
    return 'Ahir a la nit $score';
  }

  @override
  String get tonightAllowMicrophone => 'Permet el micròfon';

  @override
  String tonightNoPhoneWatch(String link) {
    return 'Les teves nits venen del rellotge. $link per mesurar també amb el telèfon.';
  }

  @override
  String tonightNoPhoneJournal(String link) {
    return 'Les teves nits venen del Diari. $link per mesurar amb el telèfon.';
  }

  @override
  String get tonightLastNight => 'Ahir a la nit';

  @override
  String tonightTimeRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get tonightAsleep => 'dormint';

  @override
  String get tonightInBed => 'al llit';

  @override
  String get tonightToFallAsleep => 'per adormir-te';

  @override
  String get tonightEstimated => 'Estimat amb el telèfon';

  @override
  String get tonightTargetsSaveFailed =>
      'No s\'han pogut desar els teus objectius de son.';

  @override
  String get tonightBedSheetTitle => 'Hora d\'anar a dormir';

  @override
  String tonightBedOutOfRange(String earliest, String latest) {
    return 'L\'hora d\'anar a dormir ha de ser entre les $earliest i les $latest.';
  }

  @override
  String get tonightSave => 'Desa';

  @override
  String get trackedNightWakeUpBy => 'Despertar abans de';

  @override
  String trackedNightWakeUpByTime(String time) {
    return 'Despertar abans de les $time';
  }

  @override
  String get trackedNightAlarmOff => 'Desactivada';

  @override
  String get trackedNightAlarmTonight => 'Alarma aquesta nit';

  @override
  String get trackedNightWindowOff => 'Cap';

  @override
  String trackedNightAlarmTooLate(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Pot sonar com a màxim $hours hores després de començar.',
      one: 'Pot sonar com a màxim 1 hora després de començar.',
    );
    return '$_temp0';
  }

  @override
  String trackedNightSmartWindow(String from, String wake) {
    return 'Entre les $from i les $wake, en el teu moment més lleuger.';
  }

  @override
  String get trackedNightAlarmNotificationsOff =>
      'Les notificacions estan desactivades: Posposa i Atura només a l\'app.';

  @override
  String get trackedNightNoAlarmTonight =>
      'Sense alarma aquesta nit. Acaba tu mateix la nit al matí.';

  @override
  String get trackedNightWakeSheetMessage =>
      'El despertador intel·ligent pot sonar abans, mai després.';

  @override
  String trackedNightWakeTooLate(int hours, String latest) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other:
          'Pot sonar com a màxim $hours hores després de començar. Ara, a les $latest com a molt tard.',
      one:
          'Pot sonar com a màxim 1 hora després de començar. Ara, a les $latest com a molt tard.',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightSave => 'Desa';

  @override
  String get trackedNightCheckInOpenFailedTitle =>
      'No s\'ha pogut obrir la nit';

  @override
  String get trackedNightCheckInOpenFailedMessage =>
      'Torna enrere i torna-ho a provar.';

  @override
  String get trackedNightBack => 'Enrere';

  @override
  String get trackedNightFinishFailed =>
      'No s\'ha pogut acabar la nit. Torna-ho a provar.';

  @override
  String get trackedNightFinishFailedLater =>
      'No s\'ha pogut acabar la nit. Torna-ho a provar o torna enrere: s\'acabarà la propera vegada que obris GoodNight.';

  @override
  String get trackedNightBackToTonight => 'Torna a Aquesta nit';

  @override
  String get trackedNightGoodMorning => 'Bon dia';

  @override
  String get trackedNightHowDoYouFeel => 'Com et sents?';

  @override
  String trackedNightCheckInNight(String night, String start, String end) {
    return '$night · $start – $end';
  }

  @override
  String get trackedNightNoteLabel => 'Nota';

  @override
  String get trackedNightNoteHint => 'Alguna cosa sobre la nit? (opcional)';

  @override
  String get trackedNightSeeMyNight => 'Mira la meva nit';

  @override
  String get trackedNightTagsTonight => 'Aquesta nit';

  @override
  String trackedNightTagsHealthSource(String store) {
    return 'Els entrenaments i els passos vénen de $store.';
  }

  @override
  String get trackedNightTagsTitle => 'Etiquetes';

  @override
  String get trackedNightTagsEdit => 'Edita';

  @override
  String get trackedNightTagsNone => 'Sense etiquetes per a aquesta nit.';

  @override
  String trackedNightWorkoutAt(String time) {
    return 'Entrenament $time';
  }

  @override
  String trackedNightWorkoutFrom(String time, String store) {
    return 'L\'entrenament de les $time ve de $store.';
  }

  @override
  String get trackedNightDone => 'Fet';

  @override
  String get trackedNightDeleteFailed =>
      'No s\'ha pogut eliminar la nit. Torna-ho a provar.';

  @override
  String get trackedNightAnswerSaveFailed =>
      'No s\'ha pogut desar la resposta. Torna-ho a provar.';

  @override
  String get trackedNightTagsSaveFailed =>
      'No s\'han pogut desar les etiquetes. Torna-ho a provar.';

  @override
  String get trackedNightGoneTitle => 'Aquesta nit ja no hi és';

  @override
  String get trackedNightGoneMessage => 'Potser s\'ha eliminat.';

  @override
  String trackedNightStoppedPartial(String time) {
    return 'Aturada a les $time · nit parcial';
  }

  @override
  String get trackedNightWhy => 'Per què';

  @override
  String get trackedNightSources => 'Fonts';

  @override
  String get trackedNightHowWeMeasure => 'Com mesurem';

  @override
  String trackedNightInterruptedBanner(String time) {
    return 'GoodNight es va aturar a les $time, així que la resta de la nit no es va mesurar. Això és el que va registrar.';
  }

  @override
  String get trackedNightNoMovementTitle => 'No s\'ha detectat moviment';

  @override
  String get trackedNightNoMovementMessage =>
      'Aquesta nit, posa el telèfon sobre el matalàs al costat del coixí, cap per avall.';

  @override
  String get trackedNightStages => 'Fases';

  @override
  String trackedNightMeasuredSpan(String start, String end) {
    return '$start – $end mesurat';
  }

  @override
  String trackedNightInBed(String duration) {
    return '$duration al llit';
  }

  @override
  String get trackedNightFeltAwful => 'T\'has sentit fatal';

  @override
  String get trackedNightFeltPoor => 'T\'has sentit malament';

  @override
  String get trackedNightFeltOkay => 'T\'has sentit regular';

  @override
  String get trackedNightFeltGood => 'T\'has sentit bé';

  @override
  String get trackedNightFeltGreat => 'T\'has sentit genial';

  @override
  String get trackedNightDeleteNight => 'Elimina la nit';

  @override
  String trackedNightAsleepUntil(String time) {
    return 'Dormint fins a les $time';
  }

  @override
  String get trackedNightTimeAsleep => 'Temps dormint';

  @override
  String get trackedNightFellAsleepIn => 'T\'has adormit en';

  @override
  String get trackedNightNotRecorded => 'No registrat';

  @override
  String get trackedNightNeverSettled => 'No t\'has arribat a adormir';

  @override
  String get trackedNightEfficiency => 'Eficiència';

  @override
  String trackedNightEfficiencyValue(int percent) {
    return '$percent %';
  }

  @override
  String get trackedNightWokeUp => 'T\'has despertat';

  @override
  String trackedNightAwakenings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vegades',
      one: '1 vegada',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightLowestHeartRate => 'Freqüència cardíaca més baixa';

  @override
  String trackedNightHeartRateValue(int rate) {
    return '$rate ppm';
  }

  @override
  String get trackedNightHeartRateVariability =>
      'Variabilitat de la freqüència cardíaca';

  @override
  String trackedNightHrvValue(int milliseconds) {
    return '$milliseconds ms';
  }

  @override
  String get trackedNightHowWeMeasureMessage =>
      'Les fases del telèfon són estimacions.';

  @override
  String get trackedNightGotIt => 'Entesos';

  @override
  String get trackedNightMovementTitle => 'Moviment';

  @override
  String get trackedNightMovementBody =>
      'Sobre el matalàs, el telèfon nota quan et gires. Les estones llargues sense moure\'t compten com a son lleuger o profund.';

  @override
  String get trackedNightSoundTitle => 'So';

  @override
  String get trackedNightSoundBody =>
      'El micròfon capta quant soroll hi ha a l\'habitació.';

  @override
  String get trackedNightEstimateTitle => 'Una estimació, no un diagnòstic';

  @override
  String get trackedNightEstimateBody =>
      'Un telèfon no pot veure el son REM. Un rellotge amb sensor de freqüència cardíaca mesura amb més precisió.';

  @override
  String trackedNightSourcesMessage(String watch, String store) {
    return '$watch ha mesurat aquesta nit. GoodNight l\'ha llegida de $store.';
  }

  @override
  String trackedNightSourcesStages(String watch) {
    return 'De $watch, que mesura amb la teva freqüència cardíaca.';
  }

  @override
  String trackedNightSourcesTimesOnly(String watch) {
    return '$watch ha donat les hores del teu son, sense fases.';
  }

  @override
  String get trackedNightSourcesHeartRateTitle => 'Freqüència cardíaca';

  @override
  String trackedNightSourcesHeartRate(String watch, String store) {
    return 'De $watch, llegida de $store.';
  }

  @override
  String get trackedNightSourcesSoundsTitle => 'Sons';

  @override
  String get trackedNightSourcesSoundsPhone => 'Del telèfon al teu llit.';

  @override
  String get trackedNightSourcesSoundsNone =>
      'Comença la nit a Aquesta nit amb el telèfon al llit per detectar roncs i parla.';

  @override
  String get trackedNightSourcePhoneLowSignal =>
      'Telèfon · només hores, sense fases';

  @override
  String get trackedNightSourcePhoneTimes => 'Telèfon · només hores';

  @override
  String get trackedNightSourcePhoneStages => 'Telèfon · fases estimades';

  @override
  String get trackedNightSourceManual => 'Manual · només hores';

  @override
  String trackedNightSourceHealthTimes(String store) {
    return '$store · només hores';
  }

  @override
  String trackedNightSourceWatch(String watch, String store) {
    return '$watch · a través de $store';
  }

  @override
  String trackedNightSourceWatchTimes(String watch, String store) {
    return '$watch · a través de $store · només hores';
  }

  @override
  String trackedNightTitle(String weekday) {
    return 'Nit de $weekday';
  }

  @override
  String trackedNightOlderTitle(String weekday, String date) {
    return '$weekday $date';
  }

  @override
  String get trackedNightScorePartial => 'Parcial';

  @override
  String get trackedNightScorePoor => 'Baixa';

  @override
  String get trackedNightScoreFair => 'Acceptable';

  @override
  String get trackedNightScoreGood => 'Bona';

  @override
  String get trackedNightScoreGreat => 'Excel·lent';

  @override
  String get trackedNightScoreTooShort => 'Massa curta';

  @override
  String get trackedNightMicrophoneDenied =>
      'Activa el micròfon a Ajustos per mesurar la nit.';

  @override
  String get trackedNightAlarmUnsupported =>
      'Aquest telèfon no pot programar l\'alarma. Desactiva-la aquesta nit.';

  @override
  String get trackedNightStartFailed =>
      'No s\'ha pogut començar la nit. Torna-ho a provar.';

  @override
  String get trackedNightNotificationsOffTitle =>
      'Les notificacions estan desactivades';

  @override
  String get trackedNightNotificationsOffMessage =>
      'L\'alarma sonarà igualment, però el telèfon bloquejat no mostrarà Posposa ni Atura. Activa-les per aturar-la des de la pantalla bloquejada.';

  @override
  String get trackedNightTurnOn => 'Activa';

  @override
  String get trackedNightStartAnyway => 'Comença igualment';

  @override
  String get trackedNightSetupTitle => 'Abans de dormir';

  @override
  String get trackedNightPlacementTitle => 'Telèfon sobre el matalàs';

  @override
  String get trackedNightPlacementMessage =>
      'Al costat del coixí, cap per avall. Nota com et mous i escolta l\'habitació.';

  @override
  String get trackedNightCharging => 'Carregant. Tot a punt per a la nit.';

  @override
  String get trackedNightPlugInTitle => 'Connecta el carregador';

  @override
  String get trackedNightPlugInMessage =>
      'Mesurar tota la nit consumeix molta bateria.';

  @override
  String get trackedNightStart => 'Comença';

  @override
  String get trackedNightShortTitle => 'Massa curta';

  @override
  String trackedNightShortMessage(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other:
          '$minutes minuts són massa poc per mesurar una nit. La vols descartar?',
      one: '1 minut és massa poc per mesurar una nit. La vols descartar?',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightDiscard => 'Descarta';

  @override
  String get trackedNightKeepIt => 'Conserva-la';

  @override
  String get trackedNightDiscardFailed => 'No s\'ha pogut descartar la nit.';

  @override
  String trackedNightNotKept(String day) {
    return 'No s\'ha conservat, ja tens una nit aquest dia: $day';
  }

  @override
  String get trackedNightNoAlarm => 'Sense alarma';

  @override
  String trackedNightSmartFrom(String time) {
    return 'Intel·ligent des de les $time';
  }

  @override
  String trackedNightRingsAgainAt(String time) {
    return 'Torna a sonar a les $time';
  }

  @override
  String trackedNightWakeUpByRangAt(String wake, String rang) {
    return 'Despertar abans de les $wake · ha sonat a les $rang';
  }

  @override
  String trackedNightRangAt(String time) {
    return 'ha sonat a les $time';
  }

  @override
  String get trackedNightSnoozed => 'Posposada';

  @override
  String trackedNightSnooze(String duration) {
    return 'Posposa $duration';
  }

  @override
  String get trackedNightNoSnoozesLeft => 'No queden posposicions';

  @override
  String get trackedNightHoldToStop => 'Mantén per aturar';
}
