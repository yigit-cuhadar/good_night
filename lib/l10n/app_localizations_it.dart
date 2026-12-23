// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get accountDeleteRemovesData => 'I tuoi dati nell\'app';

  @override
  String accountDeleteRemovesSignIn(String email) {
    return 'Il tuo accesso ($email)';
  }

  @override
  String get accountDeleteSubscriptionNote =>
      'Questo non annulla il tuo abbonamento: l\'addebito continua tramite il tuo store finché non lo annulli lì.';

  @override
  String get accountDeleteTitle => 'Elimina account';

  @override
  String get accountDeleteGuestTitle => 'Elimina i miei dati';

  @override
  String get accountDeleteIntro =>
      'Questo elimina definitivamente dai nostri server, subito:';

  @override
  String get accountDeleteAfter =>
      'Verrà effettuata la disconnessione. L\'operazione non può essere annullata.';

  @override
  String get accountDeleteAlmostDone =>
      'Quasi fatto: i tuoi dati sono stati eliminati, ma il tuo accesso non ancora. Riprova per completare.';

  @override
  String get accountDeleteFinish => 'Riprova';

  @override
  String get accountDeleteConfirmTitle => 'Eliminare tutto?';

  @override
  String get accountDeleteConfirmBody => 'I tuoi dati spariranno per sempre.';

  @override
  String get accountDeleteConfirmAppleBody =>
      'I tuoi dati spariranno per sempre. Accedi con Apple per confermare.';

  @override
  String get accountDeleteConfirm => 'Elimina';

  @override
  String get accountDeleteSignInTitle => 'Conferma che sei tu';

  @override
  String get accountDeletePasswordBody =>
      'Inserisci la password per eliminare il tuo account.';

  @override
  String get accountDeleteSignInBody =>
      'Accedi di nuovo per eliminare il tuo account.';

  @override
  String get accountDeleteSignInGoogleBody =>
      'Accedi di nuovo con Google per eliminare il tuo account.';

  @override
  String get accountDeleteSignInAppleBody =>
      'Accedi di nuovo con Apple per eliminare il tuo account.';

  @override
  String get accountDeleteSignInOr => 'oppure';

  @override
  String get accountDeleteUnavailable =>
      'L\'eliminazione degli account non è ancora disponibile, quindi non è stato eliminato nulla.';

  @override
  String get accountDeleteOffline =>
      'Sei offline, quindi non è stato eliminato nulla. Connettiti a internet e riprova.';

  @override
  String get accountDeletePasswordWrong => 'La password non è corretta';

  @override
  String get accountDeleteOtherAccount =>
      'È un account diverso. Accedi con quello che usi qui.';

  @override
  String get accountDeleteTooManyRequests =>
      'Troppi tentativi. Riprova più tardi';

  @override
  String get accountDeleteFailed =>
      'Impossibile eliminare i tuoi dati. Riprova';

  @override
  String get accountPrivacyTitle => 'Privacy';

  @override
  String get accountPrivacyShareUsage => 'Condividi dati di utilizzo';

  @override
  String get accountPrivacyShareUsageInfo =>
      'Utilizzo, report sugli arresti anomali e risultati delle notti';

  @override
  String get accountPrivacyPolicy => 'Informativa sulla privacy';

  @override
  String get accountPrivacySaveFailed =>
      'Impossibile salvare la tua scelta. Riprova';

  @override
  String get accountDeleteAlmostDoneTitle => 'Quasi fatto';

  @override
  String get accountDeleteAlmostDoneBody =>
      'i tuoi dati sono stati eliminati, ma il tuo accesso non ancora. Riprova per completare.';

  @override
  String get accountKeepNightsTitle => 'Conserva le tue notti';

  @override
  String get accountKeepNightsMessage =>
      'Con un account conservi le tue notti se cambi telefono.';

  @override
  String get accountDeletedTitle => 'Account eliminato';

  @override
  String get accountDeletedMessage =>
      'Le tue notti sono sparite da questo telefono e dal nostro server.';

  @override
  String get accountDeletedStartAgain => 'Ricomincia';

  @override
  String get accountSettingsTitle => 'Impostazioni';

  @override
  String get accountSettingsAccount => 'Account';

  @override
  String get accountSettingsHelp => 'Aiuto';

  @override
  String get accountSettingsHelpFeedback => 'Aiuto e feedback';

  @override
  String get accountSettingsDataPrivacy => 'Dati e privacy';

  @override
  String get accountCreate => 'Crea un account';

  @override
  String get accountCreateInfo => 'Conserva le tue notti se cambi telefono';

  @override
  String get accountSignIn => 'Accedi';

  @override
  String get accountSignedIn => 'Accesso effettuato';

  @override
  String get accountSignOut => 'Esci';

  @override
  String get accountMethodEmail => 'Email';

  @override
  String get accountShareAnalytics => 'Condividi analisi di utilizzo';

  @override
  String get accountShareAnalyticsInfoAppleHealth =>
      'Mai valori di Apple Health né registrazioni';

  @override
  String get accountShareAnalyticsInfoHealthConnect =>
      'Mai valori di Health Connect né registrazioni';

  @override
  String get alarmNotificationTitle => 'Buongiorno';

  @override
  String get alarmNotificationSnooze => 'Posticipa';

  @override
  String get alarmNotificationStop => 'Stop';

  @override
  String get alarmChannel => 'Sveglia';

  @override
  String get alarmSettingsUnreadable =>
      'Impossibile leggere le impostazioni della sveglia. Vengono mostrate quelle predefinite.';

  @override
  String get alarmSettingsNotSaved =>
      'Impossibile salvare le impostazioni della sveglia.';

  @override
  String get alarmSection => 'Sveglia';

  @override
  String get alarmNotificationsOffLead => 'Le notifiche sono disattivate:';

  @override
  String get alarmNotificationsOffMessage => 'Posticipa e Stop solo nell\'app.';

  @override
  String get alarmTurnOn => 'Attiva';

  @override
  String get alarmSmartWindow => 'Finestra smart';

  @override
  String get alarmSmartWindowOff => 'Suona all\'ora della sveglia';

  @override
  String get alarmSmartWindowOn => 'Dove inizia Prepara la notte';

  @override
  String get alarmSmartWindowMessage =>
      'Prepara la notte inizia qui ogni notte.';

  @override
  String get alarmSnooze => 'Posticipa';

  @override
  String get alarmSnoozeMessage => 'Quanto tempo prima che suoni di nuovo.';

  @override
  String get alarmSnoozeLimit => 'Limite posticipi';

  @override
  String get alarmSnoozeLimitMessage =>
      'Dopo l\'ultimo posticipo, la sveglia offre solo Stop.';

  @override
  String get alarmOff => 'No';

  @override
  String get alarmNoLimit => 'Nessun limite';

  @override
  String alarmSnoozes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count posticipi',
      one: '1 posticipo',
    );
    return '$_temp0';
  }

  @override
  String get announcementsChannelName => 'Novità da GoodNight';

  @override
  String get announcementsChannelDescription =>
      'Nuovi suoni, funzioni e consigli.';

  @override
  String get appTitle => 'GoodNight';

  @override
  String get appStartFailedTitle => 'Impossibile avviare';

  @override
  String get appStartFailedMessage => 'Controlla la connessione e riprova.';

  @override
  String get appTryAgain => 'Riprova';

  @override
  String get authSignIn => 'Accedi';

  @override
  String get authSignUp => 'Crea account';

  @override
  String get authSignInWithEmail => 'Accedi con email';

  @override
  String get authEmail => 'Email';

  @override
  String get authPassword => 'Password';

  @override
  String get authForgotPassword => 'Password dimenticata?';

  @override
  String get authSwitchToSignUp => 'Non hai un account? Creane uno';

  @override
  String get authSwitchToSignIn => 'Hai già un account? Accedi';

  @override
  String get authContinueWithGoogle => 'Continua con Google';

  @override
  String get authContinueWithApple => 'Continua con Apple';

  @override
  String get authUseEmail => 'Usa l\'email';

  @override
  String get authOtherOptions => 'Altre opzioni';

  @override
  String get authContinueAsGuest => 'Continua come ospite';

  @override
  String get authSigningIn => 'Accesso in corso…';

  @override
  String authTerms(String terms, String privacy) {
    return 'Continuando accetti i $terms e l\'$privacy.';
  }

  @override
  String get authTermsLink => 'Termini';

  @override
  String get authPrivacyLink => 'Informativa sulla privacy';

  @override
  String get authInvalidEmail => 'Inserisci un\'email valida';

  @override
  String get authShortPassword => 'Usa almeno 6 caratteri';

  @override
  String get authResetSent => 'Email per reimpostare la password inviata';

  @override
  String get authSignInFailed => 'Accesso non completato. Riprova.';

  @override
  String get authLinkFailed => 'Impossibile accedere. Riprova.';

  @override
  String get authNotNow => 'Non ora';

  @override
  String get authReplaceGuestTitle => 'Usare il tuo account esistente?';

  @override
  String get authReplaceGuestBody =>
      'Le tue notti su questo telefono restano. D\'ora in poi vengono usate le impostazioni dell\'account.';

  @override
  String get authReplaceGuestConfirm => 'Usa account esistente';

  @override
  String get authVerifyEmailTitle => 'Controlla la tua email';

  @override
  String get authVerifyEmailBody =>
      'Tocca il link che ti abbiamo inviato per completare la creazione dell\'account. Continueremo appena sarà confermato.';

  @override
  String get authSentTo => 'Inviata a';

  @override
  String get authWaitingForVerification => 'In attesa di conferma…';

  @override
  String get authResendEmail => 'Invia di nuovo';

  @override
  String authResendIn(String seconds) {
    return 'Invia di nuovo tra $seconds s';
  }

  @override
  String get authEmailSent => 'Email inviata';

  @override
  String get authUseAnotherAccount => 'Usa un\'altra email';

  @override
  String get authChangeEmailTitle => 'Cambia email';

  @override
  String get authChangeEmailBody =>
      'Ti invieremo un nuovo link. I tuoi dati restano con questo account.';

  @override
  String get authNewEmail => 'Nuova email';

  @override
  String get authSendLink => 'Invia link';

  @override
  String get authSignOutInstead => 'Esci invece';

  @override
  String get authVerificationFailed => 'Si è verificato un problema. Riprova.';

  @override
  String get authTooManyEmails =>
      'Aspetta un minuto prima di inviare un\'altra email.';

  @override
  String get authErrorWrongCredentials => 'Email o password non corretta';

  @override
  String get authErrorEmailInUse => 'Questa email è già registrata';

  @override
  String get authErrorWeakPassword => 'La password è troppo debole';

  @override
  String get authErrorInvalidEmail => 'L\'indirizzo email non è valido';

  @override
  String get authErrorRecentLogin => 'Accedi di nuovo per continuare';

  @override
  String get authErrorSignIn => 'Impossibile accedere. Riprova';

  @override
  String get authErrorGeneric => 'Si è verificato un problema. Riprova';

  @override
  String get authSignInWithApple => 'Accedi con Apple';

  @override
  String get authEmailHint => 'tu@esempio.com';

  @override
  String get authPasswordHint => 'Almeno 6 caratteri';

  @override
  String get authOrWithEmail => 'oppure con email';

  @override
  String get backupNotYet => 'Nessun backup ancora';

  @override
  String get backupJustNow => 'Backup · proprio ora';

  @override
  String backupMinutesAgo(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Backup · $minutes min fa',
      one: 'Backup · 1 min fa',
    );
    return '$_temp0';
  }

  @override
  String backupHoursAgo(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Backup · $hours h fa',
      one: 'Backup · 1 h fa',
    );
    return '$_temp0';
  }

  @override
  String get backupYesterday => 'Backup · ieri';

  @override
  String backupDaysAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Backup · $days giorni fa',
      one: 'Backup · 1 giorno fa',
    );
    return '$_temp0';
  }

  @override
  String get backupExport => 'Esporta le mie notti';

  @override
  String get backupExportInfo => 'Il riepilogo di ogni notte, in CSV e JSON';

  @override
  String get backupDeleteAll => 'Elimina tutte le notti';

  @override
  String get backupDeleteAllTitle => 'Eliminare tutte le notti?';

  @override
  String get backupDeleteAllMessage =>
      'Ogni notte, clip e registro sparisce, su questo telefono e sul nostro server. Il tuo account e le impostazioni restano.';

  @override
  String get backupDeleteAllFailed =>
      'Impossibile eliminare tutte le notti. Riprova.';

  @override
  String get backupExportFailed =>
      'Impossibile esportare le tue notti. Riprova.';

  @override
  String get backupDeletedAll => 'Tutte le notti eliminate';

  @override
  String get captureNotificationChannel => 'Notte';

  @override
  String get captureNotificationTitle => 'Monitoraggio della notte';

  @override
  String get captureMicrophoneOff => 'Il microfono è disattivato.';

  @override
  String get captureMicrophoneOffMessage =>
      'Senza microfono la notte non può essere misurata.';

  @override
  String get captureAllowMicrophone => 'Consenti microfono';

  @override
  String get commonCancel => 'Annulla';

  @override
  String get commonRetry => 'Riprova';

  @override
  String get coreStageAwake => 'Sveglio';

  @override
  String get coreStageRem => 'REM';

  @override
  String get coreStageLight => 'Leggero';

  @override
  String get coreStageDeep => 'Profondo';

  @override
  String coreStageDuration(String stage, String duration) {
    return '$stage $duration';
  }

  @override
  String coreStagesLabel(String summary) {
    return 'Fasi del sonno: $summary';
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
  String get coreSoundSnoring => 'Russare';

  @override
  String get coreSoundCough => 'Tosse';

  @override
  String get coreSoundTalking => 'Parlare';

  @override
  String get coreSoundNoise => 'Rumore';

  @override
  String coreSoundHeard(String sound) {
    return '$sound, sentito';
  }

  @override
  String get coreBed => 'A letto';

  @override
  String get coreWake => 'Sveglia';

  @override
  String coreNightTime(String name, String time) {
    return '$name $time';
  }

  @override
  String coreNightTimeNote(String name, String time, String note) {
    return '$name $time, $note';
  }

  @override
  String get coreHoldLabel => 'Tieni premuto per terminare la notte';

  @override
  String get coreHoldHint => 'Tieni premuto per terminare';

  @override
  String get coreHoldDone => 'Buongiorno';

  @override
  String get coreHoldKeep => 'Continua a tenere premuto…';

  @override
  String get coreClipDelete => 'Elimina';

  @override
  String coreClipPlayed(String position, String length) {
    return 'Riprodotto $position di $length';
  }

  @override
  String get coreClipPrevious => 'Clip precedente';

  @override
  String get coreClipNext => 'Clip successiva';

  @override
  String get corePause => 'Pausa';

  @override
  String get corePlay => 'Riproduci';

  @override
  String get coreClose => 'Chiudi';

  @override
  String get coreBack => 'Indietro';

  @override
  String get coreSettings => 'Impostazioni';

  @override
  String get coreTurnOn => 'Attiva';

  @override
  String get corePlacementLabel =>
      'Il telefono sul materasso vicino al cuscino, a faccia in giù';

  @override
  String get coreTabTonight => 'Stanotte';

  @override
  String get coreTabJournal => 'Diario';

  @override
  String get coreTabInsights => 'Analisi';

  @override
  String get coreTabSounds => 'Suoni';

  @override
  String get coreScoreNone => 'Nessun punteggio.';

  @override
  String coreScoreNoneReason(String reason) {
    return 'Nessun punteggio. $reason';
  }

  @override
  String coreScore(int score) {
    return 'Punteggio $score';
  }

  @override
  String coreScoreWord(int score, String word) {
    return 'Punteggio $score, $word';
  }

  @override
  String get coreSounds => 'Suoni';

  @override
  String get coreSoundsNone => 'Suoni: nessuno';

  @override
  String coreSoundsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Suoni: $count durante la notte',
      one: 'Suoni: 1 durante la notte',
    );
    return '$_temp0';
  }

  @override
  String get corePlayMusic => 'Riproduci musica';

  @override
  String get coreMuteMusic => 'Disattiva musica';

  @override
  String coreProgressSteps(int done, int steps) {
    return '$done di $steps';
  }

  @override
  String get coreMetricNoValue => 'nessun valore';

  @override
  String get coreMetricBetter => 'meglio';

  @override
  String get coreMetricWorse => 'peggio';

  @override
  String get coreHours => 'Ore';

  @override
  String get coreMinutes => 'Minuti';

  @override
  String get coreHoursUnit => 'h';

  @override
  String get coreMinutesUnit => 'min';

  @override
  String get coreAmPm => 'AM o PM';

  @override
  String get coreMoodAwful => 'Pessimo';

  @override
  String get coreMoodPoor => 'Scarso';

  @override
  String get coreMoodOkay => 'Discreto';

  @override
  String get coreMoodGood => 'Buono';

  @override
  String get coreMoodGreat => 'Ottimo';

  @override
  String get coreMoodLabel => 'Come ti senti';

  @override
  String coreTimeRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get coreDeleteNightTitle => 'Eliminare questa notte?';

  @override
  String coreDeleteNightMessage(String day, String times) {
    return '$day, $times. Non potrà essere recuperata.';
  }

  @override
  String get coreDeleteNight => 'Elimina notte';

  @override
  String get coreKeepIt => 'Tienila';

  @override
  String coreSunsetAt(String time) {
    return 'tramonto $time';
  }

  @override
  String coreSunriseAt(String time) {
    return 'alba $time';
  }

  @override
  String coreBpm(int bpm) {
    return '$bpm bpm';
  }

  @override
  String get coreSunset => 'Tramonto';

  @override
  String get coreSunrise => 'Alba';

  @override
  String coreSunsetTime(String time) {
    return 'Tramonto $time';
  }

  @override
  String coreSunriseTime(String time) {
    return 'Alba $time';
  }

  @override
  String get corePuffIdle => 'Puff, tranquillo';

  @override
  String get corePuffSleepy => 'Puff, assonnato';

  @override
  String get corePuffAsleep => 'Puff, addormentato';

  @override
  String get corePuffWaking => 'Puff, si sveglia';

  @override
  String get corePuffHappy => 'Puff, felice';

  @override
  String get corePuffConcerned => 'Puff, preoccupato';

  @override
  String get corePuffCelebrating => 'Puff, festeggia';

  @override
  String get coreSleepWaveWaves =>
      'Il sonno arriva a onde, circa ogni 90 minuti.';

  @override
  String get coreSleepWaveLightDeep =>
      'Leggero, poi profondo, poi di nuovo leggero.';

  @override
  String get coreSleepWaveHeavy =>
      'È svegliarsi dal sonno profondo che fa sentire intontiti.';

  @override
  String coreSleepWaveWakeUpBy(String time) {
    return 'Ti svegli entro le $time. La notte continua a scorrere.';
  }

  @override
  String coreSleepWaveValley(String time) {
    return 'Una sveglia normale alle $time cadrebbe in una valle profonda.';
  }

  @override
  String coreSleepWaveWaits(String time) {
    return 'Dalle $time in poi, aspetta il tuo momento più leggero.';
  }

  @override
  String get coreSleepWaveEarly =>
      'Un po\' prima, nel sonno leggero: un mattino migliore, non sonno perso.';

  @override
  String get coreSleepWaveWhatIf => 'E SE';

  @override
  String coreSleepWavePlain(String time) {
    return 'Una sveglia normale alle $time: risveglio pesante';
  }

  @override
  String get coreSleepWavePlainAlarm => 'una sveglia normale';

  @override
  String coreSleepWaveWakeBy(String time) {
    return 'Sveglia entro le $time';
  }

  @override
  String get coreSleepWaveLight => 'leggero';

  @override
  String get coreSleepWaveDeep => 'profondo';

  @override
  String get coreSleepWaveCycle => 'circa 90 min';

  @override
  String get coreTourPhoneRests =>
      'Il telefono riposa sul materasso, vicino al cuscino.';

  @override
  String get coreTourFeelsBreathing =>
      'Sente il tuo respiro regolare e i piccoli movimenti.';

  @override
  String get coreTourBecomeStages =>
      'Diventano le tue fasi del sonno: leggero, profondo, sveglio.';

  @override
  String get coreTourMicrophone => 'Anche il microfono ascolta la notte.';

  @override
  String get coreTourSoundsKinds =>
      'Russare, un colpo di tosse, qualche parola nel sonno.';

  @override
  String get coreTourEachLands =>
      'Ognuno finisce sulla tua notte, al suo momento.';

  @override
  String get coreTourBreathing => 'Respiro, movimento';

  @override
  String get coreTourStages => 'Fasi';

  @override
  String get coreTapToSkip => 'Tocca per saltare';

  @override
  String get coreTourNightTitle => 'Notte di venerdì';

  @override
  String get coreTourScoreWord => 'Buono';

  @override
  String get coreTourSource => 'Telefono · fasi stimate';

  @override
  String get coreTourHowWeMeasure => 'Come misuriamo';

  @override
  String coreTourInBed(String duration) {
    return '$duration a letto';
  }

  @override
  String coreClips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count clip',
      one: '1 clip',
    );
    return '$_temp0';
  }

  @override
  String get coreTourTimeAsleep => 'Tempo di sonno';

  @override
  String get coreTourFellAsleepIn => 'Tempo per addormentarsi';

  @override
  String get coreTourEfficiency => 'Efficienza';

  @override
  String get coreTourWokeUp => 'Risvegli';

  @override
  String coreTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count volte',
      one: '1 volta',
    );
    return '$_temp0';
  }

  @override
  String get coreSkip => 'Salta';

  @override
  String get coreAllSounds => 'Tutti i suoni';

  @override
  String get coreOrbCloseLevel => 'Chiudi il suo livello';

  @override
  String get coreOrbSetLevel => 'Imposta il suo livello';

  @override
  String coreOrbDownloading(String name) {
    return '$name, download in corso';
  }

  @override
  String coreOrbInMix(String name) {
    return '$name, nel tuo mix';
  }

  @override
  String coreOrbNotInMix(String name) {
    return '$name, non nel tuo mix';
  }

  @override
  String coreOrbVolume(String name) {
    return 'Volume di $name';
  }

  @override
  String get coreHowOften => 'Frequenza';

  @override
  String coreHowOftenOf(int n, int count) {
    return 'Frequenza, $n di $count';
  }

  @override
  String get feedbackTitle => 'Aiuto e feedback';

  @override
  String get feedbackMessage => 'Messaggio';

  @override
  String get feedbackMessageHint =>
      'Raccontaci cosa è successo o cosa vorresti…';

  @override
  String get feedbackEmail => 'Email per la nostra risposta';

  @override
  String get feedbackNote =>
      'Aggiungiamo versione dell\'app, dispositivo e ID account per aiutarti più in fretta.';

  @override
  String get feedbackSend => 'Invia';

  @override
  String get feedbackSent => 'Grazie! Il tuo messaggio è in viaggio.';

  @override
  String get feedbackFailed => 'Impossibile inviare il messaggio. Riprova.';

  @override
  String get feedbackOffline => 'Nessuna connessione a internet';

  @override
  String get feedbackEmptyMessage => 'Prima scrivi un messaggio';

  @override
  String get feedbackBadEmail => 'Inserisci un\'email valida o lascia vuoto';

  @override
  String get feedbackEmailHint => 'tu@esempio.com';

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
  String get gateUpdateRequiredTitle => 'È ora di aggiornare';

  @override
  String get gateUpdateRequiredMessage =>
      'Questa versione di GoodNight non è più supportata. Aggiorna per continuare a monitorare le tue notti.';

  @override
  String get gateUpdate => 'Aggiorna';

  @override
  String get gateMaintenanceTitle => 'In manutenzione';

  @override
  String get gateMaintenanceMessage =>
      'Stiamo facendo alcuni miglioramenti. Riprova tra poco.';

  @override
  String get gateTryAgain => 'Riprova';

  @override
  String get gateChecking => 'Verifica';

  @override
  String get gateUpdateAvailableTitle => 'È pronta una nuova versione';

  @override
  String get gateUpdateAvailableMessage =>
      'Aggiorna GoodNight per le ultime correzioni e i miglioramenti.';

  @override
  String get gateLater => 'Più tardi';

  @override
  String get hapticsNotSaved => 'Impossibile salvare il feedback aptico.';

  @override
  String get hapticsTitle => 'Feedback aptico';

  @override
  String get hapticsSubtitle => 'Piccoli tocchi nei momenti chiave';

  @override
  String healthNotReached(String source) {
    return 'Impossibile raggiungere $source.';
  }

  @override
  String get healthRowSubtitle => 'Notti dal tuo orologio';

  @override
  String get healthNotInstalled => 'Non installato';

  @override
  String get healthOff => 'No';

  @override
  String get healthNoData => 'Ancora nessun dato';

  @override
  String get healthReading => 'Lettura';

  @override
  String get healthOpenHealthApp => 'Apri l\'app Salute';

  @override
  String get healthOpenHealthConnect => 'Apri Health Connect';

  @override
  String get healthReadsSleep => 'Sonno e relative fasi';

  @override
  String get healthReadsHeart => 'Frequenza cardiaca e HRV';

  @override
  String get healthReadsBreathing =>
      'Frequenza respiratoria e ossigeno nel sangue';

  @override
  String get healthReadsTemperature => 'Temperatura del polso';

  @override
  String get healthReadsActivity => 'Passi e allenamenti';

  @override
  String get healthOnlyReadsHealth =>
      'GoodNight legge soltanto. Non scrive mai in Salute.';

  @override
  String get healthOnlyReadsHealthConnect =>
      'GoodNight legge soltanto. Non scrive mai in Health Connect.';

  @override
  String get healthConnectNotInstalled =>
      'Health Connect non è ancora su questo telefono.';

  @override
  String get healthGetHealthConnect => 'Scarica Health Connect';

  @override
  String get healthNothingFromHealth =>
      'Da Salute non è ancora arrivato nulla.';

  @override
  String get healthNothingFromHealthConnect =>
      'Da Health Connect non è ancora arrivato nulla.';

  @override
  String get healthNoDataIos =>
      'iOS non dice alle app cosa hai consentito. Se hai consentito il sonno, la prossima notte del tuo orologio comparirà qui al mattino. Se non arriva nulla, attiva GoodNight nell\'app Salute.';

  @override
  String get healthNoDataAndroid =>
      'Se l\'app del tuo orologio scrive il sonno in Health Connect, la sua prossima notte comparirà qui al mattino.';

  @override
  String get healthOffMessage =>
      'Le notti dal tuo orologio arrivano ogni mattina con le loro fasi e, insieme a esse:';

  @override
  String healthConnect(String source) {
    return 'Collega $source';
  }

  @override
  String get healthIosAsksNext => 'Poi te lo chiederà iOS.';

  @override
  String get healthHealthConnectAsksNext =>
      'Poi te lo chiederà Health Connect.';

  @override
  String healthLastNight(String source) {
    return 'Ultima notte da $source.';
  }

  @override
  String healthLastNightReadAt(String source, String time) {
    return 'Ultima notte da $source, letta alle $time.';
  }

  @override
  String get insightsTitle => 'Analisi';

  @override
  String get insightsFailedTitle => 'Impossibile aprire le tue notti';

  @override
  String get insightsFailedMessage =>
      'Si è verificato un problema su questo telefono.';

  @override
  String get insightsTryAgain => 'Riprova';

  @override
  String get insightsWeek => 'Settimana';

  @override
  String get insightsMonth => 'Mese';

  @override
  String get insightsPreviousWeek => 'Settimana precedente';

  @override
  String get insightsPreviousMonth => 'Mese precedente';

  @override
  String get insightsNextWeek => 'Settimana successiva';

  @override
  String get insightsNextMonth => 'Mese successivo';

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
      other: '$count notti',
      one: '1 notte',
    );
    return '$_temp0';
  }

  @override
  String insightsPeriodNightsAgainst(int count, String period) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notti',
      one: '1 notte',
    );
    return '$_temp0 · rispetto a $period';
  }

  @override
  String insightsNightsToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ancora tre notti',
      two: 'Ancora due notti',
      one: 'Ancora una notte',
    );
    return '$_temp0';
  }

  @override
  String insightsFewNightsWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Solo $count notti questa settimana',
      one: 'Solo 1 notte questa settimana',
      zero: 'Nessuna notte questa settimana',
    );
    return '$_temp0';
  }

  @override
  String insightsFewNightsMonth(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Solo $count notti questo mese',
      one: 'Solo 1 notte questo mese',
      zero: 'Nessuna notte questo mese',
    );
    return '$_temp0';
  }

  @override
  String get insightsFirstWeekMessage =>
      'La tua prima settimana compare qui dopo tre notti.';

  @override
  String get insightsFirstMonthMessage =>
      'Il tuo primo mese compare qui dopo tre notti.';

  @override
  String get insightsWeekNeedsNights =>
      'Una settimana ha bisogno di tre notti prima di comparire.';

  @override
  String get insightsMonthNeedsNights =>
      'Un mese ha bisogno di tre notti prima di comparire.';

  @override
  String get insightsScore => 'Punteggio';

  @override
  String get insightsAverage => 'media';

  @override
  String get insightsTimeAsleep => 'Tempo di sonno';

  @override
  String get insightsScoreSemantic => 'Punteggio per notte';

  @override
  String insightsScoreSemanticAverage(int average) {
    return 'Punteggio per notte, media $average';
  }

  @override
  String get insightsTimeAsleepSemantic =>
      'Tempo di sonno per notte rispetto al tuo obiettivo';

  @override
  String get insightsScoreSameWeek => 'Uguale alla settimana prima';

  @override
  String get insightsScoreSameMonth => 'Uguale al mese prima';

  @override
  String insightsScoreChangeWeek(String change) {
    return '$change rispetto alla settimana prima';
  }

  @override
  String insightsScoreChangeMonth(String change) {
    return '$change rispetto al mese prima';
  }

  @override
  String get insightsGoalExact => 'esattamente il tuo obiettivo';

  @override
  String insightsGoalUnder(String distance, String goal) {
    return '$distance sotto il tuo obiettivo di $goal';
  }

  @override
  String insightsGoalOver(String distance, String goal) {
    return '$distance sopra il tuo obiettivo di $goal';
  }

  @override
  String insightsGoalReached(int reached, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notti',
      one: '1 notte',
    );
    return 'Obiettivo raggiunto in $reached su $_temp0.';
  }

  @override
  String get insightsBedAndWake => 'Letto e sveglia';

  @override
  String insightsTargets(String bed, String wake) {
    return 'obiettivi $bed – $wake';
  }

  @override
  String insightsClockRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get insightsOnAverage => 'in media';

  @override
  String insightsBedWakeSemantic(String bed, String wake) {
    return 'Orari di letto e sveglia per notte, in media dalle $bed alle $wake';
  }

  @override
  String get insightsSunTitle => 'Letto, sveglia e sole';

  @override
  String insightsDaylightLength(String length) {
    return 'Luce del giorno $length';
  }

  @override
  String insightsSunSemantic(String sunset, String sunrise) {
    return 'Orari di letto e sveglia per notte rispetto alla luce del giorno, tramonto $sunset, alba $sunrise';
  }

  @override
  String get insightsAsleep => 'Sonno';

  @override
  String get insightsDaylight => 'Luce del giorno';

  @override
  String get insightsWakeAroundSunrise => 'Ti svegli intorno all\'alba.';

  @override
  String insightsWakeBeforeSunrise(String duration) {
    return 'Ti svegli circa $duration prima dell\'alba.';
  }

  @override
  String insightsWakeAfterSunrise(String duration) {
    return 'Ti svegli circa $duration dopo l\'alba.';
  }

  @override
  String insightsDaysAsLong(String day) {
    return 'Le giornate sono lunghe come il $day.';
  }

  @override
  String insightsDaysShorter(String duration, String day) {
    return 'Le giornate sono più corte di $duration rispetto al $day.';
  }

  @override
  String insightsDaysLonger(String duration, String day) {
    return 'Le giornate sono più lunghe di $duration rispetto al $day.';
  }

  @override
  String insightsDayInYear(String day, int year) {
    return '$day $year';
  }

  @override
  String get insightsRegularity => 'Regolarità';

  @override
  String get insightsBedSpread => 'Variazione dell\'ora di letto';

  @override
  String get insightsWakeSpread => 'Variazione dell\'ora di sveglia';

  @override
  String insightsSpreadValue(String duration) {
    return '± $duration';
  }

  @override
  String get insightsSpreadSame => 'Regolare come prima';

  @override
  String insightsSpreadSteadier(String duration) {
    return '$duration più regolare';
  }

  @override
  String insightsSpreadLessSteady(String duration) {
    return '$duration meno regolare';
  }

  @override
  String get insightsSpreadNote =>
      'Quanto una notte si discosta dal tuo orario medio, in una notte tipica.';

  @override
  String get insightsStages => 'Fasi';

  @override
  String insightsStagesNote(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notti',
      one: '1 notte',
    );
    return '$_temp0 · notte media';
  }

  @override
  String get insightsSleepDebt => 'Debito di sonno';

  @override
  String get insightsDebtLastDays => 'ultimi 14 giorni';

  @override
  String get insightsDebtOverLastDays => 'negli ultimi 14 giorni';

  @override
  String get insightsDebtOverTheseDays => 'in questi 14 giorni';

  @override
  String insightsDebtSemanticLastDays(String debt) {
    return 'Debito di sonno negli ultimi 14 giorni: $debt';
  }

  @override
  String insightsDebtSemanticPeriod(String period, String debt) {
    return 'Debito di sonno nel periodo $period: $debt';
  }

  @override
  String insightsDebtNote(String goal) {
    return 'Ogni notte sotto $goal lo aumenta; ogni notte sopra ne restituisce un po\'.';
  }

  @override
  String get insightsFactors => 'Fattori';

  @override
  String get insightsLast90Days => 'ultimi 90 giorni';

  @override
  String get insightsFactorsWaiting =>
      'Un fattore compare quando ha 5 notti con e 5 senza, negli ultimi 90 giorni.';

  @override
  String get insightsFactorsIntro =>
      'Le tue notti con ciascun fattore, rispetto a quelle senza. Non una causa, solo ciò che è successo.';

  @override
  String get insightsFactorBarsScore =>
      'Barre: punteggio in quelle notti, rispetto alle notti senza. Toccane una per leggerla.';

  @override
  String get insightsFactorBarsTimeAsleep =>
      'Barre: minuti di sonno in quelle notti, rispetto alle notti senza. Toccane una per leggerla.';

  @override
  String get insightsFactorActiveDay => 'Giornata attiva';

  @override
  String get insightsFactorWorkout => 'Allenamento';

  @override
  String get insightsFactorLateWorkout => 'Allenamento serale';

  @override
  String get insightsTagCaffeineLate => 'Caffeina tardi';

  @override
  String get insightsTagAlcohol => 'Alcol';

  @override
  String get insightsTagLateMeal => 'Cena tardi';

  @override
  String get insightsTagExercise => 'Attività fisica';

  @override
  String get insightsTagStress => 'Stress';

  @override
  String get insightsTagScreenInBed => 'Schermo a letto';

  @override
  String get insightsTagNap => 'Pisolino';

  @override
  String get insightsTagUnwell => 'Malessere';

  @override
  String get insightsTagInSentenceCaffeineLate => 'caffeina tardi';

  @override
  String get insightsTagInSentenceAlcohol => 'alcol';

  @override
  String get insightsTagInSentenceLateMeal => 'cena tardi';

  @override
  String get insightsTagInSentenceExercise => 'attività fisica';

  @override
  String get insightsTagInSentenceStress => 'stress';

  @override
  String get insightsTagInSentenceScreenInBed => 'schermo a letto';

  @override
  String get insightsTagInSentenceNap => 'pisolino';

  @override
  String get insightsTagInSentenceUnwell => 'malessere';

  @override
  String get insightsNightsWithCaffeineLate => 'con caffeina tardi';

  @override
  String get insightsNightsWithAlcohol => 'con alcol';

  @override
  String get insightsNightsWithLateMeal => 'con una cena tardi';

  @override
  String get insightsNightsWithExercise => 'con attività fisica';

  @override
  String get insightsNightsWithStress => 'con stress';

  @override
  String get insightsNightsWithScreenInBed => 'con lo schermo a letto';

  @override
  String get insightsNightsAfterNap => 'dopo un pisolino';

  @override
  String get insightsNightsWhenUnwell => 'in cui non stavi bene';

  @override
  String get insightsNightsAfterActiveDay => 'dopo una giornata attiva';

  @override
  String get insightsNightsAfterWorkout => 'dopo un allenamento';

  @override
  String get insightsNightsAfterLateWorkout => 'dopo un allenamento serale';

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
      other: 'Nelle $count notti',
      one: 'Nell\'unica notte',
    );
    String _temp1 = intl.Intl.selectLogic(score, {
      'lower': 'il tuo punteggio è stato più basso di $points',
      'higher': 'il tuo punteggio è stato più alto di $points',
      'other': 'il tuo punteggio è stato lo stesso',
    });
    String _temp2 = intl.Intl.selectLogic(slept, {
      'less': 'hai dormito $duration in meno',
      'more': 'hai dormito $duration in più',
      'other': 'hai dormito altrettanto',
    });
    return '$_temp0 $nights, $_temp1 e $_temp2.';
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
      other: 'Nelle $count notti',
      one: 'Nell\'unica notte',
    );
    String _temp1 = intl.Intl.selectLogic(score, {
      'lower': 'il tuo punteggio è stato più basso di $points',
      'higher': 'il tuo punteggio è stato più alto di $points',
      'other': 'il tuo punteggio è stato lo stesso',
    });
    String _temp2 = intl.Intl.selectLogic(slept, {
      'less': 'hai dormito $duration in meno',
      'more': 'hai dormito $duration in più',
      'other': 'hai dormito altrettanto',
    });
    return 'Da $source. $_temp0 $nights, $_temp1 e $_temp2.';
  }

  @override
  String insightsFactorProgressWith(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total notti',
      one: '1 notte',
    );
    return '$count di $_temp0 con';
  }

  @override
  String insightsFactorProgressWithout(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total notti',
      one: '1 notte',
    );
    return '$count di $_temp0 senza';
  }

  @override
  String insightsGatheringOne(String first) {
    return '$first: sto ancora raccogliendo notti.';
  }

  @override
  String insightsGatheringTwo(String first, String second) {
    return '$first e $second: sto ancora raccogliendo notti.';
  }

  @override
  String insightsGatheringMore(String first, String second, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'altri $count tag',
      one: 'un altro tag',
    );
    return '$first, $second e $_temp0: sto ancora raccogliendo notti.';
  }

  @override
  String get journalTitle => 'Diario';

  @override
  String get journalAddNight => 'Aggiungi notte';

  @override
  String get journalDeleteFailed => 'Impossibile eliminare la notte. Riprova.';

  @override
  String get journalLoadFailedTitle => 'Impossibile aprire le tue notti';

  @override
  String get journalLoadFailedMessage =>
      'Si è verificato un problema su questo telefono.';

  @override
  String get journalTryAgain => 'Riprova';

  @override
  String get journalEmptyTitle => 'Ancora nessuna notte';

  @override
  String get journalEmptyMessage =>
      'Le tue notti si raccoglieranno qui, una ogni mattina.';

  @override
  String journalMonthAverages(int score, String duration) {
    return 'Media $score · $duration';
  }

  @override
  String get journalDelete => 'Elimina';

  @override
  String get journalManual => 'Manuale';

  @override
  String get journalEditNight => 'Modifica notte';

  @override
  String get journalAddNightMessage =>
      'Gli orari di letto e sveglia danno un punteggio parziale.';

  @override
  String get journalEditNightMessage => 'Aggiunta da te · punteggio parziale';

  @override
  String get journalSave => 'Salva';

  @override
  String get journalDeleteNight => 'Elimina notte';

  @override
  String get journalWakeNotAfterBed =>
      'L\'ora della sveglia deve essere dopo l\'ora di andare a letto';

  @override
  String journalTooLong(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Una notte può durare al massimo $hours ore',
      one: 'Una notte può durare al massimo 1 ora',
    );
    return '$_temp0';
  }

  @override
  String get journalInFuture => 'Questa notte non è ancora finita';

  @override
  String get journalWokeUpOn => 'Sveglia il giorno';

  @override
  String journalDayTaken(String day) {
    return 'Hai già una notte il $day';
  }

  @override
  String get journalOpenIt => 'Aprila';

  @override
  String get journalBedTime => 'Ora di letto';

  @override
  String get journalWakeTime => 'Ora della sveglia';

  @override
  String journalInBed(String duration) {
    return '$duration a letto';
  }

  @override
  String get journalSaveFailed => 'Impossibile salvare la notte. Riprova.';

  @override
  String get journalWokeUpOnMessage =>
      'La notte appartiene al giorno in cui ti sei svegliato.';

  @override
  String get journalDone => 'Fine';

  @override
  String get journalToday => 'Oggi';

  @override
  String get journalYesterday => 'Ieri';

  @override
  String get languageTitle => 'Lingua';

  @override
  String get languagePhone => 'Lingua del telefono';

  @override
  String languagePhoneNow(String language) {
    return 'Lingua del telefono ($language)';
  }

  @override
  String get languageSaveFailed => 'Impossibile salvare la lingua.';

  @override
  String get nightTagCaffeineLate => 'Caffeina tardi';

  @override
  String get nightTagAlcohol => 'Alcol';

  @override
  String get nightTagLateMeal => 'Cena tardi';

  @override
  String get nightTagExercise => 'Attività fisica';

  @override
  String get nightTagStress => 'Stress';

  @override
  String get nightTagScreenInBed => 'Schermo a letto';

  @override
  String get nightTagNap => 'Pisolino';

  @override
  String get nightTagUnwell => 'Malessere';

  @override
  String get nightTargetsReadFailed =>
      'Impossibile leggere i tuoi obiettivi di sonno.';

  @override
  String get nightTargetsSaveFailed =>
      'Impossibile salvare i tuoi obiettivi di sonno.';

  @override
  String get nightSettingsSection => 'Sonno';

  @override
  String get nightSleepGoal => 'Obiettivo di sonno';

  @override
  String get nightWakeUpBy => 'Sveglia entro';

  @override
  String nightWakeOutOfRange(String earliest, String latest) {
    return 'L\'ora della sveglia deve essere tra le $earliest e le $latest.';
  }

  @override
  String nightGoalTooLong(String longest) {
    return 'L\'obiettivo di sonno può essere al massimo di $longest.';
  }

  @override
  String get nightBed => 'A letto';

  @override
  String get nightBedSubtitle => 'Dal tuo obiettivo e dalla finestra smart';

  @override
  String get nightSave => 'Salva';

  @override
  String nightActivityWakeUpBy(String time) {
    return 'Sveglia entro le $time';
  }

  @override
  String nightActivitySmartFrom(String time) {
    return 'Smart dalle $time';
  }

  @override
  String get nightActivitySnoozed => 'Posticipata';

  @override
  String nightActivityRingsAgainAt(String time) {
    return 'Suona di nuovo alle $time';
  }

  @override
  String get nightActivityGoodMorning => 'Buongiorno';

  @override
  String nightActivityWakeUpByRangAt(String wake, String rang) {
    return 'Sveglia entro le $wake · ha suonato alle $rang';
  }

  @override
  String get nightActivityTapToEnd => 'Tocca per terminare la notte';

  @override
  String nightActivitySnooze(String duration) {
    return 'Posticipa $duration';
  }

  @override
  String get nightActivityStop => 'Stop';

  @override
  String get onboardingContinue => 'Continua';

  @override
  String get onboardingNotNow => 'Non ora';

  @override
  String get onboardingTryAgain => 'Riprova';

  @override
  String get onboardingSave => 'Salva';

  @override
  String get onboardingBack => 'Indietro';

  @override
  String get onboardingHaveAccount => 'Ho già un account';

  @override
  String onboardingSystemAsksNext(String system) {
    return 'Poi te lo chiederà $system.';
  }

  @override
  String get onboardingStoreAppleHealth => 'Apple Health';

  @override
  String get onboardingStoreHealthApp => 'Salute';

  @override
  String get onboardingStoreHealthConnect => 'Health Connect';

  @override
  String get onboardingFinishSignInFailed =>
      'Impossibile completare l\'accesso.';

  @override
  String get onboardingWelcomeTitle => 'Il sonno, misurato con delicatezza';

  @override
  String get onboardingWelcomeBody =>
      'Puff imparerà a conoscere le tue notti insieme a te. Qualche domanda e inizi stanotte.';

  @override
  String get onboardingWelcomeStart => 'Inizia';

  @override
  String get onboardingReasonsTitle => 'Cosa ti porta qui?';

  @override
  String get onboardingReasonsSubtitle =>
      'Scegli tutto ciò che fa per te. Il tuo piano si basa su queste scelte.';

  @override
  String get onboardingReasonFallingAsleep => 'Addormentarmi';

  @override
  String get onboardingReasonSleepingThrough => 'Dormire tutta la notte';

  @override
  String get onboardingReasonWakingRested => 'Svegliarmi riposato';

  @override
  String get onboardingReasonUnderstandingSleep => 'Capire il mio sonno';

  @override
  String get onboardingReasonSnoring => 'Russare';

  @override
  String get onboardingFactorsTitle => 'Cosa influisce sul tuo sonno?';

  @override
  String get onboardingFactorsSubtitle =>
      'Scegli quelli che ti riguardano. I tuoi consigli e ciò che Puff ascolta partono da qui.';

  @override
  String get onboardingFactorStress => 'Stress';

  @override
  String get onboardingFactorSnoring => 'Russare';

  @override
  String get onboardingFactorLateScreens => 'Schermi la sera';

  @override
  String get onboardingFactorIrregularSchedule => 'Orari irregolari';

  @override
  String get onboardingFactorRacingThoughts => 'Pensieri incalzanti';

  @override
  String get onboardingFactorTemperature => 'Temperatura';

  @override
  String get onboardingFactorPartner => 'Partner';

  @override
  String get onboardingFactorChildren => 'Figli';

  @override
  String get onboardingFactorPet => 'Animale domestico';

  @override
  String get onboardingFactorNoise => 'Rumore';

  @override
  String get onboardingFactorBathroomBreaks => 'Andare in bagno';

  @override
  String get onboardingFactorCaffeine => 'Caffeina';

  @override
  String get onboardingFactorAlcohol => 'Alcol';

  @override
  String get onboardingSexTitle => 'Qual è il tuo sesso?';

  @override
  String get onboardingSexSubtitle =>
      'Il sonno cambia in modi diversi nel corso della vita. Serve solo ad affinare le tue analisi.';

  @override
  String get onboardingSexFemale => 'Femmina';

  @override
  String get onboardingSexMale => 'Maschio';

  @override
  String get onboardingSexNotSaid => 'Preferisco non dirlo';

  @override
  String get onboardingAgeTitle => 'Quanti anni hai?';

  @override
  String get onboardingAgeSubtitle =>
      'Il sonno di cui hai bisogno cambia con l\'età.';

  @override
  String onboardingAgeUnit(int age) {
    String _temp0 = intl.Intl.pluralLogic(
      age,
      locale: localeName,
      other: 'anni',
      one: 'anno',
    );
    return '$_temp0';
  }

  @override
  String get onboardingAgeNotSaid => 'Preferisco non dirlo';

  @override
  String get onboardingConsentTitle => 'I tuoi dati sul sonno';

  @override
  String get onboardingConsentProcessTitle => 'Cosa trattiamo';

  @override
  String onboardingConsentProcessBody(String store) {
    return 'Come ti muovi e come suona la tua stanza di notte, le tue risposte e, se lo consenti, $store.';
  }

  @override
  String get onboardingConsentWhereTitle => 'Dove vanno';

  @override
  String get onboardingConsentWhereBody =>
      'Ogni notte viene salvata nel tuo account e aiuta ad addestrare il modello del sonno di GoodNight. L\'addestramento riceve anche brevi registrazioni dei suoni della notte, anche se disattivi “Salva clip”, e note tecniche, come quando l\'app era aperta o riproduceva un suono, le interruzioni come le chiamate e il volume del tuo telefono.';

  @override
  String get onboardingConsentAnalyticsTitle =>
      'Analisi di utilizzo e report sugli arresti anomali attivi';

  @override
  String onboardingConsentAnalyticsBody(String store) {
    return 'Collegati a un ID casuale, non al tuo nome. Accettando si aggiungono i risultati delle notti misurate dal telefono e la provenienza di ogni notte, mai valori di $store né registrazioni. Puoi disattivarli in Impostazioni.';
  }

  @override
  String get onboardingConsentAgree => 'Accetta e continua';

  @override
  String get onboardingConsentPolicy => 'Leggi l\'informativa sulla privacy';

  @override
  String get onboardingConsentReadOn => 'Continua a leggere';

  @override
  String get onboardingConsentNotReady =>
      'Non sei pronto? Le tue risposte restano su questo telefono finché non accetti.';

  @override
  String get onboardingConsentFailed =>
      'Impossibile salvare il tuo consenso. Riprova.';

  @override
  String get onboardingHealthPastTitle => 'Le tue notti passate';

  @override
  String onboardingHealthPastBody(String store) {
    return 'GoodNight legge le notti che $store ha già, così il tuo piano parte da lì.';
  }

  @override
  String get onboardingHealthStagesTitle => 'Fasi dal tuo orologio';

  @override
  String get onboardingHealthStagesBodyApple =>
      'Indossa un Apple Watch a letto e si aggiungeranno le sue fasi e la frequenza cardiaca.';

  @override
  String get onboardingHealthStagesBodyAndroid =>
      'Indossa un orologio o un braccialetto a letto e si aggiungeranno le sue fasi e la frequenza cardiaca.';

  @override
  String get onboardingHealthReadOnlyTitle => 'Solo lettura';

  @override
  String get onboardingHealthReadOnlyBody =>
      'Niente orologio? GoodNight funziona anche senza.';

  @override
  String onboardingHealthAllow(String store) {
    return 'Consenti $store';
  }

  @override
  String get onboardingSleepSoFarTitle => 'Il tuo sonno finora';

  @override
  String onboardingSleepSoFarSubtitle(String store) {
    return 'Da $store. Tocca un orario per cambiarlo.';
  }

  @override
  String get onboardingSleepSoFarConfirm => 'Va bene così';

  @override
  String get onboardingUsualSleepTitle => 'Quando dormi di solito?';

  @override
  String get onboardingUsualSleepSubtitle =>
      'Puoi cambiarli in qualsiasi momento.';

  @override
  String onboardingNoHistory(String store) {
    return 'Ancora nessuno storico del sonno da $store, quindi parti dai tuoi orari abituali.';
  }

  @override
  String get onboardingBedTime => 'Ora di letto';

  @override
  String get onboardingWakeTime => 'Ora della sveglia';

  @override
  String onboardingGoalLine(String goal) {
    return '$goal di sonno · il tuo obiettivo';
  }

  @override
  String get onboardingGoalNote => 'Puoi cambiarlo in Impostazioni.';

  @override
  String onboardingHealthNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Le tue ultime $count notti',
      one: 'La tua ultima notte',
    );
    return '$_temp0';
  }

  @override
  String onboardingHealthSource(String store, String source) {
    return '$store · $source';
  }

  @override
  String get onboardingInBedOnAverage => 'a letto in media';

  @override
  String get onboardingUsualBedTime => 'Ora di letto abituale';

  @override
  String get onboardingUsualWakeTime => 'Ora della sveglia abituale';

  @override
  String onboardingChartNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ultime $count notti',
      one: 'Ultima notte',
    );
    return '$_temp0';
  }

  @override
  String onboardingChartSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Orari di letto e sveglia delle ultime $count notti',
      one: 'Orari di letto e sveglia dell\'ultima notte',
    );
    return '$_temp0';
  }

  @override
  String onboardingHealthSays(String time) {
    return 'Salute dice $time. Scegli ciò che ti sembra vero.';
  }

  @override
  String onboardingTimeSemantics(String label, String time) {
    return '$label, $time';
  }

  @override
  String get onboardingWatchTitle => 'Porti un orologio a letto?';

  @override
  String onboardingWatchSubtitle(String store) {
    return 'GoodNight lo legge da $store.';
  }

  @override
  String get onboardingWatchPhoneOnly => 'No, solo il telefono';

  @override
  String get onboardingWatchApple => 'Apple Watch';

  @override
  String get onboardingWatchOther => 'Un altro orologio o braccialetto';

  @override
  String get onboardingWatchAny => 'Un orologio o braccialetto';

  @override
  String get onboardingWatchNote =>
      'Con un orologio, le fasi arrivano da lì e i suoni dal telefono.';

  @override
  String get onboardingTourMorningTitle => 'Ogni mattina, un breve replay';

  @override
  String get onboardingTourMorningBody =>
      'La tua notte si riproduce in pochi secondi, poi il report si assesta.';

  @override
  String get onboardingListeningFailed =>
      'Impossibile ascoltare la tua stanza.';

  @override
  String get onboardingListeningTitle => 'Ascoltiamo la tua stanza';

  @override
  String get onboardingListeningTryIt =>
      'Prova ora: di\' qualcosa o batti le mani. Guarda il livello salire.';

  @override
  String get onboardingListeningAllow => 'Consenti microfono';

  @override
  String get onboardingListeningRefusedTitle => 'Puff non sente la tua stanza';

  @override
  String get onboardingListeningRefusedBody =>
      'Senza il microfono il telefono non può sentire le tue notti. Puoi consentirlo più tardi in Impostazioni.';

  @override
  String get onboardingListeningPrompt => 'Tossisci, parla o fai un rumore.';

  @override
  String get onboardingRoomLevelUnknown => 'Livello della stanza sconosciuto';

  @override
  String onboardingRoomLevel(int level) {
    String _temp0 = intl.Intl.pluralLogic(
      level,
      locale: localeName,
      other: 'Livello della stanza $level decibel',
      one: 'Livello della stanza 1 decibel',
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
  String get onboardingOpenSettings => 'Apri Impostazioni';

  @override
  String onboardingRoomRests(int level) {
    return 'La tua stanza è a riposo a $level dB';
  }

  @override
  String get onboardingRoomRestsNote =>
      'Di notte Puff annota ciò che supera questo livello.';

  @override
  String get onboardingAlarmSaveFailed => 'Impossibile salvare la sveglia.';

  @override
  String get onboardingWakeUpBy => 'Sveglia entro';

  @override
  String onboardingWakeUpBySemantics(String time) {
    return 'Sveglia entro le $time';
  }

  @override
  String get onboardingWindowOff => 'No';

  @override
  String onboardingAlarmAtWake(String wake) {
    return 'Alle $wake, anche nel sonno profondo.';
  }

  @override
  String onboardingAlarmBetween(String from, String wake) {
    return 'Tra le $from e le $wake, nel tuo momento più leggero.';
  }

  @override
  String onboardingBedStays(String bed, String goal) {
    return 'L\'ora di letto resta alle $bed per le tue $goal.';
  }

  @override
  String onboardingBedMoves(String bed, String goal) {
    return 'L\'ora di letto si sposta alle $bed, così dormi comunque $goal.';
  }

  @override
  String onboardingNeverAfter(String wake) {
    return 'Mai dopo le $wake.';
  }

  @override
  String get onboardingSetAlarm => 'Imposta sveglia';

  @override
  String get onboardingWakeSheetMessage =>
      'La sveglia smart può suonare prima, mai dopo.';

  @override
  String onboardingWakeOutOfRange(String earliest, String latest) {
    return 'L\'ora della sveglia deve essere tra le $earliest e le $latest.';
  }

  @override
  String onboardingBedOutOfRange(String earliest, String latest) {
    return 'L\'ora di letto deve essere tra le $earliest e le $latest.';
  }

  @override
  String get onboardingFirstMixTitle => 'Ecco cosa stava suonando.';

  @override
  String get onboardingFirstMixBody =>
      'Rendilo tuo: trascina un suono dentro o fuori, toccalo per regolarne il volume. Lo senti subito e viene salvato come il tuo primo mix.';

  @override
  String get onboardingNudgeOff => 'Promemoria della nanna disattivato';

  @override
  String get onboardingNudgeTitle => 'Un promemoria prima di dormire';

  @override
  String onboardingNudgeNoteTitle(String time) {
    return 'Un avviso discreto alle $time';
  }

  @override
  String onboardingNudgeLeadHalfHour(String bed) {
    return 'Mezz\'ora prima della tua ora di letto, le $bed.';
  }

  @override
  String onboardingNudgeLeadHour(String bed) {
    return 'Un\'ora prima della tua ora di letto, le $bed.';
  }

  @override
  String onboardingNudgeLeadMinutes(int minutes, String bed) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minuti prima della tua ora di letto, le $bed.',
      one: '1 minuto prima della tua ora di letto, le $bed.',
    );
    return '$_temp0';
  }

  @override
  String get onboardingNudgeOnlyTitle => 'Solo questo';

  @override
  String get onboardingNudgeOnlyBody =>
      'Niente novità e niente offerte. Solo il promemoria che hai impostato.';

  @override
  String get onboardingNudgeChangeTitle => 'Lo decidi tu';

  @override
  String get onboardingNudgeChangeBody =>
      'Spostalo o disattivalo quando vuoi in Impostazioni.';

  @override
  String get onboardingNudgeAllow => 'Consenti notifiche';

  @override
  String get onboardingNudgeDeclined =>
      'Nessun promemoria per ora. Attivalo quando vuoi in Impostazioni › Notifiche.';

  @override
  String get onboardingNudgeOffTitle => 'Le notifiche sono disattivate';

  @override
  String onboardingNudgeOffBody(String system, String time) {
    return 'Le hai disattivate alla sveglia. Attivale nelle Impostazioni di $system e il promemoria arriverà alle $time.';
  }

  @override
  String get onboardingNudgeTurnOn => 'Attiva';

  @override
  String get onboardingLocationRealTitle => 'Il cielo vero';

  @override
  String get onboardingLocationRealBody =>
      'La scena di stanotte tramonta con il tuo tramonto e si sveglia con la tua alba.';

  @override
  String get onboardingLocationMorningTitle => 'Luce del mattino';

  @override
  String get onboardingLocationMorningBody =>
      'Ogni mattina ti dice quando è sorto il sole, così puoi prendere luce presto.';

  @override
  String get onboardingLocationSeasonsTitle => 'Le tue stagioni';

  @override
  String get onboardingLocationSeasonsBody =>
      'Analisi mette la durata delle tue giornate accanto al tuo sonno.';

  @override
  String get onboardingLocationFromZone => 'Dal tuo fuso orario';

  @override
  String get onboardingLocationTitle => 'Il tuo cielo';

  @override
  String get onboardingLocationAllow => 'Consenti posizione';

  @override
  String onboardingLocationPrivacy(String system) {
    return 'Solo dove ti trovi in modo approssimativo, e resta su questo telefono. Poi te lo chiederà $system.';
  }

  @override
  String get onboardingLocationRefused =>
      'Va bene lo stesso. Impostazioni › Orari del sole può usare la tua posizione più avanti.';

  @override
  String onboardingLocationRefusedCity(String city) {
    return 'Va bene lo stesso. Alba e tramonto arriveranno dal tuo fuso orario, $city. Impostazioni › Orari del sole può usare la tua posizione più avanti.';
  }

  @override
  String onboardingLocationSkyLabel(String month, String dayLength) {
    return '$month · $dayLength';
  }

  @override
  String get onboardingBuildingTitle => 'Creo il tuo piano';

  @override
  String get onboardingBuildingBody =>
      'Dalle tue risposte, un passo alla volta.';

  @override
  String get onboardingSeeMyPlan => 'Vedi il mio piano';

  @override
  String onboardingPlanTargets(String wake, String goal) {
    return 'Sveglia alle $wake, $goal di sonno';
  }

  @override
  String onboardingPlanTargetsResult(String bed, String lightsOut) {
    return 'a letto alle $bed, luci spente entro le $lightsOut';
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
      other: 'altri $count',
      one: '1 altro',
    );
    return '$first, $second, $third e $_temp0';
  }

  @override
  String onboardingPlanConcernsResult(int count, String countWord) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'il tuo report li tiene d\'occhio tutti e $countWord',
      two: 'il tuo report li tiene d\'occhio entrambi',
      one: 'il tuo report lo tiene d\'occhio',
    );
    return '$_temp0';
  }

  @override
  String onboardingPlanCountWord(String count) {
    String _temp0 = intl.Intl.selectLogic(count, {
      '3': 'tre',
      '4': 'quattro',
      '5': 'cinque',
      '6': 'sei',
      '7': 'sette',
      '8': 'otto',
      '9': 'nove',
      '10': 'dieci',
      'other': '$count',
    });
    return '$_temp0';
  }

  @override
  String onboardingPlanRoomResult(int level) {
    return 'Puff annota i suoni sopra $level dB';
  }

  @override
  String onboardingPlanWatch(int count, String source) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$source, ultime $count notti',
      one: '$source, ultima notte',
    );
    return '$_temp0';
  }

  @override
  String onboardingPlanWatchAverage(String asleep) {
    return '$asleep in media';
  }

  @override
  String onboardingPlanWatchAverageGain(String asleep, String gain) {
    return '$asleep in media · $gain da guadagnare';
  }

  @override
  String onboardingPlanSunrise(String time) {
    return 'Alba alle $time dove ti trovi';
  }

  @override
  String onboardingPlanSmartWindow(String from, String wake) {
    return 'finestra smart $from – $wake';
  }

  @override
  String onboardingPlanWakeAt(String wake) {
    return 'sveglia alle $wake';
  }

  @override
  String get onboardingConcernFallingAsleep => 'addormentarti';

  @override
  String get onboardingConcernWakingAtNight => 'i risvegli notturni';

  @override
  String get onboardingConcernWakingTired => 'svegliarti stanco';

  @override
  String get onboardingConcernSnoring => 'il russare';

  @override
  String get onboardingConcernUnderstandingSleep => 'capire il tuo sonno';

  @override
  String get onboardingConcernStress => 'lo stress';

  @override
  String get onboardingConcernLateScreens => 'gli schermi la sera';

  @override
  String get onboardingConcernIrregularSchedule => 'gli orari irregolari';

  @override
  String get onboardingConcernRacingThoughts => 'i pensieri incalzanti';

  @override
  String get onboardingConcernTemperature => 'la temperatura della stanza';

  @override
  String get onboardingConcernPartner => 'un partner';

  @override
  String get onboardingConcernChildren => 'i figli';

  @override
  String get onboardingConcernPet => 'un animale domestico';

  @override
  String get onboardingConcernNoise => 'il rumore';

  @override
  String get onboardingConcernBathroomBreaks => 'andare in bagno';

  @override
  String get onboardingConcernCaffeine => 'la caffeina tardi';

  @override
  String get onboardingConcernAlcohol => 'l\'alcol';

  @override
  String get onboardingSummaryChapter => 'CAPITOLO 3 · IL TUO PIANO';

  @override
  String get onboardingSummaryTitle => 'Il tuo piano';

  @override
  String onboardingSummaryReminder(String time) {
    return 'Promemoria della nanna alle $time';
  }

  @override
  String get onboardingStagesApple => 'Fasi dal tuo Apple Watch';

  @override
  String get onboardingStagesWatch => 'Fasi dal tuo orologio';

  @override
  String get onboardingSoundsPhone => 'Suoni dal telefono';

  @override
  String get onboardingMovementPhone => 'Movimento dal telefono sul materasso';

  @override
  String get onboardingJournalNights => 'Notti che aggiungi nel Diario';

  @override
  String get onboardingJournalMicOff =>
      'Il microfono è disattivato, quindi il telefono non misura';

  @override
  String get onboardingEveryNight => 'Ogni notte';

  @override
  String onboardingGoalPerNight(String goal) {
    return '$goal a notte';
  }

  @override
  String onboardingSmartFrom(String time) {
    return 'Smart dalle $time';
  }

  @override
  String get onboardingSignInFailed => 'Impossibile accedere.';

  @override
  String get onboardingSignInTitle => 'Conserva le tue notti';

  @override
  String get onboardingSignInBody =>
      'Le tue notti e il tuo abbonamento restano con il tuo account, su questo telefono e sul prossimo.';

  @override
  String get onboardingSignInApple => 'Accedi con Apple';

  @override
  String get onboardingSignInGoogle => 'Continua con Google';

  @override
  String get onboardingSignInEmail => 'Continua con email';

  @override
  String get onboardingSoundsGathering => 'Raccolgo i suoni della notte';

  @override
  String get onboardingSoundsOfflineTitle =>
      'I suoni richiedono una connessione';

  @override
  String get onboardingSoundsFailedTitle => 'Impossibile caricare i suoni';

  @override
  String get onboardingSoundsOfflineBody =>
      'GoodNight scarica i suoi suoni notturni una volta sola. Poi funzionano offline.';

  @override
  String get onboardingSoundsFailedBody =>
      'GoodNight riproverà da solo tra un momento.';

  @override
  String onboardingTrialTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Le tue prime $count notti sono gratis',
      one: 'La tua prima notte è gratis',
    );
    return '$_temp0';
  }

  @override
  String get onboardingTrialTonight => 'Stanotte';

  @override
  String onboardingTrialNight(int night) {
    return 'Notte $night';
  }

  @override
  String get onboardingTrialOpensTitle => 'Stanotte: si apre tutto';

  @override
  String get onboardingTrialOpensLine => 'Oggi non paghi nulla.';

  @override
  String onboardingTrialReminderTitle(int night) {
    return 'Notte $night: te lo ricordiamo';
  }

  @override
  String get onboardingTrialReminderLine =>
      'Un avviso due giorni prima della fine.';

  @override
  String get onboardingTrialCheckDate => 'Controlla la data in Impostazioni.';

  @override
  String onboardingTrialPlanTitle(int night) {
    return 'Dopo la notte $night: inizia il tuo piano';
  }

  @override
  String get onboardingTrialPlanLine =>
      'Annulla quando vuoi prima e non ti viene addebitato nulla.';

  @override
  String onboardingTrialTryFor(String price) {
    return 'Prova a $price';
  }

  @override
  String onboardingTrialNightsLabel(int count, int reminder) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count notti gratis da stanotte, con un promemoria la notte $reminder.',
      one: '1 notte gratis da stanotte, con un promemoria la notte $reminder.',
    );
    return '$_temp0';
  }

  @override
  String onboardingTrialNightsLabelNoReminder(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notti gratis da stanotte.',
      one: '1 notte gratis da stanotte.',
    );
    return '$_temp0';
  }

  @override
  String get reminderChannelName => 'Promemoria della nanna';

  @override
  String get reminderChannelDescription =>
      'Un avviso prima dell\'ora in cui vuoi andare a letto.';

  @override
  String get reminderNotificationTitle => 'È ora di rilassarsi';

  @override
  String reminderNotificationBody(String time, String goal) {
    return 'A letto alle $time per rispettare l\'obiettivo di $goal.';
  }

  @override
  String get reminderUnreadable =>
      'Impossibile leggere il promemoria della nanna. Viene mostrato quello predefinito.';

  @override
  String get reminderNotSaved =>
      'Impossibile salvare il promemoria della nanna.';

  @override
  String get reminderSection => 'Notifiche';

  @override
  String get reminderTitle => 'Promemoria della nanna';

  @override
  String get reminderOff => 'No';

  @override
  String get reminderNotificationsOff =>
      'Le notifiche sono disattivate: il promemoria non può comparire.';

  @override
  String reminderSheetMessage(String time) {
    return 'Prima di andare a letto alle $time, in base all\'ora della sveglia e all\'obiettivo di sonno.';
  }

  @override
  String reminderAt(String time) {
    return 'Alle $time';
  }

  @override
  String get reminderRemindMe => 'Ricordamelo';

  @override
  String reminderLeadBefore(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min prima',
      one: '1 min prima',
    );
    return '$_temp0';
  }

  @override
  String get reminderRefusedTitle => 'Le notifiche sono disattivate';

  @override
  String reminderRefusedMessage(String system) {
    return 'Il promemoria è attivo, ma $system non lo mostrerà finché le notifiche non saranno consentite.';
  }

  @override
  String get reminderTurnOn => 'Attiva';

  @override
  String get reminderNotNow => 'Non ora';

  @override
  String get reviewTitle => 'Ti piace GoodNight?';

  @override
  String get reviewMessage => 'La tua risposta ci aiuta a migliorare.';

  @override
  String get reviewYes => 'Sì!';

  @override
  String get reviewNo => 'Non molto';

  @override
  String get reviewClose => 'Chiudi';

  @override
  String get reviewThanksTitle => 'Grazie per avercelo detto';

  @override
  String get reviewThanksMessage =>
      'Dicci cosa migliorare e ci daremo un\'occhiata.';

  @override
  String get reviewWriteToUs => 'Scrivici';

  @override
  String get soundsSettingsUnreadable =>
      'Impossibile leggere Salva clip. Viene mostrata l\'impostazione predefinita.';

  @override
  String get soundsSettingsNotSaved => 'Impossibile salvare Salva clip.';

  @override
  String get soundsSettingsSection => 'Suoni della notte';

  @override
  String get soundsSaveClips => 'Salva clip';

  @override
  String get soundsSaveClipsSubtitle =>
      'In ogni caso i suoni vengono annotati e le registrazioni inviate per addestrare GoodNight';

  @override
  String get soundsQuestionsTitle => 'Aiuta Puff a imparare';

  @override
  String soundsQuestionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tre suoni su cui non eravamo sicuri.',
      two: 'Due suoni su cui non eravamo sicuri.',
      one: 'Un suono su cui non eravamo sicuri.',
    );
    return '$_temp0';
  }

  @override
  String get soundsStopClip => 'Ferma la clip';

  @override
  String get soundsPlayClip => 'Riproduci la clip';

  @override
  String get soundsQuestionsThanks => 'Grazie! Così Puff impara.';

  @override
  String get soundsYes => 'Sì';

  @override
  String get soundsNo => 'No';

  @override
  String get soundsWhatWasIt => 'Che cos\'era?';

  @override
  String get soundsSomethingElse => 'Altro';

  @override
  String get soundsAskSnoring => 'Era russare?';

  @override
  String get soundsAskCough => 'Era tosse?';

  @override
  String get soundsAskSpeech => 'Era qualcuno che parlava?';

  @override
  String get soundsAskNoise => 'Era un rumore forte?';

  @override
  String get soundsKindSnoring => 'Russare';

  @override
  String get soundsKindCough => 'Tosse';

  @override
  String get soundsKindSpeech => 'Parlare';

  @override
  String get soundsKindNoise => 'Rumore forte';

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
    return '$kind · $amount · tipo sconosciuto';
  }

  @override
  String get soundsChipAll => 'Tutti';

  @override
  String get soundsChipNoise => 'Rumore';

  @override
  String get soundsNoClipsSnoring => 'Nessuna clip di russare rimasta.';

  @override
  String get soundsNoClipsCough => 'Nessuna clip di tosse rimasta.';

  @override
  String get soundsNoClipsSpeech => 'Nessuna clip di parlato rimasta.';

  @override
  String get soundsNoClipsNoise => 'Nessuna clip di rumori forti rimasta.';

  @override
  String get soundsNoneSnoring => 'Nessun russare sentito.';

  @override
  String get soundsNoneCough => 'Nessuna tosse sentita.';

  @override
  String get soundsNoneSpeech => 'Nessun parlato sentito.';

  @override
  String get soundsNoneNoise => 'Nessun rumore forte sentito.';

  @override
  String soundsSpan(String from, String to) {
    return '$from–$to';
  }

  @override
  String get soundsPageTitle => 'Suoni della notte';

  @override
  String get soundsDeleteFailed => 'Impossibile eliminare la clip. Riprova.';

  @override
  String get soundsNightGoneTitle => 'Questa notte non c\'è più';

  @override
  String get soundsNightGoneMessage => 'Potrebbe essere stata eliminata.';

  @override
  String get soundsBack => 'Indietro';

  @override
  String get soundsNightFailedTitle => 'Impossibile aprire la notte';

  @override
  String get soundsNightFailedMessage => 'Torna indietro e riprova.';

  @override
  String soundsHeaderClips(String night, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$night · $count clip',
      one: '$night · 1 clip',
    );
    return '$_temp0';
  }

  @override
  String soundsHeaderSounds(String night, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$night · $count suoni',
      one: '$night · 1 suono',
    );
    return '$_temp0';
  }

  @override
  String get soundsClipsOff =>
      'Le clip sono disattivate, quindi questi suoni non si possono riprodurre.';

  @override
  String get soundsSettingsLink => 'Impostazioni';

  @override
  String soundsMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ancora $count suoni.',
      one: 'Ancora 1 suono.',
    );
    return '$_temp0';
  }

  @override
  String get soundsPlay => 'Riproduci';

  @override
  String get soundsDelete => 'Elimina';

  @override
  String soundsDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count suoni eliminati',
      one: 'Clip eliminata',
    );
    return '$_temp0';
  }

  @override
  String get soundsUndo => 'Annulla';

  @override
  String soundsClipPlace(String time, int index, int total) {
    return '$time · $index di $total';
  }

  @override
  String get soundsClipNotPlayed => 'Impossibile riprodurre questa clip.';

  @override
  String soundsDeleteSounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Elimina $count suoni',
      one: 'Elimina',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardTitle => 'Suoni';

  @override
  String soundsCardShaded(String spans) {
    return 'In ombra: i tuoi suoni erano in riproduzione, $spans.';
  }

  @override
  String soundsCardPlayedSpan(String from, String to) {
    return '$from – $to';
  }

  @override
  String get soundsCardAllNight =>
      'I tuoi suoni sono stati riprodotti tutta la notte, quindi i suoni della notte non sono stati ascoltati.';

  @override
  String get soundsCardListen => 'Ascolta la notte';

  @override
  String get soundsCardSee => 'Vedi i suoni della notte';

  @override
  String soundsCardClips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count clip',
      one: '1 clip',
    );
    return '$_temp0';
  }

  @override
  String soundsCardSounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count suoni',
      one: '1 suono',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardNone => 'Nessuno';

  @override
  String get soundsCardWearable =>
      'Per sentire russare e parlare, inizia la notte da Stanotte con il telefono sul letto.';

  @override
  String get soundsCardQuiet =>
      'Una notte tranquilla. Nessun russare, tosse o parlato.';

  @override
  String get soundsCardSnoring => 'Russare';

  @override
  String soundsCardCoughs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Colpi di tosse',
      one: 'Colpo di tosse',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardTalking => 'Parlato';

  @override
  String soundsCardNoises(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Rumori forti',
      one: 'Rumore forte',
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
  String get soundsActivityPlay => 'Riproduci';

  @override
  String get soundsActivityStop => 'Stop';

  @override
  String get soundscapeMixSaved => 'Mix salvato.';

  @override
  String get soundscapeMixNotSaved => 'Impossibile salvare il mix.';

  @override
  String get soundscapeTryAgain => 'Riprova';

  @override
  String get soundscapeNotPlayed => 'Impossibile riprodurre i suoni.';

  @override
  String soundscapeNotDownloadedNamed(String name) {
    return 'Impossibile scaricare $name.';
  }

  @override
  String get soundscapeNotDownloaded => 'Impossibile scaricare i suoni.';

  @override
  String get soundscapeGettingSounds => 'Scarico i suoni';

  @override
  String get soundscapeStopSounds => 'Ferma i suoni';

  @override
  String get soundscapePlaySounds => 'Riproduci i suoni';

  @override
  String get soundscapeSaveMix => 'Salva mix';

  @override
  String get soundscapeAllNight => 'Tutta la notte';

  @override
  String get soundscapeTimerTitle => 'Ferma i suoni dopo';

  @override
  String get soundscapeAllSoundsTitle => 'Tutti i suoni';

  @override
  String get soundscapeAllSoundsMessage =>
      'Tocca un suono per aggiungerlo al tuo mix.';

  @override
  String get soundscapeMixFullLead => 'Il tuo mix è pieno.';

  @override
  String soundscapeMixFullMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Contiene $count suoni: togline uno dall\'anello per aggiungerne un altro.',
    );
    return '$_temp0';
  }

  @override
  String soundscapeMinutesLeft(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min rimasti',
      one: '1 min rimasto',
    );
    return '$_temp0';
  }

  @override
  String soundscapeControlLine(String title, String left) {
    return '$title · $left';
  }

  @override
  String soundscapeGetting(String title) {
    return 'Scarico $title';
  }

  @override
  String soundscapePause(String title) {
    return 'Metti in pausa $title';
  }

  @override
  String soundscapePlay(String title) {
    return 'Riproduci $title';
  }

  @override
  String get soundscapeCardTitle => 'Suoni';

  @override
  String soundscapeCardOn(String title, String timer) {
    return 'Suoni: $title, $timer';
  }

  @override
  String soundscapeCardOffLabel(String title) {
    return 'Suoni: $title, spento';
  }

  @override
  String get soundscapeCardOff => 'Spento';

  @override
  String get soundscapeCardAllNight =>
      'I tuoi suoni vengono riprodotti tutta la notte, quindi i suoni di stanotte non verranno ascoltati.';

  @override
  String get soundscapePageFailedTitle => 'Impossibile aprire Suoni';

  @override
  String get soundscapePageFailedMessage => 'Chiudi l\'app e riaprila.';

  @override
  String get soundscapePageLabel => 'SUONI';

  @override
  String get soundscapePlaybackChannel => 'Suoni';

  @override
  String get soundscapePlaybackTitle => 'I tuoi suoni sono in riproduzione';

  @override
  String get soundscapeSaveMixTitle => 'Salva mix';

  @override
  String get soundscapeSaveMixMessage => 'Dai un nome al tuo mix.';

  @override
  String get soundscapeRenameMixTitle => 'Rinomina mix';

  @override
  String get soundscapeRenameMixMessage => 'Dai un nuovo nome a questo mix.';

  @override
  String get soundscapeMixNameLabel => 'Nome';

  @override
  String get soundscapeMixNameSave => 'Salva';

  @override
  String get soundscapeMixRename => 'Rinomina';

  @override
  String get soundscapeMixDelete => 'Elimina';

  @override
  String get soundscapeMixDeleted => 'Mix eliminato.';

  @override
  String get soundscapeUndo => 'Annulla';

  @override
  String get soundscapeMixNotDeleted => 'Impossibile eliminare il mix.';

  @override
  String soundscapeMixesFull(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hai $count mix salvati. Eliminane uno per salvarne un altro.',
      one: 'Hai $count mix salvato. Eliminalo per salvarne un altro.',
    );
    return '$_temp0';
  }

  @override
  String get soundscapeMixOptionsHint => 'Rinomina o elimina';

  @override
  String get subscriptionPlanMonthly => 'Mensile';

  @override
  String get subscriptionPlanYearly => 'Annuale';

  @override
  String get subscriptionPlanLifetime => 'A vita';

  @override
  String subscriptionPerMonth(String price) {
    return '$price/mese';
  }

  @override
  String subscriptionPerYear(String price) {
    return '$price/anno';
  }

  @override
  String get subscriptionTitle => 'Ottieni GoodNight';

  @override
  String get subscriptionTitleTrial => 'Prova GoodNight gratis';

  @override
  String get subscriptionSubscribe => 'Abbonati';

  @override
  String subscriptionTryFor(String price) {
    return 'Prova a $price';
  }

  @override
  String subscriptionTermsMonthly(String price) {
    return '$price. Si rinnova ogni mese fino all\'annullamento.';
  }

  @override
  String subscriptionTermsYearly(String price) {
    return '$price. Si rinnova ogni anno fino all\'annullamento.';
  }

  @override
  String subscriptionTermsTrialMonthly(String trial, String price) {
    return '$trial gratis, poi $price. Si rinnova ogni mese fino all\'annullamento.';
  }

  @override
  String subscriptionTermsTrialYearly(String trial, String price) {
    return '$trial gratis, poi $price. Si rinnova ogni anno fino all\'annullamento.';
  }

  @override
  String subscriptionDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giorni',
      one: '1 giorno',
    );
    return '$_temp0';
  }

  @override
  String subscriptionWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count settimane',
      one: '1 settimana',
    );
    return '$_temp0';
  }

  @override
  String subscriptionMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mesi',
      one: '1 mese',
    );
    return '$_temp0';
  }

  @override
  String subscriptionYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count anni',
      one: '1 anno',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTrialChip(String trial) {
    return '$trial gratis';
  }

  @override
  String get subscriptionNoTrial => 'nessuna prova';

  @override
  String get subscriptionToday => 'Oggi';

  @override
  String get subscriptionTodayFree => 'Accesso completo, gratis';

  @override
  String subscriptionDay(int day) {
    return 'Giorno $day';
  }

  @override
  String get subscriptionReminderLine =>
      'Te lo ricordiamo due giorni prima della fine';

  @override
  String get subscriptionCheckDate => 'Controlla la data in Impostazioni';

  @override
  String subscriptionChargeLine(String price) {
    return 'Parte $price, a meno che tu non annulli';
  }

  @override
  String subscriptionTodayPaid(String price) {
    return '$price, accesso completo';
  }

  @override
  String get subscriptionEveryMonth => 'Ogni mese';

  @override
  String get subscriptionEveryYear => 'Ogni anno';

  @override
  String subscriptionRenewsLine(String price) {
    return '$price si rinnova, finché non annulli';
  }

  @override
  String subscriptionNothingBefore(int day) {
    return 'Annulla quando vuoi. Nessun addebito prima del giorno $day.';
  }

  @override
  String get subscriptionCancelInSettings =>
      'Annulla quando vuoi in Impostazioni.';

  @override
  String subscriptionFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'prova gratuita di $count giorni',
      one: 'prova gratuita di un giorno',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'prova gratuita di $count settimane',
      one: 'prova gratuita di una settimana',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'prova gratuita di $count mesi',
      one: 'prova gratuita di un mese',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'prova gratuita di $count anni',
      one: 'prova gratuita di un anno',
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
    return 'La $trial è inclusa nel piano $trialPlan. Il piano $plan inizia oggi a $price.';
  }

  @override
  String subscriptionWinBackElsewhere(
    String trialPlan,
    String length,
    String plan,
    String price,
  ) {
    return 'Il piano $trialPlan include $length gratis. Il piano $plan inizia oggi a $price.';
  }

  @override
  String get subscriptionShieldTitle => 'Nessun addebito';

  @override
  String subscriptionShieldLine(int day) {
    return 'prima del giorno $day';
  }

  @override
  String get subscriptionShieldCancelTitle => 'Annulla';

  @override
  String get subscriptionShieldCancelLine => 'quando vuoi';

  @override
  String subscriptionShieldRemind(int day, String price, int reminder) {
    return 'Gratis fino al giorno $day, poi $price a meno che tu non annulli. Te lo ricordiamo il giorno $reminder.';
  }

  @override
  String subscriptionShieldCheckDate(int day, String price) {
    return 'Gratis fino al giorno $day, poi $price a meno che tu non annulli. Controlla la data in Impostazioni.';
  }

  @override
  String subscriptionShieldFree(int day, String price) {
    return 'Gratis fino al giorno $day, poi $price a meno che tu non annulli.';
  }

  @override
  String subscriptionShieldMonthly(String price) {
    return '$price oggi, poi ogni mese finché non annulli.';
  }

  @override
  String subscriptionShieldYearly(String price) {
    return '$price oggi, poi ogni anno finché non annulli.';
  }

  @override
  String get subscriptionNothingToRestore =>
      'Nessun abbonamento da ripristinare.';

  @override
  String get subscriptionNotEntitled =>
      'Il tuo acquisto è andato a buon fine ma non è ancora attivo. Prova Ripristina.';

  @override
  String get subscriptionPending =>
      'In attesa di approvazione. GoodNight si aprirà appena sarà approvato.';

  @override
  String get subscriptionOffline => 'Sei offline. Connettiti e riprova.';

  @override
  String get subscriptionStoreUnavailable =>
      'Gli acquisti non sono disponibili su questo dispositivo.';

  @override
  String get subscriptionPlanUnavailable =>
      'Questo piano non è disponibile al momento.';

  @override
  String get subscriptionAlreadyOwned =>
      'Hai già questo piano. Prova Ripristina.';

  @override
  String get subscriptionFailed => 'Si è verificato un problema. Riprova.';

  @override
  String get subscriptionFinishFailed => 'Impossibile completare. Riprova.';

  @override
  String get subscriptionTryAgain => 'Riprova';

  @override
  String get subscriptionLastStep => 'Ultimo passo';

  @override
  String get subscriptionLoadFailedTitle => 'Impossibile caricare i piani';

  @override
  String get subscriptionLoadFailedMessage =>
      'Controlla la connessione e riprova.';

  @override
  String get subscriptionRestore => 'Ripristina';

  @override
  String get subscriptionRestoring => 'Ripristino…';

  @override
  String get subscriptionTerms => 'Termini';

  @override
  String get subscriptionPrivacy => 'Privacy';

  @override
  String get subscriptionReminderChannel => 'Promemoria del periodo gratuito';

  @override
  String get subscriptionReminderChannelInfo =>
      'Un avviso due giorni prima della fine del periodo gratuito.';

  @override
  String get subscriptionReminderTitle =>
      'Il tuo periodo gratuito finisce tra due giorni';

  @override
  String get subscriptionReminderBody =>
      'Non ti viene addebitato nulla se annulli oggi.';

  @override
  String subscriptionRowTitle(String plan) {
    return 'GoodNight $plan';
  }

  @override
  String subscriptionEnds(String date) {
    return 'Termina il $date';
  }

  @override
  String subscriptionFreeUntil(String date) {
    return 'Gratis fino al $date';
  }

  @override
  String subscriptionFreeUntilThen(String date, String price) {
    return 'Gratis fino al $date, poi $price';
  }

  @override
  String subscriptionRenews(String date) {
    return 'Si rinnova il $date';
  }

  @override
  String subscriptionRenewsAt(String date, String price) {
    return 'Si rinnova il $date a $price';
  }

  @override
  String get subscriptionBillingIssue =>
      'Il tuo store non è riuscito a riscuotere l\'ultimo pagamento. Aggiornalo in Gestisci abbonamento.';

  @override
  String get subscriptionManageFailed =>
      'Impossibile aprire gli abbonamenti del tuo store.';

  @override
  String get subscriptionSection => 'Abbonamento';

  @override
  String get subscriptionManage => 'Gestisci abbonamento';

  @override
  String get subscriptionDeleteTitle => 'Hai un abbonamento attivo';

  @override
  String get subscriptionDeleteMessage =>
      'Eliminare l\'account non lo annulla. Il tuo store continua ad addebitare finché non lo annulli lì.';

  @override
  String get subscriptionDeleteContinue => 'Continua con l\'eliminazione';

  @override
  String subscriptionStartFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Inizia $count giorni gratis',
      one: 'Inizia il giorno gratis',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Inizia $count settimane gratis',
      one: 'Inizia la settimana gratis',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Inizia $count mesi gratis',
      one: 'Inizia il mese gratis',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Inizia $count anni gratis',
      one: 'Inizia l\'anno gratis',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Accesso completo, gratis per $count giorni',
      one: 'Accesso completo, gratis per un giorno',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Accesso completo, gratis per $count settimane',
      one: 'Accesso completo, gratis per una settimana',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Accesso completo, gratis per $count mesi',
      one: 'Accesso completo, gratis per un mese',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Accesso completo, gratis per $count anni',
      one: 'Accesso completo, gratis per un anno',
    );
    return '$_temp0';
  }

  @override
  String subscriptionWinBackChip(String length) {
    return 'Bentornato · $length gratis';
  }

  @override
  String subscriptionNothingBeforeDate(String date) {
    return 'Annulla quando vuoi. Nessun addebito prima del $date.';
  }

  @override
  String subscriptionShieldLineDate(String date) {
    return 'prima del $date';
  }

  @override
  String subscriptionShieldRemindDate(
    String date,
    String price,
    String reminder,
  ) {
    return 'Gratis fino al $date, poi $price a meno che tu non annulli. Te lo ricordiamo il $reminder.';
  }

  @override
  String subscriptionShieldCheckSettingsDate(String date, String price) {
    return 'Gratis fino al $date, poi $price a meno che tu non annulli. Controlla la data in Impostazioni.';
  }

  @override
  String subscriptionShieldFreeDate(String date, String price) {
    return 'Gratis fino al $date, poi $price a meno che tu non annulli.';
  }

  @override
  String sunUpSince(String time) {
    return 'Il sole è sorto alle $time.';
  }

  @override
  String sunUpSinceAbout(String time) {
    return 'Il sole è sorto verso le $time.';
  }

  @override
  String sunSunriseAt(String time) {
    return 'Alba alle $time.';
  }

  @override
  String sunSunriseAtAbout(String time) {
    return 'Alba verso le $time.';
  }

  @override
  String get sunDaylightNow =>
      'Dieci minuti di luce del giorno adesso ti aiutano a dormire stanotte.';

  @override
  String get sunDaylightSoon =>
      'Dieci minuti di luce del giorno subito dopo ti aiutano a dormire stanotte.';

  @override
  String get sunSection => 'Sole e cielo';

  @override
  String get sunEstimated => 'Gli orari del sole sono stimati.';

  @override
  String get sunAllowLocationMessage =>
      'Consenti la posizione per avere la tua alba e il tuo tramonto.';

  @override
  String get sunAllowLocation => 'Consenti posizione';

  @override
  String get sunTimes => 'Orari del sole';

  @override
  String get sunNotKnownYet => 'Non ancora noti';

  @override
  String get sunUpAllDay => 'Sole alto tutto il giorno';

  @override
  String get sunDownAllDay => 'Sole sotto l\'orizzonte tutto il giorno';

  @override
  String sunAllDayFromTimeZone(String times) {
    return '$times, dal tuo fuso orario';
  }

  @override
  String sunTimesFromTimeZone(String sunrise, String sunset) {
    return 'Circa $sunrise e $sunset, dal tuo fuso orario';
  }

  @override
  String get sunFromLocation => 'Dalla tua posizione';

  @override
  String sunTimesValue(String sunrise, String sunset) {
    return '$sunrise · $sunset';
  }

  @override
  String get tonightGoodMorning => 'Buongiorno';

  @override
  String get tonightGoodAfternoon => 'Buon pomeriggio';

  @override
  String get tonightGoodEvening => 'Buonasera';

  @override
  String get tonightCheckIn => 'Check-in';

  @override
  String get tonightSeeNight => 'Vedi la mia notte';

  @override
  String get tonightStartSleep => 'Inizia il sonno';

  @override
  String tonightSourceAppleWatch(String source) {
    return 'Apple Watch · tramite $source';
  }

  @override
  String tonightSourceWatch(String source) {
    return 'Il tuo orologio · tramite $source';
  }

  @override
  String get tonightTitle => 'Stanotte';

  @override
  String tonightLastNightScore(int score) {
    return 'Ieri notte $score';
  }

  @override
  String get tonightAllowMicrophone => 'Consenti il microfono';

  @override
  String tonightNoPhoneWatch(String link) {
    return 'Le tue notti arrivano dal tuo orologio. $link per misurare anche con il telefono.';
  }

  @override
  String tonightNoPhoneJournal(String link) {
    return 'Le tue notti arrivano dal Diario. $link per misurare con il telefono.';
  }

  @override
  String get tonightLastNight => 'Ieri notte';

  @override
  String tonightTimeRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get tonightAsleep => 'di sonno';

  @override
  String get tonightInBed => 'a letto';

  @override
  String get tonightToFallAsleep => 'per addormentarti';

  @override
  String get tonightEstimated => 'Stimato dal telefono';

  @override
  String get tonightTargetsSaveFailed =>
      'Impossibile salvare i tuoi obiettivi di sonno.';

  @override
  String get tonightBedSheetTitle => 'Ora di letto';

  @override
  String tonightBedOutOfRange(String earliest, String latest) {
    return 'L\'ora di letto deve essere tra le $earliest e le $latest.';
  }

  @override
  String get tonightSave => 'Salva';

  @override
  String get trackedNightWakeUpBy => 'Sveglia entro';

  @override
  String trackedNightWakeUpByTime(String time) {
    return 'Sveglia entro le $time';
  }

  @override
  String get trackedNightAlarmOff => 'No';

  @override
  String get trackedNightAlarmTonight => 'Sveglia stanotte';

  @override
  String get trackedNightWindowOff => 'No';

  @override
  String trackedNightAlarmTooLate(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Può suonare al massimo $hours ore dopo l\'inizio.',
      one: 'Può suonare al massimo 1 ora dopo l\'inizio.',
    );
    return '$_temp0';
  }

  @override
  String trackedNightSmartWindow(String from, String wake) {
    return 'Tra le $from e le $wake, nel tuo momento più leggero.';
  }

  @override
  String get trackedNightAlarmNotificationsOff =>
      'Le notifiche sono disattivate: Posticipa e Stop solo nell\'app.';

  @override
  String get trackedNightNoAlarmTonight =>
      'Nessuna sveglia stanotte. Termina tu la notte al mattino.';

  @override
  String get trackedNightWakeSheetMessage =>
      'La sveglia smart può suonare prima, mai dopo.';

  @override
  String trackedNightWakeTooLate(int hours, String latest) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other:
          'Può suonare al massimo $hours ore dopo l\'inizio. Ora al più tardi alle $latest.',
      one:
          'Può suonare al massimo 1 ora dopo l\'inizio. Ora al più tardi alle $latest.',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightSave => 'Salva';

  @override
  String get trackedNightCheckInOpenFailedTitle =>
      'Impossibile aprire la notte';

  @override
  String get trackedNightCheckInOpenFailedMessage =>
      'Torna indietro e riprova.';

  @override
  String get trackedNightBack => 'Indietro';

  @override
  String get trackedNightFinishFailed =>
      'Impossibile terminare la notte. Riprova.';

  @override
  String get trackedNightFinishFailedLater =>
      'Impossibile terminare la notte. Riprova, oppure torna indietro: verrà terminata alla prossima apertura di GoodNight.';

  @override
  String get trackedNightBackToTonight => 'Torna a Stanotte';

  @override
  String get trackedNightGoodMorning => 'Buongiorno';

  @override
  String get trackedNightHowDoYouFeel => 'Come ti senti?';

  @override
  String trackedNightCheckInNight(String night, String start, String end) {
    return '$night · $start – $end';
  }

  @override
  String get trackedNightNoteLabel => 'Nota';

  @override
  String get trackedNightNoteHint => 'Qualcosa sulla notte? (facoltativo)';

  @override
  String get trackedNightSeeMyNight => 'Vedi la mia notte';

  @override
  String get trackedNightTagsTonight => 'Stanotte';

  @override
  String trackedNightTagsHealthSource(String store) {
    return 'Allenamenti e passi arrivano da $store.';
  }

  @override
  String get trackedNightTagsTitle => 'Tag';

  @override
  String get trackedNightTagsEdit => 'Modifica';

  @override
  String get trackedNightTagsNone => 'Nessun tag per questa notte.';

  @override
  String trackedNightWorkoutAt(String time) {
    return 'Allenamento $time';
  }

  @override
  String trackedNightWorkoutFrom(String time, String store) {
    return 'L\'allenamento delle $time arriva da $store.';
  }

  @override
  String get trackedNightDone => 'Fine';

  @override
  String get trackedNightDeleteFailed =>
      'Impossibile eliminare la notte. Riprova.';

  @override
  String get trackedNightAnswerSaveFailed =>
      'Impossibile salvare la tua risposta. Riprova.';

  @override
  String get trackedNightTagsSaveFailed =>
      'Impossibile salvare i tag. Riprova.';

  @override
  String get trackedNightGoneTitle => 'Questa notte non c\'è più';

  @override
  String get trackedNightGoneMessage => 'Potrebbe essere stata eliminata.';

  @override
  String trackedNightStoppedPartial(String time) {
    return 'Interrotta alle $time · notte parziale';
  }

  @override
  String get trackedNightWhy => 'Perché';

  @override
  String get trackedNightSources => 'Fonti';

  @override
  String get trackedNightHowWeMeasure => 'Come misuriamo';

  @override
  String trackedNightInterruptedBanner(String time) {
    return 'GoodNight si è fermato alle $time, quindi il resto della notte non è stato misurato. Ecco cosa ha registrato.';
  }

  @override
  String get trackedNightNoMovementTitle => 'Nessun movimento rilevato';

  @override
  String get trackedNightNoMovementMessage =>
      'Stanotte metti il telefono sul materasso vicino al cuscino, a faccia in giù.';

  @override
  String get trackedNightStages => 'Fasi';

  @override
  String trackedNightMeasuredSpan(String start, String end) {
    return '$start – $end misurato';
  }

  @override
  String trackedNightInBed(String duration) {
    return '$duration a letto';
  }

  @override
  String get trackedNightFeltAwful => 'Ti sentivi malissimo';

  @override
  String get trackedNightFeltPoor => 'Ti sentivi poco bene';

  @override
  String get trackedNightFeltOkay => 'Ti sentivi così così';

  @override
  String get trackedNightFeltGood => 'Ti sentivi bene';

  @override
  String get trackedNightFeltGreat => 'Ti sentivi benissimo';

  @override
  String get trackedNightDeleteNight => 'Elimina notte';

  @override
  String trackedNightAsleepUntil(String time) {
    return 'Sonno fino alle $time';
  }

  @override
  String get trackedNightTimeAsleep => 'Tempo di sonno';

  @override
  String get trackedNightFellAsleepIn => 'Tempo per addormentarsi';

  @override
  String get trackedNightNotRecorded => 'Non registrato';

  @override
  String get trackedNightNeverSettled => 'Mai addormentato';

  @override
  String get trackedNightEfficiency => 'Efficienza';

  @override
  String trackedNightEfficiencyValue(int percent) {
    return '$percent%';
  }

  @override
  String get trackedNightWokeUp => 'Risvegli';

  @override
  String trackedNightAwakenings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count volte',
      one: '1 volta',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightLowestHeartRate => 'Frequenza cardiaca minima';

  @override
  String trackedNightHeartRateValue(int rate) {
    return '$rate bpm';
  }

  @override
  String get trackedNightHeartRateVariability =>
      'Variabilità della frequenza cardiaca';

  @override
  String trackedNightHrvValue(int milliseconds) {
    return '$milliseconds ms';
  }

  @override
  String get trackedNightHowWeMeasureMessage =>
      'Le fasi del telefono sono stime.';

  @override
  String get trackedNightGotIt => 'Ho capito';

  @override
  String get trackedNightMovementTitle => 'Movimento';

  @override
  String get trackedNightMovementBody =>
      'Sul materasso il telefono sente quando ti giri. I lunghi periodi di immobilità contano come sonno leggero o profondo.';

  @override
  String get trackedNightSoundTitle => 'Suono';

  @override
  String get trackedNightSoundBody =>
      'Il microfono sente quanto è rumorosa la stanza.';

  @override
  String get trackedNightEstimateTitle => 'Una stima, non una diagnosi';

  @override
  String get trackedNightEstimateBody =>
      'Un telefono non può vedere il sonno REM. Un orologio con sensore di frequenza cardiaca misura in modo più preciso.';

  @override
  String trackedNightSourcesMessage(String watch, String store) {
    return '$watch ha misurato questa notte. GoodNight l\'ha letta da $store.';
  }

  @override
  String trackedNightSourcesStages(String watch) {
    return 'Da $watch, che misura con la tua frequenza cardiaca.';
  }

  @override
  String trackedNightSourcesTimesOnly(String watch) {
    return '$watch ha fornito gli orari del tuo sonno, senza fasi.';
  }

  @override
  String get trackedNightSourcesHeartRateTitle => 'Frequenza cardiaca';

  @override
  String trackedNightSourcesHeartRate(String watch, String store) {
    return 'Da $watch, letta da $store.';
  }

  @override
  String get trackedNightSourcesSoundsTitle => 'Suoni';

  @override
  String get trackedNightSourcesSoundsPhone => 'Dal telefono sul tuo letto.';

  @override
  String get trackedNightSourcesSoundsNone =>
      'Inizia la notte da Stanotte con il telefono sul letto per sentire russare e parlare.';

  @override
  String get trackedNightSourcePhoneLowSignal =>
      'Telefono · solo orari, senza fasi';

  @override
  String get trackedNightSourcePhoneTimes => 'Telefono · solo orari';

  @override
  String get trackedNightSourcePhoneStages => 'Telefono · fasi stimate';

  @override
  String get trackedNightSourceManual => 'Manuale · solo orari';

  @override
  String trackedNightSourceHealthTimes(String store) {
    return '$store · solo orari';
  }

  @override
  String trackedNightSourceWatch(String watch, String store) {
    return '$watch · tramite $store';
  }

  @override
  String trackedNightSourceWatchTimes(String watch, String store) {
    return '$watch · tramite $store · solo orari';
  }

  @override
  String trackedNightTitle(String weekday) {
    return 'Notte di $weekday';
  }

  @override
  String trackedNightOlderTitle(String weekday, String date) {
    return '$weekday $date';
  }

  @override
  String get trackedNightScorePartial => 'Parziale';

  @override
  String get trackedNightScorePoor => 'Scarso';

  @override
  String get trackedNightScoreFair => 'Discreto';

  @override
  String get trackedNightScoreGood => 'Buono';

  @override
  String get trackedNightScoreGreat => 'Ottimo';

  @override
  String get trackedNightScoreTooShort => 'Troppo breve';

  @override
  String get trackedNightMicrophoneDenied =>
      'Attiva il microfono in Impostazioni per misurare la notte.';

  @override
  String get trackedNightAlarmUnsupported =>
      'Questo telefono non può impostare la sveglia. Disattivala per stanotte.';

  @override
  String get trackedNightStartFailed =>
      'Impossibile iniziare la notte. Riprova.';

  @override
  String get trackedNightNotificationsOffTitle =>
      'Le notifiche sono disattivate';

  @override
  String get trackedNightNotificationsOffMessage =>
      'La sveglia suona comunque, ma il telefono bloccato non mostrerà Posticipa o Stop. Attivale per fermarla dalla schermata di blocco.';

  @override
  String get trackedNightTurnOn => 'Attiva';

  @override
  String get trackedNightStartAnyway => 'Inizia comunque';

  @override
  String get trackedNightSetupTitle => 'Prima di dormire';

  @override
  String get trackedNightPlacementTitle => 'Telefono sul materasso';

  @override
  String get trackedNightPlacementMessage =>
      'Vicino al cuscino, a faccia in giù. Sente i tuoi movimenti e ascolta la stanza.';

  @override
  String get trackedNightCharging => 'In carica. Sei pronto per la notte.';

  @override
  String get trackedNightPlugInTitle => 'Collega il caricabatterie';

  @override
  String get trackedNightPlugInMessage =>
      'Misurare tutta la notte consuma molta batteria.';

  @override
  String get trackedNightStart => 'Inizia';

  @override
  String get trackedNightShortTitle => 'Una notte breve';

  @override
  String trackedNightShortMessage(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other:
          '$minutes minuti sono troppo pochi per misurare una notte. Vuoi scartarla?',
      one: '1 minuto è troppo poco per misurare una notte. Vuoi scartarla?',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightDiscard => 'Scarta';

  @override
  String get trackedNightKeepIt => 'Tienila';

  @override
  String get trackedNightDiscardFailed => 'Impossibile scartare la notte.';

  @override
  String trackedNightNotKept(String day) {
    return 'Non tenuta: hai già una notte il $day';
  }

  @override
  String get trackedNightNoAlarm => 'Nessuna sveglia';

  @override
  String trackedNightSmartFrom(String time) {
    return 'Smart dalle $time';
  }

  @override
  String trackedNightRingsAgainAt(String time) {
    return 'Suona di nuovo alle $time';
  }

  @override
  String trackedNightWakeUpByRangAt(String wake, String rang) {
    return 'Sveglia entro le $wake · ha suonato alle $rang';
  }

  @override
  String trackedNightRangAt(String time) {
    return 'ha suonato alle $time';
  }

  @override
  String get trackedNightSnoozed => 'Posticipata';

  @override
  String trackedNightSnooze(String duration) {
    return 'Posticipa $duration';
  }

  @override
  String get trackedNightNoSnoozesLeft => 'Nessun posticipo rimasto';

  @override
  String get trackedNightHoldToStop => 'Tieni premuto per fermare';
}
