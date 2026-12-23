// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get accountDeleteRemovesData => 'Je gegevens in de app';

  @override
  String accountDeleteRemovesSignIn(String email) {
    return 'Je login ($email)';
  }

  @override
  String get accountDeleteSubscriptionNote =>
      'Je abonnement wordt hiermee niet opgezegd: de betaling loopt via je app store door tot je het daar opzegt.';

  @override
  String get accountDeleteTitle => 'Account verwijderen';

  @override
  String get accountDeleteGuestTitle => 'Mijn gegevens verwijderen';

  @override
  String get accountDeleteIntro =>
      'Dit wist direct en definitief van onze servers:';

  @override
  String get accountDeleteAfter =>
      'Je wordt uitgelogd. Dit kan niet ongedaan worden gemaakt.';

  @override
  String get accountDeleteAlmostDone =>
      'Bijna klaar: je gegevens zijn gewist, maar je login nog niet. Probeer het opnieuw om af te ronden.';

  @override
  String get accountDeleteFinish => 'Opnieuw';

  @override
  String get accountDeleteConfirmTitle => 'Alles verwijderen?';

  @override
  String get accountDeleteConfirmBody => 'Je gegevens zijn dan voorgoed weg.';

  @override
  String get accountDeleteConfirmAppleBody =>
      'Je gegevens zijn dan voorgoed weg. Log in met Apple om te bevestigen.';

  @override
  String get accountDeleteConfirm => 'Verwijderen';

  @override
  String get accountDeleteSignInTitle => 'Bevestig dat jij het bent';

  @override
  String get accountDeletePasswordBody =>
      'Voer je wachtwoord in om je account te verwijderen.';

  @override
  String get accountDeleteSignInBody =>
      'Log opnieuw in om je account te verwijderen.';

  @override
  String get accountDeleteSignInGoogleBody =>
      'Log opnieuw in met Google om je account te verwijderen.';

  @override
  String get accountDeleteSignInAppleBody =>
      'Log opnieuw in met Apple om je account te verwijderen.';

  @override
  String get accountDeleteSignInOr => 'of';

  @override
  String get accountDeleteUnavailable =>
      'Accounts verwijderen kan nog niet, dus er is niets verwijderd.';

  @override
  String get accountDeleteOffline =>
      'Je bent offline, dus er is niets verwijderd. Maak verbinding met internet en probeer het opnieuw.';

  @override
  String get accountDeletePasswordWrong => 'Dat wachtwoord klopt niet';

  @override
  String get accountDeleteOtherAccount =>
      'Dat is een ander account. Log in met het account dat je hier gebruikt.';

  @override
  String get accountDeleteTooManyRequests =>
      'Te veel pogingen. Probeer het later opnieuw';

  @override
  String get accountDeleteFailed =>
      'Je gegevens konden niet worden verwijderd. Probeer het opnieuw';

  @override
  String get accountPrivacyTitle => 'Privacy';

  @override
  String get accountPrivacyShareUsage => 'Gebruiksgegevens delen';

  @override
  String get accountPrivacyShareUsageInfo =>
      'Gebruik, crashrapporten en resultaten van nachten';

  @override
  String get accountPrivacyPolicy => 'Privacybeleid';

  @override
  String get accountPrivacySaveFailed =>
      'Je keuze kon niet worden bewaard. Probeer het opnieuw';

  @override
  String get accountDeleteAlmostDoneTitle => 'Bijna klaar';

  @override
  String get accountDeleteAlmostDoneBody =>
      'je gegevens zijn gewist, maar je login nog niet. Probeer het opnieuw om af te ronden.';

  @override
  String get accountKeepNightsTitle => 'Bewaar je nachten';

  @override
  String get accountKeepNightsMessage =>
      'Met een account houd je je nachten als je van telefoon wisselt.';

  @override
  String get accountDeletedTitle => 'Account verwijderd';

  @override
  String get accountDeletedMessage =>
      'Je nachten zijn weg van deze telefoon en van onze server.';

  @override
  String get accountDeletedStartAgain => 'Opnieuw beginnen';

  @override
  String get accountSettingsTitle => 'Instellingen';

  @override
  String get accountSettingsAccount => 'Account';

  @override
  String get accountSettingsHelp => 'Hulp';

  @override
  String get accountSettingsHelpFeedback => 'Hulp en feedback';

  @override
  String get accountSettingsDataPrivacy => 'Gegevens en privacy';

  @override
  String get accountCreate => 'Account maken';

  @override
  String get accountCreateInfo => 'Houd je nachten als je van telefoon wisselt';

  @override
  String get accountSignIn => 'Inloggen';

  @override
  String get accountSignedIn => 'Ingelogd';

  @override
  String get accountSignOut => 'Uitloggen';

  @override
  String get accountMethodEmail => 'E-mail';

  @override
  String get accountShareAnalytics => 'Gebruiksanalyses delen';

  @override
  String get accountShareAnalyticsInfoAppleHealth =>
      'Nooit waarden uit Apple Health of opnames';

  @override
  String get accountShareAnalyticsInfoHealthConnect =>
      'Nooit waarden uit Health Connect of opnames';

  @override
  String get alarmNotificationTitle => 'Goedemorgen';

  @override
  String get alarmNotificationSnooze => 'Snooze';

  @override
  String get alarmNotificationStop => 'Stop';

  @override
  String get alarmChannel => 'Wekker';

  @override
  String get alarmSettingsUnreadable =>
      'De wekkerinstellingen konden niet worden gelezen. De standaardwaarden worden getoond.';

  @override
  String get alarmSettingsNotSaved =>
      'De wekkerinstellingen konden niet worden bewaard.';

  @override
  String get alarmSection => 'Wekker';

  @override
  String get alarmNotificationsOffLead => 'Meldingen staan uit:';

  @override
  String get alarmNotificationsOffMessage => 'Snooze en Stop alleen in de app.';

  @override
  String get alarmTurnOn => 'Aanzetten';

  @override
  String get alarmSmartWindow => 'Slim venster';

  @override
  String get alarmSmartWindowOff => 'Gaat af op je wektijd';

  @override
  String get alarmSmartWindowOn => 'Waar de nachtvoorbereiding begint';

  @override
  String get alarmSmartWindowMessage =>
      'De nachtvoorbereiding begint hier elke nacht.';

  @override
  String get alarmSnooze => 'Snooze';

  @override
  String get alarmSnoozeMessage => 'Hoelang tot hij weer afgaat.';

  @override
  String get alarmSnoozeLimit => 'Snoozelimiet';

  @override
  String get alarmSnoozeLimitMessage =>
      'Na de laatste snooze biedt de wekker alleen nog Stop.';

  @override
  String get alarmOff => 'Uit';

  @override
  String get alarmNoLimit => 'Geen limiet';

  @override
  String alarmSnoozes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count snoozes',
      one: '$count snooze',
    );
    return '$_temp0';
  }

  @override
  String get announcementsChannelName => 'Nieuws van GoodNight';

  @override
  String get announcementsChannelDescription =>
      'Nieuwe geluiden, functies en tips.';

  @override
  String get appTitle => 'GoodNight';

  @override
  String get appStartFailedTitle => 'Kon niet starten';

  @override
  String get appStartFailedMessage =>
      'Controleer je verbinding en probeer het opnieuw.';

  @override
  String get appTryAgain => 'Opnieuw';

  @override
  String get authSignIn => 'Inloggen';

  @override
  String get authSignUp => 'Account maken';

  @override
  String get authSignInWithEmail => 'Inloggen met e-mail';

  @override
  String get authEmail => 'E-mail';

  @override
  String get authPassword => 'Wachtwoord';

  @override
  String get authForgotPassword => 'Wachtwoord vergeten?';

  @override
  String get authSwitchToSignUp => 'Nog geen account? Maak er een';

  @override
  String get authSwitchToSignIn => 'Al een account? Log in';

  @override
  String get authContinueWithGoogle => 'Doorgaan met Google';

  @override
  String get authContinueWithApple => 'Doorgaan met Apple';

  @override
  String get authUseEmail => 'Liever met e-mail';

  @override
  String get authOtherOptions => 'Andere opties';

  @override
  String get authContinueAsGuest => 'Doorgaan als gast';

  @override
  String get authSigningIn => 'Inloggen…';

  @override
  String authTerms(String terms, String privacy) {
    return 'Door verder te gaan ga je akkoord met de $terms en het $privacy.';
  }

  @override
  String get authTermsLink => 'Voorwaarden';

  @override
  String get authPrivacyLink => 'Privacybeleid';

  @override
  String get authInvalidEmail => 'Voer een geldig e-mailadres in';

  @override
  String get authShortPassword => 'Gebruik minstens 6 tekens';

  @override
  String get authResetSent => 'E-mail voor nieuw wachtwoord verstuurd';

  @override
  String get authSignInFailed =>
      'Inloggen is niet afgerond. Probeer het opnieuw.';

  @override
  String get authLinkFailed => 'Inloggen mislukt. Probeer het opnieuw.';

  @override
  String get authNotNow => 'Niet nu';

  @override
  String get authReplaceGuestTitle => 'Je bestaande account gebruiken?';

  @override
  String get authReplaceGuestBody =>
      'Je nachten op deze telefoon blijven. Vanaf nu gelden de instellingen van het account.';

  @override
  String get authReplaceGuestConfirm => 'Bestaand account gebruiken';

  @override
  String get authVerifyEmailTitle => 'Check je e-mail';

  @override
  String get authVerifyEmailBody =>
      'Tik op de link die we stuurden om je account af te maken. We gaan verder zodra het bevestigd is.';

  @override
  String get authSentTo => 'Verstuurd naar';

  @override
  String get authWaitingForVerification => 'Wachten op bevestiging…';

  @override
  String get authResendEmail => 'Opnieuw versturen';

  @override
  String authResendIn(String seconds) {
    return 'Opnieuw over $seconds s';
  }

  @override
  String get authEmailSent => 'E-mail verstuurd';

  @override
  String get authUseAnotherAccount => 'Ander e-mailadres';

  @override
  String get authChangeEmailTitle => 'E-mail wijzigen';

  @override
  String get authChangeEmailBody =>
      'We sturen een nieuwe link. Je gegevens blijven bij dit account.';

  @override
  String get authNewEmail => 'Nieuw e-mailadres';

  @override
  String get authSendLink => 'Link sturen';

  @override
  String get authSignOutInstead => 'Liever uitloggen';

  @override
  String get authVerificationFailed => 'Er ging iets mis. Probeer het opnieuw.';

  @override
  String get authTooManyEmails =>
      'Wacht een minuut voor je nog een e-mail stuurt.';

  @override
  String get authErrorWrongCredentials => 'E-mail of wachtwoord klopt niet';

  @override
  String get authErrorEmailInUse => 'Dit e-mailadres is al geregistreerd';

  @override
  String get authErrorWeakPassword => 'Wachtwoord is te zwak';

  @override
  String get authErrorInvalidEmail => 'E-mailadres is ongeldig';

  @override
  String get authErrorRecentLogin => 'Log opnieuw in om verder te gaan';

  @override
  String get authErrorSignIn => 'Inloggen mislukt. Probeer het opnieuw';

  @override
  String get authErrorGeneric => 'Er ging iets mis. Probeer het opnieuw';

  @override
  String get authSignInWithApple => 'Inloggen met Apple';

  @override
  String get authEmailHint => 'jij@voorbeeld.nl';

  @override
  String get authPasswordHint => 'Minstens 6 tekens';

  @override
  String get authOrWithEmail => 'of met e-mail';

  @override
  String get backupNotYet => 'Nog geen back-up';

  @override
  String get backupJustNow => 'Back-up · zojuist';

  @override
  String backupMinutesAgo(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Back-up · $minutes min geleden',
      one: 'Back-up · $minutes min geleden',
    );
    return '$_temp0';
  }

  @override
  String backupHoursAgo(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Back-up · $hours u geleden',
      one: 'Back-up · $hours u geleden',
    );
    return '$_temp0';
  }

  @override
  String get backupYesterday => 'Back-up · gisteren';

  @override
  String backupDaysAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Back-up · $days dagen geleden',
      one: 'Back-up · $days dag geleden',
    );
    return '$_temp0';
  }

  @override
  String get backupExport => 'Mijn nachten exporteren';

  @override
  String get backupExportInfo =>
      'Het overzicht van elke nacht, als CSV en JSON';

  @override
  String get backupDeleteAll => 'Alle nachten verwijderen';

  @override
  String get backupDeleteAllTitle => 'Alle nachten verwijderen?';

  @override
  String get backupDeleteAllMessage =>
      'Elke nacht, opname en notitie verdwijnt, op deze telefoon en op onze server. Je account en instellingen blijven.';

  @override
  String get backupDeleteAllFailed =>
      'De nachten konden niet worden verwijderd. Probeer het opnieuw.';

  @override
  String get backupExportFailed =>
      'Je nachten konden niet worden geëxporteerd. Probeer het opnieuw.';

  @override
  String get backupDeletedAll => 'Alle nachten verwijderd';

  @override
  String get captureNotificationChannel => 'Nacht';

  @override
  String get captureNotificationTitle => 'Je nacht wordt gemeten';

  @override
  String get captureMicrophoneOff => 'De microfoon staat uit.';

  @override
  String get captureMicrophoneOffMessage =>
      'Zonder microfoon kan de nacht niet worden gemeten.';

  @override
  String get captureAllowMicrophone => 'Microfoon toestaan';

  @override
  String get commonCancel => 'Annuleer';

  @override
  String get commonRetry => 'Opnieuw';

  @override
  String get coreStageAwake => 'Wakker';

  @override
  String get coreStageRem => 'REM';

  @override
  String get coreStageLight => 'Licht';

  @override
  String get coreStageDeep => 'Diep';

  @override
  String coreStageDuration(String stage, String duration) {
    return '$stage $duration';
  }

  @override
  String coreStagesLabel(String summary) {
    return 'Slaapfasen: $summary';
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
  String get coreSoundSnoring => 'Snurken';

  @override
  String get coreSoundCough => 'Hoest';

  @override
  String get coreSoundTalking => 'Praten';

  @override
  String get coreSoundNoise => 'Geluid';

  @override
  String coreSoundHeard(String sound) {
    return '$sound, gehoord';
  }

  @override
  String get coreBed => 'Bed';

  @override
  String get coreWake => 'Opstaan';

  @override
  String coreNightTime(String name, String time) {
    return '$name $time';
  }

  @override
  String coreNightTimeNote(String name, String time, String note) {
    return '$name $time, $note';
  }

  @override
  String get coreHoldLabel => 'Houd vast om de nacht te beëindigen';

  @override
  String get coreHoldHint => 'Houd vast om te stoppen';

  @override
  String get coreHoldDone => 'Goedemorgen';

  @override
  String get coreHoldKeep => 'Blijf vasthouden…';

  @override
  String get coreClipDelete => 'Verwijderen';

  @override
  String coreClipPlayed(String position, String length) {
    return '$position van $length afgespeeld';
  }

  @override
  String get coreClipPrevious => 'Vorige opname';

  @override
  String get coreClipNext => 'Volgende opname';

  @override
  String get corePause => 'Pauze';

  @override
  String get corePlay => 'Afspelen';

  @override
  String get coreClose => 'Sluiten';

  @override
  String get coreBack => 'Terug';

  @override
  String get coreSettings => 'Instellingen';

  @override
  String get coreTurnOn => 'Aanzetten';

  @override
  String get corePlacementLabel =>
      'De telefoon op het matras bij het kussen, scherm omlaag';

  @override
  String get coreTabTonight => 'Vannacht';

  @override
  String get coreTabJournal => 'Dagboek';

  @override
  String get coreTabInsights => 'Inzichten';

  @override
  String get coreTabSounds => 'Geluiden';

  @override
  String get coreScoreNone => 'Geen score.';

  @override
  String coreScoreNoneReason(String reason) {
    return 'Geen score. $reason';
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
  String get coreSounds => 'Geluiden';

  @override
  String get coreSoundsNone => 'Geluiden: geen';

  @override
  String coreSoundsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Geluiden: $count gedurende de nacht',
      one: 'Geluiden: $count gedurende de nacht',
    );
    return '$_temp0';
  }

  @override
  String get corePlayMusic => 'Muziek afspelen';

  @override
  String get coreMuteMusic => 'Muziek dempen';

  @override
  String coreProgressSteps(int done, int steps) {
    return '$done van $steps';
  }

  @override
  String get coreMetricNoValue => 'geen waarde';

  @override
  String get coreMetricBetter => 'beter';

  @override
  String get coreMetricWorse => 'slechter';

  @override
  String get coreHours => 'Uren';

  @override
  String get coreMinutes => 'Minuten';

  @override
  String get coreHoursUnit => 'u';

  @override
  String get coreMinutesUnit => 'min';

  @override
  String get coreAmPm => 'AM of PM';

  @override
  String get coreMoodAwful => 'Vreselijk';

  @override
  String get coreMoodPoor => 'Slecht';

  @override
  String get coreMoodOkay => 'Oké';

  @override
  String get coreMoodGood => 'Goed';

  @override
  String get coreMoodGreat => 'Super';

  @override
  String get coreMoodLabel => 'Hoe voel je je';

  @override
  String coreTimeRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get coreDeleteNightTitle => 'Deze nacht verwijderen?';

  @override
  String coreDeleteNightMessage(String day, String times) {
    return '$day, $times. Dit kan niet worden teruggehaald.';
  }

  @override
  String get coreDeleteNight => 'Nacht verwijderen';

  @override
  String get coreKeepIt => 'Bewaren';

  @override
  String coreSunsetAt(String time) {
    return 'zonsondergang $time';
  }

  @override
  String coreSunriseAt(String time) {
    return 'zonsopkomst $time';
  }

  @override
  String coreBpm(int bpm) {
    return '$bpm spm';
  }

  @override
  String get coreSunset => 'Zonsondergang';

  @override
  String get coreSunrise => 'Zonsopkomst';

  @override
  String coreSunsetTime(String time) {
    return 'Zonsondergang $time';
  }

  @override
  String coreSunriseTime(String time) {
    return 'Zonsopkomst $time';
  }

  @override
  String get corePuffIdle => 'Puff, rustig';

  @override
  String get corePuffSleepy => 'Puff, slaperig';

  @override
  String get corePuffAsleep => 'Puff, slaapt';

  @override
  String get corePuffWaking => 'Puff, wordt wakker';

  @override
  String get corePuffHappy => 'Puff, blij';

  @override
  String get corePuffConcerned => 'Puff, bezorgd';

  @override
  String get corePuffCelebrating => 'Puff, viert feest';

  @override
  String get coreSleepWaveWaves =>
      'Slaap komt in golven, ongeveer elke 90 minuten.';

  @override
  String get coreSleepWaveLightDeep => 'Licht, dan diep, dan weer licht.';

  @override
  String get coreSleepWaveHeavy => 'Wakker worden uit diepe slaap voelt zwaar.';

  @override
  String coreSleepWaveWakeUpBy(String time) {
    return 'Je bent uiterlijk $time wakker. De nacht stroomt door.';
  }

  @override
  String coreSleepWaveValley(String time) {
    return 'Een gewone wekker om $time zou in een diep dal vallen.';
  }

  @override
  String coreSleepWaveWaits(String time) {
    return 'Vanaf $time wacht hij op je lichtste moment.';
  }

  @override
  String get coreSleepWaveEarly =>
      'Iets eerder, in lichte slaap: een betere ochtend, geen verloren slaap.';

  @override
  String get coreSleepWaveWhatIf => 'WAT ALS';

  @override
  String coreSleepWavePlain(String time) {
    return 'Gewone wekker om $time: suf';
  }

  @override
  String get coreSleepWavePlainAlarm => 'een gewone wekker';

  @override
  String coreSleepWaveWakeBy(String time) {
    return 'Wakker uiterlijk $time';
  }

  @override
  String get coreSleepWaveLight => 'licht';

  @override
  String get coreSleepWaveDeep => 'diep';

  @override
  String get coreSleepWaveCycle => 'ca. 90 min';

  @override
  String get coreTourPhoneRests =>
      'Je telefoon ligt op het matras, bij je kussen.';

  @override
  String get coreTourFeelsBreathing =>
      'Hij voelt je rustige ademhaling en kleine bewegingen.';

  @override
  String get coreTourBecomeStages =>
      'Daaruit ontstaan je slaapfasen: licht, diep, wakker.';

  @override
  String get coreTourMicrophone => 'De microfoon hoort de nacht ook.';

  @override
  String get coreTourSoundsKinds =>
      'Snurken, een hoestje, een paar woorden in je slaap.';

  @override
  String get coreTourEachLands => 'Alles komt op je nacht, op zijn eigen tijd.';

  @override
  String get coreTourBreathing => 'Ademhaling, beweging';

  @override
  String get coreTourStages => 'Fasen';

  @override
  String get coreTapToSkip => 'Tik om over te slaan';

  @override
  String get coreTourNightTitle => 'Nacht van vrijdag';

  @override
  String get coreTourScoreWord => 'Goed';

  @override
  String get coreTourSource => 'Telefoon · fasen geschat';

  @override
  String get coreTourHowWeMeasure => 'Zo meten we';

  @override
  String coreTourInBed(String duration) {
    return '$duration in bed';
  }

  @override
  String coreClips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count opnames',
      one: '$count opname',
    );
    return '$_temp0';
  }

  @override
  String get coreTourTimeAsleep => 'Slaaptijd';

  @override
  String get coreTourFellAsleepIn => 'In slaap na';

  @override
  String get coreTourEfficiency => 'Efficiëntie';

  @override
  String get coreTourWokeUp => 'Wakker geworden';

  @override
  String coreTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count keer',
      one: '$count keer',
    );
    return '$_temp0';
  }

  @override
  String get coreSkip => 'Overslaan';

  @override
  String get coreAllSounds => 'Alle geluiden';

  @override
  String get coreOrbCloseLevel => 'Volume sluiten';

  @override
  String get coreOrbSetLevel => 'Volume instellen';

  @override
  String coreOrbDownloading(String name) {
    return '$name, wordt gedownload';
  }

  @override
  String coreOrbInMix(String name) {
    return '$name, in je mix';
  }

  @override
  String coreOrbNotInMix(String name) {
    return '$name, niet in je mix';
  }

  @override
  String coreOrbVolume(String name) {
    return 'Volume $name';
  }

  @override
  String get coreHowOften => 'Hoe vaak';

  @override
  String coreHowOftenOf(int n, int count) {
    return 'Hoe vaak, $n van $count';
  }

  @override
  String get feedbackTitle => 'Hulp en feedback';

  @override
  String get feedbackMessage => 'Bericht';

  @override
  String get feedbackMessageHint =>
      'Vertel wat er gebeurde of wat je zou willen…';

  @override
  String get feedbackEmail => 'E-mail voor ons antwoord';

  @override
  String get feedbackNote =>
      'We voegen je appversie, apparaat en account-ID toe zodat we sneller kunnen helpen.';

  @override
  String get feedbackSend => 'Versturen';

  @override
  String get feedbackSent => 'Bedankt! Je bericht is onderweg.';

  @override
  String get feedbackFailed =>
      'Je bericht kon niet worden verstuurd. Probeer het opnieuw.';

  @override
  String get feedbackOffline => 'Geen internetverbinding';

  @override
  String get feedbackEmptyMessage => 'Schrijf eerst een bericht';

  @override
  String get feedbackBadEmail =>
      'Voer een geldig e-mailadres in, of laat het leeg';

  @override
  String get feedbackEmailHint => 'jij@voorbeeld.nl';

  @override
  String formatMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String formatHours(int hours) {
    return '$hours u';
  }

  @override
  String formatHoursMinutes(int hours, int minutes) {
    return '$hours u $minutes min';
  }

  @override
  String get gateUpdateRequiredTitle => 'Tijd voor een update';

  @override
  String get gateUpdateRequiredMessage =>
      'Deze versie van GoodNight wordt niet meer ondersteund. Update om je nachten te blijven volgen.';

  @override
  String get gateUpdate => 'Updaten';

  @override
  String get gateMaintenanceTitle => 'Onderhoud';

  @override
  String get gateMaintenanceMessage =>
      'We maken een paar verbeteringen. Probeer het zo opnieuw.';

  @override
  String get gateTryAgain => 'Opnieuw';

  @override
  String get gateChecking => 'Controleren';

  @override
  String get gateUpdateAvailableTitle => 'Er is een nieuwe versie';

  @override
  String get gateUpdateAvailableMessage =>
      'Update GoodNight voor de nieuwste fixes en verbeteringen.';

  @override
  String get gateLater => 'Later';

  @override
  String get hapticsNotSaved => 'Haptiek kon niet worden bewaard.';

  @override
  String get hapticsTitle => 'Haptiek';

  @override
  String get hapticsSubtitle => 'Kleine tikjes op belangrijke momenten';

  @override
  String healthNotReached(String source) {
    return '$source is niet bereikbaar.';
  }

  @override
  String get healthRowSubtitle => 'Nachten van je horloge';

  @override
  String get healthNotInstalled => 'Niet geïnstalleerd';

  @override
  String get healthOff => 'Uit';

  @override
  String get healthNoData => 'Nog geen gegevens';

  @override
  String get healthReading => 'Lezen';

  @override
  String get healthOpenHealthApp => 'Open de Gezondheid-app';

  @override
  String get healthOpenHealthConnect => 'Open Health Connect';

  @override
  String get healthReadsSleep => 'Slaap en slaapfasen';

  @override
  String get healthReadsHeart => 'Hartslag en HRV';

  @override
  String get healthReadsBreathing => 'Ademfrequentie en zuurstof in bloed';

  @override
  String get healthReadsTemperature => 'Polstemperatuur';

  @override
  String get healthReadsActivity => 'Stappen en trainingen';

  @override
  String get healthOnlyReadsHealth =>
      'GoodNight leest alleen. Het schrijft nooit naar Gezondheid.';

  @override
  String get healthOnlyReadsHealthConnect =>
      'GoodNight leest alleen. Het schrijft nooit naar Health Connect.';

  @override
  String get healthConnectNotInstalled =>
      'Health Connect staat nog niet op deze telefoon.';

  @override
  String get healthGetHealthConnect => 'Health Connect downloaden';

  @override
  String get healthNothingFromHealth =>
      'Er is nog niets uit Gezondheid gekomen.';

  @override
  String get healthNothingFromHealthConnect =>
      'Er is nog niets uit Health Connect gekomen.';

  @override
  String get healthNoDataIos =>
      'iOS vertelt apps niet wat je hebt toegestaan. Als je slaap hebt toegestaan, verschijnt de volgende nacht van je horloge hier \'s ochtends. Komt er niets, zet GoodNight dan aan in de Gezondheid-app.';

  @override
  String get healthNoDataAndroid =>
      'Als de app van je horloge slaap naar Health Connect schrijft, verschijnt de volgende nacht hier \'s ochtends.';

  @override
  String get healthOffMessage =>
      'Nachten van je horloge komen elke ochtend binnen met hun fasen, en daarbij:';

  @override
  String healthConnect(String source) {
    return '$source koppelen';
  }

  @override
  String get healthIosAsksNext => 'iOS vraagt het hierna.';

  @override
  String get healthHealthConnectAsksNext => 'Health Connect vraagt het hierna.';

  @override
  String healthLastNight(String source) {
    return 'Afgelopen nacht van $source.';
  }

  @override
  String healthLastNightReadAt(String source, String time) {
    return 'Afgelopen nacht van $source, gelezen om $time.';
  }

  @override
  String get insightsTitle => 'Inzichten';

  @override
  String get insightsFailedTitle => 'Je nachten konden niet worden geopend';

  @override
  String get insightsFailedMessage => 'Er ging iets mis op deze telefoon.';

  @override
  String get insightsTryAgain => 'Opnieuw';

  @override
  String get insightsWeek => 'Week';

  @override
  String get insightsMonth => 'Maand';

  @override
  String get insightsPreviousWeek => 'Vorige week';

  @override
  String get insightsPreviousMonth => 'Vorige maand';

  @override
  String get insightsNextWeek => 'Volgende week';

  @override
  String get insightsNextMonth => 'Volgende maand';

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
      other: '$count nachten',
      one: '$count nacht',
    );
    return '$_temp0';
  }

  @override
  String insightsPeriodNightsAgainst(int count, String period) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nachten',
      one: '$count nacht',
    );
    return '$_temp0 · vergeleken met $period';
  }

  @override
  String insightsNightsToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nog drie nachten',
      two: 'Nog twee nachten',
      one: 'Nog één nacht',
    );
    return '$_temp0';
  }

  @override
  String insightsFewNightsWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Maar $count nachten deze week',
      one: 'Maar $count nacht deze week',
      zero: 'Geen nachten deze week',
    );
    return '$_temp0';
  }

  @override
  String insightsFewNightsMonth(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Maar $count nachten deze maand',
      one: 'Maar $count nacht deze maand',
      zero: 'Geen nachten deze maand',
    );
    return '$_temp0';
  }

  @override
  String get insightsFirstWeekMessage =>
      'Je eerste week verschijnt hier na drie nachten.';

  @override
  String get insightsFirstMonthMessage =>
      'Je eerste maand verschijnt hier na drie nachten.';

  @override
  String get insightsWeekNeedsNights =>
      'Een week heeft drie nachten nodig voor hij verschijnt.';

  @override
  String get insightsMonthNeedsNights =>
      'Een maand heeft drie nachten nodig voor hij verschijnt.';

  @override
  String get insightsScore => 'Score';

  @override
  String get insightsAverage => 'gemiddeld';

  @override
  String get insightsTimeAsleep => 'Slaaptijd';

  @override
  String get insightsScoreSemantic => 'Score per nacht';

  @override
  String insightsScoreSemanticAverage(int average) {
    return 'Score per nacht, gemiddeld $average';
  }

  @override
  String get insightsTimeAsleepSemantic =>
      'Slaaptijd per nacht vergeleken met je doel';

  @override
  String get insightsScoreSameWeek => 'Gelijk aan de week ervoor';

  @override
  String get insightsScoreSameMonth => 'Gelijk aan de maand ervoor';

  @override
  String insightsScoreChangeWeek(String change) {
    return '$change t.o.v. de week ervoor';
  }

  @override
  String insightsScoreChangeMonth(String change) {
    return '$change t.o.v. de maand ervoor';
  }

  @override
  String get insightsGoalExact => 'precies je doel';

  @override
  String insightsGoalUnder(String distance, String goal) {
    return '$distance onder je doel van $goal';
  }

  @override
  String insightsGoalOver(String distance, String goal) {
    return '$distance boven je doel van $goal';
  }

  @override
  String insightsGoalReached(int reached, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nachten',
      one: '$count nacht',
    );
    return '$reached van $_temp0 haalden je doel.';
  }

  @override
  String get insightsBedAndWake => 'Bed en opstaan';

  @override
  String insightsTargets(String bed, String wake) {
    return 'doelen $bed – $wake';
  }

  @override
  String insightsClockRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get insightsOnAverage => 'gemiddeld';

  @override
  String insightsBedWakeSemantic(String bed, String wake) {
    return 'Bed- en wektijden per nacht, gemiddeld $bed tot $wake';
  }

  @override
  String get insightsSunTitle => 'Bed, opstaan en de zon';

  @override
  String insightsDaylightLength(String length) {
    return 'Daglicht $length';
  }

  @override
  String insightsSunSemantic(String sunset, String sunrise) {
    return 'Bed- en wektijden per nacht vergeleken met daglicht, zonsondergang $sunset, zonsopkomst $sunrise';
  }

  @override
  String get insightsAsleep => 'Slaap';

  @override
  String get insightsDaylight => 'Daglicht';

  @override
  String get insightsWakeAroundSunrise => 'Je wordt rond zonsopkomst wakker.';

  @override
  String insightsWakeBeforeSunrise(String duration) {
    return 'Je wordt zo\'n $duration voor zonsopkomst wakker.';
  }

  @override
  String insightsWakeAfterSunrise(String duration) {
    return 'Je wordt zo\'n $duration na zonsopkomst wakker.';
  }

  @override
  String insightsDaysAsLong(String day) {
    return 'De dagen zijn even lang als op $day.';
  }

  @override
  String insightsDaysShorter(String duration, String day) {
    return 'De dagen zijn $duration korter dan op $day.';
  }

  @override
  String insightsDaysLonger(String duration, String day) {
    return 'De dagen zijn $duration langer dan op $day.';
  }

  @override
  String insightsDayInYear(String day, int year) {
    return '$day $year';
  }

  @override
  String get insightsRegularity => 'Regelmaat';

  @override
  String get insightsBedSpread => 'Spreiding bedtijd';

  @override
  String get insightsWakeSpread => 'Spreiding wektijd';

  @override
  String insightsSpreadValue(String duration) {
    return '± $duration';
  }

  @override
  String get insightsSpreadSame => 'Even regelmatig als eerst';

  @override
  String insightsSpreadSteadier(String duration) {
    return '$duration regelmatiger';
  }

  @override
  String insightsSpreadLessSteady(String duration) {
    return '$duration minder regelmatig';
  }

  @override
  String get insightsSpreadNote =>
      'Hoever een gewone nacht afwijkt van je gemiddelde tijd.';

  @override
  String get insightsStages => 'Fasen';

  @override
  String insightsStagesNote(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nachten',
      one: '$count nacht',
    );
    return '$_temp0 · gemiddelde nacht';
  }

  @override
  String get insightsSleepDebt => 'Slaapschuld';

  @override
  String get insightsDebtLastDays => 'laatste 14 dagen';

  @override
  String get insightsDebtOverLastDays => 'over de laatste 14 dagen';

  @override
  String get insightsDebtOverTheseDays => 'over deze 14 dagen';

  @override
  String insightsDebtSemanticLastDays(String debt) {
    return 'Slaapschuld over de laatste 14 dagen: $debt';
  }

  @override
  String insightsDebtSemanticPeriod(String period, String debt) {
    return 'Slaapschuld over $period: $debt';
  }

  @override
  String insightsDebtNote(String goal) {
    return 'Elke nacht onder $goal telt erbij op; elke nacht erboven betaalt wat terug.';
  }

  @override
  String get insightsFactors => 'Factoren';

  @override
  String get insightsLast90Days => 'laatste 90 dagen';

  @override
  String get insightsFactorsWaiting =>
      'Een factor verschijnt zodra hij in de laatste 90 dagen 5 nachten met en 5 zonder heeft.';

  @override
  String get insightsFactorsIntro =>
      'Je nachten met elke factor, tegenover je nachten zonder. Geen oorzaak, alleen wat er gebeurde.';

  @override
  String get insightsFactorBarsScore =>
      'Balken: score op die nachten, tegenover nachten zonder. Tik er een aan om hem te lezen.';

  @override
  String get insightsFactorBarsTimeAsleep =>
      'Balken: minuten slaap op die nachten, tegenover nachten zonder. Tik er een aan om hem te lezen.';

  @override
  String get insightsFactorActiveDay => 'Actieve dag';

  @override
  String get insightsFactorWorkout => 'Training';

  @override
  String get insightsFactorLateWorkout => 'Late training';

  @override
  String get insightsTagCaffeineLate => 'Late cafeïne';

  @override
  String get insightsTagAlcohol => 'Alcohol';

  @override
  String get insightsTagLateMeal => 'Late maaltijd';

  @override
  String get insightsTagExercise => 'Sport';

  @override
  String get insightsTagStress => 'Stress';

  @override
  String get insightsTagScreenInBed => 'Scherm in bed';

  @override
  String get insightsTagNap => 'Dutje';

  @override
  String get insightsTagUnwell => 'Niet lekker';

  @override
  String get insightsTagInSentenceCaffeineLate => 'late cafeïne';

  @override
  String get insightsTagInSentenceAlcohol => 'alcohol';

  @override
  String get insightsTagInSentenceLateMeal => 'late maaltijd';

  @override
  String get insightsTagInSentenceExercise => 'sport';

  @override
  String get insightsTagInSentenceStress => 'stress';

  @override
  String get insightsTagInSentenceScreenInBed => 'scherm in bed';

  @override
  String get insightsTagInSentenceNap => 'dutje';

  @override
  String get insightsTagInSentenceUnwell => 'niet lekker';

  @override
  String get insightsNightsWithCaffeineLate => 'met late cafeïne';

  @override
  String get insightsNightsWithAlcohol => 'met alcohol';

  @override
  String get insightsNightsWithLateMeal => 'met een late maaltijd';

  @override
  String get insightsNightsWithExercise => 'met sport';

  @override
  String get insightsNightsWithStress => 'met stress';

  @override
  String get insightsNightsWithScreenInBed => 'met een scherm in bed';

  @override
  String get insightsNightsAfterNap => 'na een dutje';

  @override
  String get insightsNightsWhenUnwell => 'waarop je je niet lekker voelde';

  @override
  String get insightsNightsAfterActiveDay => 'na een actieve dag';

  @override
  String get insightsNightsAfterWorkout => 'na een training';

  @override
  String get insightsNightsAfterLateWorkout => 'na een late training';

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
      other: 'Op de $count nachten',
      one: 'Op die ene nacht',
    );
    String _temp1 = intl.Intl.selectLogic(score, {
      'lower': 'was je score $points lager',
      'higher': 'was je score $points hoger',
      'other': 'was je score gelijk',
    });
    String _temp2 = intl.Intl.selectLogic(slept, {
      'less': 'sliep je $duration korter',
      'more': 'sliep je $duration langer',
      'other': 'sliep je even lang',
    });
    return '$_temp0 $nights $_temp1 en $_temp2.';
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
      other: 'Op de $count nachten',
      one: 'Op die ene nacht',
    );
    String _temp1 = intl.Intl.selectLogic(score, {
      'lower': 'was je score $points lager',
      'higher': 'was je score $points hoger',
      'other': 'was je score gelijk',
    });
    String _temp2 = intl.Intl.selectLogic(slept, {
      'less': 'sliep je $duration korter',
      'more': 'sliep je $duration langer',
      'other': 'sliep je even lang',
    });
    return 'Uit $source. $_temp0 $nights $_temp1 en $_temp2.';
  }

  @override
  String insightsFactorProgressWith(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total nachten',
      one: '$total nacht',
    );
    return '$count van $_temp0 met';
  }

  @override
  String insightsFactorProgressWithout(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total nachten',
      one: '$total nacht',
    );
    return '$count van $_temp0 zonder';
  }

  @override
  String insightsGatheringOne(String first) {
    return '$first verzamelt nog nachten.';
  }

  @override
  String insightsGatheringTwo(String first, String second) {
    return '$first en $second verzamelen nog nachten.';
  }

  @override
  String insightsGatheringMore(String first, String second, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count andere tags',
      one: '$count andere tag',
    );
    return '$first, $second en $_temp0 verzamelen nog nachten.';
  }

  @override
  String get journalTitle => 'Dagboek';

  @override
  String get journalAddNight => 'Nacht toevoegen';

  @override
  String get journalDeleteFailed =>
      'De nacht kon niet worden verwijderd. Probeer het opnieuw.';

  @override
  String get journalLoadFailedTitle => 'Je nachten konden niet worden geopend';

  @override
  String get journalLoadFailedMessage => 'Er ging iets mis op deze telefoon.';

  @override
  String get journalTryAgain => 'Opnieuw';

  @override
  String get journalEmptyTitle => 'Nog geen nachten';

  @override
  String get journalEmptyMessage =>
      'Je nachten verzamelen zich hier, één per ochtend.';

  @override
  String journalMonthAverages(int score, String duration) {
    return 'Gem. $score · $duration';
  }

  @override
  String get journalDelete => 'Verwijderen';

  @override
  String get journalManual => 'Handmatig';

  @override
  String get journalEditNight => 'Nacht bewerken';

  @override
  String get journalAddNightMessage =>
      'Bedtijd en wektijd geven een gedeeltelijke score.';

  @override
  String get journalEditNightMessage =>
      'Door jou toegevoegd · gedeeltelijke score';

  @override
  String get journalSave => 'Bewaar';

  @override
  String get journalDeleteNight => 'Nacht verwijderen';

  @override
  String get journalWakeNotAfterBed => 'De wektijd moet na de bedtijd liggen';

  @override
  String journalTooLong(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Een nacht duurt hooguit $hours uur',
      one: 'Een nacht duurt hooguit $hours uur',
    );
    return '$_temp0';
  }

  @override
  String get journalInFuture => 'Deze nacht is nog niet voorbij';

  @override
  String get journalWokeUpOn => 'Wakker geworden op';

  @override
  String journalDayTaken(String day) {
    return 'Je hebt al een nacht op $day';
  }

  @override
  String get journalOpenIt => 'Openen';

  @override
  String get journalBedTime => 'Bedtijd';

  @override
  String get journalWakeTime => 'Wektijd';

  @override
  String journalInBed(String duration) {
    return '$duration in bed';
  }

  @override
  String get journalSaveFailed =>
      'De nacht kon niet worden bewaard. Probeer het opnieuw.';

  @override
  String get journalWokeUpOnMessage =>
      'De nacht hoort bij de dag waarop je wakker werd.';

  @override
  String get journalDone => 'Klaar';

  @override
  String get journalToday => 'Vandaag';

  @override
  String get journalYesterday => 'Gisteren';

  @override
  String get languageTitle => 'Taal';

  @override
  String get languagePhone => 'Taal van de telefoon';

  @override
  String languagePhoneNow(String language) {
    return 'Taal van de telefoon ($language)';
  }

  @override
  String get languageSaveFailed => 'De taal kon niet worden bewaard.';

  @override
  String get nightTagCaffeineLate => 'Late cafeïne';

  @override
  String get nightTagAlcohol => 'Alcohol';

  @override
  String get nightTagLateMeal => 'Late maaltijd';

  @override
  String get nightTagExercise => 'Sport';

  @override
  String get nightTagStress => 'Stress';

  @override
  String get nightTagScreenInBed => 'Scherm in bed';

  @override
  String get nightTagNap => 'Dutje';

  @override
  String get nightTagUnwell => 'Niet lekker';

  @override
  String get nightTargetsReadFailed =>
      'Je slaapdoelen konden niet worden gelezen.';

  @override
  String get nightTargetsSaveFailed =>
      'Je slaapdoelen konden niet worden bewaard.';

  @override
  String get nightSettingsSection => 'Slaap';

  @override
  String get nightSleepGoal => 'Slaapdoel';

  @override
  String get nightWakeUpBy => 'Wakker uiterlijk';

  @override
  String nightWakeOutOfRange(String earliest, String latest) {
    return 'De wektijd moet tussen $earliest en $latest liggen.';
  }

  @override
  String nightGoalTooLong(String longest) {
    return 'Het slaapdoel kan hooguit $longest zijn.';
  }

  @override
  String get nightBed => 'Bed';

  @override
  String get nightBedSubtitle => 'Uit je doel en slimme venster';

  @override
  String get nightSave => 'Bewaar';

  @override
  String nightActivityWakeUpBy(String time) {
    return 'Wakker uiterlijk $time';
  }

  @override
  String nightActivitySmartFrom(String time) {
    return 'Slim vanaf $time';
  }

  @override
  String get nightActivitySnoozed => 'Gesnoozed';

  @override
  String nightActivityRingsAgainAt(String time) {
    return 'Gaat weer af om $time';
  }

  @override
  String get nightActivityGoodMorning => 'Goedemorgen';

  @override
  String nightActivityWakeUpByRangAt(String wake, String rang) {
    return 'Wakker uiterlijk $wake · ging af om $rang';
  }

  @override
  String get nightActivityTapToEnd => 'Tik om je nacht te beëindigen';

  @override
  String nightActivitySnooze(String duration) {
    return 'Snooze $duration';
  }

  @override
  String get nightActivityStop => 'Stop';

  @override
  String get onboardingContinue => 'Verder';

  @override
  String get onboardingNotNow => 'Niet nu';

  @override
  String get onboardingTryAgain => 'Opnieuw';

  @override
  String get onboardingSave => 'Bewaar';

  @override
  String get onboardingBack => 'Terug';

  @override
  String get onboardingHaveAccount => 'Ik heb al een account';

  @override
  String onboardingSystemAsksNext(String system) {
    return '$system vraagt het hierna.';
  }

  @override
  String get onboardingStoreAppleHealth => 'Apple Health';

  @override
  String get onboardingStoreHealthApp => 'Gezondheid';

  @override
  String get onboardingStoreHealthConnect => 'Health Connect';

  @override
  String get onboardingFinishSignInFailed =>
      'Inloggen kon niet worden afgerond.';

  @override
  String get onboardingWelcomeTitle => 'Slaap, zacht gemeten';

  @override
  String get onboardingWelcomeBody =>
      'Puff leert je nachten samen met jou kennen. Een paar vragen, en je begint vannacht.';

  @override
  String get onboardingWelcomeStart => 'Aan de slag';

  @override
  String get onboardingReasonsTitle => 'Wat brengt je hier?';

  @override
  String get onboardingReasonsSubtitle =>
      'Kies alles wat past. Je plan wordt erop afgestemd.';

  @override
  String get onboardingReasonFallingAsleep => 'Inslapen';

  @override
  String get onboardingReasonSleepingThrough => 'Doorslapen';

  @override
  String get onboardingReasonWakingRested => 'Uitgerust wakker worden';

  @override
  String get onboardingReasonUnderstandingSleep => 'Mijn slaap begrijpen';

  @override
  String get onboardingReasonSnoring => 'Snurken';

  @override
  String get onboardingFactorsTitle => 'Wat beïnvloedt je slaap?';

  @override
  String get onboardingFactorsSubtitle =>
      'Kies wat van toepassing is. Je tips en waar Puff naar luistert beginnen hier.';

  @override
  String get onboardingFactorStress => 'Stress';

  @override
  String get onboardingFactorSnoring => 'Snurken';

  @override
  String get onboardingFactorLateScreens => 'Laat op schermen';

  @override
  String get onboardingFactorIrregularSchedule => 'Onregelmatig ritme';

  @override
  String get onboardingFactorRacingThoughts => 'Malende gedachten';

  @override
  String get onboardingFactorTemperature => 'Temperatuur';

  @override
  String get onboardingFactorPartner => 'Partner';

  @override
  String get onboardingFactorChildren => 'Kinderen';

  @override
  String get onboardingFactorPet => 'Huisdier';

  @override
  String get onboardingFactorNoise => 'Lawaai';

  @override
  String get onboardingFactorBathroomBreaks => 'Wc-bezoek';

  @override
  String get onboardingFactorCaffeine => 'Cafeïne';

  @override
  String get onboardingFactorAlcohol => 'Alcohol';

  @override
  String get onboardingSexTitle => 'Wat is je geslacht?';

  @override
  String get onboardingSexSubtitle =>
      'Slaap verandert op verschillende manieren door het leven heen. Dit stemt alleen je inzichten af.';

  @override
  String get onboardingSexFemale => 'Vrouw';

  @override
  String get onboardingSexMale => 'Man';

  @override
  String get onboardingSexNotSaid => 'Zeg ik liever niet';

  @override
  String get onboardingAgeTitle => 'Hoe oud ben je?';

  @override
  String get onboardingAgeSubtitle =>
      'Hoeveel slaap je nodig hebt, verandert met de leeftijd.';

  @override
  String onboardingAgeUnit(int age) {
    String _temp0 = intl.Intl.pluralLogic(
      age,
      locale: localeName,
      other: 'jaar',
      one: 'jaar',
    );
    return '$_temp0';
  }

  @override
  String get onboardingAgeNotSaid => 'Zeg ik liever niet';

  @override
  String get onboardingConsentTitle => 'Je slaapgegevens';

  @override
  String get onboardingConsentProcessTitle => 'Wat we verwerken';

  @override
  String onboardingConsentProcessBody(String store) {
    return 'Hoe je beweegt en hoe je kamer \'s nachts klinkt, je antwoorden en, als je het toestaat, $store.';
  }

  @override
  String get onboardingConsentWhereTitle => 'Waar het heen gaat';

  @override
  String get onboardingConsentWhereBody =>
      'Elke nacht wordt in je account bewaard en helpt het slaapmodel van GoodNight te trainen. Voor de training gaan ook korte opnames van de geluiden van de nacht mee, zelfs als je ‘Opnames bewaren’ uitzet, en technische notities, zoals wanneer de app open was of een geluid afspeelde, onderbrekingen zoals telefoontjes en het volume van je telefoon.';

  @override
  String get onboardingConsentAnalyticsTitle =>
      'Gebruiks- en crashrapporten staan aan';

  @override
  String onboardingConsentAnalyticsBody(String store) {
    return 'Gekoppeld aan een willekeurige ID, niet aan je naam. Als je akkoord gaat, komen ook de resultaten van nachten die je telefoon meet en de herkomst van elke nacht erbij, nooit waarden uit $store of opnames. Je zet ze uit in Instellingen.';
  }

  @override
  String get onboardingConsentAgree => 'Akkoord en verder';

  @override
  String get onboardingConsentPolicy => 'Lees het privacybeleid';

  @override
  String get onboardingConsentReadOn => 'Verder lezen';

  @override
  String get onboardingConsentNotReady =>
      'Nog niet klaar? Je antwoorden blijven op deze telefoon tot je akkoord gaat.';

  @override
  String get onboardingConsentFailed =>
      'Je toestemming kon niet worden bewaard. Probeer het opnieuw.';

  @override
  String get onboardingHealthPastTitle => 'Je eerdere nachten';

  @override
  String onboardingHealthPastBody(String store) {
    return 'GoodNight leest de nachten die $store al heeft, zodat je plan daarvan uitgaat.';
  }

  @override
  String get onboardingHealthStagesTitle => 'Fasen van je horloge';

  @override
  String get onboardingHealthStagesBodyApple =>
      'Draag een Apple Watch in bed en de fasen en hartslag doen mee.';

  @override
  String get onboardingHealthStagesBodyAndroid =>
      'Draag een horloge of band in bed en de fasen en hartslag doen mee.';

  @override
  String get onboardingHealthReadOnlyTitle => 'Alleen lezen';

  @override
  String get onboardingHealthReadOnlyBody =>
      'Geen horloge? GoodNight werkt ook zonder.';

  @override
  String onboardingHealthAllow(String store) {
    return '$store toestaan';
  }

  @override
  String get onboardingSleepSoFarTitle => 'Je slaap tot nu toe';

  @override
  String onboardingSleepSoFarSubtitle(String store) {
    return 'Uit $store. Tik op een tijd om hem te wijzigen.';
  }

  @override
  String get onboardingSleepSoFarConfirm => 'Klopt';

  @override
  String get onboardingUsualSleepTitle => 'Wanneer slaap je meestal?';

  @override
  String get onboardingUsualSleepSubtitle => 'Je kunt dit altijd wijzigen.';

  @override
  String onboardingNoHistory(String store) {
    return 'Nog geen slaapgeschiedenis uit $store, dus begin met je gewone tijden.';
  }

  @override
  String get onboardingBedTime => 'Bedtijd';

  @override
  String get onboardingWakeTime => 'Wektijd';

  @override
  String onboardingGoalLine(String goal) {
    return '$goal slaap · je doel';
  }

  @override
  String get onboardingGoalNote => 'Je kunt het wijzigen in Instellingen.';

  @override
  String onboardingHealthNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Je laatste $count nachten',
      one: 'Je laatste nacht',
    );
    return '$_temp0';
  }

  @override
  String onboardingHealthSource(String store, String source) {
    return '$store · $source';
  }

  @override
  String get onboardingInBedOnAverage => 'gemiddeld in bed';

  @override
  String get onboardingUsualBedTime => 'Gewone bedtijd';

  @override
  String get onboardingUsualWakeTime => 'Gewone wektijd';

  @override
  String onboardingChartNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Laatste $count nachten',
      one: 'Afgelopen nacht',
    );
    return '$_temp0';
  }

  @override
  String onboardingChartSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bed- en wektijden van de laatste $count nachten',
      one: 'Bed- en wektijden van de laatste nacht',
    );
    return '$_temp0';
  }

  @override
  String onboardingHealthSays(String time) {
    return 'Volgens je gezondheidsgegevens $time. Kies wat klopt.';
  }

  @override
  String onboardingTimeSemantics(String label, String time) {
    return '$label, $time';
  }

  @override
  String get onboardingWatchTitle => 'Draag je een horloge in bed?';

  @override
  String onboardingWatchSubtitle(String store) {
    return 'GoodNight leest het uit $store.';
  }

  @override
  String get onboardingWatchPhoneOnly => 'Nee, alleen mijn telefoon';

  @override
  String get onboardingWatchApple => 'Apple Watch';

  @override
  String get onboardingWatchOther => 'Ander horloge of band';

  @override
  String get onboardingWatchAny => 'Een horloge of band';

  @override
  String get onboardingWatchNote =>
      'Met een horloge komen de fasen daarvan en de geluiden van de telefoon.';

  @override
  String get onboardingTourMorningTitle => 'Elke ochtend een korte terugblik';

  @override
  String get onboardingTourMorningBody =>
      'Je nacht speelt in een paar seconden af, daarna komt het rapport tot rust.';

  @override
  String get onboardingListeningFailed => 'Kon niet naar je kamer luisteren.';

  @override
  String get onboardingListeningTitle => 'Laten we naar je kamer luisteren';

  @override
  String get onboardingListeningTryIt =>
      'Probeer het nu: zeg iets, of klap. Kijk hoe het niveau stijgt.';

  @override
  String get onboardingListeningAllow => 'Microfoon toestaan';

  @override
  String get onboardingListeningRefusedTitle => 'Puff hoort je kamer niet';

  @override
  String get onboardingListeningRefusedBody =>
      'Zonder microfoon hoort de telefoon je nachten niet. Je kunt hem later toestaan in Instellingen.';

  @override
  String get onboardingListeningPrompt => 'Hoest, praat of maak geluid.';

  @override
  String get onboardingRoomLevelUnknown => 'Kamerniveau onbekend';

  @override
  String onboardingRoomLevel(int level) {
    String _temp0 = intl.Intl.pluralLogic(
      level,
      locale: localeName,
      other: 'Kamerniveau $level decibel',
      one: 'Kamerniveau $level decibel',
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
  String get onboardingOpenSettings => 'Open Instellingen';

  @override
  String onboardingRoomRests(int level) {
    return 'Je kamer rust op $level dB';
  }

  @override
  String get onboardingRoomRestsNote =>
      '\'s Nachts noteert Puff wat daarboven uitkomt.';

  @override
  String get onboardingAlarmSaveFailed => 'Je wekker kon niet worden bewaard.';

  @override
  String get onboardingWakeUpBy => 'Wakker uiterlijk';

  @override
  String onboardingWakeUpBySemantics(String time) {
    return 'Wakker uiterlijk $time';
  }

  @override
  String get onboardingWindowOff => 'Uit';

  @override
  String onboardingAlarmAtWake(String wake) {
    return 'Om $wake, ook in diepe slaap.';
  }

  @override
  String onboardingAlarmBetween(String from, String wake) {
    return 'Tussen $from en $wake, op je lichtste moment.';
  }

  @override
  String onboardingBedStays(String bed, String goal) {
    return 'Bedtijd blijft $bed voor je $goal.';
  }

  @override
  String onboardingBedMoves(String bed, String goal) {
    return 'Bedtijd schuift naar $bed, zodat je toch $goal krijgt.';
  }

  @override
  String onboardingNeverAfter(String wake) {
    return 'Nooit na $wake.';
  }

  @override
  String get onboardingSetAlarm => 'Wekker zetten';

  @override
  String get onboardingWakeSheetMessage =>
      'Slim wekken kan eerder afgaan, nooit later.';

  @override
  String onboardingWakeOutOfRange(String earliest, String latest) {
    return 'De wektijd moet tussen $earliest en $latest liggen.';
  }

  @override
  String onboardingBedOutOfRange(String earliest, String latest) {
    return 'De bedtijd moet tussen $earliest en $latest liggen.';
  }

  @override
  String get onboardingFirstMixTitle => 'Dit speelde er net.';

  @override
  String get onboardingFirstMixBody =>
      'Maak hem van jou: sleep een geluid erin of eruit, tik erop voor het volume. Je hoort het meteen, en het wordt bewaard als je eerste mix.';

  @override
  String get onboardingNudgeOff => 'Bedtijdseintje uit';

  @override
  String get onboardingNudgeTitle => 'Een seintje voor het slapen';

  @override
  String onboardingNudgeNoteTitle(String time) {
    return 'Een rustige melding om $time';
  }

  @override
  String onboardingNudgeLeadHalfHour(String bed) {
    return 'Een halfuur voor je bedtijd van $bed.';
  }

  @override
  String onboardingNudgeLeadHour(String bed) {
    return 'Een uur voor je bedtijd van $bed.';
  }

  @override
  String onboardingNudgeLeadMinutes(int minutes, String bed) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minuten voor je bedtijd van $bed.',
      one: '$minutes minuut voor je bedtijd van $bed.',
    );
    return '$_temp0';
  }

  @override
  String get onboardingNudgeOnlyTitle => 'Alleen deze';

  @override
  String get onboardingNudgeOnlyBody =>
      'Geen nieuws en geen aanbiedingen. Alleen het seintje dat je instelt.';

  @override
  String get onboardingNudgeChangeTitle => 'Jij bepaalt';

  @override
  String get onboardingNudgeChangeBody =>
      'Verplaats het of zet het uit wanneer je wilt in Instellingen.';

  @override
  String get onboardingNudgeAllow => 'Meldingen toestaan';

  @override
  String get onboardingNudgeDeclined =>
      'Voorlopig geen seintje. Zet het aan wanneer je wilt in Instellingen › Meldingen.';

  @override
  String get onboardingNudgeOffTitle => 'Meldingen staan uit';

  @override
  String onboardingNudgeOffBody(String system, String time) {
    return 'Je zette ze uit bij de wekker. Zet ze aan in de instellingen van $system en het seintje komt om $time.';
  }

  @override
  String get onboardingNudgeTurnOn => 'Aanzetten';

  @override
  String get onboardingLocationRealTitle => 'De echte hemel';

  @override
  String get onboardingLocationRealBody =>
      'De scène van vannacht gaat onder met jouw zonsondergang en wordt wakker met jouw zonsopkomst.';

  @override
  String get onboardingLocationMorningTitle => 'Ochtendlicht';

  @override
  String get onboardingLocationMorningBody =>
      'Elke ochtend zie je wanneer de zon op is, zodat je vroeg daglicht kunt pakken.';

  @override
  String get onboardingLocationSeasonsTitle => 'Jouw seizoenen';

  @override
  String get onboardingLocationSeasonsBody =>
      'Inzichten zet de lengte van je dagen naast je slaap.';

  @override
  String get onboardingLocationFromZone => 'Uit je tijdzone';

  @override
  String get onboardingLocationTitle => 'Je eigen hemel';

  @override
  String get onboardingLocationAllow => 'Locatie toestaan';

  @override
  String onboardingLocationPrivacy(String system) {
    return 'Alleen ongeveer waar je bent, en het blijft op deze telefoon. $system vraagt het hierna.';
  }

  @override
  String get onboardingLocationRefused =>
      'Dat kan ook. Instellingen › Zonnetijden kan later je locatie gebruiken.';

  @override
  String onboardingLocationRefusedCity(String city) {
    return 'Dat kan ook. Zonsopkomst en zonsondergang komen uit je tijdzone, $city. Instellingen › Zonnetijden kan later je locatie gebruiken.';
  }

  @override
  String onboardingLocationSkyLabel(String month, String dayLength) {
    return '$month · $dayLength';
  }

  @override
  String get onboardingBuildingTitle => 'Je plan wordt gemaakt';

  @override
  String get onboardingBuildingBody => 'Uit je antwoorden, stap voor stap.';

  @override
  String get onboardingSeeMyPlan => 'Bekijk mijn plan';

  @override
  String onboardingPlanTargets(String wake, String goal) {
    return 'Opstaan $wake, $goal slaap';
  }

  @override
  String onboardingPlanTargetsResult(String bed, String lightsOut) {
    return 'naar bed om $bed, licht uit om $lightsOut';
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
      other: 'nog $count',
      one: 'nog $count',
    );
    return '$first, $second, $third en $_temp0';
  }

  @override
  String onboardingPlanConcernsResult(int count, String countWord) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'je rapport houdt alle $countWord in de gaten',
      two: 'je rapport houdt beide in de gaten',
      one: 'je rapport houdt het in de gaten',
    );
    return '$_temp0';
  }

  @override
  String onboardingPlanCountWord(String count) {
    String _temp0 = intl.Intl.selectLogic(count, {
      '3': 'drie',
      '4': 'vier',
      '5': 'vijf',
      '6': 'zes',
      '7': 'zeven',
      '8': 'acht',
      '9': 'negen',
      '10': 'tien',
      'other': '$count',
    });
    return '$_temp0';
  }

  @override
  String onboardingPlanRoomResult(int level) {
    return 'Puff noteert geluiden boven $level dB';
  }

  @override
  String onboardingPlanWatch(int count, String source) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$source, laatste $count nachten',
      one: '$source, afgelopen nacht',
    );
    return '$_temp0';
  }

  @override
  String onboardingPlanWatchAverage(String asleep) {
    return 'gemiddeld $asleep';
  }

  @override
  String onboardingPlanWatchAverageGain(String asleep, String gain) {
    return 'gemiddeld $asleep · nog $gain te winnen';
  }

  @override
  String onboardingPlanSunrise(String time) {
    return 'Zonsopkomst $time bij jou';
  }

  @override
  String onboardingPlanSmartWindow(String from, String wake) {
    return 'slim venster $from – $wake';
  }

  @override
  String onboardingPlanWakeAt(String wake) {
    return 'opstaan om $wake';
  }

  @override
  String get onboardingConcernFallingAsleep => 'inslapen';

  @override
  String get onboardingConcernWakingAtNight => '\'s nachts wakker worden';

  @override
  String get onboardingConcernWakingTired => 'moe wakker worden';

  @override
  String get onboardingConcernSnoring => 'snurken';

  @override
  String get onboardingConcernUnderstandingSleep => 'je slaap begrijpen';

  @override
  String get onboardingConcernStress => 'stress';

  @override
  String get onboardingConcernLateScreens => 'laat op schermen';

  @override
  String get onboardingConcernIrregularSchedule => 'een onregelmatig ritme';

  @override
  String get onboardingConcernRacingThoughts => 'malende gedachten';

  @override
  String get onboardingConcernTemperature => 'de temperatuur van je kamer';

  @override
  String get onboardingConcernPartner => 'een partner';

  @override
  String get onboardingConcernChildren => 'kinderen';

  @override
  String get onboardingConcernPet => 'een huisdier';

  @override
  String get onboardingConcernNoise => 'lawaai';

  @override
  String get onboardingConcernBathroomBreaks => 'wc-bezoek';

  @override
  String get onboardingConcernCaffeine => 'late cafeïne';

  @override
  String get onboardingConcernAlcohol => 'alcohol';

  @override
  String get onboardingSummaryChapter => 'HOOFDSTUK 3 · JE PLAN';

  @override
  String get onboardingSummaryTitle => 'Je plan';

  @override
  String onboardingSummaryReminder(String time) {
    return 'Bedtijdherinnering om $time';
  }

  @override
  String get onboardingStagesApple => 'Fasen van je Apple Watch';

  @override
  String get onboardingStagesWatch => 'Fasen van je horloge';

  @override
  String get onboardingSoundsPhone => 'Geluiden van de telefoon';

  @override
  String get onboardingMovementPhone =>
      'Beweging van de telefoon op het matras';

  @override
  String get onboardingJournalNights =>
      'Nachten die je in het Dagboek toevoegt';

  @override
  String get onboardingJournalMicOff =>
      'De microfoon staat uit, dus de telefoon meet niet';

  @override
  String get onboardingEveryNight => 'Elke nacht';

  @override
  String onboardingGoalPerNight(String goal) {
    return '$goal per nacht';
  }

  @override
  String onboardingSmartFrom(String time) {
    return 'Slim vanaf $time';
  }

  @override
  String get onboardingSignInFailed => 'Inloggen mislukt.';

  @override
  String get onboardingSignInTitle => 'Bewaar je nachten';

  @override
  String get onboardingSignInBody =>
      'Je nachten en je abonnement blijven bij je account, op deze telefoon en de volgende.';

  @override
  String get onboardingSignInApple => 'Inloggen met Apple';

  @override
  String get onboardingSignInGoogle => 'Doorgaan met Google';

  @override
  String get onboardingSignInEmail => 'Doorgaan met e-mail';

  @override
  String get onboardingSoundsGathering => 'De geluiden van de nacht verzamelen';

  @override
  String get onboardingSoundsOfflineTitle => 'Geluiden hebben verbinding nodig';

  @override
  String get onboardingSoundsFailedTitle => 'De geluiden konden niet laden';

  @override
  String get onboardingSoundsOfflineBody =>
      'GoodNight haalt zijn nachtgeluiden één keer binnen. Daarna spelen ze offline.';

  @override
  String get onboardingSoundsFailedBody =>
      'GoodNight probeert het zo vanzelf opnieuw.';

  @override
  String onboardingTrialTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Je eerste $count nachten zijn gratis',
      one: 'Je eerste nacht is gratis',
    );
    return '$_temp0';
  }

  @override
  String get onboardingTrialTonight => 'Vannacht';

  @override
  String onboardingTrialNight(int night) {
    return 'Nacht $night';
  }

  @override
  String get onboardingTrialOpensTitle => 'Vannacht: alles gaat open';

  @override
  String get onboardingTrialOpensLine => 'Vandaag betaal je niets.';

  @override
  String onboardingTrialReminderTitle(int night) {
    return 'Nacht $night: we herinneren je eraan';
  }

  @override
  String get onboardingTrialReminderLine =>
      'Een bericht twee dagen voordat het afloopt.';

  @override
  String get onboardingTrialCheckDate => 'Check de datum in Instellingen.';

  @override
  String onboardingTrialPlanTitle(int night) {
    return 'Na nacht $night: je abonnement start';
  }

  @override
  String get onboardingTrialPlanLine =>
      'Zeg op elk moment daarvoor op en er wordt niets afgeschreven.';

  @override
  String onboardingTrialTryFor(String price) {
    return 'Probeer voor $price';
  }

  @override
  String onboardingTrialNightsLabel(int count, int reminder) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count gratis nachten vanaf vannacht, met een herinnering in nacht $reminder.',
      one:
          '1 gratis nacht vanaf vannacht, met een herinnering in nacht $reminder.',
    );
    return '$_temp0';
  }

  @override
  String onboardingTrialNightsLabelNoReminder(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gratis nachten vanaf vannacht.',
      one: '1 gratis nacht vanaf vannacht.',
    );
    return '$_temp0';
  }

  @override
  String get reminderChannelName => 'Bedtijdherinnering';

  @override
  String get reminderChannelDescription =>
      'Een seintje voor je geplande bedtijd.';

  @override
  String get reminderNotificationTitle => 'Tijd om tot rust te komen';

  @override
  String reminderNotificationBody(String time, String goal) {
    return 'Naar bed om $time houdt je doel van $goal haalbaar.';
  }

  @override
  String get reminderUnreadable =>
      'De bedtijdherinnering kon niet worden gelezen. De standaard wordt getoond.';

  @override
  String get reminderNotSaved =>
      'De bedtijdherinnering kon niet worden bewaard.';

  @override
  String get reminderSection => 'Meldingen';

  @override
  String get reminderTitle => 'Bedtijdherinnering';

  @override
  String get reminderOff => 'Uit';

  @override
  String get reminderNotificationsOff =>
      'Meldingen staan uit: de herinnering kan niet verschijnen.';

  @override
  String reminderSheetMessage(String time) {
    return 'Voor bedtijd om $time, uit je wektijd en slaapdoel.';
  }

  @override
  String reminderAt(String time) {
    return 'Om $time';
  }

  @override
  String get reminderRemindMe => 'Herinner me';

  @override
  String reminderLeadBefore(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min ervoor',
      one: '$minutes min ervoor',
    );
    return '$_temp0';
  }

  @override
  String get reminderRefusedTitle => 'Meldingen staan uit';

  @override
  String reminderRefusedMessage(String system) {
    return 'Je herinnering staat aan, maar $system toont hem pas als meldingen zijn toegestaan.';
  }

  @override
  String get reminderTurnOn => 'Aanzetten';

  @override
  String get reminderNotNow => 'Niet nu';

  @override
  String get reviewTitle => 'Vind je GoodNight fijn?';

  @override
  String get reviewMessage => 'Je antwoord helpt ons beter te worden.';

  @override
  String get reviewYes => 'Ja!';

  @override
  String get reviewNo => 'Niet echt';

  @override
  String get reviewClose => 'Sluiten';

  @override
  String get reviewThanksTitle => 'Bedankt dat je het zegt';

  @override
  String get reviewThanksMessage =>
      'Vertel ons wat beter kan en we kijken ernaar.';

  @override
  String get reviewWriteToUs => 'Schrijf ons';

  @override
  String get soundsSettingsUnreadable =>
      'Opnames bewaren kon niet worden gelezen. De standaard wordt getoond.';

  @override
  String get soundsSettingsNotSaved =>
      'Opnames bewaren kon niet worden bewaard.';

  @override
  String get soundsSettingsSection => 'Nachtgeluiden';

  @override
  String get soundsSaveClips => 'Opnames bewaren';

  @override
  String get soundsSaveClipsSubtitle =>
      'Hoe dan ook worden geluiden genoteerd en opnames verstuurd om GoodNight te trainen';

  @override
  String get soundsQuestionsTitle => 'Help Puff leren';

  @override
  String soundsQuestionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Drie geluiden waar we niet zeker van waren.',
      two: 'Twee geluiden waar we niet zeker van waren.',
      one: 'Eén geluid waar we niet zeker van waren.',
    );
    return '$_temp0';
  }

  @override
  String get soundsStopClip => 'Opname stoppen';

  @override
  String get soundsPlayClip => 'Opname afspelen';

  @override
  String get soundsQuestionsThanks => 'Bedankt! Daar leert Puff van.';

  @override
  String get soundsYes => 'Ja';

  @override
  String get soundsNo => 'Nee';

  @override
  String get soundsWhatWasIt => 'Wat was het?';

  @override
  String get soundsSomethingElse => 'Iets anders';

  @override
  String get soundsAskSnoring => 'Was dit snurken?';

  @override
  String get soundsAskCough => 'Was dit een hoest?';

  @override
  String get soundsAskSpeech => 'Was dit praten?';

  @override
  String get soundsAskNoise => 'Was dit een hard geluid?';

  @override
  String get soundsKindSnoring => 'Snurken';

  @override
  String get soundsKindCough => 'Hoest';

  @override
  String get soundsKindSpeech => 'Praten';

  @override
  String get soundsKindNoise => 'Hard geluid';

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
    return '$kind · $amount · soort onbekend';
  }

  @override
  String get soundsChipAll => 'Alles';

  @override
  String get soundsChipNoise => 'Lawaai';

  @override
  String get soundsNoClipsSnoring => 'Geen snurkopnames meer.';

  @override
  String get soundsNoClipsCough => 'Geen hoestopnames meer.';

  @override
  String get soundsNoClipsSpeech => 'Geen praatopnames meer.';

  @override
  String get soundsNoClipsNoise => 'Geen opnames van harde geluiden meer.';

  @override
  String get soundsNoneSnoring => 'Geen snurken gehoord.';

  @override
  String get soundsNoneCough => 'Geen hoesten gehoord.';

  @override
  String get soundsNoneSpeech => 'Geen praten gehoord.';

  @override
  String get soundsNoneNoise => 'Geen harde geluiden gehoord.';

  @override
  String soundsSpan(String from, String to) {
    return '$from–$to';
  }

  @override
  String get soundsPageTitle => 'Nachtgeluiden';

  @override
  String get soundsDeleteFailed =>
      'De opname kon niet worden verwijderd. Probeer het opnieuw.';

  @override
  String get soundsNightGoneTitle => 'Deze nacht is weg';

  @override
  String get soundsNightGoneMessage => 'Misschien is hij verwijderd.';

  @override
  String get soundsBack => 'Terug';

  @override
  String get soundsNightFailedTitle => 'De nacht kon niet worden geopend';

  @override
  String get soundsNightFailedMessage => 'Ga terug en probeer het opnieuw.';

  @override
  String soundsHeaderClips(String night, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$night · $count opnames',
      one: '$night · $count opname',
    );
    return '$_temp0';
  }

  @override
  String soundsHeaderSounds(String night, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$night · $count geluiden',
      one: '$night · $count geluid',
    );
    return '$_temp0';
  }

  @override
  String get soundsClipsOff =>
      '‘Opnames bewaren’ staat uit, dus je kunt deze geluiden niet afspelen.';

  @override
  String get soundsSettingsLink => 'Instellingen';

  @override
  String soundsMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nog $count geluiden.',
      one: 'Nog $count geluid.',
    );
    return '$_temp0';
  }

  @override
  String get soundsPlay => 'Afspelen';

  @override
  String get soundsDelete => 'Verwijderen';

  @override
  String soundsDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count geluiden verwijderd',
      one: 'Opname verwijderd',
    );
    return '$_temp0';
  }

  @override
  String get soundsUndo => 'Ongedaan maken';

  @override
  String soundsClipPlace(String time, int index, int total) {
    return '$time · $index van $total';
  }

  @override
  String get soundsClipNotPlayed => 'Deze opname kon niet worden afgespeeld.';

  @override
  String soundsDeleteSounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count geluiden verwijderen',
      one: 'Verwijderen',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardTitle => 'Geluiden';

  @override
  String soundsCardShaded(String spans) {
    return 'Gearceerd: je geluiden speelden, $spans.';
  }

  @override
  String soundsCardPlayedSpan(String from, String to) {
    return '$from – $to';
  }

  @override
  String get soundsCardAllNight =>
      'Je geluiden speelden de hele nacht, dus er is niet naar de geluiden van de nacht geluisterd.';

  @override
  String get soundsCardListen => 'Luister naar de nacht';

  @override
  String get soundsCardSee => 'Bekijk de geluiden van de nacht';

  @override
  String soundsCardClips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count opnames',
      one: '$count opname',
    );
    return '$_temp0';
  }

  @override
  String soundsCardSounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count geluiden',
      one: '$count geluid',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardNone => 'Geen';

  @override
  String get soundsCardWearable =>
      'Start de nacht op Vannacht met de telefoon op het bed om snurken en praten te horen.';

  @override
  String get soundsCardQuiet =>
      'Een rustige nacht. Geen snurken, hoesten of praten gehoord.';

  @override
  String get soundsCardSnoring => 'Snurken';

  @override
  String soundsCardCoughs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hoesten',
      one: 'Hoest',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardTalking => 'Praten';

  @override
  String soundsCardNoises(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Harde geluiden',
      one: 'Hard geluid',
    );
    return '$_temp0';
  }

  @override
  String soundsCardCount(String value, String label) {
    return '$value $label';
  }

  @override
  String get soundsActivityPause => 'Pauze';

  @override
  String get soundsActivityPlay => 'Afspelen';

  @override
  String get soundsActivityStop => 'Stop';

  @override
  String get soundscapeMixSaved => 'Mix bewaard.';

  @override
  String get soundscapeMixNotSaved => 'De mix kon niet worden bewaard.';

  @override
  String get soundscapeTryAgain => 'Opnieuw';

  @override
  String get soundscapeNotPlayed =>
      'De geluiden konden niet worden afgespeeld.';

  @override
  String soundscapeNotDownloadedNamed(String name) {
    return '$name kon niet worden gedownload.';
  }

  @override
  String get soundscapeNotDownloaded =>
      'De geluiden konden niet worden gedownload.';

  @override
  String get soundscapeGettingSounds => 'Geluiden ophalen';

  @override
  String get soundscapeStopSounds => 'Geluiden stoppen';

  @override
  String get soundscapePlaySounds => 'Geluiden afspelen';

  @override
  String get soundscapeSaveMix => 'Mix bewaren';

  @override
  String get soundscapeAllNight => 'Hele nacht';

  @override
  String get soundscapeTimerTitle => 'Geluiden stoppen na';

  @override
  String get soundscapeAllSoundsTitle => 'Alle geluiden';

  @override
  String get soundscapeAllSoundsMessage =>
      'Tik op een geluid om het aan je mix toe te voegen.';

  @override
  String get soundscapeMixFullLead => 'Je mix is vol.';

  @override
  String soundscapeMixFullMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Er passen $count geluiden in: haal er een uit de ring om een ander toe te voegen.',
      one:
          'Er past $count geluid in: haal er een uit de ring om een ander toe te voegen.',
    );
    return '$_temp0';
  }

  @override
  String soundscapeMinutesLeft(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'nog $minutes min',
      one: 'nog $minutes min',
    );
    return '$_temp0';
  }

  @override
  String soundscapeControlLine(String title, String left) {
    return '$title · $left';
  }

  @override
  String soundscapeGetting(String title) {
    return '$title ophalen';
  }

  @override
  String soundscapePause(String title) {
    return '$title pauzeren';
  }

  @override
  String soundscapePlay(String title) {
    return '$title afspelen';
  }

  @override
  String get soundscapeCardTitle => 'Geluiden';

  @override
  String soundscapeCardOn(String title, String timer) {
    return 'Geluiden: $title, $timer';
  }

  @override
  String soundscapeCardOffLabel(String title) {
    return 'Geluiden: $title, uit';
  }

  @override
  String get soundscapeCardOff => 'Uit';

  @override
  String get soundscapeCardAllNight =>
      'Je geluiden spelen de hele nacht, dus vannacht wordt er niet naar geluiden geluisterd.';

  @override
  String get soundscapePageFailedTitle => 'Geluiden konden niet openen';

  @override
  String get soundscapePageFailedMessage => 'Sluit de app en open hem opnieuw.';

  @override
  String get soundscapePageLabel => 'GELUIDEN';

  @override
  String get soundscapePlaybackChannel => 'Geluiden';

  @override
  String get soundscapePlaybackTitle => 'Je geluiden spelen';

  @override
  String get soundscapeSaveMixTitle => 'Mix bewaren';

  @override
  String get soundscapeSaveMixMessage => 'Geef je mix een naam.';

  @override
  String get soundscapeRenameMixTitle => 'Mix hernoemen';

  @override
  String get soundscapeRenameMixMessage => 'Geef deze mix een nieuwe naam.';

  @override
  String get soundscapeMixNameLabel => 'Naam';

  @override
  String get soundscapeMixNameSave => 'Bewaren';

  @override
  String get soundscapeMixRename => 'Hernoemen';

  @override
  String get soundscapeMixDelete => 'Verwijderen';

  @override
  String get soundscapeMixDeleted => 'Mix verwijderd.';

  @override
  String get soundscapeUndo => 'Ongedaan maken';

  @override
  String get soundscapeMixNotDeleted => 'De mix kon niet worden verwijderd.';

  @override
  String soundscapeMixesFull(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Je hebt $count bewaarde mixen. Verwijder er een om een andere te bewaren.',
      one:
          'Je hebt $count bewaarde mix. Verwijder hem om een andere te bewaren.',
    );
    return '$_temp0';
  }

  @override
  String get soundscapeMixOptionsHint => 'Hernoemen of verwijderen';

  @override
  String get subscriptionPlanMonthly => 'Maandelijks';

  @override
  String get subscriptionPlanYearly => 'Jaarlijks';

  @override
  String get subscriptionPlanLifetime => 'Levenslang';

  @override
  String subscriptionPerMonth(String price) {
    return '$price/maand';
  }

  @override
  String subscriptionPerYear(String price) {
    return '$price/jaar';
  }

  @override
  String get subscriptionTitle => 'Start met GoodNight';

  @override
  String get subscriptionTitleTrial => 'Probeer GoodNight gratis';

  @override
  String get subscriptionSubscribe => 'Abonneren';

  @override
  String subscriptionTryFor(String price) {
    return 'Probeer voor $price';
  }

  @override
  String subscriptionTermsMonthly(String price) {
    return '$price. Wordt maandelijks verlengd tot je opzegt.';
  }

  @override
  String subscriptionTermsYearly(String price) {
    return '$price. Wordt jaarlijks verlengd tot je opzegt.';
  }

  @override
  String subscriptionTermsTrialMonthly(String trial, String price) {
    return '$trial gratis, daarna $price. Wordt maandelijks verlengd tot je opzegt.';
  }

  @override
  String subscriptionTermsTrialYearly(String trial, String price) {
    return '$trial gratis, daarna $price. Wordt jaarlijks verlengd tot je opzegt.';
  }

  @override
  String subscriptionDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dagen',
      one: '$count dag',
    );
    return '$_temp0';
  }

  @override
  String subscriptionWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count weken',
      one: '$count week',
    );
    return '$_temp0';
  }

  @override
  String subscriptionMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count maanden',
      one: '$count maand',
    );
    return '$_temp0';
  }

  @override
  String subscriptionYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jaar',
      one: '$count jaar',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTrialChip(String trial) {
    return '$trial gratis';
  }

  @override
  String get subscriptionNoTrial => 'geen proefperiode';

  @override
  String get subscriptionToday => 'Vandaag';

  @override
  String get subscriptionTodayFree => 'Volledige toegang, gratis';

  @override
  String subscriptionDay(int day) {
    return 'Dag $day';
  }

  @override
  String get subscriptionReminderLine =>
      'We laten het je twee dagen voor het einde weten';

  @override
  String get subscriptionCheckDate => 'Check de datum in Instellingen';

  @override
  String subscriptionChargeLine(String price) {
    return '$price begint, tenzij je opzegt';
  }

  @override
  String subscriptionTodayPaid(String price) {
    return '$price, volledige toegang';
  }

  @override
  String get subscriptionEveryMonth => 'Elke maand';

  @override
  String get subscriptionEveryYear => 'Elk jaar';

  @override
  String subscriptionRenewsLine(String price) {
    return '$price wordt verlengd, tot je opzegt';
  }

  @override
  String subscriptionNothingBefore(int day) {
    return 'Altijd opzegbaar. Vóór dag $day wordt er niets afgeschreven.';
  }

  @override
  String get subscriptionCancelInSettings =>
      'Altijd opzegbaar in Instellingen.';

  @override
  String subscriptionFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'gratis proefperiode van $count dagen',
      one: 'gratis dag',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'gratis proefperiode van $count weken',
      one: 'gratis week',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'gratis proefperiode van $count maanden',
      one: 'gratis maand',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'gratis proefperiode van $count jaar',
      one: 'gratis jaar',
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
    return 'De $trial hoort bij $trialPlan. $plan begint vandaag voor $price.';
  }

  @override
  String subscriptionWinBackElsewhere(
    String trialPlan,
    String length,
    String plan,
    String price,
  ) {
    return '$trialPlan geeft je $length gratis. $plan begint vandaag voor $price.';
  }

  @override
  String get subscriptionShieldTitle => 'Niets afgeschreven';

  @override
  String subscriptionShieldLine(int day) {
    return 'vóór dag $day';
  }

  @override
  String get subscriptionShieldCancelTitle => 'Opzeggen';

  @override
  String get subscriptionShieldCancelLine => 'wanneer je wilt';

  @override
  String subscriptionShieldRemind(int day, String price, int reminder) {
    return 'Gratis tot dag $day, daarna $price tenzij je opzegt. Op dag $reminder krijg je een herinnering.';
  }

  @override
  String subscriptionShieldCheckDate(int day, String price) {
    return 'Gratis tot dag $day, daarna $price tenzij je opzegt. Check de datum in Instellingen.';
  }

  @override
  String subscriptionShieldFree(int day, String price) {
    return 'Gratis tot dag $day, daarna $price tenzij je opzegt.';
  }

  @override
  String subscriptionShieldMonthly(String price) {
    return '$price vandaag, daarna elke maand tot je opzegt.';
  }

  @override
  String subscriptionShieldYearly(String price) {
    return '$price vandaag, daarna elk jaar tot je opzegt.';
  }

  @override
  String get subscriptionNothingToRestore =>
      'Geen abonnement gevonden om te herstellen.';

  @override
  String get subscriptionNotEntitled =>
      'Je aankoop is gelukt maar nog niet actief. Probeer Herstellen.';

  @override
  String get subscriptionPending =>
      'Wacht op goedkeuring. GoodNight opent zodra die er is.';

  @override
  String get subscriptionOffline =>
      'Je bent offline. Maak verbinding en probeer het opnieuw.';

  @override
  String get subscriptionStoreUnavailable =>
      'Aankopen zijn niet beschikbaar op dit apparaat.';

  @override
  String get subscriptionPlanUnavailable =>
      'Dit abonnement is nu niet beschikbaar.';

  @override
  String get subscriptionAlreadyOwned =>
      'Je hebt dit abonnement al. Probeer Herstellen.';

  @override
  String get subscriptionFailed => 'Er ging iets mis. Probeer het opnieuw.';

  @override
  String get subscriptionFinishFailed =>
      'Kon niet worden afgerond. Probeer het opnieuw.';

  @override
  String get subscriptionTryAgain => 'Opnieuw';

  @override
  String get subscriptionLastStep => 'Laatste stap';

  @override
  String get subscriptionLoadFailedTitle => 'De abonnementen konden niet laden';

  @override
  String get subscriptionLoadFailedMessage =>
      'Controleer je verbinding en probeer het opnieuw.';

  @override
  String get subscriptionRestore => 'Herstellen';

  @override
  String get subscriptionRestoring => 'Herstellen…';

  @override
  String get subscriptionTerms => 'Voorwaarden';

  @override
  String get subscriptionPrivacy => 'Privacy';

  @override
  String get subscriptionReminderChannel => 'Herinnering gratis periode';

  @override
  String get subscriptionReminderChannelInfo =>
      'Een seintje twee dagen voordat je gratis periode afloopt.';

  @override
  String get subscriptionReminderTitle =>
      'Je gratis periode loopt over twee dagen af';

  @override
  String get subscriptionReminderBody =>
      'Er wordt niets afgeschreven als je vandaag opzegt.';

  @override
  String subscriptionRowTitle(String plan) {
    return 'GoodNight $plan';
  }

  @override
  String subscriptionEnds(String date) {
    return 'Loopt af op $date';
  }

  @override
  String subscriptionFreeUntil(String date) {
    return 'Gratis tot $date';
  }

  @override
  String subscriptionFreeUntilThen(String date, String price) {
    return 'Gratis tot $date, daarna $price';
  }

  @override
  String subscriptionRenews(String date) {
    return 'Wordt verlengd op $date';
  }

  @override
  String subscriptionRenewsAt(String date, String price) {
    return 'Wordt verlengd op $date voor $price';
  }

  @override
  String get subscriptionBillingIssue =>
      'Je store kon de laatste betaling niet innen. Werk die bij via Abonnement beheren.';

  @override
  String get subscriptionManageFailed =>
      'De abonnementen van je store konden niet worden geopend.';

  @override
  String get subscriptionSection => 'Abonnement';

  @override
  String get subscriptionManage => 'Abonnement beheren';

  @override
  String get subscriptionDeleteTitle => 'Je hebt een actief abonnement';

  @override
  String get subscriptionDeleteMessage =>
      'Je account verwijderen zegt het niet op. Je store blijft afschrijven tot je het daar opzegt.';

  @override
  String get subscriptionDeleteContinue => 'Toch verwijderen';

  @override
  String subscriptionStartFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Start $count gratis dagen',
      one: 'Start gratis dag',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Start $count gratis weken',
      one: 'Start gratis week',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Start $count gratis maanden',
      one: 'Start gratis maand',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Start $count gratis jaren',
      one: 'Start gratis jaar',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Volledige toegang, $count dagen gratis',
      one: 'Volledige toegang, een dag gratis',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Volledige toegang, $count weken gratis',
      one: 'Volledige toegang, een week gratis',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Volledige toegang, $count maanden gratis',
      one: 'Volledige toegang, een maand gratis',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Volledige toegang, $count jaar gratis',
      one: 'Volledige toegang, een jaar gratis',
    );
    return '$_temp0';
  }

  @override
  String subscriptionWinBackChip(String length) {
    return 'Welkom terug · $length gratis';
  }

  @override
  String subscriptionNothingBeforeDate(String date) {
    return 'Altijd opzegbaar. Vóór $date wordt er niets afgeschreven.';
  }

  @override
  String subscriptionShieldLineDate(String date) {
    return 'vóór $date';
  }

  @override
  String subscriptionShieldRemindDate(
    String date,
    String price,
    String reminder,
  ) {
    return 'Gratis tot $date, daarna $price tenzij je opzegt. Op $reminder krijg je een herinnering.';
  }

  @override
  String subscriptionShieldCheckSettingsDate(String date, String price) {
    return 'Gratis tot $date, daarna $price tenzij je opzegt. Check de datum in Instellingen.';
  }

  @override
  String subscriptionShieldFreeDate(String date, String price) {
    return 'Gratis tot $date, daarna $price tenzij je opzegt.';
  }

  @override
  String sunUpSince(String time) {
    return 'De zon is op sinds $time.';
  }

  @override
  String sunUpSinceAbout(String time) {
    return 'De zon is op sinds ongeveer $time.';
  }

  @override
  String sunSunriseAt(String time) {
    return 'Zonsopkomst om $time.';
  }

  @override
  String sunSunriseAtAbout(String time) {
    return 'Zonsopkomst om ongeveer $time.';
  }

  @override
  String get sunDaylightNow =>
      'Tien minuten daglicht nu helpt je vannacht te slapen.';

  @override
  String get sunDaylightSoon =>
      'Tien minuten daglicht kort daarna helpt je vannacht te slapen.';

  @override
  String get sunSection => 'Zon en hemel';

  @override
  String get sunEstimated => 'Zonnetijden zijn geschat.';

  @override
  String get sunAllowLocationMessage =>
      'Sta locatie toe voor je eigen zonsopkomst en zonsondergang.';

  @override
  String get sunAllowLocation => 'Locatie toestaan';

  @override
  String get sunTimes => 'Zonnetijden';

  @override
  String get sunNotKnownYet => 'Nog onbekend';

  @override
  String get sunUpAllDay => 'Zon de hele dag op';

  @override
  String get sunDownAllDay => 'Zon de hele dag onder';

  @override
  String sunAllDayFromTimeZone(String times) {
    return '$times, uit je tijdzone';
  }

  @override
  String sunTimesFromTimeZone(String sunrise, String sunset) {
    return 'Ongeveer $sunrise en $sunset, uit je tijdzone';
  }

  @override
  String get sunFromLocation => 'Uit je locatie';

  @override
  String sunTimesValue(String sunrise, String sunset) {
    return '$sunrise · $sunset';
  }

  @override
  String get tonightGoodMorning => 'Goedemorgen';

  @override
  String get tonightGoodAfternoon => 'Goedemiddag';

  @override
  String get tonightGoodEvening => 'Goedenavond';

  @override
  String get tonightCheckIn => 'Hoe sliep je?';

  @override
  String get tonightSeeNight => 'Bekijk mijn nacht';

  @override
  String get tonightStartSleep => 'Slaap starten';

  @override
  String tonightSourceAppleWatch(String source) {
    return 'Apple Watch · via $source';
  }

  @override
  String tonightSourceWatch(String source) {
    return 'Je horloge · via $source';
  }

  @override
  String get tonightTitle => 'Vannacht';

  @override
  String tonightLastNightScore(int score) {
    return 'Afgelopen nacht $score';
  }

  @override
  String get tonightAllowMicrophone => 'Sta de microfoon toe';

  @override
  String tonightNoPhoneWatch(String link) {
    return 'Je nachten komen van je horloge. $link om ook met de telefoon te meten.';
  }

  @override
  String tonightNoPhoneJournal(String link) {
    return 'Je nachten komen uit het Dagboek. $link om met de telefoon te meten.';
  }

  @override
  String get tonightLastNight => 'Afgelopen nacht';

  @override
  String tonightTimeRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get tonightAsleep => 'geslapen';

  @override
  String get tonightInBed => 'in bed';

  @override
  String get tonightToFallAsleep => 'om in te slapen';

  @override
  String get tonightEstimated => 'Geschat door de telefoon';

  @override
  String get tonightTargetsSaveFailed =>
      'Je slaapdoelen konden niet worden bewaard.';

  @override
  String get tonightBedSheetTitle => 'Bedtijd';

  @override
  String tonightBedOutOfRange(String earliest, String latest) {
    return 'De bedtijd moet tussen $earliest en $latest liggen.';
  }

  @override
  String get tonightSave => 'Bewaar';

  @override
  String get trackedNightWakeUpBy => 'Wakker uiterlijk';

  @override
  String trackedNightWakeUpByTime(String time) {
    return 'Wakker uiterlijk $time';
  }

  @override
  String get trackedNightAlarmOff => 'Uit';

  @override
  String get trackedNightAlarmTonight => 'Wekker vannacht';

  @override
  String get trackedNightWindowOff => 'Uit';

  @override
  String trackedNightAlarmTooLate(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Kan hooguit $hours uur na de start afgaan.',
      one: 'Kan hooguit $hours uur na de start afgaan.',
    );
    return '$_temp0';
  }

  @override
  String trackedNightSmartWindow(String from, String wake) {
    return 'Tussen $from en $wake, op je lichtste moment.';
  }

  @override
  String get trackedNightAlarmNotificationsOff =>
      'Meldingen staan uit: Snooze en Stop alleen in de app.';

  @override
  String get trackedNightNoAlarmTonight =>
      'Geen wekker vannacht. Beëindig de nacht \'s ochtends zelf.';

  @override
  String get trackedNightWakeSheetMessage =>
      'Slim wekken kan eerder afgaan, nooit later.';

  @override
  String trackedNightWakeTooLate(int hours, String latest) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other:
          'Kan hooguit $hours uur na de start afgaan. Nu uiterlijk om $latest.',
      one:
          'Kan hooguit $hours uur na de start afgaan. Nu uiterlijk om $latest.',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightSave => 'Bewaar';

  @override
  String get trackedNightCheckInOpenFailedTitle =>
      'De nacht kon niet worden geopend';

  @override
  String get trackedNightCheckInOpenFailedMessage =>
      'Ga terug en probeer het opnieuw.';

  @override
  String get trackedNightBack => 'Terug';

  @override
  String get trackedNightFinishFailed =>
      'De nacht kon niet worden afgerond. Probeer het opnieuw.';

  @override
  String get trackedNightFinishFailedLater =>
      'De nacht kon niet worden afgerond. Probeer het opnieuw, of ga terug: hij wordt afgerond zodra GoodNight weer opent.';

  @override
  String get trackedNightBackToTonight => 'Terug naar Vannacht';

  @override
  String get trackedNightGoodMorning => 'Goedemorgen';

  @override
  String get trackedNightHowDoYouFeel => 'Hoe voel je je?';

  @override
  String trackedNightCheckInNight(String night, String start, String end) {
    return '$night · $start – $end';
  }

  @override
  String get trackedNightNoteLabel => 'Notitie';

  @override
  String get trackedNightNoteHint => 'Iets over de nacht? (optioneel)';

  @override
  String get trackedNightSeeMyNight => 'Bekijk mijn nacht';

  @override
  String get trackedNightTagsTonight => 'Vannacht';

  @override
  String trackedNightTagsHealthSource(String store) {
    return 'Trainingen en stappen komen uit $store.';
  }

  @override
  String get trackedNightTagsTitle => 'Tags';

  @override
  String get trackedNightTagsEdit => 'Bewerken';

  @override
  String get trackedNightTagsNone => 'Geen tags voor deze nacht.';

  @override
  String trackedNightWorkoutAt(String time) {
    return 'Training $time';
  }

  @override
  String trackedNightWorkoutFrom(String time, String store) {
    return 'Training $time kwam uit $store.';
  }

  @override
  String get trackedNightDone => 'Klaar';

  @override
  String get trackedNightDeleteFailed =>
      'De nacht kon niet worden verwijderd. Probeer het opnieuw.';

  @override
  String get trackedNightAnswerSaveFailed =>
      'Je antwoord kon niet worden bewaard. Probeer het opnieuw.';

  @override
  String get trackedNightTagsSaveFailed =>
      'De tags konden niet worden bewaard. Probeer het opnieuw.';

  @override
  String get trackedNightGoneTitle => 'Deze nacht is weg';

  @override
  String get trackedNightGoneMessage => 'Misschien is hij verwijderd.';

  @override
  String trackedNightStoppedPartial(String time) {
    return 'Gestopt om $time · gedeeltelijke nacht';
  }

  @override
  String get trackedNightWhy => 'Waarom';

  @override
  String get trackedNightSources => 'Bronnen';

  @override
  String get trackedNightHowWeMeasure => 'Zo meten we';

  @override
  String trackedNightInterruptedBanner(String time) {
    return 'GoodNight stopte om $time, dus de rest van de nacht is niet gemeten. Dit is wat het opving.';
  }

  @override
  String get trackedNightNoMovementTitle => 'Geen beweging gevoeld';

  @override
  String get trackedNightNoMovementMessage =>
      'Leg de telefoon vannacht op het matras bij je kussen, scherm omlaag.';

  @override
  String get trackedNightStages => 'Fasen';

  @override
  String trackedNightMeasuredSpan(String start, String end) {
    return '$start – $end gemeten';
  }

  @override
  String trackedNightInBed(String duration) {
    return '$duration in bed';
  }

  @override
  String get trackedNightFeltAwful => 'Je voelde je vreselijk';

  @override
  String get trackedNightFeltPoor => 'Je voelde je slecht';

  @override
  String get trackedNightFeltOkay => 'Je voelde je oké';

  @override
  String get trackedNightFeltGood => 'Je voelde je goed';

  @override
  String get trackedNightFeltGreat => 'Je voelde je super';

  @override
  String get trackedNightDeleteNight => 'Nacht verwijderen';

  @override
  String trackedNightAsleepUntil(String time) {
    return 'Geslapen tot $time';
  }

  @override
  String get trackedNightTimeAsleep => 'Slaaptijd';

  @override
  String get trackedNightFellAsleepIn => 'In slaap na';

  @override
  String get trackedNightNotRecorded => 'Niet vastgelegd';

  @override
  String get trackedNightNeverSettled => 'Nooit in slaap';

  @override
  String get trackedNightEfficiency => 'Efficiëntie';

  @override
  String trackedNightEfficiencyValue(int percent) {
    return '$percent%';
  }

  @override
  String get trackedNightWokeUp => 'Wakker geworden';

  @override
  String trackedNightAwakenings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count keer',
      one: '$count keer',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightLowestHeartRate => 'Laagste hartslag';

  @override
  String trackedNightHeartRateValue(int rate) {
    return '$rate spm';
  }

  @override
  String get trackedNightHeartRateVariability => 'Hartslagvariabiliteit';

  @override
  String trackedNightHrvValue(int milliseconds) {
    return '$milliseconds ms';
  }

  @override
  String get trackedNightHowWeMeasureMessage =>
      'Fasen van de telefoon zijn schattingen.';

  @override
  String get trackedNightGotIt => 'Begrepen';

  @override
  String get trackedNightMovementTitle => 'Beweging';

  @override
  String get trackedNightMovementBody =>
      'Op het matras voelt de telefoon je draaien. Lange stille stukken tellen als lichte of diepe slaap.';

  @override
  String get trackedNightSoundTitle => 'Geluid';

  @override
  String get trackedNightSoundBody =>
      'De microfoon hoort hoe luid de kamer is.';

  @override
  String get trackedNightEstimateTitle => 'Een schatting, geen diagnose';

  @override
  String get trackedNightEstimateBody =>
      'Een telefoon kan REM-slaap niet zien. Een horloge met hartslagsensor meet nauwkeuriger.';

  @override
  String trackedNightSourcesMessage(String watch, String store) {
    return '$watch heeft deze nacht gemeten. GoodNight las hem uit $store.';
  }

  @override
  String trackedNightSourcesStages(String watch) {
    return 'Van $watch, die met je hartslag meet.';
  }

  @override
  String trackedNightSourcesTimesOnly(String watch) {
    return '$watch gaf de tijden van je slaap, geen fasen.';
  }

  @override
  String get trackedNightSourcesHeartRateTitle => 'Hartslag';

  @override
  String trackedNightSourcesHeartRate(String watch, String store) {
    return 'Van $watch, gelezen uit $store.';
  }

  @override
  String get trackedNightSourcesSoundsTitle => 'Geluiden';

  @override
  String get trackedNightSourcesSoundsPhone => 'Van de telefoon op je bed.';

  @override
  String get trackedNightSourcesSoundsNone =>
      'Start de nacht op Vannacht met de telefoon op het bed om snurken en praten te horen.';

  @override
  String get trackedNightSourcePhoneLowSignal =>
      'Telefoon · alleen tijden, geen fasen';

  @override
  String get trackedNightSourcePhoneTimes => 'Telefoon · alleen tijden';

  @override
  String get trackedNightSourcePhoneStages => 'Telefoon · fasen geschat';

  @override
  String get trackedNightSourceManual => 'Handmatig · alleen tijden';

  @override
  String trackedNightSourceHealthTimes(String store) {
    return '$store · alleen tijden';
  }

  @override
  String trackedNightSourceWatch(String watch, String store) {
    return '$watch · via $store';
  }

  @override
  String trackedNightSourceWatchTimes(String watch, String store) {
    return '$watch · via $store · alleen tijden';
  }

  @override
  String trackedNightTitle(String weekday) {
    return 'Nacht van $weekday';
  }

  @override
  String trackedNightOlderTitle(String weekday, String date) {
    return 'Nacht van $weekday $date';
  }

  @override
  String get trackedNightScorePartial => 'Gedeeltelijk';

  @override
  String get trackedNightScorePoor => 'Matig';

  @override
  String get trackedNightScoreFair => 'Redelijk';

  @override
  String get trackedNightScoreGood => 'Goed';

  @override
  String get trackedNightScoreGreat => 'Super';

  @override
  String get trackedNightScoreTooShort => 'Te kort';

  @override
  String get trackedNightMicrophoneDenied =>
      'Zet de microfoon aan in Instellingen om de nacht te meten.';

  @override
  String get trackedNightAlarmUnsupported =>
      'Deze telefoon kan de wekker niet zetten. Zet hem vannacht uit.';

  @override
  String get trackedNightStartFailed =>
      'De nacht kon niet worden gestart. Probeer het opnieuw.';

  @override
  String get trackedNightNotificationsOffTitle => 'Meldingen staan uit';

  @override
  String get trackedNightNotificationsOffMessage =>
      'De wekker gaat nog steeds af, maar je vergrendelde telefoon toont geen Snooze of Stop. Zet ze aan om hem vanaf het toegangsscherm te stoppen.';

  @override
  String get trackedNightTurnOn => 'Aanzetten';

  @override
  String get trackedNightStartAnyway => 'Toch starten';

  @override
  String get trackedNightSetupTitle => 'Voor je gaat slapen';

  @override
  String get trackedNightPlacementTitle => 'Telefoon op het matras';

  @override
  String get trackedNightPlacementMessage =>
      'Bij je kussen, scherm omlaag. Hij voelt je bewegen en hoort de kamer.';

  @override
  String get trackedNightCharging =>
      'Aan het opladen. Je bent klaar voor de nacht.';

  @override
  String get trackedNightPlugInTitle => 'Sluit de oplader aan';

  @override
  String get trackedNightPlugInMessage =>
      'De hele nacht meten kost veel batterij.';

  @override
  String get trackedNightStart => 'Start';

  @override
  String get trackedNightShortTitle => 'Wel erg kort';

  @override
  String trackedNightShortMessage(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minuten is te kort om een nacht te meten. Weggooien?',
      one: '$minutes minuut is te kort om een nacht te meten. Weggooien?',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightDiscard => 'Weggooien';

  @override
  String get trackedNightKeepIt => 'Bewaren';

  @override
  String get trackedNightDiscardFailed =>
      'De nacht kon niet worden weggegooid.';

  @override
  String trackedNightNotKept(String day) {
    return 'Niet bewaard: je hebt al een nacht op $day';
  }

  @override
  String get trackedNightNoAlarm => 'Geen wekker';

  @override
  String trackedNightSmartFrom(String time) {
    return 'Slim vanaf $time';
  }

  @override
  String trackedNightRingsAgainAt(String time) {
    return 'Gaat weer af om $time';
  }

  @override
  String trackedNightWakeUpByRangAt(String wake, String rang) {
    return 'Wakker uiterlijk $wake · ging af om $rang';
  }

  @override
  String trackedNightRangAt(String time) {
    return 'ging af om $time';
  }

  @override
  String get trackedNightSnoozed => 'Gesnoozed';

  @override
  String trackedNightSnooze(String duration) {
    return 'Snooze $duration';
  }

  @override
  String get trackedNightNoSnoozesLeft => 'Geen snoozes meer';

  @override
  String get trackedNightHoldToStop => 'Houd vast om te stoppen';
}
