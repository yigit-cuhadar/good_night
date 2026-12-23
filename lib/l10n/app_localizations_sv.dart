// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Swedish (`sv`).
class AppLocalizationsSv extends AppLocalizations {
  AppLocalizationsSv([String locale = 'sv']) : super(locale);

  @override
  String get accountDeleteRemovesData => 'Dina data i appen';

  @override
  String accountDeleteRemovesSignIn(String email) {
    return 'Din inloggning ($email)';
  }

  @override
  String get accountDeleteSubscriptionNote =>
      'Din prenumeration avslutas inte av detta: debiteringen fortsätter via din appbutik tills du avslutar den där.';

  @override
  String get accountDeleteTitle => 'Radera konto';

  @override
  String get accountDeleteGuestTitle => 'Radera mina data';

  @override
  String get accountDeleteIntro =>
      'Detta raderas permanent från våra servrar, direkt:';

  @override
  String get accountDeleteAfter => 'Du loggas ut. Det går inte att ångra.';

  @override
  String get accountDeleteAlmostDone =>
      'Nästan klart: dina data är raderade, men inte din inloggning än. Försök igen för att slutföra.';

  @override
  String get accountDeleteFinish => 'Försök igen';

  @override
  String get accountDeleteConfirmTitle => 'Radera allt?';

  @override
  String get accountDeleteConfirmBody => 'Dina data försvinner för alltid.';

  @override
  String get accountDeleteConfirmAppleBody =>
      'Dina data försvinner för alltid. Logga in med Apple för att bekräfta.';

  @override
  String get accountDeleteConfirm => 'Radera';

  @override
  String get accountDeleteSignInTitle => 'Bekräfta att det är du';

  @override
  String get accountDeletePasswordBody =>
      'Ange ditt lösenord för att radera ditt konto.';

  @override
  String get accountDeleteSignInBody =>
      'Logga in igen för att radera ditt konto.';

  @override
  String get accountDeleteSignInGoogleBody =>
      'Logga in med Google igen för att radera ditt konto.';

  @override
  String get accountDeleteSignInAppleBody =>
      'Logga in med Apple igen för att radera ditt konto.';

  @override
  String get accountDeleteSignInOr => 'eller';

  @override
  String get accountDeleteUnavailable =>
      'Det går inte att radera konton än, så inget raderades.';

  @override
  String get accountDeleteOffline =>
      'Du är offline, så inget raderades. Anslut till internet och försök igen.';

  @override
  String get accountDeletePasswordWrong => 'Lösenordet är fel';

  @override
  String get accountDeleteOtherAccount =>
      'Det är ett annat konto. Logga in med det du använder här.';

  @override
  String get accountDeleteTooManyRequests =>
      'För många försök. Försök igen senare';

  @override
  String get accountDeleteFailed => 'Kunde inte radera dina data. Försök igen';

  @override
  String get accountPrivacyTitle => 'Integritet';

  @override
  String get accountPrivacyShareUsage => 'Dela användningsdata';

  @override
  String get accountPrivacyShareUsageInfo =>
      'Användning, kraschrapporter och nätternas resultat';

  @override
  String get accountPrivacyPolicy => 'Integritetspolicy';

  @override
  String get accountPrivacySaveFailed =>
      'Kunde inte spara ditt val. Försök igen';

  @override
  String get accountDeleteAlmostDoneTitle => 'Nästan klart';

  @override
  String get accountDeleteAlmostDoneBody =>
      'dina data är raderade, men inte din inloggning än. Försök igen för att slutföra.';

  @override
  String get accountKeepNightsTitle => 'Behåll dina nätter';

  @override
  String get accountKeepNightsMessage =>
      'Med ett konto behåller du dina nätter om du byter telefon.';

  @override
  String get accountDeletedTitle => 'Kontot raderat';

  @override
  String get accountDeletedMessage =>
      'Dina nätter är borta från den här telefonen och från vår server.';

  @override
  String get accountDeletedStartAgain => 'Börja om';

  @override
  String get accountSettingsTitle => 'Inställningar';

  @override
  String get accountSettingsAccount => 'Konto';

  @override
  String get accountSettingsHelp => 'Hjälp';

  @override
  String get accountSettingsHelpFeedback => 'Hjälp och feedback';

  @override
  String get accountSettingsDataPrivacy => 'Data och integritet';

  @override
  String get accountCreate => 'Skapa ett konto';

  @override
  String get accountCreateInfo => 'Behåll dina nätter om du byter telefon';

  @override
  String get accountSignIn => 'Logga in';

  @override
  String get accountSignedIn => 'Inloggad';

  @override
  String get accountSignOut => 'Logga ut';

  @override
  String get accountMethodEmail => 'E-post';

  @override
  String get accountShareAnalytics => 'Dela användningsanalys';

  @override
  String get accountShareAnalyticsInfoAppleHealth =>
      'Aldrig värden från Apple Health eller inspelningar';

  @override
  String get accountShareAnalyticsInfoHealthConnect =>
      'Aldrig värden från Health Connect eller inspelningar';

  @override
  String get alarmNotificationTitle => 'God morgon';

  @override
  String get alarmNotificationSnooze => 'Snooza';

  @override
  String get alarmNotificationStop => 'Stopp';

  @override
  String get alarmChannel => 'Alarm';

  @override
  String get alarmSettingsUnreadable =>
      'Kunde inte läsa alarminställningarna. Visar standardvärdena.';

  @override
  String get alarmSettingsNotSaved => 'Kunde inte spara alarminställningarna.';

  @override
  String get alarmSection => 'Alarm';

  @override
  String get alarmNotificationsOffLead => 'Notiser är av:';

  @override
  String get alarmNotificationsOffMessage => 'Snooza och Stopp bara i appen.';

  @override
  String get alarmTurnOn => 'Slå på';

  @override
  String get alarmSmartWindow => 'Smart fönster';

  @override
  String get alarmSmartWindowOff => 'Ringer vid din väckningstid';

  @override
  String get alarmSmartWindowOn => 'Förvalt inför natten';

  @override
  String get alarmSmartWindowMessage => 'Förvalt varje kväll inför natten.';

  @override
  String get alarmSnooze => 'Snooza';

  @override
  String get alarmSnoozeMessage => 'Hur länge tills det ringer igen.';

  @override
  String get alarmSnoozeLimit => 'Snoozegräns';

  @override
  String get alarmSnoozeLimitMessage =>
      'Efter sista snoozen erbjuder alarmet bara Stopp.';

  @override
  String get alarmOff => 'Av';

  @override
  String get alarmNoLimit => 'Ingen gräns';

  @override
  String alarmSnoozes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gånger',
      one: '1 gång',
    );
    return '$_temp0';
  }

  @override
  String get announcementsChannelName => 'Nyheter från GoodNight';

  @override
  String get announcementsChannelDescription =>
      'Nya ljud, funktioner och tips.';

  @override
  String get appTitle => 'GoodNight';

  @override
  String get appStartFailedTitle => 'Kunde inte starta';

  @override
  String get appStartFailedMessage =>
      'Kontrollera din anslutning och försök igen.';

  @override
  String get appTryAgain => 'Försök igen';

  @override
  String get authSignIn => 'Logga in';

  @override
  String get authSignUp => 'Skapa konto';

  @override
  String get authSignInWithEmail => 'Logga in med e-post';

  @override
  String get authEmail => 'E-post';

  @override
  String get authPassword => 'Lösenord';

  @override
  String get authForgotPassword => 'Glömt lösenordet?';

  @override
  String get authSwitchToSignUp => 'Inget konto? Skapa ett';

  @override
  String get authSwitchToSignIn => 'Har du redan ett konto? Logga in';

  @override
  String get authContinueWithGoogle => 'Fortsätt med Google';

  @override
  String get authContinueWithApple => 'Fortsätt med Apple';

  @override
  String get authUseEmail => 'Använd e-post i stället';

  @override
  String get authOtherOptions => 'Fler alternativ';

  @override
  String get authContinueAsGuest => 'Fortsätt som gäst';

  @override
  String get authSigningIn => 'Loggar in…';

  @override
  String authTerms(String terms, String privacy) {
    return 'Genom att fortsätta godkänner du $terms och $privacy.';
  }

  @override
  String get authTermsLink => 'användarvillkoren';

  @override
  String get authPrivacyLink => 'integritetspolicyn';

  @override
  String get authInvalidEmail => 'Ange en giltig e-postadress';

  @override
  String get authShortPassword => 'Använd minst 6 tecken';

  @override
  String get authResetSent => 'Mejl för att återställa lösenordet har skickats';

  @override
  String get authSignInFailed => 'Inloggningen slutfördes inte. Försök igen.';

  @override
  String get authLinkFailed => 'Kunde inte logga in. Försök igen.';

  @override
  String get authNotNow => 'Inte nu';

  @override
  String get authReplaceGuestTitle => 'Använda ditt befintliga konto?';

  @override
  String get authReplaceGuestBody =>
      'Dina nätter på den här telefonen finns kvar. Kontots egna inställningar används från och med nu.';

  @override
  String get authReplaceGuestConfirm => 'Använd befintligt konto';

  @override
  String get authVerifyEmailTitle => 'Kolla din e-post';

  @override
  String get authVerifyEmailBody =>
      'Tryck på länken vi skickade för att skapa klart ditt konto. Vi fortsätter så snart det är bekräftat.';

  @override
  String get authSentTo => 'Skickat till';

  @override
  String get authWaitingForVerification => 'Väntar på bekräftelse…';

  @override
  String get authResendEmail => 'Skicka mejlet igen';

  @override
  String authResendIn(String seconds) {
    return 'Skicka igen om $seconds s';
  }

  @override
  String get authEmailSent => 'Mejlet har skickats';

  @override
  String get authUseAnotherAccount => 'Använd en annan e-postadress';

  @override
  String get authChangeEmailTitle => 'Byt e-postadress';

  @override
  String get authChangeEmailBody =>
      'Vi skickar en ny länk. Dina data stannar på det här kontot.';

  @override
  String get authNewEmail => 'Ny e-postadress';

  @override
  String get authSendLink => 'Skicka länk';

  @override
  String get authSignOutInstead => 'Logga ut i stället';

  @override
  String get authVerificationFailed => 'Något gick fel. Försök igen.';

  @override
  String get authTooManyEmails =>
      'Vänta en minut innan du skickar ett nytt mejl.';

  @override
  String get authErrorWrongCredentials => 'Fel e-post eller lösenord';

  @override
  String get authErrorEmailInUse => 'E-postadressen är redan registrerad';

  @override
  String get authErrorWeakPassword => 'Lösenordet är för svagt';

  @override
  String get authErrorInvalidEmail => 'E-postadressen är ogiltig';

  @override
  String get authErrorRecentLogin => 'Logga in igen för att fortsätta';

  @override
  String get authErrorSignIn => 'Kunde inte logga in. Försök igen';

  @override
  String get authErrorGeneric => 'Något gick fel. Försök igen';

  @override
  String get authSignInWithApple => 'Logga in med Apple';

  @override
  String get authEmailHint => 'du@exempel.se';

  @override
  String get authPasswordHint => 'Minst 6 tecken';

  @override
  String get authOrWithEmail => 'eller med e-post';

  @override
  String get backupNotYet => 'Inte säkerhetskopierat än';

  @override
  String get backupJustNow => 'Säkerhetskopierat · nyss';

  @override
  String backupMinutesAgo(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Säkerhetskopierat · för $minutes min sedan',
      one: 'Säkerhetskopierat · för 1 min sedan',
    );
    return '$_temp0';
  }

  @override
  String backupHoursAgo(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Säkerhetskopierat · för $hours tim sedan',
      one: 'Säkerhetskopierat · för 1 tim sedan',
    );
    return '$_temp0';
  }

  @override
  String get backupYesterday => 'Säkerhetskopierat · i går';

  @override
  String backupDaysAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Säkerhetskopierat · för $days dagar sedan',
      one: 'Säkerhetskopierat · för 1 dag sedan',
    );
    return '$_temp0';
  }

  @override
  String get backupExport => 'Exportera mina nätter';

  @override
  String get backupExportInfo => 'Varje natts sammanfattning, som CSV och JSON';

  @override
  String get backupDeleteAll => 'Radera alla nätter';

  @override
  String get backupDeleteAllTitle => 'Radera alla nätter?';

  @override
  String get backupDeleteAllMessage =>
      'Varje natt, klipp och logg försvinner, på den här telefonen och på vår server. Ditt konto och dina inställningar finns kvar.';

  @override
  String get backupDeleteAllFailed =>
      'Kunde inte radera alla nätter. Försök igen.';

  @override
  String get backupExportFailed =>
      'Kunde inte exportera dina nätter. Försök igen.';

  @override
  String get backupDeletedAll => 'Alla nätter raderade';

  @override
  String get captureNotificationChannel => 'Natt';

  @override
  String get captureNotificationTitle => 'Följer din natt';

  @override
  String get captureMicrophoneOff => 'Mikrofonen är av.';

  @override
  String get captureMicrophoneOffMessage => 'Utan den kan natten inte mätas.';

  @override
  String get captureAllowMicrophone => 'Tillåt mikrofon';

  @override
  String get commonCancel => 'Avbryt';

  @override
  String get commonRetry => 'Försök igen';

  @override
  String get coreStageAwake => 'Vaken';

  @override
  String get coreStageRem => 'REM';

  @override
  String get coreStageLight => 'Lätt';

  @override
  String get coreStageDeep => 'Djup';

  @override
  String coreStageDuration(String stage, String duration) {
    return '$stage $duration';
  }

  @override
  String coreStagesLabel(String summary) {
    return 'Sömnstadier: $summary';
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
  String get coreSoundSnoring => 'Snarkning';

  @override
  String get coreSoundCough => 'Hosta';

  @override
  String get coreSoundTalking => 'Prat';

  @override
  String get coreSoundNoise => 'Oljud';

  @override
  String coreSoundHeard(String sound) {
    return '$sound, hört';
  }

  @override
  String get coreBed => 'Läggdags';

  @override
  String get coreWake => 'Väckning';

  @override
  String coreNightTime(String name, String time) {
    return '$name $time';
  }

  @override
  String coreNightTimeNote(String name, String time, String note) {
    return '$name $time, $note';
  }

  @override
  String get coreHoldLabel => 'Håll in för att avsluta natten';

  @override
  String get coreHoldHint => 'Håll in för att avsluta';

  @override
  String get coreHoldDone => 'God morgon';

  @override
  String get coreHoldKeep => 'Fortsätt hålla…';

  @override
  String get coreClipDelete => 'Radera';

  @override
  String coreClipPlayed(String position, String length) {
    return 'Spelat $position av $length';
  }

  @override
  String get coreClipPrevious => 'Föregående klipp';

  @override
  String get coreClipNext => 'Nästa klipp';

  @override
  String get corePause => 'Pausa';

  @override
  String get corePlay => 'Spela';

  @override
  String get coreClose => 'Stäng';

  @override
  String get coreBack => 'Tillbaka';

  @override
  String get coreSettings => 'Inställningar';

  @override
  String get coreTurnOn => 'Slå på';

  @override
  String get corePlacementLabel =>
      'Telefonen på madrassen vid kudden, med skärmen nedåt';

  @override
  String get coreTabTonight => 'I natt';

  @override
  String get coreTabJournal => 'Dagbok';

  @override
  String get coreTabInsights => 'Insikter';

  @override
  String get coreTabSounds => 'Ljud';

  @override
  String get coreScoreNone => 'Ingen poäng.';

  @override
  String coreScoreNoneReason(String reason) {
    return 'Ingen poäng. $reason';
  }

  @override
  String coreScore(int score) {
    return 'Poäng $score';
  }

  @override
  String coreScoreWord(int score, String word) {
    return 'Poäng $score, $word';
  }

  @override
  String get coreSounds => 'Ljud';

  @override
  String get coreSoundsNone => 'Ljud: inga';

  @override
  String coreSoundsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ljud: $count under natten',
      one: 'Ljud: 1 under natten',
    );
    return '$_temp0';
  }

  @override
  String get corePlayMusic => 'Spela musik';

  @override
  String get coreMuteMusic => 'Tysta musiken';

  @override
  String coreProgressSteps(int done, int steps) {
    return '$done av $steps';
  }

  @override
  String get coreMetricNoValue => 'inget värde';

  @override
  String get coreMetricBetter => 'bättre';

  @override
  String get coreMetricWorse => 'sämre';

  @override
  String get coreHours => 'Timmar';

  @override
  String get coreMinutes => 'Minuter';

  @override
  String get coreHoursUnit => 'h';

  @override
  String get coreMinutesUnit => 'min';

  @override
  String get coreAmPm => 'FM eller EM';

  @override
  String get coreMoodAwful => 'Hemskt';

  @override
  String get coreMoodPoor => 'Dåligt';

  @override
  String get coreMoodOkay => 'Okej';

  @override
  String get coreMoodGood => 'Bra';

  @override
  String get coreMoodGreat => 'Toppen';

  @override
  String get coreMoodLabel => 'Hur mår du';

  @override
  String coreTimeRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get coreDeleteNightTitle => 'Radera den här natten?';

  @override
  String coreDeleteNightMessage(String day, String times) {
    return '$day, $times. Den går inte att få tillbaka.';
  }

  @override
  String get coreDeleteNight => 'Radera natt';

  @override
  String get coreKeepIt => 'Behåll den';

  @override
  String coreSunsetAt(String time) {
    return 'solnedgång $time';
  }

  @override
  String coreSunriseAt(String time) {
    return 'soluppgång $time';
  }

  @override
  String coreBpm(int bpm) {
    return '$bpm slag/min';
  }

  @override
  String get coreSunset => 'Solnedgång';

  @override
  String get coreSunrise => 'Soluppgång';

  @override
  String coreSunsetTime(String time) {
    return 'Solnedgång $time';
  }

  @override
  String coreSunriseTime(String time) {
    return 'Soluppgång $time';
  }

  @override
  String get corePuffIdle => 'Puff, avslappnad';

  @override
  String get corePuffSleepy => 'Puff, sömnig';

  @override
  String get corePuffAsleep => 'Puff, sover';

  @override
  String get corePuffWaking => 'Puff, vaknar';

  @override
  String get corePuffHappy => 'Puff, glad';

  @override
  String get corePuffConcerned => 'Puff, bekymrad';

  @override
  String get corePuffCelebrating => 'Puff, firar';

  @override
  String get coreSleepWaveWaves =>
      'Sömnen kommer i vågor, ungefär var 90:e minut.';

  @override
  String get coreSleepWaveLightDeep => 'Lätt, sedan djup, sedan lätt igen.';

  @override
  String get coreSleepWaveHeavy =>
      'Det är att vakna ur djupsömn som känns tungt.';

  @override
  String coreSleepWaveWakeUpBy(String time) {
    return 'Du vaknar senast $time. Natten flyter vidare.';
  }

  @override
  String coreSleepWaveValley(String time) {
    return 'Ett vanligt alarm $time skulle landa i en djup dal.';
  }

  @override
  String coreSleepWaveWaits(String time) {
    return 'Från $time väntar det på ditt lättaste ögonblick.';
  }

  @override
  String get coreSleepWaveEarly =>
      'Lite tidigt, i lätt sömn: en bättre morgon, inte förlorad sömn.';

  @override
  String get coreSleepWaveWhatIf => 'TÄNK OM';

  @override
  String coreSleepWavePlain(String time) {
    return 'Vanligt alarm $time: groggy';
  }

  @override
  String get coreSleepWavePlainAlarm => 'ett vanligt alarm';

  @override
  String coreSleepWaveWakeBy(String time) {
    return 'Vakna senast $time';
  }

  @override
  String get coreSleepWaveLight => 'lätt';

  @override
  String get coreSleepWaveDeep => 'djup';

  @override
  String get coreSleepWaveCycle => 'ca 90 min';

  @override
  String get coreTourPhoneRests =>
      'Din telefon ligger på madrassen, vid din kudde.';

  @override
  String get coreTourFeelsBreathing =>
      'Den känner din jämna andning och små rörelser.';

  @override
  String get coreTourBecomeStages =>
      'De blir dina sömnstadier: lätt, djup, vaken.';

  @override
  String get coreTourMicrophone => 'Mikrofonen hör också natten.';

  @override
  String get coreTourSoundsKinds => 'Snarkning, en hosta, några ord i sömnen.';

  @override
  String get coreTourEachLands => 'Allt hamnar i din natt, vid sin tid.';

  @override
  String get coreTourBreathing => 'Andning, rörelse';

  @override
  String get coreTourStages => 'Stadier';

  @override
  String get coreTapToSkip => 'Tryck för att hoppa över';

  @override
  String get coreTourNightTitle => 'Fredagsnatt';

  @override
  String get coreTourScoreWord => 'Bra';

  @override
  String get coreTourSource => 'Telefon · stadier uppskattade';

  @override
  String get coreTourHowWeMeasure => 'Så mäter vi';

  @override
  String coreTourInBed(String duration) {
    return '$duration i sängen';
  }

  @override
  String coreClips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count klipp',
      one: '1 klipp',
    );
    return '$_temp0';
  }

  @override
  String get coreTourTimeAsleep => 'Sömntid';

  @override
  String get coreTourFellAsleepIn => 'Somnade på';

  @override
  String get coreTourEfficiency => 'Effektivitet';

  @override
  String get coreTourWokeUp => 'Vaknade';

  @override
  String coreTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gånger',
      one: '1 gång',
    );
    return '$_temp0';
  }

  @override
  String get coreSkip => 'Hoppa över';

  @override
  String get coreAllSounds => 'Alla ljud';

  @override
  String get coreOrbCloseLevel => 'Stäng volymreglaget';

  @override
  String get coreOrbSetLevel => 'Ställ in volymen';

  @override
  String coreOrbDownloading(String name) {
    return '$name, laddas ned';
  }

  @override
  String coreOrbInMix(String name) {
    return '$name, i din mix';
  }

  @override
  String coreOrbNotInMix(String name) {
    return '$name, inte i din mix';
  }

  @override
  String coreOrbVolume(String name) {
    return 'Volym för $name';
  }

  @override
  String get coreHowOften => 'Hur ofta';

  @override
  String coreHowOftenOf(int n, int count) {
    return 'Hur ofta, $n av $count';
  }

  @override
  String get feedbackTitle => 'Hjälp och feedback';

  @override
  String get feedbackMessage => 'Meddelande';

  @override
  String get feedbackMessageHint =>
      'Berätta vad som hände eller vad du önskar dig…';

  @override
  String get feedbackEmail => 'E-post för vårt svar';

  @override
  String get feedbackNote =>
      'Vi lägger till din appversion, enhet och ditt konto-ID så att vi kan hjälpa dig snabbare.';

  @override
  String get feedbackSend => 'Skicka';

  @override
  String get feedbackSent => 'Tack! Ditt meddelande är på väg.';

  @override
  String get feedbackFailed =>
      'Kunde inte skicka ditt meddelande. Försök igen.';

  @override
  String get feedbackOffline => 'Ingen internetanslutning';

  @override
  String get feedbackEmptyMessage => 'Skriv ett meddelande först';

  @override
  String get feedbackBadEmail =>
      'Ange en giltig e-postadress eller lämna fältet tomt';

  @override
  String get feedbackEmailHint => 'du@exempel.se';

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
  String get gateUpdateRequiredTitle => 'Dags att uppdatera';

  @override
  String get gateUpdateRequiredMessage =>
      'Den här versionen av GoodNight stöds inte längre. Uppdatera för att fortsätta följa dina nätter.';

  @override
  String get gateUpdate => 'Uppdatera';

  @override
  String get gateMaintenanceTitle => 'Underhåll pågår';

  @override
  String get gateMaintenanceMessage =>
      'Vi gör några förbättringar. Försök igen om en liten stund.';

  @override
  String get gateTryAgain => 'Försök igen';

  @override
  String get gateChecking => 'Kontrollerar';

  @override
  String get gateUpdateAvailableTitle => 'En ny version finns';

  @override
  String get gateUpdateAvailableMessage =>
      'Uppdatera GoodNight för de senaste rättningarna och förbättringarna.';

  @override
  String get gateLater => 'Senare';

  @override
  String get hapticsNotSaved => 'Kunde inte spara Haptik.';

  @override
  String get hapticsTitle => 'Haptik';

  @override
  String get hapticsSubtitle => 'Små vibrationer i viktiga ögonblick';

  @override
  String healthNotReached(String source) {
    return 'Kunde inte nå $source.';
  }

  @override
  String get healthRowSubtitle => 'Nätter från din klocka';

  @override
  String get healthNotInstalled => 'Inte installerad';

  @override
  String get healthOff => 'Av';

  @override
  String get healthNoData => 'Inga data än';

  @override
  String get healthReading => 'Läser';

  @override
  String get healthOpenHealthApp => 'Öppna appen Hälsa';

  @override
  String get healthOpenHealthConnect => 'Öppna Health Connect';

  @override
  String get healthReadsSleep => 'Sömn och sömnstadier';

  @override
  String get healthReadsHeart => 'Puls och HRV';

  @override
  String get healthReadsBreathing => 'Andningsfrekvens och syremättnad';

  @override
  String get healthReadsTemperature => 'Handledstemperatur';

  @override
  String get healthReadsActivity => 'Steg och träningspass';

  @override
  String get healthOnlyReadsHealth =>
      'GoodNight läser bara. Den skriver aldrig till Hälsa.';

  @override
  String get healthOnlyReadsHealthConnect =>
      'GoodNight läser bara. Den skriver aldrig till Health Connect.';

  @override
  String get healthConnectNotInstalled =>
      'Health Connect finns inte på den här telefonen än.';

  @override
  String get healthGetHealthConnect => 'Hämta Health Connect';

  @override
  String get healthNothingFromHealth => 'Inget har kommit från Hälsa än.';

  @override
  String get healthNothingFromHealthConnect =>
      'Inget har kommit från Health Connect än.';

  @override
  String get healthNoDataIos =>
      'iOS berättar inte för appar vad du har tillåtit. Om du tillät sömn visas din klockas nästa natt här på morgonen. Om inget kommer, slå på GoodNight i appen Hälsa.';

  @override
  String get healthNoDataAndroid =>
      'Om din klockas app skriver sömn till Health Connect visas dess nästa natt här på morgonen.';

  @override
  String get healthOffMessage =>
      'Nätter från din klocka kommer in varje morgon med sina stadier, och med dem:';

  @override
  String healthConnect(String source) {
    return 'Anslut $source';
  }

  @override
  String get healthIosAsksNext => 'iOS frågar sedan.';

  @override
  String get healthHealthConnectAsksNext => 'Health Connect frågar sedan.';

  @override
  String healthLastNight(String source) {
    return 'Senaste natten från $source.';
  }

  @override
  String healthLastNightReadAt(String source, String time) {
    return 'Senaste natten från $source, läst $time.';
  }

  @override
  String get insightsTitle => 'Insikter';

  @override
  String get insightsFailedTitle => 'Kunde inte öppna dina nätter';

  @override
  String get insightsFailedMessage => 'Något gick fel på den här telefonen.';

  @override
  String get insightsTryAgain => 'Försök igen';

  @override
  String get insightsWeek => 'Vecka';

  @override
  String get insightsMonth => 'Månad';

  @override
  String get insightsPreviousWeek => 'Föregående vecka';

  @override
  String get insightsPreviousMonth => 'Föregående månad';

  @override
  String get insightsNextWeek => 'Nästa vecka';

  @override
  String get insightsNextMonth => 'Nästa månad';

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
      other: '$count nätter',
      one: '1 natt',
    );
    return '$_temp0';
  }

  @override
  String insightsPeriodNightsAgainst(int count, String period) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nätter',
      one: '1 natt',
    );
    return '$_temp0 · jämfört med $period';
  }

  @override
  String insightsNightsToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tre nätter kvar',
      two: 'Två nätter kvar',
      one: 'En natt kvar',
    );
    return '$_temp0';
  }

  @override
  String insightsFewNightsWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bara $count nätter den här veckan',
      one: 'Bara 1 natt den här veckan',
      zero: 'Inga nätter den här veckan',
    );
    return '$_temp0';
  }

  @override
  String insightsFewNightsMonth(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bara $count nätter den här månaden',
      one: 'Bara 1 natt den här månaden',
      zero: 'Inga nätter den här månaden',
    );
    return '$_temp0';
  }

  @override
  String get insightsFirstWeekMessage =>
      'Din första vecka visas här efter tre nätter.';

  @override
  String get insightsFirstMonthMessage =>
      'Din första månad visas här efter tre nätter.';

  @override
  String get insightsWeekNeedsNights =>
      'En vecka behöver tre nätter innan den visas.';

  @override
  String get insightsMonthNeedsNights =>
      'En månad behöver tre nätter innan den visas.';

  @override
  String get insightsScore => 'Poäng';

  @override
  String get insightsAverage => 'genomsnitt';

  @override
  String get insightsTimeAsleep => 'Sömntid';

  @override
  String get insightsScoreSemantic => 'Poäng per natt';

  @override
  String insightsScoreSemanticAverage(int average) {
    return 'Poäng per natt, genomsnitt $average';
  }

  @override
  String get insightsTimeAsleepSemantic =>
      'Sömntid per natt jämfört med ditt mål';

  @override
  String get insightsScoreSameWeek => 'Samma som veckan innan';

  @override
  String get insightsScoreSameMonth => 'Samma som månaden innan';

  @override
  String insightsScoreChangeWeek(String change) {
    return '$change jämfört med veckan innan';
  }

  @override
  String insightsScoreChangeMonth(String change) {
    return '$change jämfört med månaden innan';
  }

  @override
  String get insightsGoalExact => 'exakt ditt mål';

  @override
  String insightsGoalUnder(String distance, String goal) {
    return '$distance under ditt mål på $goal';
  }

  @override
  String insightsGoalOver(String distance, String goal) {
    return '$distance över ditt mål på $goal';
  }

  @override
  String insightsGoalReached(int reached, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nätter',
      one: '1 natt',
    );
    return '$reached av $_temp0 nådde ditt mål.';
  }

  @override
  String get insightsBedAndWake => 'Läggdags och uppvaknande';

  @override
  String insightsTargets(String bed, String wake) {
    return 'mål $bed – $wake';
  }

  @override
  String insightsClockRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get insightsOnAverage => 'i genomsnitt';

  @override
  String insightsBedWakeSemantic(String bed, String wake) {
    return 'Läggdags och uppvaknande per natt, i genomsnitt $bed till $wake';
  }

  @override
  String get insightsSunTitle => 'Läggdags, uppvaknande och solen';

  @override
  String insightsDaylightLength(String length) {
    return 'Dagsljus $length';
  }

  @override
  String insightsSunSemantic(String sunset, String sunrise) {
    return 'Läggdags och uppvaknande per natt jämfört med dagsljuset, solnedgång $sunset, soluppgång $sunrise';
  }

  @override
  String get insightsAsleep => 'Sömn';

  @override
  String get insightsDaylight => 'Dagsljus';

  @override
  String get insightsWakeAroundSunrise => 'Du vaknar runt soluppgången.';

  @override
  String insightsWakeBeforeSunrise(String duration) {
    return 'Du vaknar ungefär $duration före soluppgången.';
  }

  @override
  String insightsWakeAfterSunrise(String duration) {
    return 'Du vaknar ungefär $duration efter soluppgången.';
  }

  @override
  String insightsDaysAsLong(String day) {
    return 'Dagarna är lika långa som den $day.';
  }

  @override
  String insightsDaysShorter(String duration, String day) {
    return 'Dagarna är $duration kortare än den $day.';
  }

  @override
  String insightsDaysLonger(String duration, String day) {
    return 'Dagarna är $duration längre än den $day.';
  }

  @override
  String insightsDayInYear(String day, int year) {
    return '$day $year';
  }

  @override
  String get insightsRegularity => 'Regelbundenhet';

  @override
  String get insightsBedSpread => 'Spridning läggdags';

  @override
  String get insightsWakeSpread => 'Spridning uppvaknande';

  @override
  String insightsSpreadValue(String duration) {
    return '± $duration';
  }

  @override
  String get insightsSpreadSame => 'Lika jämnt som förut';

  @override
  String insightsSpreadSteadier(String duration) {
    return '$duration jämnare';
  }

  @override
  String insightsSpreadLessSteady(String duration) {
    return '$duration ojämnare';
  }

  @override
  String get insightsSpreadNote =>
      'Hur långt en vanlig natt avviker från din genomsnittliga tid.';

  @override
  String get insightsStages => 'Stadier';

  @override
  String insightsStagesNote(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nätter',
      one: '1 natt',
    );
    return '$_temp0 · genomsnittlig natt';
  }

  @override
  String get insightsSleepDebt => 'Sömnskuld';

  @override
  String get insightsDebtLastDays => 'senaste 14 dagarna';

  @override
  String get insightsDebtOverLastDays => 'under de senaste 14 dagarna';

  @override
  String get insightsDebtOverTheseDays => 'under dessa 14 dagar';

  @override
  String insightsDebtSemanticLastDays(String debt) {
    return 'Sömnskuld under de senaste 14 dagarna: $debt';
  }

  @override
  String insightsDebtSemanticPeriod(String period, String debt) {
    return 'Sömnskuld under $period: $debt';
  }

  @override
  String insightsDebtNote(String goal) {
    return 'Varje natt under $goal ökar den; varje natt över betalar tillbaka lite.';
  }

  @override
  String get insightsFactors => 'Faktorer';

  @override
  String get insightsLast90Days => 'senaste 90 dagarna';

  @override
  String get insightsFactorsWaiting =>
      'En faktor visas när den har 5 nätter med och 5 utan, under de senaste 90 dagarna.';

  @override
  String get insightsFactorsIntro =>
      'Dina nätter med varje faktor, jämfört med dina nätter utan. Ingen orsak, bara vad som hände.';

  @override
  String get insightsFactorBarsScore =>
      'Staplar: poäng de nätterna, jämfört med nätter utan. Tryck på en för att läsa den.';

  @override
  String get insightsFactorBarsTimeAsleep =>
      'Staplar: minuter sömn de nätterna, jämfört med nätter utan. Tryck på en för att läsa den.';

  @override
  String get insightsFactorActiveDay => 'Aktiv dag';

  @override
  String get insightsFactorWorkout => 'Träningspass';

  @override
  String get insightsFactorLateWorkout => 'Sent träningspass';

  @override
  String get insightsTagCaffeineLate => 'Sent koffein';

  @override
  String get insightsTagAlcohol => 'Alkohol';

  @override
  String get insightsTagLateMeal => 'Sen måltid';

  @override
  String get insightsTagExercise => 'Träning';

  @override
  String get insightsTagStress => 'Stress';

  @override
  String get insightsTagScreenInBed => 'Skärm i sängen';

  @override
  String get insightsTagNap => 'Tupplur';

  @override
  String get insightsTagUnwell => 'Krasslig';

  @override
  String get insightsTagInSentenceCaffeineLate => 'sent koffein';

  @override
  String get insightsTagInSentenceAlcohol => 'alkohol';

  @override
  String get insightsTagInSentenceLateMeal => 'sen måltid';

  @override
  String get insightsTagInSentenceExercise => 'träning';

  @override
  String get insightsTagInSentenceStress => 'stress';

  @override
  String get insightsTagInSentenceScreenInBed => 'skärm i sängen';

  @override
  String get insightsTagInSentenceNap => 'tupplur';

  @override
  String get insightsTagInSentenceUnwell => 'krasslighet';

  @override
  String get insightsNightsWithCaffeineLate => 'med sent koffein';

  @override
  String get insightsNightsWithAlcohol => 'med alkohol';

  @override
  String get insightsNightsWithLateMeal => 'med sen måltid';

  @override
  String get insightsNightsWithExercise => 'med träning';

  @override
  String get insightsNightsWithStress => 'med stress';

  @override
  String get insightsNightsWithScreenInBed => 'med skärm i sängen';

  @override
  String get insightsNightsAfterNap => 'efter en tupplur';

  @override
  String get insightsNightsWhenUnwell => 'när du mådde dåligt';

  @override
  String get insightsNightsAfterActiveDay => 'efter en aktiv dag';

  @override
  String get insightsNightsAfterWorkout => 'efter ett träningspass';

  @override
  String get insightsNightsAfterLateWorkout => 'efter ett sent träningspass';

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
      other: 'de $count nätterna',
      one: 'den enda natten',
    );
    String _temp1 = intl.Intl.selectLogic(score, {
      'lower': 'var din poäng $points lägre',
      'higher': 'var din poäng $points högre',
      'other': 'var din poäng densamma',
    });
    String _temp2 = intl.Intl.selectLogic(slept, {
      'less': 'du sov $duration mindre',
      'more': 'du sov $duration mer',
      'other': 'du sov lika länge',
    });
    return 'Under $_temp0 $nights $_temp1 och $_temp2.';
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
      other: 'de $count nätterna',
      one: 'den enda natten',
    );
    String _temp1 = intl.Intl.selectLogic(score, {
      'lower': 'var din poäng $points lägre',
      'higher': 'var din poäng $points högre',
      'other': 'var din poäng densamma',
    });
    String _temp2 = intl.Intl.selectLogic(slept, {
      'less': 'du sov $duration mindre',
      'more': 'du sov $duration mer',
      'other': 'du sov lika länge',
    });
    return 'Från $source. Under $_temp0 $nights $_temp1 och $_temp2.';
  }

  @override
  String insightsFactorProgressWith(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total nätter',
      one: '1 natt',
    );
    return '$count av $_temp0 med';
  }

  @override
  String insightsFactorProgressWithout(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total nätter',
      one: '1 natt',
    );
    return '$count av $_temp0 utan';
  }

  @override
  String insightsGatheringOne(String first) {
    return '$first samlar fortfarande nätter.';
  }

  @override
  String insightsGatheringTwo(String first, String second) {
    return '$first och $second samlar fortfarande nätter.';
  }

  @override
  String insightsGatheringMore(String first, String second, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count taggar till',
      one: '1 tagg till',
    );
    return '$first, $second och $_temp0 samlar fortfarande nätter.';
  }

  @override
  String get journalTitle => 'Dagbok';

  @override
  String get journalAddNight => 'Lägg till natt';

  @override
  String get journalDeleteFailed => 'Kunde inte radera natten. Försök igen.';

  @override
  String get journalLoadFailedTitle => 'Kunde inte öppna dina nätter';

  @override
  String get journalLoadFailedMessage => 'Något gick fel på den här telefonen.';

  @override
  String get journalTryAgain => 'Försök igen';

  @override
  String get journalEmptyTitle => 'Inga nätter än';

  @override
  String get journalEmptyMessage => 'Dina nätter samlas här, en varje morgon.';

  @override
  String journalMonthAverages(int score, String duration) {
    return 'Snitt $score · $duration';
  }

  @override
  String get journalDelete => 'Radera';

  @override
  String get journalManual => 'Manuell';

  @override
  String get journalEditNight => 'Redigera natt';

  @override
  String get journalAddNightMessage =>
      'Läggdags och uppvaknande ger en delvis poäng.';

  @override
  String get journalEditNightMessage => 'Tillagd av dig · delvis poäng';

  @override
  String get journalSave => 'Spara';

  @override
  String get journalDeleteNight => 'Radera natt';

  @override
  String get journalWakeNotAfterBed => 'Uppvaknandet måste vara efter läggdags';

  @override
  String journalTooLong(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'En natt kan vara högst $hours timmar',
      one: 'En natt kan vara högst 1 timme',
    );
    return '$_temp0';
  }

  @override
  String get journalInFuture => 'Den här natten har inte tagit slut än';

  @override
  String get journalWokeUpOn => 'Vaknade den';

  @override
  String journalDayTaken(String day) {
    return 'Du har redan en natt den $day';
  }

  @override
  String get journalOpenIt => 'Öppna den';

  @override
  String get journalBedTime => 'Läggdags';

  @override
  String get journalWakeTime => 'Uppvaknande';

  @override
  String journalInBed(String duration) {
    return '$duration i sängen';
  }

  @override
  String get journalSaveFailed => 'Kunde inte spara natten. Försök igen.';

  @override
  String get journalWokeUpOnMessage => 'Natten hör till dagen du vaknade.';

  @override
  String get journalDone => 'Klar';

  @override
  String get journalToday => 'I dag';

  @override
  String get journalYesterday => 'I går';

  @override
  String get languageTitle => 'Språk';

  @override
  String get languagePhone => 'Telefonens språk';

  @override
  String languagePhoneNow(String language) {
    return 'Telefonens språk ($language)';
  }

  @override
  String get languageSaveFailed => 'Kunde inte spara språket.';

  @override
  String get nightTagCaffeineLate => 'Sent koffein';

  @override
  String get nightTagAlcohol => 'Alkohol';

  @override
  String get nightTagLateMeal => 'Sen måltid';

  @override
  String get nightTagExercise => 'Träning';

  @override
  String get nightTagStress => 'Stress';

  @override
  String get nightTagScreenInBed => 'Skärm i sängen';

  @override
  String get nightTagNap => 'Tupplur';

  @override
  String get nightTagUnwell => 'Krasslig';

  @override
  String get nightTargetsReadFailed => 'Kunde inte läsa dina sömnmål.';

  @override
  String get nightTargetsSaveFailed => 'Kunde inte spara dina sömnmål.';

  @override
  String get nightSettingsSection => 'Sömn';

  @override
  String get nightSleepGoal => 'Sömnmål';

  @override
  String get nightWakeUpBy => 'Vakna senast';

  @override
  String nightWakeOutOfRange(String earliest, String latest) {
    return 'Uppvaknandet måste vara mellan $earliest och $latest.';
  }

  @override
  String nightGoalTooLong(String longest) {
    return 'Sömnmålet kan vara högst $longest.';
  }

  @override
  String get nightBed => 'Läggdags';

  @override
  String get nightBedSubtitle => 'Från ditt mål och smarta fönster';

  @override
  String get nightSave => 'Spara';

  @override
  String nightActivityWakeUpBy(String time) {
    return 'Vakna senast $time';
  }

  @override
  String nightActivitySmartFrom(String time) {
    return 'Smart från $time';
  }

  @override
  String get nightActivitySnoozed => 'Snoozat';

  @override
  String nightActivityRingsAgainAt(String time) {
    return 'Ringer igen kl. $time';
  }

  @override
  String get nightActivityGoodMorning => 'God morgon';

  @override
  String nightActivityWakeUpByRangAt(String wake, String rang) {
    return 'Vakna senast $wake · ringde kl. $rang';
  }

  @override
  String get nightActivityTapToEnd => 'Tryck för att avsluta natten';

  @override
  String nightActivitySnooze(String duration) {
    return 'Snooza $duration';
  }

  @override
  String get nightActivityStop => 'Stopp';

  @override
  String get onboardingContinue => 'Fortsätt';

  @override
  String get onboardingNotNow => 'Inte nu';

  @override
  String get onboardingTryAgain => 'Försök igen';

  @override
  String get onboardingSave => 'Spara';

  @override
  String get onboardingBack => 'Tillbaka';

  @override
  String get onboardingHaveAccount => 'Jag har redan ett konto';

  @override
  String onboardingSystemAsksNext(String system) {
    return '$system frågar sedan.';
  }

  @override
  String get onboardingStoreAppleHealth => 'Apple Health';

  @override
  String get onboardingStoreHealthApp => 'Hälsa';

  @override
  String get onboardingStoreHealthConnect => 'Health Connect';

  @override
  String get onboardingFinishSignInFailed =>
      'Kunde inte slutföra inloggningen.';

  @override
  String get onboardingWelcomeTitle => 'Sömn, varsamt mätt';

  @override
  String get onboardingWelcomeBody =>
      'Puff lär sig dina nätter tillsammans med dig. Några frågor, så börjar du i natt.';

  @override
  String get onboardingWelcomeStart => 'Kom igång';

  @override
  String get onboardingReasonsTitle => 'Vad för dig hit?';

  @override
  String get onboardingReasonsSubtitle =>
      'Välj allt som passar. Din plan formas efter det.';

  @override
  String get onboardingReasonFallingAsleep => 'Att somna';

  @override
  String get onboardingReasonSleepingThrough => 'Sova hela natten';

  @override
  String get onboardingReasonWakingRested => 'Vakna utvilad';

  @override
  String get onboardingReasonUnderstandingSleep => 'Förstå min sömn';

  @override
  String get onboardingReasonSnoring => 'Snarkning';

  @override
  String get onboardingFactorsTitle => 'Vad påverkar din sömn?';

  @override
  String get onboardingFactorsSubtitle =>
      'Välj det som stämmer. Dina tips och vad Puff lyssnar efter börjar här.';

  @override
  String get onboardingFactorStress => 'Stress';

  @override
  String get onboardingFactorSnoring => 'Snarkning';

  @override
  String get onboardingFactorLateScreens => 'Skärm sent';

  @override
  String get onboardingFactorIrregularSchedule => 'Oregelbundna tider';

  @override
  String get onboardingFactorRacingThoughts => 'Snurrande tankar';

  @override
  String get onboardingFactorTemperature => 'Temperatur';

  @override
  String get onboardingFactorPartner => 'Partner';

  @override
  String get onboardingFactorChildren => 'Barn';

  @override
  String get onboardingFactorPet => 'Husdjur';

  @override
  String get onboardingFactorNoise => 'Buller';

  @override
  String get onboardingFactorBathroomBreaks => 'Toalettbesök';

  @override
  String get onboardingFactorCaffeine => 'Koffein';

  @override
  String get onboardingFactorAlcohol => 'Alkohol';

  @override
  String get onboardingSexTitle => 'Vilket kön har du?';

  @override
  String get onboardingSexSubtitle =>
      'Sömnen förändras på olika sätt genom livet. Det här finjusterar bara dina insikter.';

  @override
  String get onboardingSexFemale => 'Kvinna';

  @override
  String get onboardingSexMale => 'Man';

  @override
  String get onboardingSexNotSaid => 'Vill inte ange';

  @override
  String get onboardingAgeTitle => 'Hur gammal är du?';

  @override
  String get onboardingAgeSubtitle =>
      'Hur mycket sömn du behöver ändras med åldern.';

  @override
  String onboardingAgeUnit(int age) {
    String _temp0 = intl.Intl.pluralLogic(
      age,
      locale: localeName,
      other: 'år',
      one: 'år',
    );
    return '$_temp0';
  }

  @override
  String get onboardingAgeNotSaid => 'Vill inte ange';

  @override
  String get onboardingConsentTitle => 'Dina sömndata';

  @override
  String get onboardingConsentProcessTitle => 'Vad vi behandlar';

  @override
  String onboardingConsentProcessBody(String store) {
    return 'Hur du rör dig och hur ditt rum låter på natten, dina svar och, om du tillåter det, $store.';
  }

  @override
  String get onboardingConsentWhereTitle => 'Vart det tar vägen';

  @override
  String get onboardingConsentWhereBody =>
      'Varje natt säkerhetskopieras till ditt konto och hjälper till att träna GoodNights sömnmodell. Träningen får också korta inspelningar av nattens ljud, även om du stänger av ”Spara klipp”, och tekniska anteckningar, till exempel när appen var öppen eller spelade upp ett ljud, avbrott som samtal och telefonens volym.';

  @override
  String get onboardingConsentAnalyticsTitle =>
      'Användnings- och kraschrapporter är på';

  @override
  String onboardingConsentAnalyticsBody(String store) {
    return 'Kopplade till ett slumpmässigt ID, inte ditt namn. Godkänner du kommer även resultaten från nätterna telefonen mäter och varje natts källa med, aldrig värden från $store eller inspelningar. Stäng av dem i Inställningar.';
  }

  @override
  String get onboardingConsentAgree => 'Godkänn och fortsätt';

  @override
  String get onboardingConsentPolicy => 'Läs integritetspolicyn';

  @override
  String get onboardingConsentReadOn => 'Läs vidare';

  @override
  String get onboardingConsentNotReady =>
      'Inte redo? Dina svar stannar på den här telefonen tills du godkänner.';

  @override
  String get onboardingConsentFailed =>
      'Kunde inte spara ditt samtycke. Försök igen.';

  @override
  String get onboardingHealthPastTitle => 'Dina tidigare nätter';

  @override
  String onboardingHealthPastBody(String store) {
    return 'GoodNight läser nätterna som $store redan har, så att din plan utgår från dem.';
  }

  @override
  String get onboardingHealthStagesTitle => 'Stadier från din klocka';

  @override
  String get onboardingHealthStagesBodyApple =>
      'Ha på dig en Apple Watch i sängen så kommer dess stadier och puls med.';

  @override
  String get onboardingHealthStagesBodyAndroid =>
      'Ha på dig en klocka eller ett band i sängen så kommer dess stadier och puls med.';

  @override
  String get onboardingHealthReadOnlyTitle => 'Bara läsning';

  @override
  String get onboardingHealthReadOnlyBody =>
      'Ingen klocka? GoodNight fungerar utan.';

  @override
  String onboardingHealthAllow(String store) {
    return 'Tillåt $store';
  }

  @override
  String get onboardingSleepSoFarTitle => 'Din sömn hittills';

  @override
  String onboardingSleepSoFarSubtitle(String store) {
    return 'Från $store. Tryck på en tid för att ändra den.';
  }

  @override
  String get onboardingSleepSoFarConfirm => 'Ser rätt ut';

  @override
  String get onboardingUsualSleepTitle => 'När brukar du sova?';

  @override
  String get onboardingUsualSleepSubtitle => 'Du kan ändra det när som helst.';

  @override
  String onboardingNoHistory(String store) {
    return 'Ingen sömnhistorik från $store än, så börja från dina vanliga tider.';
  }

  @override
  String get onboardingBedTime => 'Läggdags';

  @override
  String get onboardingWakeTime => 'Uppvaknande';

  @override
  String onboardingGoalLine(String goal) {
    return '$goal sömn · ditt mål';
  }

  @override
  String get onboardingGoalNote => 'Du kan ändra det i Inställningar.';

  @override
  String onboardingHealthNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dina senaste $count nätter',
      one: 'Din senaste natt',
    );
    return '$_temp0';
  }

  @override
  String onboardingHealthSource(String store, String source) {
    return '$store · $source';
  }

  @override
  String get onboardingInBedOnAverage => 'i sängen i genomsnitt';

  @override
  String get onboardingUsualBedTime => 'Vanlig läggdags';

  @override
  String get onboardingUsualWakeTime => 'Vanligt uppvaknande';

  @override
  String onboardingChartNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Senaste $count nätterna',
      one: 'Senaste natten',
    );
    return '$_temp0';
  }

  @override
  String onboardingChartSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Läggdags och uppvaknande de senaste $count nätterna',
      one: 'Läggdags och uppvaknande senaste natten',
    );
    return '$_temp0';
  }

  @override
  String onboardingHealthSays(String time) {
    return 'Hälsodata säger $time. Välj det som känns rätt.';
  }

  @override
  String onboardingTimeSemantics(String label, String time) {
    return '$label, $time';
  }

  @override
  String get onboardingWatchTitle => 'Har du en klocka på dig i sängen?';

  @override
  String onboardingWatchSubtitle(String store) {
    return 'GoodNight läser den från $store.';
  }

  @override
  String get onboardingWatchPhoneOnly => 'Nej, bara min telefon';

  @override
  String get onboardingWatchApple => 'Apple Watch';

  @override
  String get onboardingWatchOther => 'En annan klocka eller ett band';

  @override
  String get onboardingWatchAny => 'En klocka eller ett band';

  @override
  String get onboardingWatchNote =>
      'Med en klocka kommer stadierna från den och ljuden från telefonen.';

  @override
  String get onboardingTourMorningTitle => 'Varje morgon, en snabb repris';

  @override
  String get onboardingTourMorningBody =>
      'Din natt spelas upp på några sekunder, sedan landar rapporten.';

  @override
  String get onboardingListeningFailed => 'Kunde inte lyssna på ditt rum.';

  @override
  String get onboardingListeningTitle => 'Nu lyssnar vi på ditt rum';

  @override
  String get onboardingListeningTryIt =>
      'Prova nu: säg något eller klappa. Se nivån stiga.';

  @override
  String get onboardingListeningAllow => 'Tillåt mikrofon';

  @override
  String get onboardingListeningRefusedTitle => 'Puff kan inte höra ditt rum';

  @override
  String get onboardingListeningRefusedBody =>
      'Utan mikrofonen kan telefonen inte höra dina nätter. Du kan tillåta den senare i Inställningar.';

  @override
  String get onboardingListeningPrompt => 'Hosta, prata eller gör ett ljud.';

  @override
  String get onboardingRoomLevelUnknown => 'Rummets nivå okänd';

  @override
  String onboardingRoomLevel(int level) {
    String _temp0 = intl.Intl.pluralLogic(
      level,
      locale: localeName,
      other: 'Rummets nivå $level decibel',
      one: 'Rummets nivå 1 decibel',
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
  String get onboardingOpenSettings => 'Öppna Inställningar';

  @override
  String onboardingRoomRests(int level) {
    return 'Ditt rum vilar på $level dB';
  }

  @override
  String get onboardingRoomRestsNote =>
      'På natten noterar Puff det som går över den.';

  @override
  String get onboardingAlarmSaveFailed => 'Kunde inte spara ditt alarm.';

  @override
  String get onboardingWakeUpBy => 'Vakna senast';

  @override
  String onboardingWakeUpBySemantics(String time) {
    return 'Vakna senast $time';
  }

  @override
  String get onboardingWindowOff => 'Av';

  @override
  String onboardingAlarmAtWake(String wake) {
    return 'Kl. $wake, även i djupsömn.';
  }

  @override
  String onboardingAlarmBetween(String from, String wake) {
    return 'Mellan $from och $wake, i ditt lättaste ögonblick.';
  }

  @override
  String onboardingBedStays(String bed, String goal) {
    return 'Läggdags stannar på $bed för dina $goal.';
  }

  @override
  String onboardingBedMoves(String bed, String goal) {
    return 'Läggdags flyttas till $bed, så att du ändå får $goal.';
  }

  @override
  String onboardingNeverAfter(String wake) {
    return 'Aldrig efter $wake.';
  }

  @override
  String get onboardingSetAlarm => 'Ställ alarm';

  @override
  String get onboardingWakeSheetMessage =>
      'Smart väckning kan ringa tidigare, aldrig senare.';

  @override
  String onboardingWakeOutOfRange(String earliest, String latest) {
    return 'Uppvaknandet måste vara mellan $earliest och $latest.';
  }

  @override
  String onboardingBedOutOfRange(String earliest, String latest) {
    return 'Läggdags måste vara mellan $earliest och $latest.';
  }

  @override
  String get onboardingFirstMixTitle => 'Det här är vad som har spelats.';

  @override
  String get onboardingFirstMixBody =>
      'Gör den till din: dra in eller ut ett ljud, tryck på det för att ställa in volymen. Du hör det direkt, och det sparas som din första mix.';

  @override
  String get onboardingNudgeOff => 'Påminnelse om läggdags av';

  @override
  String get onboardingNudgeTitle => 'En påminnelse före läggdags';

  @override
  String onboardingNudgeNoteTitle(String time) {
    return 'En lugn påminnelse kl. $time';
  }

  @override
  String onboardingNudgeLeadHalfHour(String bed) {
    return 'En halvtimme före din läggdags kl. $bed.';
  }

  @override
  String onboardingNudgeLeadHour(String bed) {
    return 'En timme före din läggdags kl. $bed.';
  }

  @override
  String onboardingNudgeLeadMinutes(int minutes, String bed) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minuter före din läggdags kl. $bed.',
      one: '1 minut före din läggdags kl. $bed.',
    );
    return '$_temp0';
  }

  @override
  String get onboardingNudgeOnlyTitle => 'Bara den här';

  @override
  String get onboardingNudgeOnlyBody =>
      'Inga nyheter och inga erbjudanden. Bara påminnelsen du ställer in.';

  @override
  String get onboardingNudgeChangeTitle => 'Du bestämmer';

  @override
  String get onboardingNudgeChangeBody =>
      'Flytta den eller stäng av den när som helst i Inställningar.';

  @override
  String get onboardingNudgeAllow => 'Tillåt notiser';

  @override
  String get onboardingNudgeDeclined =>
      'Ingen påminnelse just nu. Slå på den när som helst i Inställningar › Notiser.';

  @override
  String get onboardingNudgeOffTitle => 'Notiser är av';

  @override
  String onboardingNudgeOffBody(String system, String time) {
    return 'Du stängde av dem vid alarmet. Slå på dem i inställningarna för $system så kommer påminnelsen kl. $time.';
  }

  @override
  String get onboardingNudgeTurnOn => 'Slå på';

  @override
  String get onboardingLocationRealTitle => 'Den riktiga himlen';

  @override
  String get onboardingLocationRealBody =>
      'Kvällens scen går ner med din solnedgång och vaknar med din soluppgång.';

  @override
  String get onboardingLocationMorningTitle => 'Morgonljus';

  @override
  String get onboardingLocationMorningBody =>
      'Varje morgon visar när solen är uppe, så att du kan få dagsljus tidigt.';

  @override
  String get onboardingLocationSeasonsTitle => 'Dina årstider';

  @override
  String get onboardingLocationSeasonsBody =>
      'Insikter visar längden på dina dagar bredvid din sömn.';

  @override
  String get onboardingLocationFromZone => 'Från din tidszon';

  @override
  String get onboardingLocationTitle => 'Din egen himmel';

  @override
  String get onboardingLocationAllow => 'Tillåt plats';

  @override
  String onboardingLocationPrivacy(String system) {
    return 'Bara ungefär var du är, och det stannar på den här telefonen. $system frågar sedan.';
  }

  @override
  String get onboardingLocationRefused =>
      'Det går också bra. Inställningar › Soltider kan använda din plats senare.';

  @override
  String onboardingLocationRefusedCity(String city) {
    return 'Det går också bra. Soluppgång och solnedgång kommer från din tidszon, $city. Inställningar › Soltider kan använda din plats senare.';
  }

  @override
  String onboardingLocationSkyLabel(String month, String dayLength) {
    return '$month · $dayLength';
  }

  @override
  String get onboardingBuildingTitle => 'Din plan byggs';

  @override
  String get onboardingBuildingBody => 'Utifrån dina svar, ett steg i taget.';

  @override
  String get onboardingSeeMyPlan => 'Se min plan';

  @override
  String onboardingPlanTargets(String wake, String goal) {
    return 'Vakna $wake, $goal sömn';
  }

  @override
  String onboardingPlanTargetsResult(String bed, String lightsOut) {
    return 'läggdags $bed, släck senast $lightsOut';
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
      other: '$count till',
      one: '1 till',
    );
    return '$first, $second, $third och $_temp0';
  }

  @override
  String onboardingPlanConcernsResult(int count, String countWord) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'din rapport håller koll på alla $countWord',
      two: 'din rapport håller koll på båda',
      one: 'din rapport håller koll på det',
    );
    return '$_temp0';
  }

  @override
  String onboardingPlanCountWord(String count) {
    String _temp0 = intl.Intl.selectLogic(count, {
      '3': 'tre',
      '4': 'fyra',
      '5': 'fem',
      '6': 'sex',
      '7': 'sju',
      '8': 'åtta',
      '9': 'nio',
      '10': 'tio',
      'other': '$count',
    });
    return '$_temp0';
  }

  @override
  String onboardingPlanRoomResult(int level) {
    return 'Puff noterar ljud över $level dB';
  }

  @override
  String onboardingPlanWatch(int count, String source) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$source, senaste $count nätterna',
      one: '$source, senaste natten',
    );
    return '$_temp0';
  }

  @override
  String onboardingPlanWatchAverage(String asleep) {
    return '$asleep i genomsnitt';
  }

  @override
  String onboardingPlanWatchAverageGain(String asleep, String gain) {
    return '$asleep i genomsnitt · $gain att vinna';
  }

  @override
  String onboardingPlanSunrise(String time) {
    return 'Soluppgång $time där du är';
  }

  @override
  String onboardingPlanSmartWindow(String from, String wake) {
    return 'smart fönster $from – $wake';
  }

  @override
  String onboardingPlanWakeAt(String wake) {
    return 'vakna $wake';
  }

  @override
  String get onboardingConcernFallingAsleep => 'insomning';

  @override
  String get onboardingConcernWakingAtNight => 'uppvaknanden på natten';

  @override
  String get onboardingConcernWakingTired => 'trötta morgnar';

  @override
  String get onboardingConcernSnoring => 'snarkning';

  @override
  String get onboardingConcernUnderstandingSleep => 'att förstå din sömn';

  @override
  String get onboardingConcernStress => 'stress';

  @override
  String get onboardingConcernLateScreens => 'skärm sent';

  @override
  String get onboardingConcernIrregularSchedule => 'oregelbundna tider';

  @override
  String get onboardingConcernRacingThoughts => 'snurrande tankar';

  @override
  String get onboardingConcernTemperature => 'rummets temperatur';

  @override
  String get onboardingConcernPartner => 'en partner';

  @override
  String get onboardingConcernChildren => 'barn';

  @override
  String get onboardingConcernPet => 'ett husdjur';

  @override
  String get onboardingConcernNoise => 'buller';

  @override
  String get onboardingConcernBathroomBreaks => 'toalettbesök';

  @override
  String get onboardingConcernCaffeine => 'sent koffein';

  @override
  String get onboardingConcernAlcohol => 'alkohol';

  @override
  String get onboardingSummaryChapter => 'KAPITEL 3 · DIN PLAN';

  @override
  String get onboardingSummaryTitle => 'Din plan';

  @override
  String onboardingSummaryReminder(String time) {
    return 'Påminnelse om läggdags kl. $time';
  }

  @override
  String get onboardingStagesApple => 'Stadier från din Apple Watch';

  @override
  String get onboardingStagesWatch => 'Stadier från din klocka';

  @override
  String get onboardingSoundsPhone => 'Ljud från telefonen';

  @override
  String get onboardingMovementPhone => 'Rörelse från telefonen på madrassen';

  @override
  String get onboardingJournalNights => 'Nätter du lägger till i dagboken';

  @override
  String get onboardingJournalMicOff =>
      'Mikrofonen är av, så telefonen mäter inte';

  @override
  String get onboardingEveryNight => 'Varje natt';

  @override
  String onboardingGoalPerNight(String goal) {
    return '$goal per natt';
  }

  @override
  String onboardingSmartFrom(String time) {
    return 'Smart från $time';
  }

  @override
  String get onboardingSignInFailed => 'Kunde inte logga in.';

  @override
  String get onboardingSignInTitle => 'Behåll dina nätter';

  @override
  String get onboardingSignInBody =>
      'Dina nätter och din prenumeration stannar på ditt konto, på den här telefonen och nästa.';

  @override
  String get onboardingSignInApple => 'Logga in med Apple';

  @override
  String get onboardingSignInGoogle => 'Fortsätt med Google';

  @override
  String get onboardingSignInEmail => 'Fortsätt med e-post';

  @override
  String get onboardingSoundsGathering => 'Hämtar nattens ljud';

  @override
  String get onboardingSoundsOfflineTitle => 'Ljuden behöver en anslutning';

  @override
  String get onboardingSoundsFailedTitle => 'Ljuden kunde inte laddas';

  @override
  String get onboardingSoundsOfflineBody =>
      'GoodNight hämtar sina nattljud en gång. Sedan spelas de offline.';

  @override
  String get onboardingSoundsFailedBody =>
      'GoodNight försöker igen av sig själv om en stund.';

  @override
  String onboardingTrialTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dina första $count nätter är gratis',
      one: 'Din första natt är gratis',
    );
    return '$_temp0';
  }

  @override
  String get onboardingTrialTonight => 'I natt';

  @override
  String onboardingTrialNight(int night) {
    return 'Natt $night';
  }

  @override
  String get onboardingTrialOpensTitle => 'I natt: allt öppnas';

  @override
  String get onboardingTrialOpensLine => 'Du betalar ingenting i dag.';

  @override
  String onboardingTrialReminderTitle(int night) {
    return 'Natt $night: vi påminner dig';
  }

  @override
  String get onboardingTrialReminderLine =>
      'Ett meddelande två dagar innan det tar slut.';

  @override
  String get onboardingTrialCheckDate => 'Kolla datumet i Inställningar.';

  @override
  String onboardingTrialPlanTitle(int night) {
    return 'Efter natt $night: din plan startar';
  }

  @override
  String get onboardingTrialPlanLine =>
      'Avsluta när som helst innan, så dras ingenting.';

  @override
  String onboardingTrialTryFor(String price) {
    return 'Prova för $price';
  }

  @override
  String onboardingTrialNightsLabel(int count, int reminder) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count gratis nätter från i natt, med en påminnelse natt $reminder.',
      one: '1 gratis natt från i natt, med en påminnelse natt $reminder.',
    );
    return '$_temp0';
  }

  @override
  String onboardingTrialNightsLabelNoReminder(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gratis nätter från i natt.',
      one: '1 gratis natt från i natt.',
    );
    return '$_temp0';
  }

  @override
  String get reminderChannelName => 'Påminnelse om läggdags';

  @override
  String get reminderChannelDescription =>
      'En påminnelse före din planerade läggdags.';

  @override
  String get reminderNotificationTitle => 'Dags att varva ner';

  @override
  String reminderNotificationBody(String time, String goal) {
    return 'Läggdags $time håller ditt mål på $goal.';
  }

  @override
  String get reminderUnreadable =>
      'Kunde inte läsa påminnelsen om läggdags. Visar standardvärdet.';

  @override
  String get reminderNotSaved => 'Kunde inte spara påminnelsen om läggdags.';

  @override
  String get reminderSection => 'Notiser';

  @override
  String get reminderTitle => 'Påminnelse om läggdags';

  @override
  String get reminderOff => 'Av';

  @override
  String get reminderNotificationsOff =>
      'Notiser är av: påminnelsen kan inte visas.';

  @override
  String reminderSheetMessage(String time) {
    return 'Före läggdags $time, utifrån din väckningstid och ditt sömnmål.';
  }

  @override
  String reminderAt(String time) {
    return 'Kl. $time';
  }

  @override
  String get reminderRemindMe => 'Påminn mig';

  @override
  String reminderLeadBefore(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min före',
      one: '1 min före',
    );
    return '$_temp0';
  }

  @override
  String get reminderRefusedTitle => 'Notiser är av';

  @override
  String reminderRefusedMessage(String system) {
    return 'Din påminnelse är på, men $system visar den inte förrän notiser är tillåtna.';
  }

  @override
  String get reminderTurnOn => 'Slå på';

  @override
  String get reminderNotNow => 'Inte nu';

  @override
  String get reviewTitle => 'Gillar du GoodNight?';

  @override
  String get reviewMessage => 'Ditt svar hjälper oss att bli bättre.';

  @override
  String get reviewYes => 'Ja!';

  @override
  String get reviewNo => 'Inte riktigt';

  @override
  String get reviewClose => 'Stäng';

  @override
  String get reviewThanksTitle => 'Tack för att du berättade';

  @override
  String get reviewThanksMessage =>
      'Berätta vad vi kan förbättra så tittar vi på det.';

  @override
  String get reviewWriteToUs => 'Skriv till oss';

  @override
  String get soundsSettingsUnreadable =>
      'Kunde inte läsa Spara klipp. Visar standardvärdet.';

  @override
  String get soundsSettingsNotSaved => 'Kunde inte spara Spara klipp.';

  @override
  String get soundsSettingsSection => 'Nattljud';

  @override
  String get soundsSaveClips => 'Spara klipp';

  @override
  String get soundsSaveClipsSubtitle =>
      'Oavsett noteras ljuden, och inspelningar skickas för att träna GoodNight';

  @override
  String get soundsQuestionsTitle => 'Hjälp Puff att lära sig';

  @override
  String soundsQuestionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tre ljud vi inte var säkra på.',
      two: 'Två ljud vi inte var säkra på.',
      one: 'Ett ljud vi inte var säkra på.',
    );
    return '$_temp0';
  }

  @override
  String get soundsStopClip => 'Stoppa klippet';

  @override
  String get soundsPlayClip => 'Spela klippet';

  @override
  String get soundsQuestionsThanks => 'Tack! Det hjälper Puff att lära sig.';

  @override
  String get soundsYes => 'Ja';

  @override
  String get soundsNo => 'Nej';

  @override
  String get soundsWhatWasIt => 'Vad var det?';

  @override
  String get soundsSomethingElse => 'Något annat';

  @override
  String get soundsAskSnoring => 'Var det här snarkning?';

  @override
  String get soundsAskCough => 'Var det här en hosta?';

  @override
  String get soundsAskSpeech => 'Var det här prat?';

  @override
  String get soundsAskNoise => 'Var det här ett högt ljud?';

  @override
  String get soundsKindSnoring => 'Snarkning';

  @override
  String get soundsKindCough => 'Hosta';

  @override
  String get soundsKindSpeech => 'Prat';

  @override
  String get soundsKindNoise => 'Högt ljud';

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
    return '$kind · $amount · okänd typ';
  }

  @override
  String get soundsChipAll => 'Alla';

  @override
  String get soundsChipNoise => 'Oljud';

  @override
  String get soundsNoClipsSnoring => 'Inga snarkklipp kvar.';

  @override
  String get soundsNoClipsCough => 'Inga hostklipp kvar.';

  @override
  String get soundsNoClipsSpeech => 'Inga pratklipp kvar.';

  @override
  String get soundsNoClipsNoise => 'Inga klipp med höga ljud kvar.';

  @override
  String get soundsNoneSnoring => 'Ingen snarkning hördes.';

  @override
  String get soundsNoneCough => 'Ingen hosta hördes.';

  @override
  String get soundsNoneSpeech => 'Inget prat hördes.';

  @override
  String get soundsNoneNoise => 'Inga höga ljud hördes.';

  @override
  String soundsSpan(String from, String to) {
    return '$from–$to';
  }

  @override
  String get soundsPageTitle => 'Nattljud';

  @override
  String get soundsDeleteFailed => 'Kunde inte radera klippet. Försök igen.';

  @override
  String get soundsNightGoneTitle => 'Den här natten är borta';

  @override
  String get soundsNightGoneMessage => 'Den kan ha raderats.';

  @override
  String get soundsBack => 'Tillbaka';

  @override
  String get soundsNightFailedTitle => 'Kunde inte öppna natten';

  @override
  String get soundsNightFailedMessage => 'Gå tillbaka och försök igen.';

  @override
  String soundsHeaderClips(String night, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$night · $count klipp',
      one: '$night · 1 klipp',
    );
    return '$_temp0';
  }

  @override
  String soundsHeaderSounds(String night, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$night · $count ljud',
      one: '$night · 1 ljud',
    );
    return '$_temp0';
  }

  @override
  String get soundsClipsOff =>
      'Klipp är av, så de här ljuden går inte att spela upp.';

  @override
  String get soundsSettingsLink => 'Inställningar';

  @override
  String soundsMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ljud till.',
      one: '1 ljud till.',
    );
    return '$_temp0';
  }

  @override
  String get soundsPlay => 'Spela';

  @override
  String get soundsDelete => 'Radera';

  @override
  String soundsDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ljud raderade',
      one: 'Klippet raderat',
    );
    return '$_temp0';
  }

  @override
  String get soundsUndo => 'Ångra';

  @override
  String soundsClipPlace(String time, int index, int total) {
    return '$time · $index av $total';
  }

  @override
  String get soundsClipNotPlayed => 'Kunde inte spela klippet.';

  @override
  String soundsDeleteSounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Radera $count ljud',
      one: 'Radera',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardTitle => 'Ljud';

  @override
  String soundsCardShaded(String spans) {
    return 'Skuggat: dina ljud spelades, $spans.';
  }

  @override
  String soundsCardPlayedSpan(String from, String to) {
    return '$from – $to';
  }

  @override
  String get soundsCardAllNight =>
      'Dina ljud spelade hela natten, så vi lyssnade inte efter nattens ljud.';

  @override
  String get soundsCardListen => 'Lyssna på natten';

  @override
  String get soundsCardSee => 'Se nattens ljud';

  @override
  String soundsCardClips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count klipp',
      one: '1 klipp',
    );
    return '$_temp0';
  }

  @override
  String soundsCardSounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ljud',
      one: '1 ljud',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardNone => 'Inga';

  @override
  String get soundsCardWearable =>
      'För att höra snarkning och prat, starta natten under I natt med telefonen i sängen.';

  @override
  String get soundsCardQuiet =>
      'En lugn natt. Ingen snarkning, hosta eller prat hördes.';

  @override
  String get soundsCardSnoring => 'Snarkning';

  @override
  String soundsCardCoughs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hostningar',
      one: 'Hosta',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardTalking => 'Prat';

  @override
  String soundsCardNoises(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Höga ljud',
      one: 'Högt ljud',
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
  String get soundsActivityPlay => 'Spela';

  @override
  String get soundsActivityStop => 'Stopp';

  @override
  String get soundscapeMixSaved => 'Mixen sparad.';

  @override
  String get soundscapeMixNotSaved => 'Kunde inte spara mixen.';

  @override
  String get soundscapeTryAgain => 'Försök igen';

  @override
  String get soundscapeNotPlayed => 'Kunde inte spela ljuden.';

  @override
  String soundscapeNotDownloadedNamed(String name) {
    return 'Kunde inte ladda ned $name.';
  }

  @override
  String get soundscapeNotDownloaded => 'Kunde inte ladda ned ljuden.';

  @override
  String get soundscapeGettingSounds => 'Hämtar ljuden';

  @override
  String get soundscapeStopSounds => 'Stoppa ljuden';

  @override
  String get soundscapePlaySounds => 'Spela ljuden';

  @override
  String get soundscapeSaveMix => 'Spara mix';

  @override
  String get soundscapeAllNight => 'Hela natten';

  @override
  String get soundscapeTimerTitle => 'Stoppa ljuden efter';

  @override
  String get soundscapeAllSoundsTitle => 'Alla ljud';

  @override
  String get soundscapeAllSoundsMessage =>
      'Tryck på ett ljud för att lägga till det i din mix.';

  @override
  String get soundscapeMixFullLead => 'Din mix är full.';

  @override
  String soundscapeMixFullMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Den rymmer $count ljud: ta ut ett ur ringen för att lägga till ett annat.',
      one:
          'Den rymmer $count ljud: ta ut ett ur ringen för att lägga till ett annat.',
    );
    return '$_temp0';
  }

  @override
  String soundscapeMinutesLeft(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min kvar',
      one: '1 min kvar',
    );
    return '$_temp0';
  }

  @override
  String soundscapeControlLine(String title, String left) {
    return '$title · $left';
  }

  @override
  String soundscapeGetting(String title) {
    return 'Hämtar $title';
  }

  @override
  String soundscapePause(String title) {
    return 'Pausa $title';
  }

  @override
  String soundscapePlay(String title) {
    return 'Spela $title';
  }

  @override
  String get soundscapeCardTitle => 'Ljud';

  @override
  String soundscapeCardOn(String title, String timer) {
    return 'Ljud: $title, $timer';
  }

  @override
  String soundscapeCardOffLabel(String title) {
    return 'Ljud: $title, av';
  }

  @override
  String get soundscapeCardOff => 'Av';

  @override
  String get soundscapeCardAllNight =>
      'Dina ljud spelar hela natten, så i natt lyssnar vi inte efter ljud.';

  @override
  String get soundscapePageFailedTitle => 'Ljuden kunde inte öppnas';

  @override
  String get soundscapePageFailedMessage => 'Stäng appen och öppna den igen.';

  @override
  String get soundscapePageLabel => 'LJUD';

  @override
  String get soundscapePlaybackChannel => 'Ljud';

  @override
  String get soundscapePlaybackTitle => 'Dina ljud spelas';

  @override
  String get soundscapeSaveMixTitle => 'Spara mix';

  @override
  String get soundscapeSaveMixMessage => 'Ge din mix ett namn.';

  @override
  String get soundscapeRenameMixTitle => 'Byt namn på mixen';

  @override
  String get soundscapeRenameMixMessage => 'Ge den här mixen ett nytt namn.';

  @override
  String get soundscapeMixNameLabel => 'Namn';

  @override
  String get soundscapeMixNameSave => 'Spara';

  @override
  String get soundscapeMixRename => 'Byt namn';

  @override
  String get soundscapeMixDelete => 'Radera';

  @override
  String get soundscapeMixDeleted => 'Mixen raderad.';

  @override
  String get soundscapeUndo => 'Ångra';

  @override
  String get soundscapeMixNotDeleted => 'Kunde inte radera mixen.';

  @override
  String soundscapeMixesFull(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Du har $count sparade mixar. Radera en för att spara en ny.',
      one: 'Du har $count sparad mix. Radera den för att spara en ny.',
    );
    return '$_temp0';
  }

  @override
  String get soundscapeMixOptionsHint => 'Byt namn eller radera';

  @override
  String get subscriptionPlanMonthly => 'Månadsvis';

  @override
  String get subscriptionPlanYearly => 'Årsvis';

  @override
  String get subscriptionPlanLifetime => 'Livstid';

  @override
  String subscriptionPerMonth(String price) {
    return '$price/mån';
  }

  @override
  String subscriptionPerYear(String price) {
    return '$price/år';
  }

  @override
  String get subscriptionTitle => 'Skaffa GoodNight';

  @override
  String get subscriptionTitleTrial => 'Prova GoodNight gratis';

  @override
  String get subscriptionSubscribe => 'Prenumerera';

  @override
  String subscriptionTryFor(String price) {
    return 'Prova för $price';
  }

  @override
  String subscriptionTermsMonthly(String price) {
    return '$price. Förnyas varje månad tills du säger upp den.';
  }

  @override
  String subscriptionTermsYearly(String price) {
    return '$price. Förnyas varje år tills du säger upp den.';
  }

  @override
  String subscriptionTermsTrialMonthly(String trial, String price) {
    return '$trial gratis, sedan $price. Förnyas varje månad tills du säger upp den.';
  }

  @override
  String subscriptionTermsTrialYearly(String trial, String price) {
    return '$trial gratis, sedan $price. Förnyas varje år tills du säger upp den.';
  }

  @override
  String subscriptionDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dagar',
      one: '1 dag',
    );
    return '$_temp0';
  }

  @override
  String subscriptionWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count veckor',
      one: '1 vecka',
    );
    return '$_temp0';
  }

  @override
  String subscriptionMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count månader',
      one: '1 månad',
    );
    return '$_temp0';
  }

  @override
  String subscriptionYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count år',
      one: '1 år',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTrialChip(String trial) {
    return '$trial gratis';
  }

  @override
  String get subscriptionNoTrial => 'ingen provperiod';

  @override
  String get subscriptionToday => 'I dag';

  @override
  String get subscriptionTodayFree => 'Full tillgång, gratis';

  @override
  String subscriptionDay(int day) {
    return 'Dag $day';
  }

  @override
  String get subscriptionReminderLine =>
      'Vi påminner dig två dagar innan den slutar';

  @override
  String get subscriptionCheckDate => 'Kolla datumet i Inställningar';

  @override
  String subscriptionChargeLine(String price) {
    return '$price börjar, om du inte säger upp';
  }

  @override
  String subscriptionTodayPaid(String price) {
    return '$price, full tillgång';
  }

  @override
  String get subscriptionEveryMonth => 'Varje månad';

  @override
  String get subscriptionEveryYear => 'Varje år';

  @override
  String subscriptionRenewsLine(String price) {
    return '$price förnyas, tills du säger upp';
  }

  @override
  String subscriptionNothingBefore(int day) {
    return 'Säg upp när du vill. Inget dras före dag $day.';
  }

  @override
  String get subscriptionCancelInSettings =>
      'Säg upp när du vill i Inställningar.';

  @override
  String subscriptionFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dagars gratis provperiod',
      one: 'en gratisdag',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count veckors gratis provperiod',
      one: 'en gratisvecka',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count månaders gratis provperiod',
      one: 'en gratismånad',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count års gratis provperiod',
      one: 'ett gratisår',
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
    return '$trialPlan har $trial. $plan börjar i dag för $price.';
  }

  @override
  String subscriptionWinBackElsewhere(
    String trialPlan,
    String length,
    String plan,
    String price,
  ) {
    return '$trialPlan har $length gratis. $plan börjar i dag för $price.';
  }

  @override
  String get subscriptionShieldTitle => 'Inget dras';

  @override
  String subscriptionShieldLine(int day) {
    return 'före dag $day';
  }

  @override
  String get subscriptionShieldCancelTitle => 'Säg upp';

  @override
  String get subscriptionShieldCancelLine => 'när du vill';

  @override
  String subscriptionShieldRemind(int day, String price, int reminder) {
    return 'Gratis till dag $day, sedan $price om du inte säger upp. Vi påminner dig dag $reminder.';
  }

  @override
  String subscriptionShieldCheckDate(int day, String price) {
    return 'Gratis till dag $day, sedan $price om du inte säger upp. Kolla datumet i Inställningar.';
  }

  @override
  String subscriptionShieldFree(int day, String price) {
    return 'Gratis till dag $day, sedan $price om du inte säger upp.';
  }

  @override
  String subscriptionShieldMonthly(String price) {
    return '$price i dag, sedan varje månad tills du säger upp.';
  }

  @override
  String subscriptionShieldYearly(String price) {
    return '$price i dag, sedan varje år tills du säger upp.';
  }

  @override
  String get subscriptionNothingToRestore =>
      'Ingen prenumeration att återställa hittades.';

  @override
  String get subscriptionNotEntitled =>
      'Ditt köp gick igenom men är inte aktivt än. Prova Återställ.';

  @override
  String get subscriptionPending =>
      'Väntar på godkännande. GoodNight öppnas när det är godkänt.';

  @override
  String get subscriptionOffline => 'Du är offline. Anslut och försök igen.';

  @override
  String get subscriptionStoreUnavailable =>
      'Köp är inte tillgängliga på den här enheten.';

  @override
  String get subscriptionPlanUnavailable =>
      'Den här planen är inte tillgänglig just nu.';

  @override
  String get subscriptionAlreadyOwned =>
      'Du har redan den här planen. Prova Återställ.';

  @override
  String get subscriptionFailed => 'Något gick fel. Försök igen.';

  @override
  String get subscriptionFinishFailed => 'Kunde inte slutföra. Försök igen.';

  @override
  String get subscriptionTryAgain => 'Försök igen';

  @override
  String get subscriptionLastStep => 'Sista steget';

  @override
  String get subscriptionLoadFailedTitle => 'Kunde inte ladda planerna';

  @override
  String get subscriptionLoadFailedMessage =>
      'Kontrollera din anslutning och försök igen.';

  @override
  String get subscriptionRestore => 'Återställ';

  @override
  String get subscriptionRestoring => 'Återställer…';

  @override
  String get subscriptionTerms => 'Villkor';

  @override
  String get subscriptionPrivacy => 'Integritet';

  @override
  String get subscriptionReminderChannel => 'Påminnelse om gratisperiod';

  @override
  String get subscriptionReminderChannelInfo =>
      'En påminnelse två dagar innan din gratisperiod slutar.';

  @override
  String get subscriptionReminderTitle =>
      'Din gratisperiod slutar om två dagar';

  @override
  String get subscriptionReminderBody => 'Inget dras om du säger upp i dag.';

  @override
  String subscriptionRowTitle(String plan) {
    return 'GoodNight $plan';
  }

  @override
  String subscriptionEnds(String date) {
    return 'Slutar $date';
  }

  @override
  String subscriptionFreeUntil(String date) {
    return 'Gratis till $date';
  }

  @override
  String subscriptionFreeUntilThen(String date, String price) {
    return 'Gratis till $date, sedan $price';
  }

  @override
  String subscriptionRenews(String date) {
    return 'Förnyas $date';
  }

  @override
  String subscriptionRenewsAt(String date, String price) {
    return 'Förnyas $date för $price';
  }

  @override
  String get subscriptionBillingIssue =>
      'Din butik kunde inte ta den senaste betalningen. Uppdatera den under Hantera prenumeration.';

  @override
  String get subscriptionManageFailed =>
      'Kunde inte öppna din butiks prenumerationer.';

  @override
  String get subscriptionSection => 'Prenumeration';

  @override
  String get subscriptionManage => 'Hantera prenumeration';

  @override
  String get subscriptionDeleteTitle => 'Du har en aktiv prenumeration';

  @override
  String get subscriptionDeleteMessage =>
      'Att radera ditt konto avslutar den inte. Din butik fortsätter debitera tills du säger upp den där.';

  @override
  String get subscriptionDeleteContinue => 'Fortsätt radera';

  @override
  String subscriptionStartFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Starta $count gratisdagar',
      one: 'Starta gratisdag',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Starta $count gratisveckor',
      one: 'Starta gratisvecka',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Starta $count gratismånader',
      one: 'Starta gratismånad',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Starta $count gratisår',
      one: 'Starta gratisår',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Full tillgång, gratis i $count dagar',
      one: 'Full tillgång, gratis i en dag',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Full tillgång, gratis i $count veckor',
      one: 'Full tillgång, gratis i en vecka',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Full tillgång, gratis i $count månader',
      one: 'Full tillgång, gratis i en månad',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Full tillgång, gratis i $count år',
      one: 'Full tillgång, gratis i ett år',
    );
    return '$_temp0';
  }

  @override
  String subscriptionWinBackChip(String length) {
    return 'Välkommen tillbaka · $length gratis';
  }

  @override
  String subscriptionNothingBeforeDate(String date) {
    return 'Säg upp när du vill. Före $date dras inget.';
  }

  @override
  String subscriptionShieldLineDate(String date) {
    return 'före $date';
  }

  @override
  String subscriptionShieldRemindDate(
    String date,
    String price,
    String reminder,
  ) {
    return 'Gratis till $date, sedan $price om du inte säger upp. Den $reminder påminner vi dig.';
  }

  @override
  String subscriptionShieldCheckSettingsDate(String date, String price) {
    return 'Gratis till $date, sedan $price om du inte säger upp. Kolla datumet i Inställningar.';
  }

  @override
  String subscriptionShieldFreeDate(String date, String price) {
    return 'Gratis till $date, sedan $price om du inte säger upp.';
  }

  @override
  String sunUpSince(String time) {
    return 'Solen har varit uppe sedan $time.';
  }

  @override
  String sunUpSinceAbout(String time) {
    return 'Solen har varit uppe sedan ungefär $time.';
  }

  @override
  String sunSunriseAt(String time) {
    return 'Soluppgång kl. $time.';
  }

  @override
  String sunSunriseAtAbout(String time) {
    return 'Soluppgång ungefär kl. $time.';
  }

  @override
  String get sunDaylightNow =>
      'Tio minuter dagsljus nu hjälper dig att sova i natt.';

  @override
  String get sunDaylightSoon =>
      'Tio minuter dagsljus strax efter hjälper dig att sova i natt.';

  @override
  String get sunSection => 'Sol och himmel';

  @override
  String get sunEstimated => 'Soltiderna är uppskattade.';

  @override
  String get sunAllowLocationMessage =>
      'Tillåt plats för din egen soluppgång och solnedgång.';

  @override
  String get sunAllowLocation => 'Tillåt plats';

  @override
  String get sunTimes => 'Soltider';

  @override
  String get sunNotKnownYet => 'Inte känt än';

  @override
  String get sunUpAllDay => 'Solen uppe hela dagen';

  @override
  String get sunDownAllDay => 'Solen nere hela dagen';

  @override
  String sunAllDayFromTimeZone(String times) {
    return '$times, från din tidszon';
  }

  @override
  String sunTimesFromTimeZone(String sunrise, String sunset) {
    return 'Ungefär $sunrise och $sunset, från din tidszon';
  }

  @override
  String get sunFromLocation => 'Från din plats';

  @override
  String sunTimesValue(String sunrise, String sunset) {
    return '$sunrise · $sunset';
  }

  @override
  String get tonightGoodMorning => 'God morgon';

  @override
  String get tonightGoodAfternoon => 'God eftermiddag';

  @override
  String get tonightGoodEvening => 'God kväll';

  @override
  String get tonightCheckIn => 'Checka in';

  @override
  String get tonightSeeNight => 'Se min natt';

  @override
  String get tonightStartSleep => 'Starta sömn';

  @override
  String tonightSourceAppleWatch(String source) {
    return 'Apple Watch · via $source';
  }

  @override
  String tonightSourceWatch(String source) {
    return 'Din klocka · via $source';
  }

  @override
  String get tonightTitle => 'I natt';

  @override
  String tonightLastNightScore(int score) {
    return 'Senaste natten $score';
  }

  @override
  String get tonightAllowMicrophone => 'Tillåt mikrofonen';

  @override
  String tonightNoPhoneWatch(String link) {
    return 'Dina nätter kommer från din klocka. $link för att mäta med telefonen också.';
  }

  @override
  String tonightNoPhoneJournal(String link) {
    return 'Dina nätter kommer från dagboken. $link för att mäta med telefonen.';
  }

  @override
  String get tonightLastNight => 'Senaste natten';

  @override
  String tonightTimeRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get tonightAsleep => 'sömn';

  @override
  String get tonightInBed => 'i sängen';

  @override
  String get tonightToFallAsleep => 'att somna';

  @override
  String get tonightEstimated => 'Uppskattat av telefonen';

  @override
  String get tonightTargetsSaveFailed => 'Kunde inte spara dina sömnmål.';

  @override
  String get tonightBedSheetTitle => 'Läggdags';

  @override
  String tonightBedOutOfRange(String earliest, String latest) {
    return 'Läggdags måste vara mellan $earliest och $latest.';
  }

  @override
  String get tonightSave => 'Spara';

  @override
  String get trackedNightWakeUpBy => 'Vakna senast';

  @override
  String trackedNightWakeUpByTime(String time) {
    return 'Vakna senast $time';
  }

  @override
  String get trackedNightAlarmOff => 'Av';

  @override
  String get trackedNightAlarmTonight => 'Alarm i natt';

  @override
  String get trackedNightWindowOff => 'Av';

  @override
  String trackedNightAlarmTooLate(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Kan ringa högst $hours timmar efter att du startat.',
      one: 'Kan ringa högst 1 timme efter att du startat.',
    );
    return '$_temp0';
  }

  @override
  String trackedNightSmartWindow(String from, String wake) {
    return 'Mellan $from och $wake, i ditt lättaste ögonblick.';
  }

  @override
  String get trackedNightAlarmNotificationsOff =>
      'Notiser är av: Snooza och Stopp bara i appen.';

  @override
  String get trackedNightNoAlarmTonight =>
      'Inget alarm i natt. Avsluta natten själv på morgonen.';

  @override
  String get trackedNightWakeSheetMessage =>
      'Smart väckning kan ringa tidigare, aldrig senare.';

  @override
  String trackedNightWakeTooLate(int hours, String latest) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other:
          'Kan ringa högst $hours timmar efter att du startat. Just nu senast $latest.',
      one:
          'Kan ringa högst 1 timme efter att du startat. Just nu senast $latest.',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightSave => 'Spara';

  @override
  String get trackedNightCheckInOpenFailedTitle => 'Kunde inte öppna natten';

  @override
  String get trackedNightCheckInOpenFailedMessage =>
      'Gå tillbaka och försök igen.';

  @override
  String get trackedNightBack => 'Tillbaka';

  @override
  String get trackedNightFinishFailed =>
      'Kunde inte avsluta natten. Försök igen.';

  @override
  String get trackedNightFinishFailedLater =>
      'Kunde inte avsluta natten. Försök igen, eller gå tillbaka: den avslutas nästa gång GoodNight öppnas.';

  @override
  String get trackedNightBackToTonight => 'Tillbaka till I natt';

  @override
  String get trackedNightGoodMorning => 'God morgon';

  @override
  String get trackedNightHowDoYouFeel => 'Hur mår du?';

  @override
  String trackedNightCheckInNight(String night, String start, String end) {
    return '$night · $start – $end';
  }

  @override
  String get trackedNightNoteLabel => 'Anteckning';

  @override
  String get trackedNightNoteHint => 'Något om natten? (valfritt)';

  @override
  String get trackedNightSeeMyNight => 'Se min natt';

  @override
  String get trackedNightTagsTonight => 'I natt';

  @override
  String trackedNightTagsHealthSource(String store) {
    return 'Träningspass och steg kommer från $store.';
  }

  @override
  String get trackedNightTagsTitle => 'Taggar';

  @override
  String get trackedNightTagsEdit => 'Redigera';

  @override
  String get trackedNightTagsNone => 'Inga taggar för den här natten.';

  @override
  String trackedNightWorkoutAt(String time) {
    return 'Träningspass $time';
  }

  @override
  String trackedNightWorkoutFrom(String time, String store) {
    return 'Träningspass $time kom från $store.';
  }

  @override
  String get trackedNightDone => 'Klar';

  @override
  String get trackedNightDeleteFailed =>
      'Kunde inte radera natten. Försök igen.';

  @override
  String get trackedNightAnswerSaveFailed =>
      'Kunde inte spara ditt svar. Försök igen.';

  @override
  String get trackedNightTagsSaveFailed =>
      'Kunde inte spara taggarna. Försök igen.';

  @override
  String get trackedNightGoneTitle => 'Den här natten är borta';

  @override
  String get trackedNightGoneMessage => 'Den kan ha raderats.';

  @override
  String trackedNightStoppedPartial(String time) {
    return 'Stoppade kl. $time · delvis natt';
  }

  @override
  String get trackedNightWhy => 'Varför';

  @override
  String get trackedNightSources => 'Källor';

  @override
  String get trackedNightHowWeMeasure => 'Så mäter vi';

  @override
  String trackedNightInterruptedBanner(String time) {
    return 'GoodNight stoppade kl. $time, så resten av natten mättes inte. Det här är vad den fångade.';
  }

  @override
  String get trackedNightNoMovementTitle => 'Ingen rörelse kändes';

  @override
  String get trackedNightNoMovementMessage =>
      'I natt: lägg telefonen på madrassen vid kudden, med skärmen nedåt.';

  @override
  String get trackedNightStages => 'Stadier';

  @override
  String trackedNightMeasuredSpan(String start, String end) {
    return '$start – $end mätt';
  }

  @override
  String trackedNightInBed(String duration) {
    return '$duration i sängen';
  }

  @override
  String get trackedNightFeltAwful => 'Du mådde hemskt';

  @override
  String get trackedNightFeltPoor => 'Du mådde dåligt';

  @override
  String get trackedNightFeltOkay => 'Du mådde okej';

  @override
  String get trackedNightFeltGood => 'Du mådde bra';

  @override
  String get trackedNightFeltGreat => 'Du mådde toppen';

  @override
  String get trackedNightDeleteNight => 'Radera natt';

  @override
  String trackedNightAsleepUntil(String time) {
    return 'Sov till $time';
  }

  @override
  String get trackedNightTimeAsleep => 'Sömntid';

  @override
  String get trackedNightFellAsleepIn => 'Somnade på';

  @override
  String get trackedNightNotRecorded => 'Inte registrerat';

  @override
  String get trackedNightNeverSettled => 'Kom aldrig till ro';

  @override
  String get trackedNightEfficiency => 'Effektivitet';

  @override
  String trackedNightEfficiencyValue(int percent) {
    return '$percent %';
  }

  @override
  String get trackedNightWokeUp => 'Vaknade';

  @override
  String trackedNightAwakenings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gånger',
      one: '1 gång',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightLowestHeartRate => 'Lägsta puls';

  @override
  String trackedNightHeartRateValue(int rate) {
    return '$rate slag/min';
  }

  @override
  String get trackedNightHeartRateVariability => 'Pulsvariabilitet';

  @override
  String trackedNightHrvValue(int milliseconds) {
    return '$milliseconds ms';
  }

  @override
  String get trackedNightHowWeMeasureMessage =>
      'Telefonens stadier är uppskattningar.';

  @override
  String get trackedNightGotIt => 'Uppfattat';

  @override
  String get trackedNightMovementTitle => 'Rörelse';

  @override
  String get trackedNightMovementBody =>
      'På madrassen känner telefonen när du vänder dig. Långa stilla perioder räknas som lätt eller djup sömn.';

  @override
  String get trackedNightSoundTitle => 'Ljud';

  @override
  String get trackedNightSoundBody => 'Mikrofonen hör hur högljutt rummet är.';

  @override
  String get trackedNightEstimateTitle => 'En uppskattning, inte en diagnos';

  @override
  String get trackedNightEstimateBody =>
      'En telefon kan inte se REM-sömn. En klocka med pulssensor mäter noggrannare.';

  @override
  String trackedNightSourcesMessage(String watch, String store) {
    return '$watch mätte den här natten. GoodNight läste den från $store.';
  }

  @override
  String trackedNightSourcesStages(String watch) {
    return 'Från $watch, som mäter med din puls.';
  }

  @override
  String trackedNightSourcesTimesOnly(String watch) {
    return '$watch gav tiderna för din sömn, inga stadier.';
  }

  @override
  String get trackedNightSourcesHeartRateTitle => 'Puls';

  @override
  String trackedNightSourcesHeartRate(String watch, String store) {
    return 'Från $watch, läst från $store.';
  }

  @override
  String get trackedNightSourcesSoundsTitle => 'Ljud';

  @override
  String get trackedNightSourcesSoundsPhone => 'Från telefonen i din säng.';

  @override
  String get trackedNightSourcesSoundsNone =>
      'Starta natten under I natt med telefonen i sängen för att höra snarkning och prat.';

  @override
  String get trackedNightSourcePhoneLowSignal =>
      'Telefon · bara tider, inga stadier';

  @override
  String get trackedNightSourcePhoneTimes => 'Telefon · bara tider';

  @override
  String get trackedNightSourcePhoneStages => 'Telefon · stadier uppskattade';

  @override
  String get trackedNightSourceManual => 'Manuell · bara tider';

  @override
  String trackedNightSourceHealthTimes(String store) {
    return '$store · bara tider';
  }

  @override
  String trackedNightSourceWatch(String watch, String store) {
    return '$watch · via $store';
  }

  @override
  String trackedNightSourceWatchTimes(String watch, String store) {
    return '$watch · via $store · bara tider';
  }

  @override
  String trackedNightTitle(String weekday) {
    return '${weekday}snatt';
  }

  @override
  String trackedNightOlderTitle(String weekday, String date) {
    return '$weekday $date';
  }

  @override
  String get trackedNightScorePartial => 'Delvis';

  @override
  String get trackedNightScorePoor => 'Svag';

  @override
  String get trackedNightScoreFair => 'Hyfsad';

  @override
  String get trackedNightScoreGood => 'Bra';

  @override
  String get trackedNightScoreGreat => 'Toppen';

  @override
  String get trackedNightScoreTooShort => 'För kort';

  @override
  String get trackedNightMicrophoneDenied =>
      'Slå på mikrofonen i Inställningar för att mäta natten.';

  @override
  String get trackedNightAlarmUnsupported =>
      'Den här telefonen kan inte ställa alarmet. Stäng av det i natt.';

  @override
  String get trackedNightStartFailed =>
      'Kunde inte starta natten. Försök igen.';

  @override
  String get trackedNightNotificationsOffTitle => 'Notiser är av';

  @override
  String get trackedNightNotificationsOffMessage =>
      'Alarmet ringer ändå, men din låsta telefon visar varken Snooza eller Stopp. Slå på dem för att stoppa det från låsskärmen.';

  @override
  String get trackedNightTurnOn => 'Slå på';

  @override
  String get trackedNightStartAnyway => 'Starta ändå';

  @override
  String get trackedNightSetupTitle => 'Innan du somnar';

  @override
  String get trackedNightPlacementTitle => 'Telefonen på madrassen';

  @override
  String get trackedNightPlacementMessage =>
      'Vid kudden, med skärmen nedåt. Den känner dina rörelser och hör rummet.';

  @override
  String get trackedNightCharging => 'Laddar. Du är redo för natten.';

  @override
  String get trackedNightPlugInTitle => 'Anslut laddaren';

  @override
  String get trackedNightPlugInMessage =>
      'Att mäta hela natten drar mycket batteri.';

  @override
  String get trackedNightStart => 'Starta';

  @override
  String get trackedNightShortTitle => 'Det var kort';

  @override
  String trackedNightShortMessage(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minuter är för kort för att mäta en natt. Slänga den?',
      one: '1 minut är för kort för att mäta en natt. Slänga den?',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightDiscard => 'Släng';

  @override
  String get trackedNightKeepIt => 'Behåll den';

  @override
  String get trackedNightDiscardFailed => 'Kunde inte slänga natten.';

  @override
  String trackedNightNotKept(String day) {
    return 'Behölls inte: du har redan en natt den $day';
  }

  @override
  String get trackedNightNoAlarm => 'Inget alarm';

  @override
  String trackedNightSmartFrom(String time) {
    return 'Smart från $time';
  }

  @override
  String trackedNightRingsAgainAt(String time) {
    return 'Ringer igen kl. $time';
  }

  @override
  String trackedNightWakeUpByRangAt(String wake, String rang) {
    return 'Vakna senast $wake · ringde kl. $rang';
  }

  @override
  String trackedNightRangAt(String time) {
    return 'ringde kl. $time';
  }

  @override
  String get trackedNightSnoozed => 'Snoozat';

  @override
  String trackedNightSnooze(String duration) {
    return 'Snooza $duration';
  }

  @override
  String get trackedNightNoSnoozesLeft => 'Inga snoozar kvar';

  @override
  String get trackedNightHoldToStop => 'Håll in för att stoppa';
}
