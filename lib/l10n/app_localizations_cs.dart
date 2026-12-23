// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Czech (`cs`).
class AppLocalizationsCs extends AppLocalizations {
  AppLocalizationsCs([String locale = 'cs']) : super(locale);

  @override
  String get accountDeleteRemovesData => 'Tvoje data v aplikaci';

  @override
  String accountDeleteRemovesSignIn(String email) {
    return 'Tvoje přihlášení ($email)';
  }

  @override
  String get accountDeleteSubscriptionNote =>
      'Tím se předplatné nezruší: platby běží přes obchod s aplikacemi, dokud ho tam nezrušíš.';

  @override
  String get accountDeleteTitle => 'Smazat účet';

  @override
  String get accountDeleteGuestTitle => 'Smazat moje data';

  @override
  String get accountDeleteIntro =>
      'Tímto se z našich serverů trvale a hned smaže:';

  @override
  String get accountDeleteAfter => 'Proběhne odhlášení. Nelze to vrátit.';

  @override
  String get accountDeleteAlmostDone =>
      'Skoro hotovo: data jsou smazaná, ale přihlášení ještě ne. Zkus to znovu a dokonči to.';

  @override
  String get accountDeleteFinish => 'Zkusit znovu';

  @override
  String get accountDeleteConfirmTitle => 'Smazat vše?';

  @override
  String get accountDeleteConfirmBody => 'Tvoje data budou nadobro pryč.';

  @override
  String get accountDeleteConfirmAppleBody =>
      'Tvoje data budou nadobro pryč. Potvrď to přihlášením přes Apple.';

  @override
  String get accountDeleteConfirm => 'Smazat';

  @override
  String get accountDeleteSignInTitle => 'Potvrď, že jsi to ty';

  @override
  String get accountDeletePasswordBody => 'Zadej heslo a smaž svůj účet.';

  @override
  String get accountDeleteSignInBody => 'Pro smazání účtu se znovu přihlas.';

  @override
  String get accountDeleteSignInGoogleBody =>
      'Pro smazání účtu se znovu přihlas přes Google.';

  @override
  String get accountDeleteSignInAppleBody =>
      'Pro smazání účtu se znovu přihlas přes Apple.';

  @override
  String get accountDeleteSignInOr => 'nebo';

  @override
  String get accountDeleteUnavailable =>
      'Mazání účtů zatím není dostupné, takže se nic nesmazalo.';

  @override
  String get accountDeleteOffline =>
      'Jsi offline, takže se nic nesmazalo. Připoj se k internetu a zkus to znovu.';

  @override
  String get accountDeletePasswordWrong => 'Nesprávné heslo';

  @override
  String get accountDeleteOtherAccount =>
      'To je jiný účet. Přihlas se tím, který používáš tady.';

  @override
  String get accountDeleteTooManyRequests =>
      'Příliš mnoho pokusů. Zkus to později';

  @override
  String get accountDeleteFailed => 'Data se nepodařilo smazat. Zkus to znovu';

  @override
  String get accountPrivacyTitle => 'Soukromí';

  @override
  String get accountPrivacyShareUsage => 'Sdílet údaje o používání';

  @override
  String get accountPrivacyShareUsageInfo =>
      'Používání, hlášení pádů a výsledky nocí';

  @override
  String get accountPrivacyPolicy => 'Zásady ochrany soukromí';

  @override
  String get accountPrivacySaveFailed =>
      'Volbu se nepodařilo uložit. Zkus to znovu';

  @override
  String get accountDeleteAlmostDoneTitle => 'Skoro hotovo';

  @override
  String get accountDeleteAlmostDoneBody =>
      'data jsou smazaná, ale přihlášení ještě ne. Zkus to znovu a dokonči to.';

  @override
  String get accountKeepNightsTitle => 'Uchovej své noci';

  @override
  String get accountKeepNightsMessage =>
      'Účet uchová tvé noci, když změníš telefon.';

  @override
  String get accountDeletedTitle => 'Účet smazán';

  @override
  String get accountDeletedMessage =>
      'Tvoje noci jsou pryč z tohoto telefonu i z našeho serveru.';

  @override
  String get accountDeletedStartAgain => 'Začít znovu';

  @override
  String get accountSettingsTitle => 'Nastavení';

  @override
  String get accountSettingsAccount => 'Účet';

  @override
  String get accountSettingsHelp => 'Nápověda';

  @override
  String get accountSettingsHelpFeedback => 'Nápověda a zpětná vazba';

  @override
  String get accountSettingsDataPrivacy => 'Data a soukromí';

  @override
  String get accountCreate => 'Vytvořit účet';

  @override
  String get accountCreateInfo => 'Uchovej noci i po změně telefonu';

  @override
  String get accountSignIn => 'Přihlásit se';

  @override
  String get accountSignedIn => 'Přihlášeno';

  @override
  String get accountSignOut => 'Odhlásit se';

  @override
  String get accountMethodEmail => 'E-mail';

  @override
  String get accountShareAnalytics => 'Sdílet analytiku používání';

  @override
  String get accountShareAnalyticsInfoAppleHealth =>
      'Nikdy hodnoty z Apple Health ani nahrávky';

  @override
  String get accountShareAnalyticsInfoHealthConnect =>
      'Nikdy hodnoty z Health Connect ani nahrávky';

  @override
  String get alarmNotificationTitle => 'Dobré ráno';

  @override
  String get alarmNotificationSnooze => 'Odložit';

  @override
  String get alarmNotificationStop => 'Vypnout';

  @override
  String get alarmChannel => 'Budík';

  @override
  String get alarmSettingsUnreadable =>
      'Nastavení budíku se nepodařilo načíst. Zobrazujeme výchozí.';

  @override
  String get alarmSettingsNotSaved => 'Nastavení budíku se nepodařilo uložit.';

  @override
  String get alarmSection => 'Budík';

  @override
  String get alarmNotificationsOffLead => 'Oznámení jsou vypnutá:';

  @override
  String get alarmNotificationsOffMessage =>
      'Odložit a Vypnout jen v aplikaci.';

  @override
  String get alarmTurnOn => 'Zapnout';

  @override
  String get alarmSmartWindow => 'Okno buzení';

  @override
  String get alarmSmartWindowOff => 'Zvoní v čase vstávání';

  @override
  String get alarmSmartWindowOn => 'Odtud začíná příprava na noc';

  @override
  String get alarmSmartWindowMessage =>
      'Tady každou noc začíná příprava na noc.';

  @override
  String get alarmSnooze => 'Odložení';

  @override
  String get alarmSnoozeMessage => 'Za jak dlouho zazvoní znovu.';

  @override
  String get alarmSnoozeLimit => 'Limit odložení';

  @override
  String get alarmSnoozeLimitMessage =>
      'Po posledním odložení nabídne budík jen Vypnout.';

  @override
  String get alarmOff => 'Vyp.';

  @override
  String get alarmNoLimit => 'Bez limitu';

  @override
  String alarmSnoozes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count odložení',
      few: '$count odložení',
      one: '1 odložení',
    );
    return '$_temp0';
  }

  @override
  String get announcementsChannelName => 'Novinky z GoodNight';

  @override
  String get announcementsChannelDescription => 'Nové zvuky, funkce a tipy.';

  @override
  String get appTitle => 'GoodNight';

  @override
  String get appStartFailedTitle => 'Nelze spustit';

  @override
  String get appStartFailedMessage => 'Zkontroluj připojení a zkus to znovu.';

  @override
  String get appTryAgain => 'Zkusit znovu';

  @override
  String get authSignIn => 'Přihlásit se';

  @override
  String get authSignUp => 'Vytvořit účet';

  @override
  String get authSignInWithEmail => 'Přihlásit se e-mailem';

  @override
  String get authEmail => 'E-mail';

  @override
  String get authPassword => 'Heslo';

  @override
  String get authForgotPassword => 'Zapomenuté heslo?';

  @override
  String get authSwitchToSignUp => 'Nemáš účet? Vytvoř si ho';

  @override
  String get authSwitchToSignIn => 'Už máš účet? Přihlas se';

  @override
  String get authContinueWithGoogle => 'Pokračovat přes Google';

  @override
  String get authContinueWithApple => 'Pokračovat přes Apple';

  @override
  String get authUseEmail => 'Použít e-mail';

  @override
  String get authOtherOptions => 'Další možnosti';

  @override
  String get authContinueAsGuest => 'Pokračovat jako host';

  @override
  String get authSigningIn => 'Přihlašování…';

  @override
  String authTerms(String terms, String privacy) {
    return 'Pokračováním souhlasíš s $terms a $privacy.';
  }

  @override
  String get authTermsLink => 'Podmínkami';

  @override
  String get authPrivacyLink => 'Zásadami ochrany soukromí';

  @override
  String get authInvalidEmail => 'Zadej platný e-mail';

  @override
  String get authShortPassword => 'Použij aspoň 6 znaků';

  @override
  String get authResetSent => 'E-mail pro obnovení hesla odeslán';

  @override
  String get authSignInFailed => 'Přihlášení se nedokončilo. Zkus to znovu.';

  @override
  String get authLinkFailed => 'Přihlášení se nezdařilo. Zkus to znovu.';

  @override
  String get authNotNow => 'Teď ne';

  @override
  String get authReplaceGuestTitle => 'Použít stávající účet?';

  @override
  String get authReplaceGuestBody =>
      'Tvoje noci v tomto telefonu zůstanou. Od teď platí nastavení účtu.';

  @override
  String get authReplaceGuestConfirm => 'Použít stávající účet';

  @override
  String get authVerifyEmailTitle => 'Zkontroluj e-mail';

  @override
  String get authVerifyEmailBody =>
      'Klepni na odkaz, který jsme poslali, a dokonči vytvoření účtu. Jakmile se potvrdí, pokračujeme.';

  @override
  String get authSentTo => 'Odesláno na';

  @override
  String get authWaitingForVerification => 'Čekáme na potvrzení…';

  @override
  String get authResendEmail => 'Poslat znovu';

  @override
  String authResendIn(String seconds) {
    return 'Znovu za $seconds s';
  }

  @override
  String get authEmailSent => 'E-mail odeslán';

  @override
  String get authUseAnotherAccount => 'Použít jiný e-mail';

  @override
  String get authChangeEmailTitle => 'Změnit e-mail';

  @override
  String get authChangeEmailBody =>
      'Pošleme nový odkaz. Tvoje data zůstanou u tohoto účtu.';

  @override
  String get authNewEmail => 'Nový e-mail';

  @override
  String get authSendLink => 'Poslat odkaz';

  @override
  String get authSignOutInstead => 'Raději se odhlásit';

  @override
  String get authVerificationFailed => 'Něco se pokazilo. Zkus to znovu.';

  @override
  String get authTooManyEmails => 'Před dalším e-mailem chvíli počkej.';

  @override
  String get authErrorWrongCredentials => 'Nesprávný e-mail nebo heslo';

  @override
  String get authErrorEmailInUse => 'Tento e-mail už je registrovaný';

  @override
  String get authErrorWeakPassword => 'Heslo je příliš slabé';

  @override
  String get authErrorInvalidEmail => 'Neplatná e-mailová adresa';

  @override
  String get authErrorRecentLogin => 'Pro pokračování se znovu přihlas';

  @override
  String get authErrorSignIn => 'Přihlášení se nezdařilo. Zkus to znovu';

  @override
  String get authErrorGeneric => 'Něco se pokazilo. Zkus to znovu';

  @override
  String get authSignInWithApple => 'Přihlásit se přes Apple';

  @override
  String get authEmailHint => 'ty@example.com';

  @override
  String get authPasswordHint => 'Aspoň 6 znaků';

  @override
  String get authOrWithEmail => 'nebo e-mailem';

  @override
  String get backupNotYet => 'Zatím nezálohováno';

  @override
  String get backupJustNow => 'Záloha · právě teď';

  @override
  String backupMinutesAgo(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Záloha · před $minutes min',
      few: 'Záloha · před $minutes min',
      one: 'Záloha · před 1 min',
    );
    return '$_temp0';
  }

  @override
  String backupHoursAgo(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Záloha · před $hours h',
      few: 'Záloha · před $hours h',
      one: 'Záloha · před 1 h',
    );
    return '$_temp0';
  }

  @override
  String get backupYesterday => 'Záloha · včera';

  @override
  String backupDaysAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Záloha · před $days dny',
      few: 'Záloha · před $days dny',
      one: 'Záloha · před 1 dnem',
    );
    return '$_temp0';
  }

  @override
  String get backupExport => 'Exportovat moje noci';

  @override
  String get backupExportInfo => 'Souhrn každé noci jako CSV a JSON';

  @override
  String get backupDeleteAll => 'Smazat všechny noci';

  @override
  String get backupDeleteAllTitle => 'Smazat všechny noci?';

  @override
  String get backupDeleteAllMessage =>
      'Zmizí každá noc, nahrávka i záznam, v tomto telefonu i na našem serveru. Účet a nastavení zůstanou.';

  @override
  String get backupDeleteAllFailed =>
      'Všechny noci se nepodařilo smazat. Zkus to znovu.';

  @override
  String get backupExportFailed =>
      'Noci se nepodařilo exportovat. Zkus to znovu.';

  @override
  String get backupDeletedAll => 'Všechny noci smazány';

  @override
  String get captureNotificationChannel => 'Noc';

  @override
  String get captureNotificationTitle => 'Sledujeme tvou noc';

  @override
  String get captureMicrophoneOff => 'Mikrofon je vypnutý.';

  @override
  String get captureMicrophoneOffMessage => 'Bez něj nelze noc změřit.';

  @override
  String get captureAllowMicrophone => 'Povolit mikrofon';

  @override
  String get commonCancel => 'Zrušit';

  @override
  String get commonRetry => 'Znovu';

  @override
  String get coreStageAwake => 'Bdění';

  @override
  String get coreStageRem => 'REM';

  @override
  String get coreStageLight => 'Lehký';

  @override
  String get coreStageDeep => 'Hluboký';

  @override
  String coreStageDuration(String stage, String duration) {
    return '$stage $duration';
  }

  @override
  String coreStagesLabel(String summary) {
    return 'Fáze spánku: $summary';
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
  String get coreSoundSnoring => 'Chrápání';

  @override
  String get coreSoundCough => 'Kašel';

  @override
  String get coreSoundTalking => 'Mluvení';

  @override
  String get coreSoundNoise => 'Hluk';

  @override
  String coreSoundHeard(String sound) {
    return '$sound, zachyceno';
  }

  @override
  String get coreBed => 'Spánek';

  @override
  String get coreWake => 'Vstávání';

  @override
  String coreNightTime(String name, String time) {
    return '$name $time';
  }

  @override
  String coreNightTimeNote(String name, String time, String note) {
    return '$name $time, $note';
  }

  @override
  String get coreHoldLabel => 'Podrž a ukonči noc';

  @override
  String get coreHoldHint => 'Podrž a ukonči';

  @override
  String get coreHoldDone => 'Dobré ráno';

  @override
  String get coreHoldKeep => 'Drž dál…';

  @override
  String get coreClipDelete => 'Smazat';

  @override
  String coreClipPlayed(String position, String length) {
    return 'Přehráno $position z $length';
  }

  @override
  String get coreClipPrevious => 'Předchozí nahrávka';

  @override
  String get coreClipNext => 'Další nahrávka';

  @override
  String get corePause => 'Pozastavit';

  @override
  String get corePlay => 'Přehrát';

  @override
  String get coreClose => 'Zavřít';

  @override
  String get coreBack => 'Zpět';

  @override
  String get coreSettings => 'Nastavení';

  @override
  String get coreTurnOn => 'Zapnout';

  @override
  String get corePlacementLabel =>
      'Telefon na matraci u polštáře, displejem dolů';

  @override
  String get coreTabTonight => 'Dnes';

  @override
  String get coreTabJournal => 'Deník';

  @override
  String get coreTabInsights => 'Přehledy';

  @override
  String get coreTabSounds => 'Zvuky';

  @override
  String get coreScoreNone => 'Bez skóre.';

  @override
  String coreScoreNoneReason(String reason) {
    return 'Bez skóre. $reason';
  }

  @override
  String coreScore(int score) {
    return 'Skóre $score';
  }

  @override
  String coreScoreWord(int score, String word) {
    return 'Skóre $score, $word';
  }

  @override
  String get coreSounds => 'Zvuky';

  @override
  String get coreSoundsNone => 'Zvuky: žádné';

  @override
  String coreSoundsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zvuky: $count během noci',
      few: 'Zvuky: $count během noci',
      one: 'Zvuky: 1 během noci',
    );
    return '$_temp0';
  }

  @override
  String get corePlayMusic => 'Pustit hudbu';

  @override
  String get coreMuteMusic => 'Ztlumit hudbu';

  @override
  String coreProgressSteps(int done, int steps) {
    return '$done z $steps';
  }

  @override
  String get coreMetricNoValue => 'bez hodnoty';

  @override
  String get coreMetricBetter => 'lépe';

  @override
  String get coreMetricWorse => 'hůře';

  @override
  String get coreHours => 'Hodiny';

  @override
  String get coreMinutes => 'Minuty';

  @override
  String get coreHoursUnit => 'h';

  @override
  String get coreMinutesUnit => 'min';

  @override
  String get coreAmPm => 'AM nebo PM';

  @override
  String get coreMoodAwful => 'Hrozně';

  @override
  String get coreMoodPoor => 'Špatně';

  @override
  String get coreMoodOkay => 'Ujde to';

  @override
  String get coreMoodGood => 'Dobře';

  @override
  String get coreMoodGreat => 'Skvěle';

  @override
  String get coreMoodLabel => 'Jak se cítíš';

  @override
  String coreTimeRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get coreDeleteNightTitle => 'Smazat tuto noc?';

  @override
  String coreDeleteNightMessage(String day, String times) {
    return '$day, $times. Nepůjde ji vrátit.';
  }

  @override
  String get coreDeleteNight => 'Smazat noc';

  @override
  String get coreKeepIt => 'Ponechat';

  @override
  String coreSunsetAt(String time) {
    return 'západ $time';
  }

  @override
  String coreSunriseAt(String time) {
    return 'východ $time';
  }

  @override
  String coreBpm(int bpm) {
    return '$bpm bpm';
  }

  @override
  String get coreSunset => 'Západ slunce';

  @override
  String get coreSunrise => 'Východ slunce';

  @override
  String coreSunsetTime(String time) {
    return 'Západ slunce $time';
  }

  @override
  String coreSunriseTime(String time) {
    return 'Východ slunce $time';
  }

  @override
  String get corePuffIdle => 'Puff, v klidu';

  @override
  String get corePuffSleepy => 'Puff, ospalý';

  @override
  String get corePuffAsleep => 'Puff, spí';

  @override
  String get corePuffWaking => 'Puff, probouzí se';

  @override
  String get corePuffHappy => 'Puff, šťastný';

  @override
  String get corePuffConcerned => 'Puff, ustaraný';

  @override
  String get corePuffCelebrating => 'Puff, slaví';

  @override
  String get coreSleepWaveWaves =>
      'Spánek přichází ve vlnách, zhruba každých 90 minut.';

  @override
  String get coreSleepWaveLightDeep => 'Lehký, pak hluboký, pak zase lehký.';

  @override
  String get coreSleepWaveHeavy =>
      'Těžké je právě probuzení z hlubokého spánku.';

  @override
  String coreSleepWaveWakeUpBy(String time) {
    return 'Vstáváš do $time. Noc plyne dál.';
  }

  @override
  String coreSleepWaveValley(String time) {
    return 'Obyčejný budík v $time by trefil hluboké údolí.';
  }

  @override
  String coreSleepWaveWaits(String time) {
    return 'Od $time čeká na tvou nejlehčí chvíli.';
  }

  @override
  String get coreSleepWaveEarly =>
      'O chvilku dřív, v lehkém spánku: lepší ráno, ne ztracený spánek.';

  @override
  String get coreSleepWaveWhatIf => 'CO KDYBY';

  @override
  String coreSleepWavePlain(String time) {
    return 'Obyčejný budík v $time: těžké vstávání';
  }

  @override
  String get coreSleepWavePlainAlarm => 'obyčejný budík';

  @override
  String coreSleepWaveWakeBy(String time) {
    return 'Vstávat do $time';
  }

  @override
  String get coreSleepWaveLight => 'lehký';

  @override
  String get coreSleepWaveDeep => 'hluboký';

  @override
  String get coreSleepWaveCycle => 'asi 90 min';

  @override
  String get coreTourPhoneRests => 'Telefon leží na matraci, u tvého polštáře.';

  @override
  String get coreTourFeelsBreathing => 'Cítí tvůj klidný dech a drobné pohyby.';

  @override
  String get coreTourBecomeStages =>
      'Z nich vzniknou fáze spánku: lehký, hluboký, bdění.';

  @override
  String get coreTourMicrophone => 'Mikrofon noc také slyší.';

  @override
  String get coreTourSoundsKinds => 'Chrápání, kašel, pár slov ze spaní.';

  @override
  String get coreTourEachLands => 'Každý zvuk se zapíše do noci, ve svůj čas.';

  @override
  String get coreTourBreathing => 'Dech, pohyb';

  @override
  String get coreTourStages => 'Fáze';

  @override
  String get coreTapToSkip => 'Klepnutím přeskočíš';

  @override
  String get coreTourNightTitle => 'Noc, pátek';

  @override
  String get coreTourScoreWord => 'Dobré';

  @override
  String get coreTourSource => 'Telefon · odhad fází';

  @override
  String get coreTourHowWeMeasure => 'Jak měříme';

  @override
  String coreTourInBed(String duration) {
    return '$duration v posteli';
  }

  @override
  String coreClips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nahrávek',
      few: '$count nahrávky',
      one: '1 nahrávka',
    );
    return '$_temp0';
  }

  @override
  String get coreTourTimeAsleep => 'Doba spánku';

  @override
  String get coreTourFellAsleepIn => 'Usínání';

  @override
  String get coreTourEfficiency => 'Efektivita';

  @override
  String get coreTourWokeUp => 'Probuzení';

  @override
  String coreTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count×',
      few: '$count×',
      one: '1×',
    );
    return '$_temp0';
  }

  @override
  String get coreSkip => 'Přeskočit';

  @override
  String get coreAllSounds => 'Všechny zvuky';

  @override
  String get coreOrbCloseLevel => 'Zavřít posuvník';

  @override
  String get coreOrbSetLevel => 'Nastavit hlasitost';

  @override
  String coreOrbDownloading(String name) {
    return '$name, stahuje se';
  }

  @override
  String coreOrbInMix(String name) {
    return '$name, v tvém mixu';
  }

  @override
  String coreOrbNotInMix(String name) {
    return '$name, mimo tvůj mix';
  }

  @override
  String coreOrbVolume(String name) {
    return '$name, hlasitost';
  }

  @override
  String get coreHowOften => 'Jak často';

  @override
  String coreHowOftenOf(int n, int count) {
    return 'Jak často, $n z $count';
  }

  @override
  String get feedbackTitle => 'Nápověda a zpětná vazba';

  @override
  String get feedbackMessage => 'Zpráva';

  @override
  String get feedbackMessageHint =>
      'Napiš, co se stalo nebo co by se ti hodilo…';

  @override
  String get feedbackEmail => 'E-mail pro odpověď';

  @override
  String get feedbackNote =>
      'Přidáme verzi aplikace, zařízení a ID účtu, abychom pomohli rychleji.';

  @override
  String get feedbackSend => 'Odeslat';

  @override
  String get feedbackSent => 'Díky! Tvoje zpráva je na cestě.';

  @override
  String get feedbackFailed => 'Zprávu se nepodařilo odeslat. Zkus to znovu.';

  @override
  String get feedbackOffline => 'Bez připojení k internetu';

  @override
  String get feedbackEmptyMessage => 'Nejdřív napiš zprávu';

  @override
  String get feedbackBadEmail => 'Zadej platný e-mail, nebo pole nech prázdné';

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
  String get gateUpdateRequiredTitle => 'Čas na aktualizaci';

  @override
  String get gateUpdateRequiredMessage =>
      'Tato verze GoodNight už není podporována. Aktualizuj a sleduj své noci dál.';

  @override
  String get gateUpdate => 'Aktualizovat';

  @override
  String get gateMaintenanceTitle => 'Probíhá údržba';

  @override
  String get gateMaintenanceMessage =>
      'Děláme pár vylepšení. Zkus to za chvíli znovu.';

  @override
  String get gateTryAgain => 'Zkusit znovu';

  @override
  String get gateChecking => 'Ověřuji';

  @override
  String get gateUpdateAvailableTitle => 'Je tu nová verze';

  @override
  String get gateUpdateAvailableMessage =>
      'Aktualizuj GoodNight na nejnovější opravy a vylepšení.';

  @override
  String get gateLater => 'Později';

  @override
  String get hapticsNotSaved => 'Vibrace se nepodařilo uložit.';

  @override
  String get hapticsTitle => 'Vibrace';

  @override
  String get hapticsSubtitle => 'Jemná ťuknutí v klíčových chvílích';

  @override
  String healthNotReached(String source) {
    return 'Nelze se spojit s $source.';
  }

  @override
  String get healthRowSubtitle => 'Noci z tvých hodinek';

  @override
  String get healthNotInstalled => 'Nenainstalováno';

  @override
  String get healthOff => 'Vyp.';

  @override
  String get healthNoData => 'Zatím bez dat';

  @override
  String get healthReading => 'Načítání';

  @override
  String get healthOpenHealthApp => 'Otevřít aplikaci Zdraví';

  @override
  String get healthOpenHealthConnect => 'Otevřít Health Connect';

  @override
  String get healthReadsSleep => 'Spánek a jeho fáze';

  @override
  String get healthReadsHeart => 'Tep a HRV';

  @override
  String get healthReadsBreathing => 'Dech a okysličení krve';

  @override
  String get healthReadsTemperature => 'Teplota zápěstí';

  @override
  String get healthReadsActivity => 'Kroky a tréninky';

  @override
  String get healthOnlyReadsHealth =>
      'GoodNight jen čte. Do Zdraví nikdy nezapisuje.';

  @override
  String get healthOnlyReadsHealthConnect =>
      'GoodNight jen čte. Do Health Connect nikdy nezapisuje.';

  @override
  String get healthConnectNotInstalled =>
      'Health Connect v tomto telefonu zatím není.';

  @override
  String get healthGetHealthConnect => 'Stáhnout Health Connect';

  @override
  String get healthNothingFromHealth => 'Ze Zdraví zatím nic nepřišlo.';

  @override
  String get healthNothingFromHealthConnect =>
      'Z Health Connect zatím nic nepřišlo.';

  @override
  String get healthNoDataIos =>
      'iOS aplikacím neříká, co je povoleno. Pokud je povolen spánek, další noc z hodinek se tu objeví ráno. Pokud nic nepřijde, zapni GoodNight v aplikaci Zdraví.';

  @override
  String get healthNoDataAndroid =>
      'Pokud aplikace tvých hodinek zapisuje spánek do Health Connect, další noc se tu objeví ráno.';

  @override
  String get healthOffMessage =>
      'Noci z hodinek přicházejí každé ráno i s fázemi a s nimi:';

  @override
  String healthConnect(String source) {
    return 'Připojit $source';
  }

  @override
  String get healthIosAsksNext => 'Teď se zeptá iOS.';

  @override
  String get healthHealthConnectAsksNext => 'Teď se zeptá Health Connect.';

  @override
  String healthLastNight(String source) {
    return 'Minulá noc z $source.';
  }

  @override
  String healthLastNightReadAt(String source, String time) {
    return 'Minulá noc z $source, načteno v $time.';
  }

  @override
  String get insightsTitle => 'Přehledy';

  @override
  String get insightsFailedTitle => 'Noci se nepodařilo otevřít';

  @override
  String get insightsFailedMessage => 'V tomto telefonu se něco pokazilo.';

  @override
  String get insightsTryAgain => 'Zkusit znovu';

  @override
  String get insightsWeek => 'Týden';

  @override
  String get insightsMonth => 'Měsíc';

  @override
  String get insightsPreviousWeek => 'Předchozí týden';

  @override
  String get insightsPreviousMonth => 'Předchozí měsíc';

  @override
  String get insightsNextWeek => 'Další týden';

  @override
  String get insightsNextMonth => 'Další měsíc';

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
      other: '$count nocí',
      few: '$count noci',
      one: '1 noc',
    );
    return '$_temp0';
  }

  @override
  String insightsPeriodNightsAgainst(int count, String period) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nocí',
      few: '$count noci',
      one: '1 noc',
    );
    return '$_temp0 · oproti $period';
  }

  @override
  String insightsNightsToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ještě tři noci',
      few: 'Ještě tři noci',
      two: 'Ještě dvě noci',
      one: 'Ještě jedna noc',
    );
    return '$_temp0';
  }

  @override
  String insightsFewNightsWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tento týden jen $count nocí',
      few: 'Tento týden jen $count noci',
      one: 'Tento týden jen 1 noc',
      zero: 'Tento týden žádné noci',
    );
    return '$_temp0';
  }

  @override
  String insightsFewNightsMonth(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tento měsíc jen $count nocí',
      few: 'Tento měsíc jen $count noci',
      one: 'Tento měsíc jen 1 noc',
      zero: 'Tento měsíc žádné noci',
    );
    return '$_temp0';
  }

  @override
  String get insightsFirstWeekMessage =>
      'Tvůj první týden se tu ukáže po třech nocích.';

  @override
  String get insightsFirstMonthMessage =>
      'Tvůj první měsíc se tu ukáže po třech nocích.';

  @override
  String get insightsWeekNeedsNights => 'Týden se ukáže po třech nocích.';

  @override
  String get insightsMonthNeedsNights => 'Měsíc se ukáže po třech nocích.';

  @override
  String get insightsScore => 'Skóre';

  @override
  String get insightsAverage => 'průměr';

  @override
  String get insightsTimeAsleep => 'Doba spánku';

  @override
  String get insightsScoreSemantic => 'Skóre za každou noc';

  @override
  String insightsScoreSemanticAverage(int average) {
    return 'Skóre za každou noc, průměr $average';
  }

  @override
  String get insightsTimeAsleepSemantic =>
      'Doba spánku za každou noc oproti tvému cíli';

  @override
  String get insightsScoreSameWeek => 'Stejně jako minulý týden';

  @override
  String get insightsScoreSameMonth => 'Stejně jako minulý měsíc';

  @override
  String insightsScoreChangeWeek(String change) {
    return '$change oproti minulému týdnu';
  }

  @override
  String insightsScoreChangeMonth(String change) {
    return '$change oproti minulému měsíci';
  }

  @override
  String get insightsGoalExact => 'přesně tvůj cíl';

  @override
  String insightsGoalUnder(String distance, String goal) {
    return '$distance pod cílem $goal';
  }

  @override
  String insightsGoalOver(String distance, String goal) {
    return '$distance nad cílem $goal';
  }

  @override
  String insightsGoalReached(int reached, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nocí',
      few: '$count nocí',
      one: '1 noci',
    );
    return 'Cíl splněn v $reached z $_temp0.';
  }

  @override
  String get insightsBedAndWake => 'Spánek a vstávání';

  @override
  String insightsTargets(String bed, String wake) {
    return 'cíle $bed – $wake';
  }

  @override
  String insightsClockRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get insightsOnAverage => 'průměrně';

  @override
  String insightsBedWakeSemantic(String bed, String wake) {
    return 'Časy spánku a vstávání za každou noc, průměrně od $bed do $wake';
  }

  @override
  String get insightsSunTitle => 'Spánek, vstávání a slunce';

  @override
  String insightsDaylightLength(String length) {
    return 'Denní světlo $length';
  }

  @override
  String insightsSunSemantic(String sunset, String sunrise) {
    return 'Časy spánku a vstávání za každou noc oproti dennímu světlu, západ $sunset, východ $sunrise';
  }

  @override
  String get insightsAsleep => 'Spánek';

  @override
  String get insightsDaylight => 'Denní světlo';

  @override
  String get insightsWakeAroundSunrise => 'Vstáváš kolem východu slunce.';

  @override
  String insightsWakeBeforeSunrise(String duration) {
    return 'Vstáváš asi $duration před východem slunce.';
  }

  @override
  String insightsWakeAfterSunrise(String duration) {
    return 'Vstáváš asi $duration po východu slunce.';
  }

  @override
  String insightsDaysAsLong(String day) {
    return 'Dny jsou stejně dlouhé jako $day.';
  }

  @override
  String insightsDaysShorter(String duration, String day) {
    return 'Dny jsou o $duration kratší než $day.';
  }

  @override
  String insightsDaysLonger(String duration, String day) {
    return 'Dny jsou o $duration delší než $day.';
  }

  @override
  String insightsDayInYear(String day, int year) {
    return '$day $year';
  }

  @override
  String get insightsRegularity => 'Pravidelnost';

  @override
  String get insightsBedSpread => 'Rozptyl času spánku';

  @override
  String get insightsWakeSpread => 'Rozptyl vstávání';

  @override
  String insightsSpreadValue(String duration) {
    return '± $duration';
  }

  @override
  String get insightsSpreadSame => 'Stejně stabilní jako dřív';

  @override
  String insightsSpreadSteadier(String duration) {
    return 'O $duration stabilnější';
  }

  @override
  String insightsSpreadLessSteady(String duration) {
    return 'O $duration méně stabilní';
  }

  @override
  String get insightsSpreadNote =>
      'Jak moc se běžná noc odchyluje od tvého průměrného času.';

  @override
  String get insightsStages => 'Fáze';

  @override
  String insightsStagesNote(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nocí',
      few: '$count noci',
      one: '1 noc',
    );
    return '$_temp0 · průměrná noc';
  }

  @override
  String get insightsSleepDebt => 'Spánkový dluh';

  @override
  String get insightsDebtLastDays => 'posledních 14 dní';

  @override
  String get insightsDebtOverLastDays => 'za posledních 14 dní';

  @override
  String get insightsDebtOverTheseDays => 'za těchto 14 dní';

  @override
  String insightsDebtSemanticLastDays(String debt) {
    return 'Spánkový dluh za posledních 14 dní: $debt';
  }

  @override
  String insightsDebtSemanticPeriod(String period, String debt) {
    return 'Spánkový dluh za období $period: $debt';
  }

  @override
  String insightsDebtNote(String goal) {
    return 'Každá noc pod $goal ho zvyšuje; každá nad ním část splatí.';
  }

  @override
  String get insightsFactors => 'Faktory';

  @override
  String get insightsLast90Days => 'posledních 90 dní';

  @override
  String get insightsFactorsWaiting =>
      'Faktor se ukáže, až bude mít 5 nocí s ním a 5 bez něj za posledních 90 dní.';

  @override
  String get insightsFactorsIntro =>
      'Tvoje noci s každým faktorem oproti nocím bez něj. Ne příčina, jen to, co se stalo.';

  @override
  String get insightsFactorBarsScore =>
      'Sloupce: skóre v těch nocích oproti nocím bez. Klepnutím ho přečteš.';

  @override
  String get insightsFactorBarsTimeAsleep =>
      'Sloupce: minuty spánku v těch nocích oproti nocím bez. Klepnutím ho přečteš.';

  @override
  String get insightsFactorActiveDay => 'Aktivní den';

  @override
  String get insightsFactorWorkout => 'Trénink';

  @override
  String get insightsFactorLateWorkout => 'Pozdní trénink';

  @override
  String get insightsTagCaffeineLate => 'Pozdní kofein';

  @override
  String get insightsTagAlcohol => 'Alkohol';

  @override
  String get insightsTagLateMeal => 'Pozdní jídlo';

  @override
  String get insightsTagExercise => 'Cvičení';

  @override
  String get insightsTagStress => 'Stres';

  @override
  String get insightsTagScreenInBed => 'Displej v posteli';

  @override
  String get insightsTagNap => 'Šlofík';

  @override
  String get insightsTagUnwell => 'Nevolnost';

  @override
  String get insightsTagInSentenceCaffeineLate => 'pozdní kofein';

  @override
  String get insightsTagInSentenceAlcohol => 'alkohol';

  @override
  String get insightsTagInSentenceLateMeal => 'pozdní jídlo';

  @override
  String get insightsTagInSentenceExercise => 'cvičení';

  @override
  String get insightsTagInSentenceStress => 'stres';

  @override
  String get insightsTagInSentenceScreenInBed => 'displej v posteli';

  @override
  String get insightsTagInSentenceNap => 'šlofík';

  @override
  String get insightsTagInSentenceUnwell => 'nevolnost';

  @override
  String get insightsNightsWithCaffeineLate => 's pozdním kofeinem';

  @override
  String get insightsNightsWithAlcohol => 's alkoholem';

  @override
  String get insightsNightsWithLateMeal => 's pozdním jídlem';

  @override
  String get insightsNightsWithExercise => 'se cvičením';

  @override
  String get insightsNightsWithStress => 'se stresem';

  @override
  String get insightsNightsWithScreenInBed => 's displejem v posteli';

  @override
  String get insightsNightsAfterNap => 'po šlofíku';

  @override
  String get insightsNightsWhenUnwell => 'při nevolnosti';

  @override
  String get insightsNightsAfterActiveDay => 'po aktivním dni';

  @override
  String get insightsNightsAfterWorkout => 'po tréninku';

  @override
  String get insightsNightsAfterLateWorkout => 'po pozdním tréninku';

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
      other: '$count nocí',
      few: '$count nocí',
      one: '1 noci',
    );
    String _temp1 = intl.Intl.selectLogic(score, {
      'lower': 'bylo skóre o $points nižší',
      'higher': 'bylo skóre o $points vyšší',
      'other': 'bylo skóre stejné',
    });
    String _temp2 = intl.Intl.selectLogic(slept, {
      'less': 'spánek byl o $duration kratší',
      'more': 'spánek byl o $duration delší',
      'other': 'spánek byl stejně dlouhý',
    });
    return 'Během $_temp0 $nights $_temp1 a $_temp2.';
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
      other: '$count nocí',
      few: '$count nocí',
      one: '1 noci',
    );
    String _temp1 = intl.Intl.selectLogic(score, {
      'lower': 'bylo skóre o $points nižší',
      'higher': 'bylo skóre o $points vyšší',
      'other': 'bylo skóre stejné',
    });
    String _temp2 = intl.Intl.selectLogic(slept, {
      'less': 'spánek byl o $duration kratší',
      'more': 'spánek byl o $duration delší',
      'other': 'spánek byl stejně dlouhý',
    });
    return 'Z $source. Během $_temp0 $nights $_temp1 a $_temp2.';
  }

  @override
  String insightsFactorProgressWith(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total nocí',
      few: '$total nocí',
      one: '1 noci',
    );
    return '$count z $_temp0 s ním';
  }

  @override
  String insightsFactorProgressWithout(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total nocí',
      few: '$total nocí',
      one: '1 noci',
    );
    return '$count z $_temp0 bez něj';
  }

  @override
  String insightsGatheringOne(String first) {
    return '$first ještě sbírá noci.';
  }

  @override
  String insightsGatheringTwo(String first, String second) {
    return '$first a $second ještě sbírají noci.';
  }

  @override
  String insightsGatheringMore(String first, String second, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dalších štítků',
      few: '$count další štítky',
      one: '1 další štítek',
    );
    return '$first, $second a $_temp0 ještě sbírají noci.';
  }

  @override
  String get journalTitle => 'Deník';

  @override
  String get journalAddNight => 'Přidat noc';

  @override
  String get journalDeleteFailed => 'Noc se nepodařilo smazat. Zkus to znovu.';

  @override
  String get journalLoadFailedTitle => 'Noci se nepodařilo otevřít';

  @override
  String get journalLoadFailedMessage => 'V tomto telefonu se něco pokazilo.';

  @override
  String get journalTryAgain => 'Zkusit znovu';

  @override
  String get journalEmptyTitle => 'Zatím žádné noci';

  @override
  String get journalEmptyMessage =>
      'Tvoje noci se tu budou sbírat, každé ráno jedna.';

  @override
  String journalMonthAverages(int score, String duration) {
    return 'Prům. $score · $duration';
  }

  @override
  String get journalDelete => 'Smazat';

  @override
  String get journalManual => 'Ručně';

  @override
  String get journalEditNight => 'Upravit noc';

  @override
  String get journalAddNightMessage =>
      'Čas spánku a vstávání dají částečné skóre.';

  @override
  String get journalEditNightMessage => 'Přidáno tebou · částečné skóre';

  @override
  String get journalSave => 'Uložit';

  @override
  String get journalDeleteNight => 'Smazat noc';

  @override
  String get journalWakeNotAfterBed => 'Vstávání musí být po čase spánku';

  @override
  String journalTooLong(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Noc může trvat nejvýš $hours hodin',
      few: 'Noc může trvat nejvýš $hours hodiny',
      one: 'Noc může trvat nejvýš 1 hodinu',
    );
    return '$_temp0';
  }

  @override
  String get journalInFuture => 'Tato noc ještě neskončila';

  @override
  String get journalWokeUpOn => 'Den probuzení';

  @override
  String journalDayTaken(String day) {
    return 'Na den $day už noc máš';
  }

  @override
  String get journalOpenIt => 'Otevřít ji';

  @override
  String get journalBedTime => 'Čas spánku';

  @override
  String get journalWakeTime => 'Vstávání';

  @override
  String journalInBed(String duration) {
    return '$duration v posteli';
  }

  @override
  String get journalSaveFailed => 'Noc se nepodařilo uložit. Zkus to znovu.';

  @override
  String get journalWokeUpOnMessage => 'Noc patří ke dni, kdy se probudíš.';

  @override
  String get journalDone => 'Hotovo';

  @override
  String get journalToday => 'Dnes';

  @override
  String get journalYesterday => 'Včera';

  @override
  String get languageTitle => 'Jazyk';

  @override
  String get languagePhone => 'Jazyk telefonu';

  @override
  String languagePhoneNow(String language) {
    return 'Jazyk telefonu ($language)';
  }

  @override
  String get languageSaveFailed => 'Jazyk se nepodařilo uložit.';

  @override
  String get nightTagCaffeineLate => 'Pozdní kofein';

  @override
  String get nightTagAlcohol => 'Alkohol';

  @override
  String get nightTagLateMeal => 'Pozdní jídlo';

  @override
  String get nightTagExercise => 'Cvičení';

  @override
  String get nightTagStress => 'Stres';

  @override
  String get nightTagScreenInBed => 'Displej v posteli';

  @override
  String get nightTagNap => 'Šlofík';

  @override
  String get nightTagUnwell => 'Nevolnost';

  @override
  String get nightTargetsReadFailed =>
      'Tvoje cíle spánku se nepodařilo načíst.';

  @override
  String get nightTargetsSaveFailed =>
      'Tvoje cíle spánku se nepodařilo uložit.';

  @override
  String get nightSettingsSection => 'Spánek';

  @override
  String get nightSleepGoal => 'Cíl spánku';

  @override
  String get nightWakeUpBy => 'Vstávat do';

  @override
  String nightWakeOutOfRange(String earliest, String latest) {
    return 'Vstávání musí být mezi $earliest a $latest.';
  }

  @override
  String nightGoalTooLong(String longest) {
    return 'Cíl spánku může být nejvýše $longest.';
  }

  @override
  String get nightBed => 'Čas spánku';

  @override
  String get nightBedSubtitle => 'Podle tvého cíle a okna buzení';

  @override
  String get nightSave => 'Uložit';

  @override
  String nightActivityWakeUpBy(String time) {
    return 'Vstávat do $time';
  }

  @override
  String nightActivitySmartFrom(String time) {
    return 'Buzení od $time';
  }

  @override
  String get nightActivitySnoozed => 'Odloženo';

  @override
  String nightActivityRingsAgainAt(String time) {
    return 'Znovu zazvoní v $time';
  }

  @override
  String get nightActivityGoodMorning => 'Dobré ráno';

  @override
  String nightActivityWakeUpByRangAt(String wake, String rang) {
    return 'Vstávat do $wake · zvonil v $rang';
  }

  @override
  String get nightActivityTapToEnd => 'Klepni a ukonči noc';

  @override
  String nightActivitySnooze(String duration) {
    return 'Odložit o $duration';
  }

  @override
  String get nightActivityStop => 'Vypnout';

  @override
  String get onboardingContinue => 'Pokračovat';

  @override
  String get onboardingNotNow => 'Teď ne';

  @override
  String get onboardingTryAgain => 'Zkusit znovu';

  @override
  String get onboardingSave => 'Uložit';

  @override
  String get onboardingBack => 'Zpět';

  @override
  String get onboardingHaveAccount => 'Už mám účet';

  @override
  String onboardingSystemAsksNext(String system) {
    return 'Teď se zeptá $system.';
  }

  @override
  String get onboardingStoreAppleHealth => 'Apple Health';

  @override
  String get onboardingStoreHealthApp => 'Zdraví';

  @override
  String get onboardingStoreHealthConnect => 'Health Connect';

  @override
  String get onboardingFinishSignInFailed =>
      'Přihlášení se nepodařilo dokončit.';

  @override
  String get onboardingWelcomeTitle => 'Spánek, jemně změřený';

  @override
  String get onboardingWelcomeBody =>
      'Puff bude tvé noci poznávat s tebou. Pár otázek a začneš už dnes.';

  @override
  String get onboardingWelcomeStart => 'Začít';

  @override
  String get onboardingReasonsTitle => 'Co tě sem přivádí?';

  @override
  String get onboardingReasonsSubtitle =>
      'Vyber vše, co sedí. Podle toho vznikne tvůj plán.';

  @override
  String get onboardingReasonFallingAsleep => 'Usínání';

  @override
  String get onboardingReasonSleepingThrough => 'Spánek bez buzení';

  @override
  String get onboardingReasonWakingRested => 'Odpočaté vstávání';

  @override
  String get onboardingReasonUnderstandingSleep => 'Pochopit svůj spánek';

  @override
  String get onboardingReasonSnoring => 'Chrápání';

  @override
  String get onboardingFactorsTitle => 'Co ovlivňuje tvůj spánek?';

  @override
  String get onboardingFactorsSubtitle =>
      'Vyber, co platí. Odsud vycházejí tipy i to, čemu Puff naslouchá.';

  @override
  String get onboardingFactorStress => 'Stres';

  @override
  String get onboardingFactorSnoring => 'Chrápání';

  @override
  String get onboardingFactorLateScreens => 'Obrazovky večer';

  @override
  String get onboardingFactorIrregularSchedule => 'Nepravidelný režim';

  @override
  String get onboardingFactorRacingThoughts => 'Neklidné myšlenky';

  @override
  String get onboardingFactorTemperature => 'Teplota';

  @override
  String get onboardingFactorPartner => 'Partner';

  @override
  String get onboardingFactorChildren => 'Děti';

  @override
  String get onboardingFactorPet => 'Mazlíček';

  @override
  String get onboardingFactorNoise => 'Hluk';

  @override
  String get onboardingFactorBathroomBreaks => 'Toaleta v noci';

  @override
  String get onboardingFactorCaffeine => 'Kofein';

  @override
  String get onboardingFactorAlcohol => 'Alkohol';

  @override
  String get onboardingSexTitle => 'Jaké je tvé pohlaví?';

  @override
  String get onboardingSexSubtitle =>
      'Spánek se během života mění různě. Slouží to jen k vyladění přehledů.';

  @override
  String get onboardingSexFemale => 'Žena';

  @override
  String get onboardingSexMale => 'Muž';

  @override
  String get onboardingSexNotSaid => 'Nechci uvádět';

  @override
  String get onboardingAgeTitle => 'Kolik ti je let?';

  @override
  String get onboardingAgeSubtitle => 'Potřeba spánku se s věkem mění.';

  @override
  String onboardingAgeUnit(int age) {
    String _temp0 = intl.Intl.pluralLogic(
      age,
      locale: localeName,
      other: 'let',
      few: 'roky',
      one: 'rok',
    );
    return '$_temp0';
  }

  @override
  String get onboardingAgeNotSaid => 'Nechci uvádět';

  @override
  String get onboardingConsentTitle => 'Tvoje data o spánku';

  @override
  String get onboardingConsentProcessTitle => 'Co zpracováváme';

  @override
  String onboardingConsentProcessBody(String store) {
    return 'Jak se v noci hýbeš a jak zní tvůj pokoj, tvoje odpovědi a, pokud to povolíš, $store.';
  }

  @override
  String get onboardingConsentWhereTitle => 'Kam to jde';

  @override
  String get onboardingConsentWhereBody =>
      'Každá noc se zálohuje na tvůj účet a pomáhá trénovat spánkový model GoodNight. K trénování jdou i krátké nahrávky nočních zvuků, i když vypneš „Ukládat nahrávky“, a technické poznámky, například kdy byla aplikace otevřená nebo přehrála zvuk, přerušení jako hovory a hlasitost tvého telefonu.';

  @override
  String get onboardingConsentAnalyticsTitle =>
      'Statistiky používání a hlášení pádů jsou zapnuté';

  @override
  String onboardingConsentAnalyticsBody(String store) {
    return 'Spojené s náhodným ID, ne se jménem. Souhlasem přidáš i výsledky nocí, které měří telefon, a odkud každá noc pochází, nikdy hodnoty z $store ani nahrávky. Vypnout je můžeš v Nastavení.';
  }

  @override
  String get onboardingConsentAgree => 'Souhlasím a pokračuji';

  @override
  String get onboardingConsentPolicy => 'Přečíst zásady ochrany soukromí';

  @override
  String get onboardingConsentReadOn => 'Číst dál';

  @override
  String get onboardingConsentNotReady =>
      'Ještě ne? Tvoje odpovědi zůstanou v tomto telefonu, dokud nebudeš souhlasit.';

  @override
  String get onboardingConsentFailed =>
      'Souhlas se nepodařilo uložit. Zkus to znovu.';

  @override
  String get onboardingHealthPastTitle => 'Tvoje minulé noci';

  @override
  String onboardingHealthPastBody(String store) {
    return 'GoodNight načte noci, které už má $store, a tvůj plán z nich vyjde.';
  }

  @override
  String get onboardingHealthStagesTitle => 'Fáze z hodinek';

  @override
  String get onboardingHealthStagesBodyApple =>
      'Spi s Apple Watch a přidají se jejich fáze a tep.';

  @override
  String get onboardingHealthStagesBodyAndroid =>
      'Spi s hodinkami nebo náramkem a přidají se jejich fáze a tep.';

  @override
  String get onboardingHealthReadOnlyTitle => 'Jen čtení';

  @override
  String get onboardingHealthReadOnlyBody =>
      'Nemáš hodinky? GoodNight funguje i bez nich.';

  @override
  String onboardingHealthAllow(String store) {
    return 'Povolit $store';
  }

  @override
  String get onboardingSleepSoFarTitle => 'Tvůj dosavadní spánek';

  @override
  String onboardingSleepSoFarSubtitle(String store) {
    return 'Z $store. Klepnutím na čas ho změníš.';
  }

  @override
  String get onboardingSleepSoFarConfirm => 'Sedí to';

  @override
  String get onboardingUsualSleepTitle => 'Kdy obvykle spíš?';

  @override
  String get onboardingUsualSleepSubtitle => 'Změnit to můžeš kdykoli.';

  @override
  String onboardingNoHistory(String store) {
    return 'Z $store zatím nemáme historii spánku, tak začni od svých obvyklých časů.';
  }

  @override
  String get onboardingBedTime => 'Čas spánku';

  @override
  String get onboardingWakeTime => 'Vstávání';

  @override
  String onboardingGoalLine(String goal) {
    return '$goal spánku · tvůj cíl';
  }

  @override
  String get onboardingGoalNote => 'Změnit ho můžeš v Nastavení.';

  @override
  String onboardingHealthNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tvých posledních $count nocí',
      few: 'Tvoje poslední $count noci',
      one: 'Tvoje poslední noc',
    );
    return '$_temp0';
  }

  @override
  String onboardingHealthSource(String store, String source) {
    return '$store · $source';
  }

  @override
  String get onboardingInBedOnAverage => 'v posteli průměrně';

  @override
  String get onboardingUsualBedTime => 'Obvyklý čas spánku';

  @override
  String get onboardingUsualWakeTime => 'Obvyklé vstávání';

  @override
  String onboardingChartNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Posledních $count nocí',
      few: 'Poslední $count noci',
      one: 'Minulá noc',
    );
    return '$_temp0';
  }

  @override
  String onboardingChartSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Časy spánku a vstávání za posledních $count nocí',
      few: 'Časy spánku a vstávání za poslední $count noci',
      one: 'Časy spánku a vstávání za minulou noc',
    );
    return '$_temp0';
  }

  @override
  String onboardingHealthSays(String time) {
    return 'Zdravotní data: $time. Vyber, co odpovídá.';
  }

  @override
  String onboardingTimeSemantics(String label, String time) {
    return '$label, $time';
  }

  @override
  String get onboardingWatchTitle => 'Spíš s hodinkami?';

  @override
  String onboardingWatchSubtitle(String store) {
    return 'GoodNight je načte z $store.';
  }

  @override
  String get onboardingWatchPhoneOnly => 'Ne, jen s telefonem';

  @override
  String get onboardingWatchApple => 'Apple Watch';

  @override
  String get onboardingWatchOther => 'Jiné hodinky nebo náramek';

  @override
  String get onboardingWatchAny => 'Hodinky nebo náramek';

  @override
  String get onboardingWatchNote =>
      'S hodinkami jsou fáze z nich a zvuky z telefonu.';

  @override
  String get onboardingTourMorningTitle => 'Každé ráno rychlé shrnutí';

  @override
  String get onboardingTourMorningBody =>
      'Tvoje noc se přehraje za pár sekund, pak se ustálí přehled.';

  @override
  String get onboardingListeningFailed => 'Pokoj se nepodařilo poslouchat.';

  @override
  String get onboardingListeningTitle => 'Poslechněme si tvůj pokoj';

  @override
  String get onboardingListeningTryIt =>
      'Zkus to: něco řekni nebo tleskni. Sleduj, jak hladina stoupá.';

  @override
  String get onboardingListeningAllow => 'Povolit mikrofon';

  @override
  String get onboardingListeningRefusedTitle => 'Puff tvůj pokoj neslyší';

  @override
  String get onboardingListeningRefusedBody =>
      'Bez mikrofonu telefon tvé noci neuslyší. Povolit ho můžeš později v Nastavení.';

  @override
  String get onboardingListeningPrompt => 'Zakašli, promluv nebo udělej hluk.';

  @override
  String get onboardingRoomLevelUnknown => 'Hladina v pokoji neznámá';

  @override
  String onboardingRoomLevel(int level) {
    String _temp0 = intl.Intl.pluralLogic(
      level,
      locale: localeName,
      other: 'Hladina v pokoji $level decibelů',
      few: 'Hladina v pokoji $level decibely',
      one: 'Hladina v pokoji 1 decibel',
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
  String get onboardingOpenSettings => 'Otevřít Nastavení';

  @override
  String onboardingRoomRests(int level) {
    return 'Klidová hladina pokoje: $level dB';
  }

  @override
  String get onboardingRoomRestsNote =>
      'V noci si Puff poznamená, co ji přesáhne.';

  @override
  String get onboardingAlarmSaveFailed => 'Budík se nepodařilo uložit.';

  @override
  String get onboardingWakeUpBy => 'Vstávat do';

  @override
  String onboardingWakeUpBySemantics(String time) {
    return 'Vstávat do $time';
  }

  @override
  String get onboardingWindowOff => 'Vyp.';

  @override
  String onboardingAlarmAtWake(String wake) {
    return 'V $wake, i v hlubokém spánku.';
  }

  @override
  String onboardingAlarmBetween(String from, String wake) {
    return 'Mezi $from a $wake, v nejlehčí chvíli spánku.';
  }

  @override
  String onboardingBedStays(String bed, String goal) {
    return 'Čas spánku zůstává v $bed, ať máš $goal.';
  }

  @override
  String onboardingBedMoves(String bed, String goal) {
    return 'Čas spánku se posouvá na $bed, ať máš dál $goal.';
  }

  @override
  String onboardingNeverAfter(String wake) {
    return 'Nikdy po $wake.';
  }

  @override
  String get onboardingSetAlarm => 'Nastavit budík';

  @override
  String get onboardingWakeSheetMessage =>
      'Chytré buzení může zazvonit dřív, nikdy později.';

  @override
  String onboardingWakeOutOfRange(String earliest, String latest) {
    return 'Vstávání musí být mezi $earliest a $latest.';
  }

  @override
  String onboardingBedOutOfRange(String earliest, String latest) {
    return 'Čas spánku musí být mezi $earliest a $latest.';
  }

  @override
  String get onboardingFirstMixTitle => 'Tohle tu celou dobu hrálo.';

  @override
  String get onboardingFirstMixBody =>
      'Uprav si ho: přetáhni zvuk dovnitř nebo ven, klepnutím nastavíš hlasitost. Hned to slyšíš a uloží se to jako tvůj první mix.';

  @override
  String get onboardingNudgeOff => 'Připomínka vypnutá';

  @override
  String get onboardingNudgeTitle => 'Připomínka před spaním';

  @override
  String onboardingNudgeNoteTitle(String time) {
    return 'Tiché upozornění v $time';
  }

  @override
  String onboardingNudgeLeadHalfHour(String bed) {
    return 'Půl hodiny před spánkem v $bed.';
  }

  @override
  String onboardingNudgeLeadHour(String bed) {
    return 'Hodinu před spánkem v $bed.';
  }

  @override
  String onboardingNudgeLeadMinutes(int minutes, String bed) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minut před spánkem v $bed.',
      few: '$minutes minuty před spánkem v $bed.',
      one: '1 minutu před spánkem v $bed.',
    );
    return '$_temp0';
  }

  @override
  String get onboardingNudgeOnlyTitle => 'Jen tohle jedno';

  @override
  String get onboardingNudgeOnlyBody =>
      'Žádné novinky ani nabídky. Jen připomínka, kterou nastavíš.';

  @override
  String get onboardingNudgeChangeTitle => 'Je na tobě';

  @override
  String get onboardingNudgeChangeBody =>
      'Posuň ji nebo vypni kdykoli v Nastavení.';

  @override
  String get onboardingNudgeAllow => 'Povolit oznámení';

  @override
  String get onboardingNudgeDeclined =>
      'Zatím bez připomínky. Zapnout ji můžeš kdykoli v Nastavení › Oznámení.';

  @override
  String get onboardingNudgeOffTitle => 'Oznámení jsou vypnutá';

  @override
  String onboardingNudgeOffBody(String system, String time) {
    return 'Byla vypnuta u budíku. Zapni je v Nastavení systému $system a připomínka přijde v $time.';
  }

  @override
  String get onboardingNudgeTurnOn => 'Zapnout';

  @override
  String get onboardingLocationRealTitle => 'Skutečná obloha';

  @override
  String get onboardingLocationRealBody =>
      'Večerní scéna zapadá s tvým západem slunce a probouzí se s tvým východem.';

  @override
  String get onboardingLocationMorningTitle => 'Ranní světlo';

  @override
  String get onboardingLocationMorningBody =>
      'Každé ráno ukáže, kdy je slunce venku, ať chytíš denní světlo brzy.';

  @override
  String get onboardingLocationSeasonsTitle => 'Tvoje roční období';

  @override
  String get onboardingLocationSeasonsBody =>
      'Přehledy staví délku tvých dnů vedle tvého spánku.';

  @override
  String get onboardingLocationFromZone => 'Podle časového pásma';

  @override
  String get onboardingLocationTitle => 'Tvoje vlastní obloha';

  @override
  String get onboardingLocationAllow => 'Povolit polohu';

  @override
  String onboardingLocationPrivacy(String system) {
    return 'Jen přibližně, kde jsi, a zůstane to v tomto telefonu. Teď se zeptá $system.';
  }

  @override
  String get onboardingLocationRefused =>
      'I to je v pořádku. Nastavení › Východ a západ může polohu použít později.';

  @override
  String onboardingLocationRefusedCity(String city) {
    return 'I to je v pořádku. Východ a západ slunce určí tvé časové pásmo, $city. Nastavení › Východ a západ může polohu použít později.';
  }

  @override
  String onboardingLocationSkyLabel(String month, String dayLength) {
    return '$month · $dayLength';
  }

  @override
  String get onboardingBuildingTitle => 'Sestavujeme tvůj plán';

  @override
  String get onboardingBuildingBody => 'Z tvých odpovědí, krok za krokem.';

  @override
  String get onboardingSeeMyPlan => 'Zobrazit můj plán';

  @override
  String onboardingPlanTargets(String wake, String goal) {
    return 'Vstávání $wake, $goal spánku';
  }

  @override
  String onboardingPlanTargetsResult(String bed, String lightsOut) {
    return 'do postele v $bed, zhasnuto do $lightsOut';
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
      other: '$count dalších',
      few: '$count další',
      one: '1 další',
    );
    return '$first, $second, $third a $_temp0';
  }

  @override
  String onboardingPlanConcernsResult(int count, String countWord) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'report sleduje všech $countWord',
      few: 'report sleduje všechny $countWord',
      two: 'report sleduje obojí',
      one: 'report to sleduje',
    );
    return '$_temp0';
  }

  @override
  String onboardingPlanCountWord(String count) {
    String _temp0 = intl.Intl.selectLogic(count, {
      '3': 'tři',
      '4': 'čtyři',
      '5': 'pět',
      '6': 'šest',
      '7': 'sedm',
      '8': 'osm',
      '9': 'devět',
      '10': 'deset',
      'other': '$count',
    });
    return '$_temp0';
  }

  @override
  String onboardingPlanRoomResult(int level) {
    return 'Puff zaznamená zvuky nad $level dB';
  }

  @override
  String onboardingPlanWatch(int count, String source) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$source, posledních $count nocí',
      few: '$source, poslední $count noci',
      one: '$source, minulá noc',
    );
    return '$_temp0';
  }

  @override
  String onboardingPlanWatchAverage(String asleep) {
    return 'průměrně $asleep';
  }

  @override
  String onboardingPlanWatchAverageGain(String asleep, String gain) {
    return 'průměrně $asleep · zbývá získat $gain';
  }

  @override
  String onboardingPlanSunrise(String time) {
    return 'Východ slunce u tebe: $time';
  }

  @override
  String onboardingPlanSmartWindow(String from, String wake) {
    return 'okno buzení $from – $wake';
  }

  @override
  String onboardingPlanWakeAt(String wake) {
    return 'vstávání v $wake';
  }

  @override
  String get onboardingConcernFallingAsleep => 'usínání';

  @override
  String get onboardingConcernWakingAtNight => 'buzení v noci';

  @override
  String get onboardingConcernWakingTired => 'únava po probuzení';

  @override
  String get onboardingConcernSnoring => 'chrápání';

  @override
  String get onboardingConcernUnderstandingSleep => 'pochopení spánku';

  @override
  String get onboardingConcernStress => 'stres';

  @override
  String get onboardingConcernLateScreens => 'obrazovky večer';

  @override
  String get onboardingConcernIrregularSchedule => 'nepravidelný režim';

  @override
  String get onboardingConcernRacingThoughts => 'neklidné myšlenky';

  @override
  String get onboardingConcernTemperature => 'teplota v pokoji';

  @override
  String get onboardingConcernPartner => 'partner';

  @override
  String get onboardingConcernChildren => 'děti';

  @override
  String get onboardingConcernPet => 'mazlíček';

  @override
  String get onboardingConcernNoise => 'hluk';

  @override
  String get onboardingConcernBathroomBreaks => 'toaleta v noci';

  @override
  String get onboardingConcernCaffeine => 'pozdní kofein';

  @override
  String get onboardingConcernAlcohol => 'alkohol';

  @override
  String get onboardingSummaryChapter => 'KAPITOLA 3 · TVŮJ PLÁN';

  @override
  String get onboardingSummaryTitle => 'Tvůj plán';

  @override
  String onboardingSummaryReminder(String time) {
    return 'Připomínka spánku v $time';
  }

  @override
  String get onboardingStagesApple => 'Fáze z tvých Apple Watch';

  @override
  String get onboardingStagesWatch => 'Fáze z tvých hodinek';

  @override
  String get onboardingSoundsPhone => 'Zvuky z telefonu';

  @override
  String get onboardingMovementPhone => 'Pohyb z telefonu na matraci';

  @override
  String get onboardingJournalNights => 'Noci přidané v Deníku';

  @override
  String get onboardingJournalMicOff =>
      'Mikrofon je vypnutý, takže telefon neměří';

  @override
  String get onboardingEveryNight => 'Každou noc';

  @override
  String onboardingGoalPerNight(String goal) {
    return '$goal za noc';
  }

  @override
  String onboardingSmartFrom(String time) {
    return 'Buzení od $time';
  }

  @override
  String get onboardingSignInFailed => 'Přihlášení se nezdařilo.';

  @override
  String get onboardingSignInTitle => 'Uchovej své noci';

  @override
  String get onboardingSignInBody =>
      'Tvoje noci i předplatné zůstanou u tvého účtu, v tomto telefonu i v dalším.';

  @override
  String get onboardingSignInApple => 'Přihlásit se přes Apple';

  @override
  String get onboardingSignInGoogle => 'Pokračovat přes Google';

  @override
  String get onboardingSignInEmail => 'Pokračovat e-mailem';

  @override
  String get onboardingSoundsGathering => 'Sbíráme zvuky noci';

  @override
  String get onboardingSoundsOfflineTitle => 'Zvuky potřebují připojení';

  @override
  String get onboardingSoundsFailedTitle => 'Zvuky se nepodařilo načíst';

  @override
  String get onboardingSoundsOfflineBody =>
      'GoodNight si zvuky noci stáhne jednou. Pak hrají i offline.';

  @override
  String get onboardingSoundsFailedBody =>
      'GoodNight to za chvíli zkusí znovu sám.';

  @override
  String onboardingTrialTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Prvních $count nocí máš zdarma',
      many: 'Prvních $count nocí máš zdarma',
      few: 'První $count noci máš zdarma',
      one: 'První noc máš zdarma',
    );
    return '$_temp0';
  }

  @override
  String get onboardingTrialTonight => 'Dnes v noci';

  @override
  String onboardingTrialNight(int night) {
    return 'Noc $night';
  }

  @override
  String get onboardingTrialOpensTitle => 'Dnes v noci: vše se odemkne';

  @override
  String get onboardingTrialOpensLine => 'Dnes nic neplatíš.';

  @override
  String onboardingTrialReminderTitle(int night) {
    return 'Noc $night: připomeneme se';
  }

  @override
  String get onboardingTrialReminderLine => 'Zpráva dva dny před koncem.';

  @override
  String get onboardingTrialCheckDate => 'Zkontroluj datum v Nastavení.';

  @override
  String onboardingTrialPlanTitle(int night) {
    return 'Po noci $night: začne tvůj plán';
  }

  @override
  String get onboardingTrialPlanLine =>
      'Zruš kdykoli předtím a nic se neúčtuje.';

  @override
  String onboardingTrialTryFor(String price) {
    return 'Vyzkoušet za $price';
  }

  @override
  String onboardingTrialNightsLabel(int count, int reminder) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count nocí zdarma od dnešní noci, s připomínkou v noci $reminder.',
      many:
          '$count noci zdarma od dnešní noci, s připomínkou v noci $reminder.',
      few: '$count noci zdarma od dnešní noci, s připomínkou v noci $reminder.',
      one: '1 noc zdarma od dnešní noci, s připomínkou v noci $reminder.',
    );
    return '$_temp0';
  }

  @override
  String onboardingTrialNightsLabelNoReminder(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nocí zdarma od dnešní noci.',
      many: '$count noci zdarma od dnešní noci.',
      few: '$count noci zdarma od dnešní noci.',
      one: '1 noc zdarma od dnešní noci.',
    );
    return '$_temp0';
  }

  @override
  String get reminderChannelName => 'Připomínka spánku';

  @override
  String get reminderChannelDescription => 'Upozornění před tvým časem spánku.';

  @override
  String get reminderNotificationTitle => 'Čas se zklidnit';

  @override
  String reminderNotificationBody(String time, String goal) {
    return 'Spánek v $time udrží tvůj cíl $goal.';
  }

  @override
  String get reminderUnreadable =>
      'Připomínku spánku se nepodařilo načíst. Zobrazujeme výchozí.';

  @override
  String get reminderNotSaved => 'Připomínku spánku se nepodařilo uložit.';

  @override
  String get reminderSection => 'Oznámení';

  @override
  String get reminderTitle => 'Připomínka spánku';

  @override
  String get reminderOff => 'Vyp.';

  @override
  String get reminderNotificationsOff =>
      'Oznámení jsou vypnutá: připomínka se nezobrazí.';

  @override
  String reminderSheetMessage(String time) {
    return 'Před spánkem v $time, podle času vstávání a cíle spánku.';
  }

  @override
  String reminderAt(String time) {
    return 'V $time';
  }

  @override
  String get reminderRemindMe => 'Připomenout';

  @override
  String reminderLeadBefore(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min předem',
      few: '$minutes min předem',
      one: '1 min předem',
    );
    return '$_temp0';
  }

  @override
  String get reminderRefusedTitle => 'Oznámení jsou vypnutá';

  @override
  String reminderRefusedMessage(String system) {
    return 'Připomínka je zapnutá, ale $system ji nezobrazí, dokud nepovolíš oznámení.';
  }

  @override
  String get reminderTurnOn => 'Zapnout';

  @override
  String get reminderNotNow => 'Teď ne';

  @override
  String get reviewTitle => 'Líbí se ti GoodNight?';

  @override
  String get reviewMessage => 'Tvoje odpověď nám pomůže se zlepšit.';

  @override
  String get reviewYes => 'Ano!';

  @override
  String get reviewNo => 'Moc ne';

  @override
  String get reviewClose => 'Zavřít';

  @override
  String get reviewThanksTitle => 'Díky, že nám to říkáš';

  @override
  String get reviewThanksMessage =>
      'Napiš nám, co zlepšit, a podíváme se na to.';

  @override
  String get reviewWriteToUs => 'Napsat nám';

  @override
  String get soundsSettingsUnreadable =>
      'Ukládání nahrávek se nepodařilo načíst. Zobrazujeme výchozí.';

  @override
  String get soundsSettingsNotSaved =>
      'Ukládání nahrávek se nepodařilo uložit.';

  @override
  String get soundsSettingsSection => 'Zvuky noci';

  @override
  String get soundsSaveClips => 'Ukládat nahrávky';

  @override
  String get soundsSaveClipsSubtitle =>
      'V obou případech se zvuky zaznamenají a nahrávky se odešlou k trénování GoodNight';

  @override
  String get soundsQuestionsTitle => 'Pomoz Puffovi se učit';

  @override
  String soundsQuestionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Třemi zvuky si nejsme jistí.',
      few: 'Třemi zvuky si nejsme jistí.',
      two: 'Dvěma zvuky si nejsme jistí.',
      one: 'Jedním zvukem si nejsme jistí.',
    );
    return '$_temp0';
  }

  @override
  String get soundsStopClip => 'Zastavit nahrávku';

  @override
  String get soundsPlayClip => 'Přehrát nahrávku';

  @override
  String get soundsQuestionsThanks => 'Díky! Puff se tak učí.';

  @override
  String get soundsYes => 'Ano';

  @override
  String get soundsNo => 'Ne';

  @override
  String get soundsWhatWasIt => 'Co to bylo?';

  @override
  String get soundsSomethingElse => 'Něco jiného';

  @override
  String get soundsAskSnoring => 'Bylo to chrápání?';

  @override
  String get soundsAskCough => 'Byl to kašel?';

  @override
  String get soundsAskSpeech => 'Bylo to mluvení?';

  @override
  String get soundsAskNoise => 'Byl to hlasitý hluk?';

  @override
  String get soundsKindSnoring => 'Chrápání';

  @override
  String get soundsKindCough => 'Kašel';

  @override
  String get soundsKindSpeech => 'Mluvení';

  @override
  String get soundsKindNoise => 'Hlasitý hluk';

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
    return '$kind · $amount · druh neznámý';
  }

  @override
  String get soundsChipAll => 'Vše';

  @override
  String get soundsChipNoise => 'Hluk';

  @override
  String get soundsNoClipsSnoring => 'Žádné nahrávky chrápání.';

  @override
  String get soundsNoClipsCough => 'Žádné nahrávky kašle.';

  @override
  String get soundsNoClipsSpeech => 'Žádné nahrávky mluvení.';

  @override
  String get soundsNoClipsNoise => 'Žádné nahrávky hluku.';

  @override
  String get soundsNoneSnoring => 'Žádné chrápání.';

  @override
  String get soundsNoneCough => 'Žádný kašel.';

  @override
  String get soundsNoneSpeech => 'Žádné mluvení.';

  @override
  String get soundsNoneNoise => 'Žádný hlasitý hluk.';

  @override
  String soundsSpan(String from, String to) {
    return '$from–$to';
  }

  @override
  String get soundsPageTitle => 'Zvuky noci';

  @override
  String get soundsDeleteFailed =>
      'Nahrávku se nepodařilo smazat. Zkus to znovu.';

  @override
  String get soundsNightGoneTitle => 'Tato noc už tu není';

  @override
  String get soundsNightGoneMessage => 'Možná byla smazána.';

  @override
  String get soundsBack => 'Zpět';

  @override
  String get soundsNightFailedTitle => 'Noc se nepodařilo otevřít';

  @override
  String get soundsNightFailedMessage => 'Vrať se a zkus to znovu.';

  @override
  String soundsHeaderClips(String night, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$night · $count nahrávek',
      few: '$night · $count nahrávky',
      one: '$night · 1 nahrávka',
    );
    return '$_temp0';
  }

  @override
  String soundsHeaderSounds(String night, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$night · $count zvuků',
      few: '$night · $count zvuky',
      one: '$night · 1 zvuk',
    );
    return '$_temp0';
  }

  @override
  String get soundsClipsOff =>
      '„Ukládat nahrávky“ je vypnuté, takže tyto zvuky nejde přehrát.';

  @override
  String get soundsSettingsLink => 'Nastavení';

  @override
  String soundsMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'A ještě $count zvuků.',
      few: 'A ještě $count zvuky.',
      one: 'A ještě 1 zvuk.',
    );
    return '$_temp0';
  }

  @override
  String get soundsPlay => 'Přehrát';

  @override
  String get soundsDelete => 'Smazat';

  @override
  String soundsDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Smazáno $count zvuků',
      few: 'Smazány $count zvuky',
      one: 'Nahrávka smazána',
    );
    return '$_temp0';
  }

  @override
  String get soundsUndo => 'Zpět';

  @override
  String soundsClipPlace(String time, int index, int total) {
    return '$time · $index z $total';
  }

  @override
  String get soundsClipNotPlayed => 'Nahrávku se nepodařilo přehrát.';

  @override
  String soundsDeleteSounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Smazat $count zvuků',
      few: 'Smazat $count zvuky',
      one: 'Smazat',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardTitle => 'Zvuky';

  @override
  String soundsCardShaded(String spans) {
    return 'Vystínováno: hrály tvoje zvuky, $spans.';
  }

  @override
  String soundsCardPlayedSpan(String from, String to) {
    return '$from – $to';
  }

  @override
  String get soundsCardAllNight =>
      'Tvoje zvuky hrály celou noc, takže jsme zvuky noci neposlouchali.';

  @override
  String get soundsCardListen => 'Poslechnout noc';

  @override
  String get soundsCardSee => 'Zobrazit zvuky noci';

  @override
  String soundsCardClips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nahrávek',
      few: '$count nahrávky',
      one: '1 nahrávka',
    );
    return '$_temp0';
  }

  @override
  String soundsCardSounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zvuků',
      few: '$count zvuky',
      one: '1 zvuk',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardNone => 'Žádné';

  @override
  String get soundsCardWearable =>
      'Chceš-li slyšet chrápání a mluvení, začni noc na kartě Dnes s telefonem na posteli.';

  @override
  String get soundsCardQuiet =>
      'Klidná noc. Žádné chrápání, kašel ani mluvení.';

  @override
  String get soundsCardSnoring => 'Chrápání';

  @override
  String soundsCardCoughs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zakašlání',
      few: 'Zakašlání',
      one: 'Kašel',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardTalking => 'Mluvení';

  @override
  String soundsCardNoises(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hlasitých zvuků',
      few: 'Hlasité zvuky',
      one: 'Hlasitý zvuk',
    );
    return '$_temp0';
  }

  @override
  String soundsCardCount(String value, String label) {
    return '$value $label';
  }

  @override
  String get soundsActivityPause => 'Pozastavit';

  @override
  String get soundsActivityPlay => 'Přehrát';

  @override
  String get soundsActivityStop => 'Zastavit';

  @override
  String get soundscapeMixSaved => 'Mix uložen.';

  @override
  String get soundscapeMixNotSaved => 'Mix se nepodařilo uložit.';

  @override
  String get soundscapeTryAgain => 'Zkusit znovu';

  @override
  String get soundscapeNotPlayed => 'Zvuky se nepodařilo přehrát.';

  @override
  String soundscapeNotDownloadedNamed(String name) {
    return 'Nepodařilo se stáhnout: $name.';
  }

  @override
  String get soundscapeNotDownloaded => 'Zvuky se nepodařilo stáhnout.';

  @override
  String get soundscapeGettingSounds => 'Stahování zvuků';

  @override
  String get soundscapeStopSounds => 'Zastavit zvuky';

  @override
  String get soundscapePlaySounds => 'Přehrát zvuky';

  @override
  String get soundscapeSaveMix => 'Uložit mix';

  @override
  String get soundscapeAllNight => 'Celou noc';

  @override
  String get soundscapeTimerTitle => 'Vypnout zvuky za';

  @override
  String get soundscapeAllSoundsTitle => 'Všechny zvuky';

  @override
  String get soundscapeAllSoundsMessage => 'Klepnutím přidáš zvuk do mixu.';

  @override
  String get soundscapeMixFullLead => 'Tvůj mix je plný.';

  @override
  String soundscapeMixFullMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pojme $count zvuků: vyndej jeden z kruhu a přidej jiný.',
      few: 'Pojme $count zvuky: vyndej jeden z kruhu a přidej jiný.',
      one: 'Pojme $count zvuk: vyndej jeden z kruhu a přidej jiný.',
    );
    return '$_temp0';
  }

  @override
  String soundscapeMinutesLeft(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Zbývá $minutes min',
      few: 'Zbývají $minutes min',
      one: 'Zbývá 1 min',
    );
    return '$_temp0';
  }

  @override
  String soundscapeControlLine(String title, String left) {
    return '$title · $left';
  }

  @override
  String soundscapeGetting(String title) {
    return 'Stahování: $title';
  }

  @override
  String soundscapePause(String title) {
    return 'Pozastavit: $title';
  }

  @override
  String soundscapePlay(String title) {
    return 'Přehrát: $title';
  }

  @override
  String get soundscapeCardTitle => 'Zvuky';

  @override
  String soundscapeCardOn(String title, String timer) {
    return 'Zvuky: $title, $timer';
  }

  @override
  String soundscapeCardOffLabel(String title) {
    return 'Zvuky: $title, vypnuto';
  }

  @override
  String get soundscapeCardOff => 'Vyp.';

  @override
  String get soundscapeCardAllNight =>
      'Tvoje zvuky hrají celou noc, takže dnes nebudeme poslouchat zvuky noci.';

  @override
  String get soundscapePageFailedTitle => 'Zvuky nejde otevřít';

  @override
  String get soundscapePageFailedMessage => 'Zavři aplikaci a otevři ji znovu.';

  @override
  String get soundscapePageLabel => 'ZVUKY';

  @override
  String get soundscapePlaybackChannel => 'Zvuky';

  @override
  String get soundscapePlaybackTitle => 'Tvoje zvuky hrají';

  @override
  String get soundscapeSaveMixTitle => 'Uložit mix';

  @override
  String get soundscapeSaveMixMessage => 'Pojmenuj svůj mix.';

  @override
  String get soundscapeRenameMixTitle => 'Přejmenovat mix';

  @override
  String get soundscapeRenameMixMessage => 'Dej tomuto mixu nový název.';

  @override
  String get soundscapeMixNameLabel => 'Název';

  @override
  String get soundscapeMixNameSave => 'Uložit';

  @override
  String get soundscapeMixRename => 'Přejmenovat';

  @override
  String get soundscapeMixDelete => 'Smazat';

  @override
  String get soundscapeMixDeleted => 'Mix smazán.';

  @override
  String get soundscapeUndo => 'Zpět';

  @override
  String get soundscapeMixNotDeleted => 'Mix se nepodařilo smazat.';

  @override
  String soundscapeMixesFull(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Máš $count uložených mixů. Jeden smaž, abys mohl uložit další.',
      many: 'Máš $count uloženého mixu. Jeden smaž, abys mohl uložit další.',
      few: 'Máš $count uložené mixy. Jeden smaž, abys mohl uložit další.',
      one: 'Máš $count uložený mix. Smaž ho, abys mohl uložit další.',
    );
    return '$_temp0';
  }

  @override
  String get soundscapeMixOptionsHint => 'Přejmenovat nebo smazat';

  @override
  String get subscriptionPlanMonthly => 'Měsíční';

  @override
  String get subscriptionPlanYearly => 'Roční';

  @override
  String get subscriptionPlanLifetime => 'Doživotní';

  @override
  String subscriptionPerMonth(String price) {
    return '$price/měs.';
  }

  @override
  String subscriptionPerYear(String price) {
    return '$price/rok';
  }

  @override
  String get subscriptionTitle => 'Odemkni GoodNight';

  @override
  String get subscriptionTitleTrial => 'Vyzkoušej GoodNight zdarma';

  @override
  String get subscriptionSubscribe => 'Předplatit';

  @override
  String subscriptionTryFor(String price) {
    return 'Vyzkoušet za $price';
  }

  @override
  String subscriptionTermsMonthly(String price) {
    return '$price. Obnovuje se měsíčně do zrušení.';
  }

  @override
  String subscriptionTermsYearly(String price) {
    return '$price. Obnovuje se ročně do zrušení.';
  }

  @override
  String subscriptionTermsTrialMonthly(String trial, String price) {
    return '$trial zdarma, pak $price. Obnovuje se měsíčně do zrušení.';
  }

  @override
  String subscriptionTermsTrialYearly(String trial, String price) {
    return '$trial zdarma, pak $price. Obnovuje se ročně do zrušení.';
  }

  @override
  String subscriptionDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dní',
      few: '$count dny',
      one: '1 den',
    );
    return '$_temp0';
  }

  @override
  String subscriptionWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count týdnů',
      few: '$count týdny',
      one: '1 týden',
    );
    return '$_temp0';
  }

  @override
  String subscriptionMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count měsíců',
      few: '$count měsíce',
      one: '1 měsíc',
    );
    return '$_temp0';
  }

  @override
  String subscriptionYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count let',
      few: '$count roky',
      one: '1 rok',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTrialChip(String trial) {
    return '$trial zdarma';
  }

  @override
  String get subscriptionNoTrial => 'bez zkušební doby';

  @override
  String get subscriptionToday => 'Dnes';

  @override
  String get subscriptionTodayFree => 'Plný přístup zdarma';

  @override
  String subscriptionDay(int day) {
    return 'Den $day';
  }

  @override
  String get subscriptionReminderLine => 'Dva dny předem ti připomeneme konec';

  @override
  String get subscriptionCheckDate => 'Zkontroluj datum v Nastavení';

  @override
  String subscriptionChargeLine(String price) {
    return 'Začne $price, pokud nezrušíš';
  }

  @override
  String subscriptionTodayPaid(String price) {
    return '$price, plný přístup';
  }

  @override
  String get subscriptionEveryMonth => 'Každý měsíc';

  @override
  String get subscriptionEveryYear => 'Každý rok';

  @override
  String subscriptionRenewsLine(String price) {
    return '$price se obnovuje do zrušení';
  }

  @override
  String subscriptionNothingBefore(int day) {
    return 'Zrušit můžeš kdykoli. Před dnem $day nic neplatíš.';
  }

  @override
  String get subscriptionCancelInSettings =>
      'Zrušit můžeš kdykoli v Nastavení.';

  @override
  String subscriptionFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dní zdarma',
      few: '$count dny zdarma',
      one: 'den zdarma',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count týdnů zdarma',
      few: '$count týdny zdarma',
      one: 'týden zdarma',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count měsíců zdarma',
      few: '$count měsíce zdarma',
      one: 'měsíc zdarma',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count let zdarma',
      few: '$count roky zdarma',
      one: 'rok zdarma',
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
    return 'Plán $trialPlan nabízí $trial. Plán $plan začíná dnes za $price.';
  }

  @override
  String subscriptionWinBackElsewhere(
    String trialPlan,
    String length,
    String plan,
    String price,
  ) {
    return 'Plán $trialPlan nabízí $length zdarma. Plán $plan začíná dnes za $price.';
  }

  @override
  String get subscriptionShieldTitle => 'Nic neplatíš';

  @override
  String subscriptionShieldLine(int day) {
    return 'před dnem $day';
  }

  @override
  String get subscriptionShieldCancelTitle => 'Zrušit';

  @override
  String get subscriptionShieldCancelLine => 'kdykoli';

  @override
  String subscriptionShieldRemind(int day, String price, int reminder) {
    return 'Zdarma do dne $day, pak $price, pokud nezrušíš. Připomeneme ti to v den $reminder.';
  }

  @override
  String subscriptionShieldCheckDate(int day, String price) {
    return 'Zdarma do dne $day, pak $price, pokud nezrušíš. Zkontroluj datum v Nastavení.';
  }

  @override
  String subscriptionShieldFree(int day, String price) {
    return 'Zdarma do dne $day, pak $price, pokud nezrušíš.';
  }

  @override
  String subscriptionShieldMonthly(String price) {
    return '$price dnes, pak každý měsíc do zrušení.';
  }

  @override
  String subscriptionShieldYearly(String price) {
    return '$price dnes, pak každý rok do zrušení.';
  }

  @override
  String get subscriptionNothingToRestore =>
      'Nenašli jsme žádné předplatné k obnovení.';

  @override
  String get subscriptionNotEntitled =>
      'Nákup proběhl, ale ještě není aktivní. Zkus Obnovit.';

  @override
  String get subscriptionPending =>
      'Čeká na schválení. GoodNight se otevře po schválení.';

  @override
  String get subscriptionOffline => 'Jsi offline. Připoj se a zkus to znovu.';

  @override
  String get subscriptionStoreUnavailable =>
      'Nákupy na tomto zařízení nejsou dostupné.';

  @override
  String get subscriptionPlanUnavailable => 'Tento plán teď není dostupný.';

  @override
  String get subscriptionAlreadyOwned => 'Tento plán už máš. Zkus Obnovit.';

  @override
  String get subscriptionFailed => 'Něco se pokazilo. Zkus to znovu.';

  @override
  String get subscriptionFinishFailed =>
      'Nepodařilo se dokončit. Zkus to znovu.';

  @override
  String get subscriptionTryAgain => 'Zkusit znovu';

  @override
  String get subscriptionLastStep => 'Poslední krok';

  @override
  String get subscriptionLoadFailedTitle => 'Plány se nepodařilo načíst';

  @override
  String get subscriptionLoadFailedMessage =>
      'Zkontroluj připojení a zkus to znovu.';

  @override
  String get subscriptionRestore => 'Obnovit';

  @override
  String get subscriptionRestoring => 'Obnovování…';

  @override
  String get subscriptionTerms => 'Podmínky';

  @override
  String get subscriptionPrivacy => 'Soukromí';

  @override
  String get subscriptionReminderChannel => 'Připomínka konce období zdarma';

  @override
  String get subscriptionReminderChannelInfo =>
      'Upozornění dva dny před koncem období zdarma.';

  @override
  String get subscriptionReminderTitle => 'Období zdarma končí za dva dny';

  @override
  String get subscriptionReminderBody => 'Když dnes zrušíš, nic nezaplatíš.';

  @override
  String subscriptionRowTitle(String plan) {
    return 'GoodNight $plan';
  }

  @override
  String subscriptionEnds(String date) {
    return 'Končí $date';
  }

  @override
  String subscriptionFreeUntil(String date) {
    return 'Zdarma do $date';
  }

  @override
  String subscriptionFreeUntilThen(String date, String price) {
    return 'Zdarma do $date, pak $price';
  }

  @override
  String subscriptionRenews(String date) {
    return 'Obnoví se $date';
  }

  @override
  String subscriptionRenewsAt(String date, String price) {
    return 'Obnoví se $date za $price';
  }

  @override
  String get subscriptionBillingIssue =>
      'Obchod nemohl strhnout poslední platbu. Aktualizuj ji ve Spravovat předplatné.';

  @override
  String get subscriptionManageFailed =>
      'Předplatné v obchodě se nepodařilo otevřít.';

  @override
  String get subscriptionSection => 'Předplatné';

  @override
  String get subscriptionManage => 'Spravovat předplatné';

  @override
  String get subscriptionDeleteTitle => 'Máš aktivní předplatné';

  @override
  String get subscriptionDeleteMessage =>
      'Smazáním účtu se nezruší. Obchod účtuje dál, dokud ho tam nezrušíš.';

  @override
  String get subscriptionDeleteContinue => 'Pokračovat ke smazání';

  @override
  String subscriptionStartFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Začít $count dní zdarma',
      few: 'Začít $count dny zdarma',
      one: 'Začít den zdarma',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Začít $count týdnů zdarma',
      few: 'Začít $count týdny zdarma',
      one: 'Začít týden zdarma',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Začít $count měsíců zdarma',
      few: 'Začít $count měsíce zdarma',
      one: 'Začít měsíc zdarma',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Začít $count let zdarma',
      few: 'Začít $count roky zdarma',
      one: 'Začít rok zdarma',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Plný přístup, $count dní zdarma',
      few: 'Plný přístup, $count dny zdarma',
      one: 'Plný přístup, den zdarma',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Plný přístup, $count týdnů zdarma',
      few: 'Plný přístup, $count týdny zdarma',
      one: 'Plný přístup, týden zdarma',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Plný přístup, $count měsíců zdarma',
      few: 'Plný přístup, $count měsíce zdarma',
      one: 'Plný přístup, měsíc zdarma',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Plný přístup, $count let zdarma',
      few: 'Plný přístup, $count roky zdarma',
      one: 'Plný přístup, rok zdarma',
    );
    return '$_temp0';
  }

  @override
  String subscriptionWinBackChip(String length) {
    return 'Vítej zpět · $length zdarma';
  }

  @override
  String subscriptionNothingBeforeDate(String date) {
    return 'Do $date nic neplatíš. Zrušit můžeš kdykoli.';
  }

  @override
  String subscriptionShieldLineDate(String date) {
    return 'před $date';
  }

  @override
  String subscriptionShieldRemindDate(
    String date,
    String price,
    String reminder,
  ) {
    return 'Zdarma do $date, pak $price, pokud nezrušíš. Dne $reminder ti to připomeneme.';
  }

  @override
  String subscriptionShieldCheckSettingsDate(String date, String price) {
    return 'Zdarma do $date, pak $price, pokud nezrušíš. Zkontroluj datum v Nastavení.';
  }

  @override
  String subscriptionShieldFreeDate(String date, String price) {
    return 'Zdarma do $date, pak $price, pokud nezrušíš.';
  }

  @override
  String sunUpSince(String time) {
    return 'Slunce vyšlo v $time.';
  }

  @override
  String sunUpSinceAbout(String time) {
    return 'Slunce vyšlo kolem $time.';
  }

  @override
  String sunSunriseAt(String time) {
    return 'Východ slunce v $time.';
  }

  @override
  String sunSunriseAtAbout(String time) {
    return 'Východ slunce kolem $time.';
  }

  @override
  String get sunDaylightNow =>
      'Deset minut denního světla teď ti pomůže večer usnout.';

  @override
  String get sunDaylightSoon =>
      'Deset minut denního světla brzy po východu ti pomůže večer usnout.';

  @override
  String get sunSection => 'Slunce a obloha';

  @override
  String get sunEstimated => 'Časy slunce jsou odhadnuté.';

  @override
  String get sunAllowLocationMessage =>
      'Povol polohu pro svůj vlastní východ a západ slunce.';

  @override
  String get sunAllowLocation => 'Povolit polohu';

  @override
  String get sunTimes => 'Východ a západ';

  @override
  String get sunNotKnownYet => 'Zatím neznámé';

  @override
  String get sunUpAllDay => 'Slunce celý den';

  @override
  String get sunDownAllDay => 'Celý den bez slunce';

  @override
  String sunAllDayFromTimeZone(String times) {
    return '$times, podle časového pásma';
  }

  @override
  String sunTimesFromTimeZone(String sunrise, String sunset) {
    return 'Kolem $sunrise a $sunset, podle časového pásma';
  }

  @override
  String get sunFromLocation => 'Podle tvé polohy';

  @override
  String sunTimesValue(String sunrise, String sunset) {
    return '$sunrise · $sunset';
  }

  @override
  String get tonightGoodMorning => 'Dobré ráno';

  @override
  String get tonightGoodAfternoon => 'Dobré odpoledne';

  @override
  String get tonightGoodEvening => 'Dobrý večer';

  @override
  String get tonightCheckIn => 'Jaká byla noc?';

  @override
  String get tonightSeeNight => 'Zobrazit mou noc';

  @override
  String get tonightStartSleep => 'Začít spánek';

  @override
  String tonightSourceAppleWatch(String source) {
    return 'Apple Watch · přes $source';
  }

  @override
  String tonightSourceWatch(String source) {
    return 'Tvoje hodinky · přes $source';
  }

  @override
  String get tonightTitle => 'Dnes';

  @override
  String tonightLastNightScore(int score) {
    return 'Minulá noc $score';
  }

  @override
  String get tonightAllowMicrophone => 'Povol mikrofon';

  @override
  String tonightNoPhoneWatch(String link) {
    return 'Tvoje noci přicházejí z hodinek. $link a měř i telefonem.';
  }

  @override
  String tonightNoPhoneJournal(String link) {
    return 'Tvoje noci přicházejí z Deníku. $link a měř telefonem.';
  }

  @override
  String get tonightLastNight => 'Minulá noc';

  @override
  String tonightTimeRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get tonightAsleep => 'spánku';

  @override
  String get tonightInBed => 'v posteli';

  @override
  String get tonightToFallAsleep => 'do usnutí';

  @override
  String get tonightEstimated => 'Odhad z telefonu';

  @override
  String get tonightTargetsSaveFailed =>
      'Tvoje cíle spánku se nepodařilo uložit.';

  @override
  String get tonightBedSheetTitle => 'Čas spánku';

  @override
  String tonightBedOutOfRange(String earliest, String latest) {
    return 'Čas spánku musí být mezi $earliest a $latest.';
  }

  @override
  String get tonightSave => 'Uložit';

  @override
  String get trackedNightWakeUpBy => 'Vstávat do';

  @override
  String trackedNightWakeUpByTime(String time) {
    return 'Vstávat do $time';
  }

  @override
  String get trackedNightAlarmOff => 'Vyp.';

  @override
  String get trackedNightAlarmTonight => 'Budík dnes v noci';

  @override
  String get trackedNightWindowOff => 'Vyp.';

  @override
  String trackedNightAlarmTooLate(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Může zvonit nejpozději $hours hodin po startu.',
      few: 'Může zvonit nejpozději $hours hodiny po startu.',
      one: 'Může zvonit nejpozději 1 hodinu po startu.',
    );
    return '$_temp0';
  }

  @override
  String trackedNightSmartWindow(String from, String wake) {
    return 'Mezi $from a $wake, v nejlehčí chvíli spánku.';
  }

  @override
  String get trackedNightAlarmNotificationsOff =>
      'Oznámení jsou vypnutá: Odložit a Vypnout jen v aplikaci.';

  @override
  String get trackedNightNoAlarmTonight =>
      'Dnes bez budíku. Ráno noc ukonči ručně.';

  @override
  String get trackedNightWakeSheetMessage =>
      'Chytré buzení může zazvonit dřív, nikdy později.';

  @override
  String trackedNightWakeTooLate(int hours, String latest) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other:
          'Může zvonit nejpozději $hours hodin po startu. Teď nejpozději v $latest.',
      few:
          'Může zvonit nejpozději $hours hodiny po startu. Teď nejpozději v $latest.',
      one:
          'Může zvonit nejpozději 1 hodinu po startu. Teď nejpozději v $latest.',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightSave => 'Uložit';

  @override
  String get trackedNightCheckInOpenFailedTitle => 'Noc se nepodařilo otevřít';

  @override
  String get trackedNightCheckInOpenFailedMessage => 'Vrať se a zkus to znovu.';

  @override
  String get trackedNightBack => 'Zpět';

  @override
  String get trackedNightFinishFailed =>
      'Noc se nepodařilo ukončit. Zkus to znovu.';

  @override
  String get trackedNightFinishFailedLater =>
      'Noc se nepodařilo ukončit. Zkus to znovu, nebo se vrať: ukončí se při dalším otevření GoodNight.';

  @override
  String get trackedNightBackToTonight => 'Zpět na Dnes';

  @override
  String get trackedNightGoodMorning => 'Dobré ráno';

  @override
  String get trackedNightHowDoYouFeel => 'Jak se cítíš?';

  @override
  String trackedNightCheckInNight(String night, String start, String end) {
    return '$night · $start – $end';
  }

  @override
  String get trackedNightNoteLabel => 'Poznámka';

  @override
  String get trackedNightNoteHint => 'Něco k této noci? (nepovinné)';

  @override
  String get trackedNightSeeMyNight => 'Zobrazit mou noc';

  @override
  String get trackedNightTagsTonight => 'Dnes';

  @override
  String trackedNightTagsHealthSource(String store) {
    return 'Tréninky a kroky pocházejí z $store.';
  }

  @override
  String get trackedNightTagsTitle => 'Štítky';

  @override
  String get trackedNightTagsEdit => 'Upravit';

  @override
  String get trackedNightTagsNone => 'Tato noc nemá štítky.';

  @override
  String trackedNightWorkoutAt(String time) {
    return 'Trénink $time';
  }

  @override
  String trackedNightWorkoutFrom(String time, String store) {
    return 'Trénink v $time pochází z $store.';
  }

  @override
  String get trackedNightDone => 'Hotovo';

  @override
  String get trackedNightDeleteFailed =>
      'Noc se nepodařilo smazat. Zkus to znovu.';

  @override
  String get trackedNightAnswerSaveFailed =>
      'Odpověď se nepodařilo uložit. Zkus to znovu.';

  @override
  String get trackedNightTagsSaveFailed =>
      'Štítky se nepodařilo uložit. Zkus to znovu.';

  @override
  String get trackedNightGoneTitle => 'Tato noc už tu není';

  @override
  String get trackedNightGoneMessage => 'Možná byla smazána.';

  @override
  String trackedNightStoppedPartial(String time) {
    return 'Zastaveno v $time · částečná noc';
  }

  @override
  String get trackedNightWhy => 'Proč';

  @override
  String get trackedNightSources => 'Zdroje';

  @override
  String get trackedNightHowWeMeasure => 'Jak měříme';

  @override
  String trackedNightInterruptedBanner(String time) {
    return 'GoodNight se zastavil v $time, takže zbytek noci se nezměřil. Tohle stihl zachytit.';
  }

  @override
  String get trackedNightNoMovementTitle => 'Žádný pohyb';

  @override
  String get trackedNightNoMovementMessage =>
      'Dnes polož telefon na matraci k polštáři, displejem dolů.';

  @override
  String get trackedNightStages => 'Fáze';

  @override
  String trackedNightMeasuredSpan(String start, String end) {
    return 'Změřeno $start – $end';
  }

  @override
  String trackedNightInBed(String duration) {
    return '$duration v posteli';
  }

  @override
  String get trackedNightFeltAwful => 'Ráno: hrozně';

  @override
  String get trackedNightFeltPoor => 'Ráno: špatně';

  @override
  String get trackedNightFeltOkay => 'Ráno: ujde to';

  @override
  String get trackedNightFeltGood => 'Ráno: dobře';

  @override
  String get trackedNightFeltGreat => 'Ráno: skvěle';

  @override
  String get trackedNightDeleteNight => 'Smazat noc';

  @override
  String trackedNightAsleepUntil(String time) {
    return 'Spánek do $time';
  }

  @override
  String get trackedNightTimeAsleep => 'Doba spánku';

  @override
  String get trackedNightFellAsleepIn => 'Usínání';

  @override
  String get trackedNightNotRecorded => 'Nezaznamenáno';

  @override
  String get trackedNightNeverSettled => 'Bez usnutí';

  @override
  String get trackedNightEfficiency => 'Efektivita';

  @override
  String trackedNightEfficiencyValue(int percent) {
    return '$percent %';
  }

  @override
  String get trackedNightWokeUp => 'Probuzení';

  @override
  String trackedNightAwakenings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count×',
      few: '$count×',
      one: '1×',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightLowestHeartRate => 'Nejnižší tep';

  @override
  String trackedNightHeartRateValue(int rate) {
    return '$rate bpm';
  }

  @override
  String get trackedNightHeartRateVariability => 'Variabilita tepu';

  @override
  String trackedNightHrvValue(int milliseconds) {
    return '$milliseconds ms';
  }

  @override
  String get trackedNightHowWeMeasureMessage => 'Fáze z telefonu jsou odhady.';

  @override
  String get trackedNightGotIt => 'Rozumím';

  @override
  String get trackedNightMovementTitle => 'Pohyb';

  @override
  String get trackedNightMovementBody =>
      'Na matraci telefon cítí, jak se otáčíš. Dlouhé chvíle klidu se počítají jako lehký nebo hluboký spánek.';

  @override
  String get trackedNightSoundTitle => 'Zvuk';

  @override
  String get trackedNightSoundBody => 'Mikrofon slyší, jak hlučno je v pokoji.';

  @override
  String get trackedNightEstimateTitle => 'Odhad, ne diagnóza';

  @override
  String get trackedNightEstimateBody =>
      'Telefon REM spánek nevidí. Hodinky se snímačem tepu měří přesněji.';

  @override
  String trackedNightSourcesMessage(String watch, String store) {
    return 'Tuto noc měřilo zařízení $watch. GoodNight ji načetl z $store.';
  }

  @override
  String trackedNightSourcesStages(String watch) {
    return 'Ze zařízení $watch, které měří podle tepu.';
  }

  @override
  String trackedNightSourcesTimesOnly(String watch) {
    return 'Zařízení $watch dalo jen časy spánku, bez fází.';
  }

  @override
  String get trackedNightSourcesHeartRateTitle => 'Tep';

  @override
  String trackedNightSourcesHeartRate(String watch, String store) {
    return 'Ze zařízení $watch, načteno z $store.';
  }

  @override
  String get trackedNightSourcesSoundsTitle => 'Zvuky';

  @override
  String get trackedNightSourcesSoundsPhone => 'Z telefonu na tvé posteli.';

  @override
  String get trackedNightSourcesSoundsNone =>
      'Začni noc na kartě Dnes s telefonem na posteli a uslyšíme chrápání i mluvení.';

  @override
  String get trackedNightSourcePhoneLowSignal => 'Telefon · jen časy, bez fází';

  @override
  String get trackedNightSourcePhoneTimes => 'Telefon · jen časy';

  @override
  String get trackedNightSourcePhoneStages => 'Telefon · odhad fází';

  @override
  String get trackedNightSourceManual => 'Ručně · jen časy';

  @override
  String trackedNightSourceHealthTimes(String store) {
    return '$store · jen časy';
  }

  @override
  String trackedNightSourceWatch(String watch, String store) {
    return '$watch · přes $store';
  }

  @override
  String trackedNightSourceWatchTimes(String watch, String store) {
    return '$watch · přes $store · jen časy';
  }

  @override
  String trackedNightTitle(String weekday) {
    return 'Noc, $weekday';
  }

  @override
  String trackedNightOlderTitle(String weekday, String date) {
    return '$date $weekday';
  }

  @override
  String get trackedNightScorePartial => 'Částečné';

  @override
  String get trackedNightScorePoor => 'Slabé';

  @override
  String get trackedNightScoreFair => 'Průměrné';

  @override
  String get trackedNightScoreGood => 'Dobré';

  @override
  String get trackedNightScoreGreat => 'Skvělé';

  @override
  String get trackedNightScoreTooShort => 'Příliš krátké';

  @override
  String get trackedNightMicrophoneDenied =>
      'Zapni mikrofon v Nastavení, aby šlo noc změřit.';

  @override
  String get trackedNightAlarmUnsupported =>
      'Tento telefon nemůže nastavit budík. Dnes ho vypni.';

  @override
  String get trackedNightStartFailed =>
      'Noc se nepodařilo spustit. Zkus to znovu.';

  @override
  String get trackedNightNotificationsOffTitle => 'Oznámení jsou vypnutá';

  @override
  String get trackedNightNotificationsOffMessage =>
      'Budík i tak zazvoní, ale zamčený telefon neukáže Odložit ani Vypnout. Zapni je, ať ho vypneš ze zamčené obrazovky.';

  @override
  String get trackedNightTurnOn => 'Zapnout';

  @override
  String get trackedNightStartAnyway => 'Přesto začít';

  @override
  String get trackedNightSetupTitle => 'Před spaním';

  @override
  String get trackedNightPlacementTitle => 'Telefon na matraci';

  @override
  String get trackedNightPlacementMessage =>
      'U polštáře, displejem dolů. Cítí tvůj pohyb a slyší pokoj.';

  @override
  String get trackedNightCharging => 'Nabíjí se. Na noc je vše připraveno.';

  @override
  String get trackedNightPlugInTitle => 'Připoj nabíječku';

  @override
  String get trackedNightPlugInMessage =>
      'Měření celou noc spotřebuje hodně baterie.';

  @override
  String get trackedNightStart => 'Start';

  @override
  String get trackedNightShortTitle => 'Krátká noc';

  @override
  String trackedNightShortMessage(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minut je na změření noci málo. Zahodit ji?',
      few: '$minutes minuty jsou na změření noci málo. Zahodit ji?',
      one: '1 minuta je na změření noci málo. Zahodit ji?',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightDiscard => 'Zahodit';

  @override
  String get trackedNightKeepIt => 'Ponechat';

  @override
  String get trackedNightDiscardFailed => 'Noc se nepodařilo zahodit.';

  @override
  String trackedNightNotKept(String day) {
    return 'Neuloženo: na den $day už noc máš';
  }

  @override
  String get trackedNightNoAlarm => 'Bez budíku';

  @override
  String trackedNightSmartFrom(String time) {
    return 'Buzení od $time';
  }

  @override
  String trackedNightRingsAgainAt(String time) {
    return 'Znovu zazvoní v $time';
  }

  @override
  String trackedNightWakeUpByRangAt(String wake, String rang) {
    return 'Vstávat do $wake · zvonil v $rang';
  }

  @override
  String trackedNightRangAt(String time) {
    return 'zvonil v $time';
  }

  @override
  String get trackedNightSnoozed => 'Odloženo';

  @override
  String trackedNightSnooze(String duration) {
    return 'Odložit o $duration';
  }

  @override
  String get trackedNightNoSnoozesLeft => 'Žádné další odložení';

  @override
  String get trackedNightHoldToStop => 'Podrž a vypni';
}
