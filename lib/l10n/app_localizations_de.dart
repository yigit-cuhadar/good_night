// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get accountDeleteRemovesData => 'Deine Daten in der App';

  @override
  String accountDeleteRemovesSignIn(String email) {
    return 'Deine Anmeldung ($email)';
  }

  @override
  String get accountDeleteSubscriptionNote =>
      'Dein Abo wird dadurch nicht gekündigt: Die Abrechnung läuft über deinen App Store weiter, bis du es dort kündigst.';

  @override
  String get accountDeleteTitle => 'Account löschen';

  @override
  String get accountDeleteGuestTitle => 'Meine Daten löschen';

  @override
  String get accountDeleteIntro =>
      'Dadurch wird sofort und endgültig von unseren Servern gelöscht:';

  @override
  String get accountDeleteAfter =>
      'Du wirst abgemeldet. Das kann nicht rückgängig gemacht werden.';

  @override
  String get accountDeleteAlmostDone =>
      'Fast geschafft: Deine Daten sind gelöscht, deine Anmeldung aber noch nicht. Versuch es erneut, um abzuschließen.';

  @override
  String get accountDeleteFinish => 'Erneut versuchen';

  @override
  String get accountDeleteConfirmTitle => 'Alles löschen?';

  @override
  String get accountDeleteConfirmBody => 'Deine Daten sind dann für immer weg.';

  @override
  String get accountDeleteConfirmAppleBody =>
      'Deine Daten sind dann für immer weg. Melde dich zur Bestätigung mit Apple an.';

  @override
  String get accountDeleteConfirm => 'Löschen';

  @override
  String get accountDeleteSignInTitle => 'Bestätige, dass du es bist';

  @override
  String get accountDeletePasswordBody =>
      'Gib dein Passwort ein, um deinen Account zu löschen.';

  @override
  String get accountDeleteSignInBody =>
      'Melde dich erneut an, um deinen Account zu löschen.';

  @override
  String get accountDeleteSignInGoogleBody =>
      'Melde dich erneut mit Google an, um deinen Account zu löschen.';

  @override
  String get accountDeleteSignInAppleBody =>
      'Melde dich erneut mit Apple an, um deinen Account zu löschen.';

  @override
  String get accountDeleteSignInOr => 'oder';

  @override
  String get accountDeleteUnavailable =>
      'Das Löschen von Accounts ist noch nicht verfügbar, daher wurde nichts gelöscht.';

  @override
  String get accountDeleteOffline =>
      'Du bist offline, daher wurde nichts gelöscht. Verbinde dich mit dem Internet und versuch es erneut.';

  @override
  String get accountDeletePasswordWrong => 'Das Passwort ist falsch';

  @override
  String get accountDeleteOtherAccount =>
      'Das ist ein anderer Account. Melde dich mit dem an, den du hier verwendest.';

  @override
  String get accountDeleteTooManyRequests =>
      'Zu viele Versuche. Versuch es später erneut';

  @override
  String get accountDeleteFailed =>
      'Deine Daten konnten nicht gelöscht werden. Versuch es erneut';

  @override
  String get accountPrivacyTitle => 'Datenschutz';

  @override
  String get accountPrivacyShareUsage => 'Nutzungsdaten teilen';

  @override
  String get accountPrivacyShareUsageInfo =>
      'Nutzung, Absturzberichte und Ergebnisse der Nächte';

  @override
  String get accountPrivacyPolicy => 'Datenschutzerklärung';

  @override
  String get accountPrivacySaveFailed =>
      'Deine Auswahl konnte nicht gespeichert werden. Versuch es erneut';

  @override
  String get accountDeleteAlmostDoneTitle => 'Fast geschafft';

  @override
  String get accountDeleteAlmostDoneBody =>
      'deine Daten sind gelöscht, deine Anmeldung aber noch nicht. Versuch es erneut, um abzuschließen.';

  @override
  String get accountKeepNightsTitle => 'Behalte deine Nächte';

  @override
  String get accountKeepNightsMessage =>
      'Mit einem Account bleiben deine Nächte erhalten, wenn du das Handy wechselst.';

  @override
  String get accountDeletedTitle => 'Account gelöscht';

  @override
  String get accountDeletedMessage =>
      'Deine Nächte sind von diesem Handy und von unserem Server entfernt.';

  @override
  String get accountDeletedStartAgain => 'Neu beginnen';

  @override
  String get accountSettingsTitle => 'Einstellungen';

  @override
  String get accountSettingsAccount => 'Account';

  @override
  String get accountSettingsHelp => 'Hilfe';

  @override
  String get accountSettingsHelpFeedback => 'Hilfe und Feedback';

  @override
  String get accountSettingsDataPrivacy => 'Daten und Datenschutz';

  @override
  String get accountCreate => 'Account erstellen';

  @override
  String get accountCreateInfo =>
      'Behalte deine Nächte, wenn du das Handy wechselst';

  @override
  String get accountSignIn => 'Anmelden';

  @override
  String get accountSignedIn => 'Angemeldet';

  @override
  String get accountSignOut => 'Abmelden';

  @override
  String get accountMethodEmail => 'E-Mail';

  @override
  String get accountShareAnalytics => 'Nutzungsanalysen teilen';

  @override
  String get accountShareAnalyticsInfoAppleHealth =>
      'Nie Werte aus Apple Health oder Aufnahmen';

  @override
  String get accountShareAnalyticsInfoHealthConnect =>
      'Nie Werte aus Health Connect oder Aufnahmen';

  @override
  String get alarmNotificationTitle => 'Guten Morgen';

  @override
  String get alarmNotificationSnooze => 'Schlummern';

  @override
  String get alarmNotificationStop => 'Stopp';

  @override
  String get alarmChannel => 'Wecker';

  @override
  String get alarmSettingsUnreadable =>
      'Die Weckereinstellungen konnten nicht gelesen werden. Es werden die Standardwerte angezeigt.';

  @override
  String get alarmSettingsNotSaved =>
      'Die Weckereinstellungen konnten nicht gespeichert werden.';

  @override
  String get alarmSection => 'Wecker';

  @override
  String get alarmNotificationsOffLead => 'Mitteilungen sind aus:';

  @override
  String get alarmNotificationsOffMessage =>
      'Schlummern und Stopp nur in der App.';

  @override
  String get alarmTurnOn => 'Einschalten';

  @override
  String get alarmSmartWindow => 'Smartes Zeitfenster';

  @override
  String get alarmSmartWindowOff => 'Klingelt zu deiner Weckzeit';

  @override
  String get alarmSmartWindowOn => 'Wo die Nachtvorbereitung beginnt';

  @override
  String get alarmSmartWindowMessage =>
      'Die Nachtvorbereitung beginnt jede Nacht hier.';

  @override
  String get alarmSnooze => 'Schlummern';

  @override
  String get alarmSnoozeMessage =>
      'Wie lange es dauert, bis er wieder klingelt.';

  @override
  String get alarmSnoozeLimit => 'Schlummer-Limit';

  @override
  String get alarmSnoozeLimitMessage =>
      'Nach dem letzten Schlummern bietet der Wecker nur noch Stopp an.';

  @override
  String get alarmOff => 'Aus';

  @override
  String get alarmNoLimit => 'Kein Limit';

  @override
  String alarmSnoozes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count-mal Schlummern',
      one: '1-mal Schlummern',
    );
    return '$_temp0';
  }

  @override
  String get announcementsChannelName => 'Neues von GoodNight';

  @override
  String get announcementsChannelDescription =>
      'Neue Klänge, Funktionen und Tipps.';

  @override
  String get appTitle => 'GoodNight';

  @override
  String get appStartFailedTitle => 'Start fehlgeschlagen';

  @override
  String get appStartFailedMessage =>
      'Prüf deine Verbindung und versuch es erneut.';

  @override
  String get appTryAgain => 'Erneut versuchen';

  @override
  String get authSignIn => 'Anmelden';

  @override
  String get authSignUp => 'Account erstellen';

  @override
  String get authSignInWithEmail => 'Mit E-Mail anmelden';

  @override
  String get authEmail => 'E-Mail';

  @override
  String get authPassword => 'Passwort';

  @override
  String get authForgotPassword => 'Passwort vergessen?';

  @override
  String get authSwitchToSignUp => 'Noch keinen Account? Erstell einen';

  @override
  String get authSwitchToSignIn => 'Schon einen Account? Anmelden';

  @override
  String get authContinueWithGoogle => 'Weiter mit Google';

  @override
  String get authContinueWithApple => 'Weiter mit Apple';

  @override
  String get authUseEmail => 'Stattdessen E-Mail verwenden';

  @override
  String get authOtherOptions => 'Weitere Optionen';

  @override
  String get authContinueAsGuest => 'Als Gast fortfahren';

  @override
  String get authSigningIn => 'Anmeldung läuft …';

  @override
  String authTerms(String terms, String privacy) {
    return 'Wenn du fortfährst, stimmst du den $terms und der $privacy zu.';
  }

  @override
  String get authTermsLink => 'Nutzungsbedingungen';

  @override
  String get authPrivacyLink => 'Datenschutzerklärung';

  @override
  String get authInvalidEmail => 'Gib eine gültige E-Mail-Adresse ein';

  @override
  String get authShortPassword => 'Mindestens 6 Zeichen verwenden';

  @override
  String get authResetSent => 'E-Mail zum Zurücksetzen des Passworts gesendet';

  @override
  String get authSignInFailed =>
      'Die Anmeldung wurde nicht abgeschlossen. Versuch es erneut.';

  @override
  String get authLinkFailed => 'Anmeldung fehlgeschlagen. Versuch es erneut.';

  @override
  String get authNotNow => 'Nicht jetzt';

  @override
  String get authReplaceGuestTitle => 'Deinen bestehenden Account verwenden?';

  @override
  String get authReplaceGuestBody =>
      'Deine Nächte auf diesem Handy bleiben erhalten. Ab jetzt gelten die Einstellungen des Accounts.';

  @override
  String get authReplaceGuestConfirm => 'Bestehenden Account verwenden';

  @override
  String get authVerifyEmailTitle => 'Prüf deine E-Mails';

  @override
  String get authVerifyEmailBody =>
      'Tippe auf den Link, den wir dir gesendet haben, um deinen Account fertig zu erstellen. Sobald er bestätigt ist, geht es weiter.';

  @override
  String get authSentTo => 'Gesendet an';

  @override
  String get authWaitingForVerification => 'Warte auf Bestätigung …';

  @override
  String get authResendEmail => 'E-Mail erneut senden';

  @override
  String authResendIn(String seconds) {
    return 'Erneut senden in $seconds s';
  }

  @override
  String get authEmailSent => 'E-Mail gesendet';

  @override
  String get authUseAnotherAccount => 'Andere E-Mail verwenden';

  @override
  String get authChangeEmailTitle => 'E-Mail ändern';

  @override
  String get authChangeEmailBody =>
      'Wir senden dir einen neuen Link. Deine Daten bleiben bei diesem Account.';

  @override
  String get authNewEmail => 'Neue E-Mail';

  @override
  String get authSendLink => 'Link senden';

  @override
  String get authSignOutInstead => 'Stattdessen abmelden';

  @override
  String get authVerificationFailed =>
      'Etwas ist schiefgelaufen. Versuch es erneut.';

  @override
  String get authTooManyEmails =>
      'Warte eine Minute, bevor du eine weitere E-Mail sendest.';

  @override
  String get authErrorWrongCredentials => 'E-Mail oder Passwort ist falsch';

  @override
  String get authErrorEmailInUse => 'Diese E-Mail ist bereits registriert';

  @override
  String get authErrorWeakPassword => 'Das Passwort ist zu schwach';

  @override
  String get authErrorInvalidEmail => 'Die E-Mail-Adresse ist ungültig';

  @override
  String get authErrorRecentLogin => 'Melde dich erneut an, um fortzufahren';

  @override
  String get authErrorSignIn => 'Anmeldung fehlgeschlagen. Versuch es erneut';

  @override
  String get authErrorGeneric => 'Etwas ist schiefgelaufen. Versuch es erneut';

  @override
  String get authSignInWithApple => 'Mit Apple anmelden';

  @override
  String get authEmailHint => 'du@beispiel.de';

  @override
  String get authPasswordHint => 'Mindestens 6 Zeichen';

  @override
  String get authOrWithEmail => 'oder mit E-Mail';

  @override
  String get backupNotYet => 'Noch nicht gesichert';

  @override
  String get backupJustNow => 'Gesichert · gerade eben';

  @override
  String backupMinutesAgo(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Gesichert · vor $minutes Min.',
      one: 'Gesichert · vor 1 Min.',
    );
    return '$_temp0';
  }

  @override
  String backupHoursAgo(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Gesichert · vor $hours Std.',
      one: 'Gesichert · vor 1 Std.',
    );
    return '$_temp0';
  }

  @override
  String get backupYesterday => 'Gesichert · gestern';

  @override
  String backupDaysAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Gesichert · vor $days Tagen',
      one: 'Gesichert · vor 1 Tag',
    );
    return '$_temp0';
  }

  @override
  String get backupExport => 'Meine Nächte exportieren';

  @override
  String get backupExportInfo =>
      'Die Zusammenfassung jeder Nacht, als CSV und JSON';

  @override
  String get backupDeleteAll => 'Alle Nächte löschen';

  @override
  String get backupDeleteAllTitle => 'Alle Nächte löschen?';

  @override
  String get backupDeleteAllMessage =>
      'Jede Nacht, jeder Clip und jeder Eintrag wird gelöscht, auf diesem Handy und auf unserem Server. Dein Account und deine Einstellungen bleiben.';

  @override
  String get backupDeleteAllFailed =>
      'Die Nächte konnten nicht gelöscht werden. Versuch es erneut.';

  @override
  String get backupExportFailed =>
      'Deine Nächte konnten nicht exportiert werden. Versuch es erneut.';

  @override
  String get backupDeletedAll => 'Alle Nächte gelöscht';

  @override
  String get captureNotificationChannel => 'Nacht';

  @override
  String get captureNotificationTitle => 'Deine Nacht wird aufgezeichnet';

  @override
  String get captureMicrophoneOff => 'Das Mikrofon ist aus.';

  @override
  String get captureMicrophoneOffMessage =>
      'Ohne Mikrofon kann die Nacht nicht gemessen werden.';

  @override
  String get captureAllowMicrophone => 'Mikrofon erlauben';

  @override
  String get commonCancel => 'Abbrechen';

  @override
  String get commonRetry => 'Wiederholen';

  @override
  String get coreStageAwake => 'Wach';

  @override
  String get coreStageRem => 'REM';

  @override
  String get coreStageLight => 'Leicht';

  @override
  String get coreStageDeep => 'Tief';

  @override
  String coreStageDuration(String stage, String duration) {
    return '$stage $duration';
  }

  @override
  String coreStagesLabel(String summary) {
    return 'Schlafphasen: $summary';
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
  String get coreSoundSnoring => 'Schnarchen';

  @override
  String get coreSoundCough => 'Husten';

  @override
  String get coreSoundTalking => 'Sprechen';

  @override
  String get coreSoundNoise => 'Geräusch';

  @override
  String coreSoundHeard(String sound) {
    return '$sound, gehört';
  }

  @override
  String get coreBed => 'Bett';

  @override
  String get coreWake => 'Wecken';

  @override
  String coreNightTime(String name, String time) {
    return '$name $time';
  }

  @override
  String coreNightTimeNote(String name, String time, String note) {
    return '$name $time, $note';
  }

  @override
  String get coreHoldLabel => 'Halten, um die Nacht zu beenden';

  @override
  String get coreHoldHint => 'Halten zum Beenden';

  @override
  String get coreHoldDone => 'Guten Morgen';

  @override
  String get coreHoldKeep => 'Weiter halten …';

  @override
  String get coreClipDelete => 'Löschen';

  @override
  String coreClipPlayed(String position, String length) {
    return '$position von $length abgespielt';
  }

  @override
  String get coreClipPrevious => 'Vorheriger Clip';

  @override
  String get coreClipNext => 'Nächster Clip';

  @override
  String get corePause => 'Pause';

  @override
  String get corePlay => 'Abspielen';

  @override
  String get coreClose => 'Schließen';

  @override
  String get coreBack => 'Zurück';

  @override
  String get coreSettings => 'Einstellungen';

  @override
  String get coreTurnOn => 'Einschalten';

  @override
  String get corePlacementLabel =>
      'Das Handy auf der Matratze neben dem Kissen, mit dem Display nach unten';

  @override
  String get coreTabTonight => 'Heute Nacht';

  @override
  String get coreTabJournal => 'Tagebuch';

  @override
  String get coreTabInsights => 'Einblicke';

  @override
  String get coreTabSounds => 'Klänge';

  @override
  String get coreScoreNone => 'Kein Score.';

  @override
  String coreScoreNoneReason(String reason) {
    return 'Kein Score. $reason';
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
  String get coreSounds => 'Geräusche';

  @override
  String get coreSoundsNone => 'Geräusche: keine';

  @override
  String coreSoundsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Geräusche: $count in der Nacht',
      one: 'Geräusche: 1 in der Nacht',
    );
    return '$_temp0';
  }

  @override
  String get corePlayMusic => 'Musik abspielen';

  @override
  String get coreMuteMusic => 'Musik stummschalten';

  @override
  String coreProgressSteps(int done, int steps) {
    return '$done von $steps';
  }

  @override
  String get coreMetricNoValue => 'kein Wert';

  @override
  String get coreMetricBetter => 'besser';

  @override
  String get coreMetricWorse => 'schlechter';

  @override
  String get coreHours => 'Stunden';

  @override
  String get coreMinutes => 'Minuten';

  @override
  String get coreHoursUnit => 'Std.';

  @override
  String get coreMinutesUnit => 'Min.';

  @override
  String get coreAmPm => 'AM oder PM';

  @override
  String get coreMoodAwful => 'Furchtbar';

  @override
  String get coreMoodPoor => 'Schlecht';

  @override
  String get coreMoodOkay => 'Okay';

  @override
  String get coreMoodGood => 'Gut';

  @override
  String get coreMoodGreat => 'Super';

  @override
  String get coreMoodLabel => 'Wie fühlst du dich';

  @override
  String coreTimeRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get coreDeleteNightTitle => 'Diese Nacht löschen?';

  @override
  String coreDeleteNightMessage(String day, String times) {
    return '$day, $times. Sie kann nicht wiederhergestellt werden.';
  }

  @override
  String get coreDeleteNight => 'Nacht löschen';

  @override
  String get coreKeepIt => 'Behalten';

  @override
  String coreSunsetAt(String time) {
    return 'Sonnenuntergang $time';
  }

  @override
  String coreSunriseAt(String time) {
    return 'Sonnenaufgang $time';
  }

  @override
  String coreBpm(int bpm) {
    return '$bpm S/min';
  }

  @override
  String get coreSunset => 'Sonnenuntergang';

  @override
  String get coreSunrise => 'Sonnenaufgang';

  @override
  String coreSunsetTime(String time) {
    return 'Sonnenuntergang $time';
  }

  @override
  String coreSunriseTime(String time) {
    return 'Sonnenaufgang $time';
  }

  @override
  String get corePuffIdle => 'Puff, entspannt';

  @override
  String get corePuffSleepy => 'Puff, müde';

  @override
  String get corePuffAsleep => 'Puff, schläft';

  @override
  String get corePuffWaking => 'Puff, wacht auf';

  @override
  String get corePuffHappy => 'Puff, fröhlich';

  @override
  String get corePuffConcerned => 'Puff, besorgt';

  @override
  String get corePuffCelebrating => 'Puff, feiert';

  @override
  String get coreSleepWaveWaves =>
      'Schlaf kommt in Wellen, etwa alle 90 Minuten.';

  @override
  String get coreSleepWaveLightDeep => 'Leicht, dann tief, dann wieder leicht.';

  @override
  String get coreSleepWaveHeavy =>
      'Aufwachen aus dem Tiefschlaf fühlt sich schwer an.';

  @override
  String coreSleepWaveWakeUpBy(String time) {
    return 'Du wachst bis $time auf. Die Nacht fließt weiter.';
  }

  @override
  String coreSleepWaveValley(String time) {
    return 'Ein normaler Wecker um $time würde in einem tiefen Tal landen.';
  }

  @override
  String coreSleepWaveWaits(String time) {
    return 'Ab $time wartet er auf deinen leichtesten Moment.';
  }

  @override
  String get coreSleepWaveEarly =>
      'Etwas früher, im leichten Schlaf: ein besserer Morgen, kein verlorener Schlaf.';

  @override
  String get coreSleepWaveWhatIf => 'WAS WÄRE, WENN';

  @override
  String coreSleepWavePlain(String time) {
    return 'Normaler Wecker um $time: benommen';
  }

  @override
  String get coreSleepWavePlainAlarm => 'ein normaler Wecker';

  @override
  String coreSleepWaveWakeBy(String time) {
    return 'Aufwachen bis $time';
  }

  @override
  String get coreSleepWaveLight => 'leicht';

  @override
  String get coreSleepWaveDeep => 'tief';

  @override
  String get coreSleepWaveCycle => 'ca. 90 Min.';

  @override
  String get coreTourPhoneRests =>
      'Dein Handy liegt auf der Matratze, neben deinem Kissen.';

  @override
  String get coreTourFeelsBreathing =>
      'Es spürt deine gleichmäßige Atmung und kleine Bewegungen.';

  @override
  String get coreTourBecomeStages =>
      'Daraus werden deine Schlafphasen: leicht, tief, wach.';

  @override
  String get coreTourMicrophone => 'Das Mikrofon hört die Nacht ebenfalls.';

  @override
  String get coreTourSoundsKinds =>
      'Schnarchen, ein Husten, ein paar Worte im Schlaf.';

  @override
  String get coreTourEachLands =>
      'Alles landet in deiner Nacht, zu seiner Zeit.';

  @override
  String get coreTourBreathing => 'Atmung, Bewegung';

  @override
  String get coreTourStages => 'Phasen';

  @override
  String get coreTapToSkip => 'Tippen zum Überspringen';

  @override
  String get coreTourNightTitle => 'Freitagnacht';

  @override
  String get coreTourScoreWord => 'Gut';

  @override
  String get coreTourSource => 'Handy · Phasen geschätzt';

  @override
  String get coreTourHowWeMeasure => 'So messen wir';

  @override
  String coreTourInBed(String duration) {
    return '$duration im Bett';
  }

  @override
  String coreClips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Clips',
      one: '1 Clip',
    );
    return '$_temp0';
  }

  @override
  String get coreTourTimeAsleep => 'Schlafdauer';

  @override
  String get coreTourFellAsleepIn => 'Eingeschlafen in';

  @override
  String get coreTourEfficiency => 'Effizienz';

  @override
  String get coreTourWokeUp => 'Aufgewacht';

  @override
  String coreTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count-mal',
      one: '1-mal',
    );
    return '$_temp0';
  }

  @override
  String get coreSkip => 'Überspringen';

  @override
  String get coreAllSounds => 'Alle Klänge';

  @override
  String get coreOrbCloseLevel => 'Lautstärke schließen';

  @override
  String get coreOrbSetLevel => 'Lautstärke einstellen';

  @override
  String coreOrbDownloading(String name) {
    return '$name, wird geladen';
  }

  @override
  String coreOrbInMix(String name) {
    return '$name, in deinem Mix';
  }

  @override
  String coreOrbNotInMix(String name) {
    return '$name, nicht in deinem Mix';
  }

  @override
  String coreOrbVolume(String name) {
    return '$name Lautstärke';
  }

  @override
  String get coreHowOften => 'Wie oft';

  @override
  String coreHowOftenOf(int n, int count) {
    return 'Wie oft, $n von $count';
  }

  @override
  String get feedbackTitle => 'Hilfe und Feedback';

  @override
  String get feedbackMessage => 'Nachricht';

  @override
  String get feedbackMessageHint =>
      'Erzähl uns, was passiert ist oder was du dir wünschst …';

  @override
  String get feedbackEmail => 'E-Mail für unsere Antwort';

  @override
  String get feedbackNote =>
      'Wir fügen deine App-Version, dein Gerät und deine Account-ID hinzu, damit wir schneller helfen können.';

  @override
  String get feedbackSend => 'Senden';

  @override
  String get feedbackSent => 'Danke! Deine Nachricht ist unterwegs.';

  @override
  String get feedbackFailed =>
      'Deine Nachricht konnte nicht gesendet werden. Versuch es erneut.';

  @override
  String get feedbackOffline => 'Keine Internetverbindung';

  @override
  String get feedbackEmptyMessage => 'Schreib zuerst eine Nachricht';

  @override
  String get feedbackBadEmail =>
      'Gib eine gültige E-Mail-Adresse ein oder lass das Feld leer';

  @override
  String get feedbackEmailHint => 'du@beispiel.de';

  @override
  String formatMinutes(int minutes) {
    return '$minutes Min.';
  }

  @override
  String formatHours(int hours) {
    return '$hours Std.';
  }

  @override
  String formatHoursMinutes(int hours, int minutes) {
    return '$hours Std. $minutes Min.';
  }

  @override
  String get gateUpdateRequiredTitle => 'Zeit für ein Update';

  @override
  String get gateUpdateRequiredMessage =>
      'Diese Version von GoodNight wird nicht mehr unterstützt. Aktualisiere sie, um deine Nächte weiter aufzuzeichnen.';

  @override
  String get gateUpdate => 'Aktualisieren';

  @override
  String get gateMaintenanceTitle => 'Wartungsarbeiten';

  @override
  String get gateMaintenanceMessage =>
      'Wir nehmen gerade ein paar Verbesserungen vor. Versuch es in Kürze erneut.';

  @override
  String get gateTryAgain => 'Erneut versuchen';

  @override
  String get gateChecking => 'Wird geprüft';

  @override
  String get gateUpdateAvailableTitle => 'Eine neue Version ist da';

  @override
  String get gateUpdateAvailableMessage =>
      'Aktualisiere GoodNight für die neuesten Fehlerbehebungen und Verbesserungen.';

  @override
  String get gateLater => 'Später';

  @override
  String get hapticsNotSaved => 'Haptik konnte nicht gespeichert werden.';

  @override
  String get hapticsTitle => 'Haptik';

  @override
  String get hapticsSubtitle => 'Sanfte Vibrationen in wichtigen Momenten';

  @override
  String healthNotReached(String source) {
    return '$source ist nicht erreichbar.';
  }

  @override
  String get healthRowSubtitle => 'Nächte von deiner Uhr';

  @override
  String get healthNotInstalled => 'Nicht installiert';

  @override
  String get healthOff => 'Aus';

  @override
  String get healthNoData => 'Noch keine Daten';

  @override
  String get healthReading => 'Wird gelesen';

  @override
  String get healthOpenHealthApp => 'Health-App öffnen';

  @override
  String get healthOpenHealthConnect => 'Health Connect öffnen';

  @override
  String get healthReadsSleep => 'Schlaf und Schlafphasen';

  @override
  String get healthReadsHeart => 'Herzfrequenz und HFV';

  @override
  String get healthReadsBreathing => 'Atemfrequenz und Blutsauerstoff';

  @override
  String get healthReadsTemperature => 'Handgelenktemperatur';

  @override
  String get healthReadsActivity => 'Schritte und Trainings';

  @override
  String get healthOnlyReadsHealth =>
      'GoodNight liest nur. Es schreibt nie in Health.';

  @override
  String get healthOnlyReadsHealthConnect =>
      'GoodNight liest nur. Es schreibt nie in Health Connect.';

  @override
  String get healthConnectNotInstalled =>
      'Health Connect ist noch nicht auf diesem Handy.';

  @override
  String get healthGetHealthConnect => 'Health Connect holen';

  @override
  String get healthNothingFromHealth => 'Aus Health ist noch nichts gekommen.';

  @override
  String get healthNothingFromHealthConnect =>
      'Aus Health Connect ist noch nichts gekommen.';

  @override
  String get healthNoDataIos =>
      'iOS teilt Apps nicht mit, was du erlaubt hast. Wenn du Schlaf erlaubt hast, erscheint die nächste Nacht deiner Uhr morgens hier. Wenn nichts kommt, aktiviere GoodNight in der Health-App.';

  @override
  String get healthNoDataAndroid =>
      'Wenn die App deiner Uhr Schlaf in Health Connect schreibt, erscheint ihre nächste Nacht morgens hier.';

  @override
  String get healthOffMessage =>
      'Nächte von deiner Uhr kommen jeden Morgen mit ihren Schlafphasen, und dazu:';

  @override
  String healthConnect(String source) {
    return '$source verbinden';
  }

  @override
  String get healthIosAsksNext => 'Als Nächstes fragt iOS.';

  @override
  String get healthHealthConnectAsksNext =>
      'Als Nächstes fragt Health Connect.';

  @override
  String healthLastNight(String source) {
    return 'Letzte Nacht von $source.';
  }

  @override
  String healthLastNightReadAt(String source, String time) {
    return 'Letzte Nacht von $source, gelesen um $time.';
  }

  @override
  String get insightsTitle => 'Einblicke';

  @override
  String get insightsFailedTitle =>
      'Deine Nächte konnten nicht geöffnet werden';

  @override
  String get insightsFailedMessage =>
      'Auf diesem Handy ist etwas schiefgelaufen.';

  @override
  String get insightsTryAgain => 'Erneut versuchen';

  @override
  String get insightsWeek => 'Woche';

  @override
  String get insightsMonth => 'Monat';

  @override
  String get insightsPreviousWeek => 'Vorherige Woche';

  @override
  String get insightsPreviousMonth => 'Vorheriger Monat';

  @override
  String get insightsNextWeek => 'Nächste Woche';

  @override
  String get insightsNextMonth => 'Nächster Monat';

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
      other: '$count Nächte',
      one: '1 Nacht',
    );
    return '$_temp0';
  }

  @override
  String insightsPeriodNightsAgainst(int count, String period) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Nächte',
      one: '1 Nacht',
    );
    return '$_temp0 · gegenüber $period';
  }

  @override
  String insightsNightsToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Noch drei Nächte',
      two: 'Noch zwei Nächte',
      one: 'Noch eine Nacht',
    );
    return '$_temp0';
  }

  @override
  String insightsFewNightsWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nur $count Nächte diese Woche',
      one: 'Nur 1 Nacht diese Woche',
      zero: 'Keine Nächte diese Woche',
    );
    return '$_temp0';
  }

  @override
  String insightsFewNightsMonth(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nur $count Nächte diesen Monat',
      one: 'Nur 1 Nacht diesen Monat',
      zero: 'Keine Nächte diesen Monat',
    );
    return '$_temp0';
  }

  @override
  String get insightsFirstWeekMessage =>
      'Deine erste Woche erscheint hier nach drei Nächten.';

  @override
  String get insightsFirstMonthMessage =>
      'Dein erster Monat erscheint hier nach drei Nächten.';

  @override
  String get insightsWeekNeedsNights =>
      'Eine Woche braucht drei Nächte, bevor sie erscheint.';

  @override
  String get insightsMonthNeedsNights =>
      'Ein Monat braucht drei Nächte, bevor er erscheint.';

  @override
  String get insightsScore => 'Score';

  @override
  String get insightsAverage => 'Durchschnitt';

  @override
  String get insightsTimeAsleep => 'Schlafdauer';

  @override
  String get insightsScoreSemantic => 'Score pro Nacht';

  @override
  String insightsScoreSemanticAverage(int average) {
    return 'Score pro Nacht, Durchschnitt $average';
  }

  @override
  String get insightsTimeAsleepSemantic =>
      'Schlafdauer pro Nacht im Vergleich zu deinem Ziel';

  @override
  String get insightsScoreSameWeek => 'Gleich wie in der Vorwoche';

  @override
  String get insightsScoreSameMonth => 'Gleich wie im Vormonat';

  @override
  String insightsScoreChangeWeek(String change) {
    return '$change gegenüber der Vorwoche';
  }

  @override
  String insightsScoreChangeMonth(String change) {
    return '$change gegenüber dem Vormonat';
  }

  @override
  String get insightsGoalExact => 'genau dein Ziel';

  @override
  String insightsGoalUnder(String distance, String goal) {
    return '$distance unter deinem Ziel von $goal';
  }

  @override
  String insightsGoalOver(String distance, String goal) {
    return '$distance über deinem Ziel von $goal';
  }

  @override
  String insightsGoalReached(int reached, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Nächten',
      one: '1 Nacht',
    );
    return 'Ziel in $reached von $_temp0 erreicht.';
  }

  @override
  String get insightsBedAndWake => 'Schlafen und Aufwachen';

  @override
  String insightsTargets(String bed, String wake) {
    return 'Ziele $bed – $wake';
  }

  @override
  String insightsClockRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get insightsOnAverage => 'im Durchschnitt';

  @override
  String insightsBedWakeSemantic(String bed, String wake) {
    return 'Schlafens- und Aufwachzeiten pro Nacht, im Durchschnitt $bed bis $wake';
  }

  @override
  String get insightsSunTitle => 'Schlafen, Aufwachen und die Sonne';

  @override
  String insightsDaylightLength(String length) {
    return 'Tageslicht $length';
  }

  @override
  String insightsSunSemantic(String sunset, String sunrise) {
    return 'Schlafens- und Aufwachzeiten pro Nacht im Vergleich zum Tageslicht, Sonnenuntergang $sunset, Sonnenaufgang $sunrise';
  }

  @override
  String get insightsAsleep => 'Schlaf';

  @override
  String get insightsDaylight => 'Tageslicht';

  @override
  String get insightsWakeAroundSunrise =>
      'Du wachst um den Sonnenaufgang herum auf.';

  @override
  String insightsWakeBeforeSunrise(String duration) {
    return 'Du wachst etwa $duration vor Sonnenaufgang auf.';
  }

  @override
  String insightsWakeAfterSunrise(String duration) {
    return 'Du wachst etwa $duration nach Sonnenaufgang auf.';
  }

  @override
  String insightsDaysAsLong(String day) {
    return 'Die Tage sind so lang wie am $day.';
  }

  @override
  String insightsDaysShorter(String duration, String day) {
    return 'Die Tage sind $duration kürzer als am $day.';
  }

  @override
  String insightsDaysLonger(String duration, String day) {
    return 'Die Tage sind $duration länger als am $day.';
  }

  @override
  String insightsDayInYear(String day, int year) {
    return '$day $year';
  }

  @override
  String get insightsRegularity => 'Regelmäßigkeit';

  @override
  String get insightsBedSpread => 'Streuung Schlafenszeit';

  @override
  String get insightsWakeSpread => 'Streuung Aufwachzeit';

  @override
  String insightsSpreadValue(String duration) {
    return '± $duration';
  }

  @override
  String get insightsSpreadSame => 'So gleichmäßig wie zuvor';

  @override
  String insightsSpreadSteadier(String duration) {
    return '$duration gleichmäßiger';
  }

  @override
  String insightsSpreadLessSteady(String duration) {
    return '$duration weniger gleichmäßig';
  }

  @override
  String get insightsSpreadNote =>
      'Wie weit eine gewöhnliche Nacht von deiner durchschnittlichen Zeit abweicht.';

  @override
  String get insightsStages => 'Phasen';

  @override
  String insightsStagesNote(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Nächte',
      one: '1 Nacht',
    );
    return '$_temp0 · durchschnittliche Nacht';
  }

  @override
  String get insightsSleepDebt => 'Schlafdefizit';

  @override
  String get insightsDebtLastDays => 'letzte 14 Tage';

  @override
  String get insightsDebtOverLastDays => 'in den letzten 14 Tagen';

  @override
  String get insightsDebtOverTheseDays => 'in diesen 14 Tagen';

  @override
  String insightsDebtSemanticLastDays(String debt) {
    return 'Schlafdefizit in den letzten 14 Tagen: $debt';
  }

  @override
  String insightsDebtSemanticPeriod(String period, String debt) {
    return 'Schlafdefizit im Zeitraum $period: $debt';
  }

  @override
  String insightsDebtNote(String goal) {
    return 'Jede Nacht unter $goal erhöht es; jede Nacht darüber baut etwas davon ab.';
  }

  @override
  String get insightsFactors => 'Faktoren';

  @override
  String get insightsLast90Days => 'letzte 90 Tage';

  @override
  String get insightsFactorsWaiting =>
      'Ein Faktor erscheint, sobald er in den letzten 90 Tagen 5 Nächte mit und 5 ohne ihn hat.';

  @override
  String get insightsFactorsIntro =>
      'Deine Nächte mit dem jeweiligen Faktor im Vergleich zu deinen Nächten ohne ihn. Keine Ursache, nur was passiert ist.';

  @override
  String get insightsFactorBarsScore =>
      'Balken: Score in diesen Nächten im Vergleich zu Nächten ohne. Tippe auf einen, um ihn zu lesen.';

  @override
  String get insightsFactorBarsTimeAsleep =>
      'Balken: Minuten Schlaf in diesen Nächten im Vergleich zu Nächten ohne. Tippe auf einen, um ihn zu lesen.';

  @override
  String get insightsFactorActiveDay => 'Aktiver Tag';

  @override
  String get insightsFactorWorkout => 'Training';

  @override
  String get insightsFactorLateWorkout => 'Spätes Training';

  @override
  String get insightsTagCaffeineLate => 'Spätes Koffein';

  @override
  String get insightsTagAlcohol => 'Alkohol';

  @override
  String get insightsTagLateMeal => 'Spätes Essen';

  @override
  String get insightsTagExercise => 'Sport';

  @override
  String get insightsTagStress => 'Stress';

  @override
  String get insightsTagScreenInBed => 'Bildschirm im Bett';

  @override
  String get insightsTagNap => 'Nickerchen';

  @override
  String get insightsTagUnwell => 'Unwohl';

  @override
  String get insightsTagInSentenceCaffeineLate => 'spätes Koffein';

  @override
  String get insightsTagInSentenceAlcohol => 'Alkohol';

  @override
  String get insightsTagInSentenceLateMeal => 'spätes Essen';

  @override
  String get insightsTagInSentenceExercise => 'Sport';

  @override
  String get insightsTagInSentenceStress => 'Stress';

  @override
  String get insightsTagInSentenceScreenInBed => 'Bildschirm im Bett';

  @override
  String get insightsTagInSentenceNap => 'Nickerchen';

  @override
  String get insightsTagInSentenceUnwell => 'Unwohlsein';

  @override
  String get insightsNightsWithCaffeineLate => 'mit spätem Koffein';

  @override
  String get insightsNightsWithAlcohol => 'mit Alkohol';

  @override
  String get insightsNightsWithLateMeal => 'mit spätem Essen';

  @override
  String get insightsNightsWithExercise => 'mit Sport';

  @override
  String get insightsNightsWithStress => 'mit Stress';

  @override
  String get insightsNightsWithScreenInBed => 'mit Bildschirm im Bett';

  @override
  String get insightsNightsAfterNap => 'nach einem Nickerchen';

  @override
  String get insightsNightsWhenUnwell => 'mit Unwohlsein';

  @override
  String get insightsNightsAfterActiveDay => 'nach einem aktiven Tag';

  @override
  String get insightsNightsAfterWorkout => 'nach einem Training';

  @override
  String get insightsNightsAfterLateWorkout => 'nach einem späten Training';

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
      other: 'den $count Nächten',
      one: 'der einen Nacht',
    );
    String _temp1 = intl.Intl.selectLogic(score, {
      'lower': 'war dein Score um $points niedriger',
      'higher': 'war dein Score um $points höher',
      'other': 'war dein Score gleich',
    });
    String _temp2 = intl.Intl.selectLogic(slept, {
      'less': 'du hast $duration weniger geschlafen',
      'more': 'du hast $duration mehr geschlafen',
      'other': 'du hast genauso lange geschlafen',
    });
    return 'In $_temp0 $nights $_temp1 und $_temp2.';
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
      other: 'den $count Nächten',
      one: 'der einen Nacht',
    );
    String _temp1 = intl.Intl.selectLogic(score, {
      'lower': 'war dein Score um $points niedriger',
      'higher': 'war dein Score um $points höher',
      'other': 'war dein Score gleich',
    });
    String _temp2 = intl.Intl.selectLogic(slept, {
      'less': 'du hast $duration weniger geschlafen',
      'more': 'du hast $duration mehr geschlafen',
      'other': 'du hast genauso lange geschlafen',
    });
    return 'Aus $source. In $_temp0 $nights $_temp1 und $_temp2.';
  }

  @override
  String insightsFactorProgressWith(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total Nächten',
      one: '1 Nacht',
    );
    return '$count von $_temp0 mit';
  }

  @override
  String insightsFactorProgressWithout(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total Nächten',
      one: '1 Nacht',
    );
    return '$count von $_temp0 ohne';
  }

  @override
  String insightsGatheringOne(String first) {
    return '$first sammelt noch Nächte.';
  }

  @override
  String insightsGatheringTwo(String first, String second) {
    return '$first und $second sammeln noch Nächte.';
  }

  @override
  String insightsGatheringMore(String first, String second, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count weitere',
      one: '1 weiterer',
    );
    return '$first, $second und $_temp0 sammeln noch Nächte.';
  }

  @override
  String get journalTitle => 'Tagebuch';

  @override
  String get journalAddNight => 'Nacht hinzufügen';

  @override
  String get journalDeleteFailed =>
      'Die Nacht konnte nicht gelöscht werden. Versuch es erneut.';

  @override
  String get journalLoadFailedTitle =>
      'Deine Nächte konnten nicht geöffnet werden';

  @override
  String get journalLoadFailedMessage =>
      'Auf diesem Handy ist etwas schiefgelaufen.';

  @override
  String get journalTryAgain => 'Erneut versuchen';

  @override
  String get journalEmptyTitle => 'Noch keine Nächte';

  @override
  String get journalEmptyMessage =>
      'Deine Nächte sammeln sich hier, eine pro Morgen.';

  @override
  String journalMonthAverages(int score, String duration) {
    return 'Ø $score · $duration';
  }

  @override
  String get journalDelete => 'Löschen';

  @override
  String get journalManual => 'Manuell';

  @override
  String get journalEditNight => 'Nacht bearbeiten';

  @override
  String get journalAddNightMessage =>
      'Schlafens- und Aufwachzeit ergeben einen Teil-Score.';

  @override
  String get journalEditNightMessage => 'Von dir hinzugefügt · Teil-Score';

  @override
  String get journalSave => 'Sichern';

  @override
  String get journalDeleteNight => 'Nacht löschen';

  @override
  String get journalWakeNotAfterBed =>
      'Die Aufwachzeit muss nach der Schlafenszeit liegen';

  @override
  String journalTooLong(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Eine Nacht darf höchstens $hours Stunden lang sein',
      one: 'Eine Nacht darf höchstens 1 Stunde lang sein',
    );
    return '$_temp0';
  }

  @override
  String get journalInFuture => 'Diese Nacht ist noch nicht zu Ende';

  @override
  String get journalWokeUpOn => 'Aufgewacht am';

  @override
  String journalDayTaken(String day) {
    return 'Du hast bereits eine Nacht am $day';
  }

  @override
  String get journalOpenIt => 'Öffnen';

  @override
  String get journalBedTime => 'Schlafenszeit';

  @override
  String get journalWakeTime => 'Aufwachzeit';

  @override
  String journalInBed(String duration) {
    return '$duration im Bett';
  }

  @override
  String get journalSaveFailed =>
      'Die Nacht konnte nicht gespeichert werden. Versuch es erneut.';

  @override
  String get journalWokeUpOnMessage =>
      'Die Nacht gehört zu dem Tag, an dem du aufgewacht bist.';

  @override
  String get journalDone => 'Fertig';

  @override
  String get journalToday => 'Heute';

  @override
  String get journalYesterday => 'Gestern';

  @override
  String get languageTitle => 'Sprache';

  @override
  String get languagePhone => 'Sprache des Handys';

  @override
  String languagePhoneNow(String language) {
    return 'Sprache des Handys ($language)';
  }

  @override
  String get languageSaveFailed =>
      'Die Sprache konnte nicht gespeichert werden.';

  @override
  String get nightTagCaffeineLate => 'Spätes Koffein';

  @override
  String get nightTagAlcohol => 'Alkohol';

  @override
  String get nightTagLateMeal => 'Spätes Essen';

  @override
  String get nightTagExercise => 'Sport';

  @override
  String get nightTagStress => 'Stress';

  @override
  String get nightTagScreenInBed => 'Bildschirm im Bett';

  @override
  String get nightTagNap => 'Nickerchen';

  @override
  String get nightTagUnwell => 'Unwohl';

  @override
  String get nightTargetsReadFailed =>
      'Deine Schlafziele konnten nicht gelesen werden.';

  @override
  String get nightTargetsSaveFailed =>
      'Deine Schlafziele konnten nicht gespeichert werden.';

  @override
  String get nightSettingsSection => 'Schlaf';

  @override
  String get nightSleepGoal => 'Schlafziel';

  @override
  String get nightWakeUpBy => 'Aufwachen bis';

  @override
  String nightWakeOutOfRange(String earliest, String latest) {
    return 'Die Aufwachzeit muss zwischen $earliest und $latest liegen.';
  }

  @override
  String nightGoalTooLong(String longest) {
    return 'Das Schlafziel darf höchstens $longest betragen.';
  }

  @override
  String get nightBed => 'Bett';

  @override
  String get nightBedSubtitle => 'Aus deinem Ziel und smarten Zeitfenster';

  @override
  String get nightSave => 'Sichern';

  @override
  String nightActivityWakeUpBy(String time) {
    return 'Aufwachen bis $time';
  }

  @override
  String nightActivitySmartFrom(String time) {
    return 'Smart ab $time';
  }

  @override
  String get nightActivitySnoozed => 'Schlummert';

  @override
  String nightActivityRingsAgainAt(String time) {
    return 'Klingelt wieder um $time';
  }

  @override
  String get nightActivityGoodMorning => 'Guten Morgen';

  @override
  String nightActivityWakeUpByRangAt(String wake, String rang) {
    return 'Aufwachen bis $wake · klingelte um $rang';
  }

  @override
  String get nightActivityTapToEnd => 'Tippen, um die Nacht zu beenden';

  @override
  String nightActivitySnooze(String duration) {
    return 'Schlummern $duration';
  }

  @override
  String get nightActivityStop => 'Stopp';

  @override
  String get onboardingContinue => 'Weiter';

  @override
  String get onboardingNotNow => 'Nicht jetzt';

  @override
  String get onboardingTryAgain => 'Erneut versuchen';

  @override
  String get onboardingSave => 'Sichern';

  @override
  String get onboardingBack => 'Zurück';

  @override
  String get onboardingHaveAccount => 'Ich habe schon einen Account';

  @override
  String onboardingSystemAsksNext(String system) {
    return 'Als Nächstes fragt $system.';
  }

  @override
  String get onboardingStoreAppleHealth => 'Apple Health';

  @override
  String get onboardingStoreHealthApp => 'Health';

  @override
  String get onboardingStoreHealthConnect => 'Health Connect';

  @override
  String get onboardingFinishSignInFailed =>
      'Die Anmeldung konnte nicht abgeschlossen werden.';

  @override
  String get onboardingWelcomeTitle => 'Schlaf, sanft gemessen';

  @override
  String get onboardingWelcomeBody =>
      'Puff lernt deine Nächte gemeinsam mit dir kennen. Ein paar Fragen, und du startest heute Nacht.';

  @override
  String get onboardingWelcomeStart => 'Los geht\'s';

  @override
  String get onboardingReasonsTitle => 'Was führt dich hierher?';

  @override
  String get onboardingReasonsSubtitle =>
      'Wähl alles, was passt. Dein Plan richtet sich danach.';

  @override
  String get onboardingReasonFallingAsleep => 'Einschlafen';

  @override
  String get onboardingReasonSleepingThrough => 'Durchschlafen';

  @override
  String get onboardingReasonWakingRested => 'Erholt aufwachen';

  @override
  String get onboardingReasonUnderstandingSleep => 'Meinen Schlaf verstehen';

  @override
  String get onboardingReasonSnoring => 'Schnarchen';

  @override
  String get onboardingFactorsTitle => 'Was beeinflusst deinen Schlaf?';

  @override
  String get onboardingFactorsSubtitle =>
      'Wähl alles, was zutrifft. Deine Tipps und worauf Puff hört, beginnen hier.';

  @override
  String get onboardingFactorStress => 'Stress';

  @override
  String get onboardingFactorSnoring => 'Schnarchen';

  @override
  String get onboardingFactorLateScreens => 'Späte Bildschirmzeit';

  @override
  String get onboardingFactorIrregularSchedule => 'Unregelmäßiger Rhythmus';

  @override
  String get onboardingFactorRacingThoughts => 'Gedankenkreisen';

  @override
  String get onboardingFactorTemperature => 'Temperatur';

  @override
  String get onboardingFactorPartner => 'Partner';

  @override
  String get onboardingFactorChildren => 'Kinder';

  @override
  String get onboardingFactorPet => 'Haustier';

  @override
  String get onboardingFactorNoise => 'Lärm';

  @override
  String get onboardingFactorBathroomBreaks => 'Toilettengänge';

  @override
  String get onboardingFactorCaffeine => 'Koffein';

  @override
  String get onboardingFactorAlcohol => 'Alkohol';

  @override
  String get onboardingSexTitle => 'Was ist dein Geschlecht?';

  @override
  String get onboardingSexSubtitle =>
      'Schlaf verändert sich im Laufe des Lebens unterschiedlich. Das dient nur dazu, deine Einblicke anzupassen.';

  @override
  String get onboardingSexFemale => 'Weiblich';

  @override
  String get onboardingSexMale => 'Männlich';

  @override
  String get onboardingSexNotSaid => 'Keine Angabe';

  @override
  String get onboardingAgeTitle => 'Wie alt bist du?';

  @override
  String get onboardingAgeSubtitle =>
      'Wie viel Schlaf du brauchst, ändert sich mit dem Alter.';

  @override
  String onboardingAgeUnit(int age) {
    String _temp0 = intl.Intl.pluralLogic(
      age,
      locale: localeName,
      other: 'Jahre',
      one: 'Jahr',
    );
    return '$_temp0';
  }

  @override
  String get onboardingAgeNotSaid => 'Keine Angabe';

  @override
  String get onboardingConsentTitle => 'Deine Schlafdaten';

  @override
  String get onboardingConsentProcessTitle => 'Was wir verarbeiten';

  @override
  String onboardingConsentProcessBody(String store) {
    return 'Wie du dich bewegst und wie dein Zimmer nachts klingt, deine Antworten und, wenn du es erlaubst, $store.';
  }

  @override
  String get onboardingConsentWhereTitle => 'Wohin die Daten gehen';

  @override
  String get onboardingConsentWhereBody =>
      'Jede Nacht wird in deinem Account gesichert und hilft, das Schlafmodell von GoodNight zu trainieren. Ins Training gehen auch kurze Aufnahmen der nächtlichen Geräusche, selbst wenn du „Clips sichern“ ausschaltest, und technische Notizen, etwa wann die App offen war oder einen Ton abgespielt hat, Unterbrechungen wie Anrufe und die Lautstärke deines Handys.';

  @override
  String get onboardingConsentAnalyticsTitle =>
      'Nutzungs- und Absturzberichte sind an';

  @override
  String onboardingConsentAnalyticsBody(String store) {
    return 'Verknüpft mit einer zufälligen ID, nicht mit deinem Namen. Mit deiner Zustimmung kommen die Ergebnisse der Nächte, die dein Handy misst, und die Herkunft jeder Nacht dazu, nie Werte aus $store oder Aufnahmen. Ausschalten kannst du sie in den Einstellungen.';
  }

  @override
  String get onboardingConsentAgree => 'Zustimmen und weiter';

  @override
  String get onboardingConsentPolicy => 'Datenschutzerklärung lesen';

  @override
  String get onboardingConsentReadOn => 'Weiterlesen';

  @override
  String get onboardingConsentNotReady =>
      'Noch nicht so weit? Deine Antworten bleiben auf diesem Handy, bis du zustimmst.';

  @override
  String get onboardingConsentFailed =>
      'Deine Zustimmung konnte nicht gespeichert werden. Versuch es erneut.';

  @override
  String get onboardingHealthPastTitle => 'Deine bisherigen Nächte';

  @override
  String onboardingHealthPastBody(String store) {
    return 'GoodNight liest die Nächte, die $store schon hat, damit dein Plan von ihnen ausgeht.';
  }

  @override
  String get onboardingHealthStagesTitle => 'Schlafphasen von deiner Uhr';

  @override
  String get onboardingHealthStagesBodyApple =>
      'Trag eine Apple Watch im Bett, dann kommen ihre Schlafphasen und deine Herzfrequenz dazu.';

  @override
  String get onboardingHealthStagesBodyAndroid =>
      'Trag eine Uhr oder ein Band im Bett, dann kommen ihre Schlafphasen und deine Herzfrequenz dazu.';

  @override
  String get onboardingHealthReadOnlyTitle => 'Nur Lesen';

  @override
  String get onboardingHealthReadOnlyBody =>
      'Keine Uhr? GoodNight funktioniert auch ohne.';

  @override
  String onboardingHealthAllow(String store) {
    return '$store erlauben';
  }

  @override
  String get onboardingSleepSoFarTitle => 'Dein bisheriger Schlaf';

  @override
  String onboardingSleepSoFarSubtitle(String store) {
    return 'Aus $store. Tippe auf eine Zeit, um sie zu ändern.';
  }

  @override
  String get onboardingSleepSoFarConfirm => 'Sieht gut aus';

  @override
  String get onboardingUsualSleepTitle => 'Wann schläfst du normalerweise?';

  @override
  String get onboardingUsualSleepSubtitle => 'Du kannst das jederzeit ändern.';

  @override
  String onboardingNoHistory(String store) {
    return 'Noch kein Schlafverlauf aus $store, also beginne mit deinen üblichen Zeiten.';
  }

  @override
  String get onboardingBedTime => 'Schlafenszeit';

  @override
  String get onboardingWakeTime => 'Aufwachzeit';

  @override
  String onboardingGoalLine(String goal) {
    return '$goal Schlaf · dein Ziel';
  }

  @override
  String get onboardingGoalNote => 'Du kannst es in den Einstellungen ändern.';

  @override
  String onboardingHealthNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Deine letzten $count Nächte',
      one: 'Deine letzte Nacht',
    );
    return '$_temp0';
  }

  @override
  String onboardingHealthSource(String store, String source) {
    return '$store · $source';
  }

  @override
  String get onboardingInBedOnAverage => 'im Bett im Durchschnitt';

  @override
  String get onboardingUsualBedTime => 'Übliche Schlafenszeit';

  @override
  String get onboardingUsualWakeTime => 'Übliche Aufwachzeit';

  @override
  String onboardingChartNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Letzte $count Nächte',
      one: 'Letzte Nacht',
    );
    return '$_temp0';
  }

  @override
  String onboardingChartSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Schlafens- und Aufwachzeiten der letzten $count Nächte',
      one: 'Schlafens- und Aufwachzeiten der letzten Nacht',
    );
    return '$_temp0';
  }

  @override
  String onboardingHealthSays(String time) {
    return 'Laut Gesundheitsdaten $time. Wähl, was sich richtig anfühlt.';
  }

  @override
  String onboardingTimeSemantics(String label, String time) {
    return '$label, $time';
  }

  @override
  String get onboardingWatchTitle => 'Trägst du im Bett eine Uhr?';

  @override
  String onboardingWatchSubtitle(String store) {
    return 'GoodNight liest sie aus $store.';
  }

  @override
  String get onboardingWatchPhoneOnly => 'Nein, nur mein Handy';

  @override
  String get onboardingWatchApple => 'Apple Watch';

  @override
  String get onboardingWatchOther => 'Andere Uhr oder Band';

  @override
  String get onboardingWatchAny => 'Eine Uhr oder ein Band';

  @override
  String get onboardingWatchNote =>
      'Mit einer Uhr kommen die Schlafphasen von ihr und die Geräusche vom Handy.';

  @override
  String get onboardingTourMorningTitle => 'Jeden Morgen ein kurzer Rückblick';

  @override
  String get onboardingTourMorningBody =>
      'Deine Nacht läuft in wenigen Sekunden ab, dann steht der Bericht.';

  @override
  String get onboardingListeningFailed =>
      'Dein Zimmer konnte nicht abgehört werden.';

  @override
  String get onboardingListeningTitle => 'Lass uns in dein Zimmer hören';

  @override
  String get onboardingListeningTryIt =>
      'Probier es jetzt: Sag etwas oder klatsch. Sieh zu, wie der Pegel steigt.';

  @override
  String get onboardingListeningAllow => 'Mikrofon erlauben';

  @override
  String get onboardingListeningRefusedTitle =>
      'Puff kann dein Zimmer nicht hören';

  @override
  String get onboardingListeningRefusedBody =>
      'Ohne Mikrofon kann das Handy deine Nächte nicht hören. Du kannst es später in den Einstellungen erlauben.';

  @override
  String get onboardingListeningPrompt =>
      'Huste, sprich oder mach ein Geräusch.';

  @override
  String get onboardingRoomLevelUnknown => 'Raumpegel unbekannt';

  @override
  String onboardingRoomLevel(int level) {
    String _temp0 = intl.Intl.pluralLogic(
      level,
      locale: localeName,
      other: 'Raumpegel $level Dezibel',
      one: 'Raumpegel 1 Dezibel',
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
  String get onboardingOpenSettings => 'Einstellungen öffnen';

  @override
  String onboardingRoomRests(int level) {
    return 'Dein Zimmer ruht bei $level dB';
  }

  @override
  String get onboardingRoomRestsNote =>
      'Nachts notiert Puff, was darüber hinausgeht.';

  @override
  String get onboardingAlarmSaveFailed =>
      'Dein Wecker konnte nicht gespeichert werden.';

  @override
  String get onboardingWakeUpBy => 'Aufwachen bis';

  @override
  String onboardingWakeUpBySemantics(String time) {
    return 'Aufwachen bis $time';
  }

  @override
  String get onboardingWindowOff => 'Aus';

  @override
  String onboardingAlarmAtWake(String wake) {
    return 'Um $wake, auch im Tiefschlaf.';
  }

  @override
  String onboardingAlarmBetween(String from, String wake) {
    return 'Zwischen $from und $wake, in deinem leichtesten Moment.';
  }

  @override
  String onboardingBedStays(String bed, String goal) {
    return 'Die Schlafenszeit bleibt bei $bed für deine $goal.';
  }

  @override
  String onboardingBedMoves(String bed, String goal) {
    return 'Die Schlafenszeit verschiebt sich auf $bed, damit du trotzdem $goal bekommst.';
  }

  @override
  String onboardingNeverAfter(String wake) {
    return 'Nie nach $wake.';
  }

  @override
  String get onboardingSetAlarm => 'Wecker stellen';

  @override
  String get onboardingWakeSheetMessage =>
      'Smartes Wecken kann früher klingeln, nie später.';

  @override
  String onboardingWakeOutOfRange(String earliest, String latest) {
    return 'Die Aufwachzeit muss zwischen $earliest und $latest liegen.';
  }

  @override
  String onboardingBedOutOfRange(String earliest, String latest) {
    return 'Die Schlafenszeit muss zwischen $earliest und $latest liegen.';
  }

  @override
  String get onboardingFirstMixTitle => 'Das hat gerade gespielt.';

  @override
  String get onboardingFirstMixBody =>
      'Mach ihn zu deinem: Zieh einen Klang hinein oder heraus, tippe darauf, um die Lautstärke einzustellen. Du hörst es sofort, und es wird als dein erster Mix gesichert.';

  @override
  String get onboardingNudgeOff => 'Schlafenszeit-Hinweis aus';

  @override
  String get onboardingNudgeTitle => 'Ein Hinweis vor dem Schlafen';

  @override
  String onboardingNudgeNoteTitle(String time) {
    return 'Eine leise Erinnerung um $time';
  }

  @override
  String onboardingNudgeLeadHalfHour(String bed) {
    return 'Eine halbe Stunde vor deiner Schlafenszeit um $bed.';
  }

  @override
  String onboardingNudgeLeadHour(String bed) {
    return 'Eine Stunde vor deiner Schlafenszeit um $bed.';
  }

  @override
  String onboardingNudgeLeadMinutes(int minutes, String bed) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes Minuten vor deiner Schlafenszeit um $bed.',
      one: '1 Minute vor deiner Schlafenszeit um $bed.',
    );
    return '$_temp0';
  }

  @override
  String get onboardingNudgeOnlyTitle => 'Nur dieser eine';

  @override
  String get onboardingNudgeOnlyBody =>
      'Keine Neuigkeiten und keine Angebote. Nur der Hinweis, den du einstellst.';

  @override
  String get onboardingNudgeChangeTitle => 'Du entscheidest';

  @override
  String get onboardingNudgeChangeBody =>
      'Verschieb ihn oder schalte ihn jederzeit in den Einstellungen aus.';

  @override
  String get onboardingNudgeAllow => 'Mitteilungen erlauben';

  @override
  String get onboardingNudgeDeclined =>
      'Vorerst kein Hinweis. Schalte ihn jederzeit unter Einstellungen › Mitteilungen ein.';

  @override
  String get onboardingNudgeOffTitle => 'Mitteilungen sind aus';

  @override
  String onboardingNudgeOffBody(String system, String time) {
    return 'Du hast sie beim Wecker ausgeschaltet. Schalte sie in den $system-Einstellungen ein, dann kommt der Hinweis um $time.';
  }

  @override
  String get onboardingNudgeTurnOn => 'Einschalten';

  @override
  String get onboardingLocationRealTitle => 'Der echte Himmel';

  @override
  String get onboardingLocationRealBody =>
      'Die Szene heute Nacht geht mit deinem Sonnenuntergang unter und erwacht mit deinem Sonnenaufgang.';

  @override
  String get onboardingLocationMorningTitle => 'Morgenlicht';

  @override
  String get onboardingLocationMorningBody =>
      'Jeder Morgen zeigt, wann die Sonne aufgeht, damit du früh Tageslicht tanken kannst.';

  @override
  String get onboardingLocationSeasonsTitle => 'Deine Jahreszeiten';

  @override
  String get onboardingLocationSeasonsBody =>
      'Einblicke stellt die Länge deiner Tage neben deinen Schlaf.';

  @override
  String get onboardingLocationFromZone => 'Aus deiner Zeitzone';

  @override
  String get onboardingLocationTitle => 'Dein eigener Himmel';

  @override
  String get onboardingLocationAllow => 'Standort erlauben';

  @override
  String onboardingLocationPrivacy(String system) {
    return 'Nur ungefähr, wo du bist, und es bleibt auf diesem Handy. Als Nächstes fragt $system.';
  }

  @override
  String get onboardingLocationRefused =>
      'Das geht auch. Einstellungen › Sonnenzeiten kann deinen Standort später nutzen.';

  @override
  String onboardingLocationRefusedCity(String city) {
    return 'Das geht auch. Sonnenauf- und -untergang kommen aus deiner Zeitzone, $city. Einstellungen › Sonnenzeiten kann deinen Standort später nutzen.';
  }

  @override
  String onboardingLocationSkyLabel(String month, String dayLength) {
    return '$month · $dayLength';
  }

  @override
  String get onboardingBuildingTitle => 'Dein Plan entsteht';

  @override
  String get onboardingBuildingBody =>
      'Aus deinen Antworten, Schritt für Schritt.';

  @override
  String get onboardingSeeMyPlan => 'Meinen Plan ansehen';

  @override
  String onboardingPlanTargets(String wake, String goal) {
    return 'Aufwachen $wake, $goal Schlaf';
  }

  @override
  String onboardingPlanTargetsResult(String bed, String lightsOut) {
    return 'ins Bett um $bed, Licht aus bis $lightsOut';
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
      other: '$count weitere',
      one: '1 weiteres',
    );
    return '$first, $second, $third und $_temp0';
  }

  @override
  String onboardingPlanConcernsResult(int count, String countWord) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'dein Bericht behält alle $countWord im Blick',
      two: 'dein Bericht behält beides im Blick',
      one: 'dein Bericht behält es im Blick',
    );
    return '$_temp0';
  }

  @override
  String onboardingPlanCountWord(String count) {
    String _temp0 = intl.Intl.selectLogic(count, {
      '3': 'drei',
      '4': 'vier',
      '5': 'fünf',
      '6': 'sechs',
      '7': 'sieben',
      '8': 'acht',
      '9': 'neun',
      '10': 'zehn',
      'other': '$count',
    });
    return '$_temp0';
  }

  @override
  String onboardingPlanRoomResult(int level) {
    return 'Puff notiert Geräusche über $level dB';
  }

  @override
  String onboardingPlanWatch(int count, String source) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$source, letzte $count Nächte',
      one: '$source, letzte Nacht',
    );
    return '$_temp0';
  }

  @override
  String onboardingPlanWatchAverage(String asleep) {
    return '$asleep im Durchschnitt';
  }

  @override
  String onboardingPlanWatchAverageGain(String asleep, String gain) {
    return '$asleep im Durchschnitt · $gain Luft nach oben';
  }

  @override
  String onboardingPlanSunrise(String time) {
    return 'Sonnenaufgang $time bei dir';
  }

  @override
  String onboardingPlanSmartWindow(String from, String wake) {
    return 'smartes Zeitfenster $from – $wake';
  }

  @override
  String onboardingPlanWakeAt(String wake) {
    return 'Aufwachen um $wake';
  }

  @override
  String get onboardingConcernFallingAsleep => 'Einschlafen';

  @override
  String get onboardingConcernWakingAtNight => 'nächtliches Aufwachen';

  @override
  String get onboardingConcernWakingTired => 'müdes Aufwachen';

  @override
  String get onboardingConcernSnoring => 'Schnarchen';

  @override
  String get onboardingConcernUnderstandingSleep => 'deinen Schlaf verstehen';

  @override
  String get onboardingConcernStress => 'Stress';

  @override
  String get onboardingConcernLateScreens => 'späte Bildschirmzeit';

  @override
  String get onboardingConcernIrregularSchedule =>
      'ein unregelmäßiger Rhythmus';

  @override
  String get onboardingConcernRacingThoughts => 'Gedankenkreisen';

  @override
  String get onboardingConcernTemperature => 'die Temperatur im Zimmer';

  @override
  String get onboardingConcernPartner => 'ein Partner';

  @override
  String get onboardingConcernChildren => 'Kinder';

  @override
  String get onboardingConcernPet => 'ein Haustier';

  @override
  String get onboardingConcernNoise => 'Lärm';

  @override
  String get onboardingConcernBathroomBreaks => 'Toilettengänge';

  @override
  String get onboardingConcernCaffeine => 'spätes Koffein';

  @override
  String get onboardingConcernAlcohol => 'Alkohol';

  @override
  String get onboardingSummaryChapter => 'KAPITEL 3 · DEIN PLAN';

  @override
  String get onboardingSummaryTitle => 'Dein Plan';

  @override
  String onboardingSummaryReminder(String time) {
    return 'Schlafenszeit-Erinnerung um $time';
  }

  @override
  String get onboardingStagesApple => 'Schlafphasen von deiner Apple Watch';

  @override
  String get onboardingStagesWatch => 'Schlafphasen von deiner Uhr';

  @override
  String get onboardingSoundsPhone => 'Geräusche vom Handy';

  @override
  String get onboardingMovementPhone => 'Bewegung vom Handy auf der Matratze';

  @override
  String get onboardingJournalNights => 'Nächte, die du im Tagebuch hinzufügst';

  @override
  String get onboardingJournalMicOff =>
      'Das Mikrofon ist aus, daher misst das Handy nicht';

  @override
  String get onboardingEveryNight => 'Jede Nacht';

  @override
  String onboardingGoalPerNight(String goal) {
    return '$goal pro Nacht';
  }

  @override
  String onboardingSmartFrom(String time) {
    return 'Smart ab $time';
  }

  @override
  String get onboardingSignInFailed => 'Anmeldung fehlgeschlagen.';

  @override
  String get onboardingSignInTitle => 'Behalte deine Nächte';

  @override
  String get onboardingSignInBody =>
      'Deine Nächte und dein Abo bleiben bei deinem Account, auf diesem Handy und dem nächsten.';

  @override
  String get onboardingSignInApple => 'Mit Apple anmelden';

  @override
  String get onboardingSignInGoogle => 'Weiter mit Google';

  @override
  String get onboardingSignInEmail => 'Weiter mit E-Mail';

  @override
  String get onboardingSoundsGathering => 'Die Klänge der Nacht werden geladen';

  @override
  String get onboardingSoundsOfflineTitle => 'Klänge brauchen eine Verbindung';

  @override
  String get onboardingSoundsFailedTitle =>
      'Die Klänge konnten nicht geladen werden';

  @override
  String get onboardingSoundsOfflineBody =>
      'GoodNight lädt seine Nachtklänge einmal. Danach spielen sie offline.';

  @override
  String get onboardingSoundsFailedBody =>
      'GoodNight versucht es gleich von selbst erneut.';

  @override
  String onboardingTrialTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Deine ersten $count Nächte sind gratis',
      one: 'Deine erste Nacht ist gratis',
    );
    return '$_temp0';
  }

  @override
  String get onboardingTrialTonight => 'Heute Nacht';

  @override
  String onboardingTrialNight(int night) {
    return 'Nacht $night';
  }

  @override
  String get onboardingTrialOpensTitle => 'Heute Nacht: alles ist offen';

  @override
  String get onboardingTrialOpensLine => 'Heute zahlst du nichts.';

  @override
  String onboardingTrialReminderTitle(int night) {
    return 'Nacht $night: wir erinnern dich';
  }

  @override
  String get onboardingTrialReminderLine =>
      'Eine Nachricht zwei Tage vor dem Ende.';

  @override
  String get onboardingTrialCheckDate => 'Prüf das Datum in den Einstellungen.';

  @override
  String onboardingTrialPlanTitle(int night) {
    return 'Nach Nacht $night: dein Plan beginnt';
  }

  @override
  String get onboardingTrialPlanLine =>
      'Kündige vorher jederzeit, dann wird nichts berechnet.';

  @override
  String onboardingTrialTryFor(String price) {
    return 'Für $price testen';
  }

  @override
  String onboardingTrialNightsLabel(int count, int reminder) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count Gratisnächte ab heute Nacht, mit einer Erinnerung in Nacht $reminder.',
      one:
          '1 Gratisnacht ab heute Nacht, mit einer Erinnerung in Nacht $reminder.',
    );
    return '$_temp0';
  }

  @override
  String onboardingTrialNightsLabelNoReminder(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Gratisnächte ab heute Nacht.',
      one: '1 Gratisnacht ab heute Nacht.',
    );
    return '$_temp0';
  }

  @override
  String get reminderChannelName => 'Schlafenszeit-Erinnerung';

  @override
  String get reminderChannelDescription =>
      'Ein Hinweis vor deiner geplanten Schlafenszeit.';

  @override
  String get reminderNotificationTitle => 'Zeit zum Runterkommen';

  @override
  String reminderNotificationBody(String time, String goal) {
    return 'Ins Bett um $time, dann erreichst du dein Ziel von $goal.';
  }

  @override
  String get reminderUnreadable =>
      'Die Schlafenszeit-Erinnerung konnte nicht gelesen werden. Es wird der Standardwert angezeigt.';

  @override
  String get reminderNotSaved =>
      'Die Schlafenszeit-Erinnerung konnte nicht gespeichert werden.';

  @override
  String get reminderSection => 'Mitteilungen';

  @override
  String get reminderTitle => 'Schlafenszeit-Erinnerung';

  @override
  String get reminderOff => 'Aus';

  @override
  String get reminderNotificationsOff =>
      'Mitteilungen sind aus: Die Erinnerung kann nicht erscheinen.';

  @override
  String reminderSheetMessage(String time) {
    return 'Vor dem Schlafengehen um $time, abgeleitet aus deiner Aufwachzeit und deinem Schlafziel.';
  }

  @override
  String reminderAt(String time) {
    return 'Um $time';
  }

  @override
  String get reminderRemindMe => 'Erinnere mich';

  @override
  String reminderLeadBefore(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes Min. vorher',
      one: '1 Min. vorher',
    );
    return '$_temp0';
  }

  @override
  String get reminderRefusedTitle => 'Mitteilungen sind aus';

  @override
  String reminderRefusedMessage(String system) {
    return 'Deine Erinnerung ist an, aber $system zeigt sie erst an, wenn Mitteilungen erlaubt sind.';
  }

  @override
  String get reminderTurnOn => 'Einschalten';

  @override
  String get reminderNotNow => 'Nicht jetzt';

  @override
  String get reviewTitle => 'Gefällt dir GoodNight?';

  @override
  String get reviewMessage => 'Deine Antwort hilft uns, besser zu werden.';

  @override
  String get reviewYes => 'Ja!';

  @override
  String get reviewNo => 'Nicht wirklich';

  @override
  String get reviewClose => 'Schließen';

  @override
  String get reviewThanksTitle => 'Danke für deine Rückmeldung';

  @override
  String get reviewThanksMessage =>
      'Sag uns, was wir verbessern können, und wir sehen es uns an.';

  @override
  String get reviewWriteToUs => 'Schreib uns';

  @override
  String get soundsSettingsUnreadable =>
      'Clips sichern konnte nicht gelesen werden. Es wird der Standardwert angezeigt.';

  @override
  String get soundsSettingsNotSaved =>
      'Clips sichern konnte nicht gespeichert werden.';

  @override
  String get soundsSettingsSection => 'Nachtgeräusche';

  @override
  String get soundsSaveClips => 'Clips sichern';

  @override
  String get soundsSaveClipsSubtitle =>
      'So oder so werden Geräusche notiert und Aufnahmen zum Training von GoodNight gesendet';

  @override
  String get soundsQuestionsTitle => 'Hilf Puff beim Lernen';

  @override
  String soundsQuestionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Drei Geräusche, bei denen wir unsicher waren.',
      two: 'Zwei Geräusche, bei denen wir unsicher waren.',
      one: 'Ein Geräusch, bei dem wir unsicher waren.',
    );
    return '$_temp0';
  }

  @override
  String get soundsStopClip => 'Clip stoppen';

  @override
  String get soundsPlayClip => 'Clip abspielen';

  @override
  String get soundsQuestionsThanks => 'Danke! Das hilft Puff beim Lernen.';

  @override
  String get soundsYes => 'Ja';

  @override
  String get soundsNo => 'Nein';

  @override
  String get soundsWhatWasIt => 'Was war es?';

  @override
  String get soundsSomethingElse => 'Etwas anderes';

  @override
  String get soundsAskSnoring => 'War das Schnarchen?';

  @override
  String get soundsAskCough => 'War das ein Husten?';

  @override
  String get soundsAskSpeech => 'War das Sprechen?';

  @override
  String get soundsAskNoise => 'War das ein lautes Geräusch?';

  @override
  String get soundsKindSnoring => 'Schnarchen';

  @override
  String get soundsKindCough => 'Husten';

  @override
  String get soundsKindSpeech => 'Sprechen';

  @override
  String get soundsKindNoise => 'Lautes Geräusch';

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
    return '$kind · $amount · Art unbekannt';
  }

  @override
  String get soundsChipAll => 'Alle';

  @override
  String get soundsChipNoise => 'Lärm';

  @override
  String get soundsNoClipsSnoring => 'Keine Schnarch-Clips mehr.';

  @override
  String get soundsNoClipsCough => 'Keine Husten-Clips mehr.';

  @override
  String get soundsNoClipsSpeech => 'Keine Sprech-Clips mehr.';

  @override
  String get soundsNoClipsNoise => 'Keine Clips von lauten Geräuschen mehr.';

  @override
  String get soundsNoneSnoring => 'Kein Schnarchen gehört.';

  @override
  String get soundsNoneCough => 'Kein Husten gehört.';

  @override
  String get soundsNoneSpeech => 'Kein Sprechen gehört.';

  @override
  String get soundsNoneNoise => 'Keine lauten Geräusche gehört.';

  @override
  String soundsSpan(String from, String to) {
    return '$from–$to';
  }

  @override
  String get soundsPageTitle => 'Nachtgeräusche';

  @override
  String get soundsDeleteFailed =>
      'Der Clip konnte nicht gelöscht werden. Versuch es erneut.';

  @override
  String get soundsNightGoneTitle => 'Diese Nacht ist weg';

  @override
  String get soundsNightGoneMessage => 'Vielleicht wurde sie gelöscht.';

  @override
  String get soundsBack => 'Zurück';

  @override
  String get soundsNightFailedTitle => 'Die Nacht konnte nicht geöffnet werden';

  @override
  String get soundsNightFailedMessage => 'Geh zurück und versuch es erneut.';

  @override
  String soundsHeaderClips(String night, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$night · $count Clips',
      one: '$night · 1 Clip',
    );
    return '$_temp0';
  }

  @override
  String soundsHeaderSounds(String night, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$night · $count Geräusche',
      one: '$night · 1 Geräusch',
    );
    return '$_temp0';
  }

  @override
  String get soundsClipsOff =>
      'Clips sind aus, daher lassen sich diese Geräusche nicht abspielen.';

  @override
  String get soundsSettingsLink => 'Einstellungen';

  @override
  String soundsMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count weitere Geräusche.',
      one: '1 weiteres Geräusch.',
    );
    return '$_temp0';
  }

  @override
  String get soundsPlay => 'Abspielen';

  @override
  String get soundsDelete => 'Löschen';

  @override
  String soundsDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Geräusche gelöscht',
      one: 'Clip gelöscht',
    );
    return '$_temp0';
  }

  @override
  String get soundsUndo => 'Widerrufen';

  @override
  String soundsClipPlace(String time, int index, int total) {
    return '$time · $index von $total';
  }

  @override
  String get soundsClipNotPlayed =>
      'Dieser Clip konnte nicht abgespielt werden.';

  @override
  String soundsDeleteSounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Geräusche löschen',
      one: 'Löschen',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardTitle => 'Geräusche';

  @override
  String soundsCardShaded(String spans) {
    return 'Schattiert: Deine Klänge liefen, $spans.';
  }

  @override
  String soundsCardPlayedSpan(String from, String to) {
    return '$from – $to';
  }

  @override
  String get soundsCardAllNight =>
      'Deine Klänge liefen die ganze Nacht, daher wurde nicht auf Geräusche der Nacht gehört.';

  @override
  String get soundsCardListen => 'Die Nacht anhören';

  @override
  String get soundsCardSee => 'Geräusche der Nacht ansehen';

  @override
  String soundsCardClips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Clips',
      one: '1 Clip',
    );
    return '$_temp0';
  }

  @override
  String soundsCardSounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Geräusche',
      one: '1 Geräusch',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardNone => 'Keine';

  @override
  String get soundsCardWearable =>
      'Um Schnarchen und Sprechen zu hören, starte die Nacht unter Heute Nacht mit dem Handy auf dem Bett.';

  @override
  String get soundsCardQuiet =>
      'Eine ruhige Nacht. Kein Schnarchen, Husten oder Sprechen gehört.';

  @override
  String get soundsCardSnoring => 'Schnarchen';

  @override
  String soundsCardCoughs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Husten',
      one: 'Husten',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardTalking => 'Sprechen';

  @override
  String soundsCardNoises(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Laute Geräusche',
      one: 'Lautes Geräusch',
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
  String get soundsActivityPlay => 'Abspielen';

  @override
  String get soundsActivityStop => 'Stopp';

  @override
  String get soundscapeMixSaved => 'Mix gesichert.';

  @override
  String get soundscapeMixNotSaved => 'Der Mix konnte nicht gesichert werden.';

  @override
  String get soundscapeTryAgain => 'Erneut versuchen';

  @override
  String get soundscapeNotPlayed =>
      'Die Klänge konnten nicht abgespielt werden.';

  @override
  String soundscapeNotDownloadedNamed(String name) {
    return '$name konnte nicht geladen werden.';
  }

  @override
  String get soundscapeNotDownloaded =>
      'Die Klänge konnten nicht geladen werden.';

  @override
  String get soundscapeGettingSounds => 'Klänge werden geladen';

  @override
  String get soundscapeStopSounds => 'Klänge stoppen';

  @override
  String get soundscapePlaySounds => 'Klänge abspielen';

  @override
  String get soundscapeSaveMix => 'Mix sichern';

  @override
  String get soundscapeAllNight => 'Ganze Nacht';

  @override
  String get soundscapeTimerTitle => 'Klänge stoppen nach';

  @override
  String get soundscapeAllSoundsTitle => 'Alle Klänge';

  @override
  String get soundscapeAllSoundsMessage =>
      'Tippe auf einen Klang, um ihn deinem Mix hinzuzufügen.';

  @override
  String get soundscapeMixFullLead => 'Dein Mix ist voll.';

  @override
  String soundscapeMixFullMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Er fasst $count Klänge: Nimm einen aus dem Ring, um einen anderen hinzuzufügen.',
    );
    return '$_temp0';
  }

  @override
  String soundscapeMinutesLeft(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'noch $minutes Min.',
      one: 'noch 1 Min.',
    );
    return '$_temp0';
  }

  @override
  String soundscapeControlLine(String title, String left) {
    return '$title · $left';
  }

  @override
  String soundscapeGetting(String title) {
    return '$title wird geladen';
  }

  @override
  String soundscapePause(String title) {
    return '$title pausieren';
  }

  @override
  String soundscapePlay(String title) {
    return '$title abspielen';
  }

  @override
  String get soundscapeCardTitle => 'Klänge';

  @override
  String soundscapeCardOn(String title, String timer) {
    return 'Klänge: $title, $timer';
  }

  @override
  String soundscapeCardOffLabel(String title) {
    return 'Klänge: $title, aus';
  }

  @override
  String get soundscapeCardOff => 'Aus';

  @override
  String get soundscapeCardAllNight =>
      'Deine Klänge spielen die ganze Nacht, daher wird heute Nacht nicht auf Geräusche gehört.';

  @override
  String get soundscapePageFailedTitle =>
      'Klänge konnten nicht geöffnet werden';

  @override
  String get soundscapePageFailedMessage =>
      'Schließ die App und öffne sie erneut.';

  @override
  String get soundscapePageLabel => 'KLÄNGE';

  @override
  String get soundscapePlaybackChannel => 'Klänge';

  @override
  String get soundscapePlaybackTitle => 'Deine Klänge laufen';

  @override
  String get soundscapeSaveMixTitle => 'Mix sichern';

  @override
  String get soundscapeSaveMixMessage => 'Gib deinem Mix einen Namen.';

  @override
  String get soundscapeRenameMixTitle => 'Mix umbenennen';

  @override
  String get soundscapeRenameMixMessage => 'Gib diesem Mix einen neuen Namen.';

  @override
  String get soundscapeMixNameLabel => 'Name';

  @override
  String get soundscapeMixNameSave => 'Sichern';

  @override
  String get soundscapeMixRename => 'Umbenennen';

  @override
  String get soundscapeMixDelete => 'Löschen';

  @override
  String get soundscapeMixDeleted => 'Mix gelöscht.';

  @override
  String get soundscapeUndo => 'Widerrufen';

  @override
  String get soundscapeMixNotDeleted => 'Der Mix konnte nicht gelöscht werden.';

  @override
  String soundscapeMixesFull(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Du hast $count gesicherte Mixe. Lösch einen, um einen weiteren zu sichern.',
      one:
          'Du hast $count gesicherten Mix. Lösch ihn, um einen weiteren zu sichern.',
    );
    return '$_temp0';
  }

  @override
  String get soundscapeMixOptionsHint => 'Umbenennen oder löschen';

  @override
  String get subscriptionPlanMonthly => 'Monatlich';

  @override
  String get subscriptionPlanYearly => 'Jährlich';

  @override
  String get subscriptionPlanLifetime => 'Lebenslang';

  @override
  String subscriptionPerMonth(String price) {
    return '$price/Monat';
  }

  @override
  String subscriptionPerYear(String price) {
    return '$price/Jahr';
  }

  @override
  String get subscriptionTitle => 'Hol dir GoodNight';

  @override
  String get subscriptionTitleTrial => 'GoodNight gratis testen';

  @override
  String get subscriptionSubscribe => 'Abonnieren';

  @override
  String subscriptionTryFor(String price) {
    return 'Für $price testen';
  }

  @override
  String subscriptionTermsMonthly(String price) {
    return '$price. Verlängert sich monatlich bis zur Kündigung.';
  }

  @override
  String subscriptionTermsYearly(String price) {
    return '$price. Verlängert sich jährlich bis zur Kündigung.';
  }

  @override
  String subscriptionTermsTrialMonthly(String trial, String price) {
    return '$trial gratis, danach $price. Verlängert sich monatlich bis zur Kündigung.';
  }

  @override
  String subscriptionTermsTrialYearly(String trial, String price) {
    return '$trial gratis, danach $price. Verlängert sich jährlich bis zur Kündigung.';
  }

  @override
  String subscriptionDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tage',
      one: '1 Tag',
    );
    return '$_temp0';
  }

  @override
  String subscriptionWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Wochen',
      one: '1 Woche',
    );
    return '$_temp0';
  }

  @override
  String subscriptionMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Monate',
      one: '1 Monat',
    );
    return '$_temp0';
  }

  @override
  String subscriptionYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Jahre',
      one: '1 Jahr',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTrialChip(String trial) {
    return '$trial gratis';
  }

  @override
  String get subscriptionNoTrial => 'kein Test';

  @override
  String get subscriptionToday => 'Heute';

  @override
  String get subscriptionTodayFree => 'Voller Zugriff, gratis';

  @override
  String subscriptionDay(int day) {
    return 'Tag $day';
  }

  @override
  String get subscriptionReminderLine =>
      'Wir erinnern dich zwei Tage vor dem Ende';

  @override
  String get subscriptionCheckDate => 'Prüf das Datum in den Einstellungen';

  @override
  String subscriptionChargeLine(String price) {
    return '$price beginnt, außer du kündigst';
  }

  @override
  String subscriptionTodayPaid(String price) {
    return '$price, voller Zugriff';
  }

  @override
  String get subscriptionEveryMonth => 'Jeden Monat';

  @override
  String get subscriptionEveryYear => 'Jedes Jahr';

  @override
  String subscriptionRenewsLine(String price) {
    return '$price verlängert sich, bis du kündigst';
  }

  @override
  String subscriptionNothingBefore(int day) {
    return 'Jederzeit kündbar. Vor Tag $day wird nichts berechnet.';
  }

  @override
  String get subscriptionCancelInSettings =>
      'Jederzeit in den Einstellungen kündbar.';

  @override
  String subscriptionFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count-tägige Gratis-Testphase',
      one: 'eintägige Gratis-Testphase',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count-wöchige Gratis-Testphase',
      one: 'einwöchige Gratis-Testphase',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count-monatige Gratis-Testphase',
      one: 'einmonatige Gratis-Testphase',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count-jährige Gratis-Testphase',
      one: 'einjährige Gratis-Testphase',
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
    return 'Die $trial gibt es beim Plan $trialPlan. $plan beginnt heute für $price.';
  }

  @override
  String subscriptionWinBackElsewhere(
    String trialPlan,
    String length,
    String plan,
    String price,
  ) {
    return 'Beim Plan $trialPlan gibt es $length gratis. $plan beginnt heute für $price.';
  }

  @override
  String get subscriptionShieldTitle => 'Nichts berechnet';

  @override
  String subscriptionShieldLine(int day) {
    return 'vor Tag $day';
  }

  @override
  String get subscriptionShieldCancelTitle => 'Kündigen';

  @override
  String get subscriptionShieldCancelLine => 'jederzeit';

  @override
  String subscriptionShieldRemind(int day, String price, int reminder) {
    return 'Gratis bis Tag $day, danach $price, außer du kündigst. Wir erinnern dich an Tag $reminder.';
  }

  @override
  String subscriptionShieldCheckDate(int day, String price) {
    return 'Gratis bis Tag $day, danach $price, außer du kündigst. Prüf das Datum in den Einstellungen.';
  }

  @override
  String subscriptionShieldFree(int day, String price) {
    return 'Gratis bis Tag $day, danach $price, außer du kündigst.';
  }

  @override
  String subscriptionShieldMonthly(String price) {
    return '$price heute, danach jeden Monat, bis du kündigst.';
  }

  @override
  String subscriptionShieldYearly(String price) {
    return '$price heute, danach jedes Jahr, bis du kündigst.';
  }

  @override
  String get subscriptionNothingToRestore =>
      'Kein Abo zum Wiederherstellen gefunden.';

  @override
  String get subscriptionNotEntitled =>
      'Dein Kauf ist durchgegangen, aber noch nicht aktiv. Versuch es mit „Wiederherstellen“.';

  @override
  String get subscriptionPending =>
      'Warte auf Genehmigung. GoodNight öffnet sich, sobald sie erteilt ist.';

  @override
  String get subscriptionOffline =>
      'Du bist offline. Verbinde dich und versuch es erneut.';

  @override
  String get subscriptionStoreUnavailable =>
      'Käufe sind auf diesem Gerät nicht verfügbar.';

  @override
  String get subscriptionPlanUnavailable =>
      'Dieser Plan ist gerade nicht verfügbar.';

  @override
  String get subscriptionAlreadyOwned =>
      'Du hast diesen Plan bereits. Versuch es mit „Wiederherstellen“.';

  @override
  String get subscriptionFailed =>
      'Etwas ist schiefgelaufen. Versuch es erneut.';

  @override
  String get subscriptionFinishFailed =>
      'Konnte nicht abgeschlossen werden. Versuch es erneut.';

  @override
  String get subscriptionTryAgain => 'Erneut versuchen';

  @override
  String get subscriptionLastStep => 'Letzter Schritt';

  @override
  String get subscriptionLoadFailedTitle =>
      'Die Pläne konnten nicht geladen werden';

  @override
  String get subscriptionLoadFailedMessage =>
      'Prüf deine Verbindung und versuch es erneut.';

  @override
  String get subscriptionRestore => 'Wiederherstellen';

  @override
  String get subscriptionRestoring => 'Wird wiederhergestellt …';

  @override
  String get subscriptionTerms => 'Bedingungen';

  @override
  String get subscriptionPrivacy => 'Datenschutz';

  @override
  String get subscriptionReminderChannel => 'Gratiszeitraum-Erinnerung';

  @override
  String get subscriptionReminderChannelInfo =>
      'Ein Hinweis zwei Tage, bevor dein Gratiszeitraum endet.';

  @override
  String get subscriptionReminderTitle =>
      'Dein Gratiszeitraum endet in zwei Tagen';

  @override
  String get subscriptionReminderBody =>
      'Wenn du heute kündigst, wird nichts berechnet.';

  @override
  String subscriptionRowTitle(String plan) {
    return 'GoodNight $plan';
  }

  @override
  String subscriptionEnds(String date) {
    return 'Endet am $date';
  }

  @override
  String subscriptionFreeUntil(String date) {
    return 'Gratis bis $date';
  }

  @override
  String subscriptionFreeUntilThen(String date, String price) {
    return 'Gratis bis $date, danach $price';
  }

  @override
  String subscriptionRenews(String date) {
    return 'Verlängert sich am $date';
  }

  @override
  String subscriptionRenewsAt(String date, String price) {
    return 'Verlängert sich am $date für $price';
  }

  @override
  String get subscriptionBillingIssue =>
      'Dein Store konnte die letzte Zahlung nicht einziehen. Aktualisiere sie unter Abo verwalten.';

  @override
  String get subscriptionManageFailed =>
      'Die Abos deines Stores konnten nicht geöffnet werden.';

  @override
  String get subscriptionSection => 'Abo';

  @override
  String get subscriptionManage => 'Abo verwalten';

  @override
  String get subscriptionDeleteTitle => 'Du hast ein aktives Abo';

  @override
  String get subscriptionDeleteMessage =>
      'Das Löschen deines Accounts kündigt es nicht. Dein Store rechnet weiter ab, bis du es dort kündigst.';

  @override
  String get subscriptionDeleteContinue => 'Weiter zum Löschen';

  @override
  String subscriptionStartFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Gratis-Tage starten',
      one: 'Gratis-Tag starten',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Gratis-Wochen starten',
      one: 'Gratis-Woche starten',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Gratis-Monate starten',
      one: 'Gratis-Monat starten',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Gratis-Jahre starten',
      one: 'Gratis-Jahr starten',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Voller Zugriff, $count Tage gratis',
      one: 'Voller Zugriff, einen Tag gratis',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Voller Zugriff, $count Wochen gratis',
      one: 'Voller Zugriff, eine Woche gratis',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Voller Zugriff, $count Monate gratis',
      one: 'Voller Zugriff, einen Monat gratis',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Voller Zugriff, $count Jahre gratis',
      one: 'Voller Zugriff, ein Jahr gratis',
    );
    return '$_temp0';
  }

  @override
  String subscriptionWinBackChip(String length) {
    return 'Willkommen zurück · $length gratis';
  }

  @override
  String subscriptionNothingBeforeDate(String date) {
    return 'Jederzeit kündbar. Vor dem $date wird nichts berechnet.';
  }

  @override
  String subscriptionShieldLineDate(String date) {
    return 'vor dem $date';
  }

  @override
  String subscriptionShieldRemindDate(
    String date,
    String price,
    String reminder,
  ) {
    return 'Gratis bis $date, danach $price, außer du kündigst. Am $reminder erinnern wir dich daran.';
  }

  @override
  String subscriptionShieldCheckSettingsDate(String date, String price) {
    return 'Gratis bis $date, danach $price, außer du kündigst. Prüf das Datum in den Einstellungen.';
  }

  @override
  String subscriptionShieldFreeDate(String date, String price) {
    return 'Gratis bis $date, danach $price, außer du kündigst.';
  }

  @override
  String sunUpSince(String time) {
    return 'Die Sonne ist seit $time aufgegangen.';
  }

  @override
  String sunUpSinceAbout(String time) {
    return 'Die Sonne ist seit etwa $time aufgegangen.';
  }

  @override
  String sunSunriseAt(String time) {
    return 'Sonnenaufgang um $time.';
  }

  @override
  String sunSunriseAtAbout(String time) {
    return 'Sonnenaufgang um etwa $time.';
  }

  @override
  String get sunDaylightNow =>
      'Zehn Minuten Tageslicht jetzt helfen dir, heute Nacht zu schlafen.';

  @override
  String get sunDaylightSoon =>
      'Zehn Minuten Tageslicht kurz danach helfen dir, heute Nacht zu schlafen.';

  @override
  String get sunSection => 'Sonne und Himmel';

  @override
  String get sunEstimated => 'Sonnenzeiten sind geschätzt.';

  @override
  String get sunAllowLocationMessage =>
      'Erlaube den Standort für deinen eigenen Sonnenauf- und -untergang.';

  @override
  String get sunAllowLocation => 'Standort erlauben';

  @override
  String get sunTimes => 'Sonnenzeiten';

  @override
  String get sunNotKnownYet => 'Noch unbekannt';

  @override
  String get sunUpAllDay => 'Sonne den ganzen Tag oben';

  @override
  String get sunDownAllDay => 'Sonne den ganzen Tag unten';

  @override
  String sunAllDayFromTimeZone(String times) {
    return '$times, aus deiner Zeitzone';
  }

  @override
  String sunTimesFromTimeZone(String sunrise, String sunset) {
    return 'Etwa $sunrise und $sunset, aus deiner Zeitzone';
  }

  @override
  String get sunFromLocation => 'Aus deinem Standort';

  @override
  String sunTimesValue(String sunrise, String sunset) {
    return '$sunrise · $sunset';
  }

  @override
  String get tonightGoodMorning => 'Guten Morgen';

  @override
  String get tonightGoodAfternoon => 'Guten Tag';

  @override
  String get tonightGoodEvening => 'Guten Abend';

  @override
  String get tonightCheckIn => 'Check-in';

  @override
  String get tonightSeeNight => 'Meine Nacht ansehen';

  @override
  String get tonightStartSleep => 'Schlaf starten';

  @override
  String tonightSourceAppleWatch(String source) {
    return 'Apple Watch · über $source';
  }

  @override
  String tonightSourceWatch(String source) {
    return 'Deine Uhr · über $source';
  }

  @override
  String get tonightTitle => 'Heute Nacht';

  @override
  String tonightLastNightScore(int score) {
    return 'Letzte Nacht $score';
  }

  @override
  String get tonightAllowMicrophone => 'Erlaube das Mikrofon';

  @override
  String tonightNoPhoneWatch(String link) {
    return 'Deine Nächte kommen von deiner Uhr. $link, um auch mit dem Handy zu messen.';
  }

  @override
  String tonightNoPhoneJournal(String link) {
    return 'Deine Nächte kommen aus dem Tagebuch. $link, um mit dem Handy zu messen.';
  }

  @override
  String get tonightLastNight => 'Letzte Nacht';

  @override
  String tonightTimeRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get tonightAsleep => 'geschlafen';

  @override
  String get tonightInBed => 'im Bett';

  @override
  String get tonightToFallAsleep => 'zum Einschlafen';

  @override
  String get tonightEstimated => 'Vom Handy geschätzt';

  @override
  String get tonightTargetsSaveFailed =>
      'Deine Schlafziele konnten nicht gespeichert werden.';

  @override
  String get tonightBedSheetTitle => 'Schlafenszeit';

  @override
  String tonightBedOutOfRange(String earliest, String latest) {
    return 'Die Schlafenszeit muss zwischen $earliest und $latest liegen.';
  }

  @override
  String get tonightSave => 'Sichern';

  @override
  String get trackedNightWakeUpBy => 'Aufwachen bis';

  @override
  String trackedNightWakeUpByTime(String time) {
    return 'Aufwachen bis $time';
  }

  @override
  String get trackedNightAlarmOff => 'Aus';

  @override
  String get trackedNightAlarmTonight => 'Wecker heute Nacht';

  @override
  String get trackedNightWindowOff => 'Aus';

  @override
  String trackedNightAlarmTooLate(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Kann höchstens $hours Stunden nach deinem Start klingeln.',
      one: 'Kann höchstens 1 Stunde nach deinem Start klingeln.',
    );
    return '$_temp0';
  }

  @override
  String trackedNightSmartWindow(String from, String wake) {
    return 'Zwischen $from und $wake, in deinem leichtesten Moment.';
  }

  @override
  String get trackedNightAlarmNotificationsOff =>
      'Mitteilungen sind aus: Schlummern und Stopp nur in der App.';

  @override
  String get trackedNightNoAlarmTonight =>
      'Heute Nacht kein Wecker. Beende die Nacht morgens selbst.';

  @override
  String get trackedNightWakeSheetMessage =>
      'Smartes Wecken kann früher klingeln, nie später.';

  @override
  String trackedNightWakeTooLate(int hours, String latest) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other:
          'Kann höchstens $hours Stunden nach deinem Start klingeln. Im Moment spätestens um $latest.',
      one:
          'Kann höchstens 1 Stunde nach deinem Start klingeln. Im Moment spätestens um $latest.',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightSave => 'Sichern';

  @override
  String get trackedNightCheckInOpenFailedTitle =>
      'Die Nacht konnte nicht geöffnet werden';

  @override
  String get trackedNightCheckInOpenFailedMessage =>
      'Geh zurück und versuch es erneut.';

  @override
  String get trackedNightBack => 'Zurück';

  @override
  String get trackedNightFinishFailed =>
      'Die Nacht konnte nicht abgeschlossen werden. Versuch es erneut.';

  @override
  String get trackedNightFinishFailedLater =>
      'Die Nacht konnte nicht abgeschlossen werden. Versuch es erneut oder geh zurück: Sie wird beim nächsten Öffnen von GoodNight abgeschlossen.';

  @override
  String get trackedNightBackToTonight => 'Zurück zu Heute Nacht';

  @override
  String get trackedNightGoodMorning => 'Guten Morgen';

  @override
  String get trackedNightHowDoYouFeel => 'Wie fühlst du dich?';

  @override
  String trackedNightCheckInNight(String night, String start, String end) {
    return '$night · $start – $end';
  }

  @override
  String get trackedNightNoteLabel => 'Notiz';

  @override
  String get trackedNightNoteHint => 'Etwas zur Nacht? (optional)';

  @override
  String get trackedNightSeeMyNight => 'Meine Nacht ansehen';

  @override
  String get trackedNightTagsTonight => 'Heute Nacht';

  @override
  String trackedNightTagsHealthSource(String store) {
    return 'Trainings und Schritte kommen aus $store.';
  }

  @override
  String get trackedNightTagsTitle => 'Tags';

  @override
  String get trackedNightTagsEdit => 'Bearbeiten';

  @override
  String get trackedNightTagsNone => 'Keine Tags für diese Nacht.';

  @override
  String trackedNightWorkoutAt(String time) {
    return 'Training $time';
  }

  @override
  String trackedNightWorkoutFrom(String time, String store) {
    return 'Training $time kam aus $store.';
  }

  @override
  String get trackedNightDone => 'Fertig';

  @override
  String get trackedNightDeleteFailed =>
      'Die Nacht konnte nicht gelöscht werden. Versuch es erneut.';

  @override
  String get trackedNightAnswerSaveFailed =>
      'Deine Antwort konnte nicht gespeichert werden. Versuch es erneut.';

  @override
  String get trackedNightTagsSaveFailed =>
      'Die Tags konnten nicht gespeichert werden. Versuch es erneut.';

  @override
  String get trackedNightGoneTitle => 'Diese Nacht ist weg';

  @override
  String get trackedNightGoneMessage => 'Vielleicht wurde sie gelöscht.';

  @override
  String trackedNightStoppedPartial(String time) {
    return 'Gestoppt um $time · Teilnacht';
  }

  @override
  String get trackedNightWhy => 'Warum';

  @override
  String get trackedNightSources => 'Quellen';

  @override
  String get trackedNightHowWeMeasure => 'So messen wir';

  @override
  String trackedNightInterruptedBanner(String time) {
    return 'GoodNight hat um $time gestoppt, daher wurde der Rest der Nacht nicht gemessen. Das ist, was erfasst wurde.';
  }

  @override
  String get trackedNightNoMovementTitle => 'Keine Bewegung gespürt';

  @override
  String get trackedNightNoMovementMessage =>
      'Leg das Handy heute Nacht auf die Matratze neben dein Kissen, mit dem Display nach unten.';

  @override
  String get trackedNightStages => 'Phasen';

  @override
  String trackedNightMeasuredSpan(String start, String end) {
    return '$start – $end gemessen';
  }

  @override
  String trackedNightInBed(String duration) {
    return '$duration im Bett';
  }

  @override
  String get trackedNightFeltAwful => 'Du hast dich furchtbar gefühlt';

  @override
  String get trackedNightFeltPoor => 'Du hast dich schlecht gefühlt';

  @override
  String get trackedNightFeltOkay => 'Du hast dich okay gefühlt';

  @override
  String get trackedNightFeltGood => 'Du hast dich gut gefühlt';

  @override
  String get trackedNightFeltGreat => 'Du hast dich super gefühlt';

  @override
  String get trackedNightDeleteNight => 'Nacht löschen';

  @override
  String trackedNightAsleepUntil(String time) {
    return 'Geschlafen bis $time';
  }

  @override
  String get trackedNightTimeAsleep => 'Schlafdauer';

  @override
  String get trackedNightFellAsleepIn => 'Eingeschlafen in';

  @override
  String get trackedNightNotRecorded => 'Nicht erfasst';

  @override
  String get trackedNightNeverSettled => 'Nie zur Ruhe gekommen';

  @override
  String get trackedNightEfficiency => 'Effizienz';

  @override
  String trackedNightEfficiencyValue(int percent) {
    return '$percent %';
  }

  @override
  String get trackedNightWokeUp => 'Aufgewacht';

  @override
  String trackedNightAwakenings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count-mal',
      one: '1-mal',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightLowestHeartRate => 'Niedrigste Herzfrequenz';

  @override
  String trackedNightHeartRateValue(int rate) {
    return '$rate S/min';
  }

  @override
  String get trackedNightHeartRateVariability => 'Herzfrequenzvariabilität';

  @override
  String trackedNightHrvValue(int milliseconds) {
    return '$milliseconds ms';
  }

  @override
  String get trackedNightHowWeMeasureMessage =>
      'Schlafphasen vom Handy sind Schätzungen.';

  @override
  String get trackedNightGotIt => 'Verstanden';

  @override
  String get trackedNightMovementTitle => 'Bewegung';

  @override
  String get trackedNightMovementBody =>
      'Auf der Matratze spürt das Handy, wenn du dich drehst. Lange ruhige Phasen zählen als leichter oder tiefer Schlaf.';

  @override
  String get trackedNightSoundTitle => 'Geräusche';

  @override
  String get trackedNightSoundBody =>
      'Das Mikrofon hört, wie laut der Raum ist.';

  @override
  String get trackedNightEstimateTitle => 'Eine Schätzung, keine Diagnose';

  @override
  String get trackedNightEstimateBody =>
      'Ein Handy kann REM-Schlaf nicht erkennen. Eine Uhr mit Herzfrequenzsensor misst genauer.';

  @override
  String trackedNightSourcesMessage(String watch, String store) {
    return '$watch hat diese Nacht gemessen. GoodNight hat sie aus $store gelesen.';
  }

  @override
  String trackedNightSourcesStages(String watch) {
    return 'Von $watch, die mit deiner Herzfrequenz misst.';
  }

  @override
  String trackedNightSourcesTimesOnly(String watch) {
    return '$watch hat die Zeiten deines Schlafs geliefert, keine Phasen.';
  }

  @override
  String get trackedNightSourcesHeartRateTitle => 'Herzfrequenz';

  @override
  String trackedNightSourcesHeartRate(String watch, String store) {
    return 'Von $watch, gelesen aus $store.';
  }

  @override
  String get trackedNightSourcesSoundsTitle => 'Geräusche';

  @override
  String get trackedNightSourcesSoundsPhone => 'Vom Handy auf deinem Bett.';

  @override
  String get trackedNightSourcesSoundsNone =>
      'Starte die Nacht unter Heute Nacht mit dem Handy auf dem Bett, um Schnarchen und Sprechen zu hören.';

  @override
  String get trackedNightSourcePhoneLowSignal =>
      'Handy · nur Zeiten, keine Phasen';

  @override
  String get trackedNightSourcePhoneTimes => 'Handy · nur Zeiten';

  @override
  String get trackedNightSourcePhoneStages => 'Handy · Phasen geschätzt';

  @override
  String get trackedNightSourceManual => 'Manuell · nur Zeiten';

  @override
  String trackedNightSourceHealthTimes(String store) {
    return '$store · nur Zeiten';
  }

  @override
  String trackedNightSourceWatch(String watch, String store) {
    return '$watch · über $store';
  }

  @override
  String trackedNightSourceWatchTimes(String watch, String store) {
    return '$watch · über $store · nur Zeiten';
  }

  @override
  String trackedNightTitle(String weekday) {
    return '${weekday}nacht';
  }

  @override
  String trackedNightOlderTitle(String weekday, String date) {
    return '$weekday, $date';
  }

  @override
  String get trackedNightScorePartial => 'Teilweise';

  @override
  String get trackedNightScorePoor => 'Schwach';

  @override
  String get trackedNightScoreFair => 'Mäßig';

  @override
  String get trackedNightScoreGood => 'Gut';

  @override
  String get trackedNightScoreGreat => 'Super';

  @override
  String get trackedNightScoreTooShort => 'Zu kurz';

  @override
  String get trackedNightMicrophoneDenied =>
      'Schalte das Mikrofon in den Einstellungen ein, um die Nacht zu messen.';

  @override
  String get trackedNightAlarmUnsupported =>
      'Dieses Handy kann den Wecker nicht stellen. Schalte ihn heute Nacht aus.';

  @override
  String get trackedNightStartFailed =>
      'Die Nacht konnte nicht gestartet werden. Versuch es erneut.';

  @override
  String get trackedNightNotificationsOffTitle => 'Mitteilungen sind aus';

  @override
  String get trackedNightNotificationsOffMessage =>
      'Der Wecker klingelt trotzdem, aber dein gesperrtes Handy zeigt kein Schlummern oder Stopp. Schalte sie ein, um ihn vom Sperrbildschirm aus zu stoppen.';

  @override
  String get trackedNightTurnOn => 'Einschalten';

  @override
  String get trackedNightStartAnyway => 'Trotzdem starten';

  @override
  String get trackedNightSetupTitle => 'Bevor du schläfst';

  @override
  String get trackedNightPlacementTitle => 'Handy auf die Matratze';

  @override
  String get trackedNightPlacementMessage =>
      'Neben dein Kissen, Display nach unten. Es spürt deine Bewegungen und hört den Raum.';

  @override
  String get trackedNightCharging =>
      'Wird geladen. Du bist bereit für die Nacht.';

  @override
  String get trackedNightPlugInTitle => 'Ladegerät anschließen';

  @override
  String get trackedNightPlugInMessage =>
      'Die ganze Nacht zu messen, braucht viel Akku.';

  @override
  String get trackedNightStart => 'Starten';

  @override
  String get trackedNightShortTitle => 'Eine kurze';

  @override
  String trackedNightShortMessage(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other:
          '$minutes Minuten sind zu kurz, um eine Nacht zu messen. Verwerfen?',
      one: '1 Minute ist zu kurz, um eine Nacht zu messen. Verwerfen?',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightDiscard => 'Verwerfen';

  @override
  String get trackedNightKeepIt => 'Behalten';

  @override
  String get trackedNightDiscardFailed =>
      'Die Nacht konnte nicht verworfen werden.';

  @override
  String trackedNightNotKept(String day) {
    return 'Nicht behalten: Am $day gibt es schon eine Nacht';
  }

  @override
  String get trackedNightNoAlarm => 'Kein Wecker';

  @override
  String trackedNightSmartFrom(String time) {
    return 'Smart ab $time';
  }

  @override
  String trackedNightRingsAgainAt(String time) {
    return 'Klingelt wieder um $time';
  }

  @override
  String trackedNightWakeUpByRangAt(String wake, String rang) {
    return 'Aufwachen bis $wake · klingelte um $rang';
  }

  @override
  String trackedNightRangAt(String time) {
    return 'klingelte um $time';
  }

  @override
  String get trackedNightSnoozed => 'Schlummert';

  @override
  String trackedNightSnooze(String duration) {
    return 'Schlummern $duration';
  }

  @override
  String get trackedNightNoSnoozesLeft => 'Kein Schlummern mehr übrig';

  @override
  String get trackedNightHoldToStop => 'Halten zum Stoppen';
}
