// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hungarian (`hu`).
class AppLocalizationsHu extends AppLocalizations {
  AppLocalizationsHu([String locale = 'hu']) : super(locale);

  @override
  String get accountDeleteRemovesData => 'Az adataid az appban';

  @override
  String accountDeleteRemovesSignIn(String email) {
    return 'A bejelentkezésed ($email)';
  }

  @override
  String get accountDeleteSubscriptionNote =>
      'Ez nem mondja le az előfizetésedet: a számlázás az alkalmazásboltodon keresztül folytatódik, amíg ott le nem mondod.';

  @override
  String get accountDeleteTitle => 'Fiók törlése';

  @override
  String get accountDeleteGuestTitle => 'Adataim törlése';

  @override
  String get accountDeleteIntro =>
      'Ez azonnal és véglegesen törli a szervereinkről:';

  @override
  String get accountDeleteAfter => 'Kijelentkeztetünk. Ez nem vonható vissza.';

  @override
  String get accountDeleteAlmostDone =>
      'Majdnem kész: az adataid törölve, de a bejelentkezésed még nem. Próbáld újra a befejezéshez.';

  @override
  String get accountDeleteFinish => 'Újra';

  @override
  String get accountDeleteConfirmTitle => 'Mindent törölsz?';

  @override
  String get accountDeleteConfirmBody => 'Az adataid végleg eltűnnek.';

  @override
  String get accountDeleteConfirmAppleBody =>
      'Az adataid végleg eltűnnek. A megerősítéshez jelentkezz be Apple-lel.';

  @override
  String get accountDeleteConfirm => 'Törlés';

  @override
  String get accountDeleteSignInTitle => 'Erősítsd meg, hogy te vagy';

  @override
  String get accountDeletePasswordBody =>
      'A fiók törléséhez add meg a jelszavad.';

  @override
  String get accountDeleteSignInBody => 'A fiók törléséhez jelentkezz be újra.';

  @override
  String get accountDeleteSignInGoogleBody =>
      'A fiók törléséhez jelentkezz be újra Google-lel.';

  @override
  String get accountDeleteSignInAppleBody =>
      'A fiók törléséhez jelentkezz be újra Apple-lel.';

  @override
  String get accountDeleteSignInOr => 'vagy';

  @override
  String get accountDeleteUnavailable =>
      'A fióktörlés még nem érhető el, így semmi sem törlődött.';

  @override
  String get accountDeleteOffline =>
      'Nincs internet, így semmi sem törlődött. Csatlakozz, és próbáld újra.';

  @override
  String get accountDeletePasswordWrong => 'Hibás jelszó';

  @override
  String get accountDeleteOtherAccount =>
      'Ez egy másik fiók. Azzal jelentkezz be, amelyiket itt használod.';

  @override
  String get accountDeleteTooManyRequests =>
      'Túl sok próbálkozás. Próbáld később';

  @override
  String get accountDeleteFailed =>
      'Nem sikerült törölni az adataidat. Próbáld újra';

  @override
  String get accountPrivacyTitle => 'Adatvédelem';

  @override
  String get accountPrivacyShareUsage => 'Használati adatok megosztása';

  @override
  String get accountPrivacyShareUsageInfo =>
      'Használat, hibajelentések és az éjszakák eredményei';

  @override
  String get accountPrivacyPolicy => 'Adatvédelmi irányelvek';

  @override
  String get accountPrivacySaveFailed => 'Nem sikerült menteni. Próbáld újra';

  @override
  String get accountDeleteAlmostDoneTitle => 'Majdnem kész';

  @override
  String get accountDeleteAlmostDoneBody =>
      'az adataid törölve, de a bejelentkezésed még nem. Próbáld újra a befejezéshez.';

  @override
  String get accountKeepNightsTitle => 'Őrizd meg az éjszakáidat';

  @override
  String get accountKeepNightsMessage =>
      'Egy fiókkal megmaradnak az éjszakáid, ha telefont váltasz.';

  @override
  String get accountDeletedTitle => 'Fiók törölve';

  @override
  String get accountDeletedMessage =>
      'Az éjszakáid eltűntek erről a telefonról és a szerverünkről.';

  @override
  String get accountDeletedStartAgain => 'Újrakezdés';

  @override
  String get accountSettingsTitle => 'Beállítások';

  @override
  String get accountSettingsAccount => 'Fiók';

  @override
  String get accountSettingsHelp => 'Súgó';

  @override
  String get accountSettingsHelpFeedback => 'Súgó és visszajelzés';

  @override
  String get accountSettingsDataPrivacy => 'Adatok és adatvédelem';

  @override
  String get accountCreate => 'Fiók létrehozása';

  @override
  String get accountCreateInfo =>
      'Megmaradnak az éjszakáid, ha telefont váltasz';

  @override
  String get accountSignIn => 'Bejelentkezés';

  @override
  String get accountSignedIn => 'Bejelentkezve';

  @override
  String get accountSignOut => 'Kijelentkezés';

  @override
  String get accountMethodEmail => 'E-mail';

  @override
  String get accountShareAnalytics => 'Használati elemzések megosztása';

  @override
  String get accountShareAnalyticsInfoAppleHealth =>
      'Apple Health-értékek vagy felvétel soha';

  @override
  String get accountShareAnalyticsInfoHealthConnect =>
      'Health Connect-értékek vagy felvétel soha';

  @override
  String get alarmNotificationTitle => 'Jó reggelt';

  @override
  String get alarmNotificationSnooze => 'Szundi';

  @override
  String get alarmNotificationStop => 'Leállítás';

  @override
  String get alarmChannel => 'Ébresztő';

  @override
  String get alarmSettingsUnreadable =>
      'Nem sikerült beolvasni az ébresztő beállításait. Az alapértékek látszanak.';

  @override
  String get alarmSettingsNotSaved =>
      'Nem sikerült menteni az ébresztő beállításait.';

  @override
  String get alarmSection => 'Ébresztő';

  @override
  String get alarmNotificationsOffLead => 'Az értesítések ki vannak kapcsolva:';

  @override
  String get alarmNotificationsOffMessage =>
      'Szundi és Leállítás csak az appban.';

  @override
  String get alarmTurnOn => 'Bekapcsolás';

  @override
  String get alarmSmartWindow => 'Okos időablak';

  @override
  String get alarmSmartWindowOff => 'Az ébredési időben szól';

  @override
  String get alarmSmartWindowOn => 'Itt kezdődik az Esti beállítás';

  @override
  String get alarmSmartWindowMessage =>
      'Az Esti beállítás minden éjjel itt kezdődik.';

  @override
  String get alarmSnooze => 'Szundi';

  @override
  String get alarmSnoozeMessage => 'Mennyi idő múlva szól újra.';

  @override
  String get alarmSnoozeLimit => 'Szundikorlát';

  @override
  String get alarmSnoozeLimitMessage =>
      'Az utolsó szundi után az ébresztő csak Leállítást kínál.';

  @override
  String get alarmOff => 'Ki';

  @override
  String get alarmNoLimit => 'Nincs korlát';

  @override
  String alarmSnoozes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count szundi',
      one: '$count szundi',
    );
    return '$_temp0';
  }

  @override
  String get announcementsChannelName => 'Hírek a GoodNighttól';

  @override
  String get announcementsChannelDescription =>
      'Új hangok, funkciók és tippek.';

  @override
  String get appTitle => 'GoodNight';

  @override
  String get appStartFailedTitle => 'Nem sikerült elindulni';

  @override
  String get appStartFailedMessage =>
      'Ellenőrizd a kapcsolatot, és próbáld újra.';

  @override
  String get appTryAgain => 'Újra';

  @override
  String get authSignIn => 'Bejelentkezés';

  @override
  String get authSignUp => 'Fiók létrehozása';

  @override
  String get authSignInWithEmail => 'Belépés e-maillel';

  @override
  String get authEmail => 'E-mail';

  @override
  String get authPassword => 'Jelszó';

  @override
  String get authForgotPassword => 'Elfelejtett jelszó?';

  @override
  String get authSwitchToSignUp => 'Nincs fiókod? Hozz létre egyet';

  @override
  String get authSwitchToSignIn => 'Van már fiókod? Jelentkezz be';

  @override
  String get authContinueWithGoogle => 'Folytatás Google-lel';

  @override
  String get authContinueWithApple => 'Folytatás Apple-lel';

  @override
  String get authUseEmail => 'Inkább e-maillel';

  @override
  String get authOtherOptions => 'Más lehetőségek';

  @override
  String get authContinueAsGuest => 'Folytatás vendégként';

  @override
  String get authSigningIn => 'Bejelentkezés…';

  @override
  String authTerms(String terms, String privacy) {
    return 'A folytatással elfogadod ezeket: $terms és $privacy.';
  }

  @override
  String get authTermsLink => 'Feltételek';

  @override
  String get authPrivacyLink => 'Adatvédelmi irányelvek';

  @override
  String get authInvalidEmail => 'Adj meg egy érvényes e-mailt';

  @override
  String get authShortPassword => 'Legalább 6 karakter kell';

  @override
  String get authResetSent => 'Jelszó-visszaállító e-mail elküldve';

  @override
  String get authSignInFailed =>
      'A bejelentkezés nem fejeződött be. Próbáld újra.';

  @override
  String get authLinkFailed => 'Nem sikerült bejelentkezni. Próbáld újra.';

  @override
  String get authNotNow => 'Most nem';

  @override
  String get authReplaceGuestTitle => 'A meglévő fiókodat használod?';

  @override
  String get authReplaceGuestBody =>
      'Az éjszakáid ezen a telefonon megmaradnak. Mostantól a fiók saját beállításai érvényesek.';

  @override
  String get authReplaceGuestConfirm => 'Meglévő fiók használata';

  @override
  String get authVerifyEmailTitle => 'Nézd meg az e-mailjeidet';

  @override
  String get authVerifyEmailBody =>
      'Koppints az elküldött linkre a fiók létrehozásához. Amint megerősíted, folytatjuk.';

  @override
  String get authSentTo => 'Címzett';

  @override
  String get authWaitingForVerification => 'Várakozás a megerősítésre…';

  @override
  String get authResendEmail => 'Újraküldés';

  @override
  String authResendIn(String seconds) {
    return 'Újraküldés $seconds mp múlva';
  }

  @override
  String get authEmailSent => 'E-mail elküldve';

  @override
  String get authUseAnotherAccount => 'Másik e-mail';

  @override
  String get authChangeEmailTitle => 'E-mail módosítása';

  @override
  String get authChangeEmailBody =>
      'Új linket küldünk. Az adataid ennél a fióknál maradnak.';

  @override
  String get authNewEmail => 'Új e-mail';

  @override
  String get authSendLink => 'Link küldése';

  @override
  String get authSignOutInstead => 'Inkább kijelentkezem';

  @override
  String get authVerificationFailed => 'Valami hiba történt. Próbáld újra.';

  @override
  String get authTooManyEmails =>
      'Várj egy percet, mielőtt újabb e-mailt küldesz.';

  @override
  String get authErrorWrongCredentials => 'Hibás e-mail vagy jelszó';

  @override
  String get authErrorEmailInUse => 'Ez az e-mail már regisztrálva van';

  @override
  String get authErrorWeakPassword => 'Túl gyenge jelszó';

  @override
  String get authErrorInvalidEmail => 'Érvénytelen e-mail-cím';

  @override
  String get authErrorRecentLogin => 'A folytatáshoz jelentkezz be újra';

  @override
  String get authErrorSignIn => 'Nem sikerült bejelentkezni. Próbáld újra';

  @override
  String get authErrorGeneric => 'Valami hiba történt. Próbáld újra';

  @override
  String get authSignInWithApple => 'Belépés Apple-lel';

  @override
  String get authEmailHint => 'te@pelda.hu';

  @override
  String get authPasswordHint => 'Legalább 6 karakter';

  @override
  String get authOrWithEmail => 'vagy e-maillel';

  @override
  String get backupNotYet => 'Még nincs mentve';

  @override
  String get backupJustNow => 'Mentve · épp most';

  @override
  String backupMinutesAgo(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Mentve · $minutes perce',
      one: 'Mentve · $minutes perce',
    );
    return '$_temp0';
  }

  @override
  String backupHoursAgo(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Mentve · $hours órája',
      one: 'Mentve · $hours órája',
    );
    return '$_temp0';
  }

  @override
  String get backupYesterday => 'Mentve · tegnap';

  @override
  String backupDaysAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Mentve · $days napja',
      one: 'Mentve · $days napja',
    );
    return '$_temp0';
  }

  @override
  String get backupExport => 'Éjszakáim exportálása';

  @override
  String get backupExportInfo =>
      'Minden éjszaka összegzése CSV-ben és JSON-ban';

  @override
  String get backupDeleteAll => 'Minden éjszaka törlése';

  @override
  String get backupDeleteAllTitle => 'Törlöd az összes éjszakát?';

  @override
  String get backupDeleteAllMessage =>
      'Minden éjszaka, felvétel és napló törlődik ezen a telefonon és a szerverünkön. A fiókod és a beállításaid megmaradnak.';

  @override
  String get backupDeleteAllFailed =>
      'Nem sikerült törölni az éjszakákat. Próbáld újra.';

  @override
  String get backupExportFailed =>
      'Nem sikerült exportálni az éjszakáidat. Próbáld újra.';

  @override
  String get backupDeletedAll => 'Minden éjszaka törölve';

  @override
  String get captureNotificationChannel => 'Éjszaka';

  @override
  String get captureNotificationTitle => 'Az éjszakád rögzítése';

  @override
  String get captureMicrophoneOff => 'A mikrofon ki van kapcsolva.';

  @override
  String get captureMicrophoneOffMessage => 'Nélküle az éjszaka nem mérhető.';

  @override
  String get captureAllowMicrophone => 'Mikrofon engedélyezése';

  @override
  String get commonCancel => 'Mégse';

  @override
  String get commonRetry => 'Újra';

  @override
  String get coreStageAwake => 'Ébren';

  @override
  String get coreStageRem => 'REM';

  @override
  String get coreStageLight => 'Könnyű';

  @override
  String get coreStageDeep => 'Mély';

  @override
  String coreStageDuration(String stage, String duration) {
    return '$stage $duration';
  }

  @override
  String coreStagesLabel(String summary) {
    return 'Alvásfázisok: $summary';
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
  String get coreSoundSnoring => 'Horkolás';

  @override
  String get coreSoundCough => 'Köhögés';

  @override
  String get coreSoundTalking => 'Beszéd';

  @override
  String get coreSoundNoise => 'Zaj';

  @override
  String coreSoundHeard(String sound) {
    return '$sound, hallható volt';
  }

  @override
  String get coreBed => 'Lefekvés';

  @override
  String get coreWake => 'Ébredés';

  @override
  String coreNightTime(String name, String time) {
    return '$name $time';
  }

  @override
  String coreNightTimeNote(String name, String time, String note) {
    return '$name $time, $note';
  }

  @override
  String get coreHoldLabel => 'Tartsd lenyomva az éjszaka befejezéséhez';

  @override
  String get coreHoldHint => 'Tartsd a befejezéshez';

  @override
  String get coreHoldDone => 'Jó reggelt';

  @override
  String get coreHoldKeep => 'Tartsd még…';

  @override
  String get coreClipDelete => 'Törlés';

  @override
  String coreClipPlayed(String position, String length) {
    return 'Lejátszva: $position / $length';
  }

  @override
  String get coreClipPrevious => 'Előző felvétel';

  @override
  String get coreClipNext => 'Következő felvétel';

  @override
  String get corePause => 'Szünet';

  @override
  String get corePlay => 'Lejátszás';

  @override
  String get coreClose => 'Bezárás';

  @override
  String get coreBack => 'Vissza';

  @override
  String get coreSettings => 'Beállítások';

  @override
  String get coreTurnOn => 'Bekapcsolás';

  @override
  String get corePlacementLabel =>
      'A telefon a matracon, a párna mellett, képernyővel lefelé';

  @override
  String get coreTabTonight => 'Ma éjjel';

  @override
  String get coreTabJournal => 'Napló';

  @override
  String get coreTabInsights => 'Elemzés';

  @override
  String get coreTabSounds => 'Hangok';

  @override
  String get coreScoreNone => 'Nincs pontszám.';

  @override
  String coreScoreNoneReason(String reason) {
    return 'Nincs pontszám. $reason';
  }

  @override
  String coreScore(int score) {
    return 'Pontszám: $score';
  }

  @override
  String coreScoreWord(int score, String word) {
    return 'Pontszám: $score, $word';
  }

  @override
  String get coreSounds => 'Hangok';

  @override
  String get coreSoundsNone => 'Hangok: nincs';

  @override
  String coreSoundsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hangok: $count az éjszaka során',
      one: 'Hangok: $count az éjszaka során',
    );
    return '$_temp0';
  }

  @override
  String get corePlayMusic => 'Zene lejátszása';

  @override
  String get coreMuteMusic => 'Zene némítása';

  @override
  String coreProgressSteps(int done, int steps) {
    return '$done / $steps';
  }

  @override
  String get coreMetricNoValue => 'nincs érték';

  @override
  String get coreMetricBetter => 'jobb';

  @override
  String get coreMetricWorse => 'rosszabb';

  @override
  String get coreHours => 'Óra';

  @override
  String get coreMinutes => 'Perc';

  @override
  String get coreHoursUnit => 'ó';

  @override
  String get coreMinutesUnit => 'perc';

  @override
  String get coreAmPm => 'De. vagy du.';

  @override
  String get coreMoodAwful => 'Szörnyű';

  @override
  String get coreMoodPoor => 'Rossz';

  @override
  String get coreMoodOkay => 'Elmegy';

  @override
  String get coreMoodGood => 'Jó';

  @override
  String get coreMoodGreat => 'Remek';

  @override
  String get coreMoodLabel => 'Hogy érzed magad';

  @override
  String coreTimeRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get coreDeleteNightTitle => 'Törlöd ezt az éjszakát?';

  @override
  String coreDeleteNightMessage(String day, String times) {
    return '$day, $times. Nem lehet visszahozni.';
  }

  @override
  String get coreDeleteNight => 'Éjszaka törlése';

  @override
  String get coreKeepIt => 'Megtartom';

  @override
  String coreSunsetAt(String time) {
    return 'napnyugta $time';
  }

  @override
  String coreSunriseAt(String time) {
    return 'napkelte $time';
  }

  @override
  String coreBpm(int bpm) {
    return '$bpm bpm';
  }

  @override
  String get coreSunset => 'Napnyugta';

  @override
  String get coreSunrise => 'Napkelte';

  @override
  String coreSunsetTime(String time) {
    return 'Napnyugta $time';
  }

  @override
  String coreSunriseTime(String time) {
    return 'Napkelte $time';
  }

  @override
  String get corePuffIdle => 'Puff, pihen';

  @override
  String get corePuffSleepy => 'Puff, álmos';

  @override
  String get corePuffAsleep => 'Puff, alszik';

  @override
  String get corePuffWaking => 'Puff, ébredezik';

  @override
  String get corePuffHappy => 'Puff, boldog';

  @override
  String get corePuffConcerned => 'Puff, aggódik';

  @override
  String get corePuffCelebrating => 'Puff, ünnepel';

  @override
  String get coreSleepWaveWaves =>
      'Az alvás hullámokban jön, nagyjából 90 percenként.';

  @override
  String get coreSleepWaveLightDeep =>
      'Könnyű, aztán mély, aztán megint könnyű.';

  @override
  String get coreSleepWaveHeavy => 'A mély alvásból ébredés esik nehezen.';

  @override
  String coreSleepWaveWakeUpBy(String time) {
    return '$time-ig felébredsz. Az éjszaka folyik tovább.';
  }

  @override
  String coreSleepWaveValley(String time) {
    return 'Egy sima ébresztő $time-kor egy mély völgybe esne.';
  }

  @override
  String coreSleepWaveWaits(String time) {
    return '$time órától a legkönnyebb pillanatodra vár.';
  }

  @override
  String get coreSleepWaveEarly =>
      'Kicsit korábban, könnyű alvásban: jobb reggel, nem elveszett alvás.';

  @override
  String get coreSleepWaveWhatIf => 'MI LENNE, HA';

  @override
  String coreSleepWavePlain(String time) {
    return 'Sima ébresztő $time-kor: kábult';
  }

  @override
  String get coreSleepWavePlainAlarm => 'egy sima ébresztő';

  @override
  String coreSleepWaveWakeBy(String time) {
    return 'Ébredés $time-ig';
  }

  @override
  String get coreSleepWaveLight => 'könnyű';

  @override
  String get coreSleepWaveDeep => 'mély';

  @override
  String get coreSleepWaveCycle => 'kb. 90 perc';

  @override
  String get coreTourPhoneRests =>
      'A telefonod a matracon pihen, a párnád mellett.';

  @override
  String get coreTourFeelsBreathing =>
      'Érzi az egyenletes légzésedet és apró mozdulataidat.';

  @override
  String get coreTourBecomeStages =>
      'Ezekből lesznek az alvásfázisaid: könnyű, mély, ébren.';

  @override
  String get coreTourMicrophone => 'A mikrofon is hallja az éjszakát.';

  @override
  String get coreTourSoundsKinds => 'Horkolás, egy köhintés, pár szó álmodban.';

  @override
  String get coreTourEachLands => 'Mind a helyére kerül az éjszakádon.';

  @override
  String get coreTourBreathing => 'Légzés, mozgás';

  @override
  String get coreTourStages => 'Fázisok';

  @override
  String get coreTapToSkip => 'Koppints a kihagyáshoz';

  @override
  String get coreTourNightTitle => 'A péntek éjszakád';

  @override
  String get coreTourScoreWord => 'Jó';

  @override
  String get coreTourSource => 'Telefon · becsült fázisok';

  @override
  String get coreTourHowWeMeasure => 'Így mérünk';

  @override
  String coreTourInBed(String duration) {
    return '$duration ágyban';
  }

  @override
  String coreClips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count felvétel',
      one: '$count felvétel',
    );
    return '$_temp0';
  }

  @override
  String get coreTourTimeAsleep => 'Alvásidő';

  @override
  String get coreTourFellAsleepIn => 'Elalvás';

  @override
  String get coreTourEfficiency => 'Hatékonyság';

  @override
  String get coreTourWokeUp => 'Felébredések';

  @override
  String coreTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count alkalom',
      one: '$count alkalom',
    );
    return '$_temp0';
  }

  @override
  String get coreSkip => 'Kihagyás';

  @override
  String get coreAllSounds => 'Összes hang';

  @override
  String get coreOrbCloseLevel => 'Hangerő bezárása';

  @override
  String get coreOrbSetLevel => 'Hangerő beállítása';

  @override
  String coreOrbDownloading(String name) {
    return '$name, letöltés';
  }

  @override
  String coreOrbInMix(String name) {
    return '$name, a mixedben';
  }

  @override
  String coreOrbNotInMix(String name) {
    return '$name, nincs a mixedben';
  }

  @override
  String coreOrbVolume(String name) {
    return '$name hangereje';
  }

  @override
  String get coreHowOften => 'Milyen gyakran';

  @override
  String coreHowOftenOf(int n, int count) {
    return 'Milyen gyakran, $n / $count';
  }

  @override
  String get feedbackTitle => 'Súgó és visszajelzés';

  @override
  String get feedbackMessage => 'Üzenet';

  @override
  String get feedbackMessageHint => 'Írd le, mi történt, vagy mit szeretnél…';

  @override
  String get feedbackEmail => 'E-mail a válaszunkhoz';

  @override
  String get feedbackNote =>
      'Hozzáadjuk az app verzióját, az eszközödet és a fiókazonosítódat, hogy gyorsabban segíthessünk.';

  @override
  String get feedbackSend => 'Küldés';

  @override
  String get feedbackSent => 'Köszönjük! Az üzeneted úton van.';

  @override
  String get feedbackFailed =>
      'Nem sikerült elküldeni az üzenetet. Próbáld újra.';

  @override
  String get feedbackOffline => 'Nincs internetkapcsolat';

  @override
  String get feedbackEmptyMessage => 'Előbb írj egy üzenetet';

  @override
  String get feedbackBadEmail => 'Adj meg érvényes e-mailt, vagy hagyd üresen';

  @override
  String get feedbackEmailHint => 'te@pelda.hu';

  @override
  String formatMinutes(int minutes) {
    return '$minutes perc';
  }

  @override
  String formatHours(int hours) {
    return '$hours ó';
  }

  @override
  String formatHoursMinutes(int hours, int minutes) {
    return '$hours ó $minutes p';
  }

  @override
  String get gateUpdateRequiredTitle => 'Ideje frissíteni';

  @override
  String get gateUpdateRequiredMessage =>
      'A GoodNight ezen verziója már nem támogatott. Frissíts, hogy tovább követhesd az éjszakáidat.';

  @override
  String get gateUpdate => 'Frissítés';

  @override
  String get gateMaintenanceTitle => 'Karbantartás';

  @override
  String get gateMaintenanceMessage =>
      'Fejlesztéseken dolgozunk. Próbáld újra egy kicsit később.';

  @override
  String get gateTryAgain => 'Újra';

  @override
  String get gateChecking => 'Ellenőrzés';

  @override
  String get gateUpdateAvailableTitle => 'Új verzió érhető el';

  @override
  String get gateUpdateAvailableMessage =>
      'Frissítsd a GoodNightot a legújabb javításokért és fejlesztésekért.';

  @override
  String get gateLater => 'Később';

  @override
  String get hapticsNotSaved => 'Nem sikerült menteni a rezgést.';

  @override
  String get hapticsTitle => 'Rezgés';

  @override
  String get hapticsSubtitle => 'Apró rezgések a fontos pillanatokban';

  @override
  String healthNotReached(String source) {
    return 'Nem érhető el: $source.';
  }

  @override
  String get healthRowSubtitle => 'Éjszakák az órádról';

  @override
  String get healthNotInstalled => 'Nincs telepítve';

  @override
  String get healthOff => 'Ki';

  @override
  String get healthNoData => 'Még nincs adat';

  @override
  String get healthReading => 'Olvasás';

  @override
  String get healthOpenHealthApp => 'Egészség app megnyitása';

  @override
  String get healthOpenHealthConnect => 'Health Connect megnyitása';

  @override
  String get healthReadsSleep => 'Alvás és fázisai';

  @override
  String get healthReadsHeart => 'Pulzus és HRV';

  @override
  String get healthReadsBreathing => 'Légzésszám és véroxigén';

  @override
  String get healthReadsTemperature => 'Csuklóhőmérséklet';

  @override
  String get healthReadsActivity => 'Lépések és edzések';

  @override
  String get healthOnlyReadsHealth =>
      'A GoodNight csak olvas. Soha nem ír az Egészség appba.';

  @override
  String get healthOnlyReadsHealthConnect =>
      'A GoodNight csak olvas. Soha nem ír a Health Connectbe.';

  @override
  String get healthConnectNotInstalled =>
      'A Health Connect még nincs ezen a telefonon.';

  @override
  String get healthGetHealthConnect => 'Health Connect letöltése';

  @override
  String get healthNothingFromHealth =>
      'Még semmi nem jött az Egészség appból.';

  @override
  String get healthNothingFromHealthConnect =>
      'Még semmi nem jött a Health Connectből.';

  @override
  String get healthNoDataIos =>
      'Az iOS nem árulja el az appoknak, mit engedélyeztél. Ha engedélyezted az alvást, az órád következő éjszakája reggel itt jelenik meg. Ha semmi sem jön, kapcsold be a GoodNightot az Egészség appban.';

  @override
  String get healthNoDataAndroid =>
      'Ha az órád appja a Health Connectbe írja az alvást, a következő éjszakája reggel itt jelenik meg.';

  @override
  String get healthOffMessage =>
      'Az órád éjszakái minden reggel megérkeznek a fázisaikkal, és velük együtt:';

  @override
  String healthConnect(String source) {
    return '$source csatlakoztatása';
  }

  @override
  String get healthIosAsksNext => 'Most az iOS kérdez.';

  @override
  String get healthHealthConnectAsksNext => 'Most a Health Connect kérdez.';

  @override
  String healthLastNight(String source) {
    return 'Múlt éjjel innen: $source.';
  }

  @override
  String healthLastNightReadAt(String source, String time) {
    return 'Múlt éjjel innen: $source, beolvasva: $time.';
  }

  @override
  String get insightsTitle => 'Elemzés';

  @override
  String get insightsFailedTitle => 'Nem sikerült megnyitni az éjszakáidat';

  @override
  String get insightsFailedMessage => 'Valami hiba történt ezen a telefonon.';

  @override
  String get insightsTryAgain => 'Újra';

  @override
  String get insightsWeek => 'Hét';

  @override
  String get insightsMonth => 'Hónap';

  @override
  String get insightsPreviousWeek => 'Előző hét';

  @override
  String get insightsPreviousMonth => 'Előző hónap';

  @override
  String get insightsNextWeek => 'Következő hét';

  @override
  String get insightsNextMonth => 'Következő hónap';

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
    return '$firstYear. $first – $lastYear. $last';
  }

  @override
  String insightsNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éjszaka',
      one: '$count éjszaka',
    );
    return '$_temp0';
  }

  @override
  String insightsPeriodNightsAgainst(int count, String period) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éjszaka',
      one: '$count éjszaka',
    );
    return '$_temp0 · összevetve: $period';
  }

  @override
  String insightsNightsToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Még három éjszaka',
      two: 'Még két éjszaka',
      one: 'Még egy éjszaka',
    );
    return '$_temp0';
  }

  @override
  String insightsFewNightsWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ezen a héten csak $count éjszaka',
      one: 'Ezen a héten csak $count éjszaka',
      zero: 'Ezen a héten nincs éjszaka',
    );
    return '$_temp0';
  }

  @override
  String insightsFewNightsMonth(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ebben a hónapban csak $count éjszaka',
      one: 'Ebben a hónapban csak $count éjszaka',
      zero: 'Ebben a hónapban nincs éjszaka',
    );
    return '$_temp0';
  }

  @override
  String get insightsFirstWeekMessage =>
      'Az első heted három éjszaka után jelenik meg itt.';

  @override
  String get insightsFirstMonthMessage =>
      'Az első hónapod három éjszaka után jelenik meg itt.';

  @override
  String get insightsWeekNeedsNights =>
      'Egy héthez három éjszaka kell, hogy megjelenjen.';

  @override
  String get insightsMonthNeedsNights =>
      'Egy hónaphoz három éjszaka kell, hogy megjelenjen.';

  @override
  String get insightsScore => 'Pontszám';

  @override
  String get insightsAverage => 'átlag';

  @override
  String get insightsTimeAsleep => 'Alvásidő';

  @override
  String get insightsScoreSemantic => 'Pontszám éjszakánként';

  @override
  String insightsScoreSemanticAverage(int average) {
    return 'Pontszám éjszakánként, átlag $average';
  }

  @override
  String get insightsTimeAsleepSemantic =>
      'Alvásidő éjszakánként a célodhoz képest';

  @override
  String get insightsScoreSameWeek => 'Ugyanannyi, mint előző héten';

  @override
  String get insightsScoreSameMonth => 'Ugyanannyi, mint előző hónapban';

  @override
  String insightsScoreChangeWeek(String change) {
    return '$change az előző héthez képest';
  }

  @override
  String insightsScoreChangeMonth(String change) {
    return '$change az előző hónaphoz képest';
  }

  @override
  String get insightsGoalExact => 'pontosan a célod';

  @override
  String insightsGoalUnder(String distance, String goal) {
    return '$distance a célod alatt ($goal)';
  }

  @override
  String insightsGoalOver(String distance, String goal) {
    return '$distance a célod felett ($goal)';
  }

  @override
  String insightsGoalReached(int reached, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éjszakából',
      one: '$count éjszakából',
    );
    return '$_temp0 $reached érte el a célodat.';
  }

  @override
  String get insightsBedAndWake => 'Lefekvés és ébredés';

  @override
  String insightsTargets(String bed, String wake) {
    return 'cél: $bed – $wake';
  }

  @override
  String insightsClockRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get insightsOnAverage => 'átlagosan';

  @override
  String insightsBedWakeSemantic(String bed, String wake) {
    return 'Lefekvés és ébredés éjszakánként, átlagosan $bed – $wake';
  }

  @override
  String get insightsSunTitle => 'Lefekvés, ébredés és a nap';

  @override
  String insightsDaylightLength(String length) {
    return 'Nappal: $length';
  }

  @override
  String insightsSunSemantic(String sunset, String sunrise) {
    return 'Lefekvés és ébredés éjszakánként a nappalhoz képest, napnyugta $sunset, napkelte $sunrise';
  }

  @override
  String get insightsAsleep => 'Alvás';

  @override
  String get insightsDaylight => 'Nappal';

  @override
  String get insightsWakeAroundSunrise => 'Napkelte körül ébredsz.';

  @override
  String insightsWakeBeforeSunrise(String duration) {
    return 'Felébredéskor még kb. $duration van napkeltéig.';
  }

  @override
  String insightsWakeAfterSunrise(String duration) {
    return 'Kb. $duration telik el napkelte után, mire felébredsz.';
  }

  @override
  String insightsDaysAsLong(String day) {
    return 'A nappalok olyan hosszúak, mint $day napján.';
  }

  @override
  String insightsDaysShorter(String duration, String day) {
    return 'A nappalok $duration különbséggel rövidebbek, mint $day napján.';
  }

  @override
  String insightsDaysLonger(String duration, String day) {
    return 'A nappalok $duration különbséggel hosszabbak, mint $day napján.';
  }

  @override
  String insightsDayInYear(String day, int year) {
    return '$year. $day';
  }

  @override
  String get insightsRegularity => 'Rendszeresség';

  @override
  String get insightsBedSpread => 'Lefekvés szórása';

  @override
  String get insightsWakeSpread => 'Ébredés szórása';

  @override
  String insightsSpreadValue(String duration) {
    return '± $duration';
  }

  @override
  String get insightsSpreadSame => 'Ugyanolyan stabil';

  @override
  String insightsSpreadSteadier(String duration) {
    return 'Stabilabb: −$duration';
  }

  @override
  String insightsSpreadLessSteady(String duration) {
    return 'Kevésbé stabil: +$duration';
  }

  @override
  String get insightsSpreadNote =>
      'Mennyire tér el egy átlagos éjszaka az átlagos időpontodtól.';

  @override
  String get insightsStages => 'Fázisok';

  @override
  String insightsStagesNote(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éjszaka',
      one: '$count éjszaka',
    );
    return '$_temp0 · átlagos éjszaka';
  }

  @override
  String get insightsSleepDebt => 'Alvásadósság';

  @override
  String get insightsDebtLastDays => 'utolsó 14 nap';

  @override
  String get insightsDebtOverLastDays => 'az utolsó 14 napban';

  @override
  String get insightsDebtOverTheseDays => 'ebben a 14 napban';

  @override
  String insightsDebtSemanticLastDays(String debt) {
    return 'Alvásadósság az utolsó 14 napban: $debt';
  }

  @override
  String insightsDebtSemanticPeriod(String period, String debt) {
    return 'Alvásadósság, $period: $debt';
  }

  @override
  String insightsDebtNote(String goal) {
    return 'Minden $goal alatti éjszaka növeli, minden afeletti visszafizet belőle.';
  }

  @override
  String get insightsFactors => 'Tényezők';

  @override
  String get insightsLast90Days => 'utolsó 90 nap';

  @override
  String get insightsFactorsWaiting =>
      'Egy tényező akkor jelenik meg, ha az utolsó 90 napban 5 éjszaka volt vele és 5 nélküle.';

  @override
  String get insightsFactorsIntro =>
      'Az éjszakáid az egyes tényezőkkel, szemben azokkal, amelyek nélkülük teltek. Nem ok, csak ami történt.';

  @override
  String get insightsFactorBarsScore =>
      'Sávok: pontszám ezeken az éjszakákon, a többihez képest. Koppints egyre a részletekért.';

  @override
  String get insightsFactorBarsTimeAsleep =>
      'Sávok: alvásperc ezeken az éjszakákon, a többihez képest. Koppints egyre a részletekért.';

  @override
  String get insightsFactorActiveDay => 'Aktív nap';

  @override
  String get insightsFactorWorkout => 'Edzés';

  @override
  String get insightsFactorLateWorkout => 'Késői edzés';

  @override
  String get insightsTagCaffeineLate => 'Késői koffein';

  @override
  String get insightsTagAlcohol => 'Alkohol';

  @override
  String get insightsTagLateMeal => 'Késői étkezés';

  @override
  String get insightsTagExercise => 'Mozgás';

  @override
  String get insightsTagStress => 'Stressz';

  @override
  String get insightsTagScreenInBed => 'Képernyő az ágyban';

  @override
  String get insightsTagNap => 'Délutáni alvás';

  @override
  String get insightsTagUnwell => 'Rossz közérzet';

  @override
  String get insightsTagInSentenceCaffeineLate => 'késői koffein';

  @override
  String get insightsTagInSentenceAlcohol => 'alkohol';

  @override
  String get insightsTagInSentenceLateMeal => 'késői étkezés';

  @override
  String get insightsTagInSentenceExercise => 'mozgás';

  @override
  String get insightsTagInSentenceStress => 'stressz';

  @override
  String get insightsTagInSentenceScreenInBed => 'képernyő az ágyban';

  @override
  String get insightsTagInSentenceNap => 'délutáni alvás';

  @override
  String get insightsTagInSentenceUnwell => 'rossz közérzet';

  @override
  String get insightsNightsWithCaffeineLate => 'amikor későn ittál koffeint';

  @override
  String get insightsNightsWithAlcohol => 'amikor alkoholt ittál';

  @override
  String get insightsNightsWithLateMeal => 'amikor későn ettél';

  @override
  String get insightsNightsWithExercise => 'amikor mozogtál';

  @override
  String get insightsNightsWithStress => 'amikor stresszes voltál';

  @override
  String get insightsNightsWithScreenInBed =>
      'amikor képernyőt néztél az ágyban';

  @override
  String get insightsNightsAfterNap => 'amikor napközben aludtál';

  @override
  String get insightsNightsWhenUnwell => 'amikor rosszul érezted magad';

  @override
  String get insightsNightsAfterActiveDay => 'amikor aktív napod volt';

  @override
  String get insightsNightsAfterWorkout => 'amikor edzettél';

  @override
  String get insightsNightsAfterLateWorkout => 'amikor későn edzettél';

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
      other: '$count éjszakán',
      one: '$count éjszakán',
    );
    String _temp1 = intl.Intl.selectLogic(score, {
      'lower': 'a pontszámod $points ponttal alacsonyabb volt',
      'higher': 'a pontszámod $points ponttal magasabb volt',
      'other': 'a pontszámod ugyanannyi volt',
    });
    String _temp2 = intl.Intl.selectLogic(slept, {
      'less': '$duration kevesebb alvásod volt',
      'more': '$duration több alvásod volt',
      'other': 'ugyanannyit aludtál',
    });
    return '$_temp0, $nights, $_temp1, és $_temp2.';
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
      other: '$count éjszakán',
      one: '$count éjszakán',
    );
    String _temp1 = intl.Intl.selectLogic(score, {
      'lower': 'a pontszámod $points ponttal alacsonyabb volt',
      'higher': 'a pontszámod $points ponttal magasabb volt',
      'other': 'a pontszámod ugyanannyi volt',
    });
    String _temp2 = intl.Intl.selectLogic(slept, {
      'less': '$duration kevesebb alvásod volt',
      'more': '$duration több alvásod volt',
      'other': 'ugyanannyit aludtál',
    });
    return 'Forrás: $source. $_temp0, $nights, $_temp1, és $_temp2.';
  }

  @override
  String insightsFactorProgressWith(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total éjszaka',
      one: '$total éjszaka',
    );
    return '$count / $_temp0 vele';
  }

  @override
  String insightsFactorProgressWithout(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total éjszaka',
      one: '$total éjszaka',
    );
    return '$count / $_temp0 nélküle';
  }

  @override
  String insightsGatheringOne(String first) {
    return '$first: még gyűlnek az éjszakák.';
  }

  @override
  String insightsGatheringTwo(String first, String second) {
    return '$first és $second: még gyűlnek az éjszakák.';
  }

  @override
  String insightsGatheringMore(String first, String second, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'még $count címke',
      one: 'még $count címke',
    );
    return '$first, $second és $_temp0: még gyűlnek az éjszakák.';
  }

  @override
  String get journalTitle => 'Napló';

  @override
  String get journalAddNight => 'Éjszaka hozzáadása';

  @override
  String get journalDeleteFailed =>
      'Nem sikerült törölni az éjszakát. Próbáld újra.';

  @override
  String get journalLoadFailedTitle => 'Nem sikerült megnyitni az éjszakáidat';

  @override
  String get journalLoadFailedMessage =>
      'Valami hiba történt ezen a telefonon.';

  @override
  String get journalTryAgain => 'Újra';

  @override
  String get journalEmptyTitle => 'Még nincs éjszaka';

  @override
  String get journalEmptyMessage => 'Az éjszakáid itt gyűlnek, reggelente egy.';

  @override
  String journalMonthAverages(int score, String duration) {
    return 'Átl. $score · $duration';
  }

  @override
  String get journalDelete => 'Törlés';

  @override
  String get journalManual => 'Kézi';

  @override
  String get journalEditNight => 'Éjszaka szerkesztése';

  @override
  String get journalAddNightMessage =>
      'A lefekvés és az ébredés ideje részleges pontszámot ad.';

  @override
  String get journalEditNightMessage =>
      'Általad hozzáadva · részleges pontszám';

  @override
  String get journalSave => 'Mentés';

  @override
  String get journalDeleteNight => 'Éjszaka törlése';

  @override
  String get journalWakeNotAfterBed =>
      'Az ébredésnek a lefekvés után kell lennie';

  @override
  String journalTooLong(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Egy éjszaka legfeljebb $hours óra lehet',
      one: 'Egy éjszaka legfeljebb $hours óra lehet',
    );
    return '$_temp0';
  }

  @override
  String get journalInFuture => 'Ez az éjszaka még nem ért véget';

  @override
  String get journalWokeUpOn => 'Ébredés napja';

  @override
  String journalDayTaken(String day) {
    return 'Már van éjszakád ezen a napon: $day';
  }

  @override
  String get journalOpenIt => 'Megnyitás';

  @override
  String get journalBedTime => 'Lefekvés';

  @override
  String get journalWakeTime => 'Ébredés';

  @override
  String journalInBed(String duration) {
    return '$duration ágyban';
  }

  @override
  String get journalSaveFailed =>
      'Nem sikerült menteni az éjszakát. Próbáld újra.';

  @override
  String get journalWokeUpOnMessage =>
      'Az éjszaka ahhoz a naphoz tartozik, amikor felébredtél.';

  @override
  String get journalDone => 'Kész';

  @override
  String get journalToday => 'Ma';

  @override
  String get journalYesterday => 'Tegnap';

  @override
  String get languageTitle => 'Nyelv';

  @override
  String get languagePhone => 'A telefon nyelve';

  @override
  String languagePhoneNow(String language) {
    return 'A telefon nyelve ($language)';
  }

  @override
  String get languageSaveFailed => 'Nem sikerült menteni a nyelvet.';

  @override
  String get nightTagCaffeineLate => 'Késői koffein';

  @override
  String get nightTagAlcohol => 'Alkohol';

  @override
  String get nightTagLateMeal => 'Késői étkezés';

  @override
  String get nightTagExercise => 'Mozgás';

  @override
  String get nightTagStress => 'Stressz';

  @override
  String get nightTagScreenInBed => 'Képernyő az ágyban';

  @override
  String get nightTagNap => 'Délutáni alvás';

  @override
  String get nightTagUnwell => 'Rossz közérzet';

  @override
  String get nightTargetsReadFailed =>
      'Nem sikerült beolvasni az alváscéljaidat.';

  @override
  String get nightTargetsSaveFailed =>
      'Nem sikerült menteni az alváscéljaidat.';

  @override
  String get nightSettingsSection => 'Alvás';

  @override
  String get nightSleepGoal => 'Alváscél';

  @override
  String get nightWakeUpBy => 'Ébredés eddig';

  @override
  String nightWakeOutOfRange(String earliest, String latest) {
    return 'Az ébredésnek $earliest és $latest között kell lennie.';
  }

  @override
  String nightGoalTooLong(String longest) {
    return 'Az alváscél legfeljebb $longest lehet.';
  }

  @override
  String get nightBed => 'Lefekvés';

  @override
  String get nightBedSubtitle => 'A célodból és az okos időablakból';

  @override
  String get nightSave => 'Mentés';

  @override
  String nightActivityWakeUpBy(String time) {
    return 'Ébredés $time-ig';
  }

  @override
  String nightActivitySmartFrom(String time) {
    return 'Okos: $time órától';
  }

  @override
  String get nightActivitySnoozed => 'Szundi';

  @override
  String nightActivityRingsAgainAt(String time) {
    return 'Újra szól: $time';
  }

  @override
  String get nightActivityGoodMorning => 'Jó reggelt';

  @override
  String nightActivityWakeUpByRangAt(String wake, String rang) {
    return 'Ébredés $wake-ig · szólt: $rang';
  }

  @override
  String get nightActivityTapToEnd => 'Koppints az éjszaka befejezéséhez';

  @override
  String nightActivitySnooze(String duration) {
    return 'Szundi $duration';
  }

  @override
  String get nightActivityStop => 'Leállítás';

  @override
  String get onboardingContinue => 'Tovább';

  @override
  String get onboardingNotNow => 'Most nem';

  @override
  String get onboardingTryAgain => 'Újra';

  @override
  String get onboardingSave => 'Mentés';

  @override
  String get onboardingBack => 'Vissza';

  @override
  String get onboardingHaveAccount => 'Már van fiókom';

  @override
  String onboardingSystemAsksNext(String system) {
    return 'Ezután az $system kérdez.';
  }

  @override
  String get onboardingStoreAppleHealth => 'Apple Health';

  @override
  String get onboardingStoreHealthApp => 'Egészség';

  @override
  String get onboardingStoreHealthConnect => 'Health Connect';

  @override
  String get onboardingFinishSignInFailed =>
      'Nem sikerült befejezni a bejelentkezést.';

  @override
  String get onboardingWelcomeTitle => 'Alvás, gyengéden mérve';

  @override
  String get onboardingWelcomeBody =>
      'Puff veled együtt ismeri meg az éjszakáidat. Pár kérdés, és ma este kezdhetsz.';

  @override
  String get onboardingWelcomeStart => 'Kezdjük';

  @override
  String get onboardingReasonsTitle => 'Mi hozott ide?';

  @override
  String get onboardingReasonsSubtitle =>
      'Jelölj meg mindent, ami illik rád. Ezekre épül a terved.';

  @override
  String get onboardingReasonFallingAsleep => 'Elalvás';

  @override
  String get onboardingReasonSleepingThrough => 'Átaludni az éjszakát';

  @override
  String get onboardingReasonWakingRested => 'Kipihenten ébredni';

  @override
  String get onboardingReasonUnderstandingSleep => 'Megérteni az alvásom';

  @override
  String get onboardingReasonSnoring => 'Horkolás';

  @override
  String get onboardingFactorsTitle => 'Mi hat az alvásodra?';

  @override
  String get onboardingFactorsSubtitle =>
      'Jelöld meg, ami érvényes. Innen indulnak a tippjeid, és az, amire Puff figyel.';

  @override
  String get onboardingFactorStress => 'Stressz';

  @override
  String get onboardingFactorSnoring => 'Horkolás';

  @override
  String get onboardingFactorLateScreens => 'Késői képernyő';

  @override
  String get onboardingFactorIrregularSchedule => 'Rendszertelen napirend';

  @override
  String get onboardingFactorRacingThoughts => 'Pörgő gondolatok';

  @override
  String get onboardingFactorTemperature => 'Hőmérséklet';

  @override
  String get onboardingFactorPartner => 'Partner';

  @override
  String get onboardingFactorChildren => 'Gyerekek';

  @override
  String get onboardingFactorPet => 'Háziállat';

  @override
  String get onboardingFactorNoise => 'Zaj';

  @override
  String get onboardingFactorBathroomBreaks => 'Mosdóba járás';

  @override
  String get onboardingFactorCaffeine => 'Koffein';

  @override
  String get onboardingFactorAlcohol => 'Alkohol';

  @override
  String get onboardingSexTitle => 'Mi a nemed?';

  @override
  String get onboardingSexSubtitle =>
      'Az alvás az élet során többféleképpen változik. Ez csak az elemzéseidet hangolja.';

  @override
  String get onboardingSexFemale => 'Nő';

  @override
  String get onboardingSexMale => 'Férfi';

  @override
  String get onboardingSexNotSaid => 'Nem mondom meg';

  @override
  String get onboardingAgeTitle => 'Hány éves vagy?';

  @override
  String get onboardingAgeSubtitle => 'Az alvásigény a korral változik.';

  @override
  String onboardingAgeUnit(int age) {
    String _temp0 = intl.Intl.pluralLogic(
      age,
      locale: localeName,
      other: 'év',
      one: 'év',
    );
    return '$_temp0';
  }

  @override
  String get onboardingAgeNotSaid => 'Nem mondom meg';

  @override
  String get onboardingConsentTitle => 'Az alvásadataid';

  @override
  String get onboardingConsentProcessTitle => 'Mit kezelünk';

  @override
  String onboardingConsentProcessBody(String store) {
    return 'Hogyan mozogsz, és milyen hangok vannak éjjel a szobádban, a válaszaid, és ha engedélyezed: $store.';
  }

  @override
  String get onboardingConsentWhereTitle => 'Hová kerül';

  @override
  String get onboardingConsentWhereBody =>
      'Minden éjszaka mentésre kerül a fiókodba, és segít tanítani a GoodNight alvásmodelljét. A tanításhoz rövid felvételek is mennek az éjszaka hangjairól, akkor is, ha kikapcsolod a „Felvételek mentése” beállítást, valamint technikai jegyzetek, például hogy mikor volt nyitva az app vagy mikor játszott le hangot, a megszakítások, mint a hívások, és a telefonod hangereje.';

  @override
  String get onboardingConsentAnalyticsTitle =>
      'A használati és hibajelentések be vannak kapcsolva';

  @override
  String onboardingConsentAnalyticsBody(String store) {
    return 'Egy véletlen azonosítóhoz kötve, nem a nevedhez. Az elfogadással a telefonod által mért éjszakák eredményei és minden éjszaka forrása is bekerülnek, de $store-értékek vagy felvétel soha. A Beállításokban kikapcsolhatod őket.';
  }

  @override
  String get onboardingConsentAgree => 'Elfogadom és tovább';

  @override
  String get onboardingConsentPolicy => 'Adatvédelmi irányelvek';

  @override
  String get onboardingConsentReadOn => 'Olvasás folytatása';

  @override
  String get onboardingConsentNotReady =>
      'Még nem állsz készen? A válaszaid ezen a telefonon maradnak, amíg el nem fogadod.';

  @override
  String get onboardingConsentFailed =>
      'Nem sikerült menteni a hozzájárulásod. Próbáld újra.';

  @override
  String get onboardingHealthPastTitle => 'Korábbi éjszakáid';

  @override
  String onboardingHealthPastBody(String store) {
    return 'A GoodNight beolvassa a már meglévő éjszakákat innen: $store, így a terved ezekből indul.';
  }

  @override
  String get onboardingHealthStagesTitle => 'Fázisok az órádról';

  @override
  String get onboardingHealthStagesBodyApple =>
      'Viselj Apple Watchot alváskor, és a fázisok meg a pulzus is bekerülnek.';

  @override
  String get onboardingHealthStagesBodyAndroid =>
      'Viselj órát vagy karpántot alváskor, és a fázisok meg a pulzus is bekerülnek.';

  @override
  String get onboardingHealthReadOnlyTitle => 'Csak olvasás';

  @override
  String get onboardingHealthReadOnlyBody =>
      'Nincs órád? A GoodNight nélküle is működik.';

  @override
  String onboardingHealthAllow(String store) {
    return '$store engedélyezése';
  }

  @override
  String get onboardingSleepSoFarTitle => 'Az alvásod eddig';

  @override
  String onboardingSleepSoFarSubtitle(String store) {
    return 'Forrás: $store. Koppints egy időpontra a módosításhoz.';
  }

  @override
  String get onboardingSleepSoFarConfirm => 'Stimmel';

  @override
  String get onboardingUsualSleepTitle => 'Mikor szoktál aludni?';

  @override
  String get onboardingUsualSleepSubtitle => 'Bármikor módosíthatod.';

  @override
  String onboardingNoHistory(String store) {
    return 'Még nincs alvási előzmény innen: $store, ezért a szokásos időpontjaidból indulunk.';
  }

  @override
  String get onboardingBedTime => 'Lefekvés';

  @override
  String get onboardingWakeTime => 'Ébredés';

  @override
  String onboardingGoalLine(String goal) {
    return '$goal alvás · a célod';
  }

  @override
  String get onboardingGoalNote => 'A Beállításokban módosíthatod.';

  @override
  String onboardingHealthNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Az utolsó $count éjszakád',
      one: 'Az utolsó éjszakád',
    );
    return '$_temp0';
  }

  @override
  String onboardingHealthSource(String store, String source) {
    return '$store · $source';
  }

  @override
  String get onboardingInBedOnAverage => 'átlagosan ágyban';

  @override
  String get onboardingUsualBedTime => 'Szokásos lefekvés';

  @override
  String get onboardingUsualWakeTime => 'Szokásos ébredés';

  @override
  String onboardingChartNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Utolsó $count éjszaka',
      one: 'Múlt éjjel',
    );
    return '$_temp0';
  }

  @override
  String onboardingChartSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Lefekvés és ébredés az utolsó $count éjszakán',
      one: 'Lefekvés és ébredés az utolsó éjszakán',
    );
    return '$_temp0';
  }

  @override
  String onboardingHealthSays(String time) {
    return 'Az egészségadatok szerint $time. Válaszd, ami igaznak tűnik.';
  }

  @override
  String onboardingTimeSemantics(String label, String time) {
    return '$label, $time';
  }

  @override
  String get onboardingWatchTitle => 'Viselsz órát alváskor?';

  @override
  String onboardingWatchSubtitle(String store) {
    return 'A GoodNight innen olvassa: $store.';
  }

  @override
  String get onboardingWatchPhoneOnly => 'Nem, csak a telefonom';

  @override
  String get onboardingWatchApple => 'Apple Watch';

  @override
  String get onboardingWatchOther => 'Más óra vagy karpánt';

  @override
  String get onboardingWatchAny => 'Óra vagy karpánt';

  @override
  String get onboardingWatchNote =>
      'Órával a fázisok az órától, a hangok a telefontól jönnek.';

  @override
  String get onboardingTourMorningTitle =>
      'Minden reggel egy gyors visszajátszás';

  @override
  String get onboardingTourMorningBody =>
      'Az éjszakád pár másodperc alatt lejátszódik, aztán megáll a riport.';

  @override
  String get onboardingListeningFailed =>
      'Nem sikerült meghallgatni a szobádat.';

  @override
  String get onboardingListeningTitle => 'Hallgassuk meg a szobádat';

  @override
  String get onboardingListeningTryIt =>
      'Próbáld ki most: mondj valamit, vagy tapsolj. Figyeld, ahogy emelkedik a szint.';

  @override
  String get onboardingListeningAllow => 'Mikrofon engedélyezése';

  @override
  String get onboardingListeningRefusedTitle => 'Puff nem hallja a szobádat';

  @override
  String get onboardingListeningRefusedBody =>
      'Mikrofon nélkül a telefon nem hallja az éjszakáidat. Később engedélyezheted a Beállításokban.';

  @override
  String get onboardingListeningPrompt => 'Köhögj, beszélj, vagy csapj zajt.';

  @override
  String get onboardingRoomLevelUnknown => 'Szobai szint ismeretlen';

  @override
  String onboardingRoomLevel(int level) {
    String _temp0 = intl.Intl.pluralLogic(
      level,
      locale: localeName,
      other: 'Szobai szint: $level decibel',
      one: 'Szobai szint: $level decibel',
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
  String get onboardingOpenSettings => 'Beállítások megnyitása';

  @override
  String onboardingRoomRests(int level) {
    return 'A szobád nyugalmi szintje $level dB';
  }

  @override
  String get onboardingRoomRestsNote =>
      'Éjjel Puff feljegyzi, ami e fölé emelkedik.';

  @override
  String get onboardingAlarmSaveFailed => 'Nem sikerült menteni az ébresztőt.';

  @override
  String get onboardingWakeUpBy => 'Ébredés eddig';

  @override
  String onboardingWakeUpBySemantics(String time) {
    return 'Ébredés $time-ig';
  }

  @override
  String get onboardingWindowOff => 'Ki';

  @override
  String onboardingAlarmAtWake(String wake) {
    return '$wake-kor, akár mély alvásban is.';
  }

  @override
  String onboardingAlarmBetween(String from, String wake) {
    return '$from és $wake között, a legkönnyebb pillanatodban.';
  }

  @override
  String onboardingBedStays(String bed, String goal) {
    return 'A lefekvés $bed marad, így megvan a célod: $goal.';
  }

  @override
  String onboardingBedMoves(String bed, String goal) {
    return 'A lefekvés $bed lesz, így továbbra is megvan a célod: $goal.';
  }

  @override
  String onboardingNeverAfter(String wake) {
    return 'Soha $wake után.';
  }

  @override
  String get onboardingSetAlarm => 'Ébresztő beállítása';

  @override
  String get onboardingWakeSheetMessage =>
      'Az okos ébresztés szólhat korábban, később soha.';

  @override
  String onboardingWakeOutOfRange(String earliest, String latest) {
    return 'Az ébredésnek $earliest és $latest között kell lennie.';
  }

  @override
  String onboardingBedOutOfRange(String earliest, String latest) {
    return 'A lefekvésnek $earliest és $latest között kell lennie.';
  }

  @override
  String get onboardingFirstMixTitle => 'Ez szólt eddig.';

  @override
  String get onboardingFirstMixBody =>
      'Tedd a sajátoddá: húzz be vagy ki egy hangot, koppints rá a hangerejéhez. Azonnal hallod, és ez lesz az első mixed.';

  @override
  String get onboardingNudgeOff => 'Esti emlékeztető ki';

  @override
  String get onboardingNudgeTitle => 'Egy jelzés lefekvés előtt';

  @override
  String onboardingNudgeNoteTitle(String time) {
    return 'Egy csendes értesítés $time-kor';
  }

  @override
  String onboardingNudgeLeadHalfHour(String bed) {
    return 'Fél órával a lefekvésed előtt ($bed).';
  }

  @override
  String onboardingNudgeLeadHour(String bed) {
    return 'Egy órával a lefekvésed előtt ($bed).';
  }

  @override
  String onboardingNudgeLeadMinutes(int minutes, String bed) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes perccel a lefekvésed előtt ($bed).',
      one: '$minutes perccel a lefekvésed előtt ($bed).',
    );
    return '$_temp0';
  }

  @override
  String get onboardingNudgeOnlyTitle => 'Csak ez az egy';

  @override
  String get onboardingNudgeOnlyBody =>
      'Se hírek, se ajánlatok. Csak az emlékeztető, amit beállítasz.';

  @override
  String get onboardingNudgeChangeTitle => 'Te döntesz';

  @override
  String get onboardingNudgeChangeBody =>
      'Bármikor áthelyezheted vagy kikapcsolhatod a Beállításokban.';

  @override
  String get onboardingNudgeAllow => 'Értesítések engedélyezése';

  @override
  String get onboardingNudgeDeclined =>
      'Most nincs emlékeztető. Bármikor bekapcsolhatod: Beállítások › Értesítések.';

  @override
  String get onboardingNudgeOffTitle => 'Az értesítések ki vannak kapcsolva';

  @override
  String onboardingNudgeOffBody(String system, String time) {
    return 'Az ébresztőnél kikapcsoltad őket. Kapcsold be őket az $system beállításaiban, és az emlékeztető $time-kor jön.';
  }

  @override
  String get onboardingNudgeTurnOn => 'Bekapcsolás';

  @override
  String get onboardingLocationRealTitle => 'Az igazi égbolt';

  @override
  String get onboardingLocationRealBody =>
      'A Ma éjjel képe a te napnyugtáddal sötétedik és a te napkeltéddel ébred.';

  @override
  String get onboardingLocationMorningTitle => 'Reggeli fény';

  @override
  String get onboardingLocationMorningBody =>
      'Minden reggel megmutatja, mikor kel fel a nap, hogy korán fényt kaphass.';

  @override
  String get onboardingLocationSeasonsTitle => 'A te évszakaid';

  @override
  String get onboardingLocationSeasonsBody =>
      'Az Elemzés a nappalaid hosszát az alvásod mellé teszi.';

  @override
  String get onboardingLocationFromZone => 'Az időzónádból';

  @override
  String get onboardingLocationTitle => 'A saját égboltod';

  @override
  String get onboardingLocationAllow => 'Helymeghatározás engedélyezése';

  @override
  String onboardingLocationPrivacy(String system) {
    return 'Csak a hozzávetőleges helyed, és ez a telefonon marad. Ezután a rendszer ($system) kérdez.';
  }

  @override
  String get onboardingLocationRefused =>
      'Így is jó. A Beállítások › Napkelte és napnyugta később használhatja a helyedet.';

  @override
  String onboardingLocationRefusedCity(String city) {
    return 'Így is jó. A napkelte és napnyugta az időzónádból jön: $city. A Beállítások › Napkelte és napnyugta később használhatja a helyedet.';
  }

  @override
  String onboardingLocationSkyLabel(String month, String dayLength) {
    return '$month · $dayLength';
  }

  @override
  String get onboardingBuildingTitle => 'Készül a terved';

  @override
  String get onboardingBuildingBody => 'A válaszaidból, lépésről lépésre.';

  @override
  String get onboardingSeeMyPlan => 'Mutasd a tervem';

  @override
  String onboardingPlanTargets(String wake, String goal) {
    return 'Ébredés $wake, $goal alvás';
  }

  @override
  String onboardingPlanTargetsResult(String bed, String lightsOut) {
    return 'lefekvés $bed, villanyoltás legkésőbb $lightsOut';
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
      other: 'még $count',
      one: 'még $count',
    );
    return '$first, $second, $third és $_temp0';
  }

  @override
  String onboardingPlanConcernsResult(int count, String countWord) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'a riportod $countWord témát figyel',
      two: 'a riportod mindkettőt figyeli',
      one: 'a riportod figyeli',
    );
    return '$_temp0';
  }

  @override
  String onboardingPlanCountWord(String count) {
    String _temp0 = intl.Intl.selectLogic(count, {
      '3': 'három',
      '4': 'négy',
      '5': 'öt',
      '6': 'hat',
      '7': 'hét',
      '8': 'nyolc',
      '9': 'kilenc',
      '10': 'tíz',
      'other': '$count',
    });
    return '$_temp0';
  }

  @override
  String onboardingPlanRoomResult(int level) {
    return 'Puff feljegyzi a $level dB feletti hangokat';
  }

  @override
  String onboardingPlanWatch(int count, String source) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$source, utolsó $count éjszaka',
      one: '$source, múlt éjjel',
    );
    return '$_temp0';
  }

  @override
  String onboardingPlanWatchAverage(String asleep) {
    return 'átlagosan $asleep';
  }

  @override
  String onboardingPlanWatchAverageGain(String asleep, String gain) {
    return 'átlagosan $asleep · még $gain nyerhető';
  }

  @override
  String onboardingPlanSunrise(String time) {
    return 'Napkelte nálad: $time';
  }

  @override
  String onboardingPlanSmartWindow(String from, String wake) {
    return 'okos időablak $from – $wake';
  }

  @override
  String onboardingPlanWakeAt(String wake) {
    return 'ébredés $wake';
  }

  @override
  String get onboardingConcernFallingAsleep => 'elalvás';

  @override
  String get onboardingConcernWakingAtNight => 'éjszakai ébredés';

  @override
  String get onboardingConcernWakingTired => 'fáradt ébredés';

  @override
  String get onboardingConcernSnoring => 'horkolás';

  @override
  String get onboardingConcernUnderstandingSleep => 'az alvásod megértése';

  @override
  String get onboardingConcernStress => 'stressz';

  @override
  String get onboardingConcernLateScreens => 'késői képernyő';

  @override
  String get onboardingConcernIrregularSchedule => 'rendszertelen napirend';

  @override
  String get onboardingConcernRacingThoughts => 'pörgő gondolatok';

  @override
  String get onboardingConcernTemperature => 'a szoba hőmérséklete';

  @override
  String get onboardingConcernPartner => 'partner';

  @override
  String get onboardingConcernChildren => 'gyerekek';

  @override
  String get onboardingConcernPet => 'háziállat';

  @override
  String get onboardingConcernNoise => 'zaj';

  @override
  String get onboardingConcernBathroomBreaks => 'mosdóba járás';

  @override
  String get onboardingConcernCaffeine => 'késői koffein';

  @override
  String get onboardingConcernAlcohol => 'alkohol';

  @override
  String get onboardingSummaryChapter => '3. FEJEZET · A TERVED';

  @override
  String get onboardingSummaryTitle => 'A terved';

  @override
  String onboardingSummaryReminder(String time) {
    return 'Esti emlékeztető $time-kor';
  }

  @override
  String get onboardingStagesApple => 'Fázisok az Apple Watchodról';

  @override
  String get onboardingStagesWatch => 'Fázisok az órádról';

  @override
  String get onboardingSoundsPhone => 'Hangok a telefonról';

  @override
  String get onboardingMovementPhone => 'Mozgás a matracon fekvő telefonról';

  @override
  String get onboardingJournalNights => 'A Naplóban hozzáadott éjszakák';

  @override
  String get onboardingJournalMicOff =>
      'A mikrofon ki van kapcsolva, így a telefon nem mér';

  @override
  String get onboardingEveryNight => 'Minden éjjel';

  @override
  String onboardingGoalPerNight(String goal) {
    return '$goal éjszakánként';
  }

  @override
  String onboardingSmartFrom(String time) {
    return 'Okos: $time órától';
  }

  @override
  String get onboardingSignInFailed => 'Nem sikerült bejelentkezni.';

  @override
  String get onboardingSignInTitle => 'Őrizd meg az éjszakáidat';

  @override
  String get onboardingSignInBody =>
      'Az éjszakáid és az előfizetésed a fiókodnál maradnak, ezen a telefonon és a következőn is.';

  @override
  String get onboardingSignInApple => 'Belépés Apple-lel';

  @override
  String get onboardingSignInGoogle => 'Folytatás Google-lel';

  @override
  String get onboardingSignInEmail => 'Folytatás e-maillel';

  @override
  String get onboardingSoundsGathering => 'Gyűlnek az éjszaka hangjai';

  @override
  String get onboardingSoundsOfflineTitle => 'A hangokhoz internet kell';

  @override
  String get onboardingSoundsFailedTitle => 'Nem sikerült betölteni a hangokat';

  @override
  String get onboardingSoundsOfflineBody =>
      'A GoodNight egyszer letölti az éjszakai hangjait. Utána internet nélkül is szólnak.';

  @override
  String get onboardingSoundsFailedBody =>
      'A GoodNight egy pillanat múlva magától újrapróbálja.';

  @override
  String onboardingTrialTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Az első $count éjszakád ingyenes',
      one: 'Az első éjszakád ingyenes',
    );
    return '$_temp0';
  }

  @override
  String get onboardingTrialTonight => 'Ma éjjel';

  @override
  String onboardingTrialNight(int night) {
    return '$night. éjszaka';
  }

  @override
  String get onboardingTrialOpensTitle => 'Ma éjjel: minden megnyílik';

  @override
  String get onboardingTrialOpensLine => 'Ma semmit nem fizetsz.';

  @override
  String onboardingTrialReminderTitle(int night) {
    return '$night. éjszaka: emlékeztetünk';
  }

  @override
  String get onboardingTrialReminderLine =>
      'Egy üzenet két nappal a vége előtt.';

  @override
  String get onboardingTrialCheckDate => 'Nézd meg a dátumot a Beállításokban.';

  @override
  String onboardingTrialPlanTitle(int night) {
    return 'A $night. éjszaka után: indul az előfizetésed';
  }

  @override
  String get onboardingTrialPlanLine =>
      'Előtte bármikor lemondhatod, és semmit nem számolunk fel.';

  @override
  String onboardingTrialTryFor(String price) {
    return 'Kipróbálás $price áron';
  }

  @override
  String onboardingTrialNightsLabel(int count, int reminder) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count ingyenes éjszaka ma éjjeltől, emlékeztetővel a(z) $reminder. éjszakán.',
      one:
          '1 ingyenes éjszaka ma éjjeltől, emlékeztetővel a(z) $reminder. éjszakán.',
    );
    return '$_temp0';
  }

  @override
  String onboardingTrialNightsLabelNoReminder(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ingyenes éjszaka ma éjjeltől.',
      one: '1 ingyenes éjszaka ma éjjeltől.',
    );
    return '$_temp0';
  }

  @override
  String get reminderChannelName => 'Esti emlékeztető';

  @override
  String get reminderChannelDescription =>
      'Egy jelzés a tervezett lefekvésed előtt.';

  @override
  String get reminderNotificationTitle => 'Ideje lecsendesedni';

  @override
  String reminderNotificationBody(String time, String goal) {
    return 'Ha $time-kor lefekszel, megvan a célod: $goal.';
  }

  @override
  String get reminderUnreadable =>
      'Nem sikerült beolvasni az esti emlékeztetőt. Az alapérték látszik.';

  @override
  String get reminderNotSaved => 'Nem sikerült menteni az esti emlékeztetőt.';

  @override
  String get reminderSection => 'Értesítések';

  @override
  String get reminderTitle => 'Esti emlékeztető';

  @override
  String get reminderOff => 'Ki';

  @override
  String get reminderNotificationsOff =>
      'Az értesítések ki vannak kapcsolva: az emlékeztető nem jelenhet meg.';

  @override
  String reminderSheetMessage(String time) {
    return 'A $time-kori lefekvés előtt, az ébredési időd és az alváscélod alapján.';
  }

  @override
  String reminderAt(String time) {
    return '$time-kor';
  }

  @override
  String get reminderRemindMe => 'Emlékeztess';

  @override
  String reminderLeadBefore(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes perccel előtte',
      one: '$minutes perccel előtte',
    );
    return '$_temp0';
  }

  @override
  String get reminderRefusedTitle => 'Az értesítések ki vannak kapcsolva';

  @override
  String reminderRefusedMessage(String system) {
    return 'Az emlékeztető be van kapcsolva, de az $system csak akkor mutatja, ha engedélyezed az értesítéseket.';
  }

  @override
  String get reminderTurnOn => 'Bekapcsolás';

  @override
  String get reminderNotNow => 'Most nem';

  @override
  String get reviewTitle => 'Tetszik a GoodNight?';

  @override
  String get reviewMessage => 'A válaszod segít fejlődni.';

  @override
  String get reviewYes => 'Igen!';

  @override
  String get reviewNo => 'Nem igazán';

  @override
  String get reviewClose => 'Bezárás';

  @override
  String get reviewThanksTitle => 'Köszönjük, hogy elmondtad';

  @override
  String get reviewThanksMessage => 'Írd meg, min javítsunk, és utánanézünk.';

  @override
  String get reviewWriteToUs => 'Írj nekünk';

  @override
  String get soundsSettingsUnreadable =>
      'Nem sikerült beolvasni a Felvételek mentése beállítást. Az alapérték látszik.';

  @override
  String get soundsSettingsNotSaved =>
      'Nem sikerült menteni a Felvételek mentése beállítást.';

  @override
  String get soundsSettingsSection => 'Éjszakai hangok';

  @override
  String get soundsSaveClips => 'Felvételek mentése';

  @override
  String get soundsSaveClipsSubtitle =>
      'A hangokat mindkét esetben feljegyezzük, a felvételeket pedig elküldjük a GoodNight tanításához';

  @override
  String get soundsQuestionsTitle => 'Segíts Puffnak tanulni';

  @override
  String soundsQuestionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Három hang, amiben nem voltunk biztosak.',
      two: 'Két hang, amiben nem voltunk biztosak.',
      one: 'Egy hang, amiben nem voltunk biztosak.',
    );
    return '$_temp0';
  }

  @override
  String get soundsStopClip => 'Felvétel leállítása';

  @override
  String get soundsPlayClip => 'Felvétel lejátszása';

  @override
  String get soundsQuestionsThanks => 'Köszönjük! Ez segít Puffnak tanulni.';

  @override
  String get soundsYes => 'Igen';

  @override
  String get soundsNo => 'Nem';

  @override
  String get soundsWhatWasIt => 'Mi volt ez?';

  @override
  String get soundsSomethingElse => 'Valami más';

  @override
  String get soundsAskSnoring => 'Horkolás volt?';

  @override
  String get soundsAskCough => 'Köhögés volt?';

  @override
  String get soundsAskSpeech => 'Beszéd volt?';

  @override
  String get soundsAskNoise => 'Hangos zaj volt?';

  @override
  String get soundsKindSnoring => 'Horkolás';

  @override
  String get soundsKindCough => 'Köhögés';

  @override
  String get soundsKindSpeech => 'Beszéd';

  @override
  String get soundsKindNoise => 'Hangos zaj';

  @override
  String soundsSeconds(int seconds) {
    return '$seconds mp';
  }

  @override
  String soundsGroupLine(String kind, String amount) {
    return '$kind · $amount';
  }

  @override
  String soundsGroupLineUnknown(String kind, String amount) {
    return '$kind · $amount · ismeretlen fajta';
  }

  @override
  String get soundsChipAll => 'Mind';

  @override
  String get soundsChipNoise => 'Zaj';

  @override
  String get soundsNoClipsSnoring => 'Nincs több horkolásfelvétel.';

  @override
  String get soundsNoClipsCough => 'Nincs több köhögésfelvétel.';

  @override
  String get soundsNoClipsSpeech => 'Nincs több beszédfelvétel.';

  @override
  String get soundsNoClipsNoise => 'Nincs több zajfelvétel.';

  @override
  String get soundsNoneSnoring => 'Nem volt horkolás.';

  @override
  String get soundsNoneCough => 'Nem volt köhögés.';

  @override
  String get soundsNoneSpeech => 'Nem volt beszéd.';

  @override
  String get soundsNoneNoise => 'Nem volt hangos zaj.';

  @override
  String soundsSpan(String from, String to) {
    return '$from–$to';
  }

  @override
  String get soundsPageTitle => 'Éjszakai hangok';

  @override
  String get soundsDeleteFailed =>
      'Nem sikerült törölni a felvételt. Próbáld újra.';

  @override
  String get soundsNightGoneTitle => 'Ez az éjszaka eltűnt';

  @override
  String get soundsNightGoneMessage => 'Lehet, hogy törölték.';

  @override
  String get soundsBack => 'Vissza';

  @override
  String get soundsNightFailedTitle => 'Nem sikerült megnyitni az éjszakát';

  @override
  String get soundsNightFailedMessage => 'Menj vissza, és próbáld újra.';

  @override
  String soundsHeaderClips(String night, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$night · $count felvétel',
      one: '$night · $count felvétel',
    );
    return '$_temp0';
  }

  @override
  String soundsHeaderSounds(String night, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$night · $count hang',
      one: '$night · $count hang',
    );
    return '$_temp0';
  }

  @override
  String get soundsClipsOff =>
      'A „Felvételek mentése” ki van kapcsolva, így ezek a hangok nem játszhatók le.';

  @override
  String get soundsSettingsLink => 'Beállítások';

  @override
  String soundsMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Még $count hang.',
      one: 'Még $count hang.',
    );
    return '$_temp0';
  }

  @override
  String get soundsPlay => 'Lejátszás';

  @override
  String get soundsDelete => 'Törlés';

  @override
  String soundsDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hang törölve',
      one: 'Felvétel törölve',
    );
    return '$_temp0';
  }

  @override
  String get soundsUndo => 'Visszavonás';

  @override
  String soundsClipPlace(String time, int index, int total) {
    return '$time · $index / $total';
  }

  @override
  String get soundsClipNotPlayed => 'Nem sikerült lejátszani ezt a felvételt.';

  @override
  String soundsDeleteSounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hang törlése',
      one: 'Törlés',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardTitle => 'Hangok';

  @override
  String soundsCardShaded(String spans) {
    return 'Árnyékolva: ekkor szóltak a hangjaid ($spans).';
  }

  @override
  String soundsCardPlayedSpan(String from, String to) {
    return '$from – $to';
  }

  @override
  String get soundsCardAllNight =>
      'A hangjaid egész éjjel szóltak, ezért az éjszaka hangjait nem figyeltük.';

  @override
  String get soundsCardListen => 'Hallgasd meg az éjszakát';

  @override
  String get soundsCardSee => 'Az éjszaka hangjai';

  @override
  String soundsCardClips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count felvétel',
      one: '$count felvétel',
    );
    return '$_temp0';
  }

  @override
  String soundsCardSounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hang',
      one: '$count hang',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardNone => 'Nincs';

  @override
  String get soundsCardWearable =>
      'A horkolás és a beszéd hallásához indítsd az éjszakát a Ma éjjel lapon, a telefonnal az ágyon.';

  @override
  String get soundsCardQuiet =>
      'Csendes éjszaka. Nem volt horkolás, köhögés vagy beszéd.';

  @override
  String get soundsCardSnoring => 'Horkolás';

  @override
  String soundsCardCoughs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Köhögés',
      one: 'Köhögés',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardTalking => 'Beszéd';

  @override
  String soundsCardNoises(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hangos zaj',
      one: 'Hangos zaj',
    );
    return '$_temp0';
  }

  @override
  String soundsCardCount(String value, String label) {
    return '$value $label';
  }

  @override
  String get soundsActivityPause => 'Szünet';

  @override
  String get soundsActivityPlay => 'Lejátszás';

  @override
  String get soundsActivityStop => 'Leállítás';

  @override
  String get soundscapeMixSaved => 'Mix mentve.';

  @override
  String get soundscapeMixNotSaved => 'Nem sikerült menteni a mixet.';

  @override
  String get soundscapeTryAgain => 'Újra';

  @override
  String get soundscapeNotPlayed => 'Nem sikerült lejátszani a hangokat.';

  @override
  String soundscapeNotDownloadedNamed(String name) {
    return 'Nem sikerült letölteni: $name.';
  }

  @override
  String get soundscapeNotDownloaded => 'Nem sikerült letölteni a hangokat.';

  @override
  String get soundscapeGettingSounds => 'Hangok letöltése';

  @override
  String get soundscapeStopSounds => 'Hangok leállítása';

  @override
  String get soundscapePlaySounds => 'Hangok lejátszása';

  @override
  String get soundscapeSaveMix => 'Mix mentése';

  @override
  String get soundscapeAllNight => 'Egész éjjel';

  @override
  String get soundscapeTimerTitle => 'Hangok leállítása';

  @override
  String get soundscapeAllSoundsTitle => 'Összes hang';

  @override
  String get soundscapeAllSoundsMessage =>
      'Koppints egy hangra, hogy a mixedhez add.';

  @override
  String get soundscapeMixFullLead => 'A mixed megtelt.';

  @override
  String soundscapeMixFullMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count hang fér bele: vegyél ki egyet a körből, hogy újat tegyél be.',
      one:
          '$count hang fér bele: vegyél ki egyet a körből, hogy újat tegyél be.',
    );
    return '$_temp0';
  }

  @override
  String soundscapeMinutesLeft(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'még $minutes perc',
      one: 'még $minutes perc',
    );
    return '$_temp0';
  }

  @override
  String soundscapeControlLine(String title, String left) {
    return '$title · $left';
  }

  @override
  String soundscapeGetting(String title) {
    return 'Letöltés: $title';
  }

  @override
  String soundscapePause(String title) {
    return '$title szüneteltetése';
  }

  @override
  String soundscapePlay(String title) {
    return '$title lejátszása';
  }

  @override
  String get soundscapeCardTitle => 'Hangok';

  @override
  String soundscapeCardOn(String title, String timer) {
    return 'Hangok: $title, $timer';
  }

  @override
  String soundscapeCardOffLabel(String title) {
    return 'Hangok: $title, ki';
  }

  @override
  String get soundscapeCardOff => 'Ki';

  @override
  String get soundscapeCardAllNight =>
      'A hangjaid egész éjjel szólnak, ezért ma éjjel nem figyeljük a hangokat.';

  @override
  String get soundscapePageFailedTitle => 'Nem sikerült megnyitni a hangokat';

  @override
  String get soundscapePageFailedMessage =>
      'Zárd be az appot, és nyisd meg újra.';

  @override
  String get soundscapePageLabel => 'HANGOK';

  @override
  String get soundscapePlaybackChannel => 'Hangok';

  @override
  String get soundscapePlaybackTitle => 'Szólnak a hangjaid';

  @override
  String get soundscapeSaveMixTitle => 'Mix mentése';

  @override
  String get soundscapeSaveMixMessage => 'Adj nevet a mixednek.';

  @override
  String get soundscapeRenameMixTitle => 'Mix átnevezése';

  @override
  String get soundscapeRenameMixMessage => 'Adj új nevet ennek a mixnek.';

  @override
  String get soundscapeMixNameLabel => 'Név';

  @override
  String get soundscapeMixNameSave => 'Mentés';

  @override
  String get soundscapeMixRename => 'Átnevezés';

  @override
  String get soundscapeMixDelete => 'Törlés';

  @override
  String get soundscapeMixDeleted => 'Mix törölve.';

  @override
  String get soundscapeUndo => 'Visszavonás';

  @override
  String get soundscapeMixNotDeleted => 'Nem sikerült törölni a mixet.';

  @override
  String soundscapeMixesFull(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mentett mixed van. Törölj egyet, hogy újat menthess.',
      one: '$count mentett mixed van. Töröld, hogy újat menthess.',
    );
    return '$_temp0';
  }

  @override
  String get soundscapeMixOptionsHint => 'Átnevezés vagy törlés';

  @override
  String get subscriptionPlanMonthly => 'Havi';

  @override
  String get subscriptionPlanYearly => 'Éves';

  @override
  String get subscriptionPlanLifetime => 'Örökös';

  @override
  String subscriptionPerMonth(String price) {
    return '$price/hó';
  }

  @override
  String subscriptionPerYear(String price) {
    return '$price/év';
  }

  @override
  String get subscriptionTitle => 'GoodNight előfizetés';

  @override
  String get subscriptionTitleTrial => 'Próbáld ki ingyen';

  @override
  String get subscriptionSubscribe => 'Előfizetés';

  @override
  String subscriptionTryFor(String price) {
    return 'Kipróbálás $price áron';
  }

  @override
  String subscriptionTermsMonthly(String price) {
    return '$price. Havonta megújul, amíg le nem mondod.';
  }

  @override
  String subscriptionTermsYearly(String price) {
    return '$price. Évente megújul, amíg le nem mondod.';
  }

  @override
  String subscriptionTermsTrialMonthly(String trial, String price) {
    return '$trial ingyen, utána $price. Havonta megújul, amíg le nem mondod.';
  }

  @override
  String subscriptionTermsTrialYearly(String trial, String price) {
    return '$trial ingyen, utána $price. Évente megújul, amíg le nem mondod.';
  }

  @override
  String subscriptionDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nap',
      one: '$count nap',
    );
    return '$_temp0';
  }

  @override
  String subscriptionWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hét',
      one: '$count hét',
    );
    return '$_temp0';
  }

  @override
  String subscriptionMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hónap',
      one: '$count hónap',
    );
    return '$_temp0';
  }

  @override
  String subscriptionYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count év',
      one: '$count év',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTrialChip(String trial) {
    return '$trial ingyen';
  }

  @override
  String get subscriptionNoTrial => 'nincs próba';

  @override
  String get subscriptionToday => 'Ma';

  @override
  String get subscriptionTodayFree => 'Teljes hozzáférés, ingyen';

  @override
  String subscriptionDay(int day) {
    return '$day. nap';
  }

  @override
  String get subscriptionReminderLine =>
      'Két nappal a vége előtt emlékeztetünk';

  @override
  String get subscriptionCheckDate => 'Nézd meg a dátumot a Beállításokban';

  @override
  String subscriptionChargeLine(String price) {
    return 'Indul: $price, hacsak le nem mondod';
  }

  @override
  String subscriptionTodayPaid(String price) {
    return '$price, teljes hozzáférés';
  }

  @override
  String get subscriptionEveryMonth => 'Minden hónapban';

  @override
  String get subscriptionEveryYear => 'Minden évben';

  @override
  String subscriptionRenewsLine(String price) {
    return 'Megújul: $price, amíg le nem mondod';
  }

  @override
  String subscriptionNothingBefore(int day) {
    return 'Bármikor lemondhatod. A próbaidő $day. napja előtt semmit sem terhelünk.';
  }

  @override
  String get subscriptionCancelInSettings =>
      'Bármikor lemondhatod a Beállításokban.';

  @override
  String subscriptionFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count napos ingyenes próba',
      one: 'Ingyenes nap',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hetes ingyenes próba',
      one: 'Ingyenes hét',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hónapos ingyenes próba',
      one: 'Ingyenes hónap',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éves ingyenes próba',
      one: 'Ingyenes év',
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
    return '$trial ehhez a csomaghoz jár: $trialPlan. $plan csomag: ma indul, $price.';
  }

  @override
  String subscriptionWinBackElsewhere(
    String trialPlan,
    String length,
    String plan,
    String price,
  ) {
    return '$length ingyen jár ehhez a csomaghoz: $trialPlan. $plan csomag: ma indul, $price.';
  }

  @override
  String get subscriptionShieldTitle => 'Nincs terhelés';

  @override
  String subscriptionShieldLine(int day) {
    return '$day. nap előtt';
  }

  @override
  String get subscriptionShieldCancelTitle => 'Lemondás';

  @override
  String get subscriptionShieldCancelLine => 'bármikor';

  @override
  String subscriptionShieldRemind(int day, String price, int reminder) {
    return 'Ingyenes a próbaidő $day. napjáig, utána $price, ha nem mondod le. A próbaidő $reminder. napján emlékeztetünk.';
  }

  @override
  String subscriptionShieldCheckDate(int day, String price) {
    return 'Ingyenes a próbaidő $day. napjáig, utána $price, ha nem mondod le. Nézd meg a dátumot a Beállításokban.';
  }

  @override
  String subscriptionShieldFree(int day, String price) {
    return 'Ingyenes a próbaidő $day. napjáig, utána $price, ha nem mondod le.';
  }

  @override
  String subscriptionShieldMonthly(String price) {
    return 'Ma $price, utána minden hónapban, amíg le nem mondod.';
  }

  @override
  String subscriptionShieldYearly(String price) {
    return 'Ma $price, utána minden évben, amíg le nem mondod.';
  }

  @override
  String get subscriptionNothingToRestore =>
      'Nincs visszaállítható előfizetés.';

  @override
  String get subscriptionNotEntitled =>
      'A vásárlás sikerült, de még nem aktív. Próbáld a Visszaállítást.';

  @override
  String get subscriptionPending =>
      'Jóváhagyásra vár. A GoodNight a jóváhagyás után megnyílik.';

  @override
  String get subscriptionOffline =>
      'Nincs internet. Csatlakozz, és próbáld újra.';

  @override
  String get subscriptionStoreUnavailable =>
      'Ezen az eszközön nem érhetők el vásárlások.';

  @override
  String get subscriptionPlanUnavailable => 'Ez a csomag most nem érhető el.';

  @override
  String get subscriptionAlreadyOwned =>
      'Már megvan ez a csomagod. Próbáld a Visszaállítást.';

  @override
  String get subscriptionFailed => 'Valami hiba történt. Próbáld újra.';

  @override
  String get subscriptionFinishFailed =>
      'Nem sikerült befejezni. Próbáld újra.';

  @override
  String get subscriptionTryAgain => 'Újra';

  @override
  String get subscriptionLastStep => 'Utolsó lépés';

  @override
  String get subscriptionLoadFailedTitle =>
      'Nem sikerült betölteni a csomagokat';

  @override
  String get subscriptionLoadFailedMessage =>
      'Ellenőrizd a kapcsolatot, és próbáld újra.';

  @override
  String get subscriptionRestore => 'Visszaállítás';

  @override
  String get subscriptionRestoring => 'Visszaállítás…';

  @override
  String get subscriptionTerms => 'Feltételek';

  @override
  String get subscriptionPrivacy => 'Adatvédelem';

  @override
  String get subscriptionReminderChannel => 'Ingyenes időszak emlékeztető';

  @override
  String get subscriptionReminderChannelInfo =>
      'Egy jelzés két nappal az ingyenes időszak vége előtt.';

  @override
  String get subscriptionReminderTitle =>
      'Két nap múlva lejár az ingyenes időszakod';

  @override
  String get subscriptionReminderBody =>
      'Ha ma lemondod, semmit sem terhelünk.';

  @override
  String subscriptionRowTitle(String plan) {
    return 'GoodNight $plan';
  }

  @override
  String subscriptionEnds(String date) {
    return 'Lejár: $date';
  }

  @override
  String subscriptionFreeUntil(String date) {
    return 'Ingyenes eddig: $date';
  }

  @override
  String subscriptionFreeUntilThen(String date, String price) {
    return 'Ingyenes eddig: $date, utána $price';
  }

  @override
  String subscriptionRenews(String date) {
    return 'Megújul: $date';
  }

  @override
  String subscriptionRenewsAt(String date, String price) {
    return 'Megújul: $date, $price';
  }

  @override
  String get subscriptionBillingIssue =>
      'Az áruház nem tudta levonni az utolsó díjat. Frissítsd az Előfizetés kezelése alatt.';

  @override
  String get subscriptionManageFailed =>
      'Nem sikerült megnyitni az áruház előfizetéseit.';

  @override
  String get subscriptionSection => 'Előfizetés';

  @override
  String get subscriptionManage => 'Előfizetés kezelése';

  @override
  String get subscriptionDeleteTitle => 'Aktív előfizetésed van';

  @override
  String get subscriptionDeleteMessage =>
      'A fiók törlése nem mondja le. Az áruház addig számláz, amíg ott le nem mondod.';

  @override
  String get subscriptionDeleteContinue => 'Tovább a törléshez';

  @override
  String subscriptionStartFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ingyenes nap indítása',
      one: 'Ingyenes nap indítása',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ingyenes hét indítása',
      one: 'Ingyenes hét indítása',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ingyenes hónap indítása',
      one: 'Ingyenes hónap indítása',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ingyenes év indítása',
      one: 'Ingyenes év indítása',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Teljes hozzáférés, $count napig ingyen',
      one: 'Teljes hozzáférés, egy napig ingyen',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Teljes hozzáférés, $count hétig ingyen',
      one: 'Teljes hozzáférés, egy hétig ingyen',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Teljes hozzáférés, $count hónapig ingyen',
      one: 'Teljes hozzáférés, egy hónapig ingyen',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Teljes hozzáférés, $count évig ingyen',
      one: 'Teljes hozzáférés, egy évig ingyen',
    );
    return '$_temp0';
  }

  @override
  String subscriptionWinBackChip(String length) {
    return 'Üdv újra · $length ingyen';
  }

  @override
  String subscriptionNothingBeforeDate(String date) {
    return 'Bármikor lemondhatod. $date előtt semmit sem terhelünk.';
  }

  @override
  String subscriptionShieldLineDate(String date) {
    return '$date előtt';
  }

  @override
  String subscriptionShieldRemindDate(
    String date,
    String price,
    String reminder,
  ) {
    return 'Ingyenes eddig: $date, utána $price, ha nem mondod le. $reminder napján emlékeztetünk.';
  }

  @override
  String subscriptionShieldCheckSettingsDate(String date, String price) {
    return 'Ingyenes eddig: $date, utána $price, ha nem mondod le. Nézd meg a dátumot a Beállításokban.';
  }

  @override
  String subscriptionShieldFreeDate(String date, String price) {
    return 'Ingyenes eddig: $date, utána $price, ha nem mondod le.';
  }

  @override
  String sunUpSince(String time) {
    return 'A nap $time óta fent van.';
  }

  @override
  String sunUpSinceAbout(String time) {
    return 'A nap nagyjából $time óta fent van.';
  }

  @override
  String sunSunriseAt(String time) {
    return 'Napkelte: $time.';
  }

  @override
  String sunSunriseAtAbout(String time) {
    return 'Napkelte: kb. $time.';
  }

  @override
  String get sunDaylightNow =>
      'Tíz perc nappali fény most segít ma éjjel aludni.';

  @override
  String get sunDaylightSoon =>
      'Tíz perc nappali fény röviddel utána segít ma éjjel aludni.';

  @override
  String get sunSection => 'Nap és égbolt';

  @override
  String get sunEstimated => 'A napkelte és napnyugta becsült.';

  @override
  String get sunAllowLocationMessage =>
      'Engedélyezd a helymeghatározást a saját napkeltédhez és napnyugtádhoz.';

  @override
  String get sunAllowLocation => 'Helymeghatározás engedélyezése';

  @override
  String get sunTimes => 'Napkelte és napnyugta';

  @override
  String get sunNotKnownYet => 'Még nem ismert';

  @override
  String get sunUpAllDay => 'Egész nap fent a nap';

  @override
  String get sunDownAllDay => 'Egész nap lent a nap';

  @override
  String sunAllDayFromTimeZone(String times) {
    return '$times, az időzónád alapján';
  }

  @override
  String sunTimesFromTimeZone(String sunrise, String sunset) {
    return 'Kb. $sunrise és $sunset, az időzónád alapján';
  }

  @override
  String get sunFromLocation => 'A helyed alapján';

  @override
  String sunTimesValue(String sunrise, String sunset) {
    return '$sunrise · $sunset';
  }

  @override
  String get tonightGoodMorning => 'Jó reggelt';

  @override
  String get tonightGoodAfternoon => 'Jó napot';

  @override
  String get tonightGoodEvening => 'Jó estét';

  @override
  String get tonightCheckIn => 'Hogy aludtál?';

  @override
  String get tonightSeeNight => 'Az éjszakám';

  @override
  String get tonightStartSleep => 'Alvás indítása';

  @override
  String tonightSourceAppleWatch(String source) {
    return 'Apple Watch · forrás: $source';
  }

  @override
  String tonightSourceWatch(String source) {
    return 'Az órád · forrás: $source';
  }

  @override
  String get tonightTitle => 'Ma éjjel';

  @override
  String tonightLastNightScore(int score) {
    return 'Múlt éjjel $score';
  }

  @override
  String get tonightAllowMicrophone => 'Engedélyezd a mikrofont';

  @override
  String tonightNoPhoneWatch(String link) {
    return 'Az éjszakáid az órádról jönnek. $link, hogy a telefon is mérjen.';
  }

  @override
  String tonightNoPhoneJournal(String link) {
    return 'Az éjszakáid a Naplóból jönnek. $link, hogy a telefon mérjen.';
  }

  @override
  String get tonightLastNight => 'Múlt éjjel';

  @override
  String tonightTimeRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get tonightAsleep => 'alvás';

  @override
  String get tonightInBed => 'ágyban';

  @override
  String get tonightToFallAsleep => 'elalvás';

  @override
  String get tonightEstimated => 'A telefon becslése';

  @override
  String get tonightTargetsSaveFailed =>
      'Nem sikerült menteni az alváscéljaidat.';

  @override
  String get tonightBedSheetTitle => 'Lefekvés';

  @override
  String tonightBedOutOfRange(String earliest, String latest) {
    return 'A lefekvésnek $earliest és $latest között kell lennie.';
  }

  @override
  String get tonightSave => 'Mentés';

  @override
  String get trackedNightWakeUpBy => 'Ébredés eddig';

  @override
  String trackedNightWakeUpByTime(String time) {
    return 'Ébredés $time-ig';
  }

  @override
  String get trackedNightAlarmOff => 'Ki';

  @override
  String get trackedNightAlarmTonight => 'Ébresztő ma éjjel';

  @override
  String get trackedNightWindowOff => 'Ki';

  @override
  String trackedNightAlarmTooLate(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Legfeljebb $hours órával az indítás után szólhat.',
      one: 'Legfeljebb $hours órával az indítás után szólhat.',
    );
    return '$_temp0';
  }

  @override
  String trackedNightSmartWindow(String from, String wake) {
    return '$from és $wake között, a legkönnyebb pillanatodban.';
  }

  @override
  String get trackedNightAlarmNotificationsOff =>
      'Az értesítések ki vannak kapcsolva: Szundi és Leállítás csak az appban.';

  @override
  String get trackedNightNoAlarmTonight =>
      'Ma éjjel nincs ébresztő. Reggel magad fejezd be az éjszakát.';

  @override
  String get trackedNightWakeSheetMessage =>
      'Az okos ébresztés szólhat korábban, később soha.';

  @override
  String trackedNightWakeTooLate(int hours, String latest) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other:
          'Legfeljebb $hours órával az indítás után szólhat. Most legkésőbb $latest.',
      one:
          'Legfeljebb $hours órával az indítás után szólhat. Most legkésőbb $latest.',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightSave => 'Mentés';

  @override
  String get trackedNightCheckInOpenFailedTitle =>
      'Nem sikerült megnyitni az éjszakát';

  @override
  String get trackedNightCheckInOpenFailedMessage =>
      'Menj vissza, és próbáld újra.';

  @override
  String get trackedNightBack => 'Vissza';

  @override
  String get trackedNightFinishFailed =>
      'Nem sikerült befejezni az éjszakát. Próbáld újra.';

  @override
  String get trackedNightFinishFailedLater =>
      'Nem sikerült befejezni az éjszakát. Próbáld újra, vagy menj vissza: a GoodNight következő megnyitásakor befejeződik.';

  @override
  String get trackedNightBackToTonight => 'Vissza: Ma éjjel';

  @override
  String get trackedNightGoodMorning => 'Jó reggelt';

  @override
  String get trackedNightHowDoYouFeel => 'Hogy érzed magad?';

  @override
  String trackedNightCheckInNight(String night, String start, String end) {
    return '$night · $start – $end';
  }

  @override
  String get trackedNightNoteLabel => 'Jegyzet';

  @override
  String get trackedNightNoteHint => 'Bármi az éjszakáról? (nem kötelező)';

  @override
  String get trackedNightSeeMyNight => 'Az éjszakám';

  @override
  String get trackedNightTagsTonight => 'Ma éjjel';

  @override
  String trackedNightTagsHealthSource(String store) {
    return 'Az edzések és a lépések innen jönnek: $store.';
  }

  @override
  String get trackedNightTagsTitle => 'Címkék';

  @override
  String get trackedNightTagsEdit => 'Szerkesztés';

  @override
  String get trackedNightTagsNone => 'Ehhez az éjszakához nincs címke.';

  @override
  String trackedNightWorkoutAt(String time) {
    return 'Edzés $time';
  }

  @override
  String trackedNightWorkoutFrom(String time, String store) {
    return 'Edzés $time, forrás: $store.';
  }

  @override
  String get trackedNightDone => 'Kész';

  @override
  String get trackedNightDeleteFailed =>
      'Nem sikerült törölni az éjszakát. Próbáld újra.';

  @override
  String get trackedNightAnswerSaveFailed =>
      'Nem sikerült menteni a válaszodat. Próbáld újra.';

  @override
  String get trackedNightTagsSaveFailed =>
      'Nem sikerült menteni a címkéket. Próbáld újra.';

  @override
  String get trackedNightGoneTitle => 'Ez az éjszaka eltűnt';

  @override
  String get trackedNightGoneMessage => 'Lehet, hogy törölték.';

  @override
  String trackedNightStoppedPartial(String time) {
    return 'Leállt: $time · részleges éjszaka';
  }

  @override
  String get trackedNightWhy => 'Miért';

  @override
  String get trackedNightSources => 'Források';

  @override
  String get trackedNightHowWeMeasure => 'Így mérünk';

  @override
  String trackedNightInterruptedBanner(String time) {
    return 'A GoodNight leállt ekkor: $time, így az éjszaka többi részét nem mérte. Ennyit sikerült rögzíteni.';
  }

  @override
  String get trackedNightNoMovementTitle => 'Nem érzett mozgást';

  @override
  String get trackedNightNoMovementMessage =>
      'Ma éjjel tedd a telefont a matracra, a párnád mellé, képernyővel lefelé.';

  @override
  String get trackedNightStages => 'Fázisok';

  @override
  String trackedNightMeasuredSpan(String start, String end) {
    return '$start – $end mérve';
  }

  @override
  String trackedNightInBed(String duration) {
    return '$duration ágyban';
  }

  @override
  String get trackedNightFeltAwful => 'Szörnyen érezted magad';

  @override
  String get trackedNightFeltPoor => 'Rosszul érezted magad';

  @override
  String get trackedNightFeltOkay => 'Elég jól érezted magad';

  @override
  String get trackedNightFeltGood => 'Jól érezted magad';

  @override
  String get trackedNightFeltGreat => 'Remekül érezted magad';

  @override
  String get trackedNightDeleteNight => 'Éjszaka törlése';

  @override
  String trackedNightAsleepUntil(String time) {
    return 'Alvás $time-ig';
  }

  @override
  String get trackedNightTimeAsleep => 'Alvásidő';

  @override
  String get trackedNightFellAsleepIn => 'Elalvás';

  @override
  String get trackedNightNotRecorded => 'Nincs rögzítve';

  @override
  String get trackedNightNeverSettled => 'Nem aludtál el';

  @override
  String get trackedNightEfficiency => 'Hatékonyság';

  @override
  String trackedNightEfficiencyValue(int percent) {
    return '$percent%';
  }

  @override
  String get trackedNightWokeUp => 'Felébredések';

  @override
  String trackedNightAwakenings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count alkalom',
      one: '$count alkalom',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightLowestHeartRate => 'Legalacsonyabb pulzus';

  @override
  String trackedNightHeartRateValue(int rate) {
    return '$rate bpm';
  }

  @override
  String get trackedNightHeartRateVariability => 'Szívritmus-variabilitás';

  @override
  String trackedNightHrvValue(int milliseconds) {
    return '$milliseconds ms';
  }

  @override
  String get trackedNightHowWeMeasureMessage => 'A telefon fázisai becslések.';

  @override
  String get trackedNightGotIt => 'Értem';

  @override
  String get trackedNightMovementTitle => 'Mozgás';

  @override
  String get trackedNightMovementBody =>
      'A matracon a telefon érzi, ha forgolódsz. A hosszú nyugodt szakaszok könnyű vagy mély alvásnak számítanak.';

  @override
  String get trackedNightSoundTitle => 'Hang';

  @override
  String get trackedNightSoundBody =>
      'A mikrofon hallja, milyen hangos a szoba.';

  @override
  String get trackedNightEstimateTitle => 'Becslés, nem diagnózis';

  @override
  String get trackedNightEstimateBody =>
      'A telefon nem látja a REM-alvást. Egy pulzusmérős óra pontosabban mér.';

  @override
  String trackedNightSourcesMessage(String watch, String store) {
    return 'Ezt az éjszakát ez mérte: $watch. A GoodNight innen olvasta be: $store.';
  }

  @override
  String trackedNightSourcesStages(String watch) {
    return 'Forrás: $watch, amely a pulzusod alapján mér.';
  }

  @override
  String trackedNightSourcesTimesOnly(String watch) {
    return '$watch: csak az alvásod időpontjai, fázisok nélkül.';
  }

  @override
  String get trackedNightSourcesHeartRateTitle => 'Pulzus';

  @override
  String trackedNightSourcesHeartRate(String watch, String store) {
    return 'Forrás: $watch, beolvasva innen: $store.';
  }

  @override
  String get trackedNightSourcesSoundsTitle => 'Hangok';

  @override
  String get trackedNightSourcesSoundsPhone => 'Az ágyadon fekvő telefonról.';

  @override
  String get trackedNightSourcesSoundsNone =>
      'A horkolás és a beszéd hallásához indítsd az éjszakát a Ma éjjel lapon, a telefonnal az ágyon.';

  @override
  String get trackedNightSourcePhoneLowSignal =>
      'Telefon · csak időpontok, fázisok nélkül';

  @override
  String get trackedNightSourcePhoneTimes => 'Telefon · csak időpontok';

  @override
  String get trackedNightSourcePhoneStages => 'Telefon · becsült fázisok';

  @override
  String get trackedNightSourceManual => 'Kézi · csak időpontok';

  @override
  String trackedNightSourceHealthTimes(String store) {
    return '$store · csak időpontok';
  }

  @override
  String trackedNightSourceWatch(String watch, String store) {
    return '$watch · forrás: $store';
  }

  @override
  String trackedNightSourceWatchTimes(String watch, String store) {
    return '$watch · forrás: $store · csak időpontok';
  }

  @override
  String trackedNightTitle(String weekday) {
    return 'A $weekday éjszakád';
  }

  @override
  String trackedNightOlderTitle(String weekday, String date) {
    return '$date, $weekday';
  }

  @override
  String get trackedNightScorePartial => 'Részleges';

  @override
  String get trackedNightScorePoor => 'Gyenge';

  @override
  String get trackedNightScoreFair => 'Közepes';

  @override
  String get trackedNightScoreGood => 'Jó';

  @override
  String get trackedNightScoreGreat => 'Remek';

  @override
  String get trackedNightScoreTooShort => 'Túl rövid';

  @override
  String get trackedNightMicrophoneDenied =>
      'Az éjszaka méréséhez kapcsold be a mikrofont a Beállításokban.';

  @override
  String get trackedNightAlarmUnsupported =>
      'Ez a telefon nem tudja beállítani az ébresztőt. Ma éjjel kapcsold ki.';

  @override
  String get trackedNightStartFailed =>
      'Nem sikerült elindítani az éjszakát. Próbáld újra.';

  @override
  String get trackedNightNotificationsOffTitle =>
      'Az értesítések ki vannak kapcsolva';

  @override
  String get trackedNightNotificationsOffMessage =>
      'Az ébresztő így is szól, de a zárolt telefonon nem lesz Szundi vagy Leállítás. Kapcsold be őket, hogy a zárolási képernyőről leállíthasd.';

  @override
  String get trackedNightTurnOn => 'Bekapcsolás';

  @override
  String get trackedNightStartAnyway => 'Indítás így is';

  @override
  String get trackedNightSetupTitle => 'Elalvás előtt';

  @override
  String get trackedNightPlacementTitle => 'Telefon a matracon';

  @override
  String get trackedNightPlacementMessage =>
      'A párnád mellett, képernyővel lefelé. Érzi, ha mozogsz, és hallja a szobát.';

  @override
  String get trackedNightCharging => 'Töltődik. Készen állsz az éjszakára.';

  @override
  String get trackedNightPlugInTitle => 'Csatlakoztasd a töltőt';

  @override
  String get trackedNightPlugInMessage =>
      'Az egész éjszakás mérés sok akkut fogyaszt.';

  @override
  String get trackedNightStart => 'Indítás';

  @override
  String get trackedNightShortTitle => 'Rövid volt';

  @override
  String trackedNightShortMessage(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes perc túl rövid egy éjszaka méréséhez. Elveted?',
      one: '$minutes perc túl rövid egy éjszaka méréséhez. Elveted?',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightDiscard => 'Elvetés';

  @override
  String get trackedNightKeepIt => 'Megtartom';

  @override
  String get trackedNightDiscardFailed => 'Nem sikerült elvetni az éjszakát.';

  @override
  String trackedNightNotKept(String day) {
    return 'Nem tartottuk meg, már van éjszakád ezen a napon: $day';
  }

  @override
  String get trackedNightNoAlarm => 'Nincs ébresztő';

  @override
  String trackedNightSmartFrom(String time) {
    return 'Okos: $time órától';
  }

  @override
  String trackedNightRingsAgainAt(String time) {
    return 'Újra szól: $time';
  }

  @override
  String trackedNightWakeUpByRangAt(String wake, String rang) {
    return 'Ébredés $wake-ig · szólt: $rang';
  }

  @override
  String trackedNightRangAt(String time) {
    return 'szólt: $time';
  }

  @override
  String get trackedNightSnoozed => 'Szundi';

  @override
  String trackedNightSnooze(String duration) {
    return 'Szundi $duration';
  }

  @override
  String get trackedNightNoSnoozesLeft => 'Nincs több szundi';

  @override
  String get trackedNightHoldToStop => 'Tartsd a leállításhoz';
}
