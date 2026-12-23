// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Slovak (`sk`).
class AppLocalizationsSk extends AppLocalizations {
  AppLocalizationsSk([String locale = 'sk']) : super(locale);

  @override
  String get accountDeleteRemovesData => 'Tvoje údaje v aplikácii';

  @override
  String accountDeleteRemovesSignIn(String email) {
    return 'Tvoje prihlásenie ($email)';
  }

  @override
  String get accountDeleteSubscriptionNote =>
      'Týmto sa predplatné nezruší: platby pokračujú cez obchod s aplikáciami, kým ho tam nezrušíš.';

  @override
  String get accountDeleteTitle => 'Zmazať účet';

  @override
  String get accountDeleteGuestTitle => 'Zmazať moje údaje';

  @override
  String get accountDeleteIntro =>
      'Týmto sa z našich serverov hneď a natrvalo zmaže:';

  @override
  String get accountDeleteAfter =>
      'Nasleduje odhlásenie. Nedá sa to vrátiť späť.';

  @override
  String get accountDeleteAlmostDone =>
      'Takmer hotovo: údaje sú zmazané, ale prihlásenie ešte nie. Skús to znova a dokonči to.';

  @override
  String get accountDeleteFinish => 'Skúsiť znova';

  @override
  String get accountDeleteConfirmTitle => 'Zmazať všetko?';

  @override
  String get accountDeleteConfirmBody => 'Tvoje údaje budú navždy preč.';

  @override
  String get accountDeleteConfirmAppleBody =>
      'Tvoje údaje budú navždy preč. Potvrď to prihlásením cez Apple.';

  @override
  String get accountDeleteConfirm => 'Zmazať';

  @override
  String get accountDeleteSignInTitle => 'Potvrď, že si to ty';

  @override
  String get accountDeletePasswordBody => 'Na zmazanie účtu zadaj heslo.';

  @override
  String get accountDeleteSignInBody => 'Na zmazanie účtu sa znova prihlás.';

  @override
  String get accountDeleteSignInGoogleBody =>
      'Na zmazanie účtu sa znova prihlás cez Google.';

  @override
  String get accountDeleteSignInAppleBody =>
      'Na zmazanie účtu sa znova prihlás cez Apple.';

  @override
  String get accountDeleteSignInOr => 'alebo';

  @override
  String get accountDeleteUnavailable =>
      'Mazanie účtov zatiaľ nie je dostupné, takže sa nič nezmazalo.';

  @override
  String get accountDeleteOffline =>
      'Si offline, takže sa nič nezmazalo. Pripoj sa na internet a skús to znova.';

  @override
  String get accountDeletePasswordWrong => 'Nesprávne heslo';

  @override
  String get accountDeleteOtherAccount =>
      'To je iný účet. Prihlás sa tým, ktorý používaš tu.';

  @override
  String get accountDeleteTooManyRequests =>
      'Príliš veľa pokusov. Skús to neskôr';

  @override
  String get accountDeleteFailed => 'Údaje sa nepodarilo zmazať. Skús to znova';

  @override
  String get accountPrivacyTitle => 'Súkromie';

  @override
  String get accountPrivacyShareUsage => 'Zdieľať údaje o používaní';

  @override
  String get accountPrivacyShareUsageInfo =>
      'Používanie, hlásenia o pádoch a výsledky nocí';

  @override
  String get accountPrivacyPolicy => 'Zásady ochrany súkromia';

  @override
  String get accountPrivacySaveFailed =>
      'Voľbu sa nepodarilo uložiť. Skús to znova';

  @override
  String get accountDeleteAlmostDoneTitle => 'Takmer hotovo';

  @override
  String get accountDeleteAlmostDoneBody =>
      'údaje sú zmazané, ale prihlásenie ešte nie. Skús to znova a dokonči to.';

  @override
  String get accountKeepNightsTitle => 'Uchovaj si svoje noci';

  @override
  String get accountKeepNightsMessage =>
      'Účet uchová tvoje noci, aj keď zmeníš telefón.';

  @override
  String get accountDeletedTitle => 'Účet zmazaný';

  @override
  String get accountDeletedMessage =>
      'Tvoje noci sú preč z tohto telefónu aj z nášho servera.';

  @override
  String get accountDeletedStartAgain => 'Začať odznova';

  @override
  String get accountSettingsTitle => 'Nastavenia';

  @override
  String get accountSettingsAccount => 'Účet';

  @override
  String get accountSettingsHelp => 'Pomoc';

  @override
  String get accountSettingsHelpFeedback => 'Pomoc a spätná väzba';

  @override
  String get accountSettingsDataPrivacy => 'Údaje a súkromie';

  @override
  String get accountCreate => 'Vytvoriť účet';

  @override
  String get accountCreateInfo => 'Uchovaj si noci aj po zmene telefónu';

  @override
  String get accountSignIn => 'Prihlásiť sa';

  @override
  String get accountSignedIn => 'Prihlásené';

  @override
  String get accountSignOut => 'Odhlásiť sa';

  @override
  String get accountMethodEmail => 'E-mail';

  @override
  String get accountShareAnalytics => 'Zdieľať analytiku používania';

  @override
  String get accountShareAnalyticsInfoAppleHealth =>
      'Nikdy hodnoty z Apple Health ani nahrávky';

  @override
  String get accountShareAnalyticsInfoHealthConnect =>
      'Nikdy hodnoty z Health Connect ani nahrávky';

  @override
  String get alarmNotificationTitle => 'Dobré ráno';

  @override
  String get alarmNotificationSnooze => 'Odložiť';

  @override
  String get alarmNotificationStop => 'Vypnúť';

  @override
  String get alarmChannel => 'Budík';

  @override
  String get alarmSettingsUnreadable =>
      'Nastavenia budíka sa nepodarilo načítať. Zobrazujeme predvolené.';

  @override
  String get alarmSettingsNotSaved => 'Nastavenia budíka sa nepodarilo uložiť.';

  @override
  String get alarmSection => 'Budík';

  @override
  String get alarmNotificationsOffLead => 'Upozornenia sú vypnuté:';

  @override
  String get alarmNotificationsOffMessage =>
      'Odložiť a Vypnúť len v aplikácii.';

  @override
  String get alarmTurnOn => 'Zapnúť';

  @override
  String get alarmSmartWindow => 'Okno budenia';

  @override
  String get alarmSmartWindowOff => 'Zvoní v čase vstávania';

  @override
  String get alarmSmartWindowOn => 'Odtiaľto začína príprava na noc';

  @override
  String get alarmSmartWindowMessage =>
      'Tu sa každú noc začína príprava na noc.';

  @override
  String get alarmSnooze => 'Odloženie';

  @override
  String get alarmSnoozeMessage => 'Po akom čase zazvoní znova.';

  @override
  String get alarmSnoozeLimit => 'Limit odloženia';

  @override
  String get alarmSnoozeLimitMessage =>
      'Po poslednom odložení ponúkne budík len Vypnúť.';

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
      many: '$count odloženia',
      few: '$count odloženia',
      one: '1 odloženie',
    );
    return '$_temp0';
  }

  @override
  String get announcementsChannelName => 'Novinky z GoodNight';

  @override
  String get announcementsChannelDescription => 'Nové zvuky, funkcie a tipy.';

  @override
  String get appTitle => 'GoodNight';

  @override
  String get appStartFailedTitle => 'Nedá sa spustiť';

  @override
  String get appStartFailedMessage => 'Skontroluj pripojenie a skús to znova.';

  @override
  String get appTryAgain => 'Skúsiť znova';

  @override
  String get authSignIn => 'Prihlásiť sa';

  @override
  String get authSignUp => 'Vytvoriť účet';

  @override
  String get authSignInWithEmail => 'Prihlásiť sa e-mailom';

  @override
  String get authEmail => 'E-mail';

  @override
  String get authPassword => 'Heslo';

  @override
  String get authForgotPassword => 'Zabudnuté heslo?';

  @override
  String get authSwitchToSignUp => 'Nemáš účet? Vytvor si ho';

  @override
  String get authSwitchToSignIn => 'Už máš účet? Prihlás sa';

  @override
  String get authContinueWithGoogle => 'Pokračovať cez Google';

  @override
  String get authContinueWithApple => 'Pokračovať cez Apple';

  @override
  String get authUseEmail => 'Použiť e-mail';

  @override
  String get authOtherOptions => 'Ďalšie možnosti';

  @override
  String get authContinueAsGuest => 'Pokračovať ako hosť';

  @override
  String get authSigningIn => 'Prihlasovanie…';

  @override
  String authTerms(String terms, String privacy) {
    return 'Pokračovaním súhlasíš s $terms a $privacy.';
  }

  @override
  String get authTermsLink => 'Podmienkami';

  @override
  String get authPrivacyLink => 'Zásadami ochrany súkromia';

  @override
  String get authInvalidEmail => 'Zadaj platný e-mail';

  @override
  String get authShortPassword => 'Použi aspoň 6 znakov';

  @override
  String get authResetSent => 'E-mail na obnovenie hesla bol odoslaný';

  @override
  String get authSignInFailed => 'Prihlásenie sa nedokončilo. Skús to znova.';

  @override
  String get authLinkFailed => 'Prihlásenie sa nepodarilo. Skús to znova.';

  @override
  String get authNotNow => 'Teraz nie';

  @override
  String get authReplaceGuestTitle => 'Použiť existujúci účet?';

  @override
  String get authReplaceGuestBody =>
      'Tvoje noci v tomto telefóne zostanú. Odteraz platia nastavenia účtu.';

  @override
  String get authReplaceGuestConfirm => 'Použiť existujúci účet';

  @override
  String get authVerifyEmailTitle => 'Skontroluj e-mail';

  @override
  String get authVerifyEmailBody =>
      'Ťukni na odkaz, ktorý sme ti poslali, a dokonči vytvorenie účtu. Hneď ako sa potvrdí, pokračujeme.';

  @override
  String get authSentTo => 'Odoslané na';

  @override
  String get authWaitingForVerification => 'Čakáme na potvrdenie…';

  @override
  String get authResendEmail => 'Poslať znova';

  @override
  String authResendIn(String seconds) {
    return 'Znova o $seconds s';
  }

  @override
  String get authEmailSent => 'E-mail odoslaný';

  @override
  String get authUseAnotherAccount => 'Použiť iný e-mail';

  @override
  String get authChangeEmailTitle => 'Zmeniť e-mail';

  @override
  String get authChangeEmailBody =>
      'Pošleme nový odkaz. Tvoje údaje zostanú v tomto účte.';

  @override
  String get authNewEmail => 'Nový e-mail';

  @override
  String get authSendLink => 'Poslať odkaz';

  @override
  String get authSignOutInstead => 'Radšej sa odhlásiť';

  @override
  String get authVerificationFailed => 'Niečo sa pokazilo. Skús to znova.';

  @override
  String get authTooManyEmails => 'Pred ďalším e-mailom chvíľu počkaj.';

  @override
  String get authErrorWrongCredentials => 'Nesprávny e-mail alebo heslo';

  @override
  String get authErrorEmailInUse => 'Tento e-mail je už zaregistrovaný';

  @override
  String get authErrorWeakPassword => 'Heslo je príliš slabé';

  @override
  String get authErrorInvalidEmail => 'E-mailová adresa nie je platná';

  @override
  String get authErrorRecentLogin => 'Ak chceš pokračovať, znova sa prihlás';

  @override
  String get authErrorSignIn => 'Prihlásenie sa nepodarilo. Skús to znova';

  @override
  String get authErrorGeneric => 'Niečo sa pokazilo. Skús to znova';

  @override
  String get authSignInWithApple => 'Prihlásiť sa cez Apple';

  @override
  String get authEmailHint => 'ty@example.com';

  @override
  String get authPasswordHint => 'Aspoň 6 znakov';

  @override
  String get authOrWithEmail => 'alebo e-mailom';

  @override
  String get backupNotYet => 'Zatiaľ nezálohované';

  @override
  String get backupJustNow => 'Záloha · práve teraz';

  @override
  String backupMinutesAgo(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Záloha · pred $minutes min',
      many: 'Záloha · pred $minutes min',
      few: 'Záloha · pred $minutes min',
      one: 'Záloha · pred 1 min',
    );
    return '$_temp0';
  }

  @override
  String backupHoursAgo(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Záloha · pred $hours h',
      many: 'Záloha · pred $hours h',
      few: 'Záloha · pred $hours h',
      one: 'Záloha · pred 1 h',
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
      other: 'Záloha · pred $days dňami',
      many: 'Záloha · pred $days dňa',
      few: 'Záloha · pred $days dňami',
      one: 'Záloha · pred 1 dňom',
    );
    return '$_temp0';
  }

  @override
  String get backupExport => 'Exportovať moje noci';

  @override
  String get backupExportInfo => 'Súhrn každej noci ako CSV a JSON';

  @override
  String get backupDeleteAll => 'Zmazať všetky noci';

  @override
  String get backupDeleteAllTitle => 'Zmazať všetky noci?';

  @override
  String get backupDeleteAllMessage =>
      'Zmizne každá noc, nahrávka aj záznam, v tomto telefóne aj na našom serveri. Účet a nastavenia zostanú.';

  @override
  String get backupDeleteAllFailed =>
      'Všetky noci sa nepodarilo zmazať. Skús to znova.';

  @override
  String get backupExportFailed =>
      'Noci sa nepodarilo exportovať. Skús to znova.';

  @override
  String get backupDeletedAll => 'Všetky noci zmazané';

  @override
  String get captureNotificationChannel => 'Noc';

  @override
  String get captureNotificationTitle => 'Sledujeme tvoju noc';

  @override
  String get captureMicrophoneOff => 'Mikrofón je vypnutý.';

  @override
  String get captureMicrophoneOffMessage => 'Bez neho sa noc nedá zmerať.';

  @override
  String get captureAllowMicrophone => 'Povoliť mikrofón';

  @override
  String get commonCancel => 'Zrušiť';

  @override
  String get commonRetry => 'Znova';

  @override
  String get coreStageAwake => 'Bdenie';

  @override
  String get coreStageRem => 'REM';

  @override
  String get coreStageLight => 'Ľahký';

  @override
  String get coreStageDeep => 'Hlboký';

  @override
  String coreStageDuration(String stage, String duration) {
    return '$stage $duration';
  }

  @override
  String coreStagesLabel(String summary) {
    return 'Fázy spánku: $summary';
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
  String get coreSoundSnoring => 'Chrápanie';

  @override
  String get coreSoundCough => 'Kašeľ';

  @override
  String get coreSoundTalking => 'Rozprávanie';

  @override
  String get coreSoundNoise => 'Hluk';

  @override
  String coreSoundHeard(String sound) {
    return '$sound, zachytené';
  }

  @override
  String get coreBed => 'Spánok';

  @override
  String get coreWake => 'Vstávanie';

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
  String get coreHoldKeep => 'Drž ďalej…';

  @override
  String get coreClipDelete => 'Zmazať';

  @override
  String coreClipPlayed(String position, String length) {
    return 'Prehrané $position z $length';
  }

  @override
  String get coreClipPrevious => 'Predchádzajúca nahrávka';

  @override
  String get coreClipNext => 'Ďalšia nahrávka';

  @override
  String get corePause => 'Pozastaviť';

  @override
  String get corePlay => 'Prehrať';

  @override
  String get coreClose => 'Zavrieť';

  @override
  String get coreBack => 'Späť';

  @override
  String get coreSettings => 'Nastavenia';

  @override
  String get coreTurnOn => 'Zapnúť';

  @override
  String get corePlacementLabel =>
      'Telefón na matraci pri vankúši, displejom nadol';

  @override
  String get coreTabTonight => 'Dnes';

  @override
  String get coreTabJournal => 'Denník';

  @override
  String get coreTabInsights => 'Prehľady';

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
  String get coreSoundsNone => 'Zvuky: žiadne';

  @override
  String coreSoundsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zvuky: $count počas noci',
      many: 'Zvuky: $count počas noci',
      few: 'Zvuky: $count počas noci',
      one: 'Zvuky: 1 počas noci',
    );
    return '$_temp0';
  }

  @override
  String get corePlayMusic => 'Pustiť hudbu';

  @override
  String get coreMuteMusic => 'Stlmiť hudbu';

  @override
  String coreProgressSteps(int done, int steps) {
    return '$done z $steps';
  }

  @override
  String get coreMetricNoValue => 'bez hodnoty';

  @override
  String get coreMetricBetter => 'lepšie';

  @override
  String get coreMetricWorse => 'horšie';

  @override
  String get coreHours => 'Hodiny';

  @override
  String get coreMinutes => 'Minúty';

  @override
  String get coreHoursUnit => 'h';

  @override
  String get coreMinutesUnit => 'min';

  @override
  String get coreAmPm => 'AM alebo PM';

  @override
  String get coreMoodAwful => 'Hrozne';

  @override
  String get coreMoodPoor => 'Zle';

  @override
  String get coreMoodOkay => 'Ujde to';

  @override
  String get coreMoodGood => 'Dobre';

  @override
  String get coreMoodGreat => 'Skvele';

  @override
  String get coreMoodLabel => 'Ako sa cítiš';

  @override
  String coreTimeRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get coreDeleteNightTitle => 'Zmazať túto noc?';

  @override
  String coreDeleteNightMessage(String day, String times) {
    return '$day, $times. Nebude sa dať obnoviť.';
  }

  @override
  String get coreDeleteNight => 'Zmazať noc';

  @override
  String get coreKeepIt => 'Ponechať';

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
  String get coreSunset => 'Západ slnka';

  @override
  String get coreSunrise => 'Východ slnka';

  @override
  String coreSunsetTime(String time) {
    return 'Západ slnka $time';
  }

  @override
  String coreSunriseTime(String time) {
    return 'Východ slnka $time';
  }

  @override
  String get corePuffIdle => 'Puff, v pokoji';

  @override
  String get corePuffSleepy => 'Puff, ospalý';

  @override
  String get corePuffAsleep => 'Puff, spí';

  @override
  String get corePuffWaking => 'Puff, prebúdza sa';

  @override
  String get corePuffHappy => 'Puff, šťastný';

  @override
  String get corePuffConcerned => 'Puff, ustarostený';

  @override
  String get corePuffCelebrating => 'Puff, oslavuje';

  @override
  String get coreSleepWaveWaves =>
      'Spánok prichádza vo vlnách, približne každých 90 minút.';

  @override
  String get coreSleepWaveLightDeep =>
      'Ľahký, potom hlboký, potom znova ľahký.';

  @override
  String get coreSleepWaveHeavy =>
      'Ťažké je práve prebudenie z hlbokého spánku.';

  @override
  String coreSleepWaveWakeUpBy(String time) {
    return 'Vstávaš do $time. Noc plynie ďalej.';
  }

  @override
  String coreSleepWaveValley(String time) {
    return 'Obyčajný budík o $time by trafil hlboké údolie.';
  }

  @override
  String coreSleepWaveWaits(String time) {
    return 'Od $time čaká na tvoju najľahšiu chvíľu.';
  }

  @override
  String get coreSleepWaveEarly =>
      'O chvíľku skôr, v ľahkom spánku: lepšie ráno, nie stratený spánok.';

  @override
  String get coreSleepWaveWhatIf => 'ČO KEBY';

  @override
  String coreSleepWavePlain(String time) {
    return 'Obyčajný budík o $time: ťažké vstávanie';
  }

  @override
  String get coreSleepWavePlainAlarm => 'obyčajný budík';

  @override
  String coreSleepWaveWakeBy(String time) {
    return 'Vstať do $time';
  }

  @override
  String get coreSleepWaveLight => 'ľahký';

  @override
  String get coreSleepWaveDeep => 'hlboký';

  @override
  String get coreSleepWaveCycle => 'asi 90 min';

  @override
  String get coreTourPhoneRests =>
      'Telefón leží na matraci, pri tvojom vankúši.';

  @override
  String get coreTourFeelsBreathing =>
      'Cíti tvoj pokojný dych a drobné pohyby.';

  @override
  String get coreTourBecomeStages =>
      'Z nich vzniknú fázy spánku: ľahký, hlboký, bdenie.';

  @override
  String get coreTourMicrophone => 'Mikrofón noc tiež počuje.';

  @override
  String get coreTourSoundsKinds => 'Chrápanie, kašeľ, pár slov zo spánku.';

  @override
  String get coreTourEachLands =>
      'Každý zvuk sa zapíše do noci, vo svojom čase.';

  @override
  String get coreTourBreathing => 'Dych, pohyb';

  @override
  String get coreTourStages => 'Fázy';

  @override
  String get coreTapToSkip => 'Ťuknutím preskočíš';

  @override
  String get coreTourNightTitle => 'Noc, piatok';

  @override
  String get coreTourScoreWord => 'Dobré';

  @override
  String get coreTourSource => 'Telefón · odhad fáz';

  @override
  String get coreTourHowWeMeasure => 'Ako meriame';

  @override
  String coreTourInBed(String duration) {
    return '$duration v posteli';
  }

  @override
  String coreClips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nahrávok',
      many: '$count nahrávky',
      few: '$count nahrávky',
      one: '1 nahrávka',
    );
    return '$_temp0';
  }

  @override
  String get coreTourTimeAsleep => 'Čas spánku';

  @override
  String get coreTourFellAsleepIn => 'Zaspávanie';

  @override
  String get coreTourEfficiency => 'Efektivita';

  @override
  String get coreTourWokeUp => 'Prebudenia';

  @override
  String coreTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count×',
      many: '$count×',
      few: '$count×',
      one: '1×',
    );
    return '$_temp0';
  }

  @override
  String get coreSkip => 'Preskočiť';

  @override
  String get coreAllSounds => 'Všetky zvuky';

  @override
  String get coreOrbCloseLevel => 'Zavrieť posuvník';

  @override
  String get coreOrbSetLevel => 'Nastaviť hlasitosť';

  @override
  String coreOrbDownloading(String name) {
    return '$name, sťahuje sa';
  }

  @override
  String coreOrbInMix(String name) {
    return '$name, v tvojom mixe';
  }

  @override
  String coreOrbNotInMix(String name) {
    return '$name, mimo tvojho mixu';
  }

  @override
  String coreOrbVolume(String name) {
    return '$name, hlasitosť';
  }

  @override
  String get coreHowOften => 'Ako často';

  @override
  String coreHowOftenOf(int n, int count) {
    return 'Ako často, $n z $count';
  }

  @override
  String get feedbackTitle => 'Pomoc a spätná väzba';

  @override
  String get feedbackMessage => 'Správa';

  @override
  String get feedbackMessageHint =>
      'Napíš, čo sa stalo alebo čo by sa ti hodilo…';

  @override
  String get feedbackEmail => 'E-mail na odpoveď';

  @override
  String get feedbackNote =>
      'Pridáme verziu aplikácie, zariadenie a ID účtu, aby sme ti pomohli rýchlejšie.';

  @override
  String get feedbackSend => 'Odoslať';

  @override
  String get feedbackSent => 'Vďaka! Tvoja správa je na ceste.';

  @override
  String get feedbackFailed => 'Správu sa nepodarilo odoslať. Skús to znova.';

  @override
  String get feedbackOffline => 'Bez pripojenia na internet';

  @override
  String get feedbackEmptyMessage => 'Najprv napíš správu';

  @override
  String get feedbackBadEmail =>
      'Zadaj platný e-mail alebo pole nechaj prázdne';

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
  String get gateUpdateRequiredTitle => 'Čas na aktualizáciu';

  @override
  String get gateUpdateRequiredMessage =>
      'Táto verzia GoodNight už nie je podporovaná. Aktualizuj ju a sleduj svoje noci ďalej.';

  @override
  String get gateUpdate => 'Aktualizovať';

  @override
  String get gateMaintenanceTitle => 'Prebieha údržba';

  @override
  String get gateMaintenanceMessage =>
      'Robíme pár vylepšení. Skús to o chvíľu znova.';

  @override
  String get gateTryAgain => 'Skúsiť znova';

  @override
  String get gateChecking => 'Overujem';

  @override
  String get gateUpdateAvailableTitle => 'Je tu nová verzia';

  @override
  String get gateUpdateAvailableMessage =>
      'Aktualizuj GoodNight a získaj najnovšie opravy a vylepšenia.';

  @override
  String get gateLater => 'Neskôr';

  @override
  String get hapticsNotSaved => 'Vibrácie sa nepodarilo uložiť.';

  @override
  String get hapticsTitle => 'Vibrácie';

  @override
  String get hapticsSubtitle => 'Jemné ťuknutia v kľúčových chvíľach';

  @override
  String healthNotReached(String source) {
    return 'Nepodarilo sa spojiť so službou $source.';
  }

  @override
  String get healthRowSubtitle => 'Noci z tvojich hodiniek';

  @override
  String get healthNotInstalled => 'Nenainštalované';

  @override
  String get healthOff => 'Vyp.';

  @override
  String get healthNoData => 'Zatiaľ bez údajov';

  @override
  String get healthReading => 'Načítava sa';

  @override
  String get healthOpenHealthApp => 'Otvoriť aplikáciu Zdravie';

  @override
  String get healthOpenHealthConnect => 'Otvoriť Health Connect';

  @override
  String get healthReadsSleep => 'Spánok a jeho fázy';

  @override
  String get healthReadsHeart => 'Tep a HRV';

  @override
  String get healthReadsBreathing => 'Dýchanie a okysličenie krvi';

  @override
  String get healthReadsTemperature => 'Teplota zápästia';

  @override
  String get healthReadsActivity => 'Kroky a tréningy';

  @override
  String get healthOnlyReadsHealth =>
      'GoodNight len číta. Do Zdravia nikdy nezapisuje.';

  @override
  String get healthOnlyReadsHealthConnect =>
      'GoodNight len číta. Do Health Connect nikdy nezapisuje.';

  @override
  String get healthConnectNotInstalled =>
      'Health Connect v tomto telefóne zatiaľ nie je.';

  @override
  String get healthGetHealthConnect => 'Stiahnuť Health Connect';

  @override
  String get healthNothingFromHealth => 'Zo Zdravia zatiaľ nič neprišlo.';

  @override
  String get healthNothingFromHealthConnect =>
      'Z Health Connect zatiaľ nič neprišlo.';

  @override
  String get healthNoDataIos =>
      'iOS aplikáciám nehovorí, čo si povolil. Ak je spánok povolený, ďalšia noc z hodiniek sa tu objaví ráno. Ak nič nepríde, zapni GoodNight v aplikácii Zdravie.';

  @override
  String get healthNoDataAndroid =>
      'Ak aplikácia tvojich hodiniek zapisuje spánok do Health Connect, ďalšia noc sa tu objaví ráno.';

  @override
  String get healthOffMessage =>
      'Noci z hodiniek prichádzajú každé ráno aj s fázami a s nimi:';

  @override
  String healthConnect(String source) {
    return 'Pripojiť $source';
  }

  @override
  String get healthIosAsksNext => 'Teraz sa opýta iOS.';

  @override
  String get healthHealthConnectAsksNext => 'Teraz sa opýta Health Connect.';

  @override
  String healthLastNight(String source) {
    return 'Minulá noc z $source.';
  }

  @override
  String healthLastNightReadAt(String source, String time) {
    return 'Minulá noc z $source, načítaná o $time.';
  }

  @override
  String get insightsTitle => 'Prehľady';

  @override
  String get insightsFailedTitle => 'Noci sa nepodarilo otvoriť';

  @override
  String get insightsFailedMessage => 'V tomto telefóne sa niečo pokazilo.';

  @override
  String get insightsTryAgain => 'Skúsiť znova';

  @override
  String get insightsWeek => 'Týždeň';

  @override
  String get insightsMonth => 'Mesiac';

  @override
  String get insightsPreviousWeek => 'Predchádzajúci týždeň';

  @override
  String get insightsPreviousMonth => 'Predchádzajúci mesiac';

  @override
  String get insightsNextWeek => 'Ďalší týždeň';

  @override
  String get insightsNextMonth => 'Ďalší mesiac';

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
      many: '$count noci',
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
      many: '$count noci',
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
      other: 'Ešte tri noci',
      many: 'Ešte tri noci',
      few: 'Ešte tri noci',
      two: 'Ešte dve noci',
      one: 'Ešte jedna noc',
    );
    return '$_temp0';
  }

  @override
  String insightsFewNightsWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tento týždeň len $count nocí',
      many: 'Tento týždeň len $count noci',
      few: 'Tento týždeň len $count noci',
      one: 'Tento týždeň len 1 noc',
      zero: 'Tento týždeň žiadne noci',
    );
    return '$_temp0';
  }

  @override
  String insightsFewNightsMonth(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tento mesiac len $count nocí',
      many: 'Tento mesiac len $count noci',
      few: 'Tento mesiac len $count noci',
      one: 'Tento mesiac len 1 noc',
      zero: 'Tento mesiac žiadne noci',
    );
    return '$_temp0';
  }

  @override
  String get insightsFirstWeekMessage =>
      'Tvoj prvý týždeň sa tu ukáže po troch nociach.';

  @override
  String get insightsFirstMonthMessage =>
      'Tvoj prvý mesiac sa tu ukáže po troch nociach.';

  @override
  String get insightsWeekNeedsNights => 'Týždeň sa ukáže po troch nociach.';

  @override
  String get insightsMonthNeedsNights => 'Mesiac sa ukáže po troch nociach.';

  @override
  String get insightsScore => 'Skóre';

  @override
  String get insightsAverage => 'priemer';

  @override
  String get insightsTimeAsleep => 'Čas spánku';

  @override
  String get insightsScoreSemantic => 'Skóre za každú noc';

  @override
  String insightsScoreSemanticAverage(int average) {
    return 'Skóre za každú noc, priemer $average';
  }

  @override
  String get insightsTimeAsleepSemantic =>
      'Čas spánku za každú noc oproti tvojmu cieľu';

  @override
  String get insightsScoreSameWeek => 'Rovnako ako minulý týždeň';

  @override
  String get insightsScoreSameMonth => 'Rovnako ako minulý mesiac';

  @override
  String insightsScoreChangeWeek(String change) {
    return '$change oproti minulému týždňu';
  }

  @override
  String insightsScoreChangeMonth(String change) {
    return '$change oproti minulému mesiacu';
  }

  @override
  String get insightsGoalExact => 'presne tvoj cieľ';

  @override
  String insightsGoalUnder(String distance, String goal) {
    return '$distance pod cieľom $goal';
  }

  @override
  String insightsGoalOver(String distance, String goal) {
    return '$distance nad cieľom $goal';
  }

  @override
  String insightsGoalReached(int reached, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nocí',
      many: '$count noci',
      few: '$count nocí',
      one: '1 noci',
    );
    return 'Cieľ splnený v $reached z $_temp0.';
  }

  @override
  String get insightsBedAndWake => 'Spánok a vstávanie';

  @override
  String insightsTargets(String bed, String wake) {
    return 'ciele $bed – $wake';
  }

  @override
  String insightsClockRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get insightsOnAverage => 'priemerne';

  @override
  String insightsBedWakeSemantic(String bed, String wake) {
    return 'Časy spánku a vstávania za každú noc, priemerne od $bed do $wake';
  }

  @override
  String get insightsSunTitle => 'Spánok, vstávanie a slnko';

  @override
  String insightsDaylightLength(String length) {
    return 'Denné svetlo $length';
  }

  @override
  String insightsSunSemantic(String sunset, String sunrise) {
    return 'Časy spánku a vstávania za každú noc oproti dennému svetlu, západ $sunset, východ $sunrise';
  }

  @override
  String get insightsAsleep => 'Spánok';

  @override
  String get insightsDaylight => 'Denné svetlo';

  @override
  String get insightsWakeAroundSunrise => 'Vstávaš okolo východu slnka.';

  @override
  String insightsWakeBeforeSunrise(String duration) {
    return 'Vstávaš asi $duration pred východom slnka.';
  }

  @override
  String insightsWakeAfterSunrise(String duration) {
    return 'Vstávaš asi $duration po východe slnka.';
  }

  @override
  String insightsDaysAsLong(String day) {
    return 'Dni sú rovnako dlhé ako $day.';
  }

  @override
  String insightsDaysShorter(String duration, String day) {
    return 'Dni sú o $duration kratšie ako $day.';
  }

  @override
  String insightsDaysLonger(String duration, String day) {
    return 'Dni sú o $duration dlhšie ako $day.';
  }

  @override
  String insightsDayInYear(String day, int year) {
    return '$day $year';
  }

  @override
  String get insightsRegularity => 'Pravidelnosť';

  @override
  String get insightsBedSpread => 'Rozptyl času spánku';

  @override
  String get insightsWakeSpread => 'Rozptyl vstávania';

  @override
  String insightsSpreadValue(String duration) {
    return '± $duration';
  }

  @override
  String get insightsSpreadSame => 'Rovnako stabilné ako predtým';

  @override
  String insightsSpreadSteadier(String duration) {
    return 'O $duration stabilnejšie';
  }

  @override
  String insightsSpreadLessSteady(String duration) {
    return 'O $duration menej stabilné';
  }

  @override
  String get insightsSpreadNote =>
      'Ako veľmi sa bežná noc odchyľuje od tvojho priemerného času.';

  @override
  String get insightsStages => 'Fázy';

  @override
  String insightsStagesNote(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nocí',
      many: '$count noci',
      few: '$count noci',
      one: '1 noc',
    );
    return '$_temp0 · priemerná noc';
  }

  @override
  String get insightsSleepDebt => 'Spánkový dlh';

  @override
  String get insightsDebtLastDays => 'posledných 14 dní';

  @override
  String get insightsDebtOverLastDays => 'za posledných 14 dní';

  @override
  String get insightsDebtOverTheseDays => 'za týchto 14 dní';

  @override
  String insightsDebtSemanticLastDays(String debt) {
    return 'Spánkový dlh za posledných 14 dní: $debt';
  }

  @override
  String insightsDebtSemanticPeriod(String period, String debt) {
    return 'Spánkový dlh za obdobie $period: $debt';
  }

  @override
  String insightsDebtNote(String goal) {
    return 'Každá noc pod $goal ho zvyšuje, každá noc nad touto hranicou z neho časť splatí.';
  }

  @override
  String get insightsFactors => 'Faktory';

  @override
  String get insightsLast90Days => 'posledných 90 dní';

  @override
  String get insightsFactorsWaiting =>
      'Faktor sa ukáže, keď bude mať 5 nocí s ním a 5 bez neho za posledných 90 dní.';

  @override
  String get insightsFactorsIntro =>
      'Tvoje noci s každým faktorom oproti nociam bez neho. Nie príčina, len to, čo sa stalo.';

  @override
  String get insightsFactorBarsScore =>
      'Stĺpce: skóre v tých nociach oproti nociam bez neho. Ťuknutím ho prečítaš.';

  @override
  String get insightsFactorBarsTimeAsleep =>
      'Stĺpce: minúty spánku v tých nociach oproti nociam bez neho. Ťuknutím ho prečítaš.';

  @override
  String get insightsFactorActiveDay => 'Aktívny deň';

  @override
  String get insightsFactorWorkout => 'Tréning';

  @override
  String get insightsFactorLateWorkout => 'Neskorý tréning';

  @override
  String get insightsTagCaffeineLate => 'Neskorý kofeín';

  @override
  String get insightsTagAlcohol => 'Alkohol';

  @override
  String get insightsTagLateMeal => 'Neskoré jedlo';

  @override
  String get insightsTagExercise => 'Cvičenie';

  @override
  String get insightsTagStress => 'Stres';

  @override
  String get insightsTagScreenInBed => 'Displej v posteli';

  @override
  String get insightsTagNap => 'Šlofík';

  @override
  String get insightsTagUnwell => 'Nevoľnosť';

  @override
  String get insightsTagInSentenceCaffeineLate => 'neskorý kofeín';

  @override
  String get insightsTagInSentenceAlcohol => 'alkohol';

  @override
  String get insightsTagInSentenceLateMeal => 'neskoré jedlo';

  @override
  String get insightsTagInSentenceExercise => 'cvičenie';

  @override
  String get insightsTagInSentenceStress => 'stres';

  @override
  String get insightsTagInSentenceScreenInBed => 'displej v posteli';

  @override
  String get insightsTagInSentenceNap => 'šlofík';

  @override
  String get insightsTagInSentenceUnwell => 'nevoľnosť';

  @override
  String get insightsNightsWithCaffeineLate => 's neskorým kofeínom';

  @override
  String get insightsNightsWithAlcohol => 's alkoholom';

  @override
  String get insightsNightsWithLateMeal => 's neskorým jedlom';

  @override
  String get insightsNightsWithExercise => 's cvičením';

  @override
  String get insightsNightsWithStress => 'so stresom';

  @override
  String get insightsNightsWithScreenInBed => 's displejom v posteli';

  @override
  String get insightsNightsAfterNap => 'po šlofíku';

  @override
  String get insightsNightsWhenUnwell => 'pri nevoľnosti';

  @override
  String get insightsNightsAfterActiveDay => 'po aktívnom dni';

  @override
  String get insightsNightsAfterWorkout => 'po tréningu';

  @override
  String get insightsNightsAfterLateWorkout => 'po neskorom tréningu';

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
      many: '$count noci',
      few: '$count nocí',
      one: '1 noci',
    );
    String _temp1 = intl.Intl.selectLogic(score, {
      'lower': 'bolo skóre o $points nižšie',
      'higher': 'bolo skóre o $points vyššie',
      'other': 'bolo skóre rovnaké',
    });
    String _temp2 = intl.Intl.selectLogic(slept, {
      'less': 'spánok bol o $duration kratší',
      'more': 'spánok bol o $duration dlhší',
      'other': 'spánok bol rovnako dlhý',
    });
    return 'Počas $_temp0 $nights $_temp1 a $_temp2.';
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
      many: '$count noci',
      few: '$count nocí',
      one: '1 noci',
    );
    String _temp1 = intl.Intl.selectLogic(score, {
      'lower': 'bolo skóre o $points nižšie',
      'higher': 'bolo skóre o $points vyššie',
      'other': 'bolo skóre rovnaké',
    });
    String _temp2 = intl.Intl.selectLogic(slept, {
      'less': 'spánok bol o $duration kratší',
      'more': 'spánok bol o $duration dlhší',
      'other': 'spánok bol rovnako dlhý',
    });
    return 'Z $source. Počas $_temp0 $nights $_temp1 a $_temp2.';
  }

  @override
  String insightsFactorProgressWith(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total nocí',
      many: '$total noci',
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
      many: '$total noci',
      few: '$total nocí',
      one: '1 noci',
    );
    return '$count z $_temp0 bez neho';
  }

  @override
  String insightsGatheringOne(String first) {
    return '$first ešte zbiera noci.';
  }

  @override
  String insightsGatheringTwo(String first, String second) {
    return '$first a $second ešte zbierajú noci.';
  }

  @override
  String insightsGatheringMore(String first, String second, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ďalších štítkov',
      many: '$count ďalšieho štítku',
      few: '$count ďalšie štítky',
      one: '1 ďalší štítok',
    );
    return '$first, $second a $_temp0 ešte zbierajú noci.';
  }

  @override
  String get journalTitle => 'Denník';

  @override
  String get journalAddNight => 'Pridať noc';

  @override
  String get journalDeleteFailed => 'Noc sa nepodarilo zmazať. Skús to znova.';

  @override
  String get journalLoadFailedTitle => 'Noci sa nepodarilo otvoriť';

  @override
  String get journalLoadFailedMessage => 'V tomto telefóne sa niečo pokazilo.';

  @override
  String get journalTryAgain => 'Skúsiť znova';

  @override
  String get journalEmptyTitle => 'Zatiaľ žiadne noci';

  @override
  String get journalEmptyMessage =>
      'Tvoje noci sa tu budú zbierať, každé ráno jedna.';

  @override
  String journalMonthAverages(int score, String duration) {
    return 'Priem. $score · $duration';
  }

  @override
  String get journalDelete => 'Zmazať';

  @override
  String get journalManual => 'Ručne';

  @override
  String get journalEditNight => 'Upraviť noc';

  @override
  String get journalAddNightMessage =>
      'Čas spánku a vstávania dajú čiastočné skóre.';

  @override
  String get journalEditNightMessage => 'Pridané tebou · čiastočné skóre';

  @override
  String get journalSave => 'Uložiť';

  @override
  String get journalDeleteNight => 'Zmazať noc';

  @override
  String get journalWakeNotAfterBed => 'Vstávanie musí byť po čase spánku';

  @override
  String journalTooLong(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Noc môže trvať najviac $hours hodín',
      many: 'Noc môže trvať najviac $hours hodiny',
      few: 'Noc môže trvať najviac $hours hodiny',
      one: 'Noc môže trvať najviac 1 hodinu',
    );
    return '$_temp0';
  }

  @override
  String get journalInFuture => 'Táto noc sa ešte neskončila';

  @override
  String get journalWokeUpOn => 'Deň prebudenia';

  @override
  String journalDayTaken(String day) {
    return 'Na deň $day už noc máš';
  }

  @override
  String get journalOpenIt => 'Otvoriť ju';

  @override
  String get journalBedTime => 'Čas spánku';

  @override
  String get journalWakeTime => 'Vstávanie';

  @override
  String journalInBed(String duration) {
    return '$duration v posteli';
  }

  @override
  String get journalSaveFailed => 'Noc sa nepodarilo uložiť. Skús to znova.';

  @override
  String get journalWokeUpOnMessage => 'Noc patrí ku dňu, keď sa zobudíš.';

  @override
  String get journalDone => 'Hotovo';

  @override
  String get journalToday => 'Dnes';

  @override
  String get journalYesterday => 'Včera';

  @override
  String get languageTitle => 'Jazyk';

  @override
  String get languagePhone => 'Jazyk telefónu';

  @override
  String languagePhoneNow(String language) {
    return 'Jazyk telefónu ($language)';
  }

  @override
  String get languageSaveFailed => 'Jazyk sa nepodarilo uložiť.';

  @override
  String get nightTagCaffeineLate => 'Neskorý kofeín';

  @override
  String get nightTagAlcohol => 'Alkohol';

  @override
  String get nightTagLateMeal => 'Neskoré jedlo';

  @override
  String get nightTagExercise => 'Cvičenie';

  @override
  String get nightTagStress => 'Stres';

  @override
  String get nightTagScreenInBed => 'Displej v posteli';

  @override
  String get nightTagNap => 'Šlofík';

  @override
  String get nightTagUnwell => 'Nevoľnosť';

  @override
  String get nightTargetsReadFailed =>
      'Tvoje ciele spánku sa nepodarilo načítať.';

  @override
  String get nightTargetsSaveFailed =>
      'Tvoje ciele spánku sa nepodarilo uložiť.';

  @override
  String get nightSettingsSection => 'Spánok';

  @override
  String get nightSleepGoal => 'Cieľ spánku';

  @override
  String get nightWakeUpBy => 'Vstať do';

  @override
  String nightWakeOutOfRange(String earliest, String latest) {
    return 'Vstávanie musí byť medzi $earliest a $latest.';
  }

  @override
  String nightGoalTooLong(String longest) {
    return 'Cieľ spánku môže byť najviac $longest.';
  }

  @override
  String get nightBed => 'Čas spánku';

  @override
  String get nightBedSubtitle => 'Podľa tvojho cieľa a okna budenia';

  @override
  String get nightSave => 'Uložiť';

  @override
  String nightActivityWakeUpBy(String time) {
    return 'Vstať do $time';
  }

  @override
  String nightActivitySmartFrom(String time) {
    return 'Budenie od $time';
  }

  @override
  String get nightActivitySnoozed => 'Odložené';

  @override
  String nightActivityRingsAgainAt(String time) {
    return 'Znova zazvoní o $time';
  }

  @override
  String get nightActivityGoodMorning => 'Dobré ráno';

  @override
  String nightActivityWakeUpByRangAt(String wake, String rang) {
    return 'Vstať do $wake · zvonil o $rang';
  }

  @override
  String get nightActivityTapToEnd => 'Ťukni a ukonči noc';

  @override
  String nightActivitySnooze(String duration) {
    return 'Odložiť o $duration';
  }

  @override
  String get nightActivityStop => 'Vypnúť';

  @override
  String get onboardingContinue => 'Pokračovať';

  @override
  String get onboardingNotNow => 'Teraz nie';

  @override
  String get onboardingTryAgain => 'Skúsiť znova';

  @override
  String get onboardingSave => 'Uložiť';

  @override
  String get onboardingBack => 'Späť';

  @override
  String get onboardingHaveAccount => 'Už mám účet';

  @override
  String onboardingSystemAsksNext(String system) {
    return 'Teraz sa opýta $system.';
  }

  @override
  String get onboardingStoreAppleHealth => 'Apple Health';

  @override
  String get onboardingStoreHealthApp => 'Zdravie';

  @override
  String get onboardingStoreHealthConnect => 'Health Connect';

  @override
  String get onboardingFinishSignInFailed =>
      'Prihlásenie sa nepodarilo dokončiť.';

  @override
  String get onboardingWelcomeTitle => 'Spánok, jemne zmeraný';

  @override
  String get onboardingWelcomeBody =>
      'Puff bude tvoje noci spoznávať s tebou. Pár otázok a začneš už dnes.';

  @override
  String get onboardingWelcomeStart => 'Začať';

  @override
  String get onboardingReasonsTitle => 'Čo ťa sem privádza?';

  @override
  String get onboardingReasonsSubtitle =>
      'Vyber všetko, čo sedí. Podľa toho vznikne tvoj plán.';

  @override
  String get onboardingReasonFallingAsleep => 'Zaspávanie';

  @override
  String get onboardingReasonSleepingThrough => 'Spánok bez budenia';

  @override
  String get onboardingReasonWakingRested => 'Oddýchnuté vstávanie';

  @override
  String get onboardingReasonUnderstandingSleep => 'Pochopiť svoj spánok';

  @override
  String get onboardingReasonSnoring => 'Chrápanie';

  @override
  String get onboardingFactorsTitle => 'Čo ovplyvňuje tvoj spánok?';

  @override
  String get onboardingFactorsSubtitle =>
      'Vyber, čo platí. Odtiaľto vychádzajú tipy aj to, čo Puff počúva.';

  @override
  String get onboardingFactorStress => 'Stres';

  @override
  String get onboardingFactorSnoring => 'Chrápanie';

  @override
  String get onboardingFactorLateScreens => 'Obrazovky večer';

  @override
  String get onboardingFactorIrregularSchedule => 'Nepravidelný režim';

  @override
  String get onboardingFactorRacingThoughts => 'Nepokojné myšlienky';

  @override
  String get onboardingFactorTemperature => 'Teplota';

  @override
  String get onboardingFactorPartner => 'Partner';

  @override
  String get onboardingFactorChildren => 'Deti';

  @override
  String get onboardingFactorPet => 'Domáce zviera';

  @override
  String get onboardingFactorNoise => 'Hluk';

  @override
  String get onboardingFactorBathroomBreaks => 'Toaleta v noci';

  @override
  String get onboardingFactorCaffeine => 'Kofeín';

  @override
  String get onboardingFactorAlcohol => 'Alkohol';

  @override
  String get onboardingSexTitle => 'Aké je tvoje pohlavie?';

  @override
  String get onboardingSexSubtitle =>
      'Spánok sa počas života mení rôzne. Slúži to len na vyladenie prehľadov.';

  @override
  String get onboardingSexFemale => 'Žena';

  @override
  String get onboardingSexMale => 'Muž';

  @override
  String get onboardingSexNotSaid => 'Nechcem uviesť';

  @override
  String get onboardingAgeTitle => 'Koľko máš rokov?';

  @override
  String get onboardingAgeSubtitle => 'Potreba spánku sa s vekom mení.';

  @override
  String onboardingAgeUnit(int age) {
    String _temp0 = intl.Intl.pluralLogic(
      age,
      locale: localeName,
      other: 'rokov',
      many: 'roka',
      few: 'roky',
      one: 'rok',
    );
    return '$_temp0';
  }

  @override
  String get onboardingAgeNotSaid => 'Nechcem uviesť';

  @override
  String get onboardingConsentTitle => 'Tvoje údaje o spánku';

  @override
  String get onboardingConsentProcessTitle => 'Čo spracúvame';

  @override
  String onboardingConsentProcessBody(String store) {
    return 'Ako sa v noci hýbeš a ako znie tvoja izba, tvoje odpovede a, ak to povolíš, $store.';
  }

  @override
  String get onboardingConsentWhereTitle => 'Kam to ide';

  @override
  String get onboardingConsentWhereBody =>
      'Každá noc sa zálohuje do tvojho účtu a pomáha trénovať spánkový model GoodNight. Na trénovanie idú aj krátke nahrávky nočných zvukov, aj keď vypneš „Ukladať nahrávky“, a technické poznámky, napríklad kedy bola aplikácia otvorená alebo prehrala zvuk, prerušenia ako hovory a hlasitosť tvojho telefónu.';

  @override
  String get onboardingConsentAnalyticsTitle =>
      'Štatistiky používania a hlásenia o pádoch sú zapnuté';

  @override
  String onboardingConsentAnalyticsBody(String store) {
    return 'Prepojené s náhodným ID, nie s tvojím menom. Súhlasom pridáš aj výsledky nocí, ktoré meria telefón, a odkiaľ každá noc pochádza, nikdy hodnoty z $store ani nahrávky. Vypnúť ich môžeš v Nastaveniach.';
  }

  @override
  String get onboardingConsentAgree => 'Súhlasím a pokračujem';

  @override
  String get onboardingConsentPolicy => 'Prečítať zásady ochrany súkromia';

  @override
  String get onboardingConsentReadOn => 'Čítať ďalej';

  @override
  String get onboardingConsentNotReady =>
      'Ešte nie? Tvoje odpovede zostanú v tomto telefóne, kým nebudeš súhlasiť.';

  @override
  String get onboardingConsentFailed =>
      'Súhlas sa nepodarilo uložiť. Skús to znova.';

  @override
  String get onboardingHealthPastTitle => 'Tvoje minulé noci';

  @override
  String onboardingHealthPastBody(String store) {
    return 'GoodNight načíta noci, ktoré už má $store, a tvoj plán z nich vyjde.';
  }

  @override
  String get onboardingHealthStagesTitle => 'Fázy z hodiniek';

  @override
  String get onboardingHealthStagesBodyApple =>
      'Spi s Apple Watch a pridajú sa ich fázy aj tep.';

  @override
  String get onboardingHealthStagesBodyAndroid =>
      'Spi s hodinkami alebo náramkom a pridajú sa ich fázy aj tep.';

  @override
  String get onboardingHealthReadOnlyTitle => 'Len čítanie';

  @override
  String get onboardingHealthReadOnlyBody =>
      'Nemáš hodinky? GoodNight funguje aj bez nich.';

  @override
  String onboardingHealthAllow(String store) {
    return 'Povoliť $store';
  }

  @override
  String get onboardingSleepSoFarTitle => 'Tvoj doterajší spánok';

  @override
  String onboardingSleepSoFarSubtitle(String store) {
    return 'Z $store. Ťuknutím na čas ho zmeníš.';
  }

  @override
  String get onboardingSleepSoFarConfirm => 'Sedí to';

  @override
  String get onboardingUsualSleepTitle => 'Kedy zvyčajne spíš?';

  @override
  String get onboardingUsualSleepSubtitle => 'Zmeniť to môžeš kedykoľvek.';

  @override
  String onboardingNoHistory(String store) {
    return 'Z $store zatiaľ nemáme históriu spánku, tak začni od svojich zvyčajných časov.';
  }

  @override
  String get onboardingBedTime => 'Čas spánku';

  @override
  String get onboardingWakeTime => 'Vstávanie';

  @override
  String onboardingGoalLine(String goal) {
    return '$goal spánku · tvoj cieľ';
  }

  @override
  String get onboardingGoalNote => 'Zmeniť ho môžeš v Nastaveniach.';

  @override
  String onboardingHealthNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tvojich posledných $count nocí',
      many: 'Tvojich posledných $count noci',
      few: 'Tvoje posledné $count noci',
      one: 'Tvoja posledná noc',
    );
    return '$_temp0';
  }

  @override
  String onboardingHealthSource(String store, String source) {
    return '$store · $source';
  }

  @override
  String get onboardingInBedOnAverage => 'v posteli priemerne';

  @override
  String get onboardingUsualBedTime => 'Zvyčajný čas spánku';

  @override
  String get onboardingUsualWakeTime => 'Zvyčajné vstávanie';

  @override
  String onboardingChartNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Posledných $count nocí',
      many: 'Posledných $count noci',
      few: 'Posledné $count noci',
      one: 'Minulá noc',
    );
    return '$_temp0';
  }

  @override
  String onboardingChartSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Časy spánku a vstávania za posledných $count nocí',
      many: 'Časy spánku a vstávania za posledných $count noci',
      few: 'Časy spánku a vstávania za posledné $count noci',
      one: 'Časy spánku a vstávania za minulú noc',
    );
    return '$_temp0';
  }

  @override
  String onboardingHealthSays(String time) {
    return 'Zdravotné údaje: $time. Vyber, čo sedí.';
  }

  @override
  String onboardingTimeSemantics(String label, String time) {
    return '$label, $time';
  }

  @override
  String get onboardingWatchTitle => 'Spíš s hodinkami?';

  @override
  String onboardingWatchSubtitle(String store) {
    return 'GoodNight ich načíta z $store.';
  }

  @override
  String get onboardingWatchPhoneOnly => 'Nie, len s telefónom';

  @override
  String get onboardingWatchApple => 'Apple Watch';

  @override
  String get onboardingWatchOther => 'Iné hodinky alebo náramok';

  @override
  String get onboardingWatchAny => 'Hodinky alebo náramok';

  @override
  String get onboardingWatchNote =>
      'S hodinkami sú fázy z nich a zvuky z telefónu.';

  @override
  String get onboardingTourMorningTitle => 'Každé ráno rýchle zhrnutie';

  @override
  String get onboardingTourMorningBody =>
      'Tvoja noc sa prehrá za pár sekúnd, potom sa ustáli report.';

  @override
  String get onboardingListeningFailed => 'Izbu sa nepodarilo počúvať.';

  @override
  String get onboardingListeningTitle => 'Vypočujme si tvoju izbu';

  @override
  String get onboardingListeningTryIt =>
      'Skús to: niečo povedz alebo tlesni. Sleduj, ako hladina stúpa.';

  @override
  String get onboardingListeningAllow => 'Povoliť mikrofón';

  @override
  String get onboardingListeningRefusedTitle => 'Puff tvoju izbu nepočuje';

  @override
  String get onboardingListeningRefusedBody =>
      'Bez mikrofónu telefón tvoje noci nepočuje. Povoliť ho môžeš neskôr v Nastaveniach.';

  @override
  String get onboardingListeningPrompt => 'Zakašli, prehovor alebo urob hluk.';

  @override
  String get onboardingRoomLevelUnknown => 'Hladina v izbe neznáma';

  @override
  String onboardingRoomLevel(int level) {
    String _temp0 = intl.Intl.pluralLogic(
      level,
      locale: localeName,
      other: 'Hladina v izbe $level decibelov',
      many: 'Hladina v izbe $level decibela',
      few: 'Hladina v izbe $level decibely',
      one: 'Hladina v izbe 1 decibel',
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
  String get onboardingOpenSettings => 'Otvoriť Nastavenia';

  @override
  String onboardingRoomRests(int level) {
    return 'Pokojová hladina izby: $level dB';
  }

  @override
  String get onboardingRoomRestsNote =>
      'V noci si Puff zaznamená, čo ju prekročí.';

  @override
  String get onboardingAlarmSaveFailed => 'Budík sa nepodarilo uložiť.';

  @override
  String get onboardingWakeUpBy => 'Vstať do';

  @override
  String onboardingWakeUpBySemantics(String time) {
    return 'Vstať do $time';
  }

  @override
  String get onboardingWindowOff => 'Vyp.';

  @override
  String onboardingAlarmAtWake(String wake) {
    return 'O $wake, aj v hlbokom spánku.';
  }

  @override
  String onboardingAlarmBetween(String from, String wake) {
    return 'Medzi $from a $wake, v najľahšej chvíli spánku.';
  }

  @override
  String onboardingBedStays(String bed, String goal) {
    return 'Čas spánku zostáva o $bed, aby si mal $goal.';
  }

  @override
  String onboardingBedMoves(String bed, String goal) {
    return 'Čas spánku sa posúva na $bed, aby si mal stále $goal.';
  }

  @override
  String onboardingNeverAfter(String wake) {
    return 'Nikdy po $wake.';
  }

  @override
  String get onboardingSetAlarm => 'Nastaviť budík';

  @override
  String get onboardingWakeSheetMessage =>
      'Chytré budenie môže zazvoniť skôr, nikdy neskôr.';

  @override
  String onboardingWakeOutOfRange(String earliest, String latest) {
    return 'Vstávanie musí byť medzi $earliest a $latest.';
  }

  @override
  String onboardingBedOutOfRange(String earliest, String latest) {
    return 'Čas spánku musí byť medzi $earliest a $latest.';
  }

  @override
  String get onboardingFirstMixTitle => 'Toto tu celý čas hralo.';

  @override
  String get onboardingFirstMixBody =>
      'Uprav si ho: pretiahni zvuk dnu alebo von, ťuknutím nastavíš hlasitosť. Hneď to počuješ a uloží sa to ako tvoj prvý mix.';

  @override
  String get onboardingNudgeOff => 'Pripomienka vypnutá';

  @override
  String get onboardingNudgeTitle => 'Pripomienka pred spaním';

  @override
  String onboardingNudgeNoteTitle(String time) {
    return 'Tiché upozornenie o $time';
  }

  @override
  String onboardingNudgeLeadHalfHour(String bed) {
    return 'Pol hodiny pred spánkom o $bed.';
  }

  @override
  String onboardingNudgeLeadHour(String bed) {
    return 'Hodinu pred spánkom o $bed.';
  }

  @override
  String onboardingNudgeLeadMinutes(int minutes, String bed) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minút pred spánkom o $bed.',
      many: '$minutes minúty pred spánkom o $bed.',
      few: '$minutes minúty pred spánkom o $bed.',
      one: '1 minútu pred spánkom o $bed.',
    );
    return '$_temp0';
  }

  @override
  String get onboardingNudgeOnlyTitle => 'Len táto jedna';

  @override
  String get onboardingNudgeOnlyBody =>
      'Žiadne novinky ani ponuky. Len pripomienka, ktorú si nastavíš.';

  @override
  String get onboardingNudgeChangeTitle => 'Je to na tebe';

  @override
  String get onboardingNudgeChangeBody =>
      'Posuň ju alebo vypni kedykoľvek v Nastaveniach.';

  @override
  String get onboardingNudgeAllow => 'Povoliť upozornenia';

  @override
  String get onboardingNudgeDeclined =>
      'Zatiaľ bez pripomienky. Zapnúť ju môžeš kedykoľvek v Nastaveniach › Upozornenia.';

  @override
  String get onboardingNudgeOffTitle => 'Upozornenia sú vypnuté';

  @override
  String onboardingNudgeOffBody(String system, String time) {
    return 'Vypli sa pri budíku. Zapni ich v Nastaveniach systému $system a pripomienka príde o $time.';
  }

  @override
  String get onboardingNudgeTurnOn => 'Zapnúť';

  @override
  String get onboardingLocationRealTitle => 'Skutočná obloha';

  @override
  String get onboardingLocationRealBody =>
      'Večerná scéna zapadá s tvojím západom slnka a prebúdza sa s tvojím východom.';

  @override
  String get onboardingLocationMorningTitle => 'Ranné svetlo';

  @override
  String get onboardingLocationMorningBody =>
      'Každé ráno ukáže, kedy je slnko vonku, aby si zachytil denné svetlo včas.';

  @override
  String get onboardingLocationSeasonsTitle => 'Tvoje ročné obdobia';

  @override
  String get onboardingLocationSeasonsBody =>
      'Prehľady kladú dĺžku tvojich dní vedľa tvojho spánku.';

  @override
  String get onboardingLocationFromZone => 'Podľa časového pásma';

  @override
  String get onboardingLocationTitle => 'Tvoja vlastná obloha';

  @override
  String get onboardingLocationAllow => 'Povoliť polohu';

  @override
  String onboardingLocationPrivacy(String system) {
    return 'Len približne, kde si, a zostane to v tomto telefóne. Teraz sa opýta $system.';
  }

  @override
  String get onboardingLocationRefused =>
      'Aj to je v poriadku. Nastavenia › Východ a západ môžu polohu použiť neskôr.';

  @override
  String onboardingLocationRefusedCity(String city) {
    return 'Aj to je v poriadku. Východ a západ slnka určí tvoje časové pásmo, $city. Nastavenia › Východ a západ môžu polohu použiť neskôr.';
  }

  @override
  String onboardingLocationSkyLabel(String month, String dayLength) {
    return '$month · $dayLength';
  }

  @override
  String get onboardingBuildingTitle => 'Zostavujeme tvoj plán';

  @override
  String get onboardingBuildingBody => 'Z tvojich odpovedí, krok za krokom.';

  @override
  String get onboardingSeeMyPlan => 'Zobraziť môj plán';

  @override
  String onboardingPlanTargets(String wake, String goal) {
    return 'Vstávanie $wake, $goal spánku';
  }

  @override
  String onboardingPlanTargetsResult(String bed, String lightsOut) {
    return 'do postele o $bed, zhasnuté do $lightsOut';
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
      other: 'ešte $count',
      many: 'ešte $count',
      few: 'ešte $count',
      one: 'ešte 1',
    );
    return '$first, $second, $third a $_temp0';
  }

  @override
  String onboardingPlanConcernsResult(int count, String countWord) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'report sleduje všetkých $countWord',
      many: 'report sleduje všetkých $countWord',
      few: 'report sleduje všetky $countWord',
      two: 'report sleduje oboje',
      one: 'report to sleduje',
    );
    return '$_temp0';
  }

  @override
  String onboardingPlanCountWord(String count) {
    String _temp0 = intl.Intl.selectLogic(count, {
      '3': 'tri',
      '4': 'štyri',
      '5': 'päť',
      '6': 'šesť',
      '7': 'sedem',
      '8': 'osem',
      '9': 'deväť',
      '10': 'desať',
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
      other: '$source, posledných $count nocí',
      many: '$source, posledných $count noci',
      few: '$source, posledné $count noci',
      one: '$source, minulá noc',
    );
    return '$_temp0';
  }

  @override
  String onboardingPlanWatchAverage(String asleep) {
    return 'priemerne $asleep';
  }

  @override
  String onboardingPlanWatchAverageGain(String asleep, String gain) {
    return 'priemerne $asleep · zostáva získať $gain';
  }

  @override
  String onboardingPlanSunrise(String time) {
    return 'Východ slnka u teba: $time';
  }

  @override
  String onboardingPlanSmartWindow(String from, String wake) {
    return 'okno budenia $from – $wake';
  }

  @override
  String onboardingPlanWakeAt(String wake) {
    return 'vstávanie o $wake';
  }

  @override
  String get onboardingConcernFallingAsleep => 'zaspávanie';

  @override
  String get onboardingConcernWakingAtNight => 'budenie v noci';

  @override
  String get onboardingConcernWakingTired => 'únava po prebudení';

  @override
  String get onboardingConcernSnoring => 'chrápanie';

  @override
  String get onboardingConcernUnderstandingSleep => 'pochopenie spánku';

  @override
  String get onboardingConcernStress => 'stres';

  @override
  String get onboardingConcernLateScreens => 'obrazovky večer';

  @override
  String get onboardingConcernIrregularSchedule => 'nepravidelný režim';

  @override
  String get onboardingConcernRacingThoughts => 'nepokojné myšlienky';

  @override
  String get onboardingConcernTemperature => 'teplota v izbe';

  @override
  String get onboardingConcernPartner => 'partner';

  @override
  String get onboardingConcernChildren => 'deti';

  @override
  String get onboardingConcernPet => 'domáce zviera';

  @override
  String get onboardingConcernNoise => 'hluk';

  @override
  String get onboardingConcernBathroomBreaks => 'toaleta v noci';

  @override
  String get onboardingConcernCaffeine => 'neskorý kofeín';

  @override
  String get onboardingConcernAlcohol => 'alkohol';

  @override
  String get onboardingSummaryChapter => 'KAPITOLA 3 · TVOJ PLÁN';

  @override
  String get onboardingSummaryTitle => 'Tvoj plán';

  @override
  String onboardingSummaryReminder(String time) {
    return 'Pripomienka spánku o $time';
  }

  @override
  String get onboardingStagesApple => 'Fázy z tvojich Apple Watch';

  @override
  String get onboardingStagesWatch => 'Fázy z tvojich hodiniek';

  @override
  String get onboardingSoundsPhone => 'Zvuky z telefónu';

  @override
  String get onboardingMovementPhone => 'Pohyb z telefónu na matraci';

  @override
  String get onboardingJournalNights => 'Noci pridané v Denníku';

  @override
  String get onboardingJournalMicOff =>
      'Mikrofón je vypnutý, takže telefón nemeria';

  @override
  String get onboardingEveryNight => 'Každú noc';

  @override
  String onboardingGoalPerNight(String goal) {
    return '$goal za noc';
  }

  @override
  String onboardingSmartFrom(String time) {
    return 'Budenie od $time';
  }

  @override
  String get onboardingSignInFailed => 'Prihlásenie sa nepodarilo.';

  @override
  String get onboardingSignInTitle => 'Uchovaj si svoje noci';

  @override
  String get onboardingSignInBody =>
      'Tvoje noci aj predplatné zostanú v tvojom účte, v tomto telefóne aj v ďalšom.';

  @override
  String get onboardingSignInApple => 'Prihlásiť sa cez Apple';

  @override
  String get onboardingSignInGoogle => 'Pokračovať cez Google';

  @override
  String get onboardingSignInEmail => 'Pokračovať e-mailom';

  @override
  String get onboardingSoundsGathering => 'Zbierame zvuky noci';

  @override
  String get onboardingSoundsOfflineTitle => 'Zvuky potrebujú pripojenie';

  @override
  String get onboardingSoundsFailedTitle => 'Zvuky sa nepodarilo načítať';

  @override
  String get onboardingSoundsOfflineBody =>
      'GoodNight si zvuky noci stiahne raz. Potom hrajú aj offline.';

  @override
  String get onboardingSoundsFailedBody =>
      'GoodNight to o chvíľu skúsi znova sám.';

  @override
  String onboardingTrialTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Prvých $count nocí máš zadarmo',
      many: 'Prvých $count nocí máš zadarmo',
      few: 'Prvé $count noci máš zadarmo',
      one: 'Prvú noc máš zadarmo',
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
  String get onboardingTrialOpensTitle => 'Dnes v noci: všetko sa odomkne';

  @override
  String get onboardingTrialOpensLine => 'Dnes nič neplatíš.';

  @override
  String onboardingTrialReminderTitle(int night) {
    return 'Noc $night: pripomenieme sa';
  }

  @override
  String get onboardingTrialReminderLine => 'Správa dva dni pred koncom.';

  @override
  String get onboardingTrialCheckDate => 'Skontroluj dátum v Nastaveniach.';

  @override
  String onboardingTrialPlanTitle(int night) {
    return 'Po noci $night: začne tvoj plán';
  }

  @override
  String get onboardingTrialPlanLine =>
      'Zruš kedykoľvek predtým a nič sa nezaúčtuje.';

  @override
  String onboardingTrialTryFor(String price) {
    return 'Vyskúšať za $price';
  }

  @override
  String onboardingTrialNightsLabel(int count, int reminder) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count nocí zadarmo od dnešnej noci, s pripomienkou v noci $reminder.',
      many:
          '$count noci zadarmo od dnešnej noci, s pripomienkou v noci $reminder.',
      few:
          '$count noci zadarmo od dnešnej noci, s pripomienkou v noci $reminder.',
      one: '1 noc zadarmo od dnešnej noci, s pripomienkou v noci $reminder.',
    );
    return '$_temp0';
  }

  @override
  String onboardingTrialNightsLabelNoReminder(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nocí zadarmo od dnešnej noci.',
      many: '$count noci zadarmo od dnešnej noci.',
      few: '$count noci zadarmo od dnešnej noci.',
      one: '1 noc zadarmo od dnešnej noci.',
    );
    return '$_temp0';
  }

  @override
  String get reminderChannelName => 'Pripomienka spánku';

  @override
  String get reminderChannelDescription =>
      'Upozornenie pred tvojím časom spánku.';

  @override
  String get reminderNotificationTitle => 'Čas sa upokojiť';

  @override
  String reminderNotificationBody(String time, String goal) {
    return 'Spánok o $time udrží tvoj cieľ $goal.';
  }

  @override
  String get reminderUnreadable =>
      'Pripomienku spánku sa nepodarilo načítať. Zobrazujeme predvolenú.';

  @override
  String get reminderNotSaved => 'Pripomienku spánku sa nepodarilo uložiť.';

  @override
  String get reminderSection => 'Upozornenia';

  @override
  String get reminderTitle => 'Pripomienka spánku';

  @override
  String get reminderOff => 'Vyp.';

  @override
  String get reminderNotificationsOff =>
      'Upozornenia sú vypnuté: pripomienka sa nezobrazí.';

  @override
  String reminderSheetMessage(String time) {
    return 'Pred spánkom o $time, podľa času vstávania a cieľa spánku.';
  }

  @override
  String reminderAt(String time) {
    return 'O $time';
  }

  @override
  String get reminderRemindMe => 'Pripomenúť';

  @override
  String reminderLeadBefore(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min vopred',
      many: '$minutes min vopred',
      few: '$minutes min vopred',
      one: '1 min vopred',
    );
    return '$_temp0';
  }

  @override
  String get reminderRefusedTitle => 'Upozornenia sú vypnuté';

  @override
  String reminderRefusedMessage(String system) {
    return 'Pripomienka je zapnutá, ale $system ju nezobrazí, kým nepovolíš upozornenia.';
  }

  @override
  String get reminderTurnOn => 'Zapnúť';

  @override
  String get reminderNotNow => 'Teraz nie';

  @override
  String get reviewTitle => 'Páči sa ti GoodNight?';

  @override
  String get reviewMessage => 'Tvoja odpoveď nám pomôže zlepšiť sa.';

  @override
  String get reviewYes => 'Áno!';

  @override
  String get reviewNo => 'Veľmi nie';

  @override
  String get reviewClose => 'Zavrieť';

  @override
  String get reviewThanksTitle => 'Vďaka, že nám to hovoríš';

  @override
  String get reviewThanksMessage =>
      'Napíš nám, čo zlepšiť, a pozrieme sa na to.';

  @override
  String get reviewWriteToUs => 'Napísať nám';

  @override
  String get soundsSettingsUnreadable =>
      'Ukladanie nahrávok sa nepodarilo načítať. Zobrazujeme predvolené.';

  @override
  String get soundsSettingsNotSaved =>
      'Ukladanie nahrávok sa nepodarilo uložiť.';

  @override
  String get soundsSettingsSection => 'Zvuky noci';

  @override
  String get soundsSaveClips => 'Ukladať nahrávky';

  @override
  String get soundsSaveClipsSubtitle =>
      'V oboch prípadoch sa zvuky zaznamenajú a nahrávky sa odošlú na trénovanie GoodNight';

  @override
  String get soundsQuestionsTitle => 'Pomôž Puffovi učiť sa';

  @override
  String soundsQuestionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tromi zvukmi si nie sme istí.',
      many: 'Tromi zvukmi si nie sme istí.',
      few: 'Tromi zvukmi si nie sme istí.',
      two: 'Dvoma zvukmi si nie sme istí.',
      one: 'Jedným zvukom si nie sme istí.',
    );
    return '$_temp0';
  }

  @override
  String get soundsStopClip => 'Zastaviť nahrávku';

  @override
  String get soundsPlayClip => 'Prehrať nahrávku';

  @override
  String get soundsQuestionsThanks => 'Vďaka! Puff sa tak učí.';

  @override
  String get soundsYes => 'Áno';

  @override
  String get soundsNo => 'Nie';

  @override
  String get soundsWhatWasIt => 'Čo to bolo?';

  @override
  String get soundsSomethingElse => 'Niečo iné';

  @override
  String get soundsAskSnoring => 'Bolo to chrápanie?';

  @override
  String get soundsAskCough => 'Bol to kašeľ?';

  @override
  String get soundsAskSpeech => 'Bolo to rozprávanie?';

  @override
  String get soundsAskNoise => 'Bol to hlasný hluk?';

  @override
  String get soundsKindSnoring => 'Chrápanie';

  @override
  String get soundsKindCough => 'Kašeľ';

  @override
  String get soundsKindSpeech => 'Rozprávanie';

  @override
  String get soundsKindNoise => 'Hlasný hluk';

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
    return '$kind · $amount · druh neznámy';
  }

  @override
  String get soundsChipAll => 'Všetko';

  @override
  String get soundsChipNoise => 'Hluk';

  @override
  String get soundsNoClipsSnoring => 'Žiadne nahrávky chrápania.';

  @override
  String get soundsNoClipsCough => 'Žiadne nahrávky kašľa.';

  @override
  String get soundsNoClipsSpeech => 'Žiadne nahrávky rozprávania.';

  @override
  String get soundsNoClipsNoise => 'Žiadne nahrávky hluku.';

  @override
  String get soundsNoneSnoring => 'Žiadne chrápanie.';

  @override
  String get soundsNoneCough => 'Žiadny kašeľ.';

  @override
  String get soundsNoneSpeech => 'Žiadne rozprávanie.';

  @override
  String get soundsNoneNoise => 'Žiadny hlasný hluk.';

  @override
  String soundsSpan(String from, String to) {
    return '$from–$to';
  }

  @override
  String get soundsPageTitle => 'Zvuky noci';

  @override
  String get soundsDeleteFailed =>
      'Nahrávku sa nepodarilo zmazať. Skús to znova.';

  @override
  String get soundsNightGoneTitle => 'Táto noc už tu nie je';

  @override
  String get soundsNightGoneMessage => 'Možno bola zmazaná.';

  @override
  String get soundsBack => 'Späť';

  @override
  String get soundsNightFailedTitle => 'Noc sa nepodarilo otvoriť';

  @override
  String get soundsNightFailedMessage => 'Vráť sa a skús to znova.';

  @override
  String soundsHeaderClips(String night, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$night · $count nahrávok',
      many: '$night · $count nahrávky',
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
      other: '$night · $count zvukov',
      many: '$night · $count zvuku',
      few: '$night · $count zvuky',
      one: '$night · 1 zvuk',
    );
    return '$_temp0';
  }

  @override
  String get soundsClipsOff =>
      '„Ukladať nahrávky“ je vypnuté, takže tieto zvuky sa nedajú prehrať.';

  @override
  String get soundsSettingsLink => 'Nastavenia';

  @override
  String soundsMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'A ešte $count zvukov.',
      many: 'A ešte $count zvuku.',
      few: 'A ešte $count zvuky.',
      one: 'A ešte 1 zvuk.',
    );
    return '$_temp0';
  }

  @override
  String get soundsPlay => 'Prehrať';

  @override
  String get soundsDelete => 'Zmazať';

  @override
  String soundsDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zmazaných $count zvukov',
      many: 'Zmazaných $count zvuku',
      few: 'Zmazané $count zvuky',
      one: 'Nahrávka zmazaná',
    );
    return '$_temp0';
  }

  @override
  String get soundsUndo => 'Vrátiť';

  @override
  String soundsClipPlace(String time, int index, int total) {
    return '$time · $index z $total';
  }

  @override
  String get soundsClipNotPlayed => 'Nahrávku sa nepodarilo prehrať.';

  @override
  String soundsDeleteSounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zmazať $count zvukov',
      many: 'Zmazať $count zvuku',
      few: 'Zmazať $count zvuky',
      one: 'Zmazať',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardTitle => 'Zvuky';

  @override
  String soundsCardShaded(String spans) {
    return 'Vytieňované: hrali tvoje zvuky, $spans.';
  }

  @override
  String soundsCardPlayedSpan(String from, String to) {
    return '$from – $to';
  }

  @override
  String get soundsCardAllNight =>
      'Tvoje zvuky hrali celú noc, takže sme zvuky noci nepočúvali.';

  @override
  String get soundsCardListen => 'Vypočuť si noc';

  @override
  String get soundsCardSee => 'Zobraziť zvuky noci';

  @override
  String soundsCardClips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nahrávok',
      many: '$count nahrávky',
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
      other: '$count zvukov',
      many: '$count zvuku',
      few: '$count zvuky',
      one: '1 zvuk',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardNone => 'Žiadne';

  @override
  String get soundsCardWearable =>
      'Ak chceš počuť chrápanie a rozprávanie, začni noc na karte Dnes s telefónom na posteli.';

  @override
  String get soundsCardQuiet =>
      'Pokojná noc. Žiadne chrápanie, kašeľ ani rozprávanie.';

  @override
  String get soundsCardSnoring => 'Chrápanie';

  @override
  String soundsCardCoughs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zakašľaní',
      many: 'Zakašľania',
      few: 'Zakašľania',
      one: 'Kašeľ',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardTalking => 'Rozprávanie';

  @override
  String soundsCardNoises(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hlasných zvukov',
      many: 'Hlasného zvuku',
      few: 'Hlasné zvuky',
      one: 'Hlasný zvuk',
    );
    return '$_temp0';
  }

  @override
  String soundsCardCount(String value, String label) {
    return '$value $label';
  }

  @override
  String get soundsActivityPause => 'Pozastaviť';

  @override
  String get soundsActivityPlay => 'Prehrať';

  @override
  String get soundsActivityStop => 'Zastaviť';

  @override
  String get soundscapeMixSaved => 'Mix uložený.';

  @override
  String get soundscapeMixNotSaved => 'Mix sa nepodarilo uložiť.';

  @override
  String get soundscapeTryAgain => 'Skúsiť znova';

  @override
  String get soundscapeNotPlayed => 'Zvuky sa nepodarilo prehrať.';

  @override
  String soundscapeNotDownloadedNamed(String name) {
    return 'Nepodarilo sa stiahnuť: $name.';
  }

  @override
  String get soundscapeNotDownloaded => 'Zvuky sa nepodarilo stiahnuť.';

  @override
  String get soundscapeGettingSounds => 'Sťahovanie zvukov';

  @override
  String get soundscapeStopSounds => 'Zastaviť zvuky';

  @override
  String get soundscapePlaySounds => 'Prehrať zvuky';

  @override
  String get soundscapeSaveMix => 'Uložiť mix';

  @override
  String get soundscapeAllNight => 'Celú noc';

  @override
  String get soundscapeTimerTitle => 'Vypnúť zvuky po';

  @override
  String get soundscapeAllSoundsTitle => 'Všetky zvuky';

  @override
  String get soundscapeAllSoundsMessage => 'Ťuknutím pridáš zvuk do mixu.';

  @override
  String get soundscapeMixFullLead => 'Tvoj mix je plný.';

  @override
  String soundscapeMixFullMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zmestí sa doň $count zvukov: vyber jeden z kruhu a pridaj iný.',
      many: 'Zmestí sa doň $count zvuku: vyber jeden z kruhu a pridaj iný.',
      few: 'Zmestia sa doň $count zvuky: vyber jeden z kruhu a pridaj iný.',
      one: 'Zmestí sa doň $count zvuk: vyber jeden z kruhu a pridaj iný.',
    );
    return '$_temp0';
  }

  @override
  String soundscapeMinutesLeft(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Zostáva $minutes min',
      many: 'Zostáva $minutes min',
      few: 'Zostávajú $minutes min',
      one: 'Zostáva 1 min',
    );
    return '$_temp0';
  }

  @override
  String soundscapeControlLine(String title, String left) {
    return '$title · $left';
  }

  @override
  String soundscapeGetting(String title) {
    return 'Sťahovanie: $title';
  }

  @override
  String soundscapePause(String title) {
    return 'Pozastaviť: $title';
  }

  @override
  String soundscapePlay(String title) {
    return 'Prehrať: $title';
  }

  @override
  String get soundscapeCardTitle => 'Zvuky';

  @override
  String soundscapeCardOn(String title, String timer) {
    return 'Zvuky: $title, $timer';
  }

  @override
  String soundscapeCardOffLabel(String title) {
    return 'Zvuky: $title, vypnuté';
  }

  @override
  String get soundscapeCardOff => 'Vyp.';

  @override
  String get soundscapeCardAllNight =>
      'Tvoje zvuky hrajú celú noc, takže dnes nebudeme počúvať zvuky noci.';

  @override
  String get soundscapePageFailedTitle => 'Zvuky sa nedajú otvoriť';

  @override
  String get soundscapePageFailedMessage => 'Zavri aplikáciu a otvor ju znova.';

  @override
  String get soundscapePageLabel => 'ZVUKY';

  @override
  String get soundscapePlaybackChannel => 'Zvuky';

  @override
  String get soundscapePlaybackTitle => 'Tvoje zvuky hrajú';

  @override
  String get soundscapeSaveMixTitle => 'Uložiť mix';

  @override
  String get soundscapeSaveMixMessage => 'Pomenuj svoj mix.';

  @override
  String get soundscapeRenameMixTitle => 'Premenovať mix';

  @override
  String get soundscapeRenameMixMessage => 'Daj tomuto mixu nový názov.';

  @override
  String get soundscapeMixNameLabel => 'Názov';

  @override
  String get soundscapeMixNameSave => 'Uložiť';

  @override
  String get soundscapeMixRename => 'Premenovať';

  @override
  String get soundscapeMixDelete => 'Zmazať';

  @override
  String get soundscapeMixDeleted => 'Mix zmazaný.';

  @override
  String get soundscapeUndo => 'Vrátiť';

  @override
  String get soundscapeMixNotDeleted => 'Mix sa nepodarilo zmazať.';

  @override
  String soundscapeMixesFull(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Máš $count uložených mixov. Jeden zmaž, aby si mohol uložiť ďalší.',
      many: 'Máš $count uloženého mixu. Jeden zmaž, aby si mohol uložiť ďalší.',
      few: 'Máš $count uložené mixy. Jeden zmaž, aby si mohol uložiť ďalší.',
      one: 'Máš $count uložený mix. Zmaž ho, aby si mohol uložiť ďalší.',
    );
    return '$_temp0';
  }

  @override
  String get soundscapeMixOptionsHint => 'Premenovať alebo zmazať';

  @override
  String get subscriptionPlanMonthly => 'Mesačné';

  @override
  String get subscriptionPlanYearly => 'Ročné';

  @override
  String get subscriptionPlanLifetime => 'Doživotné';

  @override
  String subscriptionPerMonth(String price) {
    return '$price/mes.';
  }

  @override
  String subscriptionPerYear(String price) {
    return '$price/rok';
  }

  @override
  String get subscriptionTitle => 'Odomkni GoodNight';

  @override
  String get subscriptionTitleTrial => 'Vyskúšaj GoodNight zadarmo';

  @override
  String get subscriptionSubscribe => 'Predplatiť';

  @override
  String subscriptionTryFor(String price) {
    return 'Vyskúšať za $price';
  }

  @override
  String subscriptionTermsMonthly(String price) {
    return '$price. Obnovuje sa mesačne až do zrušenia.';
  }

  @override
  String subscriptionTermsYearly(String price) {
    return '$price. Obnovuje sa ročne až do zrušenia.';
  }

  @override
  String subscriptionTermsTrialMonthly(String trial, String price) {
    return '$trial zadarmo, potom $price. Obnovuje sa mesačne až do zrušenia.';
  }

  @override
  String subscriptionTermsTrialYearly(String trial, String price) {
    return '$trial zadarmo, potom $price. Obnovuje sa ročne až do zrušenia.';
  }

  @override
  String subscriptionDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dní',
      many: '$count dňa',
      few: '$count dni',
      one: '1 deň',
    );
    return '$_temp0';
  }

  @override
  String subscriptionWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count týždňov',
      many: '$count týždňa',
      few: '$count týždne',
      one: '1 týždeň',
    );
    return '$_temp0';
  }

  @override
  String subscriptionMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mesiacov',
      many: '$count mesiaca',
      few: '$count mesiace',
      one: '1 mesiac',
    );
    return '$_temp0';
  }

  @override
  String subscriptionYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rokov',
      many: '$count roka',
      few: '$count roky',
      one: '1 rok',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTrialChip(String trial) {
    return '$trial zadarmo';
  }

  @override
  String get subscriptionNoTrial => 'bez skúšobnej doby';

  @override
  String get subscriptionToday => 'Dnes';

  @override
  String get subscriptionTodayFree => 'Plný prístup zadarmo';

  @override
  String subscriptionDay(int day) {
    return 'Deň $day';
  }

  @override
  String get subscriptionReminderLine =>
      'Dva dni vopred ti pripomenieme koniec';

  @override
  String get subscriptionCheckDate => 'Skontroluj dátum v Nastaveniach';

  @override
  String subscriptionChargeLine(String price) {
    return 'Začneš platiť $price, ak nezrušíš';
  }

  @override
  String subscriptionTodayPaid(String price) {
    return '$price, plný prístup';
  }

  @override
  String get subscriptionEveryMonth => 'Každý mesiac';

  @override
  String get subscriptionEveryYear => 'Každý rok';

  @override
  String subscriptionRenewsLine(String price) {
    return '$price sa obnovuje až do zrušenia';
  }

  @override
  String subscriptionNothingBefore(int day) {
    return 'Zrušiť môžeš kedykoľvek. Pred dňom $day nič neplatíš.';
  }

  @override
  String get subscriptionCancelInSettings =>
      'Zrušiť môžeš kedykoľvek v Nastaveniach.';

  @override
  String subscriptionFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dní zadarmo',
      many: '$count dňa zadarmo',
      few: '$count dni zadarmo',
      one: 'deň zadarmo',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count týždňov zadarmo',
      many: '$count týždňa zadarmo',
      few: '$count týždne zadarmo',
      one: 'týždeň zadarmo',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mesiacov zadarmo',
      many: '$count mesiaca zadarmo',
      few: '$count mesiace zadarmo',
      one: 'mesiac zadarmo',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rokov zadarmo',
      many: '$count roka zadarmo',
      few: '$count roky zadarmo',
      one: 'rok zadarmo',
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
    return 'Plán $trialPlan ponúka $trial. Plán $plan začína dnes za $price.';
  }

  @override
  String subscriptionWinBackElsewhere(
    String trialPlan,
    String length,
    String plan,
    String price,
  ) {
    return 'Plán $trialPlan ponúka $length zadarmo. Plán $plan začína dnes za $price.';
  }

  @override
  String get subscriptionShieldTitle => 'Nič neplatíš';

  @override
  String subscriptionShieldLine(int day) {
    return 'pred dňom $day';
  }

  @override
  String get subscriptionShieldCancelTitle => 'Zrušiť';

  @override
  String get subscriptionShieldCancelLine => 'kedykoľvek';

  @override
  String subscriptionShieldRemind(int day, String price, int reminder) {
    return 'Zadarmo do dňa $day, potom $price, ak nezrušíš. Pripomenieme ti to v deň $reminder.';
  }

  @override
  String subscriptionShieldCheckDate(int day, String price) {
    return 'Zadarmo do dňa $day, potom $price, ak nezrušíš. Skontroluj dátum v Nastaveniach.';
  }

  @override
  String subscriptionShieldFree(int day, String price) {
    return 'Zadarmo do dňa $day, potom $price, ak nezrušíš.';
  }

  @override
  String subscriptionShieldMonthly(String price) {
    return '$price dnes, potom každý mesiac až do zrušenia.';
  }

  @override
  String subscriptionShieldYearly(String price) {
    return '$price dnes, potom každý rok až do zrušenia.';
  }

  @override
  String get subscriptionNothingToRestore =>
      'Nenašli sme žiadne predplatné na obnovenie.';

  @override
  String get subscriptionNotEntitled =>
      'Nákup prebehol, ale ešte nie je aktívny. Skús Obnoviť.';

  @override
  String get subscriptionPending =>
      'Čaká sa na schválenie. GoodNight sa otvorí po schválení.';

  @override
  String get subscriptionOffline => 'Si offline. Pripoj sa a skús to znova.';

  @override
  String get subscriptionStoreUnavailable =>
      'Nákupy nie sú na tomto zariadení dostupné.';

  @override
  String get subscriptionPlanUnavailable => 'Tento plán teraz nie je dostupný.';

  @override
  String get subscriptionAlreadyOwned => 'Tento plán už máš. Skús Obnoviť.';

  @override
  String get subscriptionFailed => 'Niečo sa pokazilo. Skús to znova.';

  @override
  String get subscriptionFinishFailed =>
      'Nepodarilo sa dokončiť. Skús to znova.';

  @override
  String get subscriptionTryAgain => 'Skúsiť znova';

  @override
  String get subscriptionLastStep => 'Posledný krok';

  @override
  String get subscriptionLoadFailedTitle => 'Plány sa nepodarilo načítať';

  @override
  String get subscriptionLoadFailedMessage =>
      'Skontroluj pripojenie a skús to znova.';

  @override
  String get subscriptionRestore => 'Obnoviť';

  @override
  String get subscriptionRestoring => 'Obnovuje sa…';

  @override
  String get subscriptionTerms => 'Podmienky';

  @override
  String get subscriptionPrivacy => 'Súkromie';

  @override
  String get subscriptionReminderChannel => 'Pripomienka konca obdobia zadarmo';

  @override
  String get subscriptionReminderChannelInfo =>
      'Upozornenie dva dni pred koncom obdobia zadarmo.';

  @override
  String get subscriptionReminderTitle => 'Obdobie zadarmo sa skončí o dva dni';

  @override
  String get subscriptionReminderBody => 'Ak dnes zrušíš, nič nezaplatíš.';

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
    return 'Zadarmo do $date';
  }

  @override
  String subscriptionFreeUntilThen(String date, String price) {
    return 'Zadarmo do $date, potom $price';
  }

  @override
  String subscriptionRenews(String date) {
    return 'Obnoví sa $date';
  }

  @override
  String subscriptionRenewsAt(String date, String price) {
    return 'Obnoví sa $date za $price';
  }

  @override
  String get subscriptionBillingIssue =>
      'Obchod nemohol strhnúť poslednú platbu. Aktualizuj ju v časti Spravovať predplatné.';

  @override
  String get subscriptionManageFailed =>
      'Predplatné v obchode sa nepodarilo otvoriť.';

  @override
  String get subscriptionSection => 'Predplatné';

  @override
  String get subscriptionManage => 'Spravovať predplatné';

  @override
  String get subscriptionDeleteTitle => 'Máš aktívne predplatné';

  @override
  String get subscriptionDeleteMessage =>
      'Zmazaním účtu sa nezruší. Obchod bude účtovať ďalej, kým ho tam nezrušíš.';

  @override
  String get subscriptionDeleteContinue => 'Pokračovať k zmazaniu';

  @override
  String subscriptionStartFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Začať $count dní zadarmo',
      many: 'Začať $count dňa zadarmo',
      few: 'Začať $count dni zadarmo',
      one: 'Začať deň zadarmo',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Začať $count týždňov zadarmo',
      many: 'Začať $count týždňa zadarmo',
      few: 'Začať $count týždne zadarmo',
      one: 'Začať týždeň zadarmo',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Začať $count mesiacov zadarmo',
      many: 'Začať $count mesiaca zadarmo',
      few: 'Začať $count mesiace zadarmo',
      one: 'Začať mesiac zadarmo',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Začať $count rokov zadarmo',
      many: 'Začať $count roka zadarmo',
      few: 'Začať $count roky zadarmo',
      one: 'Začať rok zadarmo',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Plný prístup, $count dní zadarmo',
      many: 'Plný prístup, $count dňa zadarmo',
      few: 'Plný prístup, $count dni zadarmo',
      one: 'Plný prístup, deň zadarmo',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Plný prístup, $count týždňov zadarmo',
      many: 'Plný prístup, $count týždňa zadarmo',
      few: 'Plný prístup, $count týždne zadarmo',
      one: 'Plný prístup, týždeň zadarmo',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Plný prístup, $count mesiacov zadarmo',
      many: 'Plný prístup, $count mesiaca zadarmo',
      few: 'Plný prístup, $count mesiace zadarmo',
      one: 'Plný prístup, mesiac zadarmo',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Plný prístup, $count rokov zadarmo',
      many: 'Plný prístup, $count roka zadarmo',
      few: 'Plný prístup, $count roky zadarmo',
      one: 'Plný prístup, rok zadarmo',
    );
    return '$_temp0';
  }

  @override
  String subscriptionWinBackChip(String length) {
    return 'Vitaj späť · $length zadarmo';
  }

  @override
  String subscriptionNothingBeforeDate(String date) {
    return 'Do $date nič neplatíš. Zrušiť môžeš kedykoľvek.';
  }

  @override
  String subscriptionShieldLineDate(String date) {
    return 'pred $date';
  }

  @override
  String subscriptionShieldRemindDate(
    String date,
    String price,
    String reminder,
  ) {
    return 'Zadarmo do $date, potom $price, ak nezrušíš. Dňa $reminder ti to pripomenieme.';
  }

  @override
  String subscriptionShieldCheckSettingsDate(String date, String price) {
    return 'Zadarmo do $date, potom $price, ak nezrušíš. Skontroluj dátum v Nastaveniach.';
  }

  @override
  String subscriptionShieldFreeDate(String date, String price) {
    return 'Zadarmo do $date, potom $price, ak nezrušíš.';
  }

  @override
  String sunUpSince(String time) {
    return 'Slnko vyšlo o $time.';
  }

  @override
  String sunUpSinceAbout(String time) {
    return 'Slnko vyšlo okolo $time.';
  }

  @override
  String sunSunriseAt(String time) {
    return 'Východ slnka o $time.';
  }

  @override
  String sunSunriseAtAbout(String time) {
    return 'Východ slnka okolo $time.';
  }

  @override
  String get sunDaylightNow =>
      'Desať minút denného svetla teraz ti pomôže večer zaspať.';

  @override
  String get sunDaylightSoon =>
      'Desať minút denného svetla krátko po východe ti pomôže večer zaspať.';

  @override
  String get sunSection => 'Slnko a obloha';

  @override
  String get sunEstimated => 'Časy slnka sú odhadnuté.';

  @override
  String get sunAllowLocationMessage =>
      'Povoľ polohu pre svoj vlastný východ a západ slnka.';

  @override
  String get sunAllowLocation => 'Povoliť polohu';

  @override
  String get sunTimes => 'Východ a západ';

  @override
  String get sunNotKnownYet => 'Zatiaľ neznáme';

  @override
  String get sunUpAllDay => 'Slnko celý deň';

  @override
  String get sunDownAllDay => 'Celý deň bez slnka';

  @override
  String sunAllDayFromTimeZone(String times) {
    return '$times, podľa časového pásma';
  }

  @override
  String sunTimesFromTimeZone(String sunrise, String sunset) {
    return 'Okolo $sunrise a $sunset, podľa časového pásma';
  }

  @override
  String get sunFromLocation => 'Podľa tvojej polohy';

  @override
  String sunTimesValue(String sunrise, String sunset) {
    return '$sunrise · $sunset';
  }

  @override
  String get tonightGoodMorning => 'Dobré ráno';

  @override
  String get tonightGoodAfternoon => 'Dobré popoludnie';

  @override
  String get tonightGoodEvening => 'Dobrý večer';

  @override
  String get tonightCheckIn => 'Aká bola noc?';

  @override
  String get tonightSeeNight => 'Zobraziť moju noc';

  @override
  String get tonightStartSleep => 'Začať spánok';

  @override
  String tonightSourceAppleWatch(String source) {
    return 'Apple Watch · cez $source';
  }

  @override
  String tonightSourceWatch(String source) {
    return 'Tvoje hodinky · cez $source';
  }

  @override
  String get tonightTitle => 'Dnes';

  @override
  String tonightLastNightScore(int score) {
    return 'Minulá noc $score';
  }

  @override
  String get tonightAllowMicrophone => 'Povoľ mikrofón';

  @override
  String tonightNoPhoneWatch(String link) {
    return 'Tvoje noci prichádzajú z hodiniek. $link a meraj aj telefónom.';
  }

  @override
  String tonightNoPhoneJournal(String link) {
    return 'Tvoje noci prichádzajú z Denníka. $link a meraj telefónom.';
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
  String get tonightToFallAsleep => 'do zaspania';

  @override
  String get tonightEstimated => 'Odhad z telefónu';

  @override
  String get tonightTargetsSaveFailed =>
      'Tvoje ciele spánku sa nepodarilo uložiť.';

  @override
  String get tonightBedSheetTitle => 'Čas spánku';

  @override
  String tonightBedOutOfRange(String earliest, String latest) {
    return 'Čas spánku musí byť medzi $earliest a $latest.';
  }

  @override
  String get tonightSave => 'Uložiť';

  @override
  String get trackedNightWakeUpBy => 'Vstať do';

  @override
  String trackedNightWakeUpByTime(String time) {
    return 'Vstať do $time';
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
      other: 'Môže zvoniť najneskôr $hours hodín po štarte.',
      many: 'Môže zvoniť najneskôr $hours hodiny po štarte.',
      few: 'Môže zvoniť najneskôr $hours hodiny po štarte.',
      one: 'Môže zvoniť najneskôr 1 hodinu po štarte.',
    );
    return '$_temp0';
  }

  @override
  String trackedNightSmartWindow(String from, String wake) {
    return 'Medzi $from a $wake, v najľahšej chvíli spánku.';
  }

  @override
  String get trackedNightAlarmNotificationsOff =>
      'Upozornenia sú vypnuté: Odložiť a Vypnúť len v aplikácii.';

  @override
  String get trackedNightNoAlarmTonight =>
      'Dnes bez budíka. Ráno ukonči noc sám.';

  @override
  String get trackedNightWakeSheetMessage =>
      'Chytré budenie môže zazvoniť skôr, nikdy neskôr.';

  @override
  String trackedNightWakeTooLate(int hours, String latest) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other:
          'Môže zvoniť najneskôr $hours hodín po štarte. Teraz najneskôr o $latest.',
      many:
          'Môže zvoniť najneskôr $hours hodiny po štarte. Teraz najneskôr o $latest.',
      few:
          'Môže zvoniť najneskôr $hours hodiny po štarte. Teraz najneskôr o $latest.',
      one:
          'Môže zvoniť najneskôr 1 hodinu po štarte. Teraz najneskôr o $latest.',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightSave => 'Uložiť';

  @override
  String get trackedNightCheckInOpenFailedTitle => 'Noc sa nepodarilo otvoriť';

  @override
  String get trackedNightCheckInOpenFailedMessage => 'Vráť sa a skús to znova.';

  @override
  String get trackedNightBack => 'Späť';

  @override
  String get trackedNightFinishFailed =>
      'Noc sa nepodarilo ukončiť. Skús to znova.';

  @override
  String get trackedNightFinishFailedLater =>
      'Noc sa nepodarilo ukončiť. Skús to znova alebo sa vráť: ukončí sa pri ďalšom otvorení GoodNight.';

  @override
  String get trackedNightBackToTonight => 'Späť na Dnes';

  @override
  String get trackedNightGoodMorning => 'Dobré ráno';

  @override
  String get trackedNightHowDoYouFeel => 'Ako sa cítiš?';

  @override
  String trackedNightCheckInNight(String night, String start, String end) {
    return '$night · $start – $end';
  }

  @override
  String get trackedNightNoteLabel => 'Poznámka';

  @override
  String get trackedNightNoteHint => 'Niečo k tejto noci? (nepovinné)';

  @override
  String get trackedNightSeeMyNight => 'Zobraziť moju noc';

  @override
  String get trackedNightTagsTonight => 'Dnes';

  @override
  String trackedNightTagsHealthSource(String store) {
    return 'Tréningy a kroky pochádzajú z $store.';
  }

  @override
  String get trackedNightTagsTitle => 'Štítky';

  @override
  String get trackedNightTagsEdit => 'Upraviť';

  @override
  String get trackedNightTagsNone => 'Táto noc nemá štítky.';

  @override
  String trackedNightWorkoutAt(String time) {
    return 'Tréning $time';
  }

  @override
  String trackedNightWorkoutFrom(String time, String store) {
    return 'Tréning o $time pochádza z $store.';
  }

  @override
  String get trackedNightDone => 'Hotovo';

  @override
  String get trackedNightDeleteFailed =>
      'Noc sa nepodarilo zmazať. Skús to znova.';

  @override
  String get trackedNightAnswerSaveFailed =>
      'Odpoveď sa nepodarilo uložiť. Skús to znova.';

  @override
  String get trackedNightTagsSaveFailed =>
      'Štítky sa nepodarilo uložiť. Skús to znova.';

  @override
  String get trackedNightGoneTitle => 'Táto noc už tu nie je';

  @override
  String get trackedNightGoneMessage => 'Možno bola zmazaná.';

  @override
  String trackedNightStoppedPartial(String time) {
    return 'Zastavené o $time · čiastočná noc';
  }

  @override
  String get trackedNightWhy => 'Prečo';

  @override
  String get trackedNightSources => 'Zdroje';

  @override
  String get trackedNightHowWeMeasure => 'Ako meriame';

  @override
  String trackedNightInterruptedBanner(String time) {
    return 'GoodNight sa zastavil o $time, takže zvyšok noci sa nezmeral. Toto stihol zachytiť.';
  }

  @override
  String get trackedNightNoMovementTitle => 'Žiadny pohyb';

  @override
  String get trackedNightNoMovementMessage =>
      'Dnes polož telefón na matrac k vankúšu, displejom nadol.';

  @override
  String get trackedNightStages => 'Fázy';

  @override
  String trackedNightMeasuredSpan(String start, String end) {
    return 'Zmerané $start – $end';
  }

  @override
  String trackedNightInBed(String duration) {
    return '$duration v posteli';
  }

  @override
  String get trackedNightFeltAwful => 'Ráno: hrozne';

  @override
  String get trackedNightFeltPoor => 'Ráno: zle';

  @override
  String get trackedNightFeltOkay => 'Ráno: ujde to';

  @override
  String get trackedNightFeltGood => 'Ráno: dobre';

  @override
  String get trackedNightFeltGreat => 'Ráno: skvele';

  @override
  String get trackedNightDeleteNight => 'Zmazať noc';

  @override
  String trackedNightAsleepUntil(String time) {
    return 'Spánok do $time';
  }

  @override
  String get trackedNightTimeAsleep => 'Čas spánku';

  @override
  String get trackedNightFellAsleepIn => 'Zaspávanie';

  @override
  String get trackedNightNotRecorded => 'Nezaznamenané';

  @override
  String get trackedNightNeverSettled => 'Bez zaspania';

  @override
  String get trackedNightEfficiency => 'Efektivita';

  @override
  String trackedNightEfficiencyValue(int percent) {
    return '$percent %';
  }

  @override
  String get trackedNightWokeUp => 'Prebudenia';

  @override
  String trackedNightAwakenings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count×',
      many: '$count×',
      few: '$count×',
      one: '1×',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightLowestHeartRate => 'Najnižší tep';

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
  String get trackedNightHowWeMeasureMessage => 'Fázy z telefónu sú odhady.';

  @override
  String get trackedNightGotIt => 'Rozumiem';

  @override
  String get trackedNightMovementTitle => 'Pohyb';

  @override
  String get trackedNightMovementBody =>
      'Na matraci telefón cíti, keď sa otáčaš. Dlhé chvíle pokoja sa počítajú ako ľahký alebo hlboký spánok.';

  @override
  String get trackedNightSoundTitle => 'Zvuk';

  @override
  String get trackedNightSoundBody => 'Mikrofón počuje, aký hluk je v izbe.';

  @override
  String get trackedNightEstimateTitle => 'Odhad, nie diagnóza';

  @override
  String get trackedNightEstimateBody =>
      'Telefón REM spánok nevidí. Hodinky so snímačom tepu merajú presnejšie.';

  @override
  String trackedNightSourcesMessage(String watch, String store) {
    return 'Túto noc meralo zariadenie $watch. GoodNight ju načítal z $store.';
  }

  @override
  String trackedNightSourcesStages(String watch) {
    return 'Zo zariadenia $watch, ktoré meria podľa tepu.';
  }

  @override
  String trackedNightSourcesTimesOnly(String watch) {
    return 'Zariadenie $watch dalo len časy spánku, bez fáz.';
  }

  @override
  String get trackedNightSourcesHeartRateTitle => 'Tep';

  @override
  String trackedNightSourcesHeartRate(String watch, String store) {
    return 'Zo zariadenia $watch, načítané z $store.';
  }

  @override
  String get trackedNightSourcesSoundsTitle => 'Zvuky';

  @override
  String get trackedNightSourcesSoundsPhone => 'Z telefónu na tvojej posteli.';

  @override
  String get trackedNightSourcesSoundsNone =>
      'Začni noc na karte Dnes s telefónom na posteli a budeme počuť chrápanie aj rozprávanie.';

  @override
  String get trackedNightSourcePhoneLowSignal => 'Telefón · len časy, bez fáz';

  @override
  String get trackedNightSourcePhoneTimes => 'Telefón · len časy';

  @override
  String get trackedNightSourcePhoneStages => 'Telefón · odhad fáz';

  @override
  String get trackedNightSourceManual => 'Ručne · len časy';

  @override
  String trackedNightSourceHealthTimes(String store) {
    return '$store · len časy';
  }

  @override
  String trackedNightSourceWatch(String watch, String store) {
    return '$watch · cez $store';
  }

  @override
  String trackedNightSourceWatchTimes(String watch, String store) {
    return '$watch · cez $store · len časy';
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
  String get trackedNightScorePartial => 'Čiastočné';

  @override
  String get trackedNightScorePoor => 'Slabé';

  @override
  String get trackedNightScoreFair => 'Priemerné';

  @override
  String get trackedNightScoreGood => 'Dobré';

  @override
  String get trackedNightScoreGreat => 'Skvelé';

  @override
  String get trackedNightScoreTooShort => 'Príliš krátke';

  @override
  String get trackedNightMicrophoneDenied =>
      'Zapni mikrofón v Nastaveniach, aby sa noc dala zmerať.';

  @override
  String get trackedNightAlarmUnsupported =>
      'Tento telefón nevie nastaviť budík. Dnes ho vypni.';

  @override
  String get trackedNightStartFailed =>
      'Noc sa nepodarilo spustiť. Skús to znova.';

  @override
  String get trackedNightNotificationsOffTitle => 'Upozornenia sú vypnuté';

  @override
  String get trackedNightNotificationsOffMessage =>
      'Budík aj tak zazvoní, ale zamknutý telefón neukáže Odložiť ani Vypnúť. Zapni ich, aby si ho mohol vypnúť zo zamknutej obrazovky.';

  @override
  String get trackedNightTurnOn => 'Zapnúť';

  @override
  String get trackedNightStartAnyway => 'Napriek tomu začať';

  @override
  String get trackedNightSetupTitle => 'Pred spaním';

  @override
  String get trackedNightPlacementTitle => 'Telefón na matraci';

  @override
  String get trackedNightPlacementMessage =>
      'Pri vankúši, displejom nadol. Cíti tvoj pohyb a počuje izbu.';

  @override
  String get trackedNightCharging => 'Nabíja sa. Na noc je všetko pripravené.';

  @override
  String get trackedNightPlugInTitle => 'Pripoj nabíjačku';

  @override
  String get trackedNightPlugInMessage =>
      'Meranie celú noc spotrebuje veľa batérie.';

  @override
  String get trackedNightStart => 'Štart';

  @override
  String get trackedNightShortTitle => 'Krátka noc';

  @override
  String trackedNightShortMessage(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minút je na zmeranie noci málo. Zahodiť ju?',
      many: '$minutes minúty je na zmeranie noci málo. Zahodiť ju?',
      few: '$minutes minúty sú na zmeranie noci málo. Zahodiť ju?',
      one: '1 minúta je na zmeranie noci málo. Zahodiť ju?',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightDiscard => 'Zahodiť';

  @override
  String get trackedNightKeepIt => 'Ponechať';

  @override
  String get trackedNightDiscardFailed => 'Noc sa nepodarilo zahodiť.';

  @override
  String trackedNightNotKept(String day) {
    return 'Neuložené: na deň $day už noc máš';
  }

  @override
  String get trackedNightNoAlarm => 'Bez budíka';

  @override
  String trackedNightSmartFrom(String time) {
    return 'Budenie od $time';
  }

  @override
  String trackedNightRingsAgainAt(String time) {
    return 'Znova zazvoní o $time';
  }

  @override
  String trackedNightWakeUpByRangAt(String wake, String rang) {
    return 'Vstať do $wake · zvonil o $rang';
  }

  @override
  String trackedNightRangAt(String time) {
    return 'zvonil o $time';
  }

  @override
  String get trackedNightSnoozed => 'Odložené';

  @override
  String trackedNightSnooze(String duration) {
    return 'Odložiť o $duration';
  }

  @override
  String get trackedNightNoSnoozesLeft => 'Žiadne ďalšie odloženie';

  @override
  String get trackedNightHoldToStop => 'Podrž a vypni';
}
