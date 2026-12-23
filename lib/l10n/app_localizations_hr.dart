// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Croatian (`hr`).
class AppLocalizationsHr extends AppLocalizations {
  AppLocalizationsHr([String locale = 'hr']) : super(locale);

  @override
  String get accountDeleteRemovesData => 'Tvoji podaci u aplikaciji';

  @override
  String accountDeleteRemovesSignIn(String email) {
    return 'Tvoja prijava ($email)';
  }

  @override
  String get accountDeleteSubscriptionNote =>
      'Ovime se pretplata ne otkazuje: naplata se nastavlja putem trgovine aplikacija dok je tamo ne otkažeš.';

  @override
  String get accountDeleteTitle => 'Izbriši račun';

  @override
  String get accountDeleteGuestTitle => 'Izbriši moje podatke';

  @override
  String get accountDeleteIntro =>
      'Ovime se trajno i odmah briše s naših servera:';

  @override
  String get accountDeleteAfter =>
      'Nakon toga slijedi odjava. Ovo se ne može poništiti.';

  @override
  String get accountDeleteAlmostDone =>
      'Skoro gotovo: podaci su izbrisani, ali prijava još nije. Pokušaj ponovno da dovršiš.';

  @override
  String get accountDeleteFinish => 'Pokušaj ponovno';

  @override
  String get accountDeleteConfirmTitle => 'Izbrisati sve?';

  @override
  String get accountDeleteConfirmBody => 'Tvoji podaci nestat će zauvijek.';

  @override
  String get accountDeleteConfirmAppleBody =>
      'Tvoji podaci nestat će zauvijek. Potvrdi prijavom putem Applea.';

  @override
  String get accountDeleteConfirm => 'Izbriši';

  @override
  String get accountDeleteSignInTitle => 'Potvrdi da si to ti';

  @override
  String get accountDeletePasswordBody => 'Unesi lozinku da izbrišeš račun.';

  @override
  String get accountDeleteSignInBody => 'Ponovno se prijavi da izbrišeš račun.';

  @override
  String get accountDeleteSignInGoogleBody =>
      'Ponovno se prijavi putem Googlea da izbrišeš račun.';

  @override
  String get accountDeleteSignInAppleBody =>
      'Ponovno se prijavi putem Applea da izbrišeš račun.';

  @override
  String get accountDeleteSignInOr => 'ili';

  @override
  String get accountDeleteUnavailable =>
      'Brisanje računa još nije dostupno, pa ništa nije izbrisano.';

  @override
  String get accountDeleteOffline =>
      'Nisi na mreži, pa ništa nije izbrisano. Spoji se na internet i pokušaj ponovno.';

  @override
  String get accountDeletePasswordWrong => 'Lozinka nije točna';

  @override
  String get accountDeleteOtherAccount =>
      'To je drugi račun. Prijavi se onim koji ovdje koristiš.';

  @override
  String get accountDeleteTooManyRequests =>
      'Previše pokušaja. Pokušaj kasnije';

  @override
  String get accountDeleteFailed =>
      'Brisanje podataka nije uspjelo. Pokušaj ponovno';

  @override
  String get accountPrivacyTitle => 'Privatnost';

  @override
  String get accountPrivacyShareUsage => 'Dijeli podatke o korištenju';

  @override
  String get accountPrivacyShareUsageInfo =>
      'Korištenje, izvješća o rušenju i rezultati noći';

  @override
  String get accountPrivacyPolicy => 'Pravila o privatnosti';

  @override
  String get accountPrivacySaveFailed =>
      'Spremanje odabira nije uspjelo. Pokušaj ponovno';

  @override
  String get accountDeleteAlmostDoneTitle => 'Skoro gotovo';

  @override
  String get accountDeleteAlmostDoneBody =>
      'podaci su izbrisani, ali prijava još nije. Pokušaj ponovno da dovršiš.';

  @override
  String get accountKeepNightsTitle => 'Sačuvaj svoje noći';

  @override
  String get accountKeepNightsMessage =>
      'Račun čuva tvoje noći ako promijeniš telefon.';

  @override
  String get accountDeletedTitle => 'Račun je izbrisan';

  @override
  String get accountDeletedMessage =>
      'Tvoje noći su uklonjene s ovog telefona i s našeg servera.';

  @override
  String get accountDeletedStartAgain => 'Počni ispočetka';

  @override
  String get accountSettingsTitle => 'Postavke';

  @override
  String get accountSettingsAccount => 'Račun';

  @override
  String get accountSettingsHelp => 'Pomoć';

  @override
  String get accountSettingsHelpFeedback => 'Pomoć i povratne informacije';

  @override
  String get accountSettingsDataPrivacy => 'Podaci i privatnost';

  @override
  String get accountCreate => 'Izradi račun';

  @override
  String get accountCreateInfo => 'Sačuvaj noći ako promijeniš telefon';

  @override
  String get accountSignIn => 'Prijavi se';

  @override
  String get accountSignedIn => 'Prijavljeno';

  @override
  String get accountSignOut => 'Odjavi se';

  @override
  String get accountMethodEmail => 'E-pošta';

  @override
  String get accountShareAnalytics => 'Dijeli analitiku korištenja';

  @override
  String get accountShareAnalyticsInfoAppleHealth =>
      'Nikad vrijednosti iz aplikacije Zdravlje ni snimke';

  @override
  String get accountShareAnalyticsInfoHealthConnect =>
      'Nikad vrijednosti iz aplikacije Health Connect ni snimke';

  @override
  String get alarmNotificationTitle => 'Dobro jutro';

  @override
  String get alarmNotificationSnooze => 'Odgodi';

  @override
  String get alarmNotificationStop => 'Zaustavi';

  @override
  String get alarmChannel => 'Alarm';

  @override
  String get alarmSettingsUnreadable =>
      'Učitavanje postavki alarma nije uspjelo. Prikazane su zadane.';

  @override
  String get alarmSettingsNotSaved => 'Spremanje postavki alarma nije uspjelo.';

  @override
  String get alarmSection => 'Alarm';

  @override
  String get alarmNotificationsOffLead => 'Obavijesti su isključene:';

  @override
  String get alarmNotificationsOffMessage =>
      'Odgodi i Zaustavi samo u aplikaciji.';

  @override
  String get alarmTurnOn => 'Uključi';

  @override
  String get alarmSmartWindow => 'Pametni prozor';

  @override
  String get alarmSmartWindowOff => 'Zvoni u vrijeme buđenja';

  @override
  String get alarmSmartWindowOn => 'Odavde počinje priprema za noć';

  @override
  String get alarmSmartWindowMessage =>
      'Ovdje svake noći počinje priprema za noć.';

  @override
  String get alarmSnooze => 'Odgoda';

  @override
  String get alarmSnoozeMessage => 'Za koliko će ponovno zazvoniti.';

  @override
  String get alarmSnoozeLimit => 'Ograničenje odgode';

  @override
  String get alarmSnoozeLimitMessage =>
      'Nakon zadnje odgode alarm nudi samo Zaustavi.';

  @override
  String get alarmOff => 'Isklj.';

  @override
  String get alarmNoLimit => 'Bez ograničenja';

  @override
  String alarmSnoozes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count odgoda',
      few: '$count odgode',
      one: '$count odgoda',
    );
    return '$_temp0';
  }

  @override
  String get announcementsChannelName => 'Novosti iz GoodNighta';

  @override
  String get announcementsChannelDescription =>
      'Novi zvukovi, značajke i savjeti.';

  @override
  String get appTitle => 'GoodNight';

  @override
  String get appStartFailedTitle => 'Pokretanje nije uspjelo';

  @override
  String get appStartFailedMessage => 'Provjeri vezu i pokušaj ponovno.';

  @override
  String get appTryAgain => 'Pokušaj ponovno';

  @override
  String get authSignIn => 'Prijavi se';

  @override
  String get authSignUp => 'Izradi račun';

  @override
  String get authSignInWithEmail => 'Prijava e-poštom';

  @override
  String get authEmail => 'E-pošta';

  @override
  String get authPassword => 'Lozinka';

  @override
  String get authForgotPassword => 'Zaboravljena lozinka?';

  @override
  String get authSwitchToSignUp => 'Nemaš račun? Izradi ga';

  @override
  String get authSwitchToSignIn => 'Već imaš račun? Prijavi se';

  @override
  String get authContinueWithGoogle => 'Nastavi s Googleom';

  @override
  String get authContinueWithApple => 'Nastavi s Appleom';

  @override
  String get authUseEmail => 'Koristi e-poštu';

  @override
  String get authOtherOptions => 'Druge mogućnosti';

  @override
  String get authContinueAsGuest => 'Nastavi kao gost';

  @override
  String get authSigningIn => 'Prijava…';

  @override
  String authTerms(String terms, String privacy) {
    return 'Nastavkom prihvaćaš $terms i $privacy.';
  }

  @override
  String get authTermsLink => 'Uvjete';

  @override
  String get authPrivacyLink => 'Pravila o privatnosti';

  @override
  String get authInvalidEmail => 'Unesi valjanu e-poštu';

  @override
  String get authShortPassword => 'Koristi najmanje 6 znakova';

  @override
  String get authResetSent => 'Poslana je e-pošta za novu lozinku';

  @override
  String get authSignInFailed => 'Prijava nije dovršena. Pokušaj ponovno.';

  @override
  String get authLinkFailed => 'Prijava nije uspjela. Pokušaj ponovno.';

  @override
  String get authNotNow => 'Ne sada';

  @override
  String get authReplaceGuestTitle => 'Koristiti postojeći račun?';

  @override
  String get authReplaceGuestBody =>
      'Tvoje noći na ovom telefonu ostaju. Od sada vrijede postavke tog računa.';

  @override
  String get authReplaceGuestConfirm => 'Koristi postojeći račun';

  @override
  String get authVerifyEmailTitle => 'Provjeri e-poštu';

  @override
  String get authVerifyEmailBody =>
      'Dodirni poveznicu koju smo ti poslali da dovršiš izradu računa. Nastavljamo čim bude potvrđeno.';

  @override
  String get authSentTo => 'Poslano na';

  @override
  String get authWaitingForVerification => 'Čekamo potvrdu…';

  @override
  String get authResendEmail => 'Pošalji ponovno';

  @override
  String authResendIn(String seconds) {
    return 'Ponovno za $seconds s';
  }

  @override
  String get authEmailSent => 'E-pošta je poslana';

  @override
  String get authUseAnotherAccount => 'Koristi drugu e-poštu';

  @override
  String get authChangeEmailTitle => 'Promijeni e-poštu';

  @override
  String get authChangeEmailBody =>
      'Poslat ćemo novu poveznicu. Tvoji podaci ostaju na ovom računu.';

  @override
  String get authNewEmail => 'Nova e-pošta';

  @override
  String get authSendLink => 'Pošalji poveznicu';

  @override
  String get authSignOutInstead => 'Radije se odjavi';

  @override
  String get authVerificationFailed =>
      'Nešto je pošlo po zlu. Pokušaj ponovno.';

  @override
  String get authTooManyEmails => 'Pričekaj minutu prije slanja nove e-pošte.';

  @override
  String get authErrorWrongCredentials => 'E-pošta ili lozinka nije točna';

  @override
  String get authErrorEmailInUse => 'Ova e-pošta je već registrirana';

  @override
  String get authErrorWeakPassword => 'Lozinka je preslaba';

  @override
  String get authErrorInvalidEmail => 'Adresa e-pošte nije valjana';

  @override
  String get authErrorRecentLogin => 'Ponovno se prijavi za nastavak';

  @override
  String get authErrorSignIn => 'Prijava nije uspjela. Pokušaj ponovno';

  @override
  String get authErrorGeneric => 'Nešto je pošlo po zlu. Pokušaj ponovno';

  @override
  String get authSignInWithApple => 'Prijava putem Applea';

  @override
  String get authEmailHint => 'ti@primjer.com';

  @override
  String get authPasswordHint => 'Najmanje 6 znakova';

  @override
  String get authOrWithEmail => 'ili e-poštom';

  @override
  String get backupNotYet => 'Još nema sigurnosne kopije';

  @override
  String get backupJustNow => 'Spremljeno · upravo sada';

  @override
  String backupMinutesAgo(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Spremljeno · prije $minutes min',
      few: 'Spremljeno · prije $minutes min',
      one: 'Spremljeno · prije $minutes min',
    );
    return '$_temp0';
  }

  @override
  String backupHoursAgo(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Spremljeno · prije $hours h',
      few: 'Spremljeno · prije $hours h',
      one: 'Spremljeno · prije $hours h',
    );
    return '$_temp0';
  }

  @override
  String get backupYesterday => 'Spremljeno · jučer';

  @override
  String backupDaysAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Spremljeno · prije $days dana',
      few: 'Spremljeno · prije $days dana',
      one: 'Spremljeno · prije $days dan',
    );
    return '$_temp0';
  }

  @override
  String get backupExport => 'Izvezi moje noći';

  @override
  String get backupExportInfo => 'Sažetak svake noći, kao CSV i JSON';

  @override
  String get backupDeleteAll => 'Izbriši sve noći';

  @override
  String get backupDeleteAllTitle => 'Izbrisati sve noći?';

  @override
  String get backupDeleteAllMessage =>
      'Nestaje svaka noć, snimka i zapis, na ovom telefonu i na našem serveru. Tvoj račun i postavke ostaju.';

  @override
  String get backupDeleteAllFailed =>
      'Brisanje svih noći nije uspjelo. Pokušaj ponovno.';

  @override
  String get backupExportFailed => 'Izvoz noći nije uspio. Pokušaj ponovno.';

  @override
  String get backupDeletedAll => 'Sve noći su izbrisane';

  @override
  String get captureNotificationChannel => 'Noć';

  @override
  String get captureNotificationTitle => 'Pratimo tvoju noć';

  @override
  String get captureMicrophoneOff => 'Mikrofon je isključen.';

  @override
  String get captureMicrophoneOffMessage =>
      'Bez njega se noć ne može izmjeriti.';

  @override
  String get captureAllowMicrophone => 'Dopusti mikrofon';

  @override
  String get commonCancel => 'Odustani';

  @override
  String get commonRetry => 'Pokušaj ponovno';

  @override
  String get coreStageAwake => 'Budnost';

  @override
  String get coreStageRem => 'REM';

  @override
  String get coreStageLight => 'Lagani';

  @override
  String get coreStageDeep => 'Duboki';

  @override
  String coreStageDuration(String stage, String duration) {
    return '$stage $duration';
  }

  @override
  String coreStagesLabel(String summary) {
    return 'Faze spavanja: $summary';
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
  String get coreSoundSnoring => 'Hrkanje';

  @override
  String get coreSoundCough => 'Kašalj';

  @override
  String get coreSoundTalking => 'Govor';

  @override
  String get coreSoundNoise => 'Buka';

  @override
  String coreSoundHeard(String sound) {
    return '$sound, zabilježeno';
  }

  @override
  String get coreBed => 'Lijeganje';

  @override
  String get coreWake => 'Buđenje';

  @override
  String coreNightTime(String name, String time) {
    return '$name $time';
  }

  @override
  String coreNightTimeNote(String name, String time, String note) {
    return '$name $time, $note';
  }

  @override
  String get coreHoldLabel => 'Drži za kraj noći';

  @override
  String get coreHoldHint => 'Drži za kraj';

  @override
  String get coreHoldDone => 'Dobro jutro';

  @override
  String get coreHoldKeep => 'Nastavi držati…';

  @override
  String get coreClipDelete => 'Izbriši';

  @override
  String coreClipPlayed(String position, String length) {
    return 'Reproducirano $position od $length';
  }

  @override
  String get coreClipPrevious => 'Prethodna snimka';

  @override
  String get coreClipNext => 'Sljedeća snimka';

  @override
  String get corePause => 'Pauza';

  @override
  String get corePlay => 'Reproduciraj';

  @override
  String get coreClose => 'Zatvori';

  @override
  String get coreBack => 'Natrag';

  @override
  String get coreSettings => 'Postavke';

  @override
  String get coreTurnOn => 'Uključi';

  @override
  String get corePlacementLabel =>
      'Telefon na madracu kraj jastuka, zaslonom prema dolje';

  @override
  String get coreTabTonight => 'Večeras';

  @override
  String get coreTabJournal => 'Dnevnik';

  @override
  String get coreTabInsights => 'Uvidi';

  @override
  String get coreTabSounds => 'Zvukovi';

  @override
  String get coreScoreNone => 'Nema ocjene.';

  @override
  String coreScoreNoneReason(String reason) {
    return 'Nema ocjene. $reason';
  }

  @override
  String coreScore(int score) {
    return 'Ocjena $score';
  }

  @override
  String coreScoreWord(int score, String word) {
    return 'Ocjena $score, $word';
  }

  @override
  String get coreSounds => 'Zvukovi';

  @override
  String get coreSoundsNone => 'Zvukovi: nema';

  @override
  String coreSoundsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zvukovi: $count tijekom noći',
      few: 'Zvukovi: $count tijekom noći',
      one: 'Zvukovi: $count tijekom noći',
    );
    return '$_temp0';
  }

  @override
  String get corePlayMusic => 'Pusti glazbu';

  @override
  String get coreMuteMusic => 'Utišaj glazbu';

  @override
  String coreProgressSteps(int done, int steps) {
    return '$done od $steps';
  }

  @override
  String get coreMetricNoValue => 'nema vrijednosti';

  @override
  String get coreMetricBetter => 'bolje';

  @override
  String get coreMetricWorse => 'lošije';

  @override
  String get coreHours => 'Sati';

  @override
  String get coreMinutes => 'Minute';

  @override
  String get coreHoursUnit => 'h';

  @override
  String get coreMinutesUnit => 'min';

  @override
  String get coreAmPm => 'AM ili PM';

  @override
  String get coreMoodAwful => 'Užasno';

  @override
  String get coreMoodPoor => 'Loše';

  @override
  String get coreMoodOkay => 'U redu';

  @override
  String get coreMoodGood => 'Dobro';

  @override
  String get coreMoodGreat => 'Odlično';

  @override
  String get coreMoodLabel => 'Kako se osjećaš';

  @override
  String coreTimeRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get coreDeleteNightTitle => 'Izbrisati ovu noć?';

  @override
  String coreDeleteNightMessage(String day, String times) {
    return '$day, $times. Ne može se vratiti.';
  }

  @override
  String get coreDeleteNight => 'Izbriši noć';

  @override
  String get coreKeepIt => 'Zadrži';

  @override
  String coreSunsetAt(String time) {
    return 'zalazak $time';
  }

  @override
  String coreSunriseAt(String time) {
    return 'izlazak $time';
  }

  @override
  String coreBpm(int bpm) {
    return '$bpm otk./min';
  }

  @override
  String get coreSunset => 'Zalazak sunca';

  @override
  String get coreSunrise => 'Izlazak sunca';

  @override
  String coreSunsetTime(String time) {
    return 'Zalazak $time';
  }

  @override
  String coreSunriseTime(String time) {
    return 'Izlazak $time';
  }

  @override
  String get corePuffIdle => 'Puff, miruje';

  @override
  String get corePuffSleepy => 'Puff, pospan';

  @override
  String get corePuffAsleep => 'Puff, spava';

  @override
  String get corePuffWaking => 'Puff, budi se';

  @override
  String get corePuffHappy => 'Puff, sretan';

  @override
  String get corePuffConcerned => 'Puff, zabrinut';

  @override
  String get corePuffCelebrating => 'Puff, slavi';

  @override
  String get coreSleepWaveWaves =>
      'San dolazi u valovima, otprilike svakih 90 minuta.';

  @override
  String get coreSleepWaveLightDeep => 'Lagan, zatim dubok, pa opet lagan.';

  @override
  String get coreSleepWaveHeavy => 'Teško je upravo buđenje iz dubokog sna.';

  @override
  String coreSleepWaveWakeUpBy(String time) {
    return 'Budiš se do $time. Noć teče dalje.';
  }

  @override
  String coreSleepWaveValley(String time) {
    return 'Običan alarm u $time pao bi u duboku dolinu.';
  }

  @override
  String coreSleepWaveWaits(String time) {
    return 'Od $time čeka tvoj najlakši trenutak.';
  }

  @override
  String get coreSleepWaveEarly =>
      'Malo ranije, u laganom snu: bolje jutro, a ne izgubljen san.';

  @override
  String get coreSleepWaveWhatIf => 'ŠTO AKO';

  @override
  String coreSleepWavePlain(String time) {
    return 'Običan alarm u $time: bunovno';
  }

  @override
  String get coreSleepWavePlainAlarm => 'običan alarm';

  @override
  String coreSleepWaveWakeBy(String time) {
    return 'Buđenje do $time';
  }

  @override
  String get coreSleepWaveLight => 'lagani';

  @override
  String get coreSleepWaveDeep => 'duboki';

  @override
  String get coreSleepWaveCycle => 'oko 90 min';

  @override
  String get coreTourPhoneRests =>
      'Tvoj telefon leži na madracu, kraj jastuka.';

  @override
  String get coreTourFeelsBreathing =>
      'Osjeća tvoje mirno disanje i sitne pokrete.';

  @override
  String get coreTourBecomeStages =>
      'Iz njih nastaju tvoje faze spavanja: lagani, duboki, budnost.';

  @override
  String get coreTourMicrophone => 'Mikrofon također čuje noć.';

  @override
  String get coreTourSoundsKinds => 'Hrkanje, kašalj, pokoja riječ u snu.';

  @override
  String get coreTourEachLands =>
      'Svaki zvuk sjedne u tvoju noć, u svoje vrijeme.';

  @override
  String get coreTourBreathing => 'Disanje, pokreti';

  @override
  String get coreTourStages => 'Faze';

  @override
  String get coreTapToSkip => 'Dodirni za preskakanje';

  @override
  String get coreTourNightTitle => 'Noć, petak';

  @override
  String get coreTourScoreWord => 'Dobro';

  @override
  String get coreTourSource => 'Telefon · procijenjene faze';

  @override
  String get coreTourHowWeMeasure => 'Kako mjerimo';

  @override
  String coreTourInBed(String duration) {
    return '$duration u krevetu';
  }

  @override
  String coreClips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count snimaka',
      few: '$count snimke',
      one: '$count snimka',
    );
    return '$_temp0';
  }

  @override
  String get coreTourTimeAsleep => 'Vrijeme sna';

  @override
  String get coreTourFellAsleepIn => 'Usnivanje';

  @override
  String get coreTourEfficiency => 'Učinkovitost';

  @override
  String get coreTourWokeUp => 'Buđenja';

  @override
  String coreTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count puta',
      few: '$count puta',
      one: '$count put',
    );
    return '$_temp0';
  }

  @override
  String get coreSkip => 'Preskoči';

  @override
  String get coreAllSounds => 'Svi zvukovi';

  @override
  String get coreOrbCloseLevel => 'Zatvori glasnoću';

  @override
  String get coreOrbSetLevel => 'Podesi glasnoću';

  @override
  String coreOrbDownloading(String name) {
    return '$name, preuzima se';
  }

  @override
  String coreOrbInMix(String name) {
    return '$name, u tvom miksu';
  }

  @override
  String coreOrbNotInMix(String name) {
    return '$name, nije u tvom miksu';
  }

  @override
  String coreOrbVolume(String name) {
    return 'Glasnoća: $name';
  }

  @override
  String get coreHowOften => 'Koliko često';

  @override
  String coreHowOftenOf(int n, int count) {
    return 'Koliko često, $n od $count';
  }

  @override
  String get feedbackTitle => 'Pomoć i povratne informacije';

  @override
  String get feedbackMessage => 'Poruka';

  @override
  String get feedbackMessageHint =>
      'Napiši nam što se dogodilo ili što ti nedostaje…';

  @override
  String get feedbackEmail => 'E-pošta za naš odgovor';

  @override
  String get feedbackNote =>
      'Dodajemo verziju aplikacije, uređaj i ID računa kako bismo ti brže pomogli.';

  @override
  String get feedbackSend => 'Pošalji';

  @override
  String get feedbackSent => 'Hvala! Tvoja poruka je poslana.';

  @override
  String get feedbackFailed => 'Slanje poruke nije uspjelo. Pokušaj ponovno.';

  @override
  String get feedbackOffline => 'Nema internetske veze';

  @override
  String get feedbackEmptyMessage => 'Najprije napiši poruku';

  @override
  String get feedbackBadEmail =>
      'Unesi valjanu e-poštu ili ostavi polje prazno';

  @override
  String get feedbackEmailHint => 'ti@primjer.com';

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
  String get gateUpdateRequiredTitle => 'Vrijeme je za ažuriranje';

  @override
  String get gateUpdateRequiredMessage =>
      'Ova verzija GoodNighta više nije podržana. Ažuriraj aplikaciju i nastavi pratiti svoje noći.';

  @override
  String get gateUpdate => 'Ažuriraj';

  @override
  String get gateMaintenanceTitle => 'Održavanje u tijeku';

  @override
  String get gateMaintenanceMessage =>
      'Radimo na poboljšanjima. Pokušaj ponovno malo kasnije.';

  @override
  String get gateTryAgain => 'Pokušaj ponovno';

  @override
  String get gateChecking => 'Provjera';

  @override
  String get gateUpdateAvailableTitle => 'Nova verzija je spremna';

  @override
  String get gateUpdateAvailableMessage =>
      'Ažuriraj GoodNight za najnovije ispravke i poboljšanja.';

  @override
  String get gateLater => 'Kasnije';

  @override
  String get hapticsNotSaved => 'Spremanje haptike nije uspjelo.';

  @override
  String get hapticsTitle => 'Haptika';

  @override
  String get hapticsSubtitle => 'Lagane vibracije u ključnim trenucima';

  @override
  String healthNotReached(String source) {
    return 'Aplikacija $source nije dostupna.';
  }

  @override
  String get healthRowSubtitle => 'Noći s tvog sata';

  @override
  String get healthNotInstalled => 'Nije instalirano';

  @override
  String get healthOff => 'Isključeno';

  @override
  String get healthNoData => 'Još nema podataka';

  @override
  String get healthReading => 'Učitavanje';

  @override
  String get healthOpenHealthApp => 'Otvori aplikaciju Zdravlje';

  @override
  String get healthOpenHealthConnect => 'Otvori Health Connect';

  @override
  String get healthReadsSleep => 'Spavanje i njegove faze';

  @override
  String get healthReadsHeart => 'Puls i HRV';

  @override
  String get healthReadsBreathing => 'Brzina disanja i kisik u krvi';

  @override
  String get healthReadsTemperature => 'Temperatura zapešća';

  @override
  String get healthReadsActivity => 'Koraci i treninzi';

  @override
  String get healthOnlyReadsHealth =>
      'GoodNight samo čita. Nikad ne zapisuje u Zdravlje.';

  @override
  String get healthOnlyReadsHealthConnect =>
      'GoodNight samo čita. Nikad ne zapisuje u Health Connect.';

  @override
  String get healthConnectNotInstalled =>
      'Health Connect još nije na ovom telefonu.';

  @override
  String get healthGetHealthConnect => 'Preuzmi Health Connect';

  @override
  String get healthNothingFromHealth =>
      'Iz aplikacije Zdravlje još ništa nije stiglo.';

  @override
  String get healthNothingFromHealthConnect =>
      'Iz aplikacije Health Connect još ništa nije stiglo.';

  @override
  String get healthNoDataIos =>
      'iOS aplikacijama ne otkriva tvoja dopuštenja. Ako je spavanje dopušteno, sljedeća noć s tvog sata pojavit će se ovdje ujutro. Ako ništa ne stigne, uključi GoodNight u aplikaciji Zdravlje.';

  @override
  String get healthNoDataAndroid =>
      'Ako aplikacija tvog sata zapisuje spavanje u Health Connect, sljedeća noć pojavit će se ovdje ujutro.';

  @override
  String get healthOffMessage =>
      'Noći s tvog sata stižu svakog jutra s fazama, a uz njih:';

  @override
  String healthConnect(String source) {
    return 'Poveži $source';
  }

  @override
  String get healthIosAsksNext => 'Zatim te pita iOS.';

  @override
  String get healthHealthConnectAsksNext => 'Zatim te pita Health Connect.';

  @override
  String healthLastNight(String source) {
    return 'Prošla noć, izvor: $source.';
  }

  @override
  String healthLastNightReadAt(String source, String time) {
    return 'Prošla noć, izvor: $source, učitano u $time.';
  }

  @override
  String get insightsTitle => 'Uvidi';

  @override
  String get insightsFailedTitle => 'Otvaranje noći nije uspjelo';

  @override
  String get insightsFailedMessage => 'Nešto je pošlo po zlu na ovom telefonu.';

  @override
  String get insightsTryAgain => 'Pokušaj ponovno';

  @override
  String get insightsWeek => 'Tjedan';

  @override
  String get insightsMonth => 'Mjesec';

  @override
  String get insightsPreviousWeek => 'Prethodni tjedan';

  @override
  String get insightsPreviousMonth => 'Prethodni mjesec';

  @override
  String get insightsNextWeek => 'Sljedeći tjedan';

  @override
  String get insightsNextMonth => 'Sljedeći mjesec';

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
    return '$first $firstYear. – $last $lastYear.';
  }

  @override
  String insightsNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count noći',
      few: '$count noći',
      one: '$count noć',
    );
    return '$_temp0';
  }

  @override
  String insightsPeriodNightsAgainst(int count, String period) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count noći',
      few: '$count noći',
      one: '$count noć',
    );
    return '$_temp0 · usporedba: $period';
  }

  @override
  String insightsNightsToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Još $count noći',
      few: 'Još $count noći',
      one: 'Još $count noć',
    );
    return '$_temp0';
  }

  @override
  String insightsFewNightsWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ovaj tjedan samo $count noći',
      few: 'Ovaj tjedan samo $count noći',
      one: 'Ovaj tjedan samo $count noć',
      zero: 'Ovaj tjedan nema noći',
    );
    return '$_temp0';
  }

  @override
  String insightsFewNightsMonth(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ovaj mjesec samo $count noći',
      few: 'Ovaj mjesec samo $count noći',
      one: 'Ovaj mjesec samo $count noć',
      zero: 'Ovaj mjesec nema noći',
    );
    return '$_temp0';
  }

  @override
  String get insightsFirstWeekMessage =>
      'Tvoj prvi tjedan prikazat će se ovdje nakon tri noći.';

  @override
  String get insightsFirstMonthMessage =>
      'Tvoj prvi mjesec prikazat će se ovdje nakon tri noći.';

  @override
  String get insightsWeekNeedsNights =>
      'Za prikaz tjedna potrebne su tri noći.';

  @override
  String get insightsMonthNeedsNights =>
      'Za prikaz mjeseca potrebne su tri noći.';

  @override
  String get insightsScore => 'Ocjena';

  @override
  String get insightsAverage => 'prosjek';

  @override
  String get insightsTimeAsleep => 'Vrijeme sna';

  @override
  String get insightsScoreSemantic => 'Ocjena po noći';

  @override
  String insightsScoreSemanticAverage(int average) {
    return 'Ocjena po noći, prosjek $average';
  }

  @override
  String get insightsTimeAsleepSemantic =>
      'Vrijeme sna po noći u odnosu na tvoj cilj';

  @override
  String get insightsScoreSameWeek => 'Isto kao prošli tjedan';

  @override
  String get insightsScoreSameMonth => 'Isto kao prošli mjesec';

  @override
  String insightsScoreChangeWeek(String change) {
    return '$change u odnosu na prošli tjedan';
  }

  @override
  String insightsScoreChangeMonth(String change) {
    return '$change u odnosu na prošli mjesec';
  }

  @override
  String get insightsGoalExact => 'točno tvoj cilj';

  @override
  String insightsGoalUnder(String distance, String goal) {
    return '$distance ispod cilja od $goal';
  }

  @override
  String insightsGoalOver(String distance, String goal) {
    return '$distance iznad cilja od $goal';
  }

  @override
  String insightsGoalReached(int reached, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count noći',
      few: '$count noći',
      one: '$count noći',
    );
    return 'Cilj je postignut u $reached od $_temp0.';
  }

  @override
  String get insightsBedAndWake => 'Lijeganje i buđenje';

  @override
  String insightsTargets(String bed, String wake) {
    return 'ciljevi $bed – $wake';
  }

  @override
  String insightsClockRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get insightsOnAverage => 'u prosjeku';

  @override
  String insightsBedWakeSemantic(String bed, String wake) {
    return 'Vremena lijeganja i buđenja po noći, u prosjeku od $bed do $wake';
  }

  @override
  String get insightsSunTitle => 'Lijeganje, buđenje i sunce';

  @override
  String insightsDaylightLength(String length) {
    return 'Dnevno svjetlo $length';
  }

  @override
  String insightsSunSemantic(String sunset, String sunrise) {
    return 'Vremena lijeganja i buđenja po noći u odnosu na dnevno svjetlo, zalazak $sunset, izlazak $sunrise';
  }

  @override
  String get insightsAsleep => 'San';

  @override
  String get insightsDaylight => 'Dnevno svjetlo';

  @override
  String get insightsWakeAroundSunrise => 'Budiš se oko izlaska sunca.';

  @override
  String insightsWakeBeforeSunrise(String duration) {
    return 'Budiš se otprilike $duration prije izlaska sunca.';
  }

  @override
  String insightsWakeAfterSunrise(String duration) {
    return 'Budiš se otprilike $duration nakon izlaska sunca.';
  }

  @override
  String insightsDaysAsLong(String day) {
    return 'Dani su jednako dugi kao $day.';
  }

  @override
  String insightsDaysShorter(String duration, String day) {
    return 'Dani su $duration kraći nego $day.';
  }

  @override
  String insightsDaysLonger(String duration, String day) {
    return 'Dani su $duration duži nego $day.';
  }

  @override
  String insightsDayInYear(String day, int year) {
    return '$day $year';
  }

  @override
  String get insightsRegularity => 'Pravilnost';

  @override
  String get insightsBedSpread => 'Odstupanje lijeganja';

  @override
  String get insightsWakeSpread => 'Odstupanje buđenja';

  @override
  String insightsSpreadValue(String duration) {
    return '± $duration';
  }

  @override
  String get insightsSpreadSame => 'Jednako stabilno kao prije';

  @override
  String insightsSpreadSteadier(String duration) {
    return '$duration stabilnije';
  }

  @override
  String insightsSpreadLessSteady(String duration) {
    return '$duration manje stabilno';
  }

  @override
  String get insightsSpreadNote =>
      'Koliko noć odstupa od tvog prosječnog vremena, u uobičajenoj noći.';

  @override
  String get insightsStages => 'Faze';

  @override
  String insightsStagesNote(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count noći',
      few: '$count noći',
      one: '$count noć',
    );
    return '$_temp0 · prosječna noć';
  }

  @override
  String get insightsSleepDebt => 'Dug sna';

  @override
  String get insightsDebtLastDays => 'zadnjih 14 dana';

  @override
  String get insightsDebtOverLastDays => 'u zadnjih 14 dana';

  @override
  String get insightsDebtOverTheseDays => 'u ovih 14 dana';

  @override
  String insightsDebtSemanticLastDays(String debt) {
    return 'Dug sna u zadnjih 14 dana: $debt';
  }

  @override
  String insightsDebtSemanticPeriod(String period, String debt) {
    return 'Dug sna, $period: $debt';
  }

  @override
  String insightsDebtNote(String goal) {
    return 'Svaka noć ispod $goal povećava ga; svaka noć iznad dio vraća.';
  }

  @override
  String get insightsFactors => 'Čimbenici';

  @override
  String get insightsLast90Days => 'zadnjih 90 dana';

  @override
  String get insightsFactorsWaiting =>
      'Čimbenik se prikazuje kad u zadnjih 90 dana ima 5 noći s njim i 5 bez njega.';

  @override
  String get insightsFactorsIntro =>
      'Tvoje noći sa svakim čimbenikom, u odnosu na noći bez njega. Nije uzrok, samo ono što se dogodilo.';

  @override
  String get insightsFactorBarsScore =>
      'Stupci: ocjena tih noći u odnosu na noći bez. Dodirni stupac da ga pročitaš.';

  @override
  String get insightsFactorBarsTimeAsleep =>
      'Stupci: minute sna tih noći u odnosu na noći bez. Dodirni stupac da ga pročitaš.';

  @override
  String get insightsFactorActiveDay => 'Aktivan dan';

  @override
  String get insightsFactorWorkout => 'Trening';

  @override
  String get insightsFactorLateWorkout => 'Kasni trening';

  @override
  String get insightsTagCaffeineLate => 'Kasni kofein';

  @override
  String get insightsTagAlcohol => 'Alkohol';

  @override
  String get insightsTagLateMeal => 'Kasni obrok';

  @override
  String get insightsTagExercise => 'Tjelovježba';

  @override
  String get insightsTagStress => 'Stres';

  @override
  String get insightsTagScreenInBed => 'Ekran u krevetu';

  @override
  String get insightsTagNap => 'Drijemež';

  @override
  String get insightsTagUnwell => 'Bolest';

  @override
  String get insightsTagInSentenceCaffeineLate => 'kasni kofein';

  @override
  String get insightsTagInSentenceAlcohol => 'alkohol';

  @override
  String get insightsTagInSentenceLateMeal => 'kasni obrok';

  @override
  String get insightsTagInSentenceExercise => 'tjelovježba';

  @override
  String get insightsTagInSentenceStress => 'stres';

  @override
  String get insightsTagInSentenceScreenInBed => 'ekran u krevetu';

  @override
  String get insightsTagInSentenceNap => 'drijemež';

  @override
  String get insightsTagInSentenceUnwell => 'bolest';

  @override
  String get insightsNightsWithCaffeineLate => 's kasnim kofeinom';

  @override
  String get insightsNightsWithAlcohol => 's alkoholom';

  @override
  String get insightsNightsWithLateMeal => 's kasnim obrokom';

  @override
  String get insightsNightsWithExercise => 's tjelovježbom';

  @override
  String get insightsNightsWithStress => 'sa stresom';

  @override
  String get insightsNightsWithScreenInBed => 's ekranom u krevetu';

  @override
  String get insightsNightsAfterNap => 'nakon drijemeža';

  @override
  String get insightsNightsWhenUnwell => 'kad ti nije bilo dobro';

  @override
  String get insightsNightsAfterActiveDay => 'nakon aktivnog dana';

  @override
  String get insightsNightsAfterWorkout => 'nakon treninga';

  @override
  String get insightsNightsAfterLateWorkout => 'nakon kasnog treninga';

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
      other: '$count noći',
      few: '$count noći',
      one: '$count noći',
    );
    String _temp1 = intl.Intl.selectLogic(score, {
      'lower': 'ocjena ti je bila niža za $points',
      'higher': 'ocjena ti je bila viša za $points',
      'other': 'ocjena ti je bila ista',
    });
    String _temp2 = intl.Intl.selectLogic(slept, {
      'less': 'san ti je trajao $duration kraće',
      'more': 'san ti je trajao $duration duže',
      'other': 'san ti je trajao jednako dugo',
    });
    return 'U $_temp0 $nights $_temp1, a $_temp2.';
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
      other: '$count noći',
      few: '$count noći',
      one: '$count noći',
    );
    String _temp1 = intl.Intl.selectLogic(score, {
      'lower': 'ocjena ti je bila niža za $points',
      'higher': 'ocjena ti je bila viša za $points',
      'other': 'ocjena ti je bila ista',
    });
    String _temp2 = intl.Intl.selectLogic(slept, {
      'less': 'san ti je trajao $duration kraće',
      'more': 'san ti je trajao $duration duže',
      'other': 'san ti je trajao jednako dugo',
    });
    return 'Izvor: $source. U $_temp0 $nights $_temp1, a $_temp2.';
  }

  @override
  String insightsFactorProgressWith(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total noći',
      few: '$total noći',
      one: '$total noći',
    );
    return '$count od $_temp0 s njim';
  }

  @override
  String insightsFactorProgressWithout(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total noći',
      few: '$total noći',
      one: '$total noći',
    );
    return '$count od $_temp0 bez njega';
  }

  @override
  String insightsGatheringOne(String first) {
    return '$first još skuplja noći.';
  }

  @override
  String insightsGatheringTwo(String first, String second) {
    return '$first i $second još skupljaju noći.';
  }

  @override
  String insightsGatheringMore(String first, String second, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count oznaka',
      few: '$count oznake',
      one: '$count oznaka',
    );
    return '$first, $second i još $_temp0 i dalje skupljaju noći.';
  }

  @override
  String get journalTitle => 'Dnevnik';

  @override
  String get journalAddNight => 'Dodaj noć';

  @override
  String get journalDeleteFailed =>
      'Brisanje noći nije uspjelo. Pokušaj ponovno.';

  @override
  String get journalLoadFailedTitle => 'Otvaranje noći nije uspjelo';

  @override
  String get journalLoadFailedMessage =>
      'Nešto je pošlo po zlu na ovom telefonu.';

  @override
  String get journalTryAgain => 'Pokušaj ponovno';

  @override
  String get journalEmptyTitle => 'Još nema noći';

  @override
  String get journalEmptyMessage =>
      'Ovdje će se skupljati tvoje noći, svakog jutra po jedna.';

  @override
  String journalMonthAverages(int score, String duration) {
    return 'Prosjek $score · $duration';
  }

  @override
  String get journalDelete => 'Izbriši';

  @override
  String get journalManual => 'Ručno';

  @override
  String get journalEditNight => 'Uredi noć';

  @override
  String get journalAddNightMessage =>
      'Vrijeme lijeganja i buđenja daje djelomičnu ocjenu.';

  @override
  String get journalEditNightMessage => 'Ručno dodano · djelomična ocjena';

  @override
  String get journalSave => 'Spremi';

  @override
  String get journalDeleteNight => 'Izbriši noć';

  @override
  String get journalWakeNotAfterBed => 'Buđenje mora biti nakon lijeganja';

  @override
  String journalTooLong(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Noć može trajati najviše $hours sati',
      few: 'Noć može trajati najviše $hours sata',
      one: 'Noć može trajati najviše $hours sat',
    );
    return '$_temp0';
  }

  @override
  String get journalInFuture => 'Ova noć još nije završila';

  @override
  String get journalWokeUpOn => 'Dan buđenja';

  @override
  String journalDayTaken(String day) {
    return 'Za $day već imaš noć';
  }

  @override
  String get journalOpenIt => 'Otvori je';

  @override
  String get journalBedTime => 'Lijeganje';

  @override
  String get journalWakeTime => 'Buđenje';

  @override
  String journalInBed(String duration) {
    return '$duration u krevetu';
  }

  @override
  String get journalSaveFailed =>
      'Spremanje noći nije uspjelo. Pokušaj ponovno.';

  @override
  String get journalWokeUpOnMessage => 'Noć pripada danu u kojem se budiš.';

  @override
  String get journalDone => 'Gotovo';

  @override
  String get journalToday => 'Danas';

  @override
  String get journalYesterday => 'Jučer';

  @override
  String get languageTitle => 'Jezik';

  @override
  String get languagePhone => 'Jezik telefona';

  @override
  String languagePhoneNow(String language) {
    return 'Jezik telefona ($language)';
  }

  @override
  String get languageSaveFailed => 'Spremanje jezika nije uspjelo.';

  @override
  String get nightTagCaffeineLate => 'Kasni kofein';

  @override
  String get nightTagAlcohol => 'Alkohol';

  @override
  String get nightTagLateMeal => 'Kasni obrok';

  @override
  String get nightTagExercise => 'Tjelovježba';

  @override
  String get nightTagStress => 'Stres';

  @override
  String get nightTagScreenInBed => 'Ekran u krevetu';

  @override
  String get nightTagNap => 'Drijemež';

  @override
  String get nightTagUnwell => 'Bolest';

  @override
  String get nightTargetsReadFailed =>
      'Učitavanje tvojih ciljeva spavanja nije uspjelo.';

  @override
  String get nightTargetsSaveFailed =>
      'Spremanje tvojih ciljeva spavanja nije uspjelo.';

  @override
  String get nightSettingsSection => 'Spavanje';

  @override
  String get nightSleepGoal => 'Cilj spavanja';

  @override
  String get nightWakeUpBy => 'Buđenje do';

  @override
  String nightWakeOutOfRange(String earliest, String latest) {
    return 'Buđenje mora biti između $earliest i $latest.';
  }

  @override
  String nightGoalTooLong(String longest) {
    return 'Cilj spavanja može biti najviše $longest.';
  }

  @override
  String get nightBed => 'Lijeganje';

  @override
  String get nightBedSubtitle => 'Prema tvom cilju i pametnom prozoru';

  @override
  String get nightSave => 'Spremi';

  @override
  String nightActivityWakeUpBy(String time) {
    return 'Buđenje do $time';
  }

  @override
  String nightActivitySmartFrom(String time) {
    return 'Pametno od $time';
  }

  @override
  String get nightActivitySnoozed => 'Odgođeno';

  @override
  String nightActivityRingsAgainAt(String time) {
    return 'Ponovno zvoni u $time';
  }

  @override
  String get nightActivityGoodMorning => 'Dobro jutro';

  @override
  String nightActivityWakeUpByRangAt(String wake, String rang) {
    return 'Buđenje do $wake · zazvonio u $rang';
  }

  @override
  String get nightActivityTapToEnd => 'Dodirni za kraj noći';

  @override
  String nightActivitySnooze(String duration) {
    return 'Odgodi $duration';
  }

  @override
  String get nightActivityStop => 'Zaustavi';

  @override
  String get onboardingContinue => 'Nastavi';

  @override
  String get onboardingNotNow => 'Ne sada';

  @override
  String get onboardingTryAgain => 'Pokušaj ponovno';

  @override
  String get onboardingSave => 'Spremi';

  @override
  String get onboardingBack => 'Natrag';

  @override
  String get onboardingHaveAccount => 'Već imam račun';

  @override
  String onboardingSystemAsksNext(String system) {
    return 'Zatim te pita $system.';
  }

  @override
  String get onboardingStoreAppleHealth => 'Zdravlje';

  @override
  String get onboardingStoreHealthApp => 'Zdravlje';

  @override
  String get onboardingStoreHealthConnect => 'Health Connect';

  @override
  String get onboardingFinishSignInFailed =>
      'Dovršavanje prijave nije uspjelo.';

  @override
  String get onboardingWelcomeTitle => 'San, nježno izmjeren';

  @override
  String get onboardingWelcomeBody =>
      'Puff će s tobom upoznavati tvoje noći. Nekoliko pitanja i počinješ već večeras.';

  @override
  String get onboardingWelcomeStart => 'Započni';

  @override
  String get onboardingReasonsTitle => 'Što te dovodi ovamo?';

  @override
  String get onboardingReasonsSubtitle =>
      'Odaberi sve što odgovara. Tvoj plan prilagodit će se tome.';

  @override
  String get onboardingReasonFallingAsleep => 'Usnivanje';

  @override
  String get onboardingReasonSleepingThrough => 'Spavanje bez prekida';

  @override
  String get onboardingReasonWakingRested => 'Odmorno buđenje';

  @override
  String get onboardingReasonUnderstandingSleep => 'Razumijevanje sna';

  @override
  String get onboardingReasonSnoring => 'Hrkanje';

  @override
  String get onboardingFactorsTitle => 'Što utječe na tvoj san?';

  @override
  String get onboardingFactorsSubtitle =>
      'Odaberi sve što vrijedi za tebe. Odavde kreću tvoji savjeti i ono što Puff osluškuje.';

  @override
  String get onboardingFactorStress => 'Stres';

  @override
  String get onboardingFactorSnoring => 'Hrkanje';

  @override
  String get onboardingFactorLateScreens => 'Ekrani navečer';

  @override
  String get onboardingFactorIrregularSchedule => 'Neredovit raspored';

  @override
  String get onboardingFactorRacingThoughts => 'Navala misli';

  @override
  String get onboardingFactorTemperature => 'Temperatura';

  @override
  String get onboardingFactorPartner => 'Partner';

  @override
  String get onboardingFactorChildren => 'Djeca';

  @override
  String get onboardingFactorPet => 'Ljubimac';

  @override
  String get onboardingFactorNoise => 'Buka';

  @override
  String get onboardingFactorBathroomBreaks => 'Odlasci na WC';

  @override
  String get onboardingFactorCaffeine => 'Kofein';

  @override
  String get onboardingFactorAlcohol => 'Alkohol';

  @override
  String get onboardingSexTitle => 'Koji je tvoj spol?';

  @override
  String get onboardingSexSubtitle =>
      'San se kroz život mijenja na različite načine. Ovo samo prilagođava tvoje uvide.';

  @override
  String get onboardingSexFemale => 'Žensko';

  @override
  String get onboardingSexMale => 'Muško';

  @override
  String get onboardingSexNotSaid => 'Ne želim reći';

  @override
  String get onboardingAgeTitle => 'Koliko imaš godina?';

  @override
  String get onboardingAgeSubtitle =>
      'Koliko sna trebaš, mijenja se s godinama.';

  @override
  String onboardingAgeUnit(int age) {
    String _temp0 = intl.Intl.pluralLogic(
      age,
      locale: localeName,
      other: 'godina',
      few: 'godine',
      one: 'godina',
    );
    return '$_temp0';
  }

  @override
  String get onboardingAgeNotSaid => 'Ne želim reći';

  @override
  String get onboardingConsentTitle => 'Tvoji podaci o spavanju';

  @override
  String get onboardingConsentProcessTitle => 'Što obrađujemo';

  @override
  String onboardingConsentProcessBody(String store) {
    return 'Kako se krećeš i kako tvoja soba zvuči noću, tvoje odgovore i, ako dopustiš, podatke iz aplikacije $store.';
  }

  @override
  String get onboardingConsentWhereTitle => 'Kamo idu';

  @override
  String get onboardingConsentWhereBody =>
      'Svaka noć sprema se kao sigurnosna kopija na tvoj račun i pomaže u treniranju GoodNightova modela spavanja. Za treniranje se šalju i kratke snimke noćnih zvukova, čak i ako isključiš „Spremaj snimke”, te tehničke bilješke, primjerice kad je aplikacija bila otvorena ili je reproducirala zvuk, prekidi poput poziva i glasnoća tvog telefona.';

  @override
  String get onboardingConsentAnalyticsTitle =>
      'Izvješća o korištenju i rušenju su uključena';

  @override
  String onboardingConsentAnalyticsBody(String store) {
    return 'Povezana su s nasumičnim ID-om, a ne s tvojim imenom. Pristankom se dodaju i rezultati noći koje mjeri tvoj telefon i podrijetlo svake noći, nikad vrijednosti iz aplikacije $store ni snimke. Možeš ih isključiti u Postavkama.';
  }

  @override
  String get onboardingConsentAgree => 'Prihvati i nastavi';

  @override
  String get onboardingConsentPolicy => 'Pročitaj pravila o privatnosti';

  @override
  String get onboardingConsentReadOn => 'Čitaj dalje';

  @override
  String get onboardingConsentNotReady =>
      'Još ne? Tvoji odgovori ostaju na ovom telefonu dok ne pristaneš.';

  @override
  String get onboardingConsentFailed =>
      'Spremanje pristanka nije uspjelo. Pokušaj ponovno.';

  @override
  String get onboardingHealthPastTitle => 'Tvoje prošle noći';

  @override
  String onboardingHealthPastBody(String store) {
    return 'GoodNight čita noći koje aplikacija $store već ima, pa tvoj plan kreće od njih.';
  }

  @override
  String get onboardingHealthStagesTitle => 'Faze s tvog sata';

  @override
  String get onboardingHealthStagesBodyApple =>
      'Nosi Apple Watch u krevetu i pridružit će se njegove faze i puls.';

  @override
  String get onboardingHealthStagesBodyAndroid =>
      'Nosi sat ili narukvicu u krevetu i pridružit će se njihove faze i puls.';

  @override
  String get onboardingHealthReadOnlyTitle => 'Samo čitanje';

  @override
  String get onboardingHealthReadOnlyBody =>
      'Nemaš sat? GoodNight radi i bez njega.';

  @override
  String onboardingHealthAllow(String store) {
    return 'Dopusti $store';
  }

  @override
  String get onboardingSleepSoFarTitle => 'Tvoj san do sada';

  @override
  String onboardingSleepSoFarSubtitle(String store) {
    return 'Iz aplikacije $store. Dodirni vrijeme da ga promijeniš.';
  }

  @override
  String get onboardingSleepSoFarConfirm => 'Izgleda točno';

  @override
  String get onboardingUsualSleepTitle => 'Kada obično spavaš?';

  @override
  String get onboardingUsualSleepSubtitle => 'Ovo možeš promijeniti bilo kada.';

  @override
  String onboardingNoHistory(String store) {
    return 'Aplikacija $store još nema povijest spavanja, pa kreni od svojih uobičajenih vremena.';
  }

  @override
  String get onboardingBedTime => 'Lijeganje';

  @override
  String get onboardingWakeTime => 'Buđenje';

  @override
  String onboardingGoalLine(String goal) {
    return '$goal sna · tvoj cilj';
  }

  @override
  String get onboardingGoalNote => 'Možeš ga promijeniti u Postavkama.';

  @override
  String onboardingHealthNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tvojih zadnjih $count noći',
      few: 'Tvoje zadnje $count noći',
      one: 'Tvoja zadnja $count noć',
    );
    return '$_temp0';
  }

  @override
  String onboardingHealthSource(String store, String source) {
    return '$store · $source';
  }

  @override
  String get onboardingInBedOnAverage => 'u krevetu u prosjeku';

  @override
  String get onboardingUsualBedTime => 'Uobičajeno lijeganje';

  @override
  String get onboardingUsualWakeTime => 'Uobičajeno buđenje';

  @override
  String onboardingChartNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zadnjih $count noći',
      few: 'Zadnje $count noći',
      one: 'Zadnja $count noć',
    );
    return '$_temp0';
  }

  @override
  String onboardingChartSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Lijeganje i buđenje zadnjih $count noći',
      few: 'Lijeganje i buđenje zadnje $count noći',
      one: 'Lijeganje i buđenje zadnje $count noći',
    );
    return '$_temp0';
  }

  @override
  String onboardingHealthSays(String time) {
    return 'Zdravstveni podaci kažu $time. Odaberi ono što ti se čini točnim.';
  }

  @override
  String onboardingTimeSemantics(String label, String time) {
    return '$label, $time';
  }

  @override
  String get onboardingWatchTitle => 'Nosiš li sat u krevetu?';

  @override
  String onboardingWatchSubtitle(String store) {
    return 'GoodNight ga čita iz aplikacije $store.';
  }

  @override
  String get onboardingWatchPhoneOnly => 'Ne, samo telefon';

  @override
  String get onboardingWatchApple => 'Apple Watch';

  @override
  String get onboardingWatchOther => 'Drugi sat ili narukvica';

  @override
  String get onboardingWatchAny => 'Sat ili narukvica';

  @override
  String get onboardingWatchNote =>
      'Sa satom faze dolaze sa sata, a zvukovi s telefona.';

  @override
  String get onboardingTourMorningTitle => 'Svako jutro kratka reprodukcija';

  @override
  String get onboardingTourMorningBody =>
      'Tvoja noć se odvrti u nekoliko sekundi, a zatim se pojavi izvješće.';

  @override
  String get onboardingListeningFailed => 'Slušanje sobe nije uspjelo.';

  @override
  String get onboardingListeningTitle => 'Poslušajmo tvoju sobu';

  @override
  String get onboardingListeningTryIt =>
      'Isprobaj odmah: reci nešto ili pljesni. Gledaj kako razina raste.';

  @override
  String get onboardingListeningAllow => 'Dopusti mikrofon';

  @override
  String get onboardingListeningRefusedTitle => 'Puff ne čuje tvoju sobu';

  @override
  String get onboardingListeningRefusedBody =>
      'Bez mikrofona telefon ne čuje tvoje noći. Možeš ga dopustiti kasnije u Postavkama.';

  @override
  String get onboardingListeningPrompt =>
      'Zakašlji, progovori ili napravi neki zvuk.';

  @override
  String get onboardingRoomLevelUnknown => 'Razina sobe nepoznata';

  @override
  String onboardingRoomLevel(int level) {
    String _temp0 = intl.Intl.pluralLogic(
      level,
      locale: localeName,
      other: 'Razina sobe $level decibela',
      few: 'Razina sobe $level decibela',
      one: 'Razina sobe $level decibel',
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
  String get onboardingOpenSettings => 'Otvori Postavke';

  @override
  String onboardingRoomRests(int level) {
    return 'Tvoja soba u mirovanju: $level dB';
  }

  @override
  String get onboardingRoomRestsNote =>
      'Noću Puff bilježi sve što se izdigne iznad toga.';

  @override
  String get onboardingAlarmSaveFailed => 'Spremanje alarma nije uspjelo.';

  @override
  String get onboardingWakeUpBy => 'Buđenje do';

  @override
  String onboardingWakeUpBySemantics(String time) {
    return 'Buđenje do $time';
  }

  @override
  String get onboardingWindowOff => 'Isklj.';

  @override
  String onboardingAlarmAtWake(String wake) {
    return 'U $wake, čak i u dubokom snu.';
  }

  @override
  String onboardingAlarmBetween(String from, String wake) {
    return 'Između $from i $wake, u tvom najlakšem trenutku.';
  }

  @override
  String onboardingBedStays(String bed, String goal) {
    return 'Lijeganje ostaje u $bed za tvojih $goal.';
  }

  @override
  String onboardingBedMoves(String bed, String goal) {
    return 'Lijeganje se pomiče na $bed, pa i dalje dobivaš $goal.';
  }

  @override
  String onboardingNeverAfter(String wake) {
    return 'Nikad nakon $wake.';
  }

  @override
  String get onboardingSetAlarm => 'Postavi alarm';

  @override
  String get onboardingWakeSheetMessage =>
      'Pametno buđenje može zazvoniti ranije, nikad kasnije.';

  @override
  String onboardingWakeOutOfRange(String earliest, String latest) {
    return 'Buđenje mora biti između $earliest i $latest.';
  }

  @override
  String onboardingBedOutOfRange(String earliest, String latest) {
    return 'Lijeganje mora biti između $earliest i $latest.';
  }

  @override
  String get onboardingFirstMixTitle => 'Ovo je ono što je sviralo.';

  @override
  String get onboardingFirstMixBody =>
      'Prilagodi ga sebi: povuci zvuk unutra ili van, dodirni ga da podesiš glasnoću. Odmah ga čuješ i sprema se kao tvoj prvi miks.';

  @override
  String get onboardingNudgeOff => 'Podsjetnik za spavanje isključen';

  @override
  String get onboardingNudgeTitle => 'Mali podsjetnik prije spavanja';

  @override
  String onboardingNudgeNoteTitle(String time) {
    return 'Tiha obavijest u $time';
  }

  @override
  String onboardingNudgeLeadHalfHour(String bed) {
    return 'Pola sata prije lijeganja u $bed.';
  }

  @override
  String onboardingNudgeLeadHour(String bed) {
    return 'Sat vremena prije lijeganja u $bed.';
  }

  @override
  String onboardingNudgeLeadMinutes(int minutes, String bed) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minuta prije lijeganja u $bed.',
      few: '$minutes minute prije lijeganja u $bed.',
      one: '$minutes minutu prije lijeganja u $bed.',
    );
    return '$_temp0';
  }

  @override
  String get onboardingNudgeOnlyTitle => 'Samo ova';

  @override
  String get onboardingNudgeOnlyBody =>
      'Bez novosti i ponuda. Samo podsjetnik koji postaviš.';

  @override
  String get onboardingNudgeChangeTitle => 'Ti odlučuješ';

  @override
  String get onboardingNudgeChangeBody =>
      'Pomakni ga ili isključi bilo kada u Postavkama.';

  @override
  String get onboardingNudgeAllow => 'Dopusti obavijesti';

  @override
  String get onboardingNudgeDeclined =>
      'Zasad bez podsjetnika. Uključi ga bilo kada u Postavkama › Obavijesti.';

  @override
  String get onboardingNudgeOffTitle => 'Obavijesti su isključene';

  @override
  String onboardingNudgeOffBody(String system, String time) {
    return 'Isključene su kod alarma. Uključi ih u postavkama sustava $system i podsjetnik stiže u $time.';
  }

  @override
  String get onboardingNudgeTurnOn => 'Uključi';

  @override
  String get onboardingLocationRealTitle => 'Pravo nebo';

  @override
  String get onboardingLocationRealBody =>
      'Večerašnja scena zalazi s tvojim zalaskom sunca i budi se s tvojim izlaskom.';

  @override
  String get onboardingLocationMorningTitle => 'Jutarnje svjetlo';

  @override
  String get onboardingLocationMorningBody =>
      'Svako jutro saznaš kad je sunce izašlo, da rano uhvatiš dnevno svjetlo.';

  @override
  String get onboardingLocationSeasonsTitle => 'Tvoja godišnja doba';

  @override
  String get onboardingLocationSeasonsBody =>
      'Uvidi stavljaju duljinu tvojih dana uz tvoj san.';

  @override
  String get onboardingLocationFromZone => 'Prema tvojoj vremenskoj zoni';

  @override
  String get onboardingLocationTitle => 'Tvoje vlastito nebo';

  @override
  String get onboardingLocationAllow => 'Dopusti lokaciju';

  @override
  String onboardingLocationPrivacy(String system) {
    return 'Samo približno gdje si, i to ostaje na ovom telefonu. Zatim te pita $system.';
  }

  @override
  String get onboardingLocationRefused =>
      'I to je u redu. Postavke › Izlazak i zalazak mogu kasnije koristiti tvoju lokaciju.';

  @override
  String onboardingLocationRefusedCity(String city) {
    return 'I to je u redu. Izlazak i zalazak sunca računat će se prema tvojoj vremenskoj zoni, $city. Postavke › Izlazak i zalazak mogu kasnije koristiti tvoju lokaciju.';
  }

  @override
  String onboardingLocationSkyLabel(String month, String dayLength) {
    return '$month · $dayLength';
  }

  @override
  String get onboardingBuildingTitle => 'Izrađujemo tvoj plan';

  @override
  String get onboardingBuildingBody => 'Iz tvojih odgovora, korak po korak.';

  @override
  String get onboardingSeeMyPlan => 'Prikaži moj plan';

  @override
  String onboardingPlanTargets(String wake, String goal) {
    return 'Buđenje $wake, $goal sna';
  }

  @override
  String onboardingPlanTargetsResult(String bed, String lightsOut) {
    return 'lijeganje u $bed, gašenje svjetla do $lightsOut';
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
      few: '$count',
      one: '$count',
    );
    return '$first, $second, $third i još $_temp0';
  }

  @override
  String onboardingPlanConcernsResult(int count, String countWord) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'izvješće prati svih $countWord',
      few: 'izvješće prati sva $countWord',
      two: 'izvješće prati oboje',
      one: 'izvješće to prati',
    );
    return '$_temp0';
  }

  @override
  String onboardingPlanCountWord(String count) {
    String _temp0 = intl.Intl.selectLogic(count, {
      '3': 'tri',
      '4': 'četiri',
      '5': 'pet',
      '6': 'šest',
      '7': 'sedam',
      '8': 'osam',
      '9': 'devet',
      '10': 'deset',
      'other': '$count',
    });
    return '$_temp0';
  }

  @override
  String onboardingPlanRoomResult(int level) {
    return 'Puff bilježi zvukove iznad $level dB';
  }

  @override
  String onboardingPlanWatch(int count, String source) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$source, zadnjih $count noći',
      few: '$source, zadnje $count noći',
      one: '$source, zadnja $count noć',
    );
    return '$_temp0';
  }

  @override
  String onboardingPlanWatchAverage(String asleep) {
    return '$asleep u prosjeku';
  }

  @override
  String onboardingPlanWatchAverageGain(String asleep, String gain) {
    return '$asleep u prosjeku · još $gain do cilja';
  }

  @override
  String onboardingPlanSunrise(String time) {
    return 'Izlazak sunca $time kod tebe';
  }

  @override
  String onboardingPlanSmartWindow(String from, String wake) {
    return 'pametni prozor $from – $wake';
  }

  @override
  String onboardingPlanWakeAt(String wake) {
    return 'buđenje u $wake';
  }

  @override
  String get onboardingConcernFallingAsleep => 'usnivanje';

  @override
  String get onboardingConcernWakingAtNight => 'buđenje noću';

  @override
  String get onboardingConcernWakingTired => 'umor nakon buđenja';

  @override
  String get onboardingConcernSnoring => 'hrkanje';

  @override
  String get onboardingConcernUnderstandingSleep => 'razumijevanje sna';

  @override
  String get onboardingConcernStress => 'stres';

  @override
  String get onboardingConcernLateScreens => 'ekrani navečer';

  @override
  String get onboardingConcernIrregularSchedule => 'neredovit raspored';

  @override
  String get onboardingConcernRacingThoughts => 'navala misli';

  @override
  String get onboardingConcernTemperature => 'temperatura sobe';

  @override
  String get onboardingConcernPartner => 'partner';

  @override
  String get onboardingConcernChildren => 'djeca';

  @override
  String get onboardingConcernPet => 'kućni ljubimac';

  @override
  String get onboardingConcernNoise => 'buka';

  @override
  String get onboardingConcernBathroomBreaks => 'odlasci na WC';

  @override
  String get onboardingConcernCaffeine => 'kasni kofein';

  @override
  String get onboardingConcernAlcohol => 'alkohol';

  @override
  String get onboardingSummaryChapter => 'POGLAVLJE 3 · TVOJ PLAN';

  @override
  String get onboardingSummaryTitle => 'Tvoj plan';

  @override
  String onboardingSummaryReminder(String time) {
    return 'Podsjetnik za spavanje u $time';
  }

  @override
  String get onboardingStagesApple => 'Faze s tvog Apple Watcha';

  @override
  String get onboardingStagesWatch => 'Faze s tvog sata';

  @override
  String get onboardingSoundsPhone => 'Zvukovi s telefona';

  @override
  String get onboardingMovementPhone => 'Pokreti s telefona na madracu';

  @override
  String get onboardingJournalNights => 'Noći koje dodaš u Dnevnik';

  @override
  String get onboardingJournalMicOff =>
      'Mikrofon je isključen, pa telefon ne mjeri';

  @override
  String get onboardingEveryNight => 'Svake noći';

  @override
  String onboardingGoalPerNight(String goal) {
    return '$goal po noći';
  }

  @override
  String onboardingSmartFrom(String time) {
    return 'Pametno od $time';
  }

  @override
  String get onboardingSignInFailed => 'Prijava nije uspjela.';

  @override
  String get onboardingSignInTitle => 'Sačuvaj svoje noći';

  @override
  String get onboardingSignInBody =>
      'Tvoje noći i pretplata ostaju na tvom računu, na ovom telefonu i na sljedećem.';

  @override
  String get onboardingSignInApple => 'Prijava putem Applea';

  @override
  String get onboardingSignInGoogle => 'Nastavi s Googleom';

  @override
  String get onboardingSignInEmail => 'Nastavi s e-poštom';

  @override
  String get onboardingSoundsGathering => 'Prikupljamo zvukove noći';

  @override
  String get onboardingSoundsOfflineTitle => 'Za zvukove je potrebna veza';

  @override
  String get onboardingSoundsFailedTitle => 'Zvukovi se nisu mogli učitati';

  @override
  String get onboardingSoundsOfflineBody =>
      'GoodNight jednom preuzme svoje noćne zvukove. Nakon toga sviraju i bez veze.';

  @override
  String get onboardingSoundsFailedBody =>
      'GoodNight će uskoro sam pokušati ponovno.';

  @override
  String onboardingTrialTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Prvih $count noći ti je besplatno',
      few: 'Prve $count noći su ti besplatne',
      one: 'Prva $count noć ti je besplatna',
    );
    return '$_temp0';
  }

  @override
  String get onboardingTrialTonight => 'Večeras';

  @override
  String onboardingTrialNight(int night) {
    return 'Noć $night';
  }

  @override
  String get onboardingTrialOpensTitle => 'Večeras: sve se otvara';

  @override
  String get onboardingTrialOpensLine => 'Danas ne plaćaš ništa.';

  @override
  String onboardingTrialReminderTitle(int night) {
    return 'Noć $night: podsjetit ćemo te';
  }

  @override
  String get onboardingTrialReminderLine => 'Poruka dva dana prije kraja.';

  @override
  String get onboardingTrialCheckDate => 'Provjeri datum u Postavkama.';

  @override
  String onboardingTrialPlanTitle(int night) {
    return 'Nakon noći $night: počinje tvoja pretplata';
  }

  @override
  String get onboardingTrialPlanLine =>
      'Otkaži bilo kad prije toga i ništa se ne naplaćuje.';

  @override
  String onboardingTrialTryFor(String price) {
    return 'Isprobaj za $price';
  }

  @override
  String onboardingTrialNightsLabel(int count, int reminder) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count besplatnih noći od večeras, s podsjetnikom u noći $reminder.',
      few: '$count besplatne noći od večeras, s podsjetnikom u noći $reminder.',
      one: '$count besplatna noć od večeras, s podsjetnikom u noći $reminder.',
    );
    return '$_temp0';
  }

  @override
  String onboardingTrialNightsLabelNoReminder(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count besplatnih noći od večeras.',
      few: '$count besplatne noći od večeras.',
      one: '$count besplatna noć od večeras.',
    );
    return '$_temp0';
  }

  @override
  String get reminderChannelName => 'Podsjetnik za spavanje';

  @override
  String get reminderChannelDescription =>
      'Obavijest prije ciljanog vremena lijeganja.';

  @override
  String get reminderNotificationTitle => 'Vrijeme je za opuštanje';

  @override
  String reminderNotificationBody(String time, String goal) {
    return 'Lijeganje u $time čuva tvoj cilj od $goal.';
  }

  @override
  String get reminderUnreadable =>
      'Učitavanje podsjetnika za spavanje nije uspjelo. Prikazan je zadani.';

  @override
  String get reminderNotSaved =>
      'Spremanje podsjetnika za spavanje nije uspjelo.';

  @override
  String get reminderSection => 'Obavijesti';

  @override
  String get reminderTitle => 'Podsjetnik za spavanje';

  @override
  String get reminderOff => 'Isključeno';

  @override
  String get reminderNotificationsOff =>
      'Obavijesti su isključene: podsjetnik se ne može prikazati.';

  @override
  String reminderSheetMessage(String time) {
    return 'Prije lijeganja u $time, prema vremenu buđenja i cilju spavanja.';
  }

  @override
  String reminderAt(String time) {
    return 'U $time';
  }

  @override
  String get reminderRemindMe => 'Podsjeti me';

  @override
  String reminderLeadBefore(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min prije',
      few: '$minutes min prije',
      one: '$minutes min prije',
    );
    return '$_temp0';
  }

  @override
  String get reminderRefusedTitle => 'Obavijesti su isključene';

  @override
  String reminderRefusedMessage(String system) {
    return 'Podsjetnik je uključen, ali $system ga neće prikazati dok ne dopustiš obavijesti.';
  }

  @override
  String get reminderTurnOn => 'Uključi';

  @override
  String get reminderNotNow => 'Ne sada';

  @override
  String get reviewTitle => 'Sviđa ti se GoodNight?';

  @override
  String get reviewMessage => 'Tvoj odgovor pomaže nam da budemo bolji.';

  @override
  String get reviewYes => 'Da!';

  @override
  String get reviewNo => 'Baš i ne';

  @override
  String get reviewClose => 'Zatvori';

  @override
  String get reviewThanksTitle => 'Hvala na iskrenosti';

  @override
  String get reviewThanksMessage =>
      'Reci nam što da poboljšamo i pogledat ćemo.';

  @override
  String get reviewWriteToUs => 'Piši nam';

  @override
  String get soundsSettingsUnreadable =>
      'Učitavanje postavke Spremaj snimke nije uspjelo. Prikazana je zadana.';

  @override
  String get soundsSettingsNotSaved =>
      'Spremanje postavke Spremaj snimke nije uspjelo.';

  @override
  String get soundsSettingsSection => 'Noćni zvukovi';

  @override
  String get soundsSaveClips => 'Spremaj snimke';

  @override
  String get soundsSaveClipsSubtitle =>
      'U svakom slučaju zvukovi se bilježe, a snimke se šalju za treniranje GoodNighta';

  @override
  String get soundsQuestionsTitle => 'Pomozi Puffu da uči';

  @override
  String soundsQuestionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zvukova u koje nismo bili sigurni.',
      few: '$count zvuka u koja nismo bili sigurni.',
      one: '$count zvuk u koji nismo bili sigurni.',
    );
    return '$_temp0';
  }

  @override
  String get soundsStopClip => 'Zaustavi snimku';

  @override
  String get soundsPlayClip => 'Pusti snimku';

  @override
  String get soundsQuestionsThanks => 'Hvala! To pomaže Puffu da uči.';

  @override
  String get soundsYes => 'Da';

  @override
  String get soundsNo => 'Ne';

  @override
  String get soundsWhatWasIt => 'Što je to bilo?';

  @override
  String get soundsSomethingElse => 'Nešto drugo';

  @override
  String get soundsAskSnoring => 'Je li ovo bilo hrkanje?';

  @override
  String get soundsAskCough => 'Je li ovo bio kašalj?';

  @override
  String get soundsAskSpeech => 'Je li ovo bio govor?';

  @override
  String get soundsAskNoise => 'Je li ovo bila glasna buka?';

  @override
  String get soundsKindSnoring => 'Hrkanje';

  @override
  String get soundsKindCough => 'Kašalj';

  @override
  String get soundsKindSpeech => 'Govor';

  @override
  String get soundsKindNoise => 'Glasna buka';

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
    return '$kind · $amount · vrsta nepoznata';
  }

  @override
  String get soundsChipAll => 'Sve';

  @override
  String get soundsChipNoise => 'Buka';

  @override
  String get soundsNoClipsSnoring => 'Nema više snimaka hrkanja.';

  @override
  String get soundsNoClipsCough => 'Nema više snimaka kašlja.';

  @override
  String get soundsNoClipsSpeech => 'Nema više snimaka govora.';

  @override
  String get soundsNoClipsNoise => 'Nema više snimaka glasne buke.';

  @override
  String get soundsNoneSnoring => 'Hrkanje nije zabilježeno.';

  @override
  String get soundsNoneCough => 'Kašalj nije zabilježen.';

  @override
  String get soundsNoneSpeech => 'Govor nije zabilježen.';

  @override
  String get soundsNoneNoise => 'Glasna buka nije zabilježena.';

  @override
  String soundsSpan(String from, String to) {
    return '$from–$to';
  }

  @override
  String get soundsPageTitle => 'Noćni zvukovi';

  @override
  String get soundsDeleteFailed =>
      'Brisanje snimke nije uspjelo. Pokušaj ponovno.';

  @override
  String get soundsNightGoneTitle => 'Ove noći više nema';

  @override
  String get soundsNightGoneMessage => 'Možda je izbrisana.';

  @override
  String get soundsBack => 'Natrag';

  @override
  String get soundsNightFailedTitle => 'Otvaranje noći nije uspjelo';

  @override
  String get soundsNightFailedMessage => 'Vrati se i pokušaj ponovno.';

  @override
  String soundsHeaderClips(String night, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$night · $count snimaka',
      few: '$night · $count snimke',
      one: '$night · $count snimka',
    );
    return '$_temp0';
  }

  @override
  String soundsHeaderSounds(String night, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$night · $count zvukova',
      few: '$night · $count zvuka',
      one: '$night · $count zvuk',
    );
    return '$_temp0';
  }

  @override
  String get soundsClipsOff =>
      '„Spremaj snimke” je isključeno, pa se ovi zvukovi ne mogu reproducirati.';

  @override
  String get soundsSettingsLink => 'Postavke';

  @override
  String soundsMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Još $count zvukova.',
      few: 'Još $count zvuka.',
      one: 'Još $count zvuk.',
    );
    return '$_temp0';
  }

  @override
  String get soundsPlay => 'Pusti';

  @override
  String get soundsDelete => 'Izbriši';

  @override
  String soundsDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Izbrisano je $count zvukova',
      few: 'Izbrisana su $count zvuka',
      one: 'Izbrisan je $count zvuk',
    );
    return '$_temp0';
  }

  @override
  String get soundsUndo => 'Poništi';

  @override
  String soundsClipPlace(String time, int index, int total) {
    return '$time · $index od $total';
  }

  @override
  String get soundsClipNotPlayed => 'Reprodukcija ove snimke nije uspjela.';

  @override
  String soundsDeleteSounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Izbriši $count zvukova',
      few: 'Izbriši $count zvuka',
      one: 'Izbriši $count zvuk',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardTitle => 'Zvukovi';

  @override
  String soundsCardShaded(String spans) {
    return 'Osjenčano: puštali su se tvoji zvukovi, $spans.';
  }

  @override
  String soundsCardPlayedSpan(String from, String to) {
    return '$from – $to';
  }

  @override
  String get soundsCardAllNight =>
      'Tvoji su zvukovi svirali cijelu noć, pa se noćni zvukovi nisu osluškivali.';

  @override
  String get soundsCardListen => 'Poslušaj noć';

  @override
  String get soundsCardSee => 'Prikaži zvukove noći';

  @override
  String soundsCardClips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count snimaka',
      few: '$count snimke',
      one: '$count snimka',
    );
    return '$_temp0';
  }

  @override
  String soundsCardSounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zvukova',
      few: '$count zvuka',
      one: '$count zvuk',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardNone => 'Nema';

  @override
  String get soundsCardWearable =>
      'Za hrkanje i govor započni noć na kartici Večeras, s telefonom na krevetu.';

  @override
  String get soundsCardQuiet =>
      'Mirna noć. Nije zabilježeno hrkanje, kašalj ni govor.';

  @override
  String get soundsCardSnoring => 'Hrkanje';

  @override
  String soundsCardCoughs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kašljeva',
      few: 'Kašlja',
      one: 'Kašalj',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardTalking => 'Govor';

  @override
  String soundsCardNoises(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Glasnih zvukova',
      few: 'Glasna zvuka',
      one: 'Glasan zvuk',
    );
    return '$_temp0';
  }

  @override
  String soundsCardCount(String value, String label) {
    return '$value $label';
  }

  @override
  String get soundsActivityPause => 'Pauza';

  @override
  String get soundsActivityPlay => 'Reproduciraj';

  @override
  String get soundsActivityStop => 'Zaustavi';

  @override
  String get soundscapeMixSaved => 'Miks je spremljen.';

  @override
  String get soundscapeMixNotSaved => 'Spremanje miksa nije uspjelo.';

  @override
  String get soundscapeTryAgain => 'Pokušaj ponovno';

  @override
  String get soundscapeNotPlayed => 'Reprodukcija zvukova nije uspjela.';

  @override
  String soundscapeNotDownloadedNamed(String name) {
    return 'Preuzimanje nije uspjelo: $name.';
  }

  @override
  String get soundscapeNotDownloaded => 'Preuzimanje zvukova nije uspjelo.';

  @override
  String get soundscapeGettingSounds => 'Preuzimanje zvukova';

  @override
  String get soundscapeStopSounds => 'Zaustavi zvukove';

  @override
  String get soundscapePlaySounds => 'Pusti zvukove';

  @override
  String get soundscapeSaveMix => 'Spremi miks';

  @override
  String get soundscapeAllNight => 'Cijelu noć';

  @override
  String get soundscapeTimerTitle => 'Zaustavi zvukove nakon';

  @override
  String get soundscapeAllSoundsTitle => 'Svi zvukovi';

  @override
  String get soundscapeAllSoundsMessage =>
      'Dodirni zvuk da ga dodaš u svoj miks.';

  @override
  String get soundscapeMixFullLead => 'Tvoj miks je pun.';

  @override
  String soundscapeMixFullMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Stane $count zvukova: izvadi jedan iz kruga da dodaš drugi.',
      few: 'Stanu $count zvuka: izvadi jedan iz kruga da dodaš drugi.',
      one: 'Stane $count zvuk: izvadi jedan iz kruga da dodaš drugi.',
    );
    return '$_temp0';
  }

  @override
  String soundscapeMinutesLeft(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Još $minutes min',
      few: 'Još $minutes min',
      one: 'Još $minutes min',
    );
    return '$_temp0';
  }

  @override
  String soundscapeControlLine(String title, String left) {
    return '$title · $left';
  }

  @override
  String soundscapeGetting(String title) {
    return 'Preuzimanje: $title';
  }

  @override
  String soundscapePause(String title) {
    return 'Pauza: $title';
  }

  @override
  String soundscapePlay(String title) {
    return 'Pusti: $title';
  }

  @override
  String get soundscapeCardTitle => 'Zvukovi';

  @override
  String soundscapeCardOn(String title, String timer) {
    return 'Zvukovi: $title, $timer';
  }

  @override
  String soundscapeCardOffLabel(String title) {
    return 'Zvukovi: $title, isključeno';
  }

  @override
  String get soundscapeCardOff => 'Isključeno';

  @override
  String get soundscapeCardAllNight =>
      'Tvoji zvukovi sviraju cijelu noć, pa se večerašnji zvukovi neće osluškivati.';

  @override
  String get soundscapePageFailedTitle => 'Zvukovi se ne mogu otvoriti';

  @override
  String get soundscapePageFailedMessage =>
      'Zatvori aplikaciju i ponovno je otvori.';

  @override
  String get soundscapePageLabel => 'ZVUKOVI';

  @override
  String get soundscapePlaybackChannel => 'Zvukovi';

  @override
  String get soundscapePlaybackTitle => 'Tvoji zvukovi sviraju';

  @override
  String get soundscapeSaveMixTitle => 'Spremi miks';

  @override
  String get soundscapeSaveMixMessage => 'Daj svom miksu ime.';

  @override
  String get soundscapeRenameMixTitle => 'Preimenuj miks';

  @override
  String get soundscapeRenameMixMessage => 'Daj ovom miksu novo ime.';

  @override
  String get soundscapeMixNameLabel => 'Ime';

  @override
  String get soundscapeMixNameSave => 'Spremi';

  @override
  String get soundscapeMixRename => 'Preimenuj';

  @override
  String get soundscapeMixDelete => 'Izbriši';

  @override
  String get soundscapeMixDeleted => 'Miks je izbrisan.';

  @override
  String get soundscapeUndo => 'Poništi';

  @override
  String get soundscapeMixNotDeleted => 'Brisanje miksa nije uspjelo.';

  @override
  String soundscapeMixesFull(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Imaš $count spremljenih mikseva. Izbriši jedan da spremiš drugi.',
      few: 'Imaš $count spremljena miksa. Izbriši jedan da spremiš drugi.',
      one: 'Imaš $count spremljeni miks. Izbriši ga da spremiš drugi.',
    );
    return '$_temp0';
  }

  @override
  String get soundscapeMixOptionsHint => 'Preimenuj ili izbriši';

  @override
  String get subscriptionPlanMonthly => 'Mjesečni';

  @override
  String get subscriptionPlanYearly => 'Godišnji';

  @override
  String get subscriptionPlanLifetime => 'Doživotni';

  @override
  String subscriptionPerMonth(String price) {
    return '$price/mj.';
  }

  @override
  String subscriptionPerYear(String price) {
    return '$price/god.';
  }

  @override
  String get subscriptionTitle => 'Nabavi GoodNight';

  @override
  String get subscriptionTitleTrial => 'Isprobaj GoodNight besplatno';

  @override
  String get subscriptionSubscribe => 'Pretplati se';

  @override
  String subscriptionTryFor(String price) {
    return 'Isprobaj za $price';
  }

  @override
  String subscriptionTermsMonthly(String price) {
    return '$price. Obnavlja se mjesečno do otkazivanja.';
  }

  @override
  String subscriptionTermsYearly(String price) {
    return '$price. Obnavlja se godišnje do otkazivanja.';
  }

  @override
  String subscriptionTermsTrialMonthly(String trial, String price) {
    return '$trial besplatno, zatim $price. Obnavlja se mjesečno do otkazivanja.';
  }

  @override
  String subscriptionTermsTrialYearly(String trial, String price) {
    return '$trial besplatno, zatim $price. Obnavlja se godišnje do otkazivanja.';
  }

  @override
  String subscriptionDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dana',
      few: '$count dana',
      one: '$count dan',
    );
    return '$_temp0';
  }

  @override
  String subscriptionWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tjedana',
      few: '$count tjedna',
      one: '$count tjedan',
    );
    return '$_temp0';
  }

  @override
  String subscriptionMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mjeseci',
      few: '$count mjeseca',
      one: '$count mjesec',
    );
    return '$_temp0';
  }

  @override
  String subscriptionYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count godina',
      few: '$count godine',
      one: '$count godina',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTrialChip(String trial) {
    return '$trial besplatno';
  }

  @override
  String get subscriptionNoTrial => 'bez probnog razdoblja';

  @override
  String get subscriptionToday => 'Danas';

  @override
  String get subscriptionTodayFree => 'Puni pristup, besplatno';

  @override
  String subscriptionDay(int day) {
    return 'Dan $day';
  }

  @override
  String get subscriptionReminderLine =>
      'Podsjetit ćemo te dva dana prije kraja';

  @override
  String get subscriptionCheckDate => 'Provjeri datum u Postavkama';

  @override
  String subscriptionChargeLine(String price) {
    return 'Naplata $price, osim ako otkažeš';
  }

  @override
  String subscriptionTodayPaid(String price) {
    return '$price, puni pristup';
  }

  @override
  String get subscriptionEveryMonth => 'Svaki mjesec';

  @override
  String get subscriptionEveryYear => 'Svake godine';

  @override
  String subscriptionRenewsLine(String price) {
    return 'Obnova $price, dok ne otkažeš';
  }

  @override
  String subscriptionNothingBefore(int day) {
    return 'Otkaži bilo kada. Ništa se ne naplaćuje prije $day. dana.';
  }

  @override
  String get subscriptionCancelInSettings => 'Otkaži bilo kada u Postavkama.';

  @override
  String subscriptionFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'besplatno probno razdoblje od $count dana',
      few: 'besplatno probno razdoblje od $count dana',
      one: 'besplatno probno razdoblje od $count dan',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'besplatno probno razdoblje od $count tjedana',
      few: 'besplatno probno razdoblje od $count tjedna',
      one: 'besplatno probno razdoblje od $count tjedan',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'besplatno probno razdoblje od $count mjeseci',
      few: 'besplatno probno razdoblje od $count mjeseca',
      one: 'besplatno probno razdoblje od $count mjesec',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'besplatno probno razdoblje od $count godina',
      few: 'besplatno probno razdoblje od $count godine',
      one: 'besplatno probno razdoblje od $count godinu',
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
    return 'Uz plan $trialPlan dolazi $trial. Plan $plan počinje danas po cijeni $price.';
  }

  @override
  String subscriptionWinBackElsewhere(
    String trialPlan,
    String length,
    String plan,
    String price,
  ) {
    return 'Uz plan $trialPlan dobivaš $length besplatno. Plan $plan počinje danas po cijeni $price.';
  }

  @override
  String get subscriptionShieldTitle => 'Bez naplate';

  @override
  String subscriptionShieldLine(int day) {
    return 'prije $day. dana';
  }

  @override
  String get subscriptionShieldCancelTitle => 'Otkaži';

  @override
  String get subscriptionShieldCancelLine => 'bilo kada';

  @override
  String subscriptionShieldRemind(int day, String price, int reminder) {
    return 'Besplatno do $day. dana, zatim $price, osim ako otkažeš. Podsjetit ćemo te $reminder. dana.';
  }

  @override
  String subscriptionShieldCheckDate(int day, String price) {
    return 'Besplatno do $day. dana, zatim $price, osim ako otkažeš. Provjeri datum u Postavkama.';
  }

  @override
  String subscriptionShieldFree(int day, String price) {
    return 'Besplatno do $day. dana, zatim $price, osim ako otkažeš.';
  }

  @override
  String subscriptionShieldMonthly(String price) {
    return '$price danas, zatim svaki mjesec dok ne otkažeš.';
  }

  @override
  String subscriptionShieldYearly(String price) {
    return '$price danas, zatim svake godine dok ne otkažeš.';
  }

  @override
  String get subscriptionNothingToRestore =>
      'Nije pronađena pretplata za vraćanje.';

  @override
  String get subscriptionNotEntitled =>
      'Kupnja je prošla, ali još nije aktivna. Pokušaj s Vrati.';

  @override
  String get subscriptionPending =>
      'Čeka se odobrenje. GoodNight se otvara čim bude odobreno.';

  @override
  String get subscriptionOffline =>
      'Nisi na mreži. Spoji se i pokušaj ponovno.';

  @override
  String get subscriptionStoreUnavailable =>
      'Kupnje nisu dostupne na ovom uređaju.';

  @override
  String get subscriptionPlanUnavailable =>
      'Ovaj plan trenutačno nije dostupan.';

  @override
  String get subscriptionAlreadyOwned => 'Već imaš ovaj plan. Pokušaj s Vrati.';

  @override
  String get subscriptionFailed => 'Nešto je pošlo po zlu. Pokušaj ponovno.';

  @override
  String get subscriptionFinishFailed =>
      'Dovršavanje nije uspjelo. Pokušaj ponovno.';

  @override
  String get subscriptionTryAgain => 'Pokušaj ponovno';

  @override
  String get subscriptionLastStep => 'Zadnji korak';

  @override
  String get subscriptionLoadFailedTitle => 'Učitavanje planova nije uspjelo';

  @override
  String get subscriptionLoadFailedMessage =>
      'Provjeri vezu i pokušaj ponovno.';

  @override
  String get subscriptionRestore => 'Vrati';

  @override
  String get subscriptionRestoring => 'Vraćanje…';

  @override
  String get subscriptionTerms => 'Uvjeti';

  @override
  String get subscriptionPrivacy => 'Privatnost';

  @override
  String get subscriptionReminderChannel => 'Podsjetnik o besplatnom razdoblju';

  @override
  String get subscriptionReminderChannelInfo =>
      'Obavijest dva dana prije kraja besplatnog razdoblja.';

  @override
  String get subscriptionReminderTitle =>
      'Tvoje besplatno razdoblje završava za dva dana';

  @override
  String get subscriptionReminderBody =>
      'Ništa se ne naplaćuje ako otkažeš danas.';

  @override
  String subscriptionRowTitle(String plan) {
    return 'GoodNight $plan';
  }

  @override
  String subscriptionEnds(String date) {
    return 'Završava $date';
  }

  @override
  String subscriptionFreeUntil(String date) {
    return 'Besplatno do $date';
  }

  @override
  String subscriptionFreeUntilThen(String date, String price) {
    return 'Besplatno do $date, zatim $price';
  }

  @override
  String subscriptionRenews(String date) {
    return 'Obnavlja se $date';
  }

  @override
  String subscriptionRenewsAt(String date, String price) {
    return 'Obnavlja se $date po cijeni $price';
  }

  @override
  String get subscriptionBillingIssue =>
      'Trgovina nije mogla naplatiti zadnju uplatu. Ažuriraj plaćanje u odjeljku Upravljaj pretplatom.';

  @override
  String get subscriptionManageFailed =>
      'Otvaranje pretplata u trgovini nije uspjelo.';

  @override
  String get subscriptionSection => 'Pretplata';

  @override
  String get subscriptionManage => 'Upravljaj pretplatom';

  @override
  String get subscriptionDeleteTitle => 'Imaš aktivnu pretplatu';

  @override
  String get subscriptionDeleteMessage =>
      'Brisanje računa ne otkazuje pretplatu. Trgovina nastavlja s naplatom dok je tamo ne otkažeš.';

  @override
  String get subscriptionDeleteContinue => 'Nastavi s brisanjem';

  @override
  String subscriptionStartFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Započni $count besplatnih dana',
      few: 'Započni $count besplatna dana',
      one: 'Započni $count besplatni dan',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Započni $count besplatnih tjedana',
      few: 'Započni $count besplatna tjedna',
      one: 'Započni $count besplatni tjedan',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Započni $count besplatnih mjeseci',
      few: 'Započni $count besplatna mjeseca',
      one: 'Započni $count besplatni mjesec',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Započni $count besplatnih godina',
      few: 'Započni $count besplatne godine',
      one: 'Započni $count besplatnu godinu',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Puni pristup, besplatno $count dana',
      few: 'Puni pristup, besplatno $count dana',
      one: 'Puni pristup, besplatno $count dan',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Puni pristup, besplatno $count tjedana',
      few: 'Puni pristup, besplatno $count tjedna',
      one: 'Puni pristup, besplatno $count tjedan',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Puni pristup, besplatno $count mjeseci',
      few: 'Puni pristup, besplatno $count mjeseca',
      one: 'Puni pristup, besplatno $count mjesec',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Puni pristup, besplatno $count godina',
      few: 'Puni pristup, besplatno $count godine',
      one: 'Puni pristup, besplatno $count godinu',
    );
    return '$_temp0';
  }

  @override
  String subscriptionWinBackChip(String length) {
    return 'Opet si tu · $length besplatno';
  }

  @override
  String subscriptionNothingBeforeDate(String date) {
    return 'Otkaži bilo kada. Do $date ništa se ne naplaćuje.';
  }

  @override
  String subscriptionShieldLineDate(String date) {
    return 'prije $date';
  }

  @override
  String subscriptionShieldRemindDate(
    String date,
    String price,
    String reminder,
  ) {
    return 'Besplatno do $date, zatim $price, osim ako otkažeš. Dana $reminder šaljemo ti podsjetnik.';
  }

  @override
  String subscriptionShieldCheckSettingsDate(String date, String price) {
    return 'Besplatno do $date, zatim $price, osim ako otkažeš. Provjeri datum u Postavkama.';
  }

  @override
  String subscriptionShieldFreeDate(String date, String price) {
    return 'Besplatno do $date, zatim $price, osim ako otkažeš.';
  }

  @override
  String sunUpSince(String time) {
    return 'Sunce je izašlo u $time.';
  }

  @override
  String sunUpSinceAbout(String time) {
    return 'Sunce je izašlo oko $time.';
  }

  @override
  String sunSunriseAt(String time) {
    return 'Izlazak sunca u $time.';
  }

  @override
  String sunSunriseAtAbout(String time) {
    return 'Izlazak sunca oko $time.';
  }

  @override
  String get sunDaylightNow =>
      'Deset minuta dnevnog svjetla sada pomaže ti da večeras bolje spavaš.';

  @override
  String get sunDaylightSoon =>
      'Deset minuta dnevnog svjetla ubrzo nakon toga pomaže ti da večeras bolje spavaš.';

  @override
  String get sunSection => 'Sunce i nebo';

  @override
  String get sunEstimated => 'Vremena sunca su procijenjena.';

  @override
  String get sunAllowLocationMessage =>
      'Dopusti lokaciju za izlazak i zalazak sunca baš na tvom mjestu.';

  @override
  String get sunAllowLocation => 'Dopusti lokaciju';

  @override
  String get sunTimes => 'Izlazak i zalazak';

  @override
  String get sunNotKnownYet => 'Još nije poznato';

  @override
  String get sunUpAllDay => 'Sunce cijeli dan';

  @override
  String get sunDownAllDay => 'Bez sunca cijeli dan';

  @override
  String sunAllDayFromTimeZone(String times) {
    return '$times, prema tvojoj vremenskoj zoni';
  }

  @override
  String sunTimesFromTimeZone(String sunrise, String sunset) {
    return 'Oko $sunrise i $sunset, prema tvojoj vremenskoj zoni';
  }

  @override
  String get sunFromLocation => 'Prema tvojoj lokaciji';

  @override
  String sunTimesValue(String sunrise, String sunset) {
    return '$sunrise · $sunset';
  }

  @override
  String get tonightGoodMorning => 'Dobro jutro';

  @override
  String get tonightGoodAfternoon => 'Dobar dan';

  @override
  String get tonightGoodEvening => 'Dobra večer';

  @override
  String get tonightCheckIn => 'Kakva je bila noć?';

  @override
  String get tonightSeeNight => 'Prikaži moju noć';

  @override
  String get tonightStartSleep => 'Počni spavati';

  @override
  String tonightSourceAppleWatch(String source) {
    return 'Apple Watch · izvor: $source';
  }

  @override
  String tonightSourceWatch(String source) {
    return 'Tvoj sat · izvor: $source';
  }

  @override
  String get tonightTitle => 'Večeras';

  @override
  String tonightLastNightScore(int score) {
    return 'Prošla noć $score';
  }

  @override
  String get tonightAllowMicrophone => 'Dopusti mikrofon';

  @override
  String tonightNoPhoneWatch(String link) {
    return 'Tvoje noći dolaze sa sata. $link i mjeri i telefonom.';
  }

  @override
  String tonightNoPhoneJournal(String link) {
    return 'Tvoje noći dolaze iz Dnevnika. $link i mjeri telefonom.';
  }

  @override
  String get tonightLastNight => 'Prošla noć';

  @override
  String tonightTimeRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get tonightAsleep => 'sna';

  @override
  String get tonightInBed => 'u krevetu';

  @override
  String get tonightToFallAsleep => 'do usnivanja';

  @override
  String get tonightEstimated => 'Procjena s telefona';

  @override
  String get tonightTargetsSaveFailed =>
      'Spremanje tvojih ciljeva spavanja nije uspjelo.';

  @override
  String get tonightBedSheetTitle => 'Lijeganje';

  @override
  String tonightBedOutOfRange(String earliest, String latest) {
    return 'Lijeganje mora biti između $earliest i $latest.';
  }

  @override
  String get tonightSave => 'Spremi';

  @override
  String get trackedNightWakeUpBy => 'Buđenje do';

  @override
  String trackedNightWakeUpByTime(String time) {
    return 'Buđenje do $time';
  }

  @override
  String get trackedNightAlarmOff => 'Isključen';

  @override
  String get trackedNightAlarmTonight => 'Alarm večeras';

  @override
  String get trackedNightWindowOff => 'Isklj.';

  @override
  String trackedNightAlarmTooLate(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Može zvoniti najviše $hours sati nakon početka.',
      few: 'Može zvoniti najviše $hours sata nakon početka.',
      one: 'Može zvoniti najviše $hours sat nakon početka.',
    );
    return '$_temp0';
  }

  @override
  String trackedNightSmartWindow(String from, String wake) {
    return 'Između $from i $wake, u tvom najlakšem trenutku.';
  }

  @override
  String get trackedNightAlarmNotificationsOff =>
      'Obavijesti su isključene: Odgodi i Zaustavi samo u aplikaciji.';

  @override
  String get trackedNightNoAlarmTonight =>
      'Večeras bez alarma. Ujutro sam završi noć.';

  @override
  String get trackedNightWakeSheetMessage =>
      'Pametno buđenje može zazvoniti ranije, nikad kasnije.';

  @override
  String trackedNightWakeTooLate(int hours, String latest) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other:
          'Može zvoniti najviše $hours sati nakon početka. Sada najkasnije u $latest.',
      few:
          'Može zvoniti najviše $hours sata nakon početka. Sada najkasnije u $latest.',
      one:
          'Može zvoniti najviše $hours sat nakon početka. Sada najkasnije u $latest.',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightSave => 'Spremi';

  @override
  String get trackedNightCheckInOpenFailedTitle =>
      'Otvaranje noći nije uspjelo';

  @override
  String get trackedNightCheckInOpenFailedMessage =>
      'Vrati se i pokušaj ponovno.';

  @override
  String get trackedNightBack => 'Natrag';

  @override
  String get trackedNightFinishFailed =>
      'Završavanje noći nije uspjelo. Pokušaj ponovno.';

  @override
  String get trackedNightFinishFailedLater =>
      'Završavanje noći nije uspjelo. Pokušaj ponovno ili se vrati: noć će se završiti kad sljedeći put otvoriš GoodNight.';

  @override
  String get trackedNightBackToTonight => 'Natrag na Večeras';

  @override
  String get trackedNightGoodMorning => 'Dobro jutro';

  @override
  String get trackedNightHowDoYouFeel => 'Kako se osjećaš?';

  @override
  String trackedNightCheckInNight(String night, String start, String end) {
    return '$night · $start – $end';
  }

  @override
  String get trackedNightNoteLabel => 'Bilješka';

  @override
  String get trackedNightNoteHint => 'Nešto o noći? (neobavezno)';

  @override
  String get trackedNightSeeMyNight => 'Prikaži moju noć';

  @override
  String get trackedNightTagsTonight => 'Večeras';

  @override
  String trackedNightTagsHealthSource(String store) {
    return 'Treninzi i koraci dolaze iz aplikacije $store.';
  }

  @override
  String get trackedNightTagsTitle => 'Oznake';

  @override
  String get trackedNightTagsEdit => 'Uredi';

  @override
  String get trackedNightTagsNone => 'Nema oznaka za ovu noć.';

  @override
  String trackedNightWorkoutAt(String time) {
    return 'Trening $time';
  }

  @override
  String trackedNightWorkoutFrom(String time, String store) {
    return 'Trening u $time stigao je iz aplikacije $store.';
  }

  @override
  String get trackedNightDone => 'Gotovo';

  @override
  String get trackedNightDeleteFailed =>
      'Brisanje noći nije uspjelo. Pokušaj ponovno.';

  @override
  String get trackedNightAnswerSaveFailed =>
      'Spremanje odgovora nije uspjelo. Pokušaj ponovno.';

  @override
  String get trackedNightTagsSaveFailed =>
      'Spremanje oznaka nije uspjelo. Pokušaj ponovno.';

  @override
  String get trackedNightGoneTitle => 'Ove noći više nema';

  @override
  String get trackedNightGoneMessage => 'Možda je izbrisana.';

  @override
  String trackedNightStoppedPartial(String time) {
    return 'Zaustavljeno u $time · djelomična noć';
  }

  @override
  String get trackedNightWhy => 'Zašto';

  @override
  String get trackedNightSources => 'Izvori';

  @override
  String get trackedNightHowWeMeasure => 'Kako mjerimo';

  @override
  String trackedNightInterruptedBanner(String time) {
    return 'GoodNight se zaustavio u $time, pa ostatak noći nije izmjeren. Ovo je ono što je zabilježio.';
  }

  @override
  String get trackedNightNoMovementTitle => 'Nije osjećen nikakav pokret';

  @override
  String get trackedNightNoMovementMessage =>
      'Večeras stavi telefon na madrac kraj jastuka, zaslonom prema dolje.';

  @override
  String get trackedNightStages => 'Faze';

  @override
  String trackedNightMeasuredSpan(String start, String end) {
    return 'Izmjereno $start – $end';
  }

  @override
  String trackedNightInBed(String duration) {
    return '$duration u krevetu';
  }

  @override
  String get trackedNightFeltAwful => 'Osjećaj: užasno';

  @override
  String get trackedNightFeltPoor => 'Osjećaj: loše';

  @override
  String get trackedNightFeltOkay => 'Osjećaj: u redu';

  @override
  String get trackedNightFeltGood => 'Osjećaj: dobro';

  @override
  String get trackedNightFeltGreat => 'Osjećaj: odlično';

  @override
  String get trackedNightDeleteNight => 'Izbriši noć';

  @override
  String trackedNightAsleepUntil(String time) {
    return 'San do $time';
  }

  @override
  String get trackedNightTimeAsleep => 'Vrijeme sna';

  @override
  String get trackedNightFellAsleepIn => 'Usnivanje';

  @override
  String get trackedNightNotRecorded => 'Nije zabilježeno';

  @override
  String get trackedNightNeverSettled => 'Bez sna';

  @override
  String get trackedNightEfficiency => 'Učinkovitost';

  @override
  String trackedNightEfficiencyValue(int percent) {
    return '$percent %';
  }

  @override
  String get trackedNightWokeUp => 'Buđenja';

  @override
  String trackedNightAwakenings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count puta',
      few: '$count puta',
      one: '$count put',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightLowestHeartRate => 'Najniži puls';

  @override
  String trackedNightHeartRateValue(int rate) {
    return '$rate otk./min';
  }

  @override
  String get trackedNightHeartRateVariability => 'Varijabilnost pulsa';

  @override
  String trackedNightHrvValue(int milliseconds) {
    return '$milliseconds ms';
  }

  @override
  String get trackedNightHowWeMeasureMessage => 'Faze s telefona su procjene.';

  @override
  String get trackedNightGotIt => 'Jasno';

  @override
  String get trackedNightMovementTitle => 'Pokret';

  @override
  String get trackedNightMovementBody =>
      'Na madracu telefon osjeti kad se okrećeš. Duža razdoblja mirovanja računaju se kao lagani ili duboki san.';

  @override
  String get trackedNightSoundTitle => 'Zvuk';

  @override
  String get trackedNightSoundBody => 'Mikrofon čuje koliko je glasno u sobi.';

  @override
  String get trackedNightEstimateTitle => 'Procjena, a ne dijagnoza';

  @override
  String get trackedNightEstimateBody =>
      'Telefon ne može vidjeti REM san. Sat sa senzorom pulsa mjeri preciznije.';

  @override
  String trackedNightSourcesMessage(String watch, String store) {
    return 'Ovu noć izmjerio je $watch. GoodNight ju je učitao iz aplikacije $store.';
  }

  @override
  String trackedNightSourcesStages(String watch) {
    return 'S uređaja $watch, koji mjeri pomoću pulsa.';
  }

  @override
  String trackedNightSourcesTimesOnly(String watch) {
    return '$watch je dao vremena sna, bez faza.';
  }

  @override
  String get trackedNightSourcesHeartRateTitle => 'Puls';

  @override
  String trackedNightSourcesHeartRate(String watch, String store) {
    return 'S uređaja $watch, učitano iz aplikacije $store.';
  }

  @override
  String get trackedNightSourcesSoundsTitle => 'Zvukovi';

  @override
  String get trackedNightSourcesSoundsPhone => 'S telefona na tvom krevetu.';

  @override
  String get trackedNightSourcesSoundsNone =>
      'Za hrkanje i govor započni noć na kartici Večeras, s telefonom na krevetu.';

  @override
  String get trackedNightSourcePhoneLowSignal =>
      'Telefon · samo vremena, bez faza';

  @override
  String get trackedNightSourcePhoneTimes => 'Telefon · samo vremena';

  @override
  String get trackedNightSourcePhoneStages => 'Telefon · procijenjene faze';

  @override
  String get trackedNightSourceManual => 'Ručno · samo vremena';

  @override
  String trackedNightSourceHealthTimes(String store) {
    return '$store · samo vremena';
  }

  @override
  String trackedNightSourceWatch(String watch, String store) {
    return '$watch · izvor: $store';
  }

  @override
  String trackedNightSourceWatchTimes(String watch, String store) {
    return '$watch · izvor: $store · samo vremena';
  }

  @override
  String trackedNightTitle(String weekday) {
    return 'Noć, $weekday';
  }

  @override
  String trackedNightOlderTitle(String weekday, String date) {
    return '$weekday, $date';
  }

  @override
  String get trackedNightScorePartial => 'Djelomično';

  @override
  String get trackedNightScorePoor => 'Loše';

  @override
  String get trackedNightScoreFair => 'Osrednje';

  @override
  String get trackedNightScoreGood => 'Dobro';

  @override
  String get trackedNightScoreGreat => 'Odlično';

  @override
  String get trackedNightScoreTooShort => 'Prekratko';

  @override
  String get trackedNightMicrophoneDenied =>
      'Uključi mikrofon u Postavkama da izmjeriš noć.';

  @override
  String get trackedNightAlarmUnsupported =>
      'Ovaj telefon ne može postaviti alarm. Isključi ga za večeras.';

  @override
  String get trackedNightStartFailed =>
      'Pokretanje noći nije uspjelo. Pokušaj ponovno.';

  @override
  String get trackedNightNotificationsOffTitle => 'Obavijesti su isključene';

  @override
  String get trackedNightNotificationsOffMessage =>
      'Alarm će i dalje zvoniti, ali zaključani telefon neće prikazati Odgodi ni Zaustavi. Uključi obavijesti da ga zaustaviš sa zaključanog zaslona.';

  @override
  String get trackedNightTurnOn => 'Uključi';

  @override
  String get trackedNightStartAnyway => 'Ipak počni';

  @override
  String get trackedNightSetupTitle => 'Prije spavanja';

  @override
  String get trackedNightPlacementTitle => 'Telefon na madrac';

  @override
  String get trackedNightPlacementMessage =>
      'Kraj jastuka, zaslonom prema dolje. Osjeća tvoje pokrete i čuje sobu.';

  @override
  String get trackedNightCharging => 'Puni se. Sve je spremno za noć.';

  @override
  String get trackedNightPlugInTitle => 'Priključi punjač';

  @override
  String get trackedNightPlugInMessage =>
      'Mjerenje cijele noći troši puno baterije.';

  @override
  String get trackedNightStart => 'Počni';

  @override
  String get trackedNightShortTitle => 'Prekratko';

  @override
  String trackedNightShortMessage(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minuta je prekratko za mjerenje noći. Odbaciti je?',
      few: '$minutes minute je prekratko za mjerenje noći. Odbaciti je?',
      one: '$minutes minuta je prekratko za mjerenje noći. Odbaciti je?',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightDiscard => 'Odbaci';

  @override
  String get trackedNightKeepIt => 'Zadrži';

  @override
  String get trackedNightDiscardFailed => 'Odbacivanje noći nije uspjelo.';

  @override
  String trackedNightNotKept(String day) {
    return 'Nije zadržano: za $day već imaš noć';
  }

  @override
  String get trackedNightNoAlarm => 'Bez alarma';

  @override
  String trackedNightSmartFrom(String time) {
    return 'Pametno od $time';
  }

  @override
  String trackedNightRingsAgainAt(String time) {
    return 'Ponovno zvoni u $time';
  }

  @override
  String trackedNightWakeUpByRangAt(String wake, String rang) {
    return 'Buđenje do $wake · zazvonio u $rang';
  }

  @override
  String trackedNightRangAt(String time) {
    return 'zazvonio u $time';
  }

  @override
  String get trackedNightSnoozed => 'Odgođeno';

  @override
  String trackedNightSnooze(String duration) {
    return 'Odgodi $duration';
  }

  @override
  String get trackedNightNoSnoozesLeft => 'Nema više odgoda';

  @override
  String get trackedNightHoldToStop => 'Drži za zaustavljanje';
}
