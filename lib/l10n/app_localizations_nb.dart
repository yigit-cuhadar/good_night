// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Norwegian Bokmål (`nb`).
class AppLocalizationsNb extends AppLocalizations {
  AppLocalizationsNb([String locale = 'nb']) : super(locale);

  @override
  String get accountDeleteRemovesData => 'Dataene dine i appen';

  @override
  String accountDeleteRemovesSignIn(String email) {
    return 'Innloggingen din ($email)';
  }

  @override
  String get accountDeleteSubscriptionNote =>
      'Abonnementet ditt sies ikke opp av dette: faktureringen fortsetter via appbutikken din til du sier det opp der.';

  @override
  String get accountDeleteTitle => 'Slett konto';

  @override
  String get accountDeleteGuestTitle => 'Slett dataene mine';

  @override
  String get accountDeleteIntro =>
      'Dette slettes permanent fra serverne våre, med en gang:';

  @override
  String get accountDeleteAfter => 'Du blir logget ut. Dette kan ikke angres.';

  @override
  String get accountDeleteAlmostDone =>
      'Nesten ferdig: dataene dine er slettet, men innloggingen din ikke ennå. Prøv igjen for å fullføre.';

  @override
  String get accountDeleteFinish => 'Prøv igjen';

  @override
  String get accountDeleteConfirmTitle => 'Slette alt?';

  @override
  String get accountDeleteConfirmBody => 'Dataene dine forsvinner for godt.';

  @override
  String get accountDeleteConfirmAppleBody =>
      'Dataene dine forsvinner for godt. Logg på med Apple for å bekrefte.';

  @override
  String get accountDeleteConfirm => 'Slett';

  @override
  String get accountDeleteSignInTitle => 'Bekreft at det er deg';

  @override
  String get accountDeletePasswordBody =>
      'Skriv inn passordet ditt for å slette kontoen din.';

  @override
  String get accountDeleteSignInBody =>
      'Logg på igjen for å slette kontoen din.';

  @override
  String get accountDeleteSignInGoogleBody =>
      'Logg på med Google igjen for å slette kontoen din.';

  @override
  String get accountDeleteSignInAppleBody =>
      'Logg på med Apple igjen for å slette kontoen din.';

  @override
  String get accountDeleteSignInOr => 'eller';

  @override
  String get accountDeleteUnavailable =>
      'Det går ikke an å slette kontoer ennå, så ingenting ble slettet.';

  @override
  String get accountDeleteOffline =>
      'Du er frakoblet, så ingenting ble slettet. Koble til internett og prøv igjen.';

  @override
  String get accountDeletePasswordWrong => 'Passordet er feil';

  @override
  String get accountDeleteOtherAccount =>
      'Det er en annen konto. Logg på med den du bruker her.';

  @override
  String get accountDeleteTooManyRequests =>
      'For mange forsøk. Prøv igjen senere';

  @override
  String get accountDeleteFailed =>
      'Kunne ikke slette dataene dine. Prøv igjen';

  @override
  String get accountPrivacyTitle => 'Personvern';

  @override
  String get accountPrivacyShareUsage => 'Del bruksdata';

  @override
  String get accountPrivacyShareUsageInfo =>
      'Bruk, krasjrapporter og nettenes resultater';

  @override
  String get accountPrivacyPolicy => 'Personvernerklæring';

  @override
  String get accountPrivacySaveFailed =>
      'Kunne ikke lagre valget ditt. Prøv igjen';

  @override
  String get accountDeleteAlmostDoneTitle => 'Nesten ferdig';

  @override
  String get accountDeleteAlmostDoneBody =>
      'dataene dine er slettet, men innloggingen din ikke ennå. Prøv igjen for å fullføre.';

  @override
  String get accountKeepNightsTitle => 'Behold nettene dine';

  @override
  String get accountKeepNightsMessage =>
      'Med en konto beholder du nettene dine hvis du bytter telefon.';

  @override
  String get accountDeletedTitle => 'Kontoen er slettet';

  @override
  String get accountDeletedMessage =>
      'Nettene dine er borte fra denne telefonen og fra serveren vår.';

  @override
  String get accountDeletedStartAgain => 'Begynn på nytt';

  @override
  String get accountSettingsTitle => 'Innstillinger';

  @override
  String get accountSettingsAccount => 'Konto';

  @override
  String get accountSettingsHelp => 'Hjelp';

  @override
  String get accountSettingsHelpFeedback => 'Hjelp og tilbakemelding';

  @override
  String get accountSettingsDataPrivacy => 'Data og personvern';

  @override
  String get accountCreate => 'Opprett en konto';

  @override
  String get accountCreateInfo => 'Behold nettene dine hvis du bytter telefon';

  @override
  String get accountSignIn => 'Logg på';

  @override
  String get accountSignedIn => 'Pålogget';

  @override
  String get accountSignOut => 'Logg av';

  @override
  String get accountMethodEmail => 'E-post';

  @override
  String get accountShareAnalytics => 'Del bruksanalyse';

  @override
  String get accountShareAnalyticsInfoAppleHealth =>
      'Aldri verdier fra Apple Health eller opptak';

  @override
  String get accountShareAnalyticsInfoHealthConnect =>
      'Aldri verdier fra Health Connect eller opptak';

  @override
  String get alarmNotificationTitle => 'God morgen';

  @override
  String get alarmNotificationSnooze => 'Slumre';

  @override
  String get alarmNotificationStop => 'Stopp';

  @override
  String get alarmChannel => 'Alarm';

  @override
  String get alarmSettingsUnreadable =>
      'Kunne ikke lese alarminnstillingene. Viser standardverdiene.';

  @override
  String get alarmSettingsNotSaved => 'Kunne ikke lagre alarminnstillingene.';

  @override
  String get alarmSection => 'Alarm';

  @override
  String get alarmNotificationsOffLead => 'Varsler er av:';

  @override
  String get alarmNotificationsOffMessage => 'Slumre og Stopp bare i appen.';

  @override
  String get alarmTurnOn => 'Slå på';

  @override
  String get alarmSmartWindow => 'Smart vindu';

  @override
  String get alarmSmartWindowOff => 'Ringer på vekketiden din';

  @override
  String get alarmSmartWindowOn => 'Forhåndsvalgt før natten';

  @override
  String get alarmSmartWindowMessage => 'Forhåndsvalgt hver kveld før natten.';

  @override
  String get alarmSnooze => 'Slumre';

  @override
  String get alarmSnoozeMessage => 'Hvor lenge til den ringer igjen.';

  @override
  String get alarmSnoozeLimit => 'Slumregrense';

  @override
  String get alarmSnoozeLimitMessage =>
      'Etter siste slumring tilbyr alarmen bare Stopp.';

  @override
  String get alarmOff => 'Av';

  @override
  String get alarmNoLimit => 'Ingen grense';

  @override
  String alarmSnoozes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ganger',
      one: '1 gang',
    );
    return '$_temp0';
  }

  @override
  String get announcementsChannelName => 'Nytt fra GoodNight';

  @override
  String get announcementsChannelDescription =>
      'Nye lyder, funksjoner og tips.';

  @override
  String get appTitle => 'GoodNight';

  @override
  String get appStartFailedTitle => 'Kunne ikke starte';

  @override
  String get appStartFailedMessage => 'Sjekk tilkoblingen din og prøv igjen.';

  @override
  String get appTryAgain => 'Prøv igjen';

  @override
  String get authSignIn => 'Logg på';

  @override
  String get authSignUp => 'Opprett konto';

  @override
  String get authSignInWithEmail => 'Logg på med e-post';

  @override
  String get authEmail => 'E-post';

  @override
  String get authPassword => 'Passord';

  @override
  String get authForgotPassword => 'Glemt passordet?';

  @override
  String get authSwitchToSignUp => 'Ingen konto? Opprett en';

  @override
  String get authSwitchToSignIn => 'Har du allerede en konto? Logg på';

  @override
  String get authContinueWithGoogle => 'Fortsett med Google';

  @override
  String get authContinueWithApple => 'Fortsett med Apple';

  @override
  String get authUseEmail => 'Bruk e-post i stedet';

  @override
  String get authOtherOptions => 'Flere alternativer';

  @override
  String get authContinueAsGuest => 'Fortsett som gjest';

  @override
  String get authSigningIn => 'Logger på…';

  @override
  String authTerms(String terms, String privacy) {
    return 'Ved å fortsette godtar du $terms og $privacy.';
  }

  @override
  String get authTermsLink => 'vilkårene';

  @override
  String get authPrivacyLink => 'personvernerklæringen';

  @override
  String get authInvalidEmail => 'Skriv inn en gyldig e-postadresse';

  @override
  String get authShortPassword => 'Bruk minst 6 tegn';

  @override
  String get authResetSent => 'E-post for å tilbakestille passordet er sendt';

  @override
  String get authSignInFailed => 'Påloggingen ble ikke fullført. Prøv igjen.';

  @override
  String get authLinkFailed => 'Kunne ikke logge på. Prøv igjen.';

  @override
  String get authNotNow => 'Ikke nå';

  @override
  String get authReplaceGuestTitle => 'Bruke den eksisterende kontoen din?';

  @override
  String get authReplaceGuestBody =>
      'Nettene dine på denne telefonen blir værende. Kontoens egne innstillinger brukes fra nå av.';

  @override
  String get authReplaceGuestConfirm => 'Bruk eksisterende konto';

  @override
  String get authVerifyEmailTitle => 'Sjekk e-posten din';

  @override
  String get authVerifyEmailBody =>
      'Trykk på lenken vi sendte for å fullføre kontoen din. Vi fortsetter så snart den er bekreftet.';

  @override
  String get authSentTo => 'Sendt til';

  @override
  String get authWaitingForVerification => 'Venter på bekreftelse…';

  @override
  String get authResendEmail => 'Send e-posten på nytt';

  @override
  String authResendIn(String seconds) {
    return 'Send på nytt om $seconds s';
  }

  @override
  String get authEmailSent => 'E-post sendt';

  @override
  String get authUseAnotherAccount => 'Bruk en annen e-postadresse';

  @override
  String get authChangeEmailTitle => 'Endre e-postadresse';

  @override
  String get authChangeEmailBody =>
      'Vi sender en ny lenke. Dataene dine blir værende på denne kontoen.';

  @override
  String get authNewEmail => 'Ny e-postadresse';

  @override
  String get authSendLink => 'Send lenke';

  @override
  String get authSignOutInstead => 'Logg av i stedet';

  @override
  String get authVerificationFailed => 'Noe gikk galt. Prøv igjen.';

  @override
  String get authTooManyEmails => 'Vent et minutt før du sender en ny e-post.';

  @override
  String get authErrorWrongCredentials => 'Feil e-post eller passord';

  @override
  String get authErrorEmailInUse =>
      'Denne e-postadressen er allerede registrert';

  @override
  String get authErrorWeakPassword => 'Passordet er for svakt';

  @override
  String get authErrorInvalidEmail => 'E-postadressen er ugyldig';

  @override
  String get authErrorRecentLogin => 'Logg på igjen for å fortsette';

  @override
  String get authErrorSignIn => 'Kunne ikke logge på. Prøv igjen';

  @override
  String get authErrorGeneric => 'Noe gikk galt. Prøv igjen';

  @override
  String get authSignInWithApple => 'Logg på med Apple';

  @override
  String get authEmailHint => 'deg@eksempel.no';

  @override
  String get authPasswordHint => 'Minst 6 tegn';

  @override
  String get authOrWithEmail => 'eller med e-post';

  @override
  String get backupNotYet => 'Ikke sikkerhetskopiert ennå';

  @override
  String get backupJustNow => 'Sikkerhetskopiert · akkurat nå';

  @override
  String backupMinutesAgo(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Sikkerhetskopiert · for $minutes min siden',
      one: 'Sikkerhetskopiert · for 1 min siden',
    );
    return '$_temp0';
  }

  @override
  String backupHoursAgo(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Sikkerhetskopiert · for $hours t siden',
      one: 'Sikkerhetskopiert · for 1 t siden',
    );
    return '$_temp0';
  }

  @override
  String get backupYesterday => 'Sikkerhetskopiert · i går';

  @override
  String backupDaysAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Sikkerhetskopiert · for $days dager siden',
      one: 'Sikkerhetskopiert · for 1 dag siden',
    );
    return '$_temp0';
  }

  @override
  String get backupExport => 'Eksporter nettene mine';

  @override
  String get backupExportInfo => 'Hver natts sammendrag, som CSV og JSON';

  @override
  String get backupDeleteAll => 'Slett alle netter';

  @override
  String get backupDeleteAllTitle => 'Slette alle netter?';

  @override
  String get backupDeleteAllMessage =>
      'Hver natt, hvert klipp og hver logg forsvinner, på denne telefonen og på serveren vår. Kontoen og innstillingene dine blir værende.';

  @override
  String get backupDeleteAllFailed =>
      'Kunne ikke slette alle netter. Prøv igjen.';

  @override
  String get backupExportFailed =>
      'Kunne ikke eksportere nettene dine. Prøv igjen.';

  @override
  String get backupDeletedAll => 'Alle netter er slettet';

  @override
  String get captureNotificationChannel => 'Natt';

  @override
  String get captureNotificationTitle => 'Følger natten din';

  @override
  String get captureMicrophoneOff => 'Mikrofonen er av.';

  @override
  String get captureMicrophoneOffMessage => 'Uten den kan ikke natten måles.';

  @override
  String get captureAllowMicrophone => 'Tillat mikrofon';

  @override
  String get commonCancel => 'Avbryt';

  @override
  String get commonRetry => 'Prøv igjen';

  @override
  String get coreStageAwake => 'Våken';

  @override
  String get coreStageRem => 'REM';

  @override
  String get coreStageLight => 'Lett';

  @override
  String get coreStageDeep => 'Dyp';

  @override
  String coreStageDuration(String stage, String duration) {
    return '$stage $duration';
  }

  @override
  String coreStagesLabel(String summary) {
    return 'Søvnstadier: $summary';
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
  String get coreSoundSnoring => 'Snorking';

  @override
  String get coreSoundCough => 'Hoste';

  @override
  String get coreSoundTalking => 'Prat';

  @override
  String get coreSoundNoise => 'Støy';

  @override
  String coreSoundHeard(String sound) {
    return '$sound, hørt';
  }

  @override
  String get coreBed => 'Leggetid';

  @override
  String get coreWake => 'Vekking';

  @override
  String coreNightTime(String name, String time) {
    return '$name $time';
  }

  @override
  String coreNightTimeNote(String name, String time, String note) {
    return '$name $time, $note';
  }

  @override
  String get coreHoldLabel => 'Hold inne for å avslutte natten';

  @override
  String get coreHoldHint => 'Hold inne for å avslutte';

  @override
  String get coreHoldDone => 'God morgen';

  @override
  String get coreHoldKeep => 'Fortsett å holde…';

  @override
  String get coreClipDelete => 'Slett';

  @override
  String coreClipPlayed(String position, String length) {
    return 'Spilt av $position av $length';
  }

  @override
  String get coreClipPrevious => 'Forrige klipp';

  @override
  String get coreClipNext => 'Neste klipp';

  @override
  String get corePause => 'Pause';

  @override
  String get corePlay => 'Spill av';

  @override
  String get coreClose => 'Lukk';

  @override
  String get coreBack => 'Tilbake';

  @override
  String get coreSettings => 'Innstillinger';

  @override
  String get coreTurnOn => 'Slå på';

  @override
  String get corePlacementLabel =>
      'Telefonen på madrassen ved puten, med skjermen ned';

  @override
  String get coreTabTonight => 'I natt';

  @override
  String get coreTabJournal => 'Dagbok';

  @override
  String get coreTabInsights => 'Innsikt';

  @override
  String get coreTabSounds => 'Lyder';

  @override
  String get coreScoreNone => 'Ingen poengsum.';

  @override
  String coreScoreNoneReason(String reason) {
    return 'Ingen poengsum. $reason';
  }

  @override
  String coreScore(int score) {
    return 'Poengsum $score';
  }

  @override
  String coreScoreWord(int score, String word) {
    return 'Poengsum $score, $word';
  }

  @override
  String get coreSounds => 'Lyder';

  @override
  String get coreSoundsNone => 'Lyder: ingen';

  @override
  String coreSoundsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Lyder: $count i løpet av natten',
      one: 'Lyder: 1 i løpet av natten',
    );
    return '$_temp0';
  }

  @override
  String get corePlayMusic => 'Spill musikk';

  @override
  String get coreMuteMusic => 'Demp musikken';

  @override
  String coreProgressSteps(int done, int steps) {
    return '$done av $steps';
  }

  @override
  String get coreMetricNoValue => 'ingen verdi';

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
  String get coreMoodAwful => 'Elendig';

  @override
  String get coreMoodPoor => 'Dårlig';

  @override
  String get coreMoodOkay => 'Greit';

  @override
  String get coreMoodGood => 'Bra';

  @override
  String get coreMoodGreat => 'Supert';

  @override
  String get coreMoodLabel => 'Hvordan har du det';

  @override
  String coreTimeRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get coreDeleteNightTitle => 'Slette denne natten?';

  @override
  String coreDeleteNightMessage(String day, String times) {
    return '$day, $times. Den kan ikke hentes tilbake.';
  }

  @override
  String get coreDeleteNight => 'Slett natt';

  @override
  String get coreKeepIt => 'Behold den';

  @override
  String coreSunsetAt(String time) {
    return 'solnedgang $time';
  }

  @override
  String coreSunriseAt(String time) {
    return 'soloppgang $time';
  }

  @override
  String coreBpm(int bpm) {
    return '$bpm slag/min';
  }

  @override
  String get coreSunset => 'Solnedgang';

  @override
  String get coreSunrise => 'Soloppgang';

  @override
  String coreSunsetTime(String time) {
    return 'Solnedgang $time';
  }

  @override
  String coreSunriseTime(String time) {
    return 'Soloppgang $time';
  }

  @override
  String get corePuffIdle => 'Puff, avslappet';

  @override
  String get corePuffSleepy => 'Puff, søvnig';

  @override
  String get corePuffAsleep => 'Puff, sover';

  @override
  String get corePuffWaking => 'Puff, våkner';

  @override
  String get corePuffHappy => 'Puff, glad';

  @override
  String get corePuffConcerned => 'Puff, bekymret';

  @override
  String get corePuffCelebrating => 'Puff, feirer';

  @override
  String get coreSleepWaveWaves =>
      'Søvnen kommer i bølger, omtrent hvert 90. minutt.';

  @override
  String get coreSleepWaveLightDeep => 'Lett, så dyp, så lett igjen.';

  @override
  String get coreSleepWaveHeavy =>
      'Det er å våkne fra dyp søvn som føles tungt.';

  @override
  String coreSleepWaveWakeUpBy(String time) {
    return 'Du våkner innen $time. Natten flyter videre.';
  }

  @override
  String coreSleepWaveValley(String time) {
    return 'En vanlig alarm kl. $time ville truffet en dyp dal.';
  }

  @override
  String coreSleepWaveWaits(String time) {
    return 'Fra $time venter den på ditt letteste øyeblikk.';
  }

  @override
  String get coreSleepWaveEarly =>
      'Litt tidlig, i lett søvn: en bedre morgen, ikke tapt søvn.';

  @override
  String get coreSleepWaveWhatIf => 'TENK OM';

  @override
  String coreSleepWavePlain(String time) {
    return 'Vanlig alarm kl. $time: groggy';
  }

  @override
  String get coreSleepWavePlainAlarm => 'en vanlig alarm';

  @override
  String coreSleepWaveWakeBy(String time) {
    return 'Våkne innen $time';
  }

  @override
  String get coreSleepWaveLight => 'lett';

  @override
  String get coreSleepWaveDeep => 'dyp';

  @override
  String get coreSleepWaveCycle => 'ca. 90 min';

  @override
  String get coreTourPhoneRests =>
      'Telefonen din ligger på madrassen, ved puten din.';

  @override
  String get coreTourFeelsBreathing =>
      'Den kjenner den jevne pusten din og små bevegelser.';

  @override
  String get coreTourBecomeStages =>
      'De blir søvnstadiene dine: lett, dyp, våken.';

  @override
  String get coreTourMicrophone => 'Mikrofonen hører natten også.';

  @override
  String get coreTourSoundsKinds => 'Snorking, en hoste, noen ord i søvne.';

  @override
  String get coreTourEachLands => 'Alt havner i natten din, på sin tid.';

  @override
  String get coreTourBreathing => 'Pust, bevegelse';

  @override
  String get coreTourStages => 'Stadier';

  @override
  String get coreTapToSkip => 'Trykk for å hoppe over';

  @override
  String get coreTourNightTitle => 'Fredagsnatt';

  @override
  String get coreTourScoreWord => 'Bra';

  @override
  String get coreTourSource => 'Telefon · stadier anslått';

  @override
  String get coreTourHowWeMeasure => 'Slik måler vi';

  @override
  String coreTourInBed(String duration) {
    return '$duration i sengen';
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
  String get coreTourTimeAsleep => 'Søvntid';

  @override
  String get coreTourFellAsleepIn => 'Sovnet på';

  @override
  String get coreTourEfficiency => 'Effektivitet';

  @override
  String get coreTourWokeUp => 'Våknet';

  @override
  String coreTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ganger',
      one: '1 gang',
    );
    return '$_temp0';
  }

  @override
  String get coreSkip => 'Hopp over';

  @override
  String get coreAllSounds => 'Alle lyder';

  @override
  String get coreOrbCloseLevel => 'Lukk volumkontrollen';

  @override
  String get coreOrbSetLevel => 'Still inn volumet';

  @override
  String coreOrbDownloading(String name) {
    return '$name, lastes ned';
  }

  @override
  String coreOrbInMix(String name) {
    return '$name, i miksen din';
  }

  @override
  String coreOrbNotInMix(String name) {
    return '$name, ikke i miksen din';
  }

  @override
  String coreOrbVolume(String name) {
    return 'Volum for $name';
  }

  @override
  String get coreHowOften => 'Hvor ofte';

  @override
  String coreHowOftenOf(int n, int count) {
    return 'Hvor ofte, $n av $count';
  }

  @override
  String get feedbackTitle => 'Hjelp og tilbakemelding';

  @override
  String get feedbackMessage => 'Melding';

  @override
  String get feedbackMessageHint =>
      'Fortell oss hva som skjedde eller hva du ønsker deg…';

  @override
  String get feedbackEmail => 'E-post for svaret vårt';

  @override
  String get feedbackNote =>
      'Vi legger ved appversjonen, enheten og konto-ID-en din, så vi kan hjelpe raskere.';

  @override
  String get feedbackSend => 'Send';

  @override
  String get feedbackSent => 'Takk! Meldingen din er på vei.';

  @override
  String get feedbackFailed => 'Kunne ikke sende meldingen din. Prøv igjen.';

  @override
  String get feedbackOffline => 'Ingen internettilkobling';

  @override
  String get feedbackEmptyMessage => 'Skriv en melding først';

  @override
  String get feedbackBadEmail =>
      'Skriv inn en gyldig e-postadresse, eller la feltet stå tomt';

  @override
  String get feedbackEmailHint => 'deg@eksempel.no';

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
  String get gateUpdateRequiredTitle => 'På tide å oppdatere';

  @override
  String get gateUpdateRequiredMessage =>
      'Denne versjonen av GoodNight støttes ikke lenger. Oppdater for å fortsette å følge nettene dine.';

  @override
  String get gateUpdate => 'Oppdater';

  @override
  String get gateMaintenanceTitle => 'Vedlikehold pågår';

  @override
  String get gateMaintenanceMessage =>
      'Vi gjør noen forbedringer. Prøv igjen om en liten stund.';

  @override
  String get gateTryAgain => 'Prøv igjen';

  @override
  String get gateChecking => 'Sjekker';

  @override
  String get gateUpdateAvailableTitle => 'En ny versjon er klar';

  @override
  String get gateUpdateAvailableMessage =>
      'Oppdater GoodNight for de nyeste rettelsene og forbedringene.';

  @override
  String get gateLater => 'Senere';

  @override
  String get hapticsNotSaved => 'Kunne ikke lagre Haptikk.';

  @override
  String get hapticsTitle => 'Haptikk';

  @override
  String get hapticsSubtitle => 'Små vibrasjoner i viktige øyeblikk';

  @override
  String healthNotReached(String source) {
    return 'Kunne ikke nå $source.';
  }

  @override
  String get healthRowSubtitle => 'Netter fra klokken din';

  @override
  String get healthNotInstalled => 'Ikke installert';

  @override
  String get healthOff => 'Av';

  @override
  String get healthNoData => 'Ingen data ennå';

  @override
  String get healthReading => 'Leser';

  @override
  String get healthOpenHealthApp => 'Åpne Helse-appen';

  @override
  String get healthOpenHealthConnect => 'Åpne Health Connect';

  @override
  String get healthReadsSleep => 'Søvn og søvnstadier';

  @override
  String get healthReadsHeart => 'Puls og HRV';

  @override
  String get healthReadsBreathing => 'Pustefrekvens og oksygenmetning';

  @override
  String get healthReadsTemperature => 'Håndleddstemperatur';

  @override
  String get healthReadsActivity => 'Skritt og treningsøkter';

  @override
  String get healthOnlyReadsHealth =>
      'GoodNight bare leser. Den skriver aldri til Helse.';

  @override
  String get healthOnlyReadsHealthConnect =>
      'GoodNight bare leser. Den skriver aldri til Health Connect.';

  @override
  String get healthConnectNotInstalled =>
      'Health Connect er ikke på denne telefonen ennå.';

  @override
  String get healthGetHealthConnect => 'Hent Health Connect';

  @override
  String get healthNothingFromHealth => 'Ingenting har kommet fra Helse ennå.';

  @override
  String get healthNothingFromHealthConnect =>
      'Ingenting har kommet fra Health Connect ennå.';

  @override
  String get healthNoDataIos =>
      'iOS forteller ikke apper hva du har tillatt. Hvis du tillot søvn, vises klokkens neste natt her om morgenen. Hvis ingenting kommer, slå på GoodNight i Helse-appen.';

  @override
  String get healthNoDataAndroid =>
      'Hvis klokkens app skriver søvn til Health Connect, vises dens neste natt her om morgenen.';

  @override
  String get healthOffMessage =>
      'Netter fra klokken din kommer inn hver morgen med stadiene sine, og sammen med dem:';

  @override
  String healthConnect(String source) {
    return 'Koble til $source';
  }

  @override
  String get healthIosAsksNext => 'iOS spør deretter.';

  @override
  String get healthHealthConnectAsksNext => 'Health Connect spør deretter.';

  @override
  String healthLastNight(String source) {
    return 'Siste natt fra $source.';
  }

  @override
  String healthLastNightReadAt(String source, String time) {
    return 'Siste natt fra $source, lest kl. $time.';
  }

  @override
  String get insightsTitle => 'Innsikt';

  @override
  String get insightsFailedTitle => 'Kunne ikke åpne nettene dine';

  @override
  String get insightsFailedMessage => 'Noe gikk galt på denne telefonen.';

  @override
  String get insightsTryAgain => 'Prøv igjen';

  @override
  String get insightsWeek => 'Uke';

  @override
  String get insightsMonth => 'Måned';

  @override
  String get insightsPreviousWeek => 'Forrige uke';

  @override
  String get insightsPreviousMonth => 'Forrige måned';

  @override
  String get insightsNextWeek => 'Neste uke';

  @override
  String get insightsNextMonth => 'Neste måned';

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
      other: '$count netter',
      one: '1 natt',
    );
    return '$_temp0';
  }

  @override
  String insightsPeriodNightsAgainst(int count, String period) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count netter',
      one: '1 natt',
    );
    return '$_temp0 · mot $period';
  }

  @override
  String insightsNightsToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tre netter igjen',
      two: 'To netter igjen',
      one: 'Én natt igjen',
    );
    return '$_temp0';
  }

  @override
  String insightsFewNightsWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bare $count netter denne uken',
      one: 'Bare 1 natt denne uken',
      zero: 'Ingen netter denne uken',
    );
    return '$_temp0';
  }

  @override
  String insightsFewNightsMonth(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bare $count netter denne måneden',
      one: 'Bare 1 natt denne måneden',
      zero: 'Ingen netter denne måneden',
    );
    return '$_temp0';
  }

  @override
  String get insightsFirstWeekMessage =>
      'Den første uken din vises her etter tre netter.';

  @override
  String get insightsFirstMonthMessage =>
      'Den første måneden din vises her etter tre netter.';

  @override
  String get insightsWeekNeedsNights =>
      'En uke trenger tre netter før den vises.';

  @override
  String get insightsMonthNeedsNights =>
      'En måned trenger tre netter før den vises.';

  @override
  String get insightsScore => 'Poengsum';

  @override
  String get insightsAverage => 'gjennomsnitt';

  @override
  String get insightsTimeAsleep => 'Søvntid';

  @override
  String get insightsScoreSemantic => 'Poengsum per natt';

  @override
  String insightsScoreSemanticAverage(int average) {
    return 'Poengsum per natt, gjennomsnitt $average';
  }

  @override
  String get insightsTimeAsleepSemantic => 'Søvntid per natt mot målet ditt';

  @override
  String get insightsScoreSameWeek => 'Det samme som uken før';

  @override
  String get insightsScoreSameMonth => 'Det samme som måneden før';

  @override
  String insightsScoreChangeWeek(String change) {
    return '$change mot uken før';
  }

  @override
  String insightsScoreChangeMonth(String change) {
    return '$change mot måneden før';
  }

  @override
  String get insightsGoalExact => 'akkurat målet ditt';

  @override
  String insightsGoalUnder(String distance, String goal) {
    return '$distance under målet ditt på $goal';
  }

  @override
  String insightsGoalOver(String distance, String goal) {
    return '$distance over målet ditt på $goal';
  }

  @override
  String insightsGoalReached(int reached, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count netter',
      one: '1 natt',
    );
    return '$reached av $_temp0 nådde målet ditt.';
  }

  @override
  String get insightsBedAndWake => 'Leggetid og oppvåkning';

  @override
  String insightsTargets(String bed, String wake) {
    return 'mål $bed – $wake';
  }

  @override
  String insightsClockRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get insightsOnAverage => 'i snitt';

  @override
  String insightsBedWakeSemantic(String bed, String wake) {
    return 'Leggetid og oppvåkning per natt, i snitt $bed til $wake';
  }

  @override
  String get insightsSunTitle => 'Leggetid, oppvåkning og solen';

  @override
  String insightsDaylightLength(String length) {
    return 'Dagslys $length';
  }

  @override
  String insightsSunSemantic(String sunset, String sunrise) {
    return 'Leggetid og oppvåkning per natt mot dagslyset, solnedgang $sunset, soloppgang $sunrise';
  }

  @override
  String get insightsAsleep => 'Søvn';

  @override
  String get insightsDaylight => 'Dagslys';

  @override
  String get insightsWakeAroundSunrise => 'Du våkner rundt soloppgang.';

  @override
  String insightsWakeBeforeSunrise(String duration) {
    return 'Du våkner omtrent $duration før soloppgang.';
  }

  @override
  String insightsWakeAfterSunrise(String duration) {
    return 'Du våkner omtrent $duration etter soloppgang.';
  }

  @override
  String insightsDaysAsLong(String day) {
    return 'Dagene er like lange som $day.';
  }

  @override
  String insightsDaysShorter(String duration, String day) {
    return 'Dagene er $duration kortere enn $day.';
  }

  @override
  String insightsDaysLonger(String duration, String day) {
    return 'Dagene er $duration lengre enn $day.';
  }

  @override
  String insightsDayInYear(String day, int year) {
    return '$day $year';
  }

  @override
  String get insightsRegularity => 'Regelmessighet';

  @override
  String get insightsBedSpread => 'Spredning i leggetid';

  @override
  String get insightsWakeSpread => 'Spredning i oppvåkning';

  @override
  String insightsSpreadValue(String duration) {
    return '± $duration';
  }

  @override
  String get insightsSpreadSame => 'Like jevnt som før';

  @override
  String insightsSpreadSteadier(String duration) {
    return '$duration jevnere';
  }

  @override
  String insightsSpreadLessSteady(String duration) {
    return '$duration mindre jevnt';
  }

  @override
  String get insightsSpreadNote =>
      'Hvor langt en vanlig natt avviker fra gjennomsnittstiden din.';

  @override
  String get insightsStages => 'Stadier';

  @override
  String insightsStagesNote(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count netter',
      one: '1 natt',
    );
    return '$_temp0 · gjennomsnittsnatt';
  }

  @override
  String get insightsSleepDebt => 'Søvngjeld';

  @override
  String get insightsDebtLastDays => 'siste 14 dager';

  @override
  String get insightsDebtOverLastDays => 'de siste 14 dagene';

  @override
  String get insightsDebtOverTheseDays => 'disse 14 dagene';

  @override
  String insightsDebtSemanticLastDays(String debt) {
    return 'Søvngjeld de siste 14 dagene: $debt';
  }

  @override
  String insightsDebtSemanticPeriod(String period, String debt) {
    return 'Søvngjeld for $period: $debt';
  }

  @override
  String insightsDebtNote(String goal) {
    return 'Hver natt under $goal øker den; hver natt over betaler litt tilbake.';
  }

  @override
  String get insightsFactors => 'Faktorer';

  @override
  String get insightsLast90Days => 'siste 90 dager';

  @override
  String get insightsFactorsWaiting =>
      'En faktor vises når den har 5 netter med og 5 uten, de siste 90 dagene.';

  @override
  String get insightsFactorsIntro =>
      'Nettene dine med hver faktor, mot nettene dine uten. Ingen årsak, bare hva som skjedde.';

  @override
  String get insightsFactorBarsScore =>
      'Søyler: poengsum de nettene, mot netter uten. Trykk på en for å lese den.';

  @override
  String get insightsFactorBarsTimeAsleep =>
      'Søyler: minutter søvn de nettene, mot netter uten. Trykk på en for å lese den.';

  @override
  String get insightsFactorActiveDay => 'Aktiv dag';

  @override
  String get insightsFactorWorkout => 'Treningsøkt';

  @override
  String get insightsFactorLateWorkout => 'Sen treningsøkt';

  @override
  String get insightsTagCaffeineLate => 'Sent koffein';

  @override
  String get insightsTagAlcohol => 'Alkohol';

  @override
  String get insightsTagLateMeal => 'Sent måltid';

  @override
  String get insightsTagExercise => 'Trening';

  @override
  String get insightsTagStress => 'Stress';

  @override
  String get insightsTagScreenInBed => 'Skjerm i sengen';

  @override
  String get insightsTagNap => 'Lur';

  @override
  String get insightsTagUnwell => 'Uvel';

  @override
  String get insightsTagInSentenceCaffeineLate => 'sent koffein';

  @override
  String get insightsTagInSentenceAlcohol => 'alkohol';

  @override
  String get insightsTagInSentenceLateMeal => 'sent måltid';

  @override
  String get insightsTagInSentenceExercise => 'trening';

  @override
  String get insightsTagInSentenceStress => 'stress';

  @override
  String get insightsTagInSentenceScreenInBed => 'skjerm i sengen';

  @override
  String get insightsTagInSentenceNap => 'lur';

  @override
  String get insightsTagInSentenceUnwell => 'uvelhet';

  @override
  String get insightsNightsWithCaffeineLate => 'med sent koffein';

  @override
  String get insightsNightsWithAlcohol => 'med alkohol';

  @override
  String get insightsNightsWithLateMeal => 'med sent måltid';

  @override
  String get insightsNightsWithExercise => 'med trening';

  @override
  String get insightsNightsWithStress => 'med stress';

  @override
  String get insightsNightsWithScreenInBed => 'med skjerm i sengen';

  @override
  String get insightsNightsAfterNap => 'etter en lur';

  @override
  String get insightsNightsWhenUnwell => 'da du følte deg uvel';

  @override
  String get insightsNightsAfterActiveDay => 'etter en aktiv dag';

  @override
  String get insightsNightsAfterWorkout => 'etter en treningsøkt';

  @override
  String get insightsNightsAfterLateWorkout => 'etter en sen treningsøkt';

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
      other: 'de $count nettene',
      one: 'den ene natten',
    );
    String _temp1 = intl.Intl.selectLogic(score, {
      'lower': 'var poengsummen din $points lavere',
      'higher': 'var poengsummen din $points høyere',
      'other': 'var poengsummen din den samme',
    });
    String _temp2 = intl.Intl.selectLogic(slept, {
      'less': 'du sov $duration mindre',
      'more': 'du sov $duration mer',
      'other': 'du sov like lenge',
    });
    return 'I løpet av $_temp0 $nights $_temp1 og $_temp2.';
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
      other: 'de $count nettene',
      one: 'den ene natten',
    );
    String _temp1 = intl.Intl.selectLogic(score, {
      'lower': 'var poengsummen din $points lavere',
      'higher': 'var poengsummen din $points høyere',
      'other': 'var poengsummen din den samme',
    });
    String _temp2 = intl.Intl.selectLogic(slept, {
      'less': 'du sov $duration mindre',
      'more': 'du sov $duration mer',
      'other': 'du sov like lenge',
    });
    return 'Fra $source. I løpet av $_temp0 $nights $_temp1 og $_temp2.';
  }

  @override
  String insightsFactorProgressWith(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total netter',
      one: '1 natt',
    );
    return '$count av $_temp0 med';
  }

  @override
  String insightsFactorProgressWithout(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total netter',
      one: '1 natt',
    );
    return '$count av $_temp0 uten';
  }

  @override
  String insightsGatheringOne(String first) {
    return '$first samler fortsatt netter.';
  }

  @override
  String insightsGatheringTwo(String first, String second) {
    return '$first og $second samler fortsatt netter.';
  }

  @override
  String insightsGatheringMore(String first, String second, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tagger til',
      one: '1 tagg til',
    );
    return '$first, $second og $_temp0 samler fortsatt netter.';
  }

  @override
  String get journalTitle => 'Dagbok';

  @override
  String get journalAddNight => 'Legg til natt';

  @override
  String get journalDeleteFailed => 'Kunne ikke slette natten. Prøv igjen.';

  @override
  String get journalLoadFailedTitle => 'Kunne ikke åpne nettene dine';

  @override
  String get journalLoadFailedMessage => 'Noe gikk galt på denne telefonen.';

  @override
  String get journalTryAgain => 'Prøv igjen';

  @override
  String get journalEmptyTitle => 'Ingen netter ennå';

  @override
  String get journalEmptyMessage => 'Nettene dine samles her, én hver morgen.';

  @override
  String journalMonthAverages(int score, String duration) {
    return 'Snitt $score · $duration';
  }

  @override
  String get journalDelete => 'Slett';

  @override
  String get journalManual => 'Manuell';

  @override
  String get journalEditNight => 'Rediger natt';

  @override
  String get journalAddNightMessage =>
      'Leggetid og oppvåkning gir en delvis poengsum.';

  @override
  String get journalEditNightMessage => 'Lagt til av deg · delvis poengsum';

  @override
  String get journalSave => 'Lagre';

  @override
  String get journalDeleteNight => 'Slett natt';

  @override
  String get journalWakeNotAfterBed => 'Oppvåkningen må være etter leggetid';

  @override
  String journalTooLong(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'En natt kan være maks $hours timer',
      one: 'En natt kan være maks 1 time',
    );
    return '$_temp0';
  }

  @override
  String get journalInFuture => 'Denne natten er ikke over ennå';

  @override
  String get journalWokeUpOn => 'Våknet den';

  @override
  String journalDayTaken(String day) {
    return 'Du har allerede en natt den $day';
  }

  @override
  String get journalOpenIt => 'Åpne den';

  @override
  String get journalBedTime => 'Leggetid';

  @override
  String get journalWakeTime => 'Oppvåkning';

  @override
  String journalInBed(String duration) {
    return '$duration i sengen';
  }

  @override
  String get journalSaveFailed => 'Kunne ikke lagre natten. Prøv igjen.';

  @override
  String get journalWokeUpOnMessage => 'Natten hører til dagen du våknet.';

  @override
  String get journalDone => 'Ferdig';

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
  String get languageSaveFailed => 'Kunne ikke lagre språket.';

  @override
  String get nightTagCaffeineLate => 'Sent koffein';

  @override
  String get nightTagAlcohol => 'Alkohol';

  @override
  String get nightTagLateMeal => 'Sent måltid';

  @override
  String get nightTagExercise => 'Trening';

  @override
  String get nightTagStress => 'Stress';

  @override
  String get nightTagScreenInBed => 'Skjerm i sengen';

  @override
  String get nightTagNap => 'Lur';

  @override
  String get nightTagUnwell => 'Uvel';

  @override
  String get nightTargetsReadFailed => 'Kunne ikke lese søvnmålene dine.';

  @override
  String get nightTargetsSaveFailed => 'Kunne ikke lagre søvnmålene dine.';

  @override
  String get nightSettingsSection => 'Søvn';

  @override
  String get nightSleepGoal => 'Søvnmål';

  @override
  String get nightWakeUpBy => 'Våkne innen';

  @override
  String nightWakeOutOfRange(String earliest, String latest) {
    return 'Oppvåkningen må være mellom $earliest og $latest.';
  }

  @override
  String nightGoalTooLong(String longest) {
    return 'Søvnmålet kan være maks $longest.';
  }

  @override
  String get nightBed => 'Leggetid';

  @override
  String get nightBedSubtitle => 'Fra målet ditt og det smarte vinduet';

  @override
  String get nightSave => 'Lagre';

  @override
  String nightActivityWakeUpBy(String time) {
    return 'Våkne innen $time';
  }

  @override
  String nightActivitySmartFrom(String time) {
    return 'Smart fra $time';
  }

  @override
  String get nightActivitySnoozed => 'Slumrer';

  @override
  String nightActivityRingsAgainAt(String time) {
    return 'Ringer igjen kl. $time';
  }

  @override
  String get nightActivityGoodMorning => 'God morgen';

  @override
  String nightActivityWakeUpByRangAt(String wake, String rang) {
    return 'Våkne innen $wake · ringte kl. $rang';
  }

  @override
  String get nightActivityTapToEnd => 'Trykk for å avslutte natten';

  @override
  String nightActivitySnooze(String duration) {
    return 'Slumre $duration';
  }

  @override
  String get nightActivityStop => 'Stopp';

  @override
  String get onboardingContinue => 'Fortsett';

  @override
  String get onboardingNotNow => 'Ikke nå';

  @override
  String get onboardingTryAgain => 'Prøv igjen';

  @override
  String get onboardingSave => 'Lagre';

  @override
  String get onboardingBack => 'Tilbake';

  @override
  String get onboardingHaveAccount => 'Jeg har allerede en konto';

  @override
  String onboardingSystemAsksNext(String system) {
    return '$system spør deretter.';
  }

  @override
  String get onboardingStoreAppleHealth => 'Apple Health';

  @override
  String get onboardingStoreHealthApp => 'Helse';

  @override
  String get onboardingStoreHealthConnect => 'Health Connect';

  @override
  String get onboardingFinishSignInFailed => 'Kunne ikke fullføre påloggingen.';

  @override
  String get onboardingWelcomeTitle => 'Søvn, varsomt målt';

  @override
  String get onboardingWelcomeBody =>
      'Puff blir kjent med nettene dine sammen med deg. Noen spørsmål, så starter du i natt.';

  @override
  String get onboardingWelcomeStart => 'Kom i gang';

  @override
  String get onboardingReasonsTitle => 'Hva bringer deg hit?';

  @override
  String get onboardingReasonsSubtitle =>
      'Velg alt som passer. Planen din formes etter det.';

  @override
  String get onboardingReasonFallingAsleep => 'Å sovne';

  @override
  String get onboardingReasonSleepingThrough => 'Sove hele natten';

  @override
  String get onboardingReasonWakingRested => 'Våkne uthvilt';

  @override
  String get onboardingReasonUnderstandingSleep => 'Forstå søvnen min';

  @override
  String get onboardingReasonSnoring => 'Snorking';

  @override
  String get onboardingFactorsTitle => 'Hva påvirker søvnen din?';

  @override
  String get onboardingFactorsSubtitle =>
      'Velg det som stemmer. Tipsene dine og det Puff lytter etter, starter her.';

  @override
  String get onboardingFactorStress => 'Stress';

  @override
  String get onboardingFactorSnoring => 'Snorking';

  @override
  String get onboardingFactorLateScreens => 'Skjerm sent';

  @override
  String get onboardingFactorIrregularSchedule => 'Uregelmessige tider';

  @override
  String get onboardingFactorRacingThoughts => 'Tankekjør';

  @override
  String get onboardingFactorTemperature => 'Temperatur';

  @override
  String get onboardingFactorPartner => 'Partner';

  @override
  String get onboardingFactorChildren => 'Barn';

  @override
  String get onboardingFactorPet => 'Kjæledyr';

  @override
  String get onboardingFactorNoise => 'Støy';

  @override
  String get onboardingFactorBathroomBreaks => 'Toalettbesøk';

  @override
  String get onboardingFactorCaffeine => 'Koffein';

  @override
  String get onboardingFactorAlcohol => 'Alkohol';

  @override
  String get onboardingSexTitle => 'Hvilket kjønn har du?';

  @override
  String get onboardingSexSubtitle =>
      'Søvnen endrer seg på ulike måter gjennom livet. Dette finjusterer bare innsikten din.';

  @override
  String get onboardingSexFemale => 'Kvinne';

  @override
  String get onboardingSexMale => 'Mann';

  @override
  String get onboardingSexNotSaid => 'Vil ikke oppgi';

  @override
  String get onboardingAgeTitle => 'Hvor gammel er du?';

  @override
  String get onboardingAgeSubtitle =>
      'Hvor mye søvn du trenger, endrer seg med alderen.';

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
  String get onboardingAgeNotSaid => 'Vil ikke oppgi';

  @override
  String get onboardingConsentTitle => 'Søvndataene dine';

  @override
  String get onboardingConsentProcessTitle => 'Hva vi behandler';

  @override
  String onboardingConsentProcessBody(String store) {
    return 'Hvordan du beveger deg og hvordan rommet ditt høres ut om natten, svarene dine og, hvis du tillater det, $store.';
  }

  @override
  String get onboardingConsentWhereTitle => 'Hvor det havner';

  @override
  String get onboardingConsentWhereBody =>
      'Hver natt sikkerhetskopieres til kontoen din og hjelper med å trene GoodNights søvnmodell. Treningen får også korte opptak av nattens lyder, selv om du slår av «Lagre klipp», og tekniske notater, for eksempel når appen var åpen eller spilte av en lyd, avbrudd som anrop og volumet på telefonen din.';

  @override
  String get onboardingConsentAnalyticsTitle =>
      'Bruks- og krasjrapporter er på';

  @override
  String onboardingConsentAnalyticsBody(String store) {
    return 'Knyttet til en tilfeldig ID, ikke navnet ditt. Når du godtar, kommer også resultatene fra nettene telefonen måler og hver natts kilde med, aldri verdier fra $store eller opptak. Du kan slå dem av i Innstillinger.';
  }

  @override
  String get onboardingConsentAgree => 'Godta og fortsett';

  @override
  String get onboardingConsentPolicy => 'Les personvernerklæringen';

  @override
  String get onboardingConsentReadOn => 'Les videre';

  @override
  String get onboardingConsentNotReady =>
      'Ikke klar? Svarene dine blir på denne telefonen til du godtar.';

  @override
  String get onboardingConsentFailed =>
      'Kunne ikke lagre samtykket ditt. Prøv igjen.';

  @override
  String get onboardingHealthPastTitle => 'De tidligere nettene dine';

  @override
  String onboardingHealthPastBody(String store) {
    return 'GoodNight leser nettene $store allerede har, så planen din tar utgangspunkt i dem.';
  }

  @override
  String get onboardingHealthStagesTitle => 'Stadier fra klokken din';

  @override
  String get onboardingHealthStagesBodyApple =>
      'Ha på deg en Apple Watch i sengen, så blir stadiene og pulsen med.';

  @override
  String get onboardingHealthStagesBodyAndroid =>
      'Ha på deg en klokke eller et armbånd i sengen, så blir stadiene og pulsen med.';

  @override
  String get onboardingHealthReadOnlyTitle => 'Bare lesing';

  @override
  String get onboardingHealthReadOnlyBody =>
      'Ingen klokke? GoodNight fungerer uten.';

  @override
  String onboardingHealthAllow(String store) {
    return 'Tillat $store';
  }

  @override
  String get onboardingSleepSoFarTitle => 'Søvnen din så langt';

  @override
  String onboardingSleepSoFarSubtitle(String store) {
    return 'Fra $store. Trykk på en tid for å endre den.';
  }

  @override
  String get onboardingSleepSoFarConfirm => 'Ser riktig ut';

  @override
  String get onboardingUsualSleepTitle => 'Når sover du vanligvis?';

  @override
  String get onboardingUsualSleepSubtitle =>
      'Du kan endre dette når som helst.';

  @override
  String onboardingNoHistory(String store) {
    return 'Ingen søvnhistorikk fra $store ennå, så start med de vanlige tidene dine.';
  }

  @override
  String get onboardingBedTime => 'Leggetid';

  @override
  String get onboardingWakeTime => 'Oppvåkning';

  @override
  String onboardingGoalLine(String goal) {
    return '$goal søvn · målet ditt';
  }

  @override
  String get onboardingGoalNote => 'Du kan endre det i Innstillinger.';

  @override
  String onboardingHealthNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'De siste $count nettene dine',
      one: 'Den siste natten din',
    );
    return '$_temp0';
  }

  @override
  String onboardingHealthSource(String store, String source) {
    return '$store · $source';
  }

  @override
  String get onboardingInBedOnAverage => 'i sengen i snitt';

  @override
  String get onboardingUsualBedTime => 'Vanlig leggetid';

  @override
  String get onboardingUsualWakeTime => 'Vanlig oppvåkning';

  @override
  String onboardingChartNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Siste $count netter',
      one: 'Siste natt',
    );
    return '$_temp0';
  }

  @override
  String onboardingChartSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Leggetid og oppvåkning de siste $count nettene',
      one: 'Leggetid og oppvåkning den siste natten',
    );
    return '$_temp0';
  }

  @override
  String onboardingHealthSays(String time) {
    return 'Helsedata sier $time. Velg det som føles riktig.';
  }

  @override
  String onboardingTimeSemantics(String label, String time) {
    return '$label, $time';
  }

  @override
  String get onboardingWatchTitle => 'Har du på deg en klokke i sengen?';

  @override
  String onboardingWatchSubtitle(String store) {
    return 'GoodNight leser den fra $store.';
  }

  @override
  String get onboardingWatchPhoneOnly => 'Nei, bare telefonen';

  @override
  String get onboardingWatchApple => 'Apple Watch';

  @override
  String get onboardingWatchOther => 'En annen klokke eller et armbånd';

  @override
  String get onboardingWatchAny => 'En klokke eller et armbånd';

  @override
  String get onboardingWatchNote =>
      'Med en klokke kommer stadiene fra den og lydene fra telefonen.';

  @override
  String get onboardingTourMorningTitle => 'Hver morgen, en rask reprise';

  @override
  String get onboardingTourMorningBody =>
      'Natten din spilles av på noen sekunder, så legger rapporten seg på plass.';

  @override
  String get onboardingListeningFailed => 'Kunne ikke lytte til rommet ditt.';

  @override
  String get onboardingListeningTitle => 'Nå lytter vi til rommet ditt';

  @override
  String get onboardingListeningTryIt =>
      'Prøv nå: si noe eller klapp. Se nivået stige.';

  @override
  String get onboardingListeningAllow => 'Tillat mikrofon';

  @override
  String get onboardingListeningRefusedTitle =>
      'Puff kan ikke høre rommet ditt';

  @override
  String get onboardingListeningRefusedBody =>
      'Uten mikrofonen kan ikke telefonen høre nettene dine. Du kan tillate den senere i Innstillinger.';

  @override
  String get onboardingListeningPrompt => 'Host, snakk eller lag en lyd.';

  @override
  String get onboardingRoomLevelUnknown => 'Romnivå ukjent';

  @override
  String onboardingRoomLevel(int level) {
    String _temp0 = intl.Intl.pluralLogic(
      level,
      locale: localeName,
      other: 'Romnivå $level desibel',
      one: 'Romnivå 1 desibel',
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
  String get onboardingOpenSettings => 'Åpne Innstillinger';

  @override
  String onboardingRoomRests(int level) {
    return 'Rommet ditt hviler på $level dB';
  }

  @override
  String get onboardingRoomRestsNote =>
      'Om natten noterer Puff det som stiger over det.';

  @override
  String get onboardingAlarmSaveFailed => 'Kunne ikke lagre alarmen din.';

  @override
  String get onboardingWakeUpBy => 'Våkne innen';

  @override
  String onboardingWakeUpBySemantics(String time) {
    return 'Våkne innen $time';
  }

  @override
  String get onboardingWindowOff => 'Av';

  @override
  String onboardingAlarmAtWake(String wake) {
    return 'Kl. $wake, selv i dyp søvn.';
  }

  @override
  String onboardingAlarmBetween(String from, String wake) {
    return 'Mellom $from og $wake, i ditt letteste øyeblikk.';
  }

  @override
  String onboardingBedStays(String bed, String goal) {
    return 'Leggetiden blir værende kl. $bed for dine $goal.';
  }

  @override
  String onboardingBedMoves(String bed, String goal) {
    return 'Leggetiden flyttes til $bed, så du fortsatt får $goal.';
  }

  @override
  String onboardingNeverAfter(String wake) {
    return 'Aldri etter $wake.';
  }

  @override
  String get onboardingSetAlarm => 'Still alarm';

  @override
  String get onboardingWakeSheetMessage =>
      'Smart vekking kan ringe tidligere, aldri senere.';

  @override
  String onboardingWakeOutOfRange(String earliest, String latest) {
    return 'Oppvåkningen må være mellom $earliest og $latest.';
  }

  @override
  String onboardingBedOutOfRange(String earliest, String latest) {
    return 'Leggetiden må være mellom $earliest og $latest.';
  }

  @override
  String get onboardingFirstMixTitle => 'Dette er det som har spilt.';

  @override
  String get onboardingFirstMixBody =>
      'Gjør den til din: dra en lyd inn eller ut, trykk på den for å stille inn volumet. Du hører det med en gang, og det lagres som din første miks.';

  @override
  String get onboardingNudgeOff => 'Påminnelse om leggetid av';

  @override
  String get onboardingNudgeTitle => 'En påminnelse før leggetid';

  @override
  String onboardingNudgeNoteTitle(String time) {
    return 'En rolig påminnelse kl. $time';
  }

  @override
  String onboardingNudgeLeadHalfHour(String bed) {
    return 'En halvtime før leggetiden din kl. $bed.';
  }

  @override
  String onboardingNudgeLeadHour(String bed) {
    return 'En time før leggetiden din kl. $bed.';
  }

  @override
  String onboardingNudgeLeadMinutes(int minutes, String bed) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutter før leggetiden din kl. $bed.',
      one: '1 minutt før leggetiden din kl. $bed.',
    );
    return '$_temp0';
  }

  @override
  String get onboardingNudgeOnlyTitle => 'Bare denne';

  @override
  String get onboardingNudgeOnlyBody =>
      'Ingen nyheter og ingen tilbud. Bare påminnelsen du stiller inn.';

  @override
  String get onboardingNudgeChangeTitle => 'Du bestemmer';

  @override
  String get onboardingNudgeChangeBody =>
      'Flytt den eller slå den av når som helst i Innstillinger.';

  @override
  String get onboardingNudgeAllow => 'Tillat varsler';

  @override
  String get onboardingNudgeDeclined =>
      'Ingen påminnelse foreløpig. Slå den på når som helst i Innstillinger › Varsler.';

  @override
  String get onboardingNudgeOffTitle => 'Varsler er av';

  @override
  String onboardingNudgeOffBody(String system, String time) {
    return 'Du slo dem av ved alarmen. Slå dem på i innstillingene for $system, så kommer påminnelsen kl. $time.';
  }

  @override
  String get onboardingNudgeTurnOn => 'Slå på';

  @override
  String get onboardingLocationRealTitle => 'Den ekte himmelen';

  @override
  String get onboardingLocationRealBody =>
      'Kveldens scene går ned med solnedgangen din og våkner med soloppgangen din.';

  @override
  String get onboardingLocationMorningTitle => 'Morgenlys';

  @override
  String get onboardingLocationMorningBody =>
      'Hver morgen viser når solen er oppe, så du kan få dagslys tidlig.';

  @override
  String get onboardingLocationSeasonsTitle => 'Årstidene dine';

  @override
  String get onboardingLocationSeasonsBody =>
      'Innsikt viser lengden på dagene dine ved siden av søvnen din.';

  @override
  String get onboardingLocationFromZone => 'Fra tidssonen din';

  @override
  String get onboardingLocationTitle => 'Din egen himmel';

  @override
  String get onboardingLocationAllow => 'Tillat posisjon';

  @override
  String onboardingLocationPrivacy(String system) {
    return 'Bare omtrent hvor du er, og det blir værende på denne telefonen. $system spør deretter.';
  }

  @override
  String get onboardingLocationRefused =>
      'Det går også fint. Innstillinger › Soltider kan bruke posisjonen din senere.';

  @override
  String onboardingLocationRefusedCity(String city) {
    return 'Det går også fint. Soloppgang og solnedgang kommer fra tidssonen din, $city. Innstillinger › Soltider kan bruke posisjonen din senere.';
  }

  @override
  String onboardingLocationSkyLabel(String month, String dayLength) {
    return '$month · $dayLength';
  }

  @override
  String get onboardingBuildingTitle => 'Planen din lages';

  @override
  String get onboardingBuildingBody =>
      'Ut fra svarene dine, ett steg om gangen.';

  @override
  String get onboardingSeeMyPlan => 'Se planen min';

  @override
  String onboardingPlanTargets(String wake, String goal) {
    return 'Våkne $wake, $goal søvn';
  }

  @override
  String onboardingPlanTargetsResult(String bed, String lightsOut) {
    return 'leggetid $bed, lyset av innen $lightsOut';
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
      other: '$count til',
      one: '1 til',
    );
    return '$first, $second, $third og $_temp0';
  }

  @override
  String onboardingPlanConcernsResult(int count, String countWord) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'rapporten din følger med på alle $countWord',
      two: 'rapporten din følger med på begge',
      one: 'rapporten din følger med på det',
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
      '7': 'sju',
      '8': 'åtte',
      '9': 'ni',
      '10': 'ti',
      'other': '$count',
    });
    return '$_temp0';
  }

  @override
  String onboardingPlanRoomResult(int level) {
    return 'Puff noterer lyder over $level dB';
  }

  @override
  String onboardingPlanWatch(int count, String source) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$source, siste $count netter',
      one: '$source, siste natt',
    );
    return '$_temp0';
  }

  @override
  String onboardingPlanWatchAverage(String asleep) {
    return '$asleep i snitt';
  }

  @override
  String onboardingPlanWatchAverageGain(String asleep, String gain) {
    return '$asleep i snitt · $gain å hente';
  }

  @override
  String onboardingPlanSunrise(String time) {
    return 'Soloppgang $time der du er';
  }

  @override
  String onboardingPlanSmartWindow(String from, String wake) {
    return 'smart vindu $from – $wake';
  }

  @override
  String onboardingPlanWakeAt(String wake) {
    return 'våkne $wake';
  }

  @override
  String get onboardingConcernFallingAsleep => 'innsovning';

  @override
  String get onboardingConcernWakingAtNight => 'oppvåkninger om natten';

  @override
  String get onboardingConcernWakingTired => 'trøtte morgener';

  @override
  String get onboardingConcernSnoring => 'snorking';

  @override
  String get onboardingConcernUnderstandingSleep => 'å forstå søvnen din';

  @override
  String get onboardingConcernStress => 'stress';

  @override
  String get onboardingConcernLateScreens => 'skjerm sent';

  @override
  String get onboardingConcernIrregularSchedule => 'uregelmessige tider';

  @override
  String get onboardingConcernRacingThoughts => 'tankekjør';

  @override
  String get onboardingConcernTemperature => 'temperaturen i rommet';

  @override
  String get onboardingConcernPartner => 'en partner';

  @override
  String get onboardingConcernChildren => 'barn';

  @override
  String get onboardingConcernPet => 'et kjæledyr';

  @override
  String get onboardingConcernNoise => 'støy';

  @override
  String get onboardingConcernBathroomBreaks => 'toalettbesøk';

  @override
  String get onboardingConcernCaffeine => 'sent koffein';

  @override
  String get onboardingConcernAlcohol => 'alkohol';

  @override
  String get onboardingSummaryChapter => 'KAPITTEL 3 · PLANEN DIN';

  @override
  String get onboardingSummaryTitle => 'Planen din';

  @override
  String onboardingSummaryReminder(String time) {
    return 'Påminnelse om leggetid kl. $time';
  }

  @override
  String get onboardingStagesApple => 'Stadier fra Apple Watch-en din';

  @override
  String get onboardingStagesWatch => 'Stadier fra klokken din';

  @override
  String get onboardingSoundsPhone => 'Lyder fra telefonen';

  @override
  String get onboardingMovementPhone => 'Bevegelse fra telefonen på madrassen';

  @override
  String get onboardingJournalNights => 'Netter du legger til i dagboken';

  @override
  String get onboardingJournalMicOff =>
      'Mikrofonen er av, så telefonen måler ikke';

  @override
  String get onboardingEveryNight => 'Hver natt';

  @override
  String onboardingGoalPerNight(String goal) {
    return '$goal per natt';
  }

  @override
  String onboardingSmartFrom(String time) {
    return 'Smart fra $time';
  }

  @override
  String get onboardingSignInFailed => 'Kunne ikke logge på.';

  @override
  String get onboardingSignInTitle => 'Behold nettene dine';

  @override
  String get onboardingSignInBody =>
      'Nettene og abonnementet ditt blir værende på kontoen din, på denne telefonen og den neste.';

  @override
  String get onboardingSignInApple => 'Logg på med Apple';

  @override
  String get onboardingSignInGoogle => 'Fortsett med Google';

  @override
  String get onboardingSignInEmail => 'Fortsett med e-post';

  @override
  String get onboardingSoundsGathering => 'Henter nattens lyder';

  @override
  String get onboardingSoundsOfflineTitle => 'Lydene trenger en tilkobling';

  @override
  String get onboardingSoundsFailedTitle => 'Lydene kunne ikke lastes inn';

  @override
  String get onboardingSoundsOfflineBody =>
      'GoodNight henter nattlydene sine én gang. Deretter spilles de av uten nett.';

  @override
  String get onboardingSoundsFailedBody =>
      'GoodNight prøver igjen av seg selv om et øyeblikk.';

  @override
  String onboardingTrialTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'De første $count nettene dine er gratis',
      one: 'Den første natten din er gratis',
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
  String get onboardingTrialOpensTitle => 'I natt: alt åpner seg';

  @override
  String get onboardingTrialOpensLine => 'Du betaler ingenting i dag.';

  @override
  String onboardingTrialReminderTitle(int night) {
    return 'Natt $night: vi minner deg på det';
  }

  @override
  String get onboardingTrialReminderLine =>
      'En beskjed to dager før den slutter.';

  @override
  String get onboardingTrialCheckDate => 'Sjekk datoen i Innstillinger.';

  @override
  String onboardingTrialPlanTitle(int night) {
    return 'Etter natt $night: planen din starter';
  }

  @override
  String get onboardingTrialPlanLine =>
      'Avslutt når som helst før, så trekkes ingenting.';

  @override
  String onboardingTrialTryFor(String price) {
    return 'Prøv for $price';
  }

  @override
  String onboardingTrialNightsLabel(int count, int reminder) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count gratis netter fra i natt, med en påminnelse natt $reminder.',
      one: '1 gratis natt fra i natt, med en påminnelse natt $reminder.',
    );
    return '$_temp0';
  }

  @override
  String onboardingTrialNightsLabelNoReminder(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gratis netter fra i natt.',
      one: '1 gratis natt fra i natt.',
    );
    return '$_temp0';
  }

  @override
  String get reminderChannelName => 'Påminnelse om leggetid';

  @override
  String get reminderChannelDescription =>
      'En påminnelse før den planlagte leggetiden din.';

  @override
  String get reminderNotificationTitle => 'På tide å roe ned';

  @override
  String reminderNotificationBody(String time, String goal) {
    return 'Legg deg kl. $time, så holder du målet ditt på $goal.';
  }

  @override
  String get reminderUnreadable =>
      'Kunne ikke lese påminnelsen om leggetid. Viser standardverdien.';

  @override
  String get reminderNotSaved => 'Kunne ikke lagre påminnelsen om leggetid.';

  @override
  String get reminderSection => 'Varsler';

  @override
  String get reminderTitle => 'Påminnelse om leggetid';

  @override
  String get reminderOff => 'Av';

  @override
  String get reminderNotificationsOff =>
      'Varsler er av: påminnelsen kan ikke vises.';

  @override
  String reminderSheetMessage(String time) {
    return 'Før leggetid kl. $time, ut fra vekketiden og søvnmålet ditt.';
  }

  @override
  String reminderAt(String time) {
    return 'Kl. $time';
  }

  @override
  String get reminderRemindMe => 'Minn meg på';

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
  String get reminderRefusedTitle => 'Varsler er av';

  @override
  String reminderRefusedMessage(String system) {
    return 'Påminnelsen din er på, men $system viser den ikke før varsler er tillatt.';
  }

  @override
  String get reminderTurnOn => 'Slå på';

  @override
  String get reminderNotNow => 'Ikke nå';

  @override
  String get reviewTitle => 'Liker du GoodNight?';

  @override
  String get reviewMessage => 'Svaret ditt hjelper oss å bli bedre.';

  @override
  String get reviewYes => 'Ja!';

  @override
  String get reviewNo => 'Egentlig ikke';

  @override
  String get reviewClose => 'Lukk';

  @override
  String get reviewThanksTitle => 'Takk for at du sa ifra';

  @override
  String get reviewThanksMessage =>
      'Fortell oss hva vi kan forbedre, så ser vi på det.';

  @override
  String get reviewWriteToUs => 'Skriv til oss';

  @override
  String get soundsSettingsUnreadable =>
      'Kunne ikke lese Lagre klipp. Viser standardverdien.';

  @override
  String get soundsSettingsNotSaved => 'Kunne ikke lagre Lagre klipp.';

  @override
  String get soundsSettingsSection => 'Nattlyder';

  @override
  String get soundsSaveClips => 'Lagre klipp';

  @override
  String get soundsSaveClipsSubtitle =>
      'Uansett noteres lydene, og opptak sendes for å trene GoodNight';

  @override
  String get soundsQuestionsTitle => 'Hjelp Puff å lære';

  @override
  String soundsQuestionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tre lyder vi ikke var sikre på.',
      two: 'To lyder vi ikke var sikre på.',
      one: 'Én lyd vi ikke var sikre på.',
    );
    return '$_temp0';
  }

  @override
  String get soundsStopClip => 'Stopp klippet';

  @override
  String get soundsPlayClip => 'Spill av klippet';

  @override
  String get soundsQuestionsThanks => 'Takk! Det hjelper Puff å lære.';

  @override
  String get soundsYes => 'Ja';

  @override
  String get soundsNo => 'Nei';

  @override
  String get soundsWhatWasIt => 'Hva var det?';

  @override
  String get soundsSomethingElse => 'Noe annet';

  @override
  String get soundsAskSnoring => 'Var dette snorking?';

  @override
  String get soundsAskCough => 'Var dette en hoste?';

  @override
  String get soundsAskSpeech => 'Var dette prat?';

  @override
  String get soundsAskNoise => 'Var dette en høy lyd?';

  @override
  String get soundsKindSnoring => 'Snorking';

  @override
  String get soundsKindCough => 'Hoste';

  @override
  String get soundsKindSpeech => 'Prat';

  @override
  String get soundsKindNoise => 'Høy lyd';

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
    return '$kind · $amount · ukjent type';
  }

  @override
  String get soundsChipAll => 'Alle';

  @override
  String get soundsChipNoise => 'Støy';

  @override
  String get soundsNoClipsSnoring => 'Ingen snorkeklipp igjen.';

  @override
  String get soundsNoClipsCough => 'Ingen hosteklipp igjen.';

  @override
  String get soundsNoClipsSpeech => 'Ingen prateklipp igjen.';

  @override
  String get soundsNoClipsNoise => 'Ingen klipp av høye lyder igjen.';

  @override
  String get soundsNoneSnoring => 'Ingen snorking hørt.';

  @override
  String get soundsNoneCough => 'Ingen hoste hørt.';

  @override
  String get soundsNoneSpeech => 'Ingen prat hørt.';

  @override
  String get soundsNoneNoise => 'Ingen høye lyder hørt.';

  @override
  String soundsSpan(String from, String to) {
    return '$from–$to';
  }

  @override
  String get soundsPageTitle => 'Nattlyder';

  @override
  String get soundsDeleteFailed => 'Kunne ikke slette klippet. Prøv igjen.';

  @override
  String get soundsNightGoneTitle => 'Denne natten er borte';

  @override
  String get soundsNightGoneMessage => 'Den kan ha blitt slettet.';

  @override
  String get soundsBack => 'Tilbake';

  @override
  String get soundsNightFailedTitle => 'Kunne ikke åpne natten';

  @override
  String get soundsNightFailedMessage => 'Gå tilbake og prøv igjen.';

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
      other: '$night · $count lyder',
      one: '$night · 1 lyd',
    );
    return '$_temp0';
  }

  @override
  String get soundsClipsOff =>
      'Klipp er av, så disse lydene kan ikke spilles av.';

  @override
  String get soundsSettingsLink => 'Innstillinger';

  @override
  String soundsMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lyder til.',
      one: '1 lyd til.',
    );
    return '$_temp0';
  }

  @override
  String get soundsPlay => 'Spill av';

  @override
  String get soundsDelete => 'Slett';

  @override
  String soundsDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lyder slettet',
      one: 'Klippet er slettet',
    );
    return '$_temp0';
  }

  @override
  String get soundsUndo => 'Angre';

  @override
  String soundsClipPlace(String time, int index, int total) {
    return '$time · $index av $total';
  }

  @override
  String get soundsClipNotPlayed => 'Kunne ikke spille av klippet.';

  @override
  String soundsDeleteSounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Slett $count lyder',
      one: 'Slett',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardTitle => 'Lyder';

  @override
  String soundsCardShaded(String spans) {
    return 'Skyggelagt: lydene dine spilte, $spans.';
  }

  @override
  String soundsCardPlayedSpan(String from, String to) {
    return '$from – $to';
  }

  @override
  String get soundsCardAllNight =>
      'Lydene dine spilte hele natten, så vi lyttet ikke etter nattens lyder.';

  @override
  String get soundsCardListen => 'Lytt til natten';

  @override
  String get soundsCardSee => 'Se nattens lyder';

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
      other: '$count lyder',
      one: '1 lyd',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardNone => 'Ingen';

  @override
  String get soundsCardWearable =>
      'For å høre snorking og prat, start natten under I natt med telefonen i sengen.';

  @override
  String get soundsCardQuiet =>
      'En rolig natt. Ingen snorking, hoste eller prat hørt.';

  @override
  String get soundsCardSnoring => 'Snorking';

  @override
  String soundsCardCoughs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hostinger',
      one: 'Hoste',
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
      other: 'Høye lyder',
      one: 'Høy lyd',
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
  String get soundsActivityPlay => 'Spill av';

  @override
  String get soundsActivityStop => 'Stopp';

  @override
  String get soundscapeMixSaved => 'Miksen er lagret.';

  @override
  String get soundscapeMixNotSaved => 'Kunne ikke lagre miksen.';

  @override
  String get soundscapeTryAgain => 'Prøv igjen';

  @override
  String get soundscapeNotPlayed => 'Kunne ikke spille av lydene.';

  @override
  String soundscapeNotDownloadedNamed(String name) {
    return 'Kunne ikke laste ned $name.';
  }

  @override
  String get soundscapeNotDownloaded => 'Kunne ikke laste ned lydene.';

  @override
  String get soundscapeGettingSounds => 'Henter lydene';

  @override
  String get soundscapeStopSounds => 'Stopp lydene';

  @override
  String get soundscapePlaySounds => 'Spill av lydene';

  @override
  String get soundscapeSaveMix => 'Lagre miks';

  @override
  String get soundscapeAllNight => 'Hele natten';

  @override
  String get soundscapeTimerTitle => 'Stopp lydene etter';

  @override
  String get soundscapeAllSoundsTitle => 'Alle lyder';

  @override
  String get soundscapeAllSoundsMessage =>
      'Trykk på en lyd for å legge den til i miksen din.';

  @override
  String get soundscapeMixFullLead => 'Miksen din er full.';

  @override
  String soundscapeMixFullMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Den rommer $count lyder: ta én ut av ringen for å legge til en annen.',
      one:
          'Den rommer $count lyd: ta én ut av ringen for å legge til en annen.',
    );
    return '$_temp0';
  }

  @override
  String soundscapeMinutesLeft(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min igjen',
      one: '1 min igjen',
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
    return 'Sett $title på pause';
  }

  @override
  String soundscapePlay(String title) {
    return 'Spill av $title';
  }

  @override
  String get soundscapeCardTitle => 'Lyder';

  @override
  String soundscapeCardOn(String title, String timer) {
    return 'Lyder: $title, $timer';
  }

  @override
  String soundscapeCardOffLabel(String title) {
    return 'Lyder: $title, av';
  }

  @override
  String get soundscapeCardOff => 'Av';

  @override
  String get soundscapeCardAllNight =>
      'Lydene dine spiller hele natten, så i natt lytter vi ikke etter lyder.';

  @override
  String get soundscapePageFailedTitle => 'Lyder kunne ikke åpnes';

  @override
  String get soundscapePageFailedMessage => 'Lukk appen og åpne den igjen.';

  @override
  String get soundscapePageLabel => 'LYDER';

  @override
  String get soundscapePlaybackChannel => 'Lyder';

  @override
  String get soundscapePlaybackTitle => 'Lydene dine spilles';

  @override
  String get soundscapeSaveMixTitle => 'Lagre miks';

  @override
  String get soundscapeSaveMixMessage => 'Gi miksen din et navn.';

  @override
  String get soundscapeRenameMixTitle => 'Gi miksen nytt navn';

  @override
  String get soundscapeRenameMixMessage => 'Gi denne miksen et nytt navn.';

  @override
  String get soundscapeMixNameLabel => 'Navn';

  @override
  String get soundscapeMixNameSave => 'Lagre';

  @override
  String get soundscapeMixRename => 'Gi nytt navn';

  @override
  String get soundscapeMixDelete => 'Slett';

  @override
  String get soundscapeMixDeleted => 'Miksen er slettet.';

  @override
  String get soundscapeUndo => 'Angre';

  @override
  String get soundscapeMixNotDeleted => 'Kunne ikke slette miksen.';

  @override
  String soundscapeMixesFull(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Du har $count lagrede mikser. Slett én for å lagre en ny.',
      one: 'Du har $count lagret miks. Slett den for å lagre en ny.',
    );
    return '$_temp0';
  }

  @override
  String get soundscapeMixOptionsHint => 'Gi nytt navn eller slett';

  @override
  String get subscriptionPlanMonthly => 'Månedlig';

  @override
  String get subscriptionPlanYearly => 'Årlig';

  @override
  String get subscriptionPlanLifetime => 'Livstid';

  @override
  String subscriptionPerMonth(String price) {
    return '$price/måned';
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
    return '$price. Fornyes hver måned til du sier det opp.';
  }

  @override
  String subscriptionTermsYearly(String price) {
    return '$price. Fornyes hvert år til du sier det opp.';
  }

  @override
  String subscriptionTermsTrialMonthly(String trial, String price) {
    return '$trial gratis, deretter $price. Fornyes hver måned til du sier det opp.';
  }

  @override
  String subscriptionTermsTrialYearly(String trial, String price) {
    return '$trial gratis, deretter $price. Fornyes hvert år til du sier det opp.';
  }

  @override
  String subscriptionDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dager',
      one: '1 dag',
    );
    return '$_temp0';
  }

  @override
  String subscriptionWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uker',
      one: '1 uke',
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
  String get subscriptionTodayFree => 'Full tilgang, gratis';

  @override
  String subscriptionDay(int day) {
    return 'Dag $day';
  }

  @override
  String get subscriptionReminderLine =>
      'Vi minner deg på det to dager før den slutter';

  @override
  String get subscriptionCheckDate => 'Sjekk datoen i Innstillinger';

  @override
  String subscriptionChargeLine(String price) {
    return '$price starter, med mindre du sier opp';
  }

  @override
  String subscriptionTodayPaid(String price) {
    return '$price, full tilgang';
  }

  @override
  String get subscriptionEveryMonth => 'Hver måned';

  @override
  String get subscriptionEveryYear => 'Hvert år';

  @override
  String subscriptionRenewsLine(String price) {
    return '$price fornyes, til du sier opp';
  }

  @override
  String subscriptionNothingBefore(int day) {
    return 'Si opp når du vil. Ingenting trekkes før dag $day.';
  }

  @override
  String get subscriptionCancelInSettings =>
      'Si opp når du vil i Innstillinger.';

  @override
  String subscriptionFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dagers gratis prøveperiode',
      one: 'en gratisdag',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ukers gratis prøveperiode',
      one: 'en gratisuke',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count måneders gratis prøveperiode',
      one: 'en gratismåned',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count års gratis prøveperiode',
      one: 'et gratisår',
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
    return '$trialPlan har $trial. $plan starter i dag for $price.';
  }

  @override
  String subscriptionWinBackElsewhere(
    String trialPlan,
    String length,
    String plan,
    String price,
  ) {
    return '$trialPlan gir $length gratis. $plan starter i dag for $price.';
  }

  @override
  String get subscriptionShieldTitle => 'Ingenting trekkes';

  @override
  String subscriptionShieldLine(int day) {
    return 'før dag $day';
  }

  @override
  String get subscriptionShieldCancelTitle => 'Si opp';

  @override
  String get subscriptionShieldCancelLine => 'når du vil';

  @override
  String subscriptionShieldRemind(int day, String price, int reminder) {
    return 'Gratis til dag $day, deretter $price med mindre du sier opp. Vi minner deg på det dag $reminder.';
  }

  @override
  String subscriptionShieldCheckDate(int day, String price) {
    return 'Gratis til dag $day, deretter $price med mindre du sier opp. Sjekk datoen i Innstillinger.';
  }

  @override
  String subscriptionShieldFree(int day, String price) {
    return 'Gratis til dag $day, deretter $price med mindre du sier opp.';
  }

  @override
  String subscriptionShieldMonthly(String price) {
    return '$price i dag, deretter hver måned til du sier opp.';
  }

  @override
  String subscriptionShieldYearly(String price) {
    return '$price i dag, deretter hvert år til du sier opp.';
  }

  @override
  String get subscriptionNothingToRestore =>
      'Fant ikke noe abonnement å gjenopprette.';

  @override
  String get subscriptionNotEntitled =>
      'Kjøpet ditt gikk gjennom, men er ikke aktivt ennå. Prøv Gjenopprett.';

  @override
  String get subscriptionPending =>
      'Venter på godkjenning. GoodNight åpnes når det er godkjent.';

  @override
  String get subscriptionOffline => 'Du er frakoblet. Koble til og prøv igjen.';

  @override
  String get subscriptionStoreUnavailable =>
      'Kjøp er ikke tilgjengelig på denne enheten.';

  @override
  String get subscriptionPlanUnavailable =>
      'Denne planen er ikke tilgjengelig akkurat nå.';

  @override
  String get subscriptionAlreadyOwned =>
      'Du har allerede denne planen. Prøv Gjenopprett.';

  @override
  String get subscriptionFailed => 'Noe gikk galt. Prøv igjen.';

  @override
  String get subscriptionFinishFailed => 'Kunne ikke fullføre. Prøv igjen.';

  @override
  String get subscriptionTryAgain => 'Prøv igjen';

  @override
  String get subscriptionLastStep => 'Siste steg';

  @override
  String get subscriptionLoadFailedTitle => 'Kunne ikke laste inn planene';

  @override
  String get subscriptionLoadFailedMessage =>
      'Sjekk tilkoblingen din og prøv igjen.';

  @override
  String get subscriptionRestore => 'Gjenopprett';

  @override
  String get subscriptionRestoring => 'Gjenoppretter…';

  @override
  String get subscriptionTerms => 'Vilkår';

  @override
  String get subscriptionPrivacy => 'Personvern';

  @override
  String get subscriptionReminderChannel => 'Påminnelse om gratisperiode';

  @override
  String get subscriptionReminderChannelInfo =>
      'En påminnelse to dager før gratisperioden din slutter.';

  @override
  String get subscriptionReminderTitle =>
      'Gratisperioden din slutter om to dager';

  @override
  String get subscriptionReminderBody =>
      'Ingenting trekkes hvis du sier opp i dag.';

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
    return 'Gratis til $date, deretter $price';
  }

  @override
  String subscriptionRenews(String date) {
    return 'Fornyes $date';
  }

  @override
  String subscriptionRenewsAt(String date, String price) {
    return 'Fornyes $date for $price';
  }

  @override
  String get subscriptionBillingIssue =>
      'Butikken din fikk ikke trukket den siste betalingen. Oppdater den under Administrer abonnement.';

  @override
  String get subscriptionManageFailed =>
      'Kunne ikke åpne abonnementene i butikken din.';

  @override
  String get subscriptionSection => 'Abonnement';

  @override
  String get subscriptionManage => 'Administrer abonnement';

  @override
  String get subscriptionDeleteTitle => 'Du har et aktivt abonnement';

  @override
  String get subscriptionDeleteMessage =>
      'Å slette kontoen din sier det ikke opp. Butikken din fortsetter å fakturere til du sier det opp der.';

  @override
  String get subscriptionDeleteContinue => 'Fortsett til sletting';

  @override
  String subscriptionStartFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Start $count gratisdager',
      one: 'Start gratisdag',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Start $count gratisuker',
      one: 'Start gratisuke',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Start $count gratismåneder',
      one: 'Start gratismåned',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Start $count gratisår',
      one: 'Start gratisår',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Full tilgang, gratis i $count dager',
      one: 'Full tilgang, gratis i én dag',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Full tilgang, gratis i $count uker',
      one: 'Full tilgang, gratis i én uke',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Full tilgang, gratis i $count måneder',
      one: 'Full tilgang, gratis i én måned',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Full tilgang, gratis i $count år',
      one: 'Full tilgang, gratis i ett år',
    );
    return '$_temp0';
  }

  @override
  String subscriptionWinBackChip(String length) {
    return 'Velkommen tilbake · $length gratis';
  }

  @override
  String subscriptionNothingBeforeDate(String date) {
    return 'Si opp når du vil. Før $date trekkes ingenting.';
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
    return 'Gratis til $date, deretter $price med mindre du sier opp. Den $reminder minner vi deg på det.';
  }

  @override
  String subscriptionShieldCheckSettingsDate(String date, String price) {
    return 'Gratis til $date, deretter $price med mindre du sier opp. Sjekk datoen i Innstillinger.';
  }

  @override
  String subscriptionShieldFreeDate(String date, String price) {
    return 'Gratis til $date, deretter $price med mindre du sier opp.';
  }

  @override
  String sunUpSince(String time) {
    return 'Solen har vært oppe siden $time.';
  }

  @override
  String sunUpSinceAbout(String time) {
    return 'Solen har vært oppe siden omtrent $time.';
  }

  @override
  String sunSunriseAt(String time) {
    return 'Soloppgang kl. $time.';
  }

  @override
  String sunSunriseAtAbout(String time) {
    return 'Soloppgang omtrent kl. $time.';
  }

  @override
  String get sunDaylightNow =>
      'Ti minutter dagslys nå hjelper deg å sove i natt.';

  @override
  String get sunDaylightSoon =>
      'Ti minutter dagslys like etter hjelper deg å sove i natt.';

  @override
  String get sunSection => 'Sol og himmel';

  @override
  String get sunEstimated => 'Soltidene er anslått.';

  @override
  String get sunAllowLocationMessage =>
      'Tillat posisjon for din egen soloppgang og solnedgang.';

  @override
  String get sunAllowLocation => 'Tillat posisjon';

  @override
  String get sunTimes => 'Soltider';

  @override
  String get sunNotKnownYet => 'Ikke kjent ennå';

  @override
  String get sunUpAllDay => 'Solen oppe hele dagen';

  @override
  String get sunDownAllDay => 'Solen nede hele dagen';

  @override
  String sunAllDayFromTimeZone(String times) {
    return '$times, fra tidssonen din';
  }

  @override
  String sunTimesFromTimeZone(String sunrise, String sunset) {
    return 'Omtrent $sunrise og $sunset, fra tidssonen din';
  }

  @override
  String get sunFromLocation => 'Fra posisjonen din';

  @override
  String sunTimesValue(String sunrise, String sunset) {
    return '$sunrise · $sunset';
  }

  @override
  String get tonightGoodMorning => 'God morgen';

  @override
  String get tonightGoodAfternoon => 'God ettermiddag';

  @override
  String get tonightGoodEvening => 'God kveld';

  @override
  String get tonightCheckIn => 'Sjekk inn';

  @override
  String get tonightSeeNight => 'Se natten min';

  @override
  String get tonightStartSleep => 'Start søvn';

  @override
  String tonightSourceAppleWatch(String source) {
    return 'Apple Watch · via $source';
  }

  @override
  String tonightSourceWatch(String source) {
    return 'Klokken din · via $source';
  }

  @override
  String get tonightTitle => 'I natt';

  @override
  String tonightLastNightScore(int score) {
    return 'Siste natt $score';
  }

  @override
  String get tonightAllowMicrophone => 'Tillat mikrofonen';

  @override
  String tonightNoPhoneWatch(String link) {
    return 'Nettene dine kommer fra klokken din. $link for å måle med telefonen også.';
  }

  @override
  String tonightNoPhoneJournal(String link) {
    return 'Nettene dine kommer fra dagboken. $link for å måle med telefonen.';
  }

  @override
  String get tonightLastNight => 'Siste natt';

  @override
  String tonightTimeRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get tonightAsleep => 'søvn';

  @override
  String get tonightInBed => 'i sengen';

  @override
  String get tonightToFallAsleep => 'å sovne';

  @override
  String get tonightEstimated => 'Anslått av telefonen';

  @override
  String get tonightTargetsSaveFailed => 'Kunne ikke lagre søvnmålene dine.';

  @override
  String get tonightBedSheetTitle => 'Leggetid';

  @override
  String tonightBedOutOfRange(String earliest, String latest) {
    return 'Leggetiden må være mellom $earliest og $latest.';
  }

  @override
  String get tonightSave => 'Lagre';

  @override
  String get trackedNightWakeUpBy => 'Våkne innen';

  @override
  String trackedNightWakeUpByTime(String time) {
    return 'Våkne innen $time';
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
      other: 'Kan ringe maks $hours timer etter at du starter.',
      one: 'Kan ringe maks 1 time etter at du starter.',
    );
    return '$_temp0';
  }

  @override
  String trackedNightSmartWindow(String from, String wake) {
    return 'Mellom $from og $wake, i ditt letteste øyeblikk.';
  }

  @override
  String get trackedNightAlarmNotificationsOff =>
      'Varsler er av: Slumre og Stopp bare i appen.';

  @override
  String get trackedNightNoAlarmTonight =>
      'Ingen alarm i natt. Avslutt natten selv om morgenen.';

  @override
  String get trackedNightWakeSheetMessage =>
      'Smart vekking kan ringe tidligere, aldri senere.';

  @override
  String trackedNightWakeTooLate(int hours, String latest) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other:
          'Kan ringe maks $hours timer etter at du starter. Akkurat nå senest $latest.',
      one:
          'Kan ringe maks 1 time etter at du starter. Akkurat nå senest $latest.',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightSave => 'Lagre';

  @override
  String get trackedNightCheckInOpenFailedTitle => 'Kunne ikke åpne natten';

  @override
  String get trackedNightCheckInOpenFailedMessage =>
      'Gå tilbake og prøv igjen.';

  @override
  String get trackedNightBack => 'Tilbake';

  @override
  String get trackedNightFinishFailed =>
      'Kunne ikke avslutte natten. Prøv igjen.';

  @override
  String get trackedNightFinishFailedLater =>
      'Kunne ikke avslutte natten. Prøv igjen, eller gå tilbake: den avsluttes neste gang GoodNight åpnes.';

  @override
  String get trackedNightBackToTonight => 'Tilbake til I natt';

  @override
  String get trackedNightGoodMorning => 'God morgen';

  @override
  String get trackedNightHowDoYouFeel => 'Hvordan har du det?';

  @override
  String trackedNightCheckInNight(String night, String start, String end) {
    return '$night · $start – $end';
  }

  @override
  String get trackedNightNoteLabel => 'Notat';

  @override
  String get trackedNightNoteHint => 'Noe om natten? (valgfritt)';

  @override
  String get trackedNightSeeMyNight => 'Se natten min';

  @override
  String get trackedNightTagsTonight => 'I natt';

  @override
  String trackedNightTagsHealthSource(String store) {
    return 'Treningsøkter og skritt kommer fra $store.';
  }

  @override
  String get trackedNightTagsTitle => 'Tagger';

  @override
  String get trackedNightTagsEdit => 'Rediger';

  @override
  String get trackedNightTagsNone => 'Ingen tagger for denne natten.';

  @override
  String trackedNightWorkoutAt(String time) {
    return 'Treningsøkt $time';
  }

  @override
  String trackedNightWorkoutFrom(String time, String store) {
    return 'Treningsøkt $time kom fra $store.';
  }

  @override
  String get trackedNightDone => 'Ferdig';

  @override
  String get trackedNightDeleteFailed =>
      'Kunne ikke slette natten. Prøv igjen.';

  @override
  String get trackedNightAnswerSaveFailed =>
      'Kunne ikke lagre svaret ditt. Prøv igjen.';

  @override
  String get trackedNightTagsSaveFailed =>
      'Kunne ikke lagre taggene. Prøv igjen.';

  @override
  String get trackedNightGoneTitle => 'Denne natten er borte';

  @override
  String get trackedNightGoneMessage => 'Den kan ha blitt slettet.';

  @override
  String trackedNightStoppedPartial(String time) {
    return 'Stoppet kl. $time · delvis natt';
  }

  @override
  String get trackedNightWhy => 'Hvorfor';

  @override
  String get trackedNightSources => 'Kilder';

  @override
  String get trackedNightHowWeMeasure => 'Slik måler vi';

  @override
  String trackedNightInterruptedBanner(String time) {
    return 'GoodNight stoppet kl. $time, så resten av natten ble ikke målt. Dette er det den fanget opp.';
  }

  @override
  String get trackedNightNoMovementTitle => 'Ingen bevegelse kjent';

  @override
  String get trackedNightNoMovementMessage =>
      'I natt: legg telefonen på madrassen ved puten, med skjermen ned.';

  @override
  String get trackedNightStages => 'Stadier';

  @override
  String trackedNightMeasuredSpan(String start, String end) {
    return '$start – $end målt';
  }

  @override
  String trackedNightInBed(String duration) {
    return '$duration i sengen';
  }

  @override
  String get trackedNightFeltAwful => 'Du hadde det elendig';

  @override
  String get trackedNightFeltPoor => 'Du hadde det dårlig';

  @override
  String get trackedNightFeltOkay => 'Du hadde det greit';

  @override
  String get trackedNightFeltGood => 'Du hadde det bra';

  @override
  String get trackedNightFeltGreat => 'Du hadde det supert';

  @override
  String get trackedNightDeleteNight => 'Slett natt';

  @override
  String trackedNightAsleepUntil(String time) {
    return 'Sov til $time';
  }

  @override
  String get trackedNightTimeAsleep => 'Søvntid';

  @override
  String get trackedNightFellAsleepIn => 'Sovnet på';

  @override
  String get trackedNightNotRecorded => 'Ikke registrert';

  @override
  String get trackedNightNeverSettled => 'Fikk aldri ro';

  @override
  String get trackedNightEfficiency => 'Effektivitet';

  @override
  String trackedNightEfficiencyValue(int percent) {
    return '$percent %';
  }

  @override
  String get trackedNightWokeUp => 'Våknet';

  @override
  String trackedNightAwakenings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ganger',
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
  String get trackedNightHeartRateVariability => 'Pulsvariasjon';

  @override
  String trackedNightHrvValue(int milliseconds) {
    return '$milliseconds ms';
  }

  @override
  String get trackedNightHowWeMeasureMessage => 'Telefonens stadier er anslag.';

  @override
  String get trackedNightGotIt => 'Skjønner';

  @override
  String get trackedNightMovementTitle => 'Bevegelse';

  @override
  String get trackedNightMovementBody =>
      'På madrassen kjenner telefonen når du snur deg. Lange rolige perioder teller som lett eller dyp søvn.';

  @override
  String get trackedNightSoundTitle => 'Lyd';

  @override
  String get trackedNightSoundBody =>
      'Mikrofonen hører hvor høyt det er i rommet.';

  @override
  String get trackedNightEstimateTitle => 'Et anslag, ikke en diagnose';

  @override
  String get trackedNightEstimateBody =>
      'En telefon kan ikke se REM-søvn. En klokke med pulssensor måler mer nøyaktig.';

  @override
  String trackedNightSourcesMessage(String watch, String store) {
    return '$watch målte denne natten. GoodNight leste den fra $store.';
  }

  @override
  String trackedNightSourcesStages(String watch) {
    return 'Fra $watch, som måler med pulsen din.';
  }

  @override
  String trackedNightSourcesTimesOnly(String watch) {
    return '$watch ga tidene for søvnen din, ingen stadier.';
  }

  @override
  String get trackedNightSourcesHeartRateTitle => 'Puls';

  @override
  String trackedNightSourcesHeartRate(String watch, String store) {
    return 'Fra $watch, lest fra $store.';
  }

  @override
  String get trackedNightSourcesSoundsTitle => 'Lyder';

  @override
  String get trackedNightSourcesSoundsPhone => 'Fra telefonen i sengen din.';

  @override
  String get trackedNightSourcesSoundsNone =>
      'Start natten under I natt med telefonen i sengen for å høre snorking og prat.';

  @override
  String get trackedNightSourcePhoneLowSignal =>
      'Telefon · bare tider, ingen stadier';

  @override
  String get trackedNightSourcePhoneTimes => 'Telefon · bare tider';

  @override
  String get trackedNightSourcePhoneStages => 'Telefon · stadier anslått';

  @override
  String get trackedNightSourceManual => 'Manuell · bare tider';

  @override
  String trackedNightSourceHealthTimes(String store) {
    return '$store · bare tider';
  }

  @override
  String trackedNightSourceWatch(String watch, String store) {
    return '$watch · via $store';
  }

  @override
  String trackedNightSourceWatchTimes(String watch, String store) {
    return '$watch · via $store · bare tider';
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
  String get trackedNightScorePoor => 'Svak';

  @override
  String get trackedNightScoreFair => 'Grei';

  @override
  String get trackedNightScoreGood => 'Bra';

  @override
  String get trackedNightScoreGreat => 'Supert';

  @override
  String get trackedNightScoreTooShort => 'For kort';

  @override
  String get trackedNightMicrophoneDenied =>
      'Slå på mikrofonen i Innstillinger for å måle natten.';

  @override
  String get trackedNightAlarmUnsupported =>
      'Denne telefonen kan ikke stille alarmen. Slå den av i natt.';

  @override
  String get trackedNightStartFailed => 'Kunne ikke starte natten. Prøv igjen.';

  @override
  String get trackedNightNotificationsOffTitle => 'Varsler er av';

  @override
  String get trackedNightNotificationsOffMessage =>
      'Alarmen ringer likevel, men den låste telefonen viser verken Slumre eller Stopp. Slå dem på for å stoppe den fra låseskjermen.';

  @override
  String get trackedNightTurnOn => 'Slå på';

  @override
  String get trackedNightStartAnyway => 'Start likevel';

  @override
  String get trackedNightSetupTitle => 'Før du sovner';

  @override
  String get trackedNightPlacementTitle => 'Telefonen på madrassen';

  @override
  String get trackedNightPlacementMessage =>
      'Ved puten, med skjermen ned. Den kjenner bevegelsene dine og hører rommet.';

  @override
  String get trackedNightCharging => 'Lader. Du er klar for natten.';

  @override
  String get trackedNightPlugInTitle => 'Koble til laderen';

  @override
  String get trackedNightPlugInMessage =>
      'Å måle hele natten bruker mye batteri.';

  @override
  String get trackedNightStart => 'Start';

  @override
  String get trackedNightShortTitle => 'Det var kort';

  @override
  String trackedNightShortMessage(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutter er for kort til å måle en natt. Forkaste den?',
      one: '1 minutt er for kort til å måle en natt. Forkaste den?',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightDiscard => 'Forkast';

  @override
  String get trackedNightKeepIt => 'Behold den';

  @override
  String get trackedNightDiscardFailed => 'Kunne ikke forkaste natten.';

  @override
  String trackedNightNotKept(String day) {
    return 'Ikke beholdt: du har allerede en natt den $day';
  }

  @override
  String get trackedNightNoAlarm => 'Ingen alarm';

  @override
  String trackedNightSmartFrom(String time) {
    return 'Smart fra $time';
  }

  @override
  String trackedNightRingsAgainAt(String time) {
    return 'Ringer igjen kl. $time';
  }

  @override
  String trackedNightWakeUpByRangAt(String wake, String rang) {
    return 'Våkne innen $wake · ringte kl. $rang';
  }

  @override
  String trackedNightRangAt(String time) {
    return 'ringte kl. $time';
  }

  @override
  String get trackedNightSnoozed => 'Slumrer';

  @override
  String trackedNightSnooze(String duration) {
    return 'Slumre $duration';
  }

  @override
  String get trackedNightNoSnoozesLeft => 'Ingen slumringer igjen';

  @override
  String get trackedNightHoldToStop => 'Hold inne for å stoppe';
}
