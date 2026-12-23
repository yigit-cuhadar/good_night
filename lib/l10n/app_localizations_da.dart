// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Danish (`da`).
class AppLocalizationsDa extends AppLocalizations {
  AppLocalizationsDa([String locale = 'da']) : super(locale);

  @override
  String get accountDeleteRemovesData => 'Dine data i appen';

  @override
  String accountDeleteRemovesSignIn(String email) {
    return 'Dit login ($email)';
  }

  @override
  String get accountDeleteSubscriptionNote =>
      'Dit abonnement opsiges ikke af dette: betalingen fortsætter via din app-butik, indtil du opsiger det der.';

  @override
  String get accountDeleteTitle => 'Slet konto';

  @override
  String get accountDeleteGuestTitle => 'Slet mine data';

  @override
  String get accountDeleteIntro =>
      'Dette sletter permanent fra vores servere, med det samme:';

  @override
  String get accountDeleteAfter =>
      'Du bliver logget ud. Det kan ikke fortrydes.';

  @override
  String get accountDeleteAlmostDone =>
      'Næsten færdig: dine data er slettet, men dit login er ikke endnu. Prøv igen for at gøre det færdigt.';

  @override
  String get accountDeleteFinish => 'Prøv igen';

  @override
  String get accountDeleteConfirmTitle => 'Slet alt?';

  @override
  String get accountDeleteConfirmBody => 'Dine data forsvinder for altid.';

  @override
  String get accountDeleteConfirmAppleBody =>
      'Dine data forsvinder for altid. Log ind med Apple for at bekræfte.';

  @override
  String get accountDeleteConfirm => 'Slet';

  @override
  String get accountDeleteSignInTitle => 'Bekræft, at det er dig';

  @override
  String get accountDeletePasswordBody =>
      'Indtast din adgangskode for at slette din konto.';

  @override
  String get accountDeleteSignInBody => 'Log ind igen for at slette din konto.';

  @override
  String get accountDeleteSignInGoogleBody =>
      'Log ind med Google igen for at slette din konto.';

  @override
  String get accountDeleteSignInAppleBody =>
      'Log ind med Apple igen for at slette din konto.';

  @override
  String get accountDeleteSignInOr => 'eller';

  @override
  String get accountDeleteUnavailable =>
      'Sletning af konti er ikke tilgængelig endnu, så intet blev slettet.';

  @override
  String get accountDeleteOffline =>
      'Du er offline, så intet blev slettet. Opret forbindelse til internettet, og prøv igen.';

  @override
  String get accountDeletePasswordWrong => 'Adgangskoden er forkert';

  @override
  String get accountDeleteOtherAccount =>
      'Det er en anden konto. Log ind med den, du bruger her.';

  @override
  String get accountDeleteTooManyRequests =>
      'For mange forsøg. Prøv igen senere';

  @override
  String get accountDeleteFailed => 'Dine data kunne ikke slettes. Prøv igen';

  @override
  String get accountPrivacyTitle => 'Privatliv';

  @override
  String get accountPrivacyShareUsage => 'Del brugsdata';

  @override
  String get accountPrivacyShareUsageInfo =>
      'Brug, nedbrudsrapporter og nætternes resultater';

  @override
  String get accountPrivacyPolicy => 'Privatlivspolitik';

  @override
  String get accountPrivacySaveFailed =>
      'Dit valg kunne ikke gemmes. Prøv igen';

  @override
  String get accountDeleteAlmostDoneTitle => 'Næsten færdig';

  @override
  String get accountDeleteAlmostDoneBody =>
      'dine data er slettet, men dit login er ikke endnu. Prøv igen for at gøre det færdigt.';

  @override
  String get accountKeepNightsTitle => 'Behold dine nætter';

  @override
  String get accountKeepNightsMessage =>
      'En konto gemmer dine nætter, hvis du skifter telefon.';

  @override
  String get accountDeletedTitle => 'Konto slettet';

  @override
  String get accountDeletedMessage =>
      'Dine nætter er væk fra denne telefon og fra vores server.';

  @override
  String get accountDeletedStartAgain => 'Start forfra';

  @override
  String get accountSettingsTitle => 'Indstillinger';

  @override
  String get accountSettingsAccount => 'Konto';

  @override
  String get accountSettingsHelp => 'Hjælp';

  @override
  String get accountSettingsHelpFeedback => 'Hjælp og feedback';

  @override
  String get accountSettingsDataPrivacy => 'Data og privatliv';

  @override
  String get accountCreate => 'Opret en konto';

  @override
  String get accountCreateInfo => 'Behold dine nætter, hvis du skifter telefon';

  @override
  String get accountSignIn => 'Log ind';

  @override
  String get accountSignedIn => 'Logget ind';

  @override
  String get accountSignOut => 'Log ud';

  @override
  String get accountMethodEmail => 'E-mail';

  @override
  String get accountShareAnalytics => 'Del brugsanalyser';

  @override
  String get accountShareAnalyticsInfoAppleHealth =>
      'Aldrig værdier fra Apple Health eller optagelser';

  @override
  String get accountShareAnalyticsInfoHealthConnect =>
      'Aldrig værdier fra Health Connect eller optagelser';

  @override
  String get alarmNotificationTitle => 'Godmorgen';

  @override
  String get alarmNotificationSnooze => 'Snooze';

  @override
  String get alarmNotificationStop => 'Stop';

  @override
  String get alarmChannel => 'Alarm';

  @override
  String get alarmSettingsUnreadable =>
      'Alarmindstillingerne kunne ikke læses. Viser standardindstillingerne.';

  @override
  String get alarmSettingsNotSaved => 'Alarmindstillingerne kunne ikke gemmes.';

  @override
  String get alarmSection => 'Alarm';

  @override
  String get alarmNotificationsOffLead => 'Notifikationer er slået fra:';

  @override
  String get alarmNotificationsOffMessage => 'Snooze og Stop kun i appen.';

  @override
  String get alarmTurnOn => 'Slå til';

  @override
  String get alarmSmartWindow => 'Smart vindue';

  @override
  String get alarmSmartWindowOff => 'Ringer på dit vågnetidspunkt';

  @override
  String get alarmSmartWindowOn => 'Hvor Før du sover starter';

  @override
  String get alarmSmartWindowMessage => 'Før du sover starter her hver nat.';

  @override
  String get alarmSnooze => 'Snooze';

  @override
  String get alarmSnoozeMessage => 'Hvor længe, før den ringer igen.';

  @override
  String get alarmSnoozeLimit => 'Snooze-grænse';

  @override
  String get alarmSnoozeLimitMessage =>
      'Efter sidste snooze tilbyder alarmen kun Stop.';

  @override
  String get alarmOff => 'Fra';

  @override
  String get alarmNoLimit => 'Ingen grænse';

  @override
  String alarmSnoozes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count snoozes',
      one: '1 snooze',
    );
    return '$_temp0';
  }

  @override
  String get announcementsChannelName => 'Nyt fra GoodNight';

  @override
  String get announcementsChannelDescription => 'Nye lyde, funktioner og tips.';

  @override
  String get appTitle => 'GoodNight';

  @override
  String get appStartFailedTitle => 'Kunne ikke starte';

  @override
  String get appStartFailedMessage => 'Tjek din forbindelse, og prøv igen.';

  @override
  String get appTryAgain => 'Prøv igen';

  @override
  String get authSignIn => 'Log ind';

  @override
  String get authSignUp => 'Opret konto';

  @override
  String get authSignInWithEmail => 'Log ind med e-mail';

  @override
  String get authEmail => 'E-mail';

  @override
  String get authPassword => 'Adgangskode';

  @override
  String get authForgotPassword => 'Glemt adgangskode?';

  @override
  String get authSwitchToSignUp => 'Ingen konto? Opret en';

  @override
  String get authSwitchToSignIn => 'Har du allerede en konto? Log ind';

  @override
  String get authContinueWithGoogle => 'Fortsæt med Google';

  @override
  String get authContinueWithApple => 'Fortsæt med Apple';

  @override
  String get authUseEmail => 'Brug e-mail i stedet';

  @override
  String get authOtherOptions => 'Andre muligheder';

  @override
  String get authContinueAsGuest => 'Fortsæt som gæst';

  @override
  String get authSigningIn => 'Logger ind…';

  @override
  String authTerms(String terms, String privacy) {
    return 'Ved at fortsætte accepterer du $terms og $privacy.';
  }

  @override
  String get authTermsLink => 'Vilkår';

  @override
  String get authPrivacyLink => 'Privatlivspolitik';

  @override
  String get authInvalidEmail => 'Indtast en gyldig e-mail';

  @override
  String get authShortPassword => 'Brug mindst 6 tegn';

  @override
  String get authResetSent => 'E-mail til nulstilling af adgangskode sendt';

  @override
  String get authSignInFailed => 'Login blev ikke gennemført. Prøv igen.';

  @override
  String get authLinkFailed => 'Kunne ikke logge ind. Prøv igen.';

  @override
  String get authNotNow => 'Ikke nu';

  @override
  String get authReplaceGuestTitle => 'Brug din eksisterende konto?';

  @override
  String get authReplaceGuestBody =>
      'Dine nætter på denne telefon bliver. Kontoens egne indstillinger bruges fra nu af.';

  @override
  String get authReplaceGuestConfirm => 'Brug eksisterende konto';

  @override
  String get authVerifyEmailTitle => 'Tjek din e-mail';

  @override
  String get authVerifyEmailBody =>
      'Tryk på linket, vi sendte, for at oprette din konto. Vi fortsætter, så snart det er bekræftet.';

  @override
  String get authSentTo => 'Sendt til';

  @override
  String get authWaitingForVerification => 'Venter på bekræftelse…';

  @override
  String get authResendEmail => 'Send e-mail igen';

  @override
  String authResendIn(String seconds) {
    return 'Send igen om $seconds s';
  }

  @override
  String get authEmailSent => 'E-mail sendt';

  @override
  String get authUseAnotherAccount => 'Brug en anden e-mail';

  @override
  String get authChangeEmailTitle => 'Skift e-mail';

  @override
  String get authChangeEmailBody =>
      'Vi sender et nyt link. Dine data bliver på denne konto.';

  @override
  String get authNewEmail => 'Ny e-mail';

  @override
  String get authSendLink => 'Send link';

  @override
  String get authSignOutInstead => 'Log ud i stedet';

  @override
  String get authVerificationFailed => 'Noget gik galt. Prøv igen.';

  @override
  String get authTooManyEmails => 'Vent et minut, før du sender en ny e-mail.';

  @override
  String get authErrorWrongCredentials => 'E-mail eller adgangskode er forkert';

  @override
  String get authErrorEmailInUse => 'Denne e-mail er allerede registreret';

  @override
  String get authErrorWeakPassword => 'Adgangskoden er for svag';

  @override
  String get authErrorInvalidEmail => 'E-mailadressen er ikke gyldig';

  @override
  String get authErrorRecentLogin => 'Log ind igen for at fortsætte';

  @override
  String get authErrorSignIn => 'Kunne ikke logge ind. Prøv igen';

  @override
  String get authErrorGeneric => 'Noget gik galt. Prøv igen';

  @override
  String get authSignInWithApple => 'Log ind med Apple';

  @override
  String get authEmailHint => 'dig@eksempel.dk';

  @override
  String get authPasswordHint => 'Mindst 6 tegn';

  @override
  String get authOrWithEmail => 'eller med e-mail';

  @override
  String get backupNotYet => 'Ikke sikkerhedskopieret endnu';

  @override
  String get backupJustNow => 'Sikkerhedskopieret · lige nu';

  @override
  String backupMinutesAgo(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Sikkerhedskopieret · for $minutes min siden',
      one: 'Sikkerhedskopieret · for 1 min siden',
    );
    return '$_temp0';
  }

  @override
  String backupHoursAgo(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Sikkerhedskopieret · for $hours t siden',
      one: 'Sikkerhedskopieret · for 1 t siden',
    );
    return '$_temp0';
  }

  @override
  String get backupYesterday => 'Sikkerhedskopieret · i går';

  @override
  String backupDaysAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Sikkerhedskopieret · for $days dage siden',
      one: 'Sikkerhedskopieret · for 1 dag siden',
    );
    return '$_temp0';
  }

  @override
  String get backupExport => 'Eksportér mine nætter';

  @override
  String get backupExportInfo => 'Hver nats oversigt, som CSV og JSON';

  @override
  String get backupDeleteAll => 'Slet alle nætter';

  @override
  String get backupDeleteAllTitle => 'Slet alle nætter?';

  @override
  String get backupDeleteAllMessage =>
      'Hver nat, hvert klip og hver note forsvinder, på denne telefon og på vores server. Din konto og dine indstillinger bliver.';

  @override
  String get backupDeleteAllFailed =>
      'Alle nætter kunne ikke slettes. Prøv igen.';

  @override
  String get backupExportFailed =>
      'Dine nætter kunne ikke eksporteres. Prøv igen.';

  @override
  String get backupDeletedAll => 'Alle nætter slettet';

  @override
  String get captureNotificationChannel => 'Nat';

  @override
  String get captureNotificationTitle => 'Måler din nat';

  @override
  String get captureMicrophoneOff => 'Mikrofonen er slået fra.';

  @override
  String get captureMicrophoneOffMessage => 'Uden den kan natten ikke måles.';

  @override
  String get captureAllowMicrophone => 'Tillad mikrofon';

  @override
  String get commonCancel => 'Annuller';

  @override
  String get commonRetry => 'Prøv igen';

  @override
  String get coreStageAwake => 'Vågen';

  @override
  String get coreStageRem => 'REM';

  @override
  String get coreStageLight => 'Let';

  @override
  String get coreStageDeep => 'Dyb';

  @override
  String coreStageDuration(String stage, String duration) {
    return '$stage $duration';
  }

  @override
  String coreStagesLabel(String summary) {
    return 'Søvnfaser: $summary';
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
  String get coreSoundSnoring => 'Snorken';

  @override
  String get coreSoundCough => 'Hoste';

  @override
  String get coreSoundTalking => 'Tale';

  @override
  String get coreSoundNoise => 'Støj';

  @override
  String coreSoundHeard(String sound) {
    return '$sound, hørt';
  }

  @override
  String get coreBed => 'Seng';

  @override
  String get coreWake => 'Vågn';

  @override
  String coreNightTime(String name, String time) {
    return '$name $time';
  }

  @override
  String coreNightTimeNote(String name, String time, String note) {
    return '$name $time, $note';
  }

  @override
  String get coreHoldLabel => 'Hold for at afslutte natten';

  @override
  String get coreHoldHint => 'Hold for at afslutte';

  @override
  String get coreHoldDone => 'Godmorgen';

  @override
  String get coreHoldKeep => 'Bliv ved med at holde…';

  @override
  String get coreClipDelete => 'Slet';

  @override
  String coreClipPlayed(String position, String length) {
    return 'Afspillet $position af $length';
  }

  @override
  String get coreClipPrevious => 'Forrige klip';

  @override
  String get coreClipNext => 'Næste klip';

  @override
  String get corePause => 'Pause';

  @override
  String get corePlay => 'Afspil';

  @override
  String get coreClose => 'Luk';

  @override
  String get coreBack => 'Tilbage';

  @override
  String get coreSettings => 'Indstillinger';

  @override
  String get coreTurnOn => 'Slå til';

  @override
  String get corePlacementLabel =>
      'Telefonen på madrassen ved puden, med skærmen nedad';

  @override
  String get coreTabTonight => 'I nat';

  @override
  String get coreTabJournal => 'Dagbog';

  @override
  String get coreTabInsights => 'Indsigt';

  @override
  String get coreTabSounds => 'Lyde';

  @override
  String get coreScoreNone => 'Ingen score.';

  @override
  String coreScoreNoneReason(String reason) {
    return 'Ingen score. $reason';
  }

  @override
  String coreScore(int score) {
    return 'Score $score';
  }

  @override
  String coreScoreWord(int score, String word) {
    return 'Score $score, $word';
  }

  @override
  String get coreSounds => 'Lyde';

  @override
  String get coreSoundsNone => 'Lyde: ingen';

  @override
  String coreSoundsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Lyde: $count i løbet af natten',
      one: 'Lyde: 1 i løbet af natten',
    );
    return '$_temp0';
  }

  @override
  String get corePlayMusic => 'Afspil musik';

  @override
  String get coreMuteMusic => 'Slå musik fra';

  @override
  String coreProgressSteps(int done, int steps) {
    return '$done af $steps';
  }

  @override
  String get coreMetricNoValue => 'ingen værdi';

  @override
  String get coreMetricBetter => 'bedre';

  @override
  String get coreMetricWorse => 'dårligere';

  @override
  String get coreHours => 'Timer';

  @override
  String get coreMinutes => 'Minutter';

  @override
  String get coreHoursUnit => 't';

  @override
  String get coreMinutesUnit => 'min';

  @override
  String get coreAmPm => 'AM eller PM';

  @override
  String get coreMoodAwful => 'Elendigt';

  @override
  String get coreMoodPoor => 'Dårligt';

  @override
  String get coreMoodOkay => 'Okay';

  @override
  String get coreMoodGood => 'Godt';

  @override
  String get coreMoodGreat => 'Super';

  @override
  String get coreMoodLabel => 'Hvordan har du det';

  @override
  String coreTimeRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get coreDeleteNightTitle => 'Slet denne nat?';

  @override
  String coreDeleteNightMessage(String day, String times) {
    return '$day, $times. Den kan ikke gendannes.';
  }

  @override
  String get coreDeleteNight => 'Slet nat';

  @override
  String get coreKeepIt => 'Behold den';

  @override
  String coreSunsetAt(String time) {
    return 'solnedgang $time';
  }

  @override
  String coreSunriseAt(String time) {
    return 'solopgang $time';
  }

  @override
  String coreBpm(int bpm) {
    return '$bpm slag/min';
  }

  @override
  String get coreSunset => 'Solnedgang';

  @override
  String get coreSunrise => 'Solopgang';

  @override
  String coreSunsetTime(String time) {
    return 'Solnedgang $time';
  }

  @override
  String coreSunriseTime(String time) {
    return 'Solopgang $time';
  }

  @override
  String get corePuffIdle => 'Puff, i ro';

  @override
  String get corePuffSleepy => 'Puff, søvnig';

  @override
  String get corePuffAsleep => 'Puff, sover';

  @override
  String get corePuffWaking => 'Puff, vågner';

  @override
  String get corePuffHappy => 'Puff, glad';

  @override
  String get corePuffConcerned => 'Puff, bekymret';

  @override
  String get corePuffCelebrating => 'Puff, fejrer';

  @override
  String get coreSleepWaveWaves =>
      'Søvn kommer i bølger, cirka hvert 90. minut.';

  @override
  String get coreSleepWaveLightDeep => 'Let, så dyb, så let igen.';

  @override
  String get coreSleepWaveHeavy =>
      'Det er at vågne fra dyb søvn, der føles tungt.';

  @override
  String coreSleepWaveWakeUpBy(String time) {
    return 'Du vågner senest $time. Natten flyder videre.';
  }

  @override
  String coreSleepWaveValley(String time) {
    return 'En almindelig alarm kl. $time ville ramme en dyb dal.';
  }

  @override
  String coreSleepWaveWaits(String time) {
    return 'Fra $time venter den på dit letteste øjeblik.';
  }

  @override
  String get coreSleepWaveEarly =>
      'Lidt tidligt, i let søvn: en bedre morgen, ikke tabt søvn.';

  @override
  String get coreSleepWaveWhatIf => 'HVAD NU HVIS';

  @override
  String coreSleepWavePlain(String time) {
    return 'En almindelig alarm kl. $time: omtåget';
  }

  @override
  String get coreSleepWavePlainAlarm => 'en almindelig alarm';

  @override
  String coreSleepWaveWakeBy(String time) {
    return 'Vågn senest $time';
  }

  @override
  String get coreSleepWaveLight => 'let';

  @override
  String get coreSleepWaveDeep => 'dyb';

  @override
  String get coreSleepWaveCycle => 'ca. 90 min';

  @override
  String get coreTourPhoneRests =>
      'Din telefon ligger på madrassen ved din pude.';

  @override
  String get coreTourFeelsBreathing =>
      'Den mærker din rolige vejrtrækning og små bevægelser.';

  @override
  String get coreTourBecomeStages =>
      'De bliver til dine søvnfaser: let, dyb, vågen.';

  @override
  String get coreTourMicrophone => 'Mikrofonen hører også natten.';

  @override
  String get coreTourSoundsKinds => 'Snorken, en hoste, et par ord i søvne.';

  @override
  String get coreTourEachLands =>
      'Hver lyd lander på din nat, på sit tidspunkt.';

  @override
  String get coreTourBreathing => 'Vejrtrækning, bevægelse';

  @override
  String get coreTourStages => 'Faser';

  @override
  String get coreTapToSkip => 'Tryk for at springe over';

  @override
  String get coreTourNightTitle => 'Fredag nat';

  @override
  String get coreTourScoreWord => 'God';

  @override
  String get coreTourSource => 'Telefon · faser anslået';

  @override
  String get coreTourHowWeMeasure => 'Sådan måler vi';

  @override
  String coreTourInBed(String duration) {
    return '$duration i sengen';
  }

  @override
  String coreClips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count klip',
      one: '1 klip',
    );
    return '$_temp0';
  }

  @override
  String get coreTourTimeAsleep => 'Tid i søvn';

  @override
  String get coreTourFellAsleepIn => 'Faldt i søvn på';

  @override
  String get coreTourEfficiency => 'Effektivitet';

  @override
  String get coreTourWokeUp => 'Vågnede';

  @override
  String coreTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gange',
      one: '1 gang',
    );
    return '$_temp0';
  }

  @override
  String get coreSkip => 'Spring over';

  @override
  String get coreAllSounds => 'Alle lyde';

  @override
  String get coreOrbCloseLevel => 'Luk lydstyrken';

  @override
  String get coreOrbSetLevel => 'Indstil lydstyrken';

  @override
  String coreOrbDownloading(String name) {
    return '$name, downloader';
  }

  @override
  String coreOrbInMix(String name) {
    return '$name, i dit mix';
  }

  @override
  String coreOrbNotInMix(String name) {
    return '$name, ikke i dit mix';
  }

  @override
  String coreOrbVolume(String name) {
    return '$name, lydstyrke';
  }

  @override
  String get coreHowOften => 'Hvor tit';

  @override
  String coreHowOftenOf(int n, int count) {
    return 'Hvor tit, $n af $count';
  }

  @override
  String get feedbackTitle => 'Hjælp og feedback';

  @override
  String get feedbackMessage => 'Besked';

  @override
  String get feedbackMessageHint =>
      'Fortæl os, hvad der skete, eller hvad du ønsker dig…';

  @override
  String get feedbackEmail => 'E-mail til vores svar';

  @override
  String get feedbackNote =>
      'Vi tilføjer din appversion, enhed og dit konto-id, så vi kan hjælpe hurtigere.';

  @override
  String get feedbackSend => 'Send';

  @override
  String get feedbackSent => 'Tak! Din besked er på vej.';

  @override
  String get feedbackFailed => 'Din besked kunne ikke sendes. Prøv igen.';

  @override
  String get feedbackOffline => 'Ingen internetforbindelse';

  @override
  String get feedbackEmptyMessage => 'Skriv en besked først';

  @override
  String get feedbackBadEmail =>
      'Indtast en gyldig e-mail, eller lad feltet stå tomt';

  @override
  String get feedbackEmailHint => 'dig@eksempel.dk';

  @override
  String formatMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String formatHours(int hours) {
    return '$hours t';
  }

  @override
  String formatHoursMinutes(int hours, int minutes) {
    return '$hours t $minutes min';
  }

  @override
  String get gateUpdateRequiredTitle => 'Tid til at opdatere';

  @override
  String get gateUpdateRequiredMessage =>
      'Denne version af GoodNight understøttes ikke længere. Opdater for at blive ved med at måle dine nætter.';

  @override
  String get gateUpdate => 'Opdater';

  @override
  String get gateMaintenanceTitle => 'Nede pga. vedligeholdelse';

  @override
  String get gateMaintenanceMessage =>
      'Vi laver nogle forbedringer. Prøv igen om lidt.';

  @override
  String get gateTryAgain => 'Prøv igen';

  @override
  String get gateChecking => 'Tjekker';

  @override
  String get gateUpdateAvailableTitle => 'En ny version er klar';

  @override
  String get gateUpdateAvailableMessage =>
      'Opdater GoodNight for at få de nyeste rettelser og forbedringer.';

  @override
  String get gateLater => 'Senere';

  @override
  String get hapticsNotSaved => 'Haptik kunne ikke gemmes.';

  @override
  String get hapticsTitle => 'Haptik';

  @override
  String get hapticsSubtitle => 'Små vibrationer i vigtige øjeblikke';

  @override
  String healthNotReached(String source) {
    return 'Kunne ikke få forbindelse til $source.';
  }

  @override
  String get healthRowSubtitle => 'Nætter fra dit ur';

  @override
  String get healthNotInstalled => 'Ikke installeret';

  @override
  String get healthOff => 'Fra';

  @override
  String get healthNoData => 'Ingen data endnu';

  @override
  String get healthReading => 'Læser';

  @override
  String get healthOpenHealthApp => 'Åbn appen Sundhed';

  @override
  String get healthOpenHealthConnect => 'Åbn Health Connect';

  @override
  String get healthReadsSleep => 'Søvn og søvnfaser';

  @override
  String get healthReadsHeart => 'Puls og HRV';

  @override
  String get healthReadsBreathing => 'Vejrtrækningsfrekvens og iltmætning';

  @override
  String get healthReadsTemperature => 'Håndledstemperatur';

  @override
  String get healthReadsActivity => 'Skridt og træning';

  @override
  String get healthOnlyReadsHealth =>
      'GoodNight læser kun. Den skriver aldrig til Sundhed.';

  @override
  String get healthOnlyReadsHealthConnect =>
      'GoodNight læser kun. Den skriver aldrig til Health Connect.';

  @override
  String get healthConnectNotInstalled =>
      'Health Connect er ikke på denne telefon endnu.';

  @override
  String get healthGetHealthConnect => 'Hent Health Connect';

  @override
  String get healthNothingFromHealth =>
      'Der er ikke kommet noget fra Sundhed endnu.';

  @override
  String get healthNothingFromHealthConnect =>
      'Der er ikke kommet noget fra Health Connect endnu.';

  @override
  String get healthNoDataIos =>
      'iOS fortæller ikke apps, hvad du har tilladt. Hvis du har tilladt søvn, dukker dit urs næste nat op her om morgenen. Hvis intet kommer, så slå GoodNight til i appen Sundhed.';

  @override
  String get healthNoDataAndroid =>
      'Hvis dit urs app skriver søvn til Health Connect, dukker dens næste nat op her om morgenen.';

  @override
  String get healthOffMessage =>
      'Nætter fra dit ur kommer ind hver morgen med deres faser, og med dem:';

  @override
  String healthConnect(String source) {
    return 'Forbind $source';
  }

  @override
  String get healthIosAsksNext => 'iOS spørger derefter.';

  @override
  String get healthHealthConnectAsksNext => 'Health Connect spørger derefter.';

  @override
  String healthLastNight(String source) {
    return 'Sidste nat fra $source.';
  }

  @override
  String healthLastNightReadAt(String source, String time) {
    return 'Sidste nat fra $source, læst kl. $time.';
  }

  @override
  String get insightsTitle => 'Indsigt';

  @override
  String get insightsFailedTitle => 'Dine nætter kunne ikke åbnes';

  @override
  String get insightsFailedMessage => 'Noget gik galt på denne telefon.';

  @override
  String get insightsTryAgain => 'Prøv igen';

  @override
  String get insightsWeek => 'Uge';

  @override
  String get insightsMonth => 'Måned';

  @override
  String get insightsPreviousWeek => 'Forrige uge';

  @override
  String get insightsPreviousMonth => 'Forrige måned';

  @override
  String get insightsNextWeek => 'Næste uge';

  @override
  String get insightsNextMonth => 'Næste måned';

  @override
  String insightsPeriodSameMonth(int firstDay, String last) {
    return '$firstDay. – $last';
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
      other: '$count nætter',
      one: '1 nat',
    );
    return '$_temp0';
  }

  @override
  String insightsPeriodNightsAgainst(int count, String period) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nætter',
      one: '1 nat',
    );
    return '$_temp0 · mod $period';
  }

  @override
  String insightsNightsToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tre nætter mere',
      one: 'Én nat mere',
      two: 'To nætter mere',
    );
    return '$_temp0';
  }

  @override
  String insightsFewNightsWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kun $count nætter denne uge',
      one: 'Kun 1 nat denne uge',
      zero: 'Ingen nætter denne uge',
    );
    return '$_temp0';
  }

  @override
  String insightsFewNightsMonth(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kun $count nætter denne måned',
      one: 'Kun 1 nat denne måned',
      zero: 'Ingen nætter denne måned',
    );
    return '$_temp0';
  }

  @override
  String get insightsFirstWeekMessage =>
      'Din første uge vises her efter tre nætter.';

  @override
  String get insightsFirstMonthMessage =>
      'Din første måned vises her efter tre nætter.';

  @override
  String get insightsWeekNeedsNights =>
      'En uge skal have tre nætter, før den vises.';

  @override
  String get insightsMonthNeedsNights =>
      'En måned skal have tre nætter, før den vises.';

  @override
  String get insightsScore => 'Score';

  @override
  String get insightsAverage => 'gennemsnit';

  @override
  String get insightsTimeAsleep => 'Tid i søvn';

  @override
  String get insightsScoreSemantic => 'Score pr. nat';

  @override
  String insightsScoreSemanticAverage(int average) {
    return 'Score pr. nat, gennemsnit $average';
  }

  @override
  String get insightsTimeAsleepSemantic => 'Tid i søvn pr. nat mod dit mål';

  @override
  String get insightsScoreSameWeek => 'Samme som ugen før';

  @override
  String get insightsScoreSameMonth => 'Samme som måneden før';

  @override
  String insightsScoreChangeWeek(String change) {
    return '$change mod ugen før';
  }

  @override
  String insightsScoreChangeMonth(String change) {
    return '$change mod måneden før';
  }

  @override
  String get insightsGoalExact => 'præcis dit mål';

  @override
  String insightsGoalUnder(String distance, String goal) {
    return '$distance under dit mål på $goal';
  }

  @override
  String insightsGoalOver(String distance, String goal) {
    return '$distance over dit mål på $goal';
  }

  @override
  String insightsGoalReached(int reached, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nætter',
      one: '1 nat',
    );
    return '$reached af $_temp0 nåede dit mål.';
  }

  @override
  String get insightsBedAndWake => 'Seng og vågen';

  @override
  String insightsTargets(String bed, String wake) {
    return 'mål $bed – $wake';
  }

  @override
  String insightsClockRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get insightsOnAverage => 'i gennemsnit';

  @override
  String insightsBedWakeSemantic(String bed, String wake) {
    return 'Senge- og vågnetider pr. nat, i gennemsnit $bed til $wake';
  }

  @override
  String get insightsSunTitle => 'Seng, vågen og solen';

  @override
  String insightsDaylightLength(String length) {
    return 'Dagslys $length';
  }

  @override
  String insightsSunSemantic(String sunset, String sunrise) {
    return 'Senge- og vågnetider pr. nat mod dagslys, solnedgang $sunset, solopgang $sunrise';
  }

  @override
  String get insightsAsleep => 'I søvn';

  @override
  String get insightsDaylight => 'Dagslys';

  @override
  String get insightsWakeAroundSunrise => 'Du vågner omkring solopgang.';

  @override
  String insightsWakeBeforeSunrise(String duration) {
    return 'Du vågner cirka $duration før solopgang.';
  }

  @override
  String insightsWakeAfterSunrise(String duration) {
    return 'Du vågner cirka $duration efter solopgang.';
  }

  @override
  String insightsDaysAsLong(String day) {
    return 'Dagene er lige så lange som den $day.';
  }

  @override
  String insightsDaysShorter(String duration, String day) {
    return 'Dagene er $duration kortere end den $day.';
  }

  @override
  String insightsDaysLonger(String duration, String day) {
    return 'Dagene er $duration længere end den $day.';
  }

  @override
  String insightsDayInYear(String day, int year) {
    return '$day $year';
  }

  @override
  String get insightsRegularity => 'Regelmæssighed';

  @override
  String get insightsBedSpread => 'Spredning i sengetid';

  @override
  String get insightsWakeSpread => 'Spredning i vågnetid';

  @override
  String insightsSpreadValue(String duration) {
    return '± $duration';
  }

  @override
  String get insightsSpreadSame => 'Lige så stabil som før';

  @override
  String insightsSpreadSteadier(String duration) {
    return '$duration mere stabil';
  }

  @override
  String insightsSpreadLessSteady(String duration) {
    return '$duration mindre stabil';
  }

  @override
  String get insightsSpreadNote =>
      'Hvor langt en nat afviger fra din gennemsnitlige tid, på en almindelig nat.';

  @override
  String get insightsStages => 'Faser';

  @override
  String insightsStagesNote(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nætter',
      one: '1 nat',
    );
    return '$_temp0 · gennemsnitlig nat';
  }

  @override
  String get insightsSleepDebt => 'Søvnunderskud';

  @override
  String get insightsDebtLastDays => 'seneste 14 dage';

  @override
  String get insightsDebtOverLastDays => 'over de seneste 14 dage';

  @override
  String get insightsDebtOverTheseDays => 'over disse 14 dage';

  @override
  String insightsDebtSemanticLastDays(String debt) {
    return 'Søvnunderskud over de seneste 14 dage: $debt';
  }

  @override
  String insightsDebtSemanticPeriod(String period, String debt) {
    return 'Søvnunderskud over $period: $debt';
  }

  @override
  String insightsDebtNote(String goal) {
    return 'Hver nat under $goal lægger til; hver nat over betaler lidt tilbage.';
  }

  @override
  String get insightsFactors => 'Faktorer';

  @override
  String get insightsLast90Days => 'seneste 90 dage';

  @override
  String get insightsFactorsWaiting =>
      'En faktor vises, når den har 5 nætter med og 5 uden inden for de seneste 90 dage.';

  @override
  String get insightsFactorsIntro =>
      'Dine nætter med hver faktor mod dine nætter uden. Ikke en årsag, kun hvad der skete.';

  @override
  String get insightsFactorBarsScore =>
      'Søjler: score på de nætter mod nætter uden. Tryk på en for at læse den.';

  @override
  String get insightsFactorBarsTimeAsleep =>
      'Søjler: minutter i søvn på de nætter mod nætter uden. Tryk på en for at læse den.';

  @override
  String get insightsFactorActiveDay => 'Aktiv dag';

  @override
  String get insightsFactorWorkout => 'Træning';

  @override
  String get insightsFactorLateWorkout => 'Sen træning';

  @override
  String get insightsTagCaffeineLate => 'Sen koffein';

  @override
  String get insightsTagAlcohol => 'Alkohol';

  @override
  String get insightsTagLateMeal => 'Sent måltid';

  @override
  String get insightsTagExercise => 'Motion';

  @override
  String get insightsTagStress => 'Stress';

  @override
  String get insightsTagScreenInBed => 'Skærm i sengen';

  @override
  String get insightsTagNap => 'Lur';

  @override
  String get insightsTagUnwell => 'Utilpas';

  @override
  String get insightsTagInSentenceCaffeineLate => 'sen koffein';

  @override
  String get insightsTagInSentenceAlcohol => 'alkohol';

  @override
  String get insightsTagInSentenceLateMeal => 'sent måltid';

  @override
  String get insightsTagInSentenceExercise => 'motion';

  @override
  String get insightsTagInSentenceStress => 'stress';

  @override
  String get insightsTagInSentenceScreenInBed => 'skærm i sengen';

  @override
  String get insightsTagInSentenceNap => 'lur';

  @override
  String get insightsTagInSentenceUnwell => 'utilpas';

  @override
  String get insightsNightsWithCaffeineLate => 'med sen koffein';

  @override
  String get insightsNightsWithAlcohol => 'med alkohol';

  @override
  String get insightsNightsWithLateMeal => 'med et sent måltid';

  @override
  String get insightsNightsWithExercise => 'med motion';

  @override
  String get insightsNightsWithStress => 'med stress';

  @override
  String get insightsNightsWithScreenInBed => 'med skærm i sengen';

  @override
  String get insightsNightsAfterNap => 'efter en lur';

  @override
  String get insightsNightsWhenUnwell => 'hvor du følte dig utilpas';

  @override
  String get insightsNightsAfterActiveDay => 'efter en aktiv dag';

  @override
  String get insightsNightsAfterWorkout => 'efter en træning';

  @override
  String get insightsNightsAfterLateWorkout => 'efter en sen træning';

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
      other: 'de $count nætter',
      one: 'den ene nat',
    );
    String _temp1 = intl.Intl.selectLogic(score, {
      'lower': 'var din score $points lavere',
      'higher': 'var din score $points højere',
      'other': 'var din score den samme',
    });
    String _temp2 = intl.Intl.selectLogic(slept, {
      'less': 'du sov $duration mindre',
      'more': 'du sov $duration mere',
      'other': 'du sov lige så længe',
    });
    return 'På $_temp0 $nights $_temp1, og $_temp2.';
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
      other: 'de $count nætter',
      one: 'den ene nat',
    );
    String _temp1 = intl.Intl.selectLogic(score, {
      'lower': 'var din score $points lavere',
      'higher': 'var din score $points højere',
      'other': 'var din score den samme',
    });
    String _temp2 = intl.Intl.selectLogic(slept, {
      'less': 'du sov $duration mindre',
      'more': 'du sov $duration mere',
      'other': 'du sov lige så længe',
    });
    return 'Fra $source. På $_temp0 $nights $_temp1, og $_temp2.';
  }

  @override
  String insightsFactorProgressWith(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total nætter',
      one: '1 nat',
    );
    return '$count af $_temp0 med';
  }

  @override
  String insightsFactorProgressWithout(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total nætter',
      one: '1 nat',
    );
    return '$count af $_temp0 uden';
  }

  @override
  String insightsGatheringOne(String first) {
    return '$first samler stadig nætter.';
  }

  @override
  String insightsGatheringTwo(String first, String second) {
    return '$first og $second samler stadig nætter.';
  }

  @override
  String insightsGatheringMore(String first, String second, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mærker mere',
      one: '1 mærke mere',
    );
    return '$first, $second og $_temp0 samler stadig nætter.';
  }

  @override
  String get journalTitle => 'Dagbog';

  @override
  String get journalAddNight => 'Tilføj nat';

  @override
  String get journalDeleteFailed => 'Natten kunne ikke slettes. Prøv igen.';

  @override
  String get journalLoadFailedTitle => 'Dine nætter kunne ikke åbnes';

  @override
  String get journalLoadFailedMessage => 'Noget gik galt på denne telefon.';

  @override
  String get journalTryAgain => 'Prøv igen';

  @override
  String get journalEmptyTitle => 'Ingen nætter endnu';

  @override
  String get journalEmptyMessage => 'Dine nætter samles her, én hver morgen.';

  @override
  String journalMonthAverages(int score, String duration) {
    return 'Gns. $score · $duration';
  }

  @override
  String get journalDelete => 'Slet';

  @override
  String get journalManual => 'Manuel';

  @override
  String get journalEditNight => 'Redigér nat';

  @override
  String get journalAddNightMessage =>
      'Senge- og vågnetid giver en delvis score.';

  @override
  String get journalEditNightMessage => 'Tilføjet af dig · delvis score';

  @override
  String get journalSave => 'Gem';

  @override
  String get journalDeleteNight => 'Slet nat';

  @override
  String get journalWakeNotAfterBed => 'Vågnetiden skal ligge efter sengetiden';

  @override
  String journalTooLong(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'En nat kan højst vare $hours timer',
      one: 'En nat kan højst vare 1 time',
    );
    return '$_temp0';
  }

  @override
  String get journalInFuture => 'Denne nat er ikke slut endnu';

  @override
  String get journalWokeUpOn => 'Vågnede den';

  @override
  String journalDayTaken(String day) {
    return 'Du har allerede en nat den $day';
  }

  @override
  String get journalOpenIt => 'Åbn den';

  @override
  String get journalBedTime => 'Sengetid';

  @override
  String get journalWakeTime => 'Vågnetid';

  @override
  String journalInBed(String duration) {
    return '$duration i sengen';
  }

  @override
  String get journalSaveFailed => 'Natten kunne ikke gemmes. Prøv igen.';

  @override
  String get journalWokeUpOnMessage => 'Natten hører til den dag, du vågnede.';

  @override
  String get journalDone => 'Færdig';

  @override
  String get journalToday => 'I dag';

  @override
  String get journalYesterday => 'I går';

  @override
  String get languageTitle => 'Sprog';

  @override
  String get languagePhone => 'Telefonens sprog';

  @override
  String languagePhoneNow(String language) {
    return 'Telefonens sprog ($language)';
  }

  @override
  String get languageSaveFailed => 'Sproget kunne ikke gemmes.';

  @override
  String get nightTagCaffeineLate => 'Sen koffein';

  @override
  String get nightTagAlcohol => 'Alkohol';

  @override
  String get nightTagLateMeal => 'Sent måltid';

  @override
  String get nightTagExercise => 'Motion';

  @override
  String get nightTagStress => 'Stress';

  @override
  String get nightTagScreenInBed => 'Skærm i sengen';

  @override
  String get nightTagNap => 'Lur';

  @override
  String get nightTagUnwell => 'Utilpas';

  @override
  String get nightTargetsReadFailed => 'Dine søvnmål kunne ikke læses.';

  @override
  String get nightTargetsSaveFailed => 'Dine søvnmål kunne ikke gemmes.';

  @override
  String get nightSettingsSection => 'Søvn';

  @override
  String get nightSleepGoal => 'Søvnmål';

  @override
  String get nightWakeUpBy => 'Vågn senest';

  @override
  String nightWakeOutOfRange(String earliest, String latest) {
    return 'Vågnetiden skal være mellem $earliest og $latest.';
  }

  @override
  String nightGoalTooLong(String longest) {
    return 'Søvnmålet kan højst være $longest.';
  }

  @override
  String get nightBed => 'Sengetid';

  @override
  String get nightBedSubtitle => 'Ud fra dit mål og smarte vindue';

  @override
  String get nightSave => 'Gem';

  @override
  String nightActivityWakeUpBy(String time) {
    return 'Vågn senest $time';
  }

  @override
  String nightActivitySmartFrom(String time) {
    return 'Smart fra $time';
  }

  @override
  String get nightActivitySnoozed => 'Snoozet';

  @override
  String nightActivityRingsAgainAt(String time) {
    return 'Ringer igen kl. $time';
  }

  @override
  String get nightActivityGoodMorning => 'Godmorgen';

  @override
  String nightActivityWakeUpByRangAt(String wake, String rang) {
    return 'Vågn senest $wake · ringede kl. $rang';
  }

  @override
  String get nightActivityTapToEnd => 'Tryk for at afslutte din nat';

  @override
  String nightActivitySnooze(String duration) {
    return 'Snooze $duration';
  }

  @override
  String get nightActivityStop => 'Stop';

  @override
  String get onboardingContinue => 'Fortsæt';

  @override
  String get onboardingNotNow => 'Ikke nu';

  @override
  String get onboardingTryAgain => 'Prøv igen';

  @override
  String get onboardingSave => 'Gem';

  @override
  String get onboardingBack => 'Tilbage';

  @override
  String get onboardingHaveAccount => 'Jeg har allerede en konto';

  @override
  String onboardingSystemAsksNext(String system) {
    return '$system spørger derefter.';
  }

  @override
  String get onboardingStoreAppleHealth => 'Apple Health';

  @override
  String get onboardingStoreHealthApp => 'Sundhed';

  @override
  String get onboardingStoreHealthConnect => 'Health Connect';

  @override
  String get onboardingFinishSignInFailed => 'Login kunne ikke gøres færdigt.';

  @override
  String get onboardingWelcomeTitle => 'Søvn, blidt målt';

  @override
  String get onboardingWelcomeBody =>
      'Puff lærer dine nætter at kende sammen med dig. Et par spørgsmål, og du starter i nat.';

  @override
  String get onboardingWelcomeStart => 'Kom i gang';

  @override
  String get onboardingReasonsTitle => 'Hvad bringer dig hertil?';

  @override
  String get onboardingReasonsSubtitle =>
      'Vælg alt, der passer. Din plan formes efter det.';

  @override
  String get onboardingReasonFallingAsleep => 'At falde i søvn';

  @override
  String get onboardingReasonSleepingThrough => 'At sove natten igennem';

  @override
  String get onboardingReasonWakingRested => 'At vågne udhvilet';

  @override
  String get onboardingReasonUnderstandingSleep => 'At forstå min søvn';

  @override
  String get onboardingReasonSnoring => 'Snorken';

  @override
  String get onboardingFactorsTitle => 'Hvad påvirker din søvn?';

  @override
  String get onboardingFactorsSubtitle =>
      'Vælg dem, der passer. Dine tips, og hvad Puff lytter efter, starter her.';

  @override
  String get onboardingFactorStress => 'Stress';

  @override
  String get onboardingFactorSnoring => 'Snorken';

  @override
  String get onboardingFactorLateScreens => 'Skærme sent';

  @override
  String get onboardingFactorIrregularSchedule => 'Uregelmæssig rytme';

  @override
  String get onboardingFactorRacingThoughts => 'Tankemylder';

  @override
  String get onboardingFactorTemperature => 'Temperatur';

  @override
  String get onboardingFactorPartner => 'Partner';

  @override
  String get onboardingFactorChildren => 'Børn';

  @override
  String get onboardingFactorPet => 'Kæledyr';

  @override
  String get onboardingFactorNoise => 'Støj';

  @override
  String get onboardingFactorBathroomBreaks => 'Toiletbesøg';

  @override
  String get onboardingFactorCaffeine => 'Koffein';

  @override
  String get onboardingFactorAlcohol => 'Alkohol';

  @override
  String get onboardingSexTitle => 'Hvad er dit køn?';

  @override
  String get onboardingSexSubtitle =>
      'Søvn ændrer sig forskelligt gennem livet. Det her finjusterer kun din indsigt.';

  @override
  String get onboardingSexFemale => 'Kvinde';

  @override
  String get onboardingSexMale => 'Mand';

  @override
  String get onboardingSexNotSaid => 'Vil helst ikke sige det';

  @override
  String get onboardingAgeTitle => 'Hvor gammel er du?';

  @override
  String get onboardingAgeSubtitle =>
      'Hvor meget søvn du har brug for, ændrer sig med alderen.';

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
  String get onboardingAgeNotSaid => 'Vil helst ikke sige det';

  @override
  String get onboardingConsentTitle => 'Dine søvndata';

  @override
  String get onboardingConsentProcessTitle => 'Hvad vi behandler';

  @override
  String onboardingConsentProcessBody(String store) {
    return 'Hvordan du bevæger dig, og hvordan dit værelse lyder om natten, dine svar og, hvis du tillader det, $store.';
  }

  @override
  String get onboardingConsentWhereTitle => 'Hvor det ender';

  @override
  String get onboardingConsentWhereBody =>
      'Hver nat sikkerhedskopieres til din konto og hjælper med at træne GoodNights søvnmodel. Træningen får også korte optagelser af nattens lyde, selv hvis du slår “Gem klip” fra, og tekniske noter, for eksempel hvornår appen var åben eller afspillede en lyd, afbrydelser som opkald og din telefons lydstyrke.';

  @override
  String get onboardingConsentAnalyticsTitle =>
      'Brugs- og nedbrudsrapporter er slået til';

  @override
  String onboardingConsentAnalyticsBody(String store) {
    return 'Knyttet til et tilfældigt id, ikke dit navn. Når du accepterer, kommer resultaterne af de nætter, telefonen måler, og hver nats kilde med, aldrig værdier fra $store eller optagelser. Slå dem fra i Indstillinger.';
  }

  @override
  String get onboardingConsentAgree => 'Acceptér og fortsæt';

  @override
  String get onboardingConsentPolicy => 'Læs privatlivspolitikken';

  @override
  String get onboardingConsentReadOn => 'Læs videre';

  @override
  String get onboardingConsentNotReady =>
      'Ikke klar? Dine svar bliver på denne telefon, indtil du accepterer.';

  @override
  String get onboardingConsentFailed =>
      'Dit samtykke kunne ikke gemmes. Prøv igen.';

  @override
  String get onboardingHealthPastTitle => 'Dine tidligere nætter';

  @override
  String onboardingHealthPastBody(String store) {
    return 'GoodNight læser de nætter, $store allerede har, så din plan starter ud fra dem.';
  }

  @override
  String get onboardingHealthStagesTitle => 'Faser fra dit ur';

  @override
  String get onboardingHealthStagesBodyApple =>
      'Sov med et Apple Watch, så kommer dets faser og puls med.';

  @override
  String get onboardingHealthStagesBodyAndroid =>
      'Sov med et ur eller armbånd, så kommer dets faser og puls med.';

  @override
  String get onboardingHealthReadOnlyTitle => 'Kun læsning';

  @override
  String get onboardingHealthReadOnlyBody =>
      'Intet ur? GoodNight virker også uden.';

  @override
  String onboardingHealthAllow(String store) {
    return 'Tillad $store';
  }

  @override
  String get onboardingSleepSoFarTitle => 'Din søvn indtil nu';

  @override
  String onboardingSleepSoFarSubtitle(String store) {
    return 'Fra $store. Tryk på et tidspunkt for at ændre det.';
  }

  @override
  String get onboardingSleepSoFarConfirm => 'Det ser rigtigt ud';

  @override
  String get onboardingUsualSleepTitle => 'Hvornår sover du normalt?';

  @override
  String get onboardingUsualSleepSubtitle => 'Du kan altid ændre dem.';

  @override
  String onboardingNoHistory(String store) {
    return 'Ingen søvnhistorik fra $store endnu, så start ud fra dine normale tider.';
  }

  @override
  String get onboardingBedTime => 'Sengetid';

  @override
  String get onboardingWakeTime => 'Vågnetid';

  @override
  String onboardingGoalLine(String goal) {
    return '$goal søvn · dit mål';
  }

  @override
  String get onboardingGoalNote => 'Du kan ændre det i Indstillinger.';

  @override
  String onboardingHealthNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dine seneste $count nætter',
      one: 'Din seneste nat',
    );
    return '$_temp0';
  }

  @override
  String onboardingHealthSource(String store, String source) {
    return '$store · $source';
  }

  @override
  String get onboardingInBedOnAverage => 'i sengen i gennemsnit';

  @override
  String get onboardingUsualBedTime => 'Normal sengetid';

  @override
  String get onboardingUsualWakeTime => 'Normal vågnetid';

  @override
  String onboardingChartNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Seneste $count nætter',
      one: 'Seneste nat',
    );
    return '$_temp0';
  }

  @override
  String onboardingChartSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Senge- og vågnetider for de seneste $count nætter',
      one: 'Senge- og vågnetider for den seneste nat',
    );
    return '$_temp0';
  }

  @override
  String onboardingHealthSays(String time) {
    return 'Sundhed siger $time. Vælg det, der føles rigtigt.';
  }

  @override
  String onboardingTimeSemantics(String label, String time) {
    return '$label, $time';
  }

  @override
  String get onboardingWatchTitle => 'Sover du med et ur?';

  @override
  String onboardingWatchSubtitle(String store) {
    return 'GoodNight læser det fra $store.';
  }

  @override
  String get onboardingWatchPhoneOnly => 'Nej, kun min telefon';

  @override
  String get onboardingWatchApple => 'Apple Watch';

  @override
  String get onboardingWatchOther => 'Et andet ur eller armbånd';

  @override
  String get onboardingWatchAny => 'Et ur eller armbånd';

  @override
  String get onboardingWatchNote =>
      'Med et ur kommer faserne fra det og lydene fra telefonen.';

  @override
  String get onboardingTourMorningTitle =>
      'Hver morgen en hurtig genafspilning';

  @override
  String get onboardingTourMorningBody =>
      'Din nat afspilles på få sekunder, og så falder rapporten på plads.';

  @override
  String get onboardingListeningFailed => 'Kunne ikke lytte til dit værelse.';

  @override
  String get onboardingListeningTitle => 'Lad os lytte til dit værelse';

  @override
  String get onboardingListeningTryIt =>
      'Prøv nu: sig noget, eller klap. Se niveauet stige.';

  @override
  String get onboardingListeningAllow => 'Tillad mikrofon';

  @override
  String get onboardingListeningRefusedTitle =>
      'Puff kan ikke høre dit værelse';

  @override
  String get onboardingListeningRefusedBody =>
      'Uden mikrofonen kan telefonen ikke høre dine nætter. Du kan tillade den senere i Indstillinger.';

  @override
  String get onboardingListeningPrompt => 'Host, tal, eller lav en lyd.';

  @override
  String get onboardingRoomLevelUnknown => 'Lydniveau i værelset ukendt';

  @override
  String onboardingRoomLevel(int level) {
    String _temp0 = intl.Intl.pluralLogic(
      level,
      locale: localeName,
      other: 'Lydniveau i værelset $level decibel',
      one: 'Lydniveau i værelset 1 decibel',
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
  String get onboardingOpenSettings => 'Åbn Indstillinger';

  @override
  String onboardingRoomRests(int level) {
    return 'Dit værelse ligger på $level dB i ro';
  }

  @override
  String get onboardingRoomRestsNote =>
      'Om natten noterer Puff, hvad der stiger over det.';

  @override
  String get onboardingAlarmSaveFailed => 'Din alarm kunne ikke gemmes.';

  @override
  String get onboardingWakeUpBy => 'Vågn senest';

  @override
  String onboardingWakeUpBySemantics(String time) {
    return 'Vågn senest $time';
  }

  @override
  String get onboardingWindowOff => 'Fra';

  @override
  String onboardingAlarmAtWake(String wake) {
    return 'Kl. $wake, selv i dyb søvn.';
  }

  @override
  String onboardingAlarmBetween(String from, String wake) {
    return 'Mellem $from og $wake, i dit letteste øjeblik.';
  }

  @override
  String onboardingBedStays(String bed, String goal) {
    return 'Sengetiden bliver $bed for dine $goal.';
  }

  @override
  String onboardingBedMoves(String bed, String goal) {
    return 'Sengetiden flyttes til $bed, så du stadig får $goal.';
  }

  @override
  String onboardingNeverAfter(String wake) {
    return 'Aldrig efter $wake.';
  }

  @override
  String get onboardingSetAlarm => 'Indstil alarm';

  @override
  String get onboardingWakeSheetMessage =>
      'Smart vækning kan ringe tidligere, aldrig senere.';

  @override
  String onboardingWakeOutOfRange(String earliest, String latest) {
    return 'Vågnetiden skal være mellem $earliest og $latest.';
  }

  @override
  String onboardingBedOutOfRange(String earliest, String latest) {
    return 'Sengetiden skal være mellem $earliest og $latest.';
  }

  @override
  String get onboardingFirstMixTitle => 'Det er det, der har spillet.';

  @override
  String get onboardingFirstMixBody =>
      'Gør det til dit: træk en lyd ind eller ud, tryk på den for at indstille lydstyrken. Du hører det med det samme, og det gemmes som dit første mix.';

  @override
  String get onboardingNudgeOff => 'Påmindelse ved sengetid fra';

  @override
  String get onboardingNudgeTitle => 'Et lille puf før sengetid';

  @override
  String onboardingNudgeNoteTitle(String time) {
    return 'En stille besked kl. $time';
  }

  @override
  String onboardingNudgeLeadHalfHour(String bed) {
    return 'En halv time før din sengetid kl. $bed.';
  }

  @override
  String onboardingNudgeLeadHour(String bed) {
    return 'En time før din sengetid kl. $bed.';
  }

  @override
  String onboardingNudgeLeadMinutes(int minutes, String bed) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutter før din sengetid kl. $bed.',
      one: '1 minut før din sengetid kl. $bed.',
    );
    return '$_temp0';
  }

  @override
  String get onboardingNudgeOnlyTitle => 'Kun denne ene';

  @override
  String get onboardingNudgeOnlyBody =>
      'Ingen nyheder og ingen tilbud. Kun den påmindelse, du indstiller.';

  @override
  String get onboardingNudgeChangeTitle => 'Du bestemmer';

  @override
  String get onboardingNudgeChangeBody =>
      'Flyt den, eller slå den fra når som helst i Indstillinger.';

  @override
  String get onboardingNudgeAllow => 'Tillad notifikationer';

  @override
  String get onboardingNudgeDeclined =>
      'Ingen påmindelse for nu. Slå den til når som helst under Indstillinger › Notifikationer.';

  @override
  String get onboardingNudgeOffTitle => 'Notifikationer er slået fra';

  @override
  String onboardingNudgeOffBody(String system, String time) {
    return 'Du slog dem fra ved alarmen. Slå dem til i $system-indstillinger, så kommer påmindelsen kl. $time.';
  }

  @override
  String get onboardingNudgeTurnOn => 'Slå til';

  @override
  String get onboardingLocationRealTitle => 'Den rigtige himmel';

  @override
  String get onboardingLocationRealBody =>
      'Nattens scene går ned med din solnedgang og vågner med din solopgang.';

  @override
  String get onboardingLocationMorningTitle => 'Morgenlys';

  @override
  String get onboardingLocationMorningBody =>
      'Hver morgen fortæller, hvornår solen er oppe, så du kan fange dagslyset tidligt.';

  @override
  String get onboardingLocationSeasonsTitle => 'Dine årstider';

  @override
  String get onboardingLocationSeasonsBody =>
      'Indsigt viser længden af dine dage ved siden af din søvn.';

  @override
  String get onboardingLocationFromZone => 'Ud fra din tidszone';

  @override
  String get onboardingLocationTitle => 'Din egen himmel';

  @override
  String get onboardingLocationAllow => 'Tillad placering';

  @override
  String onboardingLocationPrivacy(String system) {
    return 'Kun omtrent hvor du er, og det bliver på denne telefon. $system spørger derefter.';
  }

  @override
  String get onboardingLocationRefused =>
      'Det går også. Indstillinger › Soltider kan bruge din placering senere.';

  @override
  String onboardingLocationRefusedCity(String city) {
    return 'Det går også. Solopgang og solnedgang kommer fra din tidszone, $city. Indstillinger › Soltider kan bruge din placering senere.';
  }

  @override
  String onboardingLocationSkyLabel(String month, String dayLength) {
    return '$month · $dayLength';
  }

  @override
  String get onboardingBuildingTitle => 'Laver din plan';

  @override
  String get onboardingBuildingBody => 'Ud fra dine svar, et trin ad gangen.';

  @override
  String get onboardingSeeMyPlan => 'Se min plan';

  @override
  String onboardingPlanTargets(String wake, String goal) {
    return 'Vågn $wake, $goal søvn';
  }

  @override
  String onboardingPlanTargetsResult(String bed, String lightsOut) {
    return 'i seng kl. $bed, lyset slukket senest $lightsOut';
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
      other: '$count mere',
      one: '1 mere',
    );
    return '$first, $second, $third og $_temp0';
  }

  @override
  String onboardingPlanConcernsResult(int count, String countWord) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'din rapport holder øje med alle $countWord',
      one: 'din rapport holder øje med det',
      two: 'din rapport holder øje med begge',
    );
    return '$_temp0';
  }

  @override
  String onboardingPlanCountWord(String count) {
    String _temp0 = intl.Intl.selectLogic(count, {
      '3': 'tre',
      '4': 'fire',
      '5': 'fem',
      '6': 'seks',
      '7': 'syv',
      '8': 'otte',
      '9': 'ni',
      '10': 'ti',
      'other': '$count',
    });
    return '$_temp0';
  }

  @override
  String onboardingPlanRoomResult(int level) {
    return 'Puff noterer lyde over $level dB';
  }

  @override
  String onboardingPlanWatch(int count, String source) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$source, seneste $count nætter',
      one: '$source, seneste nat',
    );
    return '$_temp0';
  }

  @override
  String onboardingPlanWatchAverage(String asleep) {
    return '$asleep i gennemsnit';
  }

  @override
  String onboardingPlanWatchAverageGain(String asleep, String gain) {
    return '$asleep i gennemsnit · $gain at hente';
  }

  @override
  String onboardingPlanSunrise(String time) {
    return 'Solopgang $time, hvor du er';
  }

  @override
  String onboardingPlanSmartWindow(String from, String wake) {
    return 'smart vindue $from – $wake';
  }

  @override
  String onboardingPlanWakeAt(String wake) {
    return 'vågn kl. $wake';
  }

  @override
  String get onboardingConcernFallingAsleep => 'at falde i søvn';

  @override
  String get onboardingConcernWakingAtNight => 'at vågne om natten';

  @override
  String get onboardingConcernWakingTired => 'at vågne træt';

  @override
  String get onboardingConcernSnoring => 'snorken';

  @override
  String get onboardingConcernUnderstandingSleep => 'at forstå din søvn';

  @override
  String get onboardingConcernStress => 'stress';

  @override
  String get onboardingConcernLateScreens => 'skærme sent';

  @override
  String get onboardingConcernIrregularSchedule => 'en uregelmæssig rytme';

  @override
  String get onboardingConcernRacingThoughts => 'tankemylder';

  @override
  String get onboardingConcernTemperature => 'temperaturen i dit værelse';

  @override
  String get onboardingConcernPartner => 'en partner';

  @override
  String get onboardingConcernChildren => 'børn';

  @override
  String get onboardingConcernPet => 'et kæledyr';

  @override
  String get onboardingConcernNoise => 'støj';

  @override
  String get onboardingConcernBathroomBreaks => 'toiletbesøg';

  @override
  String get onboardingConcernCaffeine => 'sen koffein';

  @override
  String get onboardingConcernAlcohol => 'alkohol';

  @override
  String get onboardingSummaryChapter => 'KAPITEL 3 · DIN PLAN';

  @override
  String get onboardingSummaryTitle => 'Din plan';

  @override
  String onboardingSummaryReminder(String time) {
    return 'Påmindelse om sengetid kl. $time';
  }

  @override
  String get onboardingStagesApple => 'Faser fra dit Apple Watch';

  @override
  String get onboardingStagesWatch => 'Faser fra dit ur';

  @override
  String get onboardingSoundsPhone => 'Lyde fra telefonen';

  @override
  String get onboardingMovementPhone => 'Bevægelse fra telefonen på madrassen';

  @override
  String get onboardingJournalNights => 'Nætter, du tilføjer i Dagbog';

  @override
  String get onboardingJournalMicOff =>
      'Mikrofonen er slået fra, så telefonen måler ikke';

  @override
  String get onboardingEveryNight => 'Hver nat';

  @override
  String onboardingGoalPerNight(String goal) {
    return '$goal pr. nat';
  }

  @override
  String onboardingSmartFrom(String time) {
    return 'Smart fra $time';
  }

  @override
  String get onboardingSignInFailed => 'Kunne ikke logge ind.';

  @override
  String get onboardingSignInTitle => 'Behold dine nætter';

  @override
  String get onboardingSignInBody =>
      'Dine nætter og dit abonnement bliver på din konto, på denne telefon og den næste.';

  @override
  String get onboardingSignInApple => 'Log ind med Apple';

  @override
  String get onboardingSignInGoogle => 'Fortsæt med Google';

  @override
  String get onboardingSignInEmail => 'Fortsæt med e-mail';

  @override
  String get onboardingSoundsGathering => 'Samler nattens lyde';

  @override
  String get onboardingSoundsOfflineTitle => 'Lydene kræver forbindelse';

  @override
  String get onboardingSoundsFailedTitle => 'Lydene kunne ikke indlæses';

  @override
  String get onboardingSoundsOfflineBody =>
      'GoodNight henter sine natlyde én gang. Derefter spiller de offline.';

  @override
  String get onboardingSoundsFailedBody =>
      'GoodNight prøver selv igen om et øjeblik.';

  @override
  String onboardingTrialTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dine første $count nætter er gratis',
      one: 'Din første nat er gratis',
    );
    return '$_temp0';
  }

  @override
  String get onboardingTrialTonight => 'I nat';

  @override
  String onboardingTrialNight(int night) {
    return 'Nat $night';
  }

  @override
  String get onboardingTrialOpensTitle => 'I nat: alt åbner';

  @override
  String get onboardingTrialOpensLine => 'Du betaler intet i dag.';

  @override
  String onboardingTrialReminderTitle(int night) {
    return 'Nat $night: vi minder dig om det';
  }

  @override
  String get onboardingTrialReminderLine =>
      'En besked to dage før den slutter.';

  @override
  String get onboardingTrialCheckDate => 'Tjek datoen i Indstillinger.';

  @override
  String onboardingTrialPlanTitle(int night) {
    return 'Efter nat $night: din plan starter';
  }

  @override
  String get onboardingTrialPlanLine =>
      'Opsig når som helst før, så bliver intet trukket.';

  @override
  String onboardingTrialTryFor(String price) {
    return 'Prøv for $price';
  }

  @override
  String onboardingTrialNightsLabel(int count, int reminder) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gratis nætter fra i nat, med en påmindelse nat $reminder.',
      one: '1 gratis nat fra i nat, med en påmindelse nat $reminder.',
    );
    return '$_temp0';
  }

  @override
  String onboardingTrialNightsLabelNoReminder(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gratis nætter fra i nat.',
      one: '1 gratis nat fra i nat.',
    );
    return '$_temp0';
  }

  @override
  String get reminderChannelName => 'Påmindelse om sengetid';

  @override
  String get reminderChannelDescription =>
      'En besked før din planlagte sengetid.';

  @override
  String get reminderNotificationTitle => 'Tid til at slappe af';

  @override
  String reminderNotificationBody(String time, String goal) {
    return 'Sengetid kl. $time holder dit mål på $goal.';
  }

  @override
  String get reminderUnreadable =>
      'Påmindelsen om sengetid kunne ikke læses. Viser standarden.';

  @override
  String get reminderNotSaved => 'Påmindelsen om sengetid kunne ikke gemmes.';

  @override
  String get reminderSection => 'Notifikationer';

  @override
  String get reminderTitle => 'Påmindelse om sengetid';

  @override
  String get reminderOff => 'Fra';

  @override
  String get reminderNotificationsOff =>
      'Notifikationer er slået fra: påmindelsen kan ikke vises.';

  @override
  String reminderSheetMessage(String time) {
    return 'Før sengetid kl. $time, ud fra din vågnetid og dit søvnmål.';
  }

  @override
  String reminderAt(String time) {
    return 'Kl. $time';
  }

  @override
  String get reminderRemindMe => 'Påmind mig';

  @override
  String reminderLeadBefore(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min før',
      one: '1 min før',
    );
    return '$_temp0';
  }

  @override
  String get reminderRefusedTitle => 'Notifikationer er slået fra';

  @override
  String reminderRefusedMessage(String system) {
    return 'Din påmindelse er slået til, men $system viser den ikke, før notifikationer er tilladt.';
  }

  @override
  String get reminderTurnOn => 'Slå til';

  @override
  String get reminderNotNow => 'Ikke nu';

  @override
  String get reviewTitle => 'Kan du lide GoodNight?';

  @override
  String get reviewMessage => 'Dit svar hjælper os med at blive bedre.';

  @override
  String get reviewYes => 'Ja!';

  @override
  String get reviewNo => 'Ikke rigtig';

  @override
  String get reviewClose => 'Luk';

  @override
  String get reviewThanksTitle => 'Tak, fordi du fortalte os det';

  @override
  String get reviewThanksMessage =>
      'Fortæl os, hvad vi kan gøre bedre, så ser vi på det.';

  @override
  String get reviewWriteToUs => 'Skriv til os';

  @override
  String get soundsSettingsUnreadable =>
      'Gem klip kunne ikke læses. Viser standarden.';

  @override
  String get soundsSettingsNotSaved => 'Gem klip kunne ikke gemmes.';

  @override
  String get soundsSettingsSection => 'Nattens lyde';

  @override
  String get soundsSaveClips => 'Gem klip';

  @override
  String get soundsSaveClipsSubtitle =>
      'Uanset hvad noteres lyde, og optagelser sendes for at træne GoodNight';

  @override
  String get soundsQuestionsTitle => 'Hjælp Puff med at lære';

  @override
  String soundsQuestionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tre lyde, vi ikke var sikre på.',
      one: 'Én lyd, vi ikke var sikre på.',
      two: 'To lyde, vi ikke var sikre på.',
    );
    return '$_temp0';
  }

  @override
  String get soundsStopClip => 'Stop klippet';

  @override
  String get soundsPlayClip => 'Afspil klippet';

  @override
  String get soundsQuestionsThanks => 'Tak! Det hjælper Puff med at lære.';

  @override
  String get soundsYes => 'Ja';

  @override
  String get soundsNo => 'Nej';

  @override
  String get soundsWhatWasIt => 'Hvad var det?';

  @override
  String get soundsSomethingElse => 'Noget andet';

  @override
  String get soundsAskSnoring => 'Var det snorken?';

  @override
  String get soundsAskCough => 'Var det en hoste?';

  @override
  String get soundsAskSpeech => 'Var det tale?';

  @override
  String get soundsAskNoise => 'Var det en høj lyd?';

  @override
  String get soundsKindSnoring => 'Snorken';

  @override
  String get soundsKindCough => 'Hoste';

  @override
  String get soundsKindSpeech => 'Tale';

  @override
  String get soundsKindNoise => 'Høj lyd';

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
    return '$kind · $amount · ukendt slags';
  }

  @override
  String get soundsChipAll => 'Alle';

  @override
  String get soundsChipNoise => 'Støj';

  @override
  String get soundsNoClipsSnoring => 'Ingen snorkeklip tilbage.';

  @override
  String get soundsNoClipsCough => 'Ingen hosteklip tilbage.';

  @override
  String get soundsNoClipsSpeech => 'Ingen taleklip tilbage.';

  @override
  String get soundsNoClipsNoise => 'Ingen klip med høje lyde tilbage.';

  @override
  String get soundsNoneSnoring => 'Ingen snorken hørt.';

  @override
  String get soundsNoneCough => 'Ingen hoste hørt.';

  @override
  String get soundsNoneSpeech => 'Ingen tale hørt.';

  @override
  String get soundsNoneNoise => 'Ingen høje lyde hørt.';

  @override
  String soundsSpan(String from, String to) {
    return '$from–$to';
  }

  @override
  String get soundsPageTitle => 'Nattens lyde';

  @override
  String get soundsDeleteFailed => 'Klippet kunne ikke slettes. Prøv igen.';

  @override
  String get soundsNightGoneTitle => 'Denne nat er væk';

  @override
  String get soundsNightGoneMessage => 'Den er måske blevet slettet.';

  @override
  String get soundsBack => 'Tilbage';

  @override
  String get soundsNightFailedTitle => 'Natten kunne ikke åbnes';

  @override
  String get soundsNightFailedMessage => 'Gå tilbage, og prøv igen.';

  @override
  String soundsHeaderClips(String night, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$night · $count klip',
      one: '$night · 1 klip',
    );
    return '$_temp0';
  }

  @override
  String soundsHeaderSounds(String night, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$night · $count lyde',
      one: '$night · 1 lyd',
    );
    return '$_temp0';
  }

  @override
  String get soundsClipsOff =>
      'Klip er slået fra, så disse lyde kan ikke afspilles.';

  @override
  String get soundsSettingsLink => 'Indstillinger';

  @override
  String soundsMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lyde mere.',
      one: '1 lyd mere.',
    );
    return '$_temp0';
  }

  @override
  String get soundsPlay => 'Afspil';

  @override
  String get soundsDelete => 'Slet';

  @override
  String soundsDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lyde slettet',
      one: 'Klip slettet',
    );
    return '$_temp0';
  }

  @override
  String get soundsUndo => 'Fortryd';

  @override
  String soundsClipPlace(String time, int index, int total) {
    return '$time · $index af $total';
  }

  @override
  String get soundsClipNotPlayed => 'Klippet kunne ikke afspilles.';

  @override
  String soundsDeleteSounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Slet $count lyde',
      one: 'Slet',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardTitle => 'Lyde';

  @override
  String soundsCardShaded(String spans) {
    return 'Skraveret: dine lyde spillede, $spans.';
  }

  @override
  String soundsCardPlayedSpan(String from, String to) {
    return '$from – $to';
  }

  @override
  String get soundsCardAllNight =>
      'Dine lyde spillede hele natten, så der blev ikke lyttet efter nattens lyde.';

  @override
  String get soundsCardListen => 'Lyt til natten';

  @override
  String get soundsCardSee => 'Se nattens lyde';

  @override
  String soundsCardClips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count klip',
      one: '1 klip',
    );
    return '$_temp0';
  }

  @override
  String soundsCardSounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lyde',
      one: '1 lyd',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardNone => 'Ingen';

  @override
  String get soundsCardWearable =>
      'For at høre snorken og tale skal du starte natten under I nat med telefonen i sengen.';

  @override
  String get soundsCardQuiet =>
      'En stille nat. Ingen snorken, hoste eller tale hørt.';

  @override
  String get soundsCardSnoring => 'Snorken';

  @override
  String soundsCardCoughs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hosteanfald',
      one: 'Hosteanfald',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardTalking => 'Tale';

  @override
  String soundsCardNoises(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Høje lyde',
      one: 'Høj lyd',
    );
    return '$_temp0';
  }

  @override
  String soundsCardCount(String value, String label) {
    return '$value $label';
  }

  @override
  String get soundsActivityPause => 'Pause';

  @override
  String get soundsActivityPlay => 'Afspil';

  @override
  String get soundsActivityStop => 'Stop';

  @override
  String get soundscapeMixSaved => 'Mix gemt.';

  @override
  String get soundscapeMixNotSaved => 'Mixet kunne ikke gemmes.';

  @override
  String get soundscapeTryAgain => 'Prøv igen';

  @override
  String get soundscapeNotPlayed => 'Lydene kunne ikke afspilles.';

  @override
  String soundscapeNotDownloadedNamed(String name) {
    return '$name kunne ikke downloades.';
  }

  @override
  String get soundscapeNotDownloaded => 'Lydene kunne ikke downloades.';

  @override
  String get soundscapeGettingSounds => 'Henter lydene';

  @override
  String get soundscapeStopSounds => 'Stop lydene';

  @override
  String get soundscapePlaySounds => 'Afspil lydene';

  @override
  String get soundscapeSaveMix => 'Gem mix';

  @override
  String get soundscapeAllNight => 'Hele natten';

  @override
  String get soundscapeTimerTitle => 'Stop lyde efter';

  @override
  String get soundscapeAllSoundsTitle => 'Alle lyde';

  @override
  String get soundscapeAllSoundsMessage =>
      'Tryk på en lyd for at føje den til dit mix.';

  @override
  String get soundscapeMixFullLead => 'Dit mix er fuldt.';

  @override
  String soundscapeMixFullMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Det rummer $count lyde: tag en ud af ringen for at tilføje en ny.',
      one: 'Det rummer $count lyd: tag en ud af ringen for at tilføje en ny.',
    );
    return '$_temp0';
  }

  @override
  String soundscapeMinutesLeft(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min tilbage',
      one: '1 min tilbage',
    );
    return '$_temp0';
  }

  @override
  String soundscapeControlLine(String title, String left) {
    return '$title · $left';
  }

  @override
  String soundscapeGetting(String title) {
    return 'Henter $title';
  }

  @override
  String soundscapePause(String title) {
    return 'Sæt $title på pause';
  }

  @override
  String soundscapePlay(String title) {
    return 'Afspil $title';
  }

  @override
  String get soundscapeCardTitle => 'Lyde';

  @override
  String soundscapeCardOn(String title, String timer) {
    return 'Lyde: $title, $timer';
  }

  @override
  String soundscapeCardOffLabel(String title) {
    return 'Lyde: $title, fra';
  }

  @override
  String get soundscapeCardOff => 'Fra';

  @override
  String get soundscapeCardAllNight =>
      'Dine lyde spiller hele natten, så der bliver ikke lyttet efter nattens lyde.';

  @override
  String get soundscapePageFailedTitle => 'Lyde kunne ikke åbne';

  @override
  String get soundscapePageFailedMessage => 'Luk appen, og åbn den igen.';

  @override
  String get soundscapePageLabel => 'LYDE';

  @override
  String get soundscapePlaybackChannel => 'Lyde';

  @override
  String get soundscapePlaybackTitle => 'Dine lyde spiller';

  @override
  String get soundscapeSaveMixTitle => 'Gem mix';

  @override
  String get soundscapeSaveMixMessage => 'Giv dit mix et navn.';

  @override
  String get soundscapeRenameMixTitle => 'Omdøb mix';

  @override
  String get soundscapeRenameMixMessage => 'Giv dette mix et nyt navn.';

  @override
  String get soundscapeMixNameLabel => 'Navn';

  @override
  String get soundscapeMixNameSave => 'Gem';

  @override
  String get soundscapeMixRename => 'Omdøb';

  @override
  String get soundscapeMixDelete => 'Slet';

  @override
  String get soundscapeMixDeleted => 'Mixet er slettet.';

  @override
  String get soundscapeUndo => 'Fortryd';

  @override
  String get soundscapeMixNotDeleted => 'Mixet kunne ikke slettes.';

  @override
  String soundscapeMixesFull(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Du har $count gemte mix. Slet et for at gemme et nyt.',
      one: 'Du har $count gemt mix. Slet det for at gemme et nyt.',
    );
    return '$_temp0';
  }

  @override
  String get soundscapeMixOptionsHint => 'Omdøb eller slet';

  @override
  String get subscriptionPlanMonthly => 'Månedlig';

  @override
  String get subscriptionPlanYearly => 'Årlig';

  @override
  String get subscriptionPlanLifetime => 'Livstid';

  @override
  String subscriptionPerMonth(String price) {
    return '$price/md.';
  }

  @override
  String subscriptionPerYear(String price) {
    return '$price/år';
  }

  @override
  String get subscriptionTitle => 'Få GoodNight';

  @override
  String get subscriptionTitleTrial => 'Prøv GoodNight gratis';

  @override
  String get subscriptionSubscribe => 'Abonner';

  @override
  String subscriptionTryFor(String price) {
    return 'Prøv for $price';
  }

  @override
  String subscriptionTermsMonthly(String price) {
    return '$price. Fornyes hver måned, indtil du opsiger.';
  }

  @override
  String subscriptionTermsYearly(String price) {
    return '$price. Fornyes hvert år, indtil du opsiger.';
  }

  @override
  String subscriptionTermsTrialMonthly(String trial, String price) {
    return '$trial gratis, derefter $price. Fornyes hver måned, indtil du opsiger.';
  }

  @override
  String subscriptionTermsTrialYearly(String trial, String price) {
    return '$trial gratis, derefter $price. Fornyes hvert år, indtil du opsiger.';
  }

  @override
  String subscriptionDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dage',
      one: '1 dag',
    );
    return '$_temp0';
  }

  @override
  String subscriptionWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uger',
      one: '1 uge',
    );
    return '$_temp0';
  }

  @override
  String subscriptionMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count måneder',
      one: '1 måned',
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
  String get subscriptionNoTrial => 'ingen prøveperiode';

  @override
  String get subscriptionToday => 'I dag';

  @override
  String get subscriptionTodayFree => 'Fuld adgang, gratis';

  @override
  String subscriptionDay(int day) {
    return 'Dag $day';
  }

  @override
  String get subscriptionReminderLine =>
      'Vi minder dig om det to dage før den slutter';

  @override
  String get subscriptionCheckDate => 'Tjek datoen i Indstillinger';

  @override
  String subscriptionChargeLine(String price) {
    return '$price starter, medmindre du opsiger';
  }

  @override
  String subscriptionTodayPaid(String price) {
    return '$price, fuld adgang';
  }

  @override
  String get subscriptionEveryMonth => 'Hver måned';

  @override
  String get subscriptionEveryYear => 'Hvert år';

  @override
  String subscriptionRenewsLine(String price) {
    return '$price fornyes, indtil du opsiger';
  }

  @override
  String subscriptionNothingBefore(int day) {
    return 'Opsig når som helst. Intet trækkes før dag $day.';
  }

  @override
  String get subscriptionCancelInSettings =>
      'Opsig når som helst i Indstillinger.';

  @override
  String subscriptionFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'en gratis prøveperiode på $count dage',
      one: 'en gratis dag',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'en gratis prøveperiode på $count uger',
      one: 'en gratis uge',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'en gratis prøveperiode på $count måneder',
      one: 'en gratis måned',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'en gratis prøveperiode på $count år',
      one: 'et gratis år',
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
    return 'Du får $trial med $trialPlan. $plan starter i dag til $price.';
  }

  @override
  String subscriptionWinBackElsewhere(
    String trialPlan,
    String length,
    String plan,
    String price,
  ) {
    return '$trialPlan giver $length gratis. $plan starter i dag til $price.';
  }

  @override
  String get subscriptionShieldTitle => 'Intet trækkes';

  @override
  String subscriptionShieldLine(int day) {
    return 'før dag $day';
  }

  @override
  String get subscriptionShieldCancelTitle => 'Opsig';

  @override
  String get subscriptionShieldCancelLine => 'når som helst';

  @override
  String subscriptionShieldRemind(int day, String price, int reminder) {
    return 'Gratis til dag $day, derefter $price, medmindre du opsiger. Vi minder dig om det på dag $reminder.';
  }

  @override
  String subscriptionShieldCheckDate(int day, String price) {
    return 'Gratis til dag $day, derefter $price, medmindre du opsiger. Tjek datoen i Indstillinger.';
  }

  @override
  String subscriptionShieldFree(int day, String price) {
    return 'Gratis til dag $day, derefter $price, medmindre du opsiger.';
  }

  @override
  String subscriptionShieldMonthly(String price) {
    return '$price i dag, derefter hver måned, indtil du opsiger.';
  }

  @override
  String subscriptionShieldYearly(String price) {
    return '$price i dag, derefter hvert år, indtil du opsiger.';
  }

  @override
  String get subscriptionNothingToRestore => 'Intet abonnement at gendanne.';

  @override
  String get subscriptionNotEntitled =>
      'Dit køb er gennemført, men er ikke aktivt endnu. Prøv Gendan.';

  @override
  String get subscriptionPending =>
      'Venter på godkendelse. GoodNight åbner, når det er godkendt.';

  @override
  String get subscriptionOffline =>
      'Du er offline. Opret forbindelse, og prøv igen.';

  @override
  String get subscriptionStoreUnavailable =>
      'Køb er ikke tilgængelige på denne enhed.';

  @override
  String get subscriptionPlanUnavailable =>
      'Dette abonnement er ikke tilgængeligt lige nu.';

  @override
  String get subscriptionAlreadyOwned =>
      'Du har allerede dette abonnement. Prøv Gendan.';

  @override
  String get subscriptionFailed => 'Noget gik galt. Prøv igen.';

  @override
  String get subscriptionFinishFailed =>
      'Kunne ikke gøre det færdigt. Prøv igen.';

  @override
  String get subscriptionTryAgain => 'Prøv igen';

  @override
  String get subscriptionLastStep => 'Sidste trin';

  @override
  String get subscriptionLoadFailedTitle =>
      'Abonnementerne kunne ikke indlæses';

  @override
  String get subscriptionLoadFailedMessage =>
      'Tjek din forbindelse, og prøv igen.';

  @override
  String get subscriptionRestore => 'Gendan';

  @override
  String get subscriptionRestoring => 'Gendanner…';

  @override
  String get subscriptionTerms => 'Vilkår';

  @override
  String get subscriptionPrivacy => 'Privatliv';

  @override
  String get subscriptionReminderChannel => 'Påmindelse om gratisperiode';

  @override
  String get subscriptionReminderChannelInfo =>
      'En besked to dage før din gratisperiode slutter.';

  @override
  String get subscriptionReminderTitle =>
      'Din gratisperiode slutter om to dage';

  @override
  String get subscriptionReminderBody =>
      'Intet trækkes, hvis du opsiger i dag.';

  @override
  String subscriptionRowTitle(String plan) {
    return 'GoodNight $plan';
  }

  @override
  String subscriptionEnds(String date) {
    return 'Slutter $date';
  }

  @override
  String subscriptionFreeUntil(String date) {
    return 'Gratis til $date';
  }

  @override
  String subscriptionFreeUntilThen(String date, String price) {
    return 'Gratis til $date, derefter $price';
  }

  @override
  String subscriptionRenews(String date) {
    return 'Fornyes $date';
  }

  @override
  String subscriptionRenewsAt(String date, String price) {
    return 'Fornyes $date til $price';
  }

  @override
  String get subscriptionBillingIssue =>
      'Din butik kunne ikke trække den seneste betaling. Opdater den under Administrer abonnement.';

  @override
  String get subscriptionManageFailed =>
      'Din butiks abonnementer kunne ikke åbnes.';

  @override
  String get subscriptionSection => 'Abonnement';

  @override
  String get subscriptionManage => 'Administrer abonnement';

  @override
  String get subscriptionDeleteTitle => 'Du har et aktivt abonnement';

  @override
  String get subscriptionDeleteMessage =>
      'Det opsiges ikke, når du sletter din konto. Din butik bliver ved med at trække betaling, indtil du opsiger det der.';

  @override
  String get subscriptionDeleteContinue => 'Fortsæt med at slette';

  @override
  String subscriptionStartFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Start $count gratis dage',
      one: 'Start gratis dag',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Start $count gratis uger',
      one: 'Start gratis uge',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Start $count gratis måneder',
      one: 'Start gratis måned',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Start $count gratis år',
      one: 'Start gratis år',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Fuld adgang, gratis i $count dage',
      one: 'Fuld adgang, gratis i en dag',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Fuld adgang, gratis i $count uger',
      one: 'Fuld adgang, gratis i en uge',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Fuld adgang, gratis i $count måneder',
      one: 'Fuld adgang, gratis i en måned',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Fuld adgang, gratis i $count år',
      one: 'Fuld adgang, gratis i et år',
    );
    return '$_temp0';
  }

  @override
  String subscriptionWinBackChip(String length) {
    return 'Velkommen tilbage · $length gratis';
  }

  @override
  String subscriptionNothingBeforeDate(String date) {
    return 'Opsig når som helst. Før $date trækkes intet.';
  }

  @override
  String subscriptionShieldLineDate(String date) {
    return 'før $date';
  }

  @override
  String subscriptionShieldRemindDate(
    String date,
    String price,
    String reminder,
  ) {
    return 'Gratis til $date, derefter $price, medmindre du opsiger. Den $reminder minder vi dig om det.';
  }

  @override
  String subscriptionShieldCheckSettingsDate(String date, String price) {
    return 'Gratis til $date, derefter $price, medmindre du opsiger. Tjek datoen i Indstillinger.';
  }

  @override
  String subscriptionShieldFreeDate(String date, String price) {
    return 'Gratis til $date, derefter $price, medmindre du opsiger.';
  }

  @override
  String sunUpSince(String time) {
    return 'Solen har været oppe siden $time.';
  }

  @override
  String sunUpSinceAbout(String time) {
    return 'Solen har været oppe siden cirka $time.';
  }

  @override
  String sunSunriseAt(String time) {
    return 'Solopgang kl. $time.';
  }

  @override
  String sunSunriseAtAbout(String time) {
    return 'Solopgang cirka kl. $time.';
  }

  @override
  String get sunDaylightNow =>
      'Ti minutters dagslys nu hjælper dig med at sove i nat.';

  @override
  String get sunDaylightSoon =>
      'Ti minutters dagslys kort efter hjælper dig med at sove i nat.';

  @override
  String get sunSection => 'Sol og himmel';

  @override
  String get sunEstimated => 'Soltiderne er anslået.';

  @override
  String get sunAllowLocationMessage =>
      'Tillad placering for din egen solopgang og solnedgang.';

  @override
  String get sunAllowLocation => 'Tillad placering';

  @override
  String get sunTimes => 'Soltider';

  @override
  String get sunNotKnownYet => 'Ikke kendt endnu';

  @override
  String get sunUpAllDay => 'Solen er oppe hele dagen';

  @override
  String get sunDownAllDay => 'Solen er nede hele dagen';

  @override
  String sunAllDayFromTimeZone(String times) {
    return '$times, ud fra din tidszone';
  }

  @override
  String sunTimesFromTimeZone(String sunrise, String sunset) {
    return 'Cirka $sunrise og $sunset, ud fra din tidszone';
  }

  @override
  String get sunFromLocation => 'Ud fra din placering';

  @override
  String sunTimesValue(String sunrise, String sunset) {
    return '$sunrise · $sunset';
  }

  @override
  String get tonightGoodMorning => 'Godmorgen';

  @override
  String get tonightGoodAfternoon => 'God eftermiddag';

  @override
  String get tonightGoodEvening => 'Godaften';

  @override
  String get tonightCheckIn => 'Tjek ind';

  @override
  String get tonightSeeNight => 'Se min nat';

  @override
  String get tonightStartSleep => 'Start søvn';

  @override
  String tonightSourceAppleWatch(String source) {
    return 'Apple Watch · via $source';
  }

  @override
  String tonightSourceWatch(String source) {
    return 'Dit ur · via $source';
  }

  @override
  String get tonightTitle => 'I nat';

  @override
  String tonightLastNightScore(int score) {
    return 'Sidste nat $score';
  }

  @override
  String get tonightAllowMicrophone => 'Tillad mikrofonen';

  @override
  String tonightNoPhoneWatch(String link) {
    return 'Dine nætter kommer fra dit ur. $link for også at måle med telefonen.';
  }

  @override
  String tonightNoPhoneJournal(String link) {
    return 'Dine nætter kommer fra Dagbog. $link for at måle med telefonen.';
  }

  @override
  String get tonightLastNight => 'Sidste nat';

  @override
  String tonightTimeRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get tonightAsleep => 'i søvn';

  @override
  String get tonightInBed => 'i sengen';

  @override
  String get tonightToFallAsleep => 'at falde i søvn';

  @override
  String get tonightEstimated => 'Anslået af telefonen';

  @override
  String get tonightTargetsSaveFailed => 'Dine søvnmål kunne ikke gemmes.';

  @override
  String get tonightBedSheetTitle => 'Sengetid';

  @override
  String tonightBedOutOfRange(String earliest, String latest) {
    return 'Sengetiden skal være mellem $earliest og $latest.';
  }

  @override
  String get tonightSave => 'Gem';

  @override
  String get trackedNightWakeUpBy => 'Vågn senest';

  @override
  String trackedNightWakeUpByTime(String time) {
    return 'Vågn senest $time';
  }

  @override
  String get trackedNightAlarmOff => 'Fra';

  @override
  String get trackedNightAlarmTonight => 'Alarm i nat';

  @override
  String get trackedNightWindowOff => 'Fra';

  @override
  String trackedNightAlarmTooLate(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Kan højst ringe $hours timer efter, du starter.',
      one: 'Kan højst ringe 1 time efter, du starter.',
    );
    return '$_temp0';
  }

  @override
  String trackedNightSmartWindow(String from, String wake) {
    return 'Mellem $from og $wake, i dit letteste øjeblik.';
  }

  @override
  String get trackedNightAlarmNotificationsOff =>
      'Notifikationer er slået fra: Snooze og Stop kun i appen.';

  @override
  String get trackedNightNoAlarmTonight =>
      'Ingen alarm i nat. Afslut selv natten om morgenen.';

  @override
  String get trackedNightWakeSheetMessage =>
      'Smart vækning kan ringe tidligere, aldrig senere.';

  @override
  String trackedNightWakeTooLate(int hours, String latest) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other:
          'Kan højst ringe $hours timer efter, du starter. Lige nu senest $latest.',
      one: 'Kan højst ringe 1 time efter, du starter. Lige nu senest $latest.',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightSave => 'Gem';

  @override
  String get trackedNightCheckInOpenFailedTitle => 'Natten kunne ikke åbnes';

  @override
  String get trackedNightCheckInOpenFailedMessage =>
      'Gå tilbage, og prøv igen.';

  @override
  String get trackedNightBack => 'Tilbage';

  @override
  String get trackedNightFinishFailed =>
      'Natten kunne ikke afsluttes. Prøv igen.';

  @override
  String get trackedNightFinishFailedLater =>
      'Natten kunne ikke afsluttes. Prøv igen, eller gå tilbage: den afsluttes, næste gang GoodNight åbner.';

  @override
  String get trackedNightBackToTonight => 'Tilbage til I nat';

  @override
  String get trackedNightGoodMorning => 'Godmorgen';

  @override
  String get trackedNightHowDoYouFeel => 'Hvordan har du det?';

  @override
  String trackedNightCheckInNight(String night, String start, String end) {
    return '$night · $start – $end';
  }

  @override
  String get trackedNightNoteLabel => 'Note';

  @override
  String get trackedNightNoteHint => 'Noget om natten? (valgfrit)';

  @override
  String get trackedNightSeeMyNight => 'Se min nat';

  @override
  String get trackedNightTagsTonight => 'I nat';

  @override
  String trackedNightTagsHealthSource(String store) {
    return 'Træning og skridt kommer fra $store.';
  }

  @override
  String get trackedNightTagsTitle => 'Mærker';

  @override
  String get trackedNightTagsEdit => 'Redigér';

  @override
  String get trackedNightTagsNone => 'Ingen mærker for denne nat.';

  @override
  String trackedNightWorkoutAt(String time) {
    return 'Træning $time';
  }

  @override
  String trackedNightWorkoutFrom(String time, String store) {
    return 'Træning $time kom fra $store.';
  }

  @override
  String get trackedNightDone => 'Færdig';

  @override
  String get trackedNightDeleteFailed =>
      'Natten kunne ikke slettes. Prøv igen.';

  @override
  String get trackedNightAnswerSaveFailed =>
      'Dit svar kunne ikke gemmes. Prøv igen.';

  @override
  String get trackedNightTagsSaveFailed =>
      'Mærkerne kunne ikke gemmes. Prøv igen.';

  @override
  String get trackedNightGoneTitle => 'Denne nat er væk';

  @override
  String get trackedNightGoneMessage => 'Den er måske blevet slettet.';

  @override
  String trackedNightStoppedPartial(String time) {
    return 'Stoppede kl. $time · delvis nat';
  }

  @override
  String get trackedNightWhy => 'Hvorfor';

  @override
  String get trackedNightSources => 'Kilder';

  @override
  String get trackedNightHowWeMeasure => 'Sådan måler vi';

  @override
  String trackedNightInterruptedBanner(String time) {
    return 'GoodNight stoppede kl. $time, så resten af natten blev ikke målt. Det her er, hvad den nåede.';
  }

  @override
  String get trackedNightNoMovementTitle => 'Ingen bevægelse mærket';

  @override
  String get trackedNightNoMovementMessage =>
      'Læg i nat telefonen på madrassen ved din pude, med skærmen nedad.';

  @override
  String get trackedNightStages => 'Faser';

  @override
  String trackedNightMeasuredSpan(String start, String end) {
    return '$start – $end målt';
  }

  @override
  String trackedNightInBed(String duration) {
    return '$duration i sengen';
  }

  @override
  String get trackedNightFeltAwful => 'Du havde det elendigt';

  @override
  String get trackedNightFeltPoor => 'Du havde det dårligt';

  @override
  String get trackedNightFeltOkay => 'Du havde det okay';

  @override
  String get trackedNightFeltGood => 'Du havde det godt';

  @override
  String get trackedNightFeltGreat => 'Du havde det super';

  @override
  String get trackedNightDeleteNight => 'Slet nat';

  @override
  String trackedNightAsleepUntil(String time) {
    return 'Sov til $time';
  }

  @override
  String get trackedNightTimeAsleep => 'Tid i søvn';

  @override
  String get trackedNightFellAsleepIn => 'Faldt i søvn på';

  @override
  String get trackedNightNotRecorded => 'Ikke registreret';

  @override
  String get trackedNightNeverSettled => 'Faldt aldrig til ro';

  @override
  String get trackedNightEfficiency => 'Effektivitet';

  @override
  String trackedNightEfficiencyValue(int percent) {
    return '$percent %';
  }

  @override
  String get trackedNightWokeUp => 'Vågnede';

  @override
  String trackedNightAwakenings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gange',
      one: '1 gang',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightLowestHeartRate => 'Laveste puls';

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
  String get trackedNightHowWeMeasureMessage => 'Telefonens faser er skøn.';

  @override
  String get trackedNightGotIt => 'Forstået';

  @override
  String get trackedNightMovementTitle => 'Bevægelse';

  @override
  String get trackedNightMovementBody =>
      'På madrassen mærker telefonen, når du vender dig. Lange stille perioder tæller som let eller dyb søvn.';

  @override
  String get trackedNightSoundTitle => 'Lyd';

  @override
  String get trackedNightSoundBody =>
      'Mikrofonen hører, hvor højt der er i rummet.';

  @override
  String get trackedNightEstimateTitle => 'Et skøn, ikke en diagnose';

  @override
  String get trackedNightEstimateBody =>
      'En telefon kan ikke se REM-søvn. Et ur med pulsmåler måler mere præcist.';

  @override
  String trackedNightSourcesMessage(String watch, String store) {
    return '$watch målte denne nat. GoodNight læste den fra $store.';
  }

  @override
  String trackedNightSourcesStages(String watch) {
    return 'Fra $watch, som måler med din puls.';
  }

  @override
  String trackedNightSourcesTimesOnly(String watch) {
    return '$watch gav tiderne for din søvn, ingen faser.';
  }

  @override
  String get trackedNightSourcesHeartRateTitle => 'Puls';

  @override
  String trackedNightSourcesHeartRate(String watch, String store) {
    return 'Fra $watch, læst fra $store.';
  }

  @override
  String get trackedNightSourcesSoundsTitle => 'Lyde';

  @override
  String get trackedNightSourcesSoundsPhone => 'Fra telefonen i din seng.';

  @override
  String get trackedNightSourcesSoundsNone =>
      'Start natten under I nat med telefonen i sengen for at høre snorken og tale.';

  @override
  String get trackedNightSourcePhoneLowSignal =>
      'Telefon · kun tider, ingen faser';

  @override
  String get trackedNightSourcePhoneTimes => 'Telefon · kun tider';

  @override
  String get trackedNightSourcePhoneStages => 'Telefon · faser anslået';

  @override
  String get trackedNightSourceManual => 'Manuel · kun tider';

  @override
  String trackedNightSourceHealthTimes(String store) {
    return '$store · kun tider';
  }

  @override
  String trackedNightSourceWatch(String watch, String store) {
    return '$watch · via $store';
  }

  @override
  String trackedNightSourceWatchTimes(String watch, String store) {
    return '$watch · via $store · kun tider';
  }

  @override
  String trackedNightTitle(String weekday) {
    return '$weekday nat';
  }

  @override
  String trackedNightOlderTitle(String weekday, String date) {
    return '$weekday $date';
  }

  @override
  String get trackedNightScorePartial => 'Delvis';

  @override
  String get trackedNightScorePoor => 'Dårlig';

  @override
  String get trackedNightScoreFair => 'Rimelig';

  @override
  String get trackedNightScoreGood => 'God';

  @override
  String get trackedNightScoreGreat => 'Super';

  @override
  String get trackedNightScoreTooShort => 'For kort';

  @override
  String get trackedNightMicrophoneDenied =>
      'Slå mikrofonen til i Indstillinger for at måle natten.';

  @override
  String get trackedNightAlarmUnsupported =>
      'Denne telefon kan ikke stille alarmen. Slå den fra i nat.';

  @override
  String get trackedNightStartFailed => 'Natten kunne ikke startes. Prøv igen.';

  @override
  String get trackedNightNotificationsOffTitle => 'Notifikationer er slået fra';

  @override
  String get trackedNightNotificationsOffMessage =>
      'Alarmen ringer stadig, men din låste telefon viser ikke Snooze eller Stop. Slå dem til for at stoppe den fra låseskærmen.';

  @override
  String get trackedNightTurnOn => 'Slå til';

  @override
  String get trackedNightStartAnyway => 'Start alligevel';

  @override
  String get trackedNightSetupTitle => 'Før du sover';

  @override
  String get trackedNightPlacementTitle => 'Telefonen på madrassen';

  @override
  String get trackedNightPlacementMessage =>
      'Ved din pude, med skærmen nedad. Den mærker dine bevægelser og hører rummet.';

  @override
  String get trackedNightCharging => 'Oplader. Du er klar til natten.';

  @override
  String get trackedNightPlugInTitle => 'Sæt opladeren i';

  @override
  String get trackedNightPlugInMessage =>
      'At måle hele natten bruger meget batteri.';

  @override
  String get trackedNightStart => 'Start';

  @override
  String get trackedNightShortTitle => 'En kort nat';

  @override
  String trackedNightShortMessage(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutter er for kort til at måle en nat. Kassér den?',
      one: '1 minut er for kort til at måle en nat. Kassér den?',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightDiscard => 'Kassér';

  @override
  String get trackedNightKeepIt => 'Behold den';

  @override
  String get trackedNightDiscardFailed => 'Natten kunne ikke kasseres.';

  @override
  String trackedNightNotKept(String day) {
    return 'Ikke beholdt: du har allerede en nat den $day';
  }

  @override
  String get trackedNightNoAlarm => 'Ingen alarm';

  @override
  String trackedNightSmartFrom(String time) {
    return 'Smart fra $time';
  }

  @override
  String trackedNightRingsAgainAt(String time) {
    return 'Ringer igen kl. $time';
  }

  @override
  String trackedNightWakeUpByRangAt(String wake, String rang) {
    return 'Vågn senest $wake · ringede kl. $rang';
  }

  @override
  String trackedNightRangAt(String time) {
    return 'ringede kl. $time';
  }

  @override
  String get trackedNightSnoozed => 'Snoozet';

  @override
  String trackedNightSnooze(String duration) {
    return 'Snooze $duration';
  }

  @override
  String get trackedNightNoSnoozesLeft => 'Ingen snoozes tilbage';

  @override
  String get trackedNightHoldToStop => 'Hold for at stoppe';
}
