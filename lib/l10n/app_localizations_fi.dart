// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Finnish (`fi`).
class AppLocalizationsFi extends AppLocalizations {
  AppLocalizationsFi([String locale = 'fi']) : super(locale);

  @override
  String get accountDeleteRemovesData => 'Tietosi sovelluksessa';

  @override
  String accountDeleteRemovesSignIn(String email) {
    return 'Kirjautumisesi ($email)';
  }

  @override
  String get accountDeleteSubscriptionNote =>
      'Tämä ei peru tilaustasi: laskutus jatkuu sovelluskauppasi kautta, kunnes perut sen siellä.';

  @override
  String get accountDeleteTitle => 'Poista tili';

  @override
  String get accountDeleteGuestTitle => 'Poista tietoni';

  @override
  String get accountDeleteIntro =>
      'Tämä poistaa palvelimiltamme pysyvästi ja heti:';

  @override
  String get accountDeleteAfter => 'Sinut kirjataan ulos. Tätä ei voi perua.';

  @override
  String get accountDeleteAlmostDone =>
      'Melkein valmista: tietosi on poistettu, mutta kirjautumistasi ei vielä. Yritä uudelleen viimeistelläksesi.';

  @override
  String get accountDeleteFinish => 'Yritä uudelleen';

  @override
  String get accountDeleteConfirmTitle => 'Poistetaanko kaikki?';

  @override
  String get accountDeleteConfirmBody => 'Tietosi katoavat lopullisesti.';

  @override
  String get accountDeleteConfirmAppleBody =>
      'Tietosi katoavat lopullisesti. Vahvista kirjautumalla Applella.';

  @override
  String get accountDeleteConfirm => 'Poista';

  @override
  String get accountDeleteSignInTitle => 'Vahvista, että se olet sinä';

  @override
  String get accountDeletePasswordBody =>
      'Poista tilisi syöttämällä salasanasi.';

  @override
  String get accountDeleteSignInBody =>
      'Kirjaudu uudelleen sisään poistaaksesi tilisi.';

  @override
  String get accountDeleteSignInGoogleBody =>
      'Kirjaudu uudelleen Googlella poistaaksesi tilisi.';

  @override
  String get accountDeleteSignInAppleBody =>
      'Kirjaudu uudelleen Applella poistaaksesi tilisi.';

  @override
  String get accountDeleteSignInOr => 'tai';

  @override
  String get accountDeleteUnavailable =>
      'Tilien poistaminen ei ole vielä käytettävissä, joten mitään ei poistettu.';

  @override
  String get accountDeleteOffline =>
      'Olet offline-tilassa, joten mitään ei poistettu. Yhdistä internetiin ja yritä uudelleen.';

  @override
  String get accountDeletePasswordWrong => 'Salasana on väärä';

  @override
  String get accountDeleteOtherAccount =>
      'Tämä on eri tili. Kirjaudu sillä, jota käytät täällä.';

  @override
  String get accountDeleteTooManyRequests =>
      'Liian monta yritystä. Yritä myöhemmin uudelleen';

  @override
  String get accountDeleteFailed =>
      'Tietojasi ei voitu poistaa. Yritä uudelleen';

  @override
  String get accountPrivacyTitle => 'Tietosuoja';

  @override
  String get accountPrivacyShareUsage => 'Jaa käyttötiedot';

  @override
  String get accountPrivacyShareUsageInfo =>
      'Käyttö, kaatumisraportit ja öiden tulokset';

  @override
  String get accountPrivacyPolicy => 'Tietosuojakäytäntö';

  @override
  String get accountPrivacySaveFailed =>
      'Valintaasi ei voitu tallentaa. Yritä uudelleen';

  @override
  String get accountDeleteAlmostDoneTitle => 'Melkein valmista';

  @override
  String get accountDeleteAlmostDoneBody =>
      'tietosi on poistettu, mutta kirjautumistasi ei vielä. Yritä uudelleen viimeistelläksesi.';

  @override
  String get accountKeepNightsTitle => 'Säilytä yösi';

  @override
  String get accountKeepNightsMessage =>
      'Tilin avulla yösi säilyvät, jos vaihdat puhelinta.';

  @override
  String get accountDeletedTitle => 'Tili poistettu';

  @override
  String get accountDeletedMessage =>
      'Yösi on poistettu tästä puhelimesta ja palvelimeltamme.';

  @override
  String get accountDeletedStartAgain => 'Aloita alusta';

  @override
  String get accountSettingsTitle => 'Asetukset';

  @override
  String get accountSettingsAccount => 'Tili';

  @override
  String get accountSettingsHelp => 'Ohje';

  @override
  String get accountSettingsHelpFeedback => 'Ohje ja palaute';

  @override
  String get accountSettingsDataPrivacy => 'Tiedot ja tietosuoja';

  @override
  String get accountCreate => 'Luo tili';

  @override
  String get accountCreateInfo => 'Säilytä yösi, jos vaihdat puhelinta';

  @override
  String get accountSignIn => 'Kirjaudu sisään';

  @override
  String get accountSignedIn => 'Kirjautunut';

  @override
  String get accountSignOut => 'Kirjaudu ulos';

  @override
  String get accountMethodEmail => 'Sähköposti';

  @override
  String get accountShareAnalytics => 'Jaa käyttöanalytiikka';

  @override
  String get accountShareAnalyticsInfoAppleHealth =>
      'Ei koskaan Apple Health -arvoja tai tallenteita';

  @override
  String get accountShareAnalyticsInfoHealthConnect =>
      'Ei koskaan Health Connect -arvoja tai tallenteita';

  @override
  String get alarmNotificationTitle => 'Hyvää huomenta';

  @override
  String get alarmNotificationSnooze => 'Torkku';

  @override
  String get alarmNotificationStop => 'Lopeta';

  @override
  String get alarmChannel => 'Herätys';

  @override
  String get alarmSettingsUnreadable =>
      'Herätysasetuksia ei voitu lukea. Näytetään oletukset.';

  @override
  String get alarmSettingsNotSaved => 'Herätysasetuksia ei voitu tallentaa.';

  @override
  String get alarmSection => 'Herätys';

  @override
  String get alarmNotificationsOffLead => 'Ilmoitukset ovat pois päältä:';

  @override
  String get alarmNotificationsOffMessage =>
      'Torkku ja Lopeta vain sovelluksessa.';

  @override
  String get alarmTurnOn => 'Ota käyttöön';

  @override
  String get alarmSmartWindow => 'Älyikkuna';

  @override
  String get alarmSmartWindowOff => 'Soi herätysaikanasi';

  @override
  String get alarmSmartWindowOn => 'Oletus joka yölle';

  @override
  String get alarmSmartWindowMessage =>
      'Tämä on oletus joka yö ennen nukkumaanmenoa.';

  @override
  String get alarmSnooze => 'Torkku';

  @override
  String get alarmSnoozeMessage => 'Kuinka pian se soi uudelleen.';

  @override
  String get alarmSnoozeLimit => 'Torkkujen raja';

  @override
  String get alarmSnoozeLimitMessage =>
      'Viimeisen torkun jälkeen herätys tarjoaa vain Lopeta-vaihtoehdon.';

  @override
  String get alarmOff => 'Pois';

  @override
  String get alarmNoLimit => 'Ei rajaa';

  @override
  String alarmSnoozes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count torkkua',
      one: '1 torkku',
    );
    return '$_temp0';
  }

  @override
  String get announcementsChannelName => 'Uutisia GoodNightilta';

  @override
  String get announcementsChannelDescription =>
      'Uusia ääniä, ominaisuuksia ja vinkkejä.';

  @override
  String get appTitle => 'GoodNight';

  @override
  String get appStartFailedTitle => 'Käynnistys epäonnistui';

  @override
  String get appStartFailedMessage => 'Tarkista yhteytesi ja yritä uudelleen.';

  @override
  String get appTryAgain => 'Yritä uudelleen';

  @override
  String get authSignIn => 'Kirjaudu sisään';

  @override
  String get authSignUp => 'Luo tili';

  @override
  String get authSignInWithEmail => 'Kirjaudu sähköpostilla';

  @override
  String get authEmail => 'Sähköposti';

  @override
  String get authPassword => 'Salasana';

  @override
  String get authForgotPassword => 'Unohtuiko salasana?';

  @override
  String get authSwitchToSignUp => 'Eikö sinulla ole tiliä? Luo tili';

  @override
  String get authSwitchToSignIn => 'Onko sinulla jo tili? Kirjaudu sisään';

  @override
  String get authContinueWithGoogle => 'Jatka Googlella';

  @override
  String get authContinueWithApple => 'Jatka Applella';

  @override
  String get authUseEmail => 'Käytä sähköpostia';

  @override
  String get authOtherOptions => 'Muut vaihtoehdot';

  @override
  String get authContinueAsGuest => 'Jatka vieraana';

  @override
  String get authSigningIn => 'Kirjaudutaan…';

  @override
  String authTerms(String terms, String privacy) {
    return 'Jatkamalla hyväksyt $terms ja $privacy.';
  }

  @override
  String get authTermsLink => 'käyttöehdot';

  @override
  String get authPrivacyLink => 'tietosuojakäytännön';

  @override
  String get authInvalidEmail => 'Anna kelvollinen sähköpostiosoite';

  @override
  String get authShortPassword => 'Käytä vähintään 6 merkkiä';

  @override
  String get authResetSent => 'Salasanan palautusviesti lähetetty';

  @override
  String get authSignInFailed =>
      'Kirjautuminen ei valmistunut. Yritä uudelleen.';

  @override
  String get authLinkFailed => 'Kirjautuminen epäonnistui. Yritä uudelleen.';

  @override
  String get authNotNow => 'Ei nyt';

  @override
  String get authReplaceGuestTitle => 'Käytetäänkö olemassa olevaa tiliäsi?';

  @override
  String get authReplaceGuestBody =>
      'Tämän puhelimen yösi säilyvät. Tästä lähtien käytetään tilin omia asetuksia.';

  @override
  String get authReplaceGuestConfirm => 'Käytä olemassa olevaa tiliä';

  @override
  String get authVerifyEmailTitle => 'Tarkista sähköpostisi';

  @override
  String get authVerifyEmailBody =>
      'Viimeistele tilisi luominen napauttamalla lähettämäämme linkkiä. Jatkamme heti, kun se on vahvistettu.';

  @override
  String get authSentTo => 'Lähetetty osoitteeseen';

  @override
  String get authWaitingForVerification => 'Odotetaan vahvistusta…';

  @override
  String get authResendEmail => 'Lähetä viesti uudelleen';

  @override
  String authResendIn(String seconds) {
    return 'Lähetä uudelleen $seconds s kuluttua';
  }

  @override
  String get authEmailSent => 'Viesti lähetetty';

  @override
  String get authUseAnotherAccount => 'Käytä toista sähköpostia';

  @override
  String get authChangeEmailTitle => 'Vaihda sähköposti';

  @override
  String get authChangeEmailBody =>
      'Lähetämme uuden linkin. Tietosi pysyvät tällä tilillä.';

  @override
  String get authNewEmail => 'Uusi sähköposti';

  @override
  String get authSendLink => 'Lähetä linkki';

  @override
  String get authSignOutInstead => 'Kirjaudu mieluummin ulos';

  @override
  String get authVerificationFailed => 'Jokin meni vikaan. Yritä uudelleen.';

  @override
  String get authTooManyEmails =>
      'Odota minuutti ennen kuin lähetät uuden viestin.';

  @override
  String get authErrorWrongCredentials => 'Sähköposti tai salasana on väärä';

  @override
  String get authErrorEmailInUse => 'Tämä sähköposti on jo rekisteröity';

  @override
  String get authErrorWeakPassword => 'Salasana on liian heikko';

  @override
  String get authErrorInvalidEmail => 'Sähköpostiosoite ei kelpaa';

  @override
  String get authErrorRecentLogin => 'Kirjaudu uudelleen jatkaaksesi';

  @override
  String get authErrorSignIn => 'Kirjautuminen epäonnistui. Yritä uudelleen';

  @override
  String get authErrorGeneric => 'Jokin meni vikaan. Yritä uudelleen';

  @override
  String get authSignInWithApple => 'Kirjaudu Applella';

  @override
  String get authEmailHint => 'sinä@esimerkki.fi';

  @override
  String get authPasswordHint => 'Vähintään 6 merkkiä';

  @override
  String get authOrWithEmail => 'tai sähköpostilla';

  @override
  String get backupNotYet => 'Ei vielä varmuuskopioitu';

  @override
  String get backupJustNow => 'Varmuuskopioitu · juuri nyt';

  @override
  String backupMinutesAgo(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Varmuuskopioitu · $minutes min sitten',
      one: 'Varmuuskopioitu · 1 min sitten',
    );
    return '$_temp0';
  }

  @override
  String backupHoursAgo(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Varmuuskopioitu · $hours t sitten',
      one: 'Varmuuskopioitu · 1 t sitten',
    );
    return '$_temp0';
  }

  @override
  String get backupYesterday => 'Varmuuskopioitu · eilen';

  @override
  String backupDaysAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Varmuuskopioitu · $days päivää sitten',
      one: 'Varmuuskopioitu · 1 päivä sitten',
    );
    return '$_temp0';
  }

  @override
  String get backupExport => 'Vie yöni';

  @override
  String get backupExportInfo =>
      'Jokaisen yön yhteenveto CSV- ja JSON-muodossa';

  @override
  String get backupDeleteAll => 'Poista kaikki yöt';

  @override
  String get backupDeleteAllTitle => 'Poistetaanko kaikki yöt?';

  @override
  String get backupDeleteAllMessage =>
      'Jokainen yö, klippi ja merkintä poistuu tästä puhelimesta ja palvelimeltamme. Tilisi ja asetuksesi säilyvät.';

  @override
  String get backupDeleteAllFailed =>
      'Kaikkia öitä ei voitu poistaa. Yritä uudelleen.';

  @override
  String get backupExportFailed => 'Öitäsi ei voitu viedä. Yritä uudelleen.';

  @override
  String get backupDeletedAll => 'Kaikki yöt poistettu';

  @override
  String get captureNotificationChannel => 'Yö';

  @override
  String get captureNotificationTitle => 'Yötäsi seurataan';

  @override
  String get captureMicrophoneOff => 'Mikrofoni on pois päältä.';

  @override
  String get captureMicrophoneOffMessage => 'Ilman sitä yötä ei voi mitata.';

  @override
  String get captureAllowMicrophone => 'Salli mikrofoni';

  @override
  String get commonCancel => 'Kumoa';

  @override
  String get commonRetry => 'Yritä uudelleen';

  @override
  String get coreStageAwake => 'Hereillä';

  @override
  String get coreStageRem => 'REM';

  @override
  String get coreStageLight => 'Kevyt';

  @override
  String get coreStageDeep => 'Syvä';

  @override
  String coreStageDuration(String stage, String duration) {
    return '$stage $duration';
  }

  @override
  String coreStagesLabel(String summary) {
    return 'Univaiheet: $summary';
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
  String get coreSoundSnoring => 'Kuorsaus';

  @override
  String get coreSoundCough => 'Yskä';

  @override
  String get coreSoundTalking => 'Puhe';

  @override
  String get coreSoundNoise => 'Melu';

  @override
  String coreSoundHeard(String sound) {
    return '$sound, kuultu';
  }

  @override
  String get coreBed => 'Nukkumaan';

  @override
  String get coreWake => 'Herätys';

  @override
  String coreNightTime(String name, String time) {
    return '$name $time';
  }

  @override
  String coreNightTimeNote(String name, String time, String note) {
    return '$name $time, $note';
  }

  @override
  String get coreHoldLabel => 'Lopeta yö pitämällä painettuna';

  @override
  String get coreHoldHint => 'Lopeta pitämällä';

  @override
  String get coreHoldDone => 'Hyvää huomenta';

  @override
  String get coreHoldKeep => 'Pidä painettuna…';

  @override
  String get coreClipDelete => 'Poista';

  @override
  String coreClipPlayed(String position, String length) {
    return 'Toistettu $position/$length';
  }

  @override
  String get coreClipPrevious => 'Edellinen klippi';

  @override
  String get coreClipNext => 'Seuraava klippi';

  @override
  String get corePause => 'Tauko';

  @override
  String get corePlay => 'Toista';

  @override
  String get coreClose => 'Sulje';

  @override
  String get coreBack => 'Takaisin';

  @override
  String get coreSettings => 'Asetukset';

  @override
  String get coreTurnOn => 'Ota käyttöön';

  @override
  String get corePlacementLabel =>
      'Puhelin patjalla tyynyn vieressä näyttö alaspäin';

  @override
  String get coreTabTonight => 'Tänä yönä';

  @override
  String get coreTabJournal => 'Päiväkirja';

  @override
  String get coreTabInsights => 'Havainnot';

  @override
  String get coreTabSounds => 'Äänet';

  @override
  String get coreScoreNone => 'Ei pisteitä.';

  @override
  String coreScoreNoneReason(String reason) {
    return 'Ei pisteitä. $reason';
  }

  @override
  String coreScore(int score) {
    return 'Pisteet $score';
  }

  @override
  String coreScoreWord(int score, String word) {
    return 'Pisteet $score, $word';
  }

  @override
  String get coreSounds => 'Äänet';

  @override
  String get coreSoundsNone => 'Äänet: ei yhtään';

  @override
  String coreSoundsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Äänet: $count yön aikana',
      one: 'Äänet: 1 yön aikana',
    );
    return '$_temp0';
  }

  @override
  String get corePlayMusic => 'Toista musiikki';

  @override
  String get coreMuteMusic => 'Mykistä musiikki';

  @override
  String coreProgressSteps(int done, int steps) {
    return '$done/$steps';
  }

  @override
  String get coreMetricNoValue => 'ei arvoa';

  @override
  String get coreMetricBetter => 'parempi';

  @override
  String get coreMetricWorse => 'huonompi';

  @override
  String get coreHours => 'Tunnit';

  @override
  String get coreMinutes => 'Minuutit';

  @override
  String get coreHoursUnit => 't';

  @override
  String get coreMinutesUnit => 'min';

  @override
  String get coreAmPm => 'ap. tai ip.';

  @override
  String get coreMoodAwful => 'Kamala';

  @override
  String get coreMoodPoor => 'Huono';

  @override
  String get coreMoodOkay => 'Ok';

  @override
  String get coreMoodGood => 'Hyvä';

  @override
  String get coreMoodGreat => 'Mahtava';

  @override
  String get coreMoodLabel => 'Miltä sinusta tuntuu';

  @override
  String coreTimeRange(String start, String end) {
    return '$start–$end';
  }

  @override
  String get coreDeleteNightTitle => 'Poistetaanko tämä yö?';

  @override
  String coreDeleteNightMessage(String day, String times) {
    return '$day, $times. Sitä ei voi palauttaa.';
  }

  @override
  String get coreDeleteNight => 'Poista yö';

  @override
  String get coreKeepIt => 'Säilytä';

  @override
  String coreSunsetAt(String time) {
    return 'auringonlasku $time';
  }

  @override
  String coreSunriseAt(String time) {
    return 'auringonnousu $time';
  }

  @override
  String coreBpm(int bpm) {
    return '$bpm lyöntiä/min';
  }

  @override
  String get coreSunset => 'Auringonlasku';

  @override
  String get coreSunrise => 'Auringonnousu';

  @override
  String coreSunsetTime(String time) {
    return 'Auringonlasku $time';
  }

  @override
  String coreSunriseTime(String time) {
    return 'Auringonnousu $time';
  }

  @override
  String get corePuffIdle => 'Puff, joutilaana';

  @override
  String get corePuffSleepy => 'Puff, uninen';

  @override
  String get corePuffAsleep => 'Puff, nukkuu';

  @override
  String get corePuffWaking => 'Puff, heräämässä';

  @override
  String get corePuffHappy => 'Puff, iloinen';

  @override
  String get corePuffConcerned => 'Puff, huolissaan';

  @override
  String get corePuffCelebrating => 'Puff, juhlii';

  @override
  String get coreSleepWaveWaves =>
      'Uni tulee aaltoina, noin 90 minuutin välein.';

  @override
  String get coreSleepWaveLightDeep =>
      'Kevyttä, sitten syvää, sitten taas kevyttä.';

  @override
  String get coreSleepWaveHeavy =>
      'Syvästä unesta herääminen tuntuu raskaalta.';

  @override
  String coreSleepWaveWakeUpBy(String time) {
    return 'Heräät viimeistään klo $time. Yö soljuu eteenpäin.';
  }

  @override
  String coreSleepWaveValley(String time) {
    return 'Tavallinen herätys klo $time osuisi syvään laaksoon.';
  }

  @override
  String coreSleepWaveWaits(String time) {
    return 'Klo $time alkaen se odottaa kevyintä hetkeäsi.';
  }

  @override
  String get coreSleepWaveEarly =>
      'Hieman aikaisin, kevyessä unessa: parempi aamu, ei menetettyä unta.';

  @override
  String get coreSleepWaveWhatIf => 'ENTÄ JOS';

  @override
  String coreSleepWavePlain(String time) {
    return 'Tavallinen herätys klo $time: tokkurainen';
  }

  @override
  String get coreSleepWavePlainAlarm => 'tavallinen herätys';

  @override
  String coreSleepWaveWakeBy(String time) {
    return 'Herää viimeistään klo $time';
  }

  @override
  String get coreSleepWaveLight => 'kevyt';

  @override
  String get coreSleepWaveDeep => 'syvä';

  @override
  String get coreSleepWaveCycle => 'noin 90 min';

  @override
  String get coreTourPhoneRests =>
      'Puhelimesi lepää patjalla tyynysi vieressä.';

  @override
  String get coreTourFeelsBreathing =>
      'Se tuntee tasaisen hengityksesi ja pienet liikkeesi.';

  @override
  String get coreTourBecomeStages =>
      'Niistä tulee univaiheesi: kevyt, syvä, hereillä.';

  @override
  String get coreTourMicrophone => 'Mikrofoni kuulee myös yön.';

  @override
  String get coreTourSoundsKinds => 'Kuorsausta, yskäisy, muutama sana unissa.';

  @override
  String get coreTourEachLands => 'Jokainen osuu yöhösi omaan aikaansa.';

  @override
  String get coreTourBreathing => 'Hengitys, liike';

  @override
  String get coreTourStages => 'Vaiheet';

  @override
  String get coreTapToSkip => 'Ohita napauttamalla';

  @override
  String get coreTourNightTitle => 'Perjantaiyö';

  @override
  String get coreTourScoreWord => 'Hyvä';

  @override
  String get coreTourSource => 'Puhelin · vaiheet arvioitu';

  @override
  String get coreTourHowWeMeasure => 'Näin mittaamme';

  @override
  String coreTourInBed(String duration) {
    return '$duration sängyssä';
  }

  @override
  String coreClips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count klippiä',
      one: '1 klippi',
    );
    return '$_temp0';
  }

  @override
  String get coreTourTimeAsleep => 'Uniaika';

  @override
  String get coreTourFellAsleepIn => 'Nukahtamisaika';

  @override
  String get coreTourEfficiency => 'Tehokkuus';

  @override
  String get coreTourWokeUp => 'Heräsit';

  @override
  String coreTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kertaa',
      one: '1 kerran',
    );
    return '$_temp0';
  }

  @override
  String get coreSkip => 'Ohita';

  @override
  String get coreAllSounds => 'Kaikki äänet';

  @override
  String get coreOrbCloseLevel => 'Sulje voimakkuus';

  @override
  String get coreOrbSetLevel => 'Säädä voimakkuutta';

  @override
  String coreOrbDownloading(String name) {
    return '$name, ladataan';
  }

  @override
  String coreOrbInMix(String name) {
    return '$name, miksauksessasi';
  }

  @override
  String coreOrbNotInMix(String name) {
    return '$name, ei miksauksessasi';
  }

  @override
  String coreOrbVolume(String name) {
    return '$name, äänenvoimakkuus';
  }

  @override
  String get coreHowOften => 'Kuinka usein';

  @override
  String coreHowOftenOf(int n, int count) {
    return 'Kuinka usein, $n/$count';
  }

  @override
  String get feedbackTitle => 'Ohje ja palaute';

  @override
  String get feedbackMessage => 'Viesti';

  @override
  String get feedbackMessageHint => 'Kerro, mitä tapahtui tai mitä toivoisit…';

  @override
  String get feedbackEmail => 'Sähköposti vastaustamme varten';

  @override
  String get feedbackNote =>
      'Liitämme mukaan sovelluksen version, laitteen ja tilin tunnuksen, jotta voimme auttaa nopeammin.';

  @override
  String get feedbackSend => 'Lähetä';

  @override
  String get feedbackSent => 'Kiitos! Viestisi on matkalla.';

  @override
  String get feedbackFailed => 'Viestiäsi ei voitu lähettää. Yritä uudelleen.';

  @override
  String get feedbackOffline => 'Ei internetyhteyttä';

  @override
  String get feedbackEmptyMessage => 'Kirjoita ensin viesti';

  @override
  String get feedbackBadEmail =>
      'Anna kelvollinen sähköpostiosoite tai jätä kenttä tyhjäksi';

  @override
  String get feedbackEmailHint => 'sinä@esimerkki.fi';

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
  String get gateUpdateRequiredTitle => 'Aika päivittää';

  @override
  String get gateUpdateRequiredMessage =>
      'Tätä GoodNightin versiota ei enää tueta. Päivitä, niin voit jatkaa öidesi seurantaa.';

  @override
  String get gateUpdate => 'Päivitä';

  @override
  String get gateMaintenanceTitle => 'Huoltokatko';

  @override
  String get gateMaintenanceMessage =>
      'Teemme parannuksia. Yritä hetken kuluttua uudelleen.';

  @override
  String get gateTryAgain => 'Yritä uudelleen';

  @override
  String get gateChecking => 'Tarkistetaan';

  @override
  String get gateUpdateAvailableTitle => 'Uusi versio on valmis';

  @override
  String get gateUpdateAvailableMessage =>
      'Päivitä GoodNight saadaksesi uusimmat korjaukset ja parannukset.';

  @override
  String get gateLater => 'Myöhemmin';

  @override
  String get hapticsNotSaved => 'Haptiikkaa ei voitu tallentaa.';

  @override
  String get hapticsTitle => 'Haptiikka';

  @override
  String get hapticsSubtitle => 'Pieniä napautuksia tärkeinä hetkinä';

  @override
  String healthNotReached(String source) {
    return '$source ei ole tavoitettavissa.';
  }

  @override
  String get healthRowSubtitle => 'Yöt kellostasi';

  @override
  String get healthNotInstalled => 'Ei asennettu';

  @override
  String get healthOff => 'Pois';

  @override
  String get healthNoData => 'Ei vielä tietoja';

  @override
  String get healthReading => 'Luetaan';

  @override
  String get healthOpenHealthApp => 'Avaa Terveys-appi';

  @override
  String get healthOpenHealthConnect => 'Avaa Health Connect';

  @override
  String get healthReadsSleep => 'Uni ja sen vaiheet';

  @override
  String get healthReadsHeart => 'Syke ja HRV';

  @override
  String get healthReadsBreathing => 'Hengitystiheys ja veren happipitoisuus';

  @override
  String get healthReadsTemperature => 'Ranteen lämpötila';

  @override
  String get healthReadsActivity => 'Askeleet ja treenit';

  @override
  String get healthOnlyReadsHealth =>
      'GoodNight vain lukee. Se ei koskaan kirjoita Terveyteen.';

  @override
  String get healthOnlyReadsHealthConnect =>
      'GoodNight vain lukee. Se ei koskaan kirjoita Health Connectiin.';

  @override
  String get healthConnectNotInstalled =>
      'Health Connect ei ole vielä tässä puhelimessa.';

  @override
  String get healthGetHealthConnect => 'Hanki Health Connect';

  @override
  String get healthNothingFromHealth =>
      'Terveydestä ei ole vielä tullut mitään.';

  @override
  String get healthNothingFromHealthConnect =>
      'Health Connectista ei ole vielä tullut mitään.';

  @override
  String get healthNoDataIos =>
      'iOS ei kerro apeille, mitä olet sallinut. Jos sallit unen, kellosi seuraava yö näkyy täällä aamulla. Jos mitään ei tule, laita GoodNight päälle Terveys-apissa.';

  @override
  String get healthNoDataAndroid =>
      'Jos kellosi appi kirjoittaa unen Health Connectiin, sen seuraava yö näkyy täällä aamulla.';

  @override
  String get healthOffMessage =>
      'Yöt kellostasi tulevat joka aamu vaiheineen, ja niiden mukana:';

  @override
  String healthConnect(String source) {
    return 'Yhdistä $source';
  }

  @override
  String get healthIosAsksNext => 'Seuraavaksi iOS kysyy.';

  @override
  String get healthHealthConnectAsksNext => 'Seuraavaksi Health Connect kysyy.';

  @override
  String healthLastNight(String source) {
    return 'Viime yö: $source.';
  }

  @override
  String healthLastNightReadAt(String source, String time) {
    return 'Viime yö: $source, luettu klo $time.';
  }

  @override
  String get insightsTitle => 'Havainnot';

  @override
  String get insightsFailedTitle => 'Öitäsi ei voitu avata';

  @override
  String get insightsFailedMessage => 'Jokin meni vikaan tässä puhelimessa.';

  @override
  String get insightsTryAgain => 'Yritä uudelleen';

  @override
  String get insightsWeek => 'Viikko';

  @override
  String get insightsMonth => 'Kuukausi';

  @override
  String get insightsPreviousWeek => 'Edellinen viikko';

  @override
  String get insightsPreviousMonth => 'Edellinen kuukausi';

  @override
  String get insightsNextWeek => 'Seuraava viikko';

  @override
  String get insightsNextMonth => 'Seuraava kuukausi';

  @override
  String insightsPeriodSameMonth(int firstDay, String last) {
    return '$firstDay.–$last';
  }

  @override
  String insightsPeriod(String first, String last) {
    return '$first–$last';
  }

  @override
  String insightsPeriodAcrossYears(
    String first,
    int firstYear,
    String last,
    int lastYear,
  ) {
    return '$first$firstYear–$last$lastYear';
  }

  @override
  String insightsNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yötä',
      one: '1 yö',
    );
    return '$_temp0';
  }

  @override
  String insightsPeriodNightsAgainst(int count, String period) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yötä',
      one: '1 yö',
    );
    return '$_temp0 · vertailu: $period';
  }

  @override
  String insightsNightsToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vielä kolme yötä',
      two: 'Vielä kaksi yötä',
      one: 'Vielä yksi yö',
    );
    return '$_temp0';
  }

  @override
  String insightsFewNightsWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vain $count yötä tällä viikolla',
      one: 'Vain 1 yö tällä viikolla',
      zero: 'Ei öitä tällä viikolla',
    );
    return '$_temp0';
  }

  @override
  String insightsFewNightsMonth(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vain $count yötä tässä kuussa',
      one: 'Vain 1 yö tässä kuussa',
      zero: 'Ei öitä tässä kuussa',
    );
    return '$_temp0';
  }

  @override
  String get insightsFirstWeekMessage =>
      'Ensimmäinen viikkosi näkyy täällä kolmen yön jälkeen.';

  @override
  String get insightsFirstMonthMessage =>
      'Ensimmäinen kuukautesi näkyy täällä kolmen yön jälkeen.';

  @override
  String get insightsWeekNeedsNights =>
      'Viikko tarvitsee kolme yötä ennen kuin se näkyy.';

  @override
  String get insightsMonthNeedsNights =>
      'Kuukausi tarvitsee kolme yötä ennen kuin se näkyy.';

  @override
  String get insightsScore => 'Pisteet';

  @override
  String get insightsAverage => 'keskiarvo';

  @override
  String get insightsTimeAsleep => 'Uniaika';

  @override
  String get insightsScoreSemantic => 'Pisteet öittäin';

  @override
  String insightsScoreSemanticAverage(int average) {
    return 'Pisteet öittäin, keskiarvo $average';
  }

  @override
  String get insightsTimeAsleepSemantic =>
      'Uniaika öittäin tavoitteeseesi verrattuna';

  @override
  String get insightsScoreSameWeek => 'Sama kuin edellisellä viikolla';

  @override
  String get insightsScoreSameMonth => 'Sama kuin edellisenä kuukautena';

  @override
  String insightsScoreChangeWeek(String change) {
    return '$change edelliseen viikkoon verrattuna';
  }

  @override
  String insightsScoreChangeMonth(String change) {
    return '$change edelliseen kuukauteen verrattuna';
  }

  @override
  String get insightsGoalExact => 'tasan tavoitteesi';

  @override
  String insightsGoalUnder(String distance, String goal) {
    return '$distance alle tavoitteen ($goal)';
  }

  @override
  String insightsGoalOver(String distance, String goal) {
    return '$distance yli tavoitteen ($goal)';
  }

  @override
  String insightsGoalReached(int reached, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yöstä',
      one: '1 yöstä',
    );
    return '$reached/$_temp0 saavutti tavoitteesi.';
  }

  @override
  String get insightsBedAndWake => 'Nukkumaanmeno ja herääminen';

  @override
  String insightsTargets(String bed, String wake) {
    return 'tavoitteet $bed–$wake';
  }

  @override
  String insightsClockRange(String start, String end) {
    return '$start–$end';
  }

  @override
  String get insightsOnAverage => 'keskimäärin';

  @override
  String insightsBedWakeSemantic(String bed, String wake) {
    return 'Nukkumaanmeno- ja heräämisajat öittäin, keskimäärin $bed–$wake';
  }

  @override
  String get insightsSunTitle => 'Uniajat ja aurinko';

  @override
  String insightsDaylightLength(String length) {
    return 'Päivänvaloa $length';
  }

  @override
  String insightsSunSemantic(String sunset, String sunrise) {
    return 'Nukkumaanmeno- ja heräämisajat öittäin päivänvaloon verrattuna, auringonlasku $sunset, auringonnousu $sunrise';
  }

  @override
  String get insightsAsleep => 'Unessa';

  @override
  String get insightsDaylight => 'Päivänvalo';

  @override
  String get insightsWakeAroundSunrise => 'Heräät auringonnousun aikaan.';

  @override
  String insightsWakeBeforeSunrise(String duration) {
    return 'Heräät noin $duration ennen auringonnousua.';
  }

  @override
  String insightsWakeAfterSunrise(String duration) {
    return 'Heräät noin $duration auringonnousun jälkeen.';
  }

  @override
  String insightsDaysAsLong(String day) {
    return 'Päivät ovat yhtä pitkiä kuin $day.';
  }

  @override
  String insightsDaysShorter(String duration, String day) {
    return 'Päivät ovat $duration lyhyempiä kuin $day.';
  }

  @override
  String insightsDaysLonger(String duration, String day) {
    return 'Päivät ovat $duration pidempiä kuin $day.';
  }

  @override
  String insightsDayInYear(String day, int year) {
    return '$day $year';
  }

  @override
  String get insightsRegularity => 'Säännöllisyys';

  @override
  String get insightsBedSpread => 'Nukkumaanmenon vaihtelu';

  @override
  String get insightsWakeSpread => 'Heräämisen vaihtelu';

  @override
  String insightsSpreadValue(String duration) {
    return '± $duration';
  }

  @override
  String get insightsSpreadSame => 'Yhtä tasainen kuin ennen';

  @override
  String insightsSpreadSteadier(String duration) {
    return '$duration tasaisempi';
  }

  @override
  String insightsSpreadLessSteady(String duration) {
    return '$duration epätasaisempi';
  }

  @override
  String get insightsSpreadNote =>
      'Kuinka paljon tavallinen yö poikkeaa keskimääräisestä ajastasi.';

  @override
  String get insightsStages => 'Vaiheet';

  @override
  String insightsStagesNote(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yötä',
      one: '1 yö',
    );
    return '$_temp0 · keskimääräinen yö';
  }

  @override
  String get insightsSleepDebt => 'Univelka';

  @override
  String get insightsDebtLastDays => 'viim. 14 päivää';

  @override
  String get insightsDebtOverLastDays => 'viimeisten 14 päivän aikana';

  @override
  String get insightsDebtOverTheseDays => 'näiden 14 päivän aikana';

  @override
  String insightsDebtSemanticLastDays(String debt) {
    return 'Univelka viimeisten 14 päivän aikana: $debt';
  }

  @override
  String insightsDebtSemanticPeriod(String period, String debt) {
    return 'Univelka ajalla $period: $debt';
  }

  @override
  String insightsDebtNote(String goal) {
    return 'Jokainen alle $goal yö kasvattaa sitä, jokainen sen ylittävä yö lyhentää sitä.';
  }

  @override
  String get insightsFactors => 'Tekijät';

  @override
  String get insightsLast90Days => 'viim. 90 päivää';

  @override
  String get insightsFactorsWaiting =>
      'Tekijä näkyy, kun sillä on 5 yötä sen kanssa ja 5 ilman viimeisten 90 päivän aikana.';

  @override
  String get insightsFactorsIntro =>
      'Yösi kunkin tekijän kanssa verrattuna öihin ilman sitä. Ei syy, vain mitä tapahtui.';

  @override
  String get insightsFactorBarsScore =>
      'Palkit: pisteet niinä öinä verrattuna öihin ilman. Lue napauttamalla.';

  @override
  String get insightsFactorBarsTimeAsleep =>
      'Palkit: uniminuutit niinä öinä verrattuna öihin ilman. Lue napauttamalla.';

  @override
  String get insightsFactorActiveDay => 'Aktiivinen päivä';

  @override
  String get insightsFactorWorkout => 'Treeni';

  @override
  String get insightsFactorLateWorkout => 'Myöhäinen treeni';

  @override
  String get insightsTagCaffeineLate => 'Myöhäinen kofeiini';

  @override
  String get insightsTagAlcohol => 'Alkoholi';

  @override
  String get insightsTagLateMeal => 'Myöhäinen ateria';

  @override
  String get insightsTagExercise => 'Liikunta';

  @override
  String get insightsTagStress => 'Stressi';

  @override
  String get insightsTagScreenInBed => 'Ruutu sängyssä';

  @override
  String get insightsTagNap => 'Päiväunet';

  @override
  String get insightsTagUnwell => 'Huonovointisuus';

  @override
  String get insightsTagInSentenceCaffeineLate => 'myöhäinen kofeiini';

  @override
  String get insightsTagInSentenceAlcohol => 'alkoholi';

  @override
  String get insightsTagInSentenceLateMeal => 'myöhäinen ateria';

  @override
  String get insightsTagInSentenceExercise => 'liikunta';

  @override
  String get insightsTagInSentenceStress => 'stressi';

  @override
  String get insightsTagInSentenceScreenInBed => 'ruutu sängyssä';

  @override
  String get insightsTagInSentenceNap => 'päiväunet';

  @override
  String get insightsTagInSentenceUnwell => 'huonovointisuus';

  @override
  String get insightsNightsWithCaffeineLate => 'jolloin joit kofeiinia myöhään';

  @override
  String get insightsNightsWithAlcohol => 'jolloin joit alkoholia';

  @override
  String get insightsNightsWithLateMeal => 'jolloin söit myöhään';

  @override
  String get insightsNightsWithExercise => 'jolloin liikuit';

  @override
  String get insightsNightsWithStress => 'jolloin olit stressaantunut';

  @override
  String get insightsNightsWithScreenInBed => 'jolloin käytit ruutua sängyssä';

  @override
  String get insightsNightsAfterNap => 'jolloin olit nukkunut päiväunet';

  @override
  String get insightsNightsWhenUnwell => 'jolloin olit huonovointinen';

  @override
  String get insightsNightsAfterActiveDay =>
      'jolloin päiväsi oli ollut aktiivinen';

  @override
  String get insightsNightsAfterWorkout => 'jolloin olit treenannut';

  @override
  String get insightsNightsAfterLateWorkout =>
      'jolloin olit treenannut myöhään';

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
      other: 'Niinä $count yönä',
      one: 'Sinä 1 yönä',
    );
    String _temp1 = intl.Intl.selectLogic(score, {
      'lower': 'pisteesi olivat $points pienemmät',
      'higher': 'pisteesi olivat $points suuremmat',
      'other': 'pisteesi olivat samat',
    });
    String _temp2 = intl.Intl.selectLogic(slept, {
      'less': 'nukuit $duration vähemmän',
      'more': 'nukuit $duration enemmän',
      'other': 'nukuit yhtä kauan',
    });
    return '$_temp0, $nights, $_temp1 ja $_temp2.';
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
      other: 'Niinä $count yönä',
      one: 'Sinä 1 yönä',
    );
    String _temp1 = intl.Intl.selectLogic(score, {
      'lower': 'pisteesi olivat $points pienemmät',
      'higher': 'pisteesi olivat $points suuremmat',
      'other': 'pisteesi olivat samat',
    });
    String _temp2 = intl.Intl.selectLogic(slept, {
      'less': 'nukuit $duration vähemmän',
      'more': 'nukuit $duration enemmän',
      'other': 'nukuit yhtä kauan',
    });
    return 'Lähde: $source. $_temp0, $nights, $_temp1 ja $_temp2.';
  }

  @override
  String insightsFactorProgressWith(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total yötä',
      one: '1 yö',
    );
    return 'Kanssa: $count/$_temp0';
  }

  @override
  String insightsFactorProgressWithout(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total yötä',
      one: '1 yö',
    );
    return 'Ilman: $count/$_temp0';
  }

  @override
  String insightsGatheringOne(String first) {
    return '$first kerää vielä öitä.';
  }

  @override
  String insightsGatheringTwo(String first, String second) {
    return '$first ja $second keräävät vielä öitä.';
  }

  @override
  String insightsGatheringMore(String first, String second, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count muuta tunnistetta',
      one: '1 muu tunniste',
    );
    return '$first, $second ja $_temp0 keräävät vielä öitä.';
  }

  @override
  String get journalTitle => 'Päiväkirja';

  @override
  String get journalAddNight => 'Lisää yö';

  @override
  String get journalDeleteFailed => 'Yötä ei voitu poistaa. Yritä uudelleen.';

  @override
  String get journalLoadFailedTitle => 'Öitäsi ei voitu avata';

  @override
  String get journalLoadFailedMessage => 'Jokin meni vikaan tässä puhelimessa.';

  @override
  String get journalTryAgain => 'Yritä uudelleen';

  @override
  String get journalEmptyTitle => 'Ei vielä öitä';

  @override
  String get journalEmptyMessage => 'Yösi kertyvät tänne, yksi joka aamu.';

  @override
  String journalMonthAverages(int score, String duration) {
    return 'Ka. $score · $duration';
  }

  @override
  String get journalDelete => 'Poista';

  @override
  String get journalManual => 'Käsin';

  @override
  String get journalEditNight => 'Muokkaa yötä';

  @override
  String get journalAddNightMessage =>
      'Nukkumaanmeno- ja heräämisaika antavat osittaiset pisteet.';

  @override
  String get journalEditNightMessage => 'Lisätty käsin · osittaiset pisteet';

  @override
  String get journalSave => 'Tallenna';

  @override
  String get journalDeleteNight => 'Poista yö';

  @override
  String get journalWakeNotAfterBed =>
      'Heräämisajan on oltava nukkumaanmenon jälkeen';

  @override
  String journalTooLong(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Yö voi kestää enintään $hours tuntia',
      one: 'Yö voi kestää enintään 1 tunnin',
    );
    return '$_temp0';
  }

  @override
  String get journalInFuture => 'Tämä yö ei ole vielä päättynyt';

  @override
  String get journalWokeUpOn => 'Heräämispäivä';

  @override
  String journalDayTaken(String day) {
    return 'Sinulla on jo yö päivälle $day';
  }

  @override
  String get journalOpenIt => 'Avaa se';

  @override
  String get journalBedTime => 'Nukkumaanmeno';

  @override
  String get journalWakeTime => 'Heräämisaika';

  @override
  String journalInBed(String duration) {
    return '$duration sängyssä';
  }

  @override
  String get journalSaveFailed => 'Yötä ei voitu tallentaa. Yritä uudelleen.';

  @override
  String get journalWokeUpOnMessage => 'Yö kuuluu päivälle, jona heräsit.';

  @override
  String get journalDone => 'Valmis';

  @override
  String get journalToday => 'Tänään';

  @override
  String get journalYesterday => 'Eilen';

  @override
  String get languageTitle => 'Kieli';

  @override
  String get languagePhone => 'Puhelimen kieli';

  @override
  String languagePhoneNow(String language) {
    return 'Puhelimen kieli ($language)';
  }

  @override
  String get languageSaveFailed => 'Kieltä ei voitu tallentaa.';

  @override
  String get nightTagCaffeineLate => 'Myöhäinen kofeiini';

  @override
  String get nightTagAlcohol => 'Alkoholi';

  @override
  String get nightTagLateMeal => 'Myöhäinen ateria';

  @override
  String get nightTagExercise => 'Liikunta';

  @override
  String get nightTagStress => 'Stressi';

  @override
  String get nightTagScreenInBed => 'Ruutu sängyssä';

  @override
  String get nightTagNap => 'Päiväunet';

  @override
  String get nightTagUnwell => 'Huonovointisuus';

  @override
  String get nightTargetsReadFailed => 'Unitavoitteitasi ei voitu lukea.';

  @override
  String get nightTargetsSaveFailed => 'Unitavoitteitasi ei voitu tallentaa.';

  @override
  String get nightSettingsSection => 'Uni';

  @override
  String get nightSleepGoal => 'Unitavoite';

  @override
  String get nightWakeUpBy => 'Herää viimeistään';

  @override
  String nightWakeOutOfRange(String earliest, String latest) {
    return 'Heräämisajan on oltava klo $earliest–$latest.';
  }

  @override
  String nightGoalTooLong(String longest) {
    return 'Unitavoite voi olla enintään $longest.';
  }

  @override
  String get nightBed => 'Nukkumaan';

  @override
  String get nightBedSubtitle => 'Unitavoitteesi ja älyikkunasi mukaan';

  @override
  String get nightSave => 'Tallenna';

  @override
  String nightActivityWakeUpBy(String time) {
    return 'Herää viimeistään klo $time';
  }

  @override
  String nightActivitySmartFrom(String time) {
    return 'Älykäs klo $time alkaen';
  }

  @override
  String get nightActivitySnoozed => 'Torkulla';

  @override
  String nightActivityRingsAgainAt(String time) {
    return 'Soi uudelleen klo $time';
  }

  @override
  String get nightActivityGoodMorning => 'Hyvää huomenta';

  @override
  String nightActivityWakeUpByRangAt(String wake, String rang) {
    return 'Herää viimeistään $wake · soi $rang';
  }

  @override
  String get nightActivityTapToEnd => 'Lopeta yö napauttamalla';

  @override
  String nightActivitySnooze(String duration) {
    return 'Torkku $duration';
  }

  @override
  String get nightActivityStop => 'Lopeta';

  @override
  String get onboardingContinue => 'Jatka';

  @override
  String get onboardingNotNow => 'Ei nyt';

  @override
  String get onboardingTryAgain => 'Yritä uudelleen';

  @override
  String get onboardingSave => 'Tallenna';

  @override
  String get onboardingBack => 'Takaisin';

  @override
  String get onboardingHaveAccount => 'Minulla on jo tili';

  @override
  String onboardingSystemAsksNext(String system) {
    return 'Seuraavaksi $system kysyy.';
  }

  @override
  String get onboardingStoreAppleHealth => 'Apple Health';

  @override
  String get onboardingStoreHealthApp => 'Terveys';

  @override
  String get onboardingStoreHealthConnect => 'Health Connect';

  @override
  String get onboardingFinishSignInFailed =>
      'Kirjautumista ei voitu viimeistellä.';

  @override
  String get onboardingWelcomeTitle => 'Unta, hellästi mitattuna';

  @override
  String get onboardingWelcomeBody =>
      'Puff oppii tuntemaan yösi kanssasi. Muutama kysymys, ja aloitat jo tänä yönä.';

  @override
  String get onboardingWelcomeStart => 'Aloita';

  @override
  String get onboardingReasonsTitle => 'Mikä tuo sinut tänne?';

  @override
  String get onboardingReasonsSubtitle =>
      'Valitse kaikki sopivat. Suunnitelmasi muotoutuu niiden mukaan.';

  @override
  String get onboardingReasonFallingAsleep => 'Nukahtaminen';

  @override
  String get onboardingReasonSleepingThrough => 'Yön yli nukkuminen';

  @override
  String get onboardingReasonWakingRested => 'Levänneenä herääminen';

  @override
  String get onboardingReasonUnderstandingSleep => 'Uneni ymmärtäminen';

  @override
  String get onboardingReasonSnoring => 'Kuorsaus';

  @override
  String get onboardingFactorsTitle => 'Mikä vaikuttaa uneesi?';

  @override
  String get onboardingFactorsSubtitle =>
      'Valitse sopivat. Vinkkisi ja se, mitä Puff kuuntelee, lähtevät tästä.';

  @override
  String get onboardingFactorStress => 'Stressi';

  @override
  String get onboardingFactorSnoring => 'Kuorsaus';

  @override
  String get onboardingFactorLateScreens => 'Ruudut iltaisin';

  @override
  String get onboardingFactorIrregularSchedule => 'Epäsäännöllinen rytmi';

  @override
  String get onboardingFactorRacingThoughts => 'Pyörivät ajatukset';

  @override
  String get onboardingFactorTemperature => 'Lämpötila';

  @override
  String get onboardingFactorPartner => 'Kumppani';

  @override
  String get onboardingFactorChildren => 'Lapset';

  @override
  String get onboardingFactorPet => 'Lemmikki';

  @override
  String get onboardingFactorNoise => 'Melu';

  @override
  String get onboardingFactorBathroomBreaks => 'Vessakäynnit';

  @override
  String get onboardingFactorCaffeine => 'Kofeiini';

  @override
  String get onboardingFactorAlcohol => 'Alkoholi';

  @override
  String get onboardingSexTitle => 'Mikä on sukupuolesi?';

  @override
  String get onboardingSexSubtitle =>
      'Uni muuttuu elämän aikana eri tavoin. Tämä vain hienosäätää havaintojasi.';

  @override
  String get onboardingSexFemale => 'Nainen';

  @override
  String get onboardingSexMale => 'Mies';

  @override
  String get onboardingSexNotSaid => 'En halua kertoa';

  @override
  String get onboardingAgeTitle => 'Kuinka vanha olet?';

  @override
  String get onboardingAgeSubtitle => 'Unen tarve muuttuu iän myötä.';

  @override
  String onboardingAgeUnit(int age) {
    String _temp0 = intl.Intl.pluralLogic(
      age,
      locale: localeName,
      other: 'vuotta',
      one: 'vuosi',
    );
    return '$_temp0';
  }

  @override
  String get onboardingAgeNotSaid => 'En halua kertoa';

  @override
  String get onboardingConsentTitle => 'Unitietosi';

  @override
  String get onboardingConsentProcessTitle => 'Mitä käsittelemme';

  @override
  String onboardingConsentProcessBody(String store) {
    return 'Miten liikut ja miltä huoneesi kuulostaa yöllä, vastauksesi sekä, jos sallit, $store.';
  }

  @override
  String get onboardingConsentWhereTitle => 'Minne tiedot menevät';

  @override
  String get onboardingConsentWhereBody =>
      'Jokainen yö varmuuskopioidaan tilillesi ja auttaa kouluttamaan GoodNightin unimallia. Koulutukseen menee myös lyhyitä tallenteita yön äänistä, vaikka poistaisit ”Tallenna klipit” -asetuksen käytöstä, sekä teknisiä merkintöjä, kuten milloin sovellus oli auki tai toisti äänen, keskeytykset kuten puhelut ja puhelimesi äänenvoimakkuus.';

  @override
  String get onboardingConsentAnalyticsTitle =>
      'Käyttö- ja kaatumisraportit ovat päällä';

  @override
  String onboardingConsentAnalyticsBody(String store) {
    return 'Liitetty satunnaiseen tunnukseen, ei nimeesi. Hyväksymällä mukaan tulevat myös puhelimesi mittaamien öiden tulokset ja kunkin yön lähde, ei koskaan arvoja lähteestä $store eikä tallenteita. Voit poistaa ne käytöstä Asetuksista.';
  }

  @override
  String get onboardingConsentAgree => 'Hyväksy ja jatka';

  @override
  String get onboardingConsentPolicy => 'Lue tietosuojakäytäntö';

  @override
  String get onboardingConsentReadOn => 'Jatka lukemista';

  @override
  String get onboardingConsentNotReady =>
      'Etkö ole valmis? Vastauksesi pysyvät tässä puhelimessa, kunnes hyväksyt.';

  @override
  String get onboardingConsentFailed =>
      'Suostumustasi ei voitu tallentaa. Yritä uudelleen.';

  @override
  String get onboardingHealthPastTitle => 'Aiemmat yösi';

  @override
  String onboardingHealthPastBody(String store) {
    return 'GoodNight lukee yöt, jotka ovat jo sovelluksessa $store, joten suunnitelmasi pohjautuu niihin.';
  }

  @override
  String get onboardingHealthStagesTitle => 'Vaiheet kellostasi';

  @override
  String get onboardingHealthStagesBodyApple =>
      'Pidä Apple Watchia yöllä, niin sen univaiheet ja syke tulevat mukaan.';

  @override
  String get onboardingHealthStagesBodyAndroid =>
      'Pidä kelloa tai ranneketta yöllä, niin sen univaiheet ja syke tulevat mukaan.';

  @override
  String get onboardingHealthReadOnlyTitle => 'Vain luku';

  @override
  String get onboardingHealthReadOnlyBody =>
      'Eikö ole kelloa? GoodNight toimii ilmankin.';

  @override
  String onboardingHealthAllow(String store) {
    return 'Yhdistä $store';
  }

  @override
  String get onboardingSleepSoFarTitle => 'Unesi tähän asti';

  @override
  String onboardingSleepSoFarSubtitle(String store) {
    return 'Lähde: $store. Muuta aikaa napauttamalla.';
  }

  @override
  String get onboardingSleepSoFarConfirm => 'Näyttää oikealta';

  @override
  String get onboardingUsualSleepTitle => 'Milloin yleensä nukut?';

  @override
  String get onboardingUsualSleepSubtitle =>
      'Voit muuttaa näitä milloin tahansa.';

  @override
  String onboardingNoHistory(String store) {
    return 'Unihistoriaa ei vielä ole ($store), joten aloita tavallisista ajoistasi.';
  }

  @override
  String get onboardingBedTime => 'Nukkumaanmeno';

  @override
  String get onboardingWakeTime => 'Heräämisaika';

  @override
  String onboardingGoalLine(String goal) {
    return '$goal unta · tavoitteesi';
  }

  @override
  String get onboardingGoalNote => 'Voit muuttaa sitä Asetuksissa.';

  @override
  String onboardingHealthNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Viimeiset $count yötäsi',
      one: 'Viime yösi',
    );
    return '$_temp0';
  }

  @override
  String onboardingHealthSource(String store, String source) {
    return '$store · $source';
  }

  @override
  String get onboardingInBedOnAverage => 'sängyssä keskimäärin';

  @override
  String get onboardingUsualBedTime => 'Tavallinen nukkumaanmeno';

  @override
  String get onboardingUsualWakeTime => 'Tavallinen heräämisaika';

  @override
  String onboardingChartNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Viimeiset $count yötä',
      one: 'Viime yö',
    );
    return '$_temp0';
  }

  @override
  String onboardingChartSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Viimeisten $count yön nukkumaanmeno- ja heräämisajat',
      one: 'Viime yön nukkumaanmeno- ja heräämisaika',
    );
    return '$_temp0';
  }

  @override
  String onboardingHealthSays(String time) {
    return 'Terveystietojen mukaan $time. Valitse, mikä tuntuu oikealta.';
  }

  @override
  String onboardingTimeSemantics(String label, String time) {
    return '$label, $time';
  }

  @override
  String get onboardingWatchTitle => 'Pidätkö kelloa yöllä?';

  @override
  String onboardingWatchSubtitle(String store) {
    return 'GoodNight lukee sen lähteestä $store.';
  }

  @override
  String get onboardingWatchPhoneOnly => 'En, vain puhelin';

  @override
  String get onboardingWatchApple => 'Apple Watch';

  @override
  String get onboardingWatchOther => 'Muu kello tai ranneke';

  @override
  String get onboardingWatchAny => 'Kello tai ranneke';

  @override
  String get onboardingWatchNote =>
      'Kellon kanssa vaiheet tulevat siitä ja äänet puhelimesta.';

  @override
  String get onboardingTourMorningTitle => 'Joka aamu nopea kertaus';

  @override
  String get onboardingTourMorningBody =>
      'Yösi toistetaan muutamassa sekunnissa, sitten raportti asettuu.';

  @override
  String get onboardingListeningFailed => 'Huonettasi ei voitu kuunnella.';

  @override
  String get onboardingListeningTitle => 'Kuunnellaan huonettasi';

  @override
  String get onboardingListeningTryIt =>
      'Kokeile nyt: sano jotain tai taputa. Katso, kuinka taso nousee.';

  @override
  String get onboardingListeningAllow => 'Salli mikrofoni';

  @override
  String get onboardingListeningRefusedTitle => 'Puff ei kuule huonettasi';

  @override
  String get onboardingListeningRefusedBody =>
      'Ilman mikrofonia puhelin ei kuule öitäsi. Voit sallia sen myöhemmin Asetuksissa.';

  @override
  String get onboardingListeningPrompt => 'Yski, puhu tai pidä ääntä.';

  @override
  String get onboardingRoomLevelUnknown => 'Huoneen äänitaso tuntematon';

  @override
  String onboardingRoomLevel(int level) {
    String _temp0 = intl.Intl.pluralLogic(
      level,
      locale: localeName,
      other: 'Huoneen äänitaso $level desibeliä',
      one: 'Huoneen äänitaso 1 desibeli',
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
  String get onboardingOpenSettings => 'Avaa Asetukset';

  @override
  String onboardingRoomRests(int level) {
    return 'Huoneesi perustaso on $level dB';
  }

  @override
  String get onboardingRoomRestsNote =>
      'Yöllä Puff kirjaa sen, mikä nousee sen yli.';

  @override
  String get onboardingAlarmSaveFailed => 'Herätystäsi ei voitu tallentaa.';

  @override
  String get onboardingWakeUpBy => 'Herää viimeistään';

  @override
  String onboardingWakeUpBySemantics(String time) {
    return 'Herää viimeistään klo $time';
  }

  @override
  String get onboardingWindowOff => 'Pois';

  @override
  String onboardingAlarmAtWake(String wake) {
    return 'Klo $wake, myös syvässä unessa.';
  }

  @override
  String onboardingAlarmBetween(String from, String wake) {
    return 'Klo $from–$wake, kevyimpänä hetkenäsi.';
  }

  @override
  String onboardingBedStays(String bed, String goal) {
    return 'Nukkumaanmeno pysyy klo $bed, jotta saat $goal.';
  }

  @override
  String onboardingBedMoves(String bed, String goal) {
    return 'Nukkumaanmeno on nyt klo $bed, jotta saat silti $goal.';
  }

  @override
  String onboardingNeverAfter(String wake) {
    return 'Ei koskaan klo $wake jälkeen.';
  }

  @override
  String get onboardingSetAlarm => 'Aseta herätys';

  @override
  String get onboardingWakeSheetMessage =>
      'Älykäs herätys voi soida aiemmin, ei koskaan myöhemmin.';

  @override
  String onboardingWakeOutOfRange(String earliest, String latest) {
    return 'Heräämisajan on oltava klo $earliest–$latest.';
  }

  @override
  String onboardingBedOutOfRange(String earliest, String latest) {
    return 'Nukkumaanmenon on oltava klo $earliest–$latest.';
  }

  @override
  String get onboardingFirstMixTitle => 'Tätä on soitettu.';

  @override
  String get onboardingFirstMixBody =>
      'Tee siitä omasi: vedä ääni sisään tai ulos, napauta sitä säätääksesi voimakkuutta. Kuulet sen heti, ja se tallentuu ensimmäiseksi miksaukseksesi.';

  @override
  String get onboardingNudgeOff => 'Iltamuistutus pois';

  @override
  String get onboardingNudgeTitle => 'Muistutus ennen nukkumaanmenoa';

  @override
  String onboardingNudgeNoteTitle(String time) {
    return 'Hiljainen muistutus klo $time';
  }

  @override
  String onboardingNudgeLeadHalfHour(String bed) {
    return 'Puoli tuntia ennen nukkumaanmenoaikaasi $bed.';
  }

  @override
  String onboardingNudgeLeadHour(String bed) {
    return 'Tuntia ennen nukkumaanmenoaikaasi $bed.';
  }

  @override
  String onboardingNudgeLeadMinutes(int minutes, String bed) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minuuttia ennen nukkumaanmenoaikaasi $bed.',
      one: '1 minuutti ennen nukkumaanmenoaikaasi $bed.',
    );
    return '$_temp0';
  }

  @override
  String get onboardingNudgeOnlyTitle => 'Vain tämä yksi';

  @override
  String get onboardingNudgeOnlyBody =>
      'Ei uutisia eikä tarjouksia. Vain asettamasi muistutus.';

  @override
  String get onboardingNudgeChangeTitle => 'Sinä päätät';

  @override
  String get onboardingNudgeChangeBody =>
      'Siirrä se tai laita pois päältä milloin tahansa Asetuksissa.';

  @override
  String get onboardingNudgeAllow => 'Salli ilmoitukset';

  @override
  String get onboardingNudgeDeclined =>
      'Ei muistutusta toistaiseksi. Ota se käyttöön milloin tahansa: Asetukset › Ilmoitukset.';

  @override
  String get onboardingNudgeOffTitle => 'Ilmoitukset ovat pois päältä';

  @override
  String onboardingNudgeOffBody(String system, String time) {
    return 'Laitoit ne pois herätyksen kohdalla. Ota ne käyttöön $system-asetuksissa, niin muistutus tulee klo $time.';
  }

  @override
  String get onboardingNudgeTurnOn => 'Ota käyttöön';

  @override
  String get onboardingLocationRealTitle => 'Oikea taivas';

  @override
  String get onboardingLocationRealBody =>
      'Tänä yönä -näkymä laskee auringonlaskusi mukaan ja herää auringonnoususi mukaan.';

  @override
  String get onboardingLocationMorningTitle => 'Aamun valo';

  @override
  String get onboardingLocationMorningBody =>
      'Joka aamu näet, milloin aurinko on noussut, jotta ehdit päivänvaloon ajoissa.';

  @override
  String get onboardingLocationSeasonsTitle => 'Sinun vuodenaikasi';

  @override
  String get onboardingLocationSeasonsBody =>
      'Havainnot näyttää päiviesi pituuden unesi rinnalla.';

  @override
  String get onboardingLocationFromZone => 'Aikavyöhykkeesi mukaan';

  @override
  String get onboardingLocationTitle => 'Oma taivaasi';

  @override
  String get onboardingLocationAllow => 'Salli sijainti';

  @override
  String onboardingLocationPrivacy(String system) {
    return 'Vain likimääräinen sijaintisi, ja se pysyy tässä puhelimessa. Seuraavaksi $system kysyy.';
  }

  @override
  String get onboardingLocationRefused =>
      'Sekin käy. Asetukset › Auringon ajat voi käyttää sijaintiasi myöhemmin.';

  @override
  String onboardingLocationRefusedCity(String city) {
    return 'Sekin käy. Auringonnousu ja -lasku tulevat aikavyöhykkeesi mukaan ($city). Asetukset › Auringon ajat voi käyttää sijaintiasi myöhemmin.';
  }

  @override
  String onboardingLocationSkyLabel(String month, String dayLength) {
    return '$month · $dayLength';
  }

  @override
  String get onboardingBuildingTitle => 'Suunnitelmaasi rakennetaan';

  @override
  String get onboardingBuildingBody =>
      'Vastaustesi pohjalta, askel kerrallaan.';

  @override
  String get onboardingSeeMyPlan => 'Katso suunnitelmani';

  @override
  String onboardingPlanTargets(String wake, String goal) {
    return 'Herätys $wake, $goal unta';
  }

  @override
  String onboardingPlanTargetsResult(String bed, String lightsOut) {
    return 'nukkumaan $bed, valot pois viimeistään $lightsOut';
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
      other: '$count muuta',
      one: '1 muu',
    );
    return '$first, $second, $third ja $_temp0';
  }

  @override
  String onboardingPlanConcernsResult(int count, String countWord) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'raporttisi seuraa kaikkia $countWord',
      two: 'raporttisi seuraa molempia',
      one: 'raporttisi seuraa sitä',
    );
    return '$_temp0';
  }

  @override
  String onboardingPlanCountWord(String count) {
    String _temp0 = intl.Intl.selectLogic(count, {
      '3': 'kolmea',
      '4': 'neljää',
      '5': 'viittä',
      '6': 'kuutta',
      '7': 'seitsemää',
      '8': 'kahdeksaa',
      '9': 'yhdeksää',
      '10': 'kymmentä',
      'other': '$count',
    });
    return '$_temp0';
  }

  @override
  String onboardingPlanRoomResult(int level) {
    return 'Puff kirjaa yli $level dB:n äänet';
  }

  @override
  String onboardingPlanWatch(int count, String source) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$source, viimeiset $count yötä',
      one: '$source, viime yö',
    );
    return '$_temp0';
  }

  @override
  String onboardingPlanWatchAverage(String asleep) {
    return 'keskimäärin $asleep';
  }

  @override
  String onboardingPlanWatchAverageGain(String asleep, String gain) {
    return 'keskimäärin $asleep · $gain tavoitteeseen';
  }

  @override
  String onboardingPlanSunrise(String time) {
    return 'Auringonnousu klo $time sijainnissasi';
  }

  @override
  String onboardingPlanSmartWindow(String from, String wake) {
    return 'älyikkuna $from–$wake';
  }

  @override
  String onboardingPlanWakeAt(String wake) {
    return 'herätys $wake';
  }

  @override
  String get onboardingConcernFallingAsleep => 'nukahtaminen';

  @override
  String get onboardingConcernWakingAtNight => 'heräily öisin';

  @override
  String get onboardingConcernWakingTired => 'väsyneenä herääminen';

  @override
  String get onboardingConcernSnoring => 'kuorsaus';

  @override
  String get onboardingConcernUnderstandingSleep => 'unesi ymmärtäminen';

  @override
  String get onboardingConcernStress => 'stressi';

  @override
  String get onboardingConcernLateScreens => 'ruudut iltaisin';

  @override
  String get onboardingConcernIrregularSchedule => 'epäsäännöllinen rytmi';

  @override
  String get onboardingConcernRacingThoughts => 'pyörivät ajatukset';

  @override
  String get onboardingConcernTemperature => 'huoneesi lämpötila';

  @override
  String get onboardingConcernPartner => 'kumppani';

  @override
  String get onboardingConcernChildren => 'lapset';

  @override
  String get onboardingConcernPet => 'lemmikki';

  @override
  String get onboardingConcernNoise => 'melu';

  @override
  String get onboardingConcernBathroomBreaks => 'vessakäynnit';

  @override
  String get onboardingConcernCaffeine => 'myöhäinen kofeiini';

  @override
  String get onboardingConcernAlcohol => 'alkoholi';

  @override
  String get onboardingSummaryChapter => 'LUKU 3 · SUUNNITELMASI';

  @override
  String get onboardingSummaryTitle => 'Suunnitelmasi';

  @override
  String onboardingSummaryReminder(String time) {
    return 'Nukkumaanmenomuistutus klo $time';
  }

  @override
  String get onboardingStagesApple => 'Vaiheet Apple Watchistasi';

  @override
  String get onboardingStagesWatch => 'Vaiheet kellostasi';

  @override
  String get onboardingSoundsPhone => 'Äänet puhelimesta';

  @override
  String get onboardingMovementPhone => 'Liike patjalla olevasta puhelimesta';

  @override
  String get onboardingJournalNights => 'Päiväkirjaan lisäämäsi yöt';

  @override
  String get onboardingJournalMicOff =>
      'Mikrofoni on pois päältä, joten puhelin ei mittaa';

  @override
  String get onboardingEveryNight => 'Joka yö';

  @override
  String onboardingGoalPerNight(String goal) {
    return '$goal yössä';
  }

  @override
  String onboardingSmartFrom(String time) {
    return 'Älykäs klo $time alkaen';
  }

  @override
  String get onboardingSignInFailed => 'Kirjautuminen epäonnistui.';

  @override
  String get onboardingSignInTitle => 'Säilytä yösi';

  @override
  String get onboardingSignInBody =>
      'Yösi ja tilauksesi pysyvät tililläsi, tässä puhelimessa ja seuraavassa.';

  @override
  String get onboardingSignInApple => 'Kirjaudu Applella';

  @override
  String get onboardingSignInGoogle => 'Jatka Googlella';

  @override
  String get onboardingSignInEmail => 'Jatka sähköpostilla';

  @override
  String get onboardingSoundsGathering => 'Kerätään yön ääniä';

  @override
  String get onboardingSoundsOfflineTitle => 'Äänet tarvitsevat yhteyden';

  @override
  String get onboardingSoundsFailedTitle => 'Ääniä ei voitu ladata';

  @override
  String get onboardingSoundsOfflineBody =>
      'GoodNight hakee yön äänensä kerran. Sen jälkeen ne soivat ilman yhteyttä.';

  @override
  String get onboardingSoundsFailedBody =>
      'GoodNight yrittää hetken kuluttua itse uudelleen.';

  @override
  String onboardingTrialTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ensimmäiset $count yötäsi ovat ilmaisia',
      one: 'Ensimmäinen yösi on ilmainen',
    );
    return '$_temp0';
  }

  @override
  String get onboardingTrialTonight => 'Tänä yönä';

  @override
  String onboardingTrialNight(int night) {
    return 'Yö $night';
  }

  @override
  String get onboardingTrialOpensTitle => 'Tänä yönä: kaikki aukeaa';

  @override
  String get onboardingTrialOpensLine => 'Et maksa tänään mitään.';

  @override
  String onboardingTrialReminderTitle(int night) {
    return 'Yö $night: muistutamme sinua';
  }

  @override
  String get onboardingTrialReminderLine =>
      'Viesti kaksi päivää ennen kuin se päättyy.';

  @override
  String get onboardingTrialCheckDate => 'Tarkista päivämäärä Asetuksista.';

  @override
  String onboardingTrialPlanTitle(int night) {
    return 'Yön $night jälkeen: tilauksesi alkaa';
  }

  @override
  String get onboardingTrialPlanLine =>
      'Peru milloin vain ennen sitä, niin mitään ei veloiteta.';

  @override
  String onboardingTrialTryFor(String price) {
    return 'Kokeile hintaan $price';
  }

  @override
  String onboardingTrialNightsLabel(int count, int reminder) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count ilmaista yötä tästä yöstä alkaen, muistutus yönä $reminder.',
      one: '1 ilmainen yö tästä yöstä alkaen, muistutus yönä $reminder.',
    );
    return '$_temp0';
  }

  @override
  String onboardingTrialNightsLabelNoReminder(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ilmaista yötä tästä yöstä alkaen.',
      one: '1 ilmainen yö tästä yöstä alkaen.',
    );
    return '$_temp0';
  }

  @override
  String get reminderChannelName => 'Nukkumaanmenomuistutus';

  @override
  String get reminderChannelDescription =>
      'Muistutus ennen tavoiteltua nukkumaanmenoaikaa.';

  @override
  String get reminderNotificationTitle => 'Aika rauhoittua';

  @override
  String reminderNotificationBody(String time, String goal) {
    return 'Nukkumaan klo $time, niin unitavoitteesi $goal täyttyy.';
  }

  @override
  String get reminderUnreadable =>
      'Nukkumaanmenomuistutusta ei voitu lukea. Näytetään oletus.';

  @override
  String get reminderNotSaved => 'Nukkumaanmenomuistutusta ei voitu tallentaa.';

  @override
  String get reminderSection => 'Ilmoitukset';

  @override
  String get reminderTitle => 'Nukkumaanmenomuistutus';

  @override
  String get reminderOff => 'Pois';

  @override
  String get reminderNotificationsOff =>
      'Ilmoitukset ovat pois päältä: muistutus ei voi näkyä.';

  @override
  String reminderSheetMessage(String time) {
    return 'Ennen nukkumaanmenoa klo $time, heräämisaikasi ja unitavoitteesi mukaan.';
  }

  @override
  String reminderAt(String time) {
    return 'Klo $time';
  }

  @override
  String get reminderRemindMe => 'Muistuta';

  @override
  String reminderLeadBefore(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min ennen',
      one: '1 min ennen',
    );
    return '$_temp0';
  }

  @override
  String get reminderRefusedTitle => 'Ilmoitukset ovat pois päältä';

  @override
  String reminderRefusedMessage(String system) {
    return 'Muistutuksesi on päällä, mutta $system ei näytä sitä ennen kuin ilmoitukset sallitaan.';
  }

  @override
  String get reminderTurnOn => 'Ota käyttöön';

  @override
  String get reminderNotNow => 'Ei nyt';

  @override
  String get reviewTitle => 'Pidätkö GoodNightista?';

  @override
  String get reviewMessage => 'Vastauksesi auttaa meitä kehittymään.';

  @override
  String get reviewYes => 'Kyllä!';

  @override
  String get reviewNo => 'En oikeastaan';

  @override
  String get reviewClose => 'Sulje';

  @override
  String get reviewThanksTitle => 'Kiitos, että kerroit';

  @override
  String get reviewThanksMessage =>
      'Kerro, mitä parantaisimme, niin katsomme asiaa.';

  @override
  String get reviewWriteToUs => 'Kirjoita meille';

  @override
  String get soundsSettingsUnreadable =>
      'Tallenna klipit -asetusta ei voitu lukea. Näytetään oletus.';

  @override
  String get soundsSettingsNotSaved =>
      'Tallenna klipit -asetusta ei voitu tallentaa.';

  @override
  String get soundsSettingsSection => 'Yön äänet';

  @override
  String get soundsSaveClips => 'Tallenna klipit';

  @override
  String get soundsSaveClipsSubtitle =>
      'Äänet kirjataan ja tallenteet lähetetään GoodNightin kouluttamiseen joka tapauksessa';

  @override
  String get soundsQuestionsTitle => 'Auta Puffia oppimaan';

  @override
  String soundsQuestionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kolme ääntä, joista emme olleet varmoja.',
      two: 'Kaksi ääntä, joista emme olleet varmoja.',
      one: 'Yksi ääni, josta emme olleet varmoja.',
    );
    return '$_temp0';
  }

  @override
  String get soundsStopClip => 'Pysäytä klippi';

  @override
  String get soundsPlayClip => 'Toista klippi';

  @override
  String get soundsQuestionsThanks => 'Kiitos! Se auttaa Puffia oppimaan.';

  @override
  String get soundsYes => 'Kyllä';

  @override
  String get soundsNo => 'Ei';

  @override
  String get soundsWhatWasIt => 'Mikä se oli?';

  @override
  String get soundsSomethingElse => 'Jokin muu';

  @override
  String get soundsAskSnoring => 'Oliko tämä kuorsausta?';

  @override
  String get soundsAskCough => 'Oliko tämä yskä?';

  @override
  String get soundsAskSpeech => 'Oliko tämä puhetta?';

  @override
  String get soundsAskNoise => 'Oliko tämä kova ääni?';

  @override
  String get soundsKindSnoring => 'Kuorsaus';

  @override
  String get soundsKindCough => 'Yskä';

  @override
  String get soundsKindSpeech => 'Puhe';

  @override
  String get soundsKindNoise => 'Kova ääni';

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
    return '$kind · $amount · laji tuntematon';
  }

  @override
  String get soundsChipAll => 'Kaikki';

  @override
  String get soundsChipNoise => 'Melu';

  @override
  String get soundsNoClipsSnoring => 'Kuorsausklippejä ei ole jäljellä.';

  @override
  String get soundsNoClipsCough => 'Yskäklippejä ei ole jäljellä.';

  @override
  String get soundsNoClipsSpeech => 'Puheklippejä ei ole jäljellä.';

  @override
  String get soundsNoClipsNoise => 'Kovien äänten klippejä ei ole jäljellä.';

  @override
  String get soundsNoneSnoring => 'Kuorsausta ei kuulunut.';

  @override
  String get soundsNoneCough => 'Yskimistä ei kuulunut.';

  @override
  String get soundsNoneSpeech => 'Puhetta ei kuulunut.';

  @override
  String get soundsNoneNoise => 'Kovia ääniä ei kuulunut.';

  @override
  String soundsSpan(String from, String to) {
    return '$from–$to';
  }

  @override
  String get soundsPageTitle => 'Yön äänet';

  @override
  String get soundsDeleteFailed => 'Klippiä ei voitu poistaa. Yritä uudelleen.';

  @override
  String get soundsNightGoneTitle => 'Tätä yötä ei enää ole';

  @override
  String get soundsNightGoneMessage => 'Se on ehkä poistettu.';

  @override
  String get soundsBack => 'Takaisin';

  @override
  String get soundsNightFailedTitle => 'Yötä ei voitu avata';

  @override
  String get soundsNightFailedMessage => 'Palaa takaisin ja yritä uudelleen.';

  @override
  String soundsHeaderClips(String night, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$night · $count klippiä',
      one: '$night · 1 klippi',
    );
    return '$_temp0';
  }

  @override
  String soundsHeaderSounds(String night, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$night · $count ääntä',
      one: '$night · 1 ääni',
    );
    return '$_temp0';
  }

  @override
  String get soundsClipsOff =>
      'Klipit ovat pois päältä, joten näitä ääniä ei voi toistaa.';

  @override
  String get soundsSettingsLink => 'Asetukset';

  @override
  String soundsMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ääntä lisää.',
      one: '1 ääni lisää.',
    );
    return '$_temp0';
  }

  @override
  String get soundsPlay => 'Toista';

  @override
  String get soundsDelete => 'Poista';

  @override
  String soundsDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ääntä poistettu',
      one: 'Klippi poistettu',
    );
    return '$_temp0';
  }

  @override
  String get soundsUndo => 'Kumoa';

  @override
  String soundsClipPlace(String time, int index, int total) {
    return '$time · $index/$total';
  }

  @override
  String get soundsClipNotPlayed => 'Tätä klippiä ei voitu toistaa.';

  @override
  String soundsDeleteSounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Poista $count ääntä',
      one: 'Poista',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardTitle => 'Äänet';

  @override
  String soundsCardShaded(String spans) {
    return 'Varjostettu: äänesi soivat, $spans.';
  }

  @override
  String soundsCardPlayedSpan(String from, String to) {
    return '$from–$to';
  }

  @override
  String get soundsCardAllNight =>
      'Äänesi soivat koko yön, joten yön ääniä ei kuunneltu.';

  @override
  String get soundsCardListen => 'Kuuntele yötä';

  @override
  String get soundsCardSee => 'Katso yön äänet';

  @override
  String soundsCardClips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count klippiä',
      one: '1 klippi',
    );
    return '$_temp0';
  }

  @override
  String soundsCardSounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ääntä',
      one: '1 ääni',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardNone => 'Ei yhtään';

  @override
  String get soundsCardWearable =>
      'Jos haluat kuulla kuorsauksen ja puheen, aloita yö Tänä yönä -välilehdellä puhelin sängyssä.';

  @override
  String get soundsCardQuiet =>
      'Hiljainen yö. Kuorsausta, yskimistä tai puhetta ei kuulunut.';

  @override
  String get soundsCardSnoring => 'Kuorsaus';

  @override
  String soundsCardCoughs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Yskäisyä',
      one: 'Yskäisy',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardTalking => 'Puhe';

  @override
  String soundsCardNoises(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kovaa ääntä',
      one: 'Kova ääni',
    );
    return '$_temp0';
  }

  @override
  String soundsCardCount(String value, String label) {
    return '$value $label';
  }

  @override
  String get soundsActivityPause => 'Tauko';

  @override
  String get soundsActivityPlay => 'Toista';

  @override
  String get soundsActivityStop => 'Lopeta';

  @override
  String get soundscapeMixSaved => 'Miksaus tallennettu.';

  @override
  String get soundscapeMixNotSaved => 'Miksausta ei voitu tallentaa.';

  @override
  String get soundscapeTryAgain => 'Yritä uudelleen';

  @override
  String get soundscapeNotPlayed => 'Ääniä ei voitu toistaa.';

  @override
  String soundscapeNotDownloadedNamed(String name) {
    return 'Lataus epäonnistui: $name.';
  }

  @override
  String get soundscapeNotDownloaded => 'Ääniä ei voitu ladata.';

  @override
  String get soundscapeGettingSounds => 'Haetaan ääniä';

  @override
  String get soundscapeStopSounds => 'Pysäytä äänet';

  @override
  String get soundscapePlaySounds => 'Toista äänet';

  @override
  String get soundscapeSaveMix => 'Tallenna miksaus';

  @override
  String get soundscapeAllNight => 'Koko yön';

  @override
  String get soundscapeTimerTitle => 'Pysäytä äänet';

  @override
  String get soundscapeAllSoundsTitle => 'Kaikki äänet';

  @override
  String get soundscapeAllSoundsMessage =>
      'Lisää ääni miksaukseesi napauttamalla sitä.';

  @override
  String get soundscapeMixFullLead => 'Miksauksesi on täynnä.';

  @override
  String soundscapeMixFullMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Siihen mahtuu $count ääntä: poista yksi kehältä lisätäksesi toisen.',
      one: 'Siihen mahtuu $count ääni: poista yksi kehältä lisätäksesi toisen.',
    );
    return '$_temp0';
  }

  @override
  String soundscapeMinutesLeft(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min jäljellä',
      one: '1 min jäljellä',
    );
    return '$_temp0';
  }

  @override
  String soundscapeControlLine(String title, String left) {
    return '$title · $left';
  }

  @override
  String soundscapeGetting(String title) {
    return 'Haetaan: $title';
  }

  @override
  String soundscapePause(String title) {
    return 'Tauko: $title';
  }

  @override
  String soundscapePlay(String title) {
    return 'Toista: $title';
  }

  @override
  String get soundscapeCardTitle => 'Äänet';

  @override
  String soundscapeCardOn(String title, String timer) {
    return 'Äänet: $title, $timer';
  }

  @override
  String soundscapeCardOffLabel(String title) {
    return 'Äänet: $title, pois';
  }

  @override
  String get soundscapeCardOff => 'Pois';

  @override
  String get soundscapeCardAllNight =>
      'Äänesi soivat koko yön, joten tämän yön ääniä ei kuunnella.';

  @override
  String get soundscapePageFailedTitle => 'Ääniä ei voitu avata';

  @override
  String get soundscapePageFailedMessage =>
      'Sulje sovellus ja avaa se uudelleen.';

  @override
  String get soundscapePageLabel => 'ÄÄNET';

  @override
  String get soundscapePlaybackChannel => 'Äänet';

  @override
  String get soundscapePlaybackTitle => 'Äänesi soivat';

  @override
  String get soundscapeSaveMixTitle => 'Tallenna miksaus';

  @override
  String get soundscapeSaveMixMessage => 'Anna miksauksellesi nimi.';

  @override
  String get soundscapeRenameMixTitle => 'Nimeä miksaus uudelleen';

  @override
  String get soundscapeRenameMixMessage => 'Anna tälle miksaukselle uusi nimi.';

  @override
  String get soundscapeMixNameLabel => 'Nimi';

  @override
  String get soundscapeMixNameSave => 'Tallenna';

  @override
  String get soundscapeMixRename => 'Nimeä uudelleen';

  @override
  String get soundscapeMixDelete => 'Poista';

  @override
  String get soundscapeMixDeleted => 'Miksaus poistettu.';

  @override
  String get soundscapeUndo => 'Kumoa';

  @override
  String get soundscapeMixNotDeleted => 'Miksausta ei voitu poistaa.';

  @override
  String soundscapeMixesFull(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Sinulla on $count tallennettua miksausta. Poista yksi tallentaaksesi uuden.',
      one:
          'Sinulla on $count tallennettu miksaus. Poista se tallentaaksesi uuden.',
    );
    return '$_temp0';
  }

  @override
  String get soundscapeMixOptionsHint => 'Nimeä uudelleen tai poista';

  @override
  String get subscriptionPlanMonthly => 'Kuukausi';

  @override
  String get subscriptionPlanYearly => 'Vuosi';

  @override
  String get subscriptionPlanLifetime => 'Elinikäinen';

  @override
  String subscriptionPerMonth(String price) {
    return '$price/kk';
  }

  @override
  String subscriptionPerYear(String price) {
    return '$price/v';
  }

  @override
  String get subscriptionTitle => 'Hanki GoodNight';

  @override
  String get subscriptionTitleTrial => 'Kokeile GoodNightia ilmaiseksi';

  @override
  String get subscriptionSubscribe => 'Tilaa';

  @override
  String subscriptionTryFor(String price) {
    return 'Kokeile hintaan $price';
  }

  @override
  String subscriptionTermsMonthly(String price) {
    return '$price. Uusiutuu kuukausittain, kunnes perut.';
  }

  @override
  String subscriptionTermsYearly(String price) {
    return '$price. Uusiutuu vuosittain, kunnes perut.';
  }

  @override
  String subscriptionTermsTrialMonthly(String trial, String price) {
    return '$trial ilmaiseksi, sitten $price. Uusiutuu kuukausittain, kunnes perut.';
  }

  @override
  String subscriptionTermsTrialYearly(String trial, String price) {
    return '$trial ilmaiseksi, sitten $price. Uusiutuu vuosittain, kunnes perut.';
  }

  @override
  String subscriptionDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count päivää',
      one: '1 päivä',
    );
    return '$_temp0';
  }

  @override
  String subscriptionWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count viikkoa',
      one: '1 viikko',
    );
    return '$_temp0';
  }

  @override
  String subscriptionMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kuukautta',
      one: '1 kuukausi',
    );
    return '$_temp0';
  }

  @override
  String subscriptionYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vuotta',
      one: '1 vuosi',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTrialChip(String trial) {
    return '$trial ilmaiseksi';
  }

  @override
  String get subscriptionNoTrial => 'ei kokeilua';

  @override
  String get subscriptionToday => 'Tänään';

  @override
  String get subscriptionTodayFree => 'Täysi käyttö, ilmaiseksi';

  @override
  String subscriptionDay(int day) {
    return 'Päivä $day';
  }

  @override
  String get subscriptionReminderLine =>
      'Muistutamme kaksi päivää ennen kuin se päättyy';

  @override
  String get subscriptionCheckDate => 'Tarkista päivämäärä Asetuksista';

  @override
  String subscriptionChargeLine(String price) {
    return 'Veloitus $price alkaa, ellet peru';
  }

  @override
  String subscriptionTodayPaid(String price) {
    return '$price, täysi käyttö';
  }

  @override
  String get subscriptionEveryMonth => 'Joka kuukausi';

  @override
  String get subscriptionEveryYear => 'Joka vuosi';

  @override
  String subscriptionRenewsLine(String price) {
    return '$price uusiutuu, kunnes perut';
  }

  @override
  String subscriptionNothingBefore(int day) {
    return 'Peru milloin tahansa. Mitään ei veloiteta ennen päivää $day.';
  }

  @override
  String get subscriptionCancelInSettings =>
      'Peru milloin tahansa Asetuksissa.';

  @override
  String subscriptionFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count päivän ilmainen kokeilu',
      one: 'ilmainen päivä',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count viikon ilmainen kokeilu',
      one: 'ilmainen viikko',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kuukauden ilmainen kokeilu',
      one: 'ilmainen kuukausi',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vuoden ilmainen kokeilu',
      one: 'ilmainen vuosi',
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
    return 'Tilaukseen $trialPlan kuuluu $trial. $plan alkaa tänään hintaan $price.';
  }

  @override
  String subscriptionWinBackElsewhere(
    String trialPlan,
    String length,
    String plan,
    String price,
  ) {
    return 'Tilaukseen $trialPlan kuuluu $length ilmaiseksi. $plan alkaa tänään hintaan $price.';
  }

  @override
  String get subscriptionShieldTitle => 'Ei veloitusta';

  @override
  String subscriptionShieldLine(int day) {
    return 'ennen päivää $day';
  }

  @override
  String get subscriptionShieldCancelTitle => 'Peru';

  @override
  String get subscriptionShieldCancelLine => 'milloin tahansa';

  @override
  String subscriptionShieldRemind(int day, String price, int reminder) {
    return 'Ilmainen päivään $day asti, sitten $price, ellet peru. Muistutamme päivänä $reminder.';
  }

  @override
  String subscriptionShieldCheckDate(int day, String price) {
    return 'Ilmainen päivään $day asti, sitten $price, ellet peru. Tarkista päivämäärä Asetuksista.';
  }

  @override
  String subscriptionShieldFree(int day, String price) {
    return 'Ilmainen päivään $day asti, sitten $price, ellet peru.';
  }

  @override
  String subscriptionShieldMonthly(String price) {
    return '$price tänään, sitten joka kuukausi, kunnes perut.';
  }

  @override
  String subscriptionShieldYearly(String price) {
    return '$price tänään, sitten joka vuosi, kunnes perut.';
  }

  @override
  String get subscriptionNothingToRestore =>
      'Palautettavaa tilausta ei löytynyt.';

  @override
  String get subscriptionNotEntitled =>
      'Ostoksesi onnistui, mutta se ei ole vielä aktiivinen. Kokeile Palauta-toimintoa.';

  @override
  String get subscriptionPending =>
      'Odotetaan hyväksyntää. GoodNight avautuu, kun se on hyväksytty.';

  @override
  String get subscriptionOffline =>
      'Olet offline-tilassa. Yhdistä ja yritä uudelleen.';

  @override
  String get subscriptionStoreUnavailable =>
      'Ostot eivät ole käytettävissä tällä laitteella.';

  @override
  String get subscriptionPlanUnavailable =>
      'Tämä tilaus ei ole juuri nyt saatavilla.';

  @override
  String get subscriptionAlreadyOwned =>
      'Sinulla on jo tämä tilaus. Kokeile Palauta-toimintoa.';

  @override
  String get subscriptionFailed => 'Jokin meni vikaan. Yritä uudelleen.';

  @override
  String get subscriptionFinishFailed =>
      'Viimeistely epäonnistui. Yritä uudelleen.';

  @override
  String get subscriptionTryAgain => 'Yritä uudelleen';

  @override
  String get subscriptionLastStep => 'Viimeinen vaihe';

  @override
  String get subscriptionLoadFailedTitle => 'Tilauksia ei voitu ladata';

  @override
  String get subscriptionLoadFailedMessage =>
      'Tarkista yhteytesi ja yritä uudelleen.';

  @override
  String get subscriptionRestore => 'Palauta';

  @override
  String get subscriptionRestoring => 'Palautetaan…';

  @override
  String get subscriptionTerms => 'Ehdot';

  @override
  String get subscriptionPrivacy => 'Tietosuoja';

  @override
  String get subscriptionReminderChannel => 'Ilmaisjakson muistutus';

  @override
  String get subscriptionReminderChannelInfo =>
      'Muistutus kaksi päivää ennen ilmaisjaksosi päättymistä.';

  @override
  String get subscriptionReminderTitle =>
      'Ilmaisjaksosi päättyy kahden päivän päästä';

  @override
  String get subscriptionReminderBody =>
      'Mitään ei veloiteta, jos perut tänään.';

  @override
  String subscriptionRowTitle(String plan) {
    return 'GoodNight $plan';
  }

  @override
  String subscriptionEnds(String date) {
    return 'Päättyy $date';
  }

  @override
  String subscriptionFreeUntil(String date) {
    return 'Ilmainen $date asti';
  }

  @override
  String subscriptionFreeUntilThen(String date, String price) {
    return 'Ilmainen $date asti, sitten $price';
  }

  @override
  String subscriptionRenews(String date) {
    return 'Uusiutuu $date';
  }

  @override
  String subscriptionRenewsAt(String date, String price) {
    return 'Uusiutuu $date hintaan $price';
  }

  @override
  String get subscriptionBillingIssue =>
      'Kauppasi ei voinut veloittaa viimeisintä maksua. Päivitä se kohdassa Hallitse tilausta.';

  @override
  String get subscriptionManageFailed => 'Kauppasi tilauksia ei voitu avata.';

  @override
  String get subscriptionSection => 'Tilaus';

  @override
  String get subscriptionManage => 'Hallitse tilausta';

  @override
  String get subscriptionDeleteTitle => 'Sinulla on aktiivinen tilaus';

  @override
  String get subscriptionDeleteMessage =>
      'Tilisi poistaminen ei peru sitä. Kauppasi jatkaa laskutusta, kunnes perut sen siellä.';

  @override
  String get subscriptionDeleteContinue => 'Jatka poistoon';

  @override
  String subscriptionStartFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Aloita $count ilmaista päivää',
      one: 'Aloita ilmainen päivä',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Aloita $count ilmaista viikkoa',
      one: 'Aloita ilmainen viikko',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Aloita $count ilmaista kuukautta',
      one: 'Aloita ilmainen kuukausi',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Aloita $count ilmaista vuotta',
      one: 'Aloita ilmainen vuosi',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Täysi käyttö, $count päivää ilmaiseksi',
      one: 'Täysi käyttö, päivän ilmaiseksi',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Täysi käyttö, $count viikkoa ilmaiseksi',
      one: 'Täysi käyttö, viikon ilmaiseksi',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Täysi käyttö, $count kuukautta ilmaiseksi',
      one: 'Täysi käyttö, kuukauden ilmaiseksi',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Täysi käyttö, $count vuotta ilmaiseksi',
      one: 'Täysi käyttö, vuoden ilmaiseksi',
    );
    return '$_temp0';
  }

  @override
  String subscriptionWinBackChip(String length) {
    return 'Tervetuloa takaisin · $length ilmaiseksi';
  }

  @override
  String subscriptionNothingBeforeDate(String date) {
    return 'Peru milloin tahansa. Ennen $date ei veloiteta mitään.';
  }

  @override
  String subscriptionShieldLineDate(String date) {
    return 'ennen $date';
  }

  @override
  String subscriptionShieldRemindDate(
    String date,
    String price,
    String reminder,
  ) {
    return 'Ilmainen $date asti, sitten $price, ellet peru. Muistutamme sinua $reminder ennen veloitusta.';
  }

  @override
  String subscriptionShieldCheckSettingsDate(String date, String price) {
    return 'Ilmainen $date asti, sitten $price, ellet peru. Tarkista päivämäärä Asetuksista.';
  }

  @override
  String subscriptionShieldFreeDate(String date, String price) {
    return 'Ilmainen $date asti, sitten $price, ellet peru.';
  }

  @override
  String sunUpSince(String time) {
    return 'Aurinko on ollut ylhäällä klo $time lähtien.';
  }

  @override
  String sunUpSinceAbout(String time) {
    return 'Aurinko on ollut ylhäällä noin klo $time lähtien.';
  }

  @override
  String sunSunriseAt(String time) {
    return 'Auringonnousu klo $time.';
  }

  @override
  String sunSunriseAtAbout(String time) {
    return 'Auringonnousu noin klo $time.';
  }

  @override
  String get sunDaylightNow =>
      'Kymmenen minuuttia päivänvaloa nyt auttaa sinua nukkumaan tänä yönä.';

  @override
  String get sunDaylightSoon =>
      'Kymmenen minuuttia päivänvaloa pian sen jälkeen auttaa sinua nukkumaan tänä yönä.';

  @override
  String get sunSection => 'Aurinko ja taivas';

  @override
  String get sunEstimated => 'Auringon ajat ovat arvioita.';

  @override
  String get sunAllowLocationMessage =>
      'Salli sijainti, niin saat oman auringonnousu- ja -laskuaikasi.';

  @override
  String get sunAllowLocation => 'Salli sijainti';

  @override
  String get sunTimes => 'Auringon ajat';

  @override
  String get sunNotKnownYet => 'Ei vielä tiedossa';

  @override
  String get sunUpAllDay => 'Aurinko ylhäällä koko päivän';

  @override
  String get sunDownAllDay => 'Aurinko laskeneena koko päivän';

  @override
  String sunAllDayFromTimeZone(String times) {
    return '$times, aikavyöhykkeesi mukaan';
  }

  @override
  String sunTimesFromTimeZone(String sunrise, String sunset) {
    return 'Noin $sunrise ja $sunset, aikavyöhykkeesi mukaan';
  }

  @override
  String get sunFromLocation => 'Sijaintisi mukaan';

  @override
  String sunTimesValue(String sunrise, String sunset) {
    return '$sunrise · $sunset';
  }

  @override
  String get tonightGoodMorning => 'Hyvää huomenta';

  @override
  String get tonightGoodAfternoon => 'Hyvää päivää';

  @override
  String get tonightGoodEvening => 'Hyvää iltaa';

  @override
  String get tonightCheckIn => 'Kirjaa olo';

  @override
  String get tonightSeeNight => 'Katso yöni';

  @override
  String get tonightStartSleep => 'Aloita uni';

  @override
  String tonightSourceAppleWatch(String source) {
    return 'Apple Watch · lähde: $source';
  }

  @override
  String tonightSourceWatch(String source) {
    return 'Kellosi · lähde: $source';
  }

  @override
  String get tonightTitle => 'Tänä yönä';

  @override
  String tonightLastNightScore(int score) {
    return 'Viime yö $score';
  }

  @override
  String get tonightAllowMicrophone => 'Salli mikrofoni';

  @override
  String tonightNoPhoneWatch(String link) {
    return 'Yösi tulevat kellostasi. $link, niin voit mitata myös puhelimella.';
  }

  @override
  String tonightNoPhoneJournal(String link) {
    return 'Yösi tulevat Päiväkirjasta. $link, niin voit mitata puhelimella.';
  }

  @override
  String get tonightLastNight => 'Viime yö';

  @override
  String tonightTimeRange(String start, String end) {
    return '$start–$end';
  }

  @override
  String get tonightAsleep => 'unta';

  @override
  String get tonightInBed => 'sängyssä';

  @override
  String get tonightToFallAsleep => 'nukahtamiseen';

  @override
  String get tonightEstimated => 'Arvioitu puhelimella';

  @override
  String get tonightTargetsSaveFailed => 'Unitavoitteitasi ei voitu tallentaa.';

  @override
  String get tonightBedSheetTitle => 'Nukkumaanmeno';

  @override
  String tonightBedOutOfRange(String earliest, String latest) {
    return 'Nukkumaanmenon on oltava klo $earliest–$latest.';
  }

  @override
  String get tonightSave => 'Tallenna';

  @override
  String get trackedNightWakeUpBy => 'Herää viimeistään';

  @override
  String trackedNightWakeUpByTime(String time) {
    return 'Herää viimeistään klo $time';
  }

  @override
  String get trackedNightAlarmOff => 'Pois';

  @override
  String get trackedNightAlarmTonight => 'Herätys tänä yönä';

  @override
  String get trackedNightWindowOff => 'Pois';

  @override
  String trackedNightAlarmTooLate(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Voi soida enintään $hours tuntia aloituksesta.',
      one: 'Voi soida enintään 1 tunti aloituksesta.',
    );
    return '$_temp0';
  }

  @override
  String trackedNightSmartWindow(String from, String wake) {
    return 'Klo $from–$wake, kevyimpänä hetkenäsi.';
  }

  @override
  String get trackedNightAlarmNotificationsOff =>
      'Ilmoitukset ovat pois päältä: Torkku ja Lopeta vain sovelluksessa.';

  @override
  String get trackedNightNoAlarmTonight =>
      'Ei herätystä tänä yönä. Lopeta yö itse aamulla.';

  @override
  String get trackedNightWakeSheetMessage =>
      'Älykäs herätys voi soida aiemmin, ei koskaan myöhemmin.';

  @override
  String trackedNightWakeTooLate(int hours, String latest) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other:
          'Voi soida enintään $hours tuntia aloituksesta. Nyt viimeistään klo $latest.',
      one:
          'Voi soida enintään 1 tunti aloituksesta. Nyt viimeistään klo $latest.',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightSave => 'Tallenna';

  @override
  String get trackedNightCheckInOpenFailedTitle => 'Yötä ei voitu avata';

  @override
  String get trackedNightCheckInOpenFailedMessage =>
      'Palaa takaisin ja yritä uudelleen.';

  @override
  String get trackedNightBack => 'Takaisin';

  @override
  String get trackedNightFinishFailed =>
      'Yötä ei voitu päättää. Yritä uudelleen.';

  @override
  String get trackedNightFinishFailedLater =>
      'Yötä ei voitu päättää. Yritä uudelleen tai palaa takaisin: se päätetään, kun GoodNight avataan seuraavan kerran.';

  @override
  String get trackedNightBackToTonight => 'Takaisin Tänä yönä -välilehdelle';

  @override
  String get trackedNightGoodMorning => 'Hyvää huomenta';

  @override
  String get trackedNightHowDoYouFeel => 'Miltä sinusta tuntuu?';

  @override
  String trackedNightCheckInNight(String night, String start, String end) {
    return '$night · $start–$end';
  }

  @override
  String get trackedNightNoteLabel => 'Muistiinpano';

  @override
  String get trackedNightNoteHint => 'Jotain yöstä? (valinnainen)';

  @override
  String get trackedNightSeeMyNight => 'Katso yöni';

  @override
  String get trackedNightTagsTonight => 'Tänä yönä';

  @override
  String trackedNightTagsHealthSource(String store) {
    return 'Treenit ja askeleet tulevat lähteestä $store.';
  }

  @override
  String get trackedNightTagsTitle => 'Tunnisteet';

  @override
  String get trackedNightTagsEdit => 'Muokkaa';

  @override
  String get trackedNightTagsNone => 'Tällä yöllä ei ole tunnisteita.';

  @override
  String trackedNightWorkoutAt(String time) {
    return 'Treeni klo $time';
  }

  @override
  String trackedNightWorkoutFrom(String time, String store) {
    return 'Treeni klo $time tuli lähteestä $store.';
  }

  @override
  String get trackedNightDone => 'Valmis';

  @override
  String get trackedNightDeleteFailed =>
      'Yötä ei voitu poistaa. Yritä uudelleen.';

  @override
  String get trackedNightAnswerSaveFailed =>
      'Vastaustasi ei voitu tallentaa. Yritä uudelleen.';

  @override
  String get trackedNightTagsSaveFailed =>
      'Tunnisteita ei voitu tallentaa. Yritä uudelleen.';

  @override
  String get trackedNightGoneTitle => 'Tätä yötä ei enää ole';

  @override
  String get trackedNightGoneMessage => 'Se on ehkä poistettu.';

  @override
  String trackedNightStoppedPartial(String time) {
    return 'Pysähtyi klo $time · osittainen yö';
  }

  @override
  String get trackedNightWhy => 'Miksi';

  @override
  String get trackedNightSources => 'Lähteet';

  @override
  String get trackedNightHowWeMeasure => 'Näin mittaamme';

  @override
  String trackedNightInterruptedBanner(String time) {
    return 'GoodNight pysähtyi klo $time, joten loppuyötä ei mitattu. Tämän se ehti tallentaa.';
  }

  @override
  String get trackedNightNoMovementTitle => 'Liikettä ei tuntunut';

  @override
  String get trackedNightNoMovementMessage =>
      'Laita puhelin tänä yönä patjalle tyynysi viereen näyttö alaspäin.';

  @override
  String get trackedNightStages => 'Vaiheet';

  @override
  String trackedNightMeasuredSpan(String start, String end) {
    return '$start–$end mitattu';
  }

  @override
  String trackedNightInBed(String duration) {
    return '$duration sängyssä';
  }

  @override
  String get trackedNightFeltAwful => 'Olosi oli kamala';

  @override
  String get trackedNightFeltPoor => 'Olosi oli huono';

  @override
  String get trackedNightFeltOkay => 'Olosi oli ok';

  @override
  String get trackedNightFeltGood => 'Olosi oli hyvä';

  @override
  String get trackedNightFeltGreat => 'Olosi oli mahtava';

  @override
  String get trackedNightDeleteNight => 'Poista yö';

  @override
  String trackedNightAsleepUntil(String time) {
    return 'Unessa klo $time asti';
  }

  @override
  String get trackedNightTimeAsleep => 'Uniaika';

  @override
  String get trackedNightFellAsleepIn => 'Nukahtamisaika';

  @override
  String get trackedNightNotRecorded => 'Ei tallennettu';

  @override
  String get trackedNightNeverSettled => 'Ei nukahtanut';

  @override
  String get trackedNightEfficiency => 'Tehokkuus';

  @override
  String trackedNightEfficiencyValue(int percent) {
    return '$percent %';
  }

  @override
  String get trackedNightWokeUp => 'Heräsit';

  @override
  String trackedNightAwakenings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kertaa',
      one: '1 kerran',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightLowestHeartRate => 'Alin syke';

  @override
  String trackedNightHeartRateValue(int rate) {
    return '$rate lyöntiä/min';
  }

  @override
  String get trackedNightHeartRateVariability => 'Sykevälivaihtelu';

  @override
  String trackedNightHrvValue(int milliseconds) {
    return '$milliseconds ms';
  }

  @override
  String get trackedNightHowWeMeasureMessage =>
      'Puhelimen univaiheet ovat arvioita.';

  @override
  String get trackedNightGotIt => 'Selvä';

  @override
  String get trackedNightMovementTitle => 'Liike';

  @override
  String get trackedNightMovementBody =>
      'Patjalla puhelin tuntee, kun käännyt. Pitkät liikkumattomat jaksot lasketaan kevyeksi tai syväksi uneksi.';

  @override
  String get trackedNightSoundTitle => 'Ääni';

  @override
  String get trackedNightSoundBody =>
      'Mikrofoni kuulee, kuinka äänekäs huone on.';

  @override
  String get trackedNightEstimateTitle => 'Arvio, ei diagnoosi';

  @override
  String get trackedNightEstimateBody =>
      'Puhelin ei näe REM-unta. Kello, jossa on sykeanturi, mittaa tarkemmin.';

  @override
  String trackedNightSourcesMessage(String watch, String store) {
    return '$watch mittasi tämän yön. GoodNight luki sen lähteestä $store.';
  }

  @override
  String trackedNightSourcesStages(String watch) {
    return 'Laitteesta $watch, joka mittaa sykkeesi avulla.';
  }

  @override
  String trackedNightSourcesTimesOnly(String watch) {
    return '$watch antoi unesi ajat, ei vaiheita.';
  }

  @override
  String get trackedNightSourcesHeartRateTitle => 'Syke';

  @override
  String trackedNightSourcesHeartRate(String watch, String store) {
    return 'Laitteesta $watch, luettu lähteestä $store.';
  }

  @override
  String get trackedNightSourcesSoundsTitle => 'Äänet';

  @override
  String get trackedNightSourcesSoundsPhone =>
      'Sängylläsi olevasta puhelimesta.';

  @override
  String get trackedNightSourcesSoundsNone =>
      'Jos haluat kuulla kuorsauksen ja puheen, aloita yö Tänä yönä -välilehdellä puhelin sängyssä.';

  @override
  String get trackedNightSourcePhoneLowSignal =>
      'Puhelin · vain ajat, ei vaiheita';

  @override
  String get trackedNightSourcePhoneTimes => 'Puhelin · vain ajat';

  @override
  String get trackedNightSourcePhoneStages => 'Puhelin · vaiheet arvioitu';

  @override
  String get trackedNightSourceManual => 'Käsin · vain ajat';

  @override
  String trackedNightSourceHealthTimes(String store) {
    return '$store · vain ajat';
  }

  @override
  String trackedNightSourceWatch(String watch, String store) {
    return '$watch · lähde: $store';
  }

  @override
  String trackedNightSourceWatchTimes(String watch, String store) {
    return '$watch · lähde: $store · vain ajat';
  }

  @override
  String trackedNightTitle(String weekday) {
    return '${weekday}yö';
  }

  @override
  String trackedNightOlderTitle(String weekday, String date) {
    return '$weekday $date';
  }

  @override
  String get trackedNightScorePartial => 'Osittainen';

  @override
  String get trackedNightScorePoor => 'Heikko';

  @override
  String get trackedNightScoreFair => 'Kohtalainen';

  @override
  String get trackedNightScoreGood => 'Hyvä';

  @override
  String get trackedNightScoreGreat => 'Erinomainen';

  @override
  String get trackedNightScoreTooShort => 'Liian lyhyt';

  @override
  String get trackedNightMicrophoneDenied =>
      'Ota mikrofoni käyttöön Asetuksissa, jotta yö voidaan mitata.';

  @override
  String get trackedNightAlarmUnsupported =>
      'Tämä puhelin ei voi asettaa herätystä. Laita se pois päältä tänä yönä.';

  @override
  String get trackedNightStartFailed =>
      'Yötä ei voitu aloittaa. Yritä uudelleen.';

  @override
  String get trackedNightNotificationsOffTitle =>
      'Ilmoitukset ovat pois päältä';

  @override
  String get trackedNightNotificationsOffMessage =>
      'Herätys soi silti, mutta lukitussa puhelimessa ei näy Torkku- tai Lopeta-painiketta. Ota ilmoitukset käyttöön, niin voit lopettaa herätyksen lukitusnäytöltä.';

  @override
  String get trackedNightTurnOn => 'Ota käyttöön';

  @override
  String get trackedNightStartAnyway => 'Aloita silti';

  @override
  String get trackedNightSetupTitle => 'Ennen kuin nukut';

  @override
  String get trackedNightPlacementTitle => 'Puhelin patjalle';

  @override
  String get trackedNightPlacementMessage =>
      'Tyynysi viereen, näyttö alaspäin. Se tuntee liikkeesi ja kuulee huoneen.';

  @override
  String get trackedNightCharging => 'Latautuu. Olet valmis yöhön.';

  @override
  String get trackedNightPlugInTitle => 'Kytke laturi';

  @override
  String get trackedNightPlugInMessage =>
      'Koko yön mittaus kuluttaa paljon akkua.';

  @override
  String get trackedNightStart => 'Aloita';

  @override
  String get trackedNightShortTitle => 'Lyhyt yö';

  @override
  String trackedNightShortMessage(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other:
          '$minutes minuuttia on liian lyhyt aika yön mittaamiseen. Hylätäänkö se?',
      one: '1 minuutti on liian lyhyt aika yön mittaamiseen. Hylätäänkö se?',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightDiscard => 'Hylkää';

  @override
  String get trackedNightKeepIt => 'Säilytä';

  @override
  String get trackedNightDiscardFailed => 'Yötä ei voitu hylätä.';

  @override
  String trackedNightNotKept(String day) {
    return 'Ei säilytetty: sinulla on jo yö päivälle $day';
  }

  @override
  String get trackedNightNoAlarm => 'Ei herätystä';

  @override
  String trackedNightSmartFrom(String time) {
    return 'Älykäs klo $time alkaen';
  }

  @override
  String trackedNightRingsAgainAt(String time) {
    return 'Soi uudelleen klo $time';
  }

  @override
  String trackedNightWakeUpByRangAt(String wake, String rang) {
    return 'Herää viimeistään $wake · soi $rang';
  }

  @override
  String trackedNightRangAt(String time) {
    return 'soi klo $time';
  }

  @override
  String get trackedNightSnoozed => 'Torkulla';

  @override
  String trackedNightSnooze(String duration) {
    return 'Torkku $duration';
  }

  @override
  String get trackedNightNoSnoozesLeft => 'Torkkuja ei ole jäljellä';

  @override
  String get trackedNightHoldToStop => 'Lopeta pitämällä';
}
