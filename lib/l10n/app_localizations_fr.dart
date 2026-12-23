// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get accountDeleteRemovesData => 'Tes données dans l\'app';

  @override
  String accountDeleteRemovesSignIn(String email) {
    return 'Ta connexion ($email)';
  }

  @override
  String get accountDeleteSubscriptionNote =>
      'Ton abonnement n\'est pas résilié pour autant : la facturation continue sur ta boutique d\'apps jusqu\'à ce que tu le résilies là-bas.';

  @override
  String get accountDeleteTitle => 'Supprimer le compte';

  @override
  String get accountDeleteGuestTitle => 'Supprimer mes données';

  @override
  String get accountDeleteIntro =>
      'Ceci supprime définitivement de nos serveurs, tout de suite :';

  @override
  String get accountDeleteAfter => 'Tu seras déconnecté. Action irréversible.';

  @override
  String get accountDeleteAlmostDone =>
      'Presque fini : tes données sont supprimées, mais pas encore ta connexion. Réessaie pour terminer.';

  @override
  String get accountDeleteFinish => 'Réessayer';

  @override
  String get accountDeleteConfirmTitle => 'Tout supprimer ?';

  @override
  String get accountDeleteConfirmBody =>
      'Tes données disparaîtront pour de bon.';

  @override
  String get accountDeleteConfirmAppleBody =>
      'Tes données disparaîtront pour de bon. Connecte-toi avec Apple pour confirmer.';

  @override
  String get accountDeleteConfirm => 'Supprimer';

  @override
  String get accountDeleteSignInTitle => 'Confirme que c\'est toi';

  @override
  String get accountDeletePasswordBody =>
      'Saisis ton mot de passe pour supprimer ton compte.';

  @override
  String get accountDeleteSignInBody =>
      'Reconnecte-toi pour supprimer ton compte.';

  @override
  String get accountDeleteSignInGoogleBody =>
      'Reconnecte-toi avec Google pour supprimer ton compte.';

  @override
  String get accountDeleteSignInAppleBody =>
      'Reconnecte-toi avec Apple pour supprimer ton compte.';

  @override
  String get accountDeleteSignInOr => 'ou';

  @override
  String get accountDeleteUnavailable =>
      'La suppression de compte n\'est pas encore disponible : rien n\'a été supprimé.';

  @override
  String get accountDeleteOffline =>
      'Tu es hors ligne : rien n\'a été supprimé. Connecte-toi à Internet et réessaie.';

  @override
  String get accountDeletePasswordWrong => 'Mot de passe incorrect';

  @override
  String get accountDeleteOtherAccount =>
      'C\'est un autre compte. Connecte-toi avec celui que tu utilises ici.';

  @override
  String get accountDeleteTooManyRequests =>
      'Trop de tentatives. Réessaie plus tard';

  @override
  String get accountDeleteFailed =>
      'Impossible de supprimer tes données. Réessaie';

  @override
  String get accountPrivacyTitle => 'Confidentialité';

  @override
  String get accountPrivacyShareUsage => 'Partager les données d\'utilisation';

  @override
  String get accountPrivacyShareUsageInfo =>
      'Utilisation, rapports de plantage et résultats des nuits';

  @override
  String get accountPrivacyPolicy => 'Politique de confidentialité';

  @override
  String get accountPrivacySaveFailed =>
      'Impossible d\'enregistrer ton choix. Réessaie';

  @override
  String get accountDeleteAlmostDoneTitle => 'Presque fini';

  @override
  String get accountDeleteAlmostDoneBody =>
      'tes données sont supprimées, mais pas encore ta connexion. Réessaie pour terminer.';

  @override
  String get accountKeepNightsTitle => 'Garde tes nuits';

  @override
  String get accountKeepNightsMessage =>
      'Un compte garde tes nuits si tu changes de téléphone.';

  @override
  String get accountDeletedTitle => 'Compte supprimé';

  @override
  String get accountDeletedMessage =>
      'Tes nuits ont disparu de ce téléphone et de notre serveur.';

  @override
  String get accountDeletedStartAgain => 'Recommencer';

  @override
  String get accountSettingsTitle => 'Réglages';

  @override
  String get accountSettingsAccount => 'Compte';

  @override
  String get accountSettingsHelp => 'Aide';

  @override
  String get accountSettingsHelpFeedback => 'Aide et avis';

  @override
  String get accountSettingsDataPrivacy => 'Données et confidentialité';

  @override
  String get accountCreate => 'Créer un compte';

  @override
  String get accountCreateInfo => 'Garde tes nuits si tu changes de téléphone';

  @override
  String get accountSignIn => 'Se connecter';

  @override
  String get accountSignedIn => 'Connecté';

  @override
  String get accountSignOut => 'Se déconnecter';

  @override
  String get accountMethodEmail => 'E-mail';

  @override
  String get accountShareAnalytics =>
      'Partager les statistiques d\'utilisation';

  @override
  String get accountShareAnalyticsInfoAppleHealth =>
      'Jamais de valeurs d\'Apple Health ni d\'enregistrements';

  @override
  String get accountShareAnalyticsInfoHealthConnect =>
      'Jamais de valeurs de Health Connect ni d\'enregistrements';

  @override
  String get alarmNotificationTitle => 'Bonjour';

  @override
  String get alarmNotificationSnooze => 'Répéter';

  @override
  String get alarmNotificationStop => 'Arrêter';

  @override
  String get alarmChannel => 'Alarme';

  @override
  String get alarmSettingsUnreadable =>
      'Impossible de lire les réglages de l\'alarme. Valeurs par défaut affichées.';

  @override
  String get alarmSettingsNotSaved =>
      'Impossible d\'enregistrer les réglages de l\'alarme.';

  @override
  String get alarmSection => 'Alarme';

  @override
  String get alarmNotificationsOffLead => 'Notifications désactivées :';

  @override
  String get alarmNotificationsOffMessage =>
      'Répéter et Arrêter seulement dans l\'app.';

  @override
  String get alarmTurnOn => 'Activer';

  @override
  String get alarmSmartWindow => 'Fenêtre intelligente';

  @override
  String get alarmSmartWindowOff => 'Sonne à ton heure de réveil';

  @override
  String get alarmSmartWindowOn => 'Point de départ d\'Avant de dormir';

  @override
  String get alarmSmartWindowMessage =>
      'Avant de dormir part d\'ici chaque soir.';

  @override
  String get alarmSnooze => 'Répéter';

  @override
  String get alarmSnoozeMessage => 'Délai avant qu\'elle sonne à nouveau.';

  @override
  String get alarmSnoozeLimit => 'Limite de répétitions';

  @override
  String get alarmSnoozeLimitMessage =>
      'Après la dernière répétition, l\'alarme ne propose plus qu\'Arrêter.';

  @override
  String get alarmOff => 'Désactivée';

  @override
  String get alarmNoLimit => 'Sans limite';

  @override
  String alarmSnoozes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count répétitions',
      one: '$count répétition',
    );
    return '$_temp0';
  }

  @override
  String get announcementsChannelName => 'Nouvelles de GoodNight';

  @override
  String get announcementsChannelDescription =>
      'Nouveaux sons, fonctionnalités et conseils.';

  @override
  String get appTitle => 'GoodNight';

  @override
  String get appStartFailedTitle => 'Démarrage impossible';

  @override
  String get appStartFailedMessage => 'Vérifie ta connexion et réessaie.';

  @override
  String get appTryAgain => 'Réessayer';

  @override
  String get authSignIn => 'Se connecter';

  @override
  String get authSignUp => 'Créer un compte';

  @override
  String get authSignInWithEmail => 'Se connecter par e-mail';

  @override
  String get authEmail => 'E-mail';

  @override
  String get authPassword => 'Mot de passe';

  @override
  String get authForgotPassword => 'Mot de passe oublié ?';

  @override
  String get authSwitchToSignUp => 'Pas de compte ? Crée-en un';

  @override
  String get authSwitchToSignIn => 'Déjà un compte ? Connecte-toi';

  @override
  String get authContinueWithGoogle => 'Continuer avec Google';

  @override
  String get authContinueWithApple => 'Continuer avec Apple';

  @override
  String get authUseEmail => 'Utiliser plutôt l\'e-mail';

  @override
  String get authOtherOptions => 'Autres options';

  @override
  String get authContinueAsGuest => 'Continuer en invité';

  @override
  String get authSigningIn => 'Connexion…';

  @override
  String authTerms(String terms, String privacy) {
    return 'En continuant, tu acceptes les $terms et la $privacy.';
  }

  @override
  String get authTermsLink => 'Conditions';

  @override
  String get authPrivacyLink => 'Politique de confidentialité';

  @override
  String get authInvalidEmail => 'Saisis un e-mail valide';

  @override
  String get authShortPassword => 'Au moins 6 caractères';

  @override
  String get authResetSent => 'E-mail de réinitialisation envoyé';

  @override
  String get authSignInFailed => 'La connexion n\'a pas abouti. Réessaie.';

  @override
  String get authLinkFailed => 'Connexion impossible. Réessaie.';

  @override
  String get authNotNow => 'Plus tard';

  @override
  String get authReplaceGuestTitle => 'Utiliser ton compte existant ?';

  @override
  String get authReplaceGuestBody =>
      'Tes nuits restent sur ce téléphone. Les réglages du compte s\'appliquent désormais.';

  @override
  String get authReplaceGuestConfirm => 'Utiliser ce compte';

  @override
  String get authVerifyEmailTitle => 'Vérifie tes e-mails';

  @override
  String get authVerifyEmailBody =>
      'Touche le lien qu\'on t\'a envoyé pour finir de créer ton compte. On continue dès qu\'il est confirmé.';

  @override
  String get authSentTo => 'Envoyé à';

  @override
  String get authWaitingForVerification => 'En attente de confirmation…';

  @override
  String get authResendEmail => 'Renvoyer l\'e-mail';

  @override
  String authResendIn(String seconds) {
    return 'Renvoyer dans $seconds s';
  }

  @override
  String get authEmailSent => 'E-mail envoyé';

  @override
  String get authUseAnotherAccount => 'Utiliser un autre e-mail';

  @override
  String get authChangeEmailTitle => 'Changer d\'e-mail';

  @override
  String get authChangeEmailBody =>
      'On t\'enverra un nouveau lien. Tes données restent sur ce compte.';

  @override
  String get authNewEmail => 'Nouvel e-mail';

  @override
  String get authSendLink => 'Envoyer le lien';

  @override
  String get authSignOutInstead => 'Me déconnecter plutôt';

  @override
  String get authVerificationFailed => 'Un problème est survenu. Réessaie.';

  @override
  String get authTooManyEmails =>
      'Attends une minute avant de renvoyer un e-mail.';

  @override
  String get authErrorWrongCredentials => 'E-mail ou mot de passe incorrect';

  @override
  String get authErrorEmailInUse => 'Cet e-mail est déjà utilisé';

  @override
  String get authErrorWeakPassword => 'Mot de passe trop faible';

  @override
  String get authErrorInvalidEmail => 'Adresse e-mail non valide';

  @override
  String get authErrorRecentLogin => 'Reconnecte-toi pour continuer';

  @override
  String get authErrorSignIn => 'Connexion impossible. Réessaie';

  @override
  String get authErrorGeneric => 'Un problème est survenu. Réessaie';

  @override
  String get authSignInWithApple => 'Se connecter avec Apple';

  @override
  String get authEmailHint => 'toi@exemple.com';

  @override
  String get authPasswordHint => 'Au moins 6 caractères';

  @override
  String get authOrWithEmail => 'ou par e-mail';

  @override
  String get backupNotYet => 'Pas encore sauvegardé';

  @override
  String get backupJustNow => 'Sauvegardé · à l\'instant';

  @override
  String backupMinutesAgo(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Sauvegardé · il y a $minutes min',
      one: 'Sauvegardé · il y a $minutes min',
    );
    return '$_temp0';
  }

  @override
  String backupHoursAgo(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Sauvegardé · il y a $hours h',
      one: 'Sauvegardé · il y a $hours h',
    );
    return '$_temp0';
  }

  @override
  String get backupYesterday => 'Sauvegardé · hier';

  @override
  String backupDaysAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Sauvegardé · il y a $days jours',
      one: 'Sauvegardé · il y a $days jour',
    );
    return '$_temp0';
  }

  @override
  String get backupExport => 'Exporter mes nuits';

  @override
  String get backupExportInfo => 'Le résumé de chaque nuit, en CSV et JSON';

  @override
  String get backupDeleteAll => 'Supprimer toutes les nuits';

  @override
  String get backupDeleteAllTitle => 'Supprimer toutes les nuits ?';

  @override
  String get backupDeleteAllMessage =>
      'Chaque nuit, extrait et journal disparaît, sur ce téléphone et sur notre serveur. Ton compte et tes réglages restent.';

  @override
  String get backupDeleteAllFailed =>
      'Impossible de supprimer toutes les nuits. Réessaie.';

  @override
  String get backupExportFailed =>
      'Impossible d\'exporter tes nuits. Réessaie.';

  @override
  String get backupDeletedAll => 'Toutes les nuits supprimées';

  @override
  String get captureNotificationChannel => 'Nuit';

  @override
  String get captureNotificationTitle => 'Suivi de ta nuit';

  @override
  String get captureMicrophoneOff => 'Le micro est désactivé.';

  @override
  String get captureMicrophoneOffMessage =>
      'Sans lui, la nuit ne peut pas être mesurée.';

  @override
  String get captureAllowMicrophone => 'Autoriser le micro';

  @override
  String get commonCancel => 'Annuler';

  @override
  String get commonRetry => 'Réessayer';

  @override
  String get coreStageAwake => 'Éveil';

  @override
  String get coreStageRem => 'Paradoxal';

  @override
  String get coreStageLight => 'Léger';

  @override
  String get coreStageDeep => 'Profond';

  @override
  String coreStageDuration(String stage, String duration) {
    return '$stage $duration';
  }

  @override
  String coreStagesLabel(String summary) {
    return 'Phases de sommeil : $summary';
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
  String get coreSoundSnoring => 'Ronflement';

  @override
  String get coreSoundCough => 'Toux';

  @override
  String get coreSoundTalking => 'Paroles';

  @override
  String get coreSoundNoise => 'Bruit';

  @override
  String coreSoundHeard(String sound) {
    return '$sound, entendu';
  }

  @override
  String get coreBed => 'Coucher';

  @override
  String get coreWake => 'Réveil';

  @override
  String coreNightTime(String name, String time) {
    return '$name $time';
  }

  @override
  String coreNightTimeNote(String name, String time, String note) {
    return '$name $time, $note';
  }

  @override
  String get coreHoldLabel => 'Maintiens pour finir la nuit';

  @override
  String get coreHoldHint => 'Maintiens pour finir';

  @override
  String get coreHoldDone => 'Bonjour';

  @override
  String get coreHoldKeep => 'Continue d\'appuyer…';

  @override
  String get coreClipDelete => 'Supprimer';

  @override
  String coreClipPlayed(String position, String length) {
    return 'Lu $position sur $length';
  }

  @override
  String get coreClipPrevious => 'Extrait précédent';

  @override
  String get coreClipNext => 'Extrait suivant';

  @override
  String get corePause => 'Pause';

  @override
  String get corePlay => 'Lire';

  @override
  String get coreClose => 'Fermer';

  @override
  String get coreBack => 'Retour';

  @override
  String get coreSettings => 'Réglages';

  @override
  String get coreTurnOn => 'Activer';

  @override
  String get corePlacementLabel =>
      'Le téléphone sur le matelas près de l\'oreiller, écran vers le bas';

  @override
  String get coreTabTonight => 'Ce soir';

  @override
  String get coreTabJournal => 'Journal';

  @override
  String get coreTabInsights => 'Analyses';

  @override
  String get coreTabSounds => 'Sons';

  @override
  String get coreScoreNone => 'Pas de score.';

  @override
  String coreScoreNoneReason(String reason) {
    return 'Pas de score. $reason';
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
  String get coreSounds => 'Sons';

  @override
  String get coreSoundsNone => 'Sons : aucun';

  @override
  String coreSoundsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sons : $count pendant la nuit',
      one: 'Sons : $count pendant la nuit',
    );
    return '$_temp0';
  }

  @override
  String get corePlayMusic => 'Lancer la musique';

  @override
  String get coreMuteMusic => 'Couper la musique';

  @override
  String coreProgressSteps(int done, int steps) {
    return '$done sur $steps';
  }

  @override
  String get coreMetricNoValue => 'aucune valeur';

  @override
  String get coreMetricBetter => 'mieux';

  @override
  String get coreMetricWorse => 'moins bien';

  @override
  String get coreHours => 'Heures';

  @override
  String get coreMinutes => 'Minutes';

  @override
  String get coreHoursUnit => 'h';

  @override
  String get coreMinutesUnit => 'min';

  @override
  String get coreAmPm => 'AM ou PM';

  @override
  String get coreMoodAwful => 'Très mal';

  @override
  String get coreMoodPoor => 'Pas top';

  @override
  String get coreMoodOkay => 'Correct';

  @override
  String get coreMoodGood => 'Bien';

  @override
  String get coreMoodGreat => 'Super';

  @override
  String get coreMoodLabel => 'Comment te sens-tu';

  @override
  String coreTimeRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get coreDeleteNightTitle => 'Supprimer cette nuit ?';

  @override
  String coreDeleteNightMessage(String day, String times) {
    return '$day, $times. Elle ne pourra pas être récupérée.';
  }

  @override
  String get coreDeleteNight => 'Supprimer la nuit';

  @override
  String get coreKeepIt => 'La garder';

  @override
  String coreSunsetAt(String time) {
    return 'coucher $time';
  }

  @override
  String coreSunriseAt(String time) {
    return 'lever $time';
  }

  @override
  String coreBpm(int bpm) {
    return '$bpm bpm';
  }

  @override
  String get coreSunset => 'Coucher du soleil';

  @override
  String get coreSunrise => 'Lever du soleil';

  @override
  String coreSunsetTime(String time) {
    return 'Coucher du soleil $time';
  }

  @override
  String coreSunriseTime(String time) {
    return 'Lever du soleil $time';
  }

  @override
  String get corePuffIdle => 'Puff, au repos';

  @override
  String get corePuffSleepy => 'Puff, somnolent';

  @override
  String get corePuffAsleep => 'Puff, endormi';

  @override
  String get corePuffWaking => 'Puff, se réveille';

  @override
  String get corePuffHappy => 'Puff, content';

  @override
  String get corePuffConcerned => 'Puff, inquiet';

  @override
  String get corePuffCelebrating => 'Puff, fait la fête';

  @override
  String get coreSleepWaveWaves =>
      'Le sommeil vient par vagues, environ toutes les 90 minutes.';

  @override
  String get coreSleepWaveLightDeep =>
      'Léger, puis profond, puis léger à nouveau.';

  @override
  String get coreSleepWaveHeavy =>
      'C\'est le réveil en sommeil profond qui rend lourd.';

  @override
  String coreSleepWaveWakeUpBy(String time) {
    return 'Tu te réveilles au plus tard à $time. La nuit suit son cours.';
  }

  @override
  String coreSleepWaveValley(String time) {
    return 'Une alarme classique à $time tomberait au creux d\'une vague profonde.';
  }

  @override
  String coreSleepWaveWaits(String time) {
    return 'À partir de $time, elle attend ton moment le plus léger.';
  }

  @override
  String get coreSleepWaveEarly =>
      'Un peu plus tôt, en sommeil léger : un meilleur matin, pas de sommeil perdu.';

  @override
  String get coreSleepWaveWhatIf => 'ET SI';

  @override
  String coreSleepWavePlain(String time) {
    return 'Une alarme classique à $time : groggy';
  }

  @override
  String get coreSleepWavePlainAlarm => 'une alarme classique';

  @override
  String coreSleepWaveWakeBy(String time) {
    return 'Réveil au plus tard à $time';
  }

  @override
  String get coreSleepWaveLight => 'léger';

  @override
  String get coreSleepWaveDeep => 'profond';

  @override
  String get coreSleepWaveCycle => 'environ 90 min';

  @override
  String get coreTourPhoneRests =>
      'Ton téléphone repose sur le matelas, près de ton oreiller.';

  @override
  String get coreTourFeelsBreathing =>
      'Il sent ta respiration régulière et tes petits mouvements.';

  @override
  String get coreTourBecomeStages =>
      'Ils deviennent tes phases de sommeil : léger, profond, éveil.';

  @override
  String get coreTourMicrophone => 'Le micro entend aussi la nuit.';

  @override
  String get coreTourSoundsKinds =>
      'Un ronflement, une toux, quelques mots dans ton sommeil.';

  @override
  String get coreTourEachLands => 'Chacun se place sur ta nuit, à son heure.';

  @override
  String get coreTourBreathing => 'Respiration, mouvement';

  @override
  String get coreTourStages => 'Phases';

  @override
  String get coreTapToSkip => 'Touche pour passer';

  @override
  String get coreTourNightTitle => 'Nuit de vendredi';

  @override
  String get coreTourScoreWord => 'Bon';

  @override
  String get coreTourSource => 'Téléphone · phases estimées';

  @override
  String get coreTourHowWeMeasure => 'Comment on mesure';

  @override
  String coreTourInBed(String duration) {
    return '$duration au lit';
  }

  @override
  String coreClips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count extraits',
      one: '$count extrait',
    );
    return '$_temp0';
  }

  @override
  String get coreTourTimeAsleep => 'Temps de sommeil';

  @override
  String get coreTourFellAsleepIn => 'Endormi en';

  @override
  String get coreTourEfficiency => 'Efficacité';

  @override
  String get coreTourWokeUp => 'Réveils';

  @override
  String coreTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fois',
      one: '$count fois',
    );
    return '$_temp0';
  }

  @override
  String get coreSkip => 'Passer';

  @override
  String get coreAllSounds => 'Tous les sons';

  @override
  String get coreOrbCloseLevel => 'Fermer son volume';

  @override
  String get coreOrbSetLevel => 'Régler son volume';

  @override
  String coreOrbDownloading(String name) {
    return '$name, téléchargement';
  }

  @override
  String coreOrbInMix(String name) {
    return '$name, dans ton mix';
  }

  @override
  String coreOrbNotInMix(String name) {
    return '$name, pas dans ton mix';
  }

  @override
  String coreOrbVolume(String name) {
    return 'Volume de $name';
  }

  @override
  String get coreHowOften => 'Fréquence';

  @override
  String coreHowOftenOf(int n, int count) {
    return 'Fréquence, $n sur $count';
  }

  @override
  String get feedbackTitle => 'Aide et avis';

  @override
  String get feedbackMessage => 'Message';

  @override
  String get feedbackMessageHint =>
      'Dis-nous ce qui s\'est passé ou ce que tu aimerais…';

  @override
  String get feedbackEmail => 'E-mail pour notre réponse';

  @override
  String get feedbackNote =>
      'On ajoute la version de l\'app, ton appareil et l\'identifiant de ton compte pour t\'aider plus vite.';

  @override
  String get feedbackSend => 'Envoyer';

  @override
  String get feedbackSent => 'Merci ! Ton message est en route.';

  @override
  String get feedbackFailed => 'Impossible d\'envoyer ton message. Réessaie.';

  @override
  String get feedbackOffline => 'Pas de connexion Internet';

  @override
  String get feedbackEmptyMessage => 'Écris d\'abord un message';

  @override
  String get feedbackBadEmail => 'Saisis un e-mail valide, ou laisse vide';

  @override
  String get feedbackEmailHint => 'toi@exemple.com';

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
  String get gateUpdateRequiredTitle => 'Une mise à jour s\'impose';

  @override
  String get gateUpdateRequiredMessage =>
      'Cette version de GoodNight n\'est plus prise en charge. Mets-la à jour pour continuer à suivre tes nuits.';

  @override
  String get gateUpdate => 'Mettre à jour';

  @override
  String get gateMaintenanceTitle => 'Maintenance en cours';

  @override
  String get gateMaintenanceMessage =>
      'On apporte quelques améliorations. Réessaie dans un petit moment.';

  @override
  String get gateTryAgain => 'Réessayer';

  @override
  String get gateChecking => 'Vérification';

  @override
  String get gateUpdateAvailableTitle => 'Une nouvelle version est prête';

  @override
  String get gateUpdateAvailableMessage =>
      'Mets à jour GoodNight pour les dernières corrections et améliorations.';

  @override
  String get gateLater => 'Plus tard';

  @override
  String get hapticsNotSaved => 'Impossible d\'enregistrer les vibrations.';

  @override
  String get hapticsTitle => 'Vibrations';

  @override
  String get hapticsSubtitle => 'De légers retours aux moments clés';

  @override
  String healthNotReached(String source) {
    return 'Impossible d\'accéder à $source.';
  }

  @override
  String get healthRowSubtitle => 'Les nuits de ta montre';

  @override
  String get healthNotInstalled => 'Non installé';

  @override
  String get healthOff => 'Désactivé';

  @override
  String get healthNoData => 'Aucune donnée';

  @override
  String get healthReading => 'Lecture';

  @override
  String get healthOpenHealthApp => 'Ouvrir l\'app Santé';

  @override
  String get healthOpenHealthConnect => 'Ouvrir Health Connect';

  @override
  String get healthReadsSleep => 'Le sommeil et ses phases';

  @override
  String get healthReadsHeart => 'Fréquence cardiaque et VFC';

  @override
  String get healthReadsBreathing =>
      'Fréquence respiratoire et oxygène sanguin';

  @override
  String get healthReadsTemperature => 'Température du poignet';

  @override
  String get healthReadsActivity => 'Pas et entraînements';

  @override
  String get healthOnlyReadsHealth =>
      'GoodNight lit seulement. Il n\'écrit jamais dans Santé.';

  @override
  String get healthOnlyReadsHealthConnect =>
      'GoodNight lit seulement. Il n\'écrit jamais dans Health Connect.';

  @override
  String get healthConnectNotInstalled =>
      'Health Connect n\'est pas encore sur ce téléphone.';

  @override
  String get healthGetHealthConnect => 'Installer Health Connect';

  @override
  String get healthNothingFromHealth => 'Rien n\'est encore venu de Santé.';

  @override
  String get healthNothingFromHealthConnect =>
      'Rien n\'est encore venu de Health Connect.';

  @override
  String get healthNoDataIos =>
      'iOS n\'indique pas aux apps ce que tu as autorisé. Si tu as autorisé le sommeil, la prochaine nuit de ta montre apparaîtra ici le matin. Si rien n\'arrive, active GoodNight dans l\'app Santé.';

  @override
  String get healthNoDataAndroid =>
      'Si l\'app de ta montre écrit le sommeil dans Health Connect, sa prochaine nuit apparaîtra ici le matin.';

  @override
  String get healthOffMessage =>
      'Les nuits de ta montre arrivent chaque matin avec leurs phases, et avec elles :';

  @override
  String healthConnect(String source) {
    return 'Connecter $source';
  }

  @override
  String get healthIosAsksNext => 'iOS te le demandera ensuite.';

  @override
  String get healthHealthConnectAsksNext =>
      'Health Connect te le demandera ensuite.';

  @override
  String healthLastNight(String source) {
    return 'Dernière nuit depuis $source.';
  }

  @override
  String healthLastNightReadAt(String source, String time) {
    return 'Dernière nuit depuis $source, lue à $time.';
  }

  @override
  String get insightsTitle => 'Analyses';

  @override
  String get insightsFailedTitle => 'Impossible d\'ouvrir tes nuits';

  @override
  String get insightsFailedMessage =>
      'Un problème est survenu sur ce téléphone.';

  @override
  String get insightsTryAgain => 'Réessayer';

  @override
  String get insightsWeek => 'Semaine';

  @override
  String get insightsMonth => 'Mois';

  @override
  String get insightsPreviousWeek => 'Semaine précédente';

  @override
  String get insightsPreviousMonth => 'Mois précédent';

  @override
  String get insightsNextWeek => 'Semaine suivante';

  @override
  String get insightsNextMonth => 'Mois suivant';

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
      other: '$count nuits',
      one: '$count nuit',
    );
    return '$_temp0';
  }

  @override
  String insightsPeriodNightsAgainst(int count, String period) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nuits',
      one: '$count nuit',
    );
    return '$_temp0 · par rapport à $period';
  }

  @override
  String insightsNightsToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Encore trois nuits',
      two: 'Encore deux nuits',
      one: 'Encore $count nuit',
    );
    return '$_temp0';
  }

  @override
  String insightsFewNightsWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Seulement $count nuits cette semaine',
      one: 'Seulement $count nuit cette semaine',
      zero: 'Aucune nuit cette semaine',
    );
    return '$_temp0';
  }

  @override
  String insightsFewNightsMonth(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Seulement $count nuits ce mois-ci',
      one: 'Seulement $count nuit ce mois-ci',
      zero: 'Aucune nuit ce mois-ci',
    );
    return '$_temp0';
  }

  @override
  String get insightsFirstWeekMessage =>
      'Ta première semaine s\'affiche ici après trois nuits.';

  @override
  String get insightsFirstMonthMessage =>
      'Ton premier mois s\'affiche ici après trois nuits.';

  @override
  String get insightsWeekNeedsNights =>
      'Une semaine a besoin de trois nuits pour s\'afficher.';

  @override
  String get insightsMonthNeedsNights =>
      'Un mois a besoin de trois nuits pour s\'afficher.';

  @override
  String get insightsScore => 'Score';

  @override
  String get insightsAverage => 'moyenne';

  @override
  String get insightsTimeAsleep => 'Temps de sommeil';

  @override
  String get insightsScoreSemantic => 'Score par nuit';

  @override
  String insightsScoreSemanticAverage(int average) {
    return 'Score par nuit, moyenne $average';
  }

  @override
  String get insightsTimeAsleepSemantic =>
      'Temps de sommeil par nuit par rapport à ton objectif';

  @override
  String get insightsScoreSameWeek => 'Comme la semaine précédente';

  @override
  String get insightsScoreSameMonth => 'Comme le mois précédent';

  @override
  String insightsScoreChangeWeek(String change) {
    return '$change par rapport à la semaine précédente';
  }

  @override
  String insightsScoreChangeMonth(String change) {
    return '$change par rapport au mois précédent';
  }

  @override
  String get insightsGoalExact => 'pile ton objectif';

  @override
  String insightsGoalUnder(String distance, String goal) {
    return '$distance sous ton objectif de $goal';
  }

  @override
  String insightsGoalOver(String distance, String goal) {
    return '$distance au-dessus de ton objectif de $goal';
  }

  @override
  String insightsGoalReached(int reached, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nuits',
      one: '$count nuit',
    );
    return 'Objectif atteint : $reached sur $_temp0.';
  }

  @override
  String get insightsBedAndWake => 'Coucher et réveil';

  @override
  String insightsTargets(String bed, String wake) {
    return 'objectifs $bed – $wake';
  }

  @override
  String insightsClockRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get insightsOnAverage => 'en moyenne';

  @override
  String insightsBedWakeSemantic(String bed, String wake) {
    return 'Heures de coucher et de réveil par nuit, en moyenne de $bed à $wake';
  }

  @override
  String get insightsSunTitle => 'Coucher, réveil et soleil';

  @override
  String insightsDaylightLength(String length) {
    return 'Jour $length';
  }

  @override
  String insightsSunSemantic(String sunset, String sunrise) {
    return 'Heures de coucher et de réveil par nuit par rapport à la lumière du jour, coucher du soleil $sunset, lever du soleil $sunrise';
  }

  @override
  String get insightsAsleep => 'Sommeil';

  @override
  String get insightsDaylight => 'Jour';

  @override
  String get insightsWakeAroundSunrise =>
      'Tu te réveilles vers le lever du soleil.';

  @override
  String insightsWakeBeforeSunrise(String duration) {
    return 'Tu te réveilles environ $duration avant le lever du soleil.';
  }

  @override
  String insightsWakeAfterSunrise(String duration) {
    return 'Tu te réveilles environ $duration après le lever du soleil.';
  }

  @override
  String insightsDaysAsLong(String day) {
    return 'Les jours sont aussi longs que le $day.';
  }

  @override
  String insightsDaysShorter(String duration, String day) {
    return 'Les jours sont $duration plus courts que le $day.';
  }

  @override
  String insightsDaysLonger(String duration, String day) {
    return 'Les jours sont $duration plus longs que le $day.';
  }

  @override
  String insightsDayInYear(String day, int year) {
    return '$day $year';
  }

  @override
  String get insightsRegularity => 'Régularité';

  @override
  String get insightsBedSpread => 'Écart du coucher';

  @override
  String get insightsWakeSpread => 'Écart du réveil';

  @override
  String insightsSpreadValue(String duration) {
    return '± $duration';
  }

  @override
  String get insightsSpreadSame => 'Aussi régulier qu\'avant';

  @override
  String insightsSpreadSteadier(String duration) {
    return '$duration plus régulier';
  }

  @override
  String insightsSpreadLessSteady(String duration) {
    return '$duration moins régulier';
  }

  @override
  String get insightsSpreadNote =>
      'De combien une nuit s\'écarte de ton heure moyenne, sur une nuit habituelle.';

  @override
  String get insightsStages => 'Phases';

  @override
  String insightsStagesNote(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nuits',
      one: '$count nuit',
    );
    return '$_temp0 · nuit moyenne';
  }

  @override
  String get insightsSleepDebt => 'Dette de sommeil';

  @override
  String get insightsDebtLastDays => '14 derniers jours';

  @override
  String get insightsDebtOverLastDays => 'sur les 14 derniers jours';

  @override
  String get insightsDebtOverTheseDays => 'sur ces 14 jours';

  @override
  String insightsDebtSemanticLastDays(String debt) {
    return 'Dette de sommeil sur les 14 derniers jours : $debt';
  }

  @override
  String insightsDebtSemanticPeriod(String period, String debt) {
    return 'Dette de sommeil, $period : $debt';
  }

  @override
  String insightsDebtNote(String goal) {
    return 'Chaque nuit sous $goal l\'augmente ; chaque nuit au-dessus en rembourse une partie.';
  }

  @override
  String get insightsFactors => 'Facteurs';

  @override
  String get insightsLast90Days => '90 derniers jours';

  @override
  String get insightsFactorsWaiting =>
      'Un facteur s\'affiche une fois qu\'il compte 5 nuits avec et 5 sans, sur les 90 derniers jours.';

  @override
  String get insightsFactorsIntro =>
      'Tes nuits avec chaque facteur, comparées à tes nuits sans. Pas une cause, seulement ce qui s\'est passé.';

  @override
  String get insightsFactorBarsScore =>
      'Barres : score de ces nuits, comparé aux nuits sans. Touche-en une pour la lire.';

  @override
  String get insightsFactorBarsTimeAsleep =>
      'Barres : minutes de sommeil de ces nuits, comparées aux nuits sans. Touche-en une pour la lire.';

  @override
  String get insightsFactorActiveDay => 'Journée active';

  @override
  String get insightsFactorWorkout => 'Entraînement';

  @override
  String get insightsFactorLateWorkout => 'Entraînement tardif';

  @override
  String get insightsTagCaffeineLate => 'Caféine tardive';

  @override
  String get insightsTagAlcohol => 'Alcool';

  @override
  String get insightsTagLateMeal => 'Repas tardif';

  @override
  String get insightsTagExercise => 'Sport';

  @override
  String get insightsTagStress => 'Stress';

  @override
  String get insightsTagScreenInBed => 'Écran au lit';

  @override
  String get insightsTagNap => 'Sieste';

  @override
  String get insightsTagUnwell => 'Malade';

  @override
  String get insightsTagInSentenceCaffeineLate => 'caféine tardive';

  @override
  String get insightsTagInSentenceAlcohol => 'alcool';

  @override
  String get insightsTagInSentenceLateMeal => 'repas tardif';

  @override
  String get insightsTagInSentenceExercise => 'sport';

  @override
  String get insightsTagInSentenceStress => 'stress';

  @override
  String get insightsTagInSentenceScreenInBed => 'écran au lit';

  @override
  String get insightsTagInSentenceNap => 'sieste';

  @override
  String get insightsTagInSentenceUnwell => 'malade';

  @override
  String get insightsNightsWithCaffeineLate => 'avec caféine tardive';

  @override
  String get insightsNightsWithAlcohol => 'avec alcool';

  @override
  String get insightsNightsWithLateMeal => 'avec un repas tardif';

  @override
  String get insightsNightsWithExercise => 'avec du sport';

  @override
  String get insightsNightsWithStress => 'avec du stress';

  @override
  String get insightsNightsWithScreenInBed => 'avec un écran au lit';

  @override
  String get insightsNightsAfterNap => 'après une sieste';

  @override
  String get insightsNightsWhenUnwell => 'où tu étais malade';

  @override
  String get insightsNightsAfterActiveDay => 'après une journée active';

  @override
  String get insightsNightsAfterWorkout => 'après un entraînement';

  @override
  String get insightsNightsAfterLateWorkout => 'après un entraînement tardif';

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
      other: 'les $count nuits',
      one: '$count nuit',
    );
    String _temp1 = intl.Intl.selectLogic(score, {
      'lower': 'ton score était inférieur de $points',
      'higher': 'ton score était supérieur de $points',
      'other': 'ton score était le même',
    });
    String _temp2 = intl.Intl.selectLogic(slept, {
      'less': 'tu as dormi $duration de moins',
      'more': 'tu as dormi $duration de plus',
      'other': 'tu as dormi autant',
    });
    return 'Sur $_temp0 $nights, $_temp1 et $_temp2.';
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
      other: 'les $count nuits',
      one: '$count nuit',
    );
    String _temp1 = intl.Intl.selectLogic(score, {
      'lower': 'ton score était inférieur de $points',
      'higher': 'ton score était supérieur de $points',
      'other': 'ton score était le même',
    });
    String _temp2 = intl.Intl.selectLogic(slept, {
      'less': 'tu as dormi $duration de moins',
      'more': 'tu as dormi $duration de plus',
      'other': 'tu as dormi autant',
    });
    return 'Depuis $source. Sur $_temp0 $nights, $_temp1 et $_temp2.';
  }

  @override
  String insightsFactorProgressWith(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total nuits',
      one: '$total nuit',
    );
    return 'Avec : $count sur $_temp0';
  }

  @override
  String insightsFactorProgressWithout(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total nuits',
      one: '$total nuit',
    );
    return 'Sans : $count sur $_temp0';
  }

  @override
  String insightsGatheringOne(String first) {
    return '$first : encore en collecte de nuits.';
  }

  @override
  String insightsGatheringTwo(String first, String second) {
    return '$first et $second : encore en collecte de nuits.';
  }

  @override
  String insightsGatheringMore(String first, String second, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count autres tags',
      one: '$count autre tag',
    );
    return '$first, $second et $_temp0 : encore en collecte de nuits.';
  }

  @override
  String get journalTitle => 'Journal';

  @override
  String get journalAddNight => 'Ajouter une nuit';

  @override
  String get journalDeleteFailed =>
      'Impossible de supprimer la nuit. Réessaie.';

  @override
  String get journalLoadFailedTitle => 'Impossible d\'ouvrir tes nuits';

  @override
  String get journalLoadFailedMessage =>
      'Un problème est survenu sur ce téléphone.';

  @override
  String get journalTryAgain => 'Réessayer';

  @override
  String get journalEmptyTitle => 'Pas encore de nuits';

  @override
  String get journalEmptyMessage =>
      'Tes nuits s\'ajouteront ici, une chaque matin.';

  @override
  String journalMonthAverages(int score, String duration) {
    return 'Moy. $score · $duration';
  }

  @override
  String get journalDelete => 'Supprimer';

  @override
  String get journalManual => 'Manuelle';

  @override
  String get journalEditNight => 'Modifier la nuit';

  @override
  String get journalAddNightMessage =>
      'Les heures de coucher et de réveil donnent un score partiel.';

  @override
  String get journalEditNightMessage => 'Ajoutée par toi · score partiel';

  @override
  String get journalSave => 'Enregistrer';

  @override
  String get journalDeleteNight => 'Supprimer la nuit';

  @override
  String get journalWakeNotAfterBed => 'Le réveil doit suivre le coucher';

  @override
  String journalTooLong(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Une nuit dure au plus $hours heures',
      one: 'Une nuit dure au plus $hours heure',
    );
    return '$_temp0';
  }

  @override
  String get journalInFuture => 'Cette nuit n\'est pas encore finie';

  @override
  String get journalWokeUpOn => 'Réveil le';

  @override
  String journalDayTaken(String day) {
    return 'Tu as déjà une nuit le $day';
  }

  @override
  String get journalOpenIt => 'L\'ouvrir';

  @override
  String get journalBedTime => 'Coucher';

  @override
  String get journalWakeTime => 'Réveil';

  @override
  String journalInBed(String duration) {
    return '$duration au lit';
  }

  @override
  String get journalSaveFailed =>
      'Impossible d\'enregistrer la nuit. Réessaie.';

  @override
  String get journalWokeUpOnMessage =>
      'La nuit compte pour le jour de ton réveil.';

  @override
  String get journalDone => 'OK';

  @override
  String get journalToday => 'Aujourd\'hui';

  @override
  String get journalYesterday => 'Hier';

  @override
  String get languageTitle => 'Langue';

  @override
  String get languagePhone => 'Langue du téléphone';

  @override
  String languagePhoneNow(String language) {
    return 'Langue du téléphone ($language)';
  }

  @override
  String get languageSaveFailed => 'Impossible d\'enregistrer la langue.';

  @override
  String get nightTagCaffeineLate => 'Caféine tardive';

  @override
  String get nightTagAlcohol => 'Alcool';

  @override
  String get nightTagLateMeal => 'Repas tardif';

  @override
  String get nightTagExercise => 'Sport';

  @override
  String get nightTagStress => 'Stress';

  @override
  String get nightTagScreenInBed => 'Écran au lit';

  @override
  String get nightTagNap => 'Sieste';

  @override
  String get nightTagUnwell => 'Malade';

  @override
  String get nightTargetsReadFailed =>
      'Impossible de lire tes objectifs de sommeil.';

  @override
  String get nightTargetsSaveFailed =>
      'Impossible d\'enregistrer tes objectifs de sommeil.';

  @override
  String get nightSettingsSection => 'Sommeil';

  @override
  String get nightSleepGoal => 'Objectif de sommeil';

  @override
  String get nightWakeUpBy => 'Réveil au plus tard';

  @override
  String nightWakeOutOfRange(String earliest, String latest) {
    return 'Le réveil doit être entre $earliest et $latest.';
  }

  @override
  String nightGoalTooLong(String longest) {
    return 'L\'objectif de sommeil est de $longest au plus.';
  }

  @override
  String get nightBed => 'Coucher';

  @override
  String get nightBedSubtitle =>
      'D\'après ton objectif et ta fenêtre intelligente';

  @override
  String get nightSave => 'Enregistrer';

  @override
  String nightActivityWakeUpBy(String time) {
    return 'Réveil au plus tard à $time';
  }

  @override
  String nightActivitySmartFrom(String time) {
    return 'Intelligent dès $time';
  }

  @override
  String get nightActivitySnoozed => 'Répétée';

  @override
  String nightActivityRingsAgainAt(String time) {
    return 'Sonne à nouveau à $time';
  }

  @override
  String get nightActivityGoodMorning => 'Bonjour';

  @override
  String nightActivityWakeUpByRangAt(String wake, String rang) {
    return 'Réveil au plus tard à $wake · a sonné à $rang';
  }

  @override
  String get nightActivityTapToEnd => 'Touche pour terminer ta nuit';

  @override
  String nightActivitySnooze(String duration) {
    return 'Répéter $duration';
  }

  @override
  String get nightActivityStop => 'Arrêter';

  @override
  String get onboardingContinue => 'Continuer';

  @override
  String get onboardingNotNow => 'Plus tard';

  @override
  String get onboardingTryAgain => 'Réessayer';

  @override
  String get onboardingSave => 'Enregistrer';

  @override
  String get onboardingBack => 'Retour';

  @override
  String get onboardingHaveAccount => 'J\'ai déjà un compte';

  @override
  String onboardingSystemAsksNext(String system) {
    return '$system te le demandera ensuite.';
  }

  @override
  String get onboardingStoreAppleHealth => 'Apple Health';

  @override
  String get onboardingStoreHealthApp => 'Santé';

  @override
  String get onboardingStoreHealthConnect => 'Health Connect';

  @override
  String get onboardingFinishSignInFailed =>
      'Impossible de finir la connexion.';

  @override
  String get onboardingWelcomeTitle => 'Le sommeil, mesuré en douceur';

  @override
  String get onboardingWelcomeBody =>
      'Puff va apprendre tes nuits avec toi. Quelques questions, et tu commences ce soir.';

  @override
  String get onboardingWelcomeStart => 'Commencer';

  @override
  String get onboardingReasonsTitle => 'Qu\'est-ce qui t\'amène ?';

  @override
  String get onboardingReasonsSubtitle =>
      'Choisis tout ce qui te correspond. Ton plan se construit autour.';

  @override
  String get onboardingReasonFallingAsleep => 'M\'endormir';

  @override
  String get onboardingReasonSleepingThrough => 'Dormir d\'une traite';

  @override
  String get onboardingReasonWakingRested => 'Me réveiller reposé';

  @override
  String get onboardingReasonUnderstandingSleep => 'Comprendre mon sommeil';

  @override
  String get onboardingReasonSnoring => 'Ronflements';

  @override
  String get onboardingFactorsTitle => 'Qu\'est-ce qui affecte ton sommeil ?';

  @override
  String get onboardingFactorsSubtitle =>
      'Choisis ce qui s\'applique. Tes conseils et ce que Puff écoute partent de là.';

  @override
  String get onboardingFactorStress => 'Stress';

  @override
  String get onboardingFactorSnoring => 'Ronflements';

  @override
  String get onboardingFactorLateScreens => 'Écrans tardifs';

  @override
  String get onboardingFactorIrregularSchedule => 'Horaires irréguliers';

  @override
  String get onboardingFactorRacingThoughts => 'Pensées qui tournent';

  @override
  String get onboardingFactorTemperature => 'Température';

  @override
  String get onboardingFactorPartner => 'Partenaire';

  @override
  String get onboardingFactorChildren => 'Enfants';

  @override
  String get onboardingFactorPet => 'Animal';

  @override
  String get onboardingFactorNoise => 'Bruit';

  @override
  String get onboardingFactorBathroomBreaks => 'Pauses toilettes';

  @override
  String get onboardingFactorCaffeine => 'Caféine';

  @override
  String get onboardingFactorAlcohol => 'Alcool';

  @override
  String get onboardingSexTitle => 'Quel est ton sexe ?';

  @override
  String get onboardingSexSubtitle =>
      'Le sommeil évolue différemment au fil de la vie. Ceci affine seulement tes analyses.';

  @override
  String get onboardingSexFemale => 'Femme';

  @override
  String get onboardingSexMale => 'Homme';

  @override
  String get onboardingSexNotSaid => 'Je préfère ne pas répondre';

  @override
  String get onboardingAgeTitle => 'Quel âge as-tu ?';

  @override
  String get onboardingAgeSubtitle =>
      'Le besoin de sommeil change avec l\'âge.';

  @override
  String onboardingAgeUnit(int age) {
    String _temp0 = intl.Intl.pluralLogic(
      age,
      locale: localeName,
      other: 'ans',
      one: 'an',
    );
    return '$_temp0';
  }

  @override
  String get onboardingAgeNotSaid => 'Je préfère ne pas répondre';

  @override
  String get onboardingConsentTitle => 'Tes données de sommeil';

  @override
  String get onboardingConsentProcessTitle => 'Ce que nous traitons';

  @override
  String onboardingConsentProcessBody(String store) {
    return 'Tes mouvements et les sons de ta chambre la nuit, tes réponses et, si tu l\'autorises, $store.';
  }

  @override
  String get onboardingConsentWhereTitle => 'Où elles vont';

  @override
  String get onboardingConsentWhereBody =>
      'Chaque nuit est sauvegardée sur ton compte et aide à entraîner le modèle de sommeil de GoodNight. L\'entraînement reçoit aussi de courts enregistrements des sons de la nuit, même si tu désactives « Enregistrer les extraits », et des notes techniques, comme les moments où l\'app était ouverte ou jouait un son, les interruptions comme les appels et le volume de ton téléphone.';

  @override
  String get onboardingConsentAnalyticsTitle =>
      'Statistiques d\'utilisation et rapports de plantage activés';

  @override
  String onboardingConsentAnalyticsBody(String store) {
    return 'Liés à un identifiant aléatoire, pas à ton nom. En acceptant, s\'y ajoutent les résultats des nuits mesurées par ton téléphone et la provenance de chaque nuit, jamais de valeurs lues dans $store ni d\'enregistrements. Tu peux les désactiver dans Réglages.';
  }

  @override
  String get onboardingConsentAgree => 'Accepter et continuer';

  @override
  String get onboardingConsentPolicy => 'Lire la politique de confidentialité';

  @override
  String get onboardingConsentReadOn => 'Continuer la lecture';

  @override
  String get onboardingConsentNotReady =>
      'Pas prêt ? Tes réponses restent sur ce téléphone tant que tu n\'acceptes pas.';

  @override
  String get onboardingConsentFailed =>
      'Impossible d\'enregistrer ton consentement. Réessaie.';

  @override
  String get onboardingHealthPastTitle => 'Tes nuits passées';

  @override
  String onboardingHealthPastBody(String store) {
    return 'GoodNight lit les nuits que $store a déjà, pour que ton plan parte d\'elles.';
  }

  @override
  String get onboardingHealthStagesTitle => 'Les phases de ta montre';

  @override
  String get onboardingHealthStagesBodyApple =>
      'Porte une Apple Watch au lit et ses phases et ta fréquence cardiaque s\'ajoutent.';

  @override
  String get onboardingHealthStagesBodyAndroid =>
      'Porte une montre ou un bracelet au lit et ses phases et ta fréquence cardiaque s\'ajoutent.';

  @override
  String get onboardingHealthReadOnlyTitle => 'Lecture seule';

  @override
  String get onboardingHealthReadOnlyBody =>
      'Pas de montre ? GoodNight fonctionne sans.';

  @override
  String onboardingHealthAllow(String store) {
    return 'Autoriser $store';
  }

  @override
  String get onboardingSleepSoFarTitle => 'Ton sommeil jusqu\'ici';

  @override
  String onboardingSleepSoFarSubtitle(String store) {
    return 'Depuis $store. Touche une heure pour la modifier.';
  }

  @override
  String get onboardingSleepSoFarConfirm => 'C\'est bien ça';

  @override
  String get onboardingUsualSleepTitle => 'Quand dors-tu d\'habitude ?';

  @override
  String get onboardingUsualSleepSubtitle =>
      'Tu peux les modifier quand tu veux.';

  @override
  String onboardingNoHistory(String store) {
    return 'Pas encore d\'historique de sommeil dans $store, alors pars de tes heures habituelles.';
  }

  @override
  String get onboardingBedTime => 'Coucher';

  @override
  String get onboardingWakeTime => 'Réveil';

  @override
  String onboardingGoalLine(String goal) {
    return '$goal de sommeil · ton objectif';
  }

  @override
  String get onboardingGoalNote => 'Tu peux le modifier dans Réglages.';

  @override
  String onboardingHealthNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tes $count dernières nuits',
      one: 'Ta dernière nuit',
    );
    return '$_temp0';
  }

  @override
  String onboardingHealthSource(String store, String source) {
    return '$store · $source';
  }

  @override
  String get onboardingInBedOnAverage => 'au lit en moyenne';

  @override
  String get onboardingUsualBedTime => 'Coucher habituel';

  @override
  String get onboardingUsualWakeTime => 'Réveil habituel';

  @override
  String onboardingChartNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dernières nuits',
      one: 'Dernière nuit',
    );
    return '$_temp0';
  }

  @override
  String onboardingChartSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Heures de coucher et de réveil des $count dernières nuits',
      one: 'Heures de coucher et de réveil de la dernière nuit',
    );
    return '$_temp0';
  }

  @override
  String onboardingHealthSays(String time) {
    return 'Santé indique $time. Choisis ce qui te semble juste.';
  }

  @override
  String onboardingTimeSemantics(String label, String time) {
    return '$label, $time';
  }

  @override
  String get onboardingWatchTitle => 'Portes-tu une montre au lit ?';

  @override
  String onboardingWatchSubtitle(String store) {
    return 'GoodNight la lit depuis $store.';
  }

  @override
  String get onboardingWatchPhoneOnly => 'Non, juste mon téléphone';

  @override
  String get onboardingWatchApple => 'Apple Watch';

  @override
  String get onboardingWatchOther => 'Une autre montre ou un bracelet';

  @override
  String get onboardingWatchAny => 'Une montre ou un bracelet';

  @override
  String get onboardingWatchNote =>
      'Avec une montre, les phases viennent d\'elle et les sons du téléphone.';

  @override
  String get onboardingTourMorningTitle => 'Chaque matin, un résumé express';

  @override
  String get onboardingTourMorningBody =>
      'Ta nuit défile en quelques secondes, puis le bilan s\'affiche.';

  @override
  String get onboardingListeningFailed => 'Impossible d\'écouter ta chambre.';

  @override
  String get onboardingListeningTitle => 'Écoutons ta chambre';

  @override
  String get onboardingListeningTryIt =>
      'Essaie : dis quelque chose ou tape dans tes mains. Regarde le niveau monter.';

  @override
  String get onboardingListeningAllow => 'Autoriser le micro';

  @override
  String get onboardingListeningRefusedTitle => 'Puff n\'entend pas ta chambre';

  @override
  String get onboardingListeningRefusedBody =>
      'Sans le micro, le téléphone ne peut pas entendre tes nuits. Tu pourras l\'autoriser plus tard dans Réglages.';

  @override
  String get onboardingListeningPrompt => 'Tousse, parle ou fais du bruit.';

  @override
  String get onboardingRoomLevelUnknown => 'Niveau de la pièce inconnu';

  @override
  String onboardingRoomLevel(int level) {
    String _temp0 = intl.Intl.pluralLogic(
      level,
      locale: localeName,
      other: 'Niveau de la pièce $level décibels',
      one: 'Niveau de la pièce $level décibel',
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
  String get onboardingOpenSettings => 'Ouvrir Réglages';

  @override
  String onboardingRoomRests(int level) {
    return 'Ta chambre est au calme à $level dB';
  }

  @override
  String get onboardingRoomRestsNote =>
      'La nuit, Puff note ce qui dépasse ce niveau.';

  @override
  String get onboardingAlarmSaveFailed =>
      'Impossible d\'enregistrer ton alarme.';

  @override
  String get onboardingWakeUpBy => 'Réveil au plus tard';

  @override
  String onboardingWakeUpBySemantics(String time) {
    return 'Réveil au plus tard à $time';
  }

  @override
  String get onboardingWindowOff => 'Désactivée';

  @override
  String onboardingAlarmAtWake(String wake) {
    return 'À $wake, même en sommeil profond.';
  }

  @override
  String onboardingAlarmBetween(String from, String wake) {
    return 'Entre $from et $wake, à ton moment le plus léger.';
  }

  @override
  String onboardingBedStays(String bed, String goal) {
    return 'Le coucher reste à $bed pour tes $goal.';
  }

  @override
  String onboardingBedMoves(String bed, String goal) {
    return 'Le coucher passe à $bed, pour que tu aies toujours tes $goal.';
  }

  @override
  String onboardingNeverAfter(String wake) {
    return 'Jamais après $wake.';
  }

  @override
  String get onboardingSetAlarm => 'Régler l\'alarme';

  @override
  String get onboardingWakeSheetMessage =>
      'Le réveil intelligent peut sonner plus tôt, jamais plus tard.';

  @override
  String onboardingWakeOutOfRange(String earliest, String latest) {
    return 'Le réveil doit être entre $earliest et $latest.';
  }

  @override
  String onboardingBedOutOfRange(String earliest, String latest) {
    return 'Le coucher doit être entre $earliest et $latest.';
  }

  @override
  String get onboardingFirstMixTitle => 'Voici ce qui jouait.';

  @override
  String get onboardingFirstMixBody =>
      'Personnalise-le : glisse un son dedans ou dehors, touche-le pour régler son volume. Tu l\'entends tout de suite, et il est enregistré comme ton premier mix.';

  @override
  String get onboardingNudgeOff => 'Rappel du coucher désactivé';

  @override
  String get onboardingNudgeTitle => 'Un petit rappel avant le coucher';

  @override
  String onboardingNudgeNoteTitle(String time) {
    return 'Une note discrète à $time';
  }

  @override
  String onboardingNudgeLeadHalfHour(String bed) {
    return 'Une demi-heure avant ton coucher de $bed.';
  }

  @override
  String onboardingNudgeLeadHour(String bed) {
    return 'Une heure avant ton coucher de $bed.';
  }

  @override
  String onboardingNudgeLeadMinutes(int minutes, String bed) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutes avant ton coucher de $bed.',
      one: '$minutes minute avant ton coucher de $bed.',
    );
    return '$_temp0';
  }

  @override
  String get onboardingNudgeOnlyTitle => 'Seulement celui-ci';

  @override
  String get onboardingNudgeOnlyBody =>
      'Pas de news ni d\'offres. Juste le rappel que tu as choisi.';

  @override
  String get onboardingNudgeChangeTitle => 'À toi de le modifier';

  @override
  String get onboardingNudgeChangeBody =>
      'Déplace-le ou désactive-le quand tu veux dans Réglages.';

  @override
  String get onboardingNudgeAllow => 'Autoriser les notifications';

  @override
  String get onboardingNudgeDeclined =>
      'Pas de rappel pour l\'instant. Active-le quand tu veux dans Réglages › Notifications.';

  @override
  String get onboardingNudgeOffTitle => 'Notifications désactivées';

  @override
  String onboardingNudgeOffBody(String system, String time) {
    return 'Tu les as désactivées à l\'étape de l\'alarme. Active-les dans les réglages de $system et le rappel arrivera à $time.';
  }

  @override
  String get onboardingNudgeTurnOn => 'Activer';

  @override
  String get onboardingLocationRealTitle => 'Le vrai ciel';

  @override
  String get onboardingLocationRealBody =>
      'La scène de Ce soir se couche avec ton coucher de soleil et se réveille avec ton lever de soleil.';

  @override
  String get onboardingLocationMorningTitle => 'Lumière du matin';

  @override
  String get onboardingLocationMorningBody =>
      'Chaque matin indique quand le soleil est levé, pour que tu profites tôt de la lumière du jour.';

  @override
  String get onboardingLocationSeasonsTitle => 'Tes saisons';

  @override
  String get onboardingLocationSeasonsBody =>
      'Analyses place la durée de tes journées à côté de ton sommeil.';

  @override
  String get onboardingLocationFromZone => 'D\'après ton fuseau horaire';

  @override
  String get onboardingLocationTitle => 'Ton propre ciel';

  @override
  String get onboardingLocationAllow => 'Autoriser la localisation';

  @override
  String onboardingLocationPrivacy(String system) {
    return 'Seulement l\'endroit approximatif où tu es, et ça reste sur ce téléphone. $system te le demandera ensuite.';
  }

  @override
  String get onboardingLocationRefused =>
      'Ça marche aussi. Réglages › Heures du soleil pourra utiliser ta position plus tard.';

  @override
  String onboardingLocationRefusedCity(String city) {
    return 'Ça marche aussi. Le lever et le coucher du soleil viendront de ton fuseau horaire, $city. Réglages › Heures du soleil pourra utiliser ta position plus tard.';
  }

  @override
  String onboardingLocationSkyLabel(String month, String dayLength) {
    return '$month · $dayLength';
  }

  @override
  String get onboardingBuildingTitle => 'Création de ton plan';

  @override
  String get onboardingBuildingBody =>
      'À partir de tes réponses, étape par étape.';

  @override
  String get onboardingSeeMyPlan => 'Voir mon plan';

  @override
  String onboardingPlanTargets(String wake, String goal) {
    return 'Réveil $wake, $goal de sommeil';
  }

  @override
  String onboardingPlanTargetsResult(String bed, String lightsOut) {
    return 'coucher à $bed, lumière éteinte à $lightsOut';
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
      other: '$count autres',
      one: '$count autre',
    );
    return '$first, $second, $third et $_temp0';
  }

  @override
  String onboardingPlanConcernsResult(int count, String countWord) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ton bilan surveille les $countWord',
      two: 'ton bilan surveille les deux',
      one: 'ton bilan y veille',
    );
    return '$_temp0';
  }

  @override
  String onboardingPlanCountWord(String count) {
    String _temp0 = intl.Intl.selectLogic(count, {
      '3': 'trois',
      '4': 'quatre',
      '5': 'cinq',
      '6': 'six',
      '7': 'sept',
      '8': 'huit',
      '9': 'neuf',
      '10': 'dix',
      'other': '$count',
    });
    return '$_temp0';
  }

  @override
  String onboardingPlanRoomResult(int level) {
    return 'Puff note les sons au-dessus de $level dB';
  }

  @override
  String onboardingPlanWatch(int count, String source) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$source, $count dernières nuits',
      one: '$source, dernière nuit',
    );
    return '$_temp0';
  }

  @override
  String onboardingPlanWatchAverage(String asleep) {
    return '$asleep en moyenne';
  }

  @override
  String onboardingPlanWatchAverageGain(String asleep, String gain) {
    return '$asleep en moyenne · $gain à gagner';
  }

  @override
  String onboardingPlanSunrise(String time) {
    return 'Lever du soleil à $time chez toi';
  }

  @override
  String onboardingPlanSmartWindow(String from, String wake) {
    return 'fenêtre intelligente $from – $wake';
  }

  @override
  String onboardingPlanWakeAt(String wake) {
    return 'réveil à $wake';
  }

  @override
  String get onboardingConcernFallingAsleep => 'l\'endormissement';

  @override
  String get onboardingConcernWakingAtNight => 'les réveils nocturnes';

  @override
  String get onboardingConcernWakingTired => 'la fatigue au réveil';

  @override
  String get onboardingConcernSnoring => 'les ronflements';

  @override
  String get onboardingConcernUnderstandingSleep => 'comprendre ton sommeil';

  @override
  String get onboardingConcernStress => 'le stress';

  @override
  String get onboardingConcernLateScreens => 'les écrans tardifs';

  @override
  String get onboardingConcernIrregularSchedule => 'des horaires irréguliers';

  @override
  String get onboardingConcernRacingThoughts => 'les pensées qui tournent';

  @override
  String get onboardingConcernTemperature => 'la température de ta chambre';

  @override
  String get onboardingConcernPartner => 'un partenaire';

  @override
  String get onboardingConcernChildren => 'les enfants';

  @override
  String get onboardingConcernPet => 'un animal';

  @override
  String get onboardingConcernNoise => 'le bruit';

  @override
  String get onboardingConcernBathroomBreaks => 'les pauses toilettes';

  @override
  String get onboardingConcernCaffeine => 'la caféine tardive';

  @override
  String get onboardingConcernAlcohol => 'l\'alcool';

  @override
  String get onboardingSummaryChapter => 'CHAPITRE 3 · TON PLAN';

  @override
  String get onboardingSummaryTitle => 'Ton plan';

  @override
  String onboardingSummaryReminder(String time) {
    return 'Rappel du coucher à $time';
  }

  @override
  String get onboardingStagesApple => 'Phases depuis ton Apple Watch';

  @override
  String get onboardingStagesWatch => 'Phases depuis ta montre';

  @override
  String get onboardingSoundsPhone => 'Sons depuis le téléphone';

  @override
  String get onboardingMovementPhone =>
      'Mouvements depuis le téléphone sur le matelas';

  @override
  String get onboardingJournalNights =>
      'Les nuits que tu ajoutes dans le Journal';

  @override
  String get onboardingJournalMicOff =>
      'Le micro est désactivé, le téléphone ne mesure donc pas';

  @override
  String get onboardingEveryNight => 'Chaque nuit';

  @override
  String onboardingGoalPerNight(String goal) {
    return '$goal par nuit';
  }

  @override
  String onboardingSmartFrom(String time) {
    return 'Intelligent dès $time';
  }

  @override
  String get onboardingSignInFailed => 'Connexion impossible.';

  @override
  String get onboardingSignInTitle => 'Garde tes nuits';

  @override
  String get onboardingSignInBody =>
      'Tes nuits et ton abonnement restent liés à ton compte, sur ce téléphone et le suivant.';

  @override
  String get onboardingSignInApple => 'Se connecter avec Apple';

  @override
  String get onboardingSignInGoogle => 'Continuer avec Google';

  @override
  String get onboardingSignInEmail => 'Continuer par e-mail';

  @override
  String get onboardingSoundsGathering => 'Préparation des sons de la nuit';

  @override
  String get onboardingSoundsOfflineTitle =>
      'Les sons ont besoin d\'une connexion';

  @override
  String get onboardingSoundsFailedTitle => 'Les sons n\'ont pas pu se charger';

  @override
  String get onboardingSoundsOfflineBody =>
      'GoodNight télécharge ses sons de nuit une seule fois. Ensuite, ils fonctionnent hors ligne.';

  @override
  String get onboardingSoundsFailedBody =>
      'GoodNight réessaie tout seul dans un instant.';

  @override
  String onboardingTrialTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tes $count premières nuits sont offertes',
      one: '$count nuit offerte pour commencer',
    );
    return '$_temp0';
  }

  @override
  String get onboardingTrialTonight => 'Ce soir';

  @override
  String onboardingTrialNight(int night) {
    return 'Nuit $night';
  }

  @override
  String get onboardingTrialOpensTitle => 'Ce soir : tout s\'ouvre';

  @override
  String get onboardingTrialOpensLine => 'Tu ne paies rien aujourd\'hui.';

  @override
  String onboardingTrialReminderTitle(int night) {
    return 'Nuit $night : on te le rappelle';
  }

  @override
  String get onboardingTrialReminderLine =>
      'Un message deux jours avant la fin.';

  @override
  String get onboardingTrialCheckDate => 'Vérifie la date dans Réglages.';

  @override
  String onboardingTrialPlanTitle(int night) {
    return 'Après la nuit $night : ton abonnement commence';
  }

  @override
  String get onboardingTrialPlanLine =>
      'Annule quand tu veux avant et rien n\'est facturé.';

  @override
  String onboardingTrialTryFor(String price) {
    return 'Essayer pour $price';
  }

  @override
  String onboardingTrialNightsLabel(int count, int reminder) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count nuits offertes dès ce soir, avec un rappel la nuit $reminder.',
      one: '$count nuit offerte dès ce soir, avec un rappel la nuit $reminder.',
    );
    return '$_temp0';
  }

  @override
  String onboardingTrialNightsLabelNoReminder(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nuits offertes dès ce soir.',
      one: '$count nuit offerte dès ce soir.',
    );
    return '$_temp0';
  }

  @override
  String get reminderChannelName => 'Rappel du coucher';

  @override
  String get reminderChannelDescription =>
      'Une note avant ton heure de coucher visée.';

  @override
  String get reminderNotificationTitle => 'C\'est l\'heure de te détendre';

  @override
  String reminderNotificationBody(String time, String goal) {
    return 'Au lit à $time pour tenir ton objectif de $goal.';
  }

  @override
  String get reminderUnreadable =>
      'Impossible de lire le rappel du coucher. Valeur par défaut affichée.';

  @override
  String get reminderNotSaved =>
      'Impossible d\'enregistrer le rappel du coucher.';

  @override
  String get reminderSection => 'Notifications';

  @override
  String get reminderTitle => 'Rappel du coucher';

  @override
  String get reminderOff => 'Désactivé';

  @override
  String get reminderNotificationsOff =>
      'Notifications désactivées : le rappel ne peut pas s\'afficher.';

  @override
  String reminderSheetMessage(String time) {
    return 'Avant le coucher à $time, d\'après ton heure de réveil et ton objectif de sommeil.';
  }

  @override
  String reminderAt(String time) {
    return 'À $time';
  }

  @override
  String get reminderRemindMe => 'Me le rappeler';

  @override
  String reminderLeadBefore(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min avant',
      one: '$minutes min avant',
    );
    return '$_temp0';
  }

  @override
  String get reminderRefusedTitle => 'Notifications désactivées';

  @override
  String reminderRefusedMessage(String system) {
    return 'Ton rappel est activé, mais $system ne l\'affichera pas tant que les notifications ne sont pas autorisées.';
  }

  @override
  String get reminderTurnOn => 'Activer';

  @override
  String get reminderNotNow => 'Plus tard';

  @override
  String get reviewTitle => 'GoodNight te plaît ?';

  @override
  String get reviewMessage => 'Ta réponse nous aide à nous améliorer.';

  @override
  String get reviewYes => 'Oui !';

  @override
  String get reviewNo => 'Pas vraiment';

  @override
  String get reviewClose => 'Fermer';

  @override
  String get reviewThanksTitle => 'Merci de nous le dire';

  @override
  String get reviewThanksMessage =>
      'Dis-nous quoi améliorer et on s\'en occupe.';

  @override
  String get reviewWriteToUs => 'Nous écrire';

  @override
  String get soundsSettingsUnreadable =>
      'Impossible de lire Enregistrer les extraits. Valeur par défaut affichée.';

  @override
  String get soundsSettingsNotSaved =>
      'Impossible d\'enregistrer Enregistrer les extraits.';

  @override
  String get soundsSettingsSection => 'Sons de la nuit';

  @override
  String get soundsSaveClips => 'Enregistrer les extraits';

  @override
  String get soundsSaveClipsSubtitle =>
      'Dans tous les cas, les sons sont notés et les enregistrements sont envoyés pour entraîner GoodNight';

  @override
  String get soundsQuestionsTitle => 'Aide Puff à apprendre';

  @override
  String soundsQuestionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Trois sons dont on n\'était pas sûrs.',
      two: 'Deux sons dont on n\'était pas sûrs.',
      one: '$count son dont on n\'était pas sûrs.',
    );
    return '$_temp0';
  }

  @override
  String get soundsStopClip => 'Arrêter l\'extrait';

  @override
  String get soundsPlayClip => 'Lire l\'extrait';

  @override
  String get soundsQuestionsThanks => 'Merci ! Ça aide Puff à apprendre.';

  @override
  String get soundsYes => 'Oui';

  @override
  String get soundsNo => 'Non';

  @override
  String get soundsWhatWasIt => 'C\'était quoi ?';

  @override
  String get soundsSomethingElse => 'Autre chose';

  @override
  String get soundsAskSnoring => 'Était-ce un ronflement ?';

  @override
  String get soundsAskCough => 'Était-ce une toux ?';

  @override
  String get soundsAskSpeech => 'Était-ce des paroles ?';

  @override
  String get soundsAskNoise => 'Était-ce un bruit fort ?';

  @override
  String get soundsKindSnoring => 'Ronflement';

  @override
  String get soundsKindCough => 'Toux';

  @override
  String get soundsKindSpeech => 'Paroles';

  @override
  String get soundsKindNoise => 'Bruit fort';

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
    return '$kind · $amount · type inconnu';
  }

  @override
  String get soundsChipAll => 'Tous';

  @override
  String get soundsChipNoise => 'Bruit';

  @override
  String get soundsNoClipsSnoring => 'Plus aucun extrait de ronflement.';

  @override
  String get soundsNoClipsCough => 'Plus aucun extrait de toux.';

  @override
  String get soundsNoClipsSpeech => 'Plus aucun extrait de paroles.';

  @override
  String get soundsNoClipsNoise => 'Plus aucun extrait de bruit fort.';

  @override
  String get soundsNoneSnoring => 'Aucun ronflement entendu.';

  @override
  String get soundsNoneCough => 'Aucune toux entendue.';

  @override
  String get soundsNoneSpeech => 'Aucune parole entendue.';

  @override
  String get soundsNoneNoise => 'Aucun bruit fort entendu.';

  @override
  String soundsSpan(String from, String to) {
    return '$from–$to';
  }

  @override
  String get soundsPageTitle => 'Sons de la nuit';

  @override
  String get soundsDeleteFailed =>
      'Impossible de supprimer l\'extrait. Réessaie.';

  @override
  String get soundsNightGoneTitle => 'Cette nuit n\'existe plus';

  @override
  String get soundsNightGoneMessage => 'Elle a peut-être été supprimée.';

  @override
  String get soundsBack => 'Retour';

  @override
  String get soundsNightFailedTitle => 'Impossible d\'ouvrir la nuit';

  @override
  String get soundsNightFailedMessage => 'Reviens en arrière et réessaie.';

  @override
  String soundsHeaderClips(String night, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$night · $count extraits',
      one: '$night · $count extrait',
    );
    return '$_temp0';
  }

  @override
  String soundsHeaderSounds(String night, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$night · $count sons',
      one: '$night · $count son',
    );
    return '$_temp0';
  }

  @override
  String get soundsClipsOff =>
      'Les extraits sont désactivés, ces sons ne peuvent donc pas être écoutés.';

  @override
  String get soundsSettingsLink => 'Réglages';

  @override
  String soundsMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count autres sons.',
      one: '$count autre son.',
    );
    return '$_temp0';
  }

  @override
  String get soundsPlay => 'Lire';

  @override
  String get soundsDelete => 'Supprimer';

  @override
  String soundsDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sons supprimés',
      one: '$count son supprimé',
    );
    return '$_temp0';
  }

  @override
  String get soundsUndo => 'Annuler';

  @override
  String soundsClipPlace(String time, int index, int total) {
    return '$time · $index sur $total';
  }

  @override
  String get soundsClipNotPlayed => 'Impossible de lire cet extrait.';

  @override
  String soundsDeleteSounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Supprimer $count sons',
      one: 'Supprimer $count son',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardTitle => 'Sons';

  @override
  String soundsCardShaded(String spans) {
    return 'En grisé : tes sons étaient en lecture, $spans.';
  }

  @override
  String soundsCardPlayedSpan(String from, String to) {
    return '$from – $to';
  }

  @override
  String get soundsCardAllNight =>
      'Tes sons ont joué toute la nuit, donc les bruits de la nuit n\'ont pas été écoutés.';

  @override
  String get soundsCardListen => 'Écouter la nuit';

  @override
  String get soundsCardSee => 'Voir les sons de la nuit';

  @override
  String soundsCardClips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count extraits',
      one: '$count extrait',
    );
    return '$_temp0';
  }

  @override
  String soundsCardSounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sons',
      one: '$count son',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardNone => 'Aucun';

  @override
  String get soundsCardWearable =>
      'Pour entendre ronflements et paroles, commence la nuit depuis Ce soir, téléphone sur le lit.';

  @override
  String get soundsCardQuiet =>
      'Une nuit calme. Aucun ronflement, toux ni parole entendus.';

  @override
  String get soundsCardSnoring => 'Ronflement';

  @override
  String soundsCardCoughs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Toux',
      one: 'Toux',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardTalking => 'Paroles';

  @override
  String soundsCardNoises(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bruits forts',
      one: 'Bruit fort',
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
  String get soundsActivityPlay => 'Lire';

  @override
  String get soundsActivityStop => 'Arrêter';

  @override
  String get soundscapeMixSaved => 'Mix enregistré.';

  @override
  String get soundscapeMixNotSaved => 'Impossible d\'enregistrer le mix.';

  @override
  String get soundscapeTryAgain => 'Réessayer';

  @override
  String get soundscapeNotPlayed => 'Impossible de lire les sons.';

  @override
  String soundscapeNotDownloadedNamed(String name) {
    return 'Impossible de télécharger $name.';
  }

  @override
  String get soundscapeNotDownloaded => 'Impossible de télécharger les sons.';

  @override
  String get soundscapeGettingSounds => 'Récupération des sons';

  @override
  String get soundscapeStopSounds => 'Arrêter les sons';

  @override
  String get soundscapePlaySounds => 'Lire les sons';

  @override
  String get soundscapeSaveMix => 'Enregistrer le mix';

  @override
  String get soundscapeAllNight => 'Toute la nuit';

  @override
  String get soundscapeTimerTitle => 'Arrêter les sons après';

  @override
  String get soundscapeAllSoundsTitle => 'Tous les sons';

  @override
  String get soundscapeAllSoundsMessage =>
      'Touche un son pour l\'ajouter à ton mix.';

  @override
  String get soundscapeMixFullLead => 'Ton mix est complet.';

  @override
  String soundscapeMixFullMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Il contient $count sons : retires-en un de l\'anneau pour en ajouter un autre.',
      one:
          'Il contient $count son : retires-en un de l\'anneau pour en ajouter un autre.',
    );
    return '$_temp0';
  }

  @override
  String soundscapeMinutesLeft(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min restantes',
      one: '$minutes min restante',
    );
    return '$_temp0';
  }

  @override
  String soundscapeControlLine(String title, String left) {
    return '$title · $left';
  }

  @override
  String soundscapeGetting(String title) {
    return 'Récupération de $title';
  }

  @override
  String soundscapePause(String title) {
    return 'Mettre $title en pause';
  }

  @override
  String soundscapePlay(String title) {
    return 'Lire $title';
  }

  @override
  String get soundscapeCardTitle => 'Sons';

  @override
  String soundscapeCardOn(String title, String timer) {
    return 'Sons : $title, $timer';
  }

  @override
  String soundscapeCardOffLabel(String title) {
    return 'Sons : $title, désactivés';
  }

  @override
  String get soundscapeCardOff => 'Désactivés';

  @override
  String get soundscapeCardAllNight =>
      'Tes sons jouent toute la nuit, donc les bruits de cette nuit ne seront pas écoutés.';

  @override
  String get soundscapePageFailedTitle => 'Impossible d\'ouvrir les sons';

  @override
  String get soundscapePageFailedMessage => 'Ferme l\'app et rouvre-la.';

  @override
  String get soundscapePageLabel => 'SONS';

  @override
  String get soundscapePlaybackChannel => 'Sons';

  @override
  String get soundscapePlaybackTitle => 'Tes sons sont en lecture';

  @override
  String get soundscapeSaveMixTitle => 'Enregistrer le mix';

  @override
  String get soundscapeSaveMixMessage => 'Donne un nom à ton mix.';

  @override
  String get soundscapeRenameMixTitle => 'Renommer le mix';

  @override
  String get soundscapeRenameMixMessage => 'Donne un nouveau nom à ce mix.';

  @override
  String get soundscapeMixNameLabel => 'Nom';

  @override
  String get soundscapeMixNameSave => 'Enregistrer';

  @override
  String get soundscapeMixRename => 'Renommer';

  @override
  String get soundscapeMixDelete => 'Supprimer';

  @override
  String get soundscapeMixDeleted => 'Mix supprimé.';

  @override
  String get soundscapeUndo => 'Annuler';

  @override
  String get soundscapeMixNotDeleted => 'Impossible de supprimer le mix.';

  @override
  String soundscapeMixesFull(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Tu as $count mix enregistrés. Supprimes-en un pour en enregistrer un autre.',
      one:
          'Tu as $count mix enregistré. Supprime-le pour en enregistrer un autre.',
    );
    return '$_temp0';
  }

  @override
  String get soundscapeMixOptionsHint => 'Renommer ou supprimer';

  @override
  String get subscriptionPlanMonthly => 'Mensuel';

  @override
  String get subscriptionPlanYearly => 'Annuel';

  @override
  String get subscriptionPlanLifetime => 'À vie';

  @override
  String subscriptionPerMonth(String price) {
    return '$price/mois';
  }

  @override
  String subscriptionPerYear(String price) {
    return '$price/an';
  }

  @override
  String get subscriptionTitle => 'Obtenir GoodNight';

  @override
  String get subscriptionTitleTrial => 'Essaie GoodNight gratuitement';

  @override
  String get subscriptionSubscribe => 'S\'abonner';

  @override
  String subscriptionTryFor(String price) {
    return 'Essayer pour $price';
  }

  @override
  String subscriptionTermsMonthly(String price) {
    return '$price. Renouvellement mensuel jusqu\'à résiliation.';
  }

  @override
  String subscriptionTermsYearly(String price) {
    return '$price. Renouvellement annuel jusqu\'à résiliation.';
  }

  @override
  String subscriptionTermsTrialMonthly(String trial, String price) {
    return 'Gratuit $trial, puis $price. Renouvellement mensuel jusqu\'à résiliation.';
  }

  @override
  String subscriptionTermsTrialYearly(String trial, String price) {
    return 'Gratuit $trial, puis $price. Renouvellement annuel jusqu\'à résiliation.';
  }

  @override
  String subscriptionDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jours',
      one: '$count jour',
    );
    return '$_temp0';
  }

  @override
  String subscriptionWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count semaines',
      one: '$count semaine',
    );
    return '$_temp0';
  }

  @override
  String subscriptionMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mois',
      one: '$count mois',
    );
    return '$_temp0';
  }

  @override
  String subscriptionYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ans',
      one: '$count an',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTrialChip(String trial) {
    return 'Gratuit $trial';
  }

  @override
  String get subscriptionNoTrial => 'sans essai';

  @override
  String get subscriptionToday => 'Aujourd\'hui';

  @override
  String get subscriptionTodayFree => 'Accès complet, gratuit';

  @override
  String subscriptionDay(int day) {
    return 'Jour $day';
  }

  @override
  String get subscriptionReminderLine =>
      'On te le rappelle deux jours avant la fin';

  @override
  String get subscriptionCheckDate => 'Vérifie la date dans Réglages';

  @override
  String subscriptionChargeLine(String price) {
    return 'Passage à $price, sauf si tu résilies';
  }

  @override
  String subscriptionTodayPaid(String price) {
    return '$price, accès complet';
  }

  @override
  String get subscriptionEveryMonth => 'Chaque mois';

  @override
  String get subscriptionEveryYear => 'Chaque année';

  @override
  String subscriptionRenewsLine(String price) {
    return '$price se renouvelle, jusqu\'à ce que tu résilies';
  }

  @override
  String subscriptionNothingBefore(int day) {
    return 'Résilie à tout moment. Rien n\'est débité avant le jour $day.';
  }

  @override
  String get subscriptionCancelInSettings =>
      'Résilie à tout moment dans Réglages.';

  @override
  String subscriptionFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'essai gratuit de $count jours',
      one: 'essai gratuit de $count jour',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'essai gratuit de $count semaines',
      one: 'essai gratuit de $count semaine',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'essai gratuit de $count mois',
      one: 'essai gratuit de $count mois',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'essai gratuit de $count ans',
      one: 'essai gratuit de $count an',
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
    return 'L\'$trial est inclus avec l\'offre $trialPlan. L\'offre $plan commence aujourd\'hui à $price.';
  }

  @override
  String subscriptionWinBackElsewhere(
    String trialPlan,
    String length,
    String plan,
    String price,
  ) {
    return 'L\'offre $trialPlan est gratuite pendant $length. L\'offre $plan commence aujourd\'hui à $price.';
  }

  @override
  String get subscriptionShieldTitle => 'Rien de débité';

  @override
  String subscriptionShieldLine(int day) {
    return 'avant le jour $day';
  }

  @override
  String get subscriptionShieldCancelTitle => 'Résiliable';

  @override
  String get subscriptionShieldCancelLine => 'à tout moment';

  @override
  String subscriptionShieldRemind(int day, String price, int reminder) {
    return 'Gratuit jusqu\'au jour $day, puis $price sauf si tu résilies. On te le rappelle le jour $reminder.';
  }

  @override
  String subscriptionShieldCheckDate(int day, String price) {
    return 'Gratuit jusqu\'au jour $day, puis $price sauf si tu résilies. Vérifie la date dans Réglages.';
  }

  @override
  String subscriptionShieldFree(int day, String price) {
    return 'Gratuit jusqu\'au jour $day, puis $price sauf si tu résilies.';
  }

  @override
  String subscriptionShieldMonthly(String price) {
    return '$price aujourd\'hui, puis chaque mois jusqu\'à ce que tu résilies.';
  }

  @override
  String subscriptionShieldYearly(String price) {
    return '$price aujourd\'hui, puis chaque année jusqu\'à ce que tu résilies.';
  }

  @override
  String get subscriptionNothingToRestore => 'Aucun abonnement à restaurer.';

  @override
  String get subscriptionNotEntitled =>
      'Ton achat a abouti mais n\'est pas encore actif. Essaie Restaurer.';

  @override
  String get subscriptionPending =>
      'En attente d\'approbation. GoodNight s\'ouvre dès qu\'il est approuvé.';

  @override
  String get subscriptionOffline =>
      'Tu es hors ligne. Connecte-toi et réessaie.';

  @override
  String get subscriptionStoreUnavailable =>
      'Les achats ne sont pas disponibles sur cet appareil.';

  @override
  String get subscriptionPlanUnavailable =>
      'Cette offre n\'est pas disponible pour le moment.';

  @override
  String get subscriptionAlreadyOwned =>
      'Tu as déjà cette offre. Essaie Restaurer.';

  @override
  String get subscriptionFailed => 'Un problème est survenu. Réessaie.';

  @override
  String get subscriptionFinishFailed => 'Impossible de terminer. Réessaie.';

  @override
  String get subscriptionTryAgain => 'Réessayer';

  @override
  String get subscriptionLastStep => 'Dernière étape';

  @override
  String get subscriptionLoadFailedTitle => 'Impossible de charger les offres';

  @override
  String get subscriptionLoadFailedMessage =>
      'Vérifie ta connexion et réessaie.';

  @override
  String get subscriptionRestore => 'Restaurer';

  @override
  String get subscriptionRestoring => 'Restauration…';

  @override
  String get subscriptionTerms => 'Conditions';

  @override
  String get subscriptionPrivacy => 'Confidentialité';

  @override
  String get subscriptionReminderChannel => 'Rappel de la période gratuite';

  @override
  String get subscriptionReminderChannelInfo =>
      'Une note deux jours avant la fin de ta période gratuite.';

  @override
  String get subscriptionReminderTitle =>
      'Ta période gratuite se termine dans deux jours';

  @override
  String get subscriptionReminderBody =>
      'Rien n\'est débité si tu résilies aujourd\'hui.';

  @override
  String subscriptionRowTitle(String plan) {
    return 'GoodNight $plan';
  }

  @override
  String subscriptionEnds(String date) {
    return 'Se termine le $date';
  }

  @override
  String subscriptionFreeUntil(String date) {
    return 'Gratuit jusqu\'au $date';
  }

  @override
  String subscriptionFreeUntilThen(String date, String price) {
    return 'Gratuit jusqu\'au $date, puis $price';
  }

  @override
  String subscriptionRenews(String date) {
    return 'Renouvellement le $date';
  }

  @override
  String subscriptionRenewsAt(String date, String price) {
    return 'Renouvellement le $date à $price';
  }

  @override
  String get subscriptionBillingIssue =>
      'Ta boutique n\'a pas pu prélever le dernier paiement. Mets-le à jour dans Gérer l\'abonnement.';

  @override
  String get subscriptionManageFailed =>
      'Impossible d\'ouvrir les abonnements de ta boutique.';

  @override
  String get subscriptionSection => 'Abonnement';

  @override
  String get subscriptionManage => 'Gérer l\'abonnement';

  @override
  String get subscriptionDeleteTitle => 'Tu as un abonnement actif';

  @override
  String get subscriptionDeleteMessage =>
      'Supprimer ton compte ne le résilie pas. Ta boutique continue de facturer jusqu\'à ce que tu le résilies là-bas.';

  @override
  String get subscriptionDeleteContinue => 'Continuer la suppression';

  @override
  String subscriptionStartFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Commencer $count jours gratuits',
      one: 'Commencer $count jour gratuit',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Commencer $count semaines gratuites',
      one: 'Commencer $count semaine gratuite',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Commencer $count mois gratuits',
      one: 'Commencer $count mois gratuit',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Commencer $count ans gratuits',
      one: 'Commencer $count an gratuit',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Accès complet, gratuit pendant $count jours',
      one: 'Accès complet, gratuit pendant $count jour',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Accès complet, gratuit pendant $count semaines',
      one: 'Accès complet, gratuit pendant $count semaine',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Accès complet, gratuit pendant $count mois',
      one: 'Accès complet, gratuit pendant $count mois',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Accès complet, gratuit pendant $count ans',
      one: 'Accès complet, gratuit pendant $count an',
    );
    return '$_temp0';
  }

  @override
  String subscriptionWinBackChip(String length) {
    return 'Bon retour · gratuit $length';
  }

  @override
  String subscriptionNothingBeforeDate(String date) {
    return 'Résilie à tout moment. Avant le $date, rien n\'est débité.';
  }

  @override
  String subscriptionShieldLineDate(String date) {
    return 'avant le $date';
  }

  @override
  String subscriptionShieldRemindDate(
    String date,
    String price,
    String reminder,
  ) {
    return 'Gratuit jusqu\'au $date, puis $price sauf si tu résilies. Le $reminder, on te le rappelle.';
  }

  @override
  String subscriptionShieldCheckSettingsDate(String date, String price) {
    return 'Gratuit jusqu\'au $date, puis $price sauf si tu résilies. Vérifie la date dans Réglages.';
  }

  @override
  String subscriptionShieldFreeDate(String date, String price) {
    return 'Gratuit jusqu\'au $date, puis $price sauf si tu résilies.';
  }

  @override
  String sunUpSince(String time) {
    return 'Le soleil est levé depuis $time.';
  }

  @override
  String sunUpSinceAbout(String time) {
    return 'Le soleil est levé depuis environ $time.';
  }

  @override
  String sunSunriseAt(String time) {
    return 'Lever du soleil à $time.';
  }

  @override
  String sunSunriseAtAbout(String time) {
    return 'Lever du soleil vers $time.';
  }

  @override
  String get sunDaylightNow =>
      'Dix minutes de lumière du jour maintenant t\'aident à dormir ce soir.';

  @override
  String get sunDaylightSoon =>
      'Dix minutes de lumière du jour peu après t\'aident à dormir ce soir.';

  @override
  String get sunSection => 'Soleil et ciel';

  @override
  String get sunEstimated => 'Les heures du soleil sont estimées.';

  @override
  String get sunAllowLocationMessage =>
      'Autorise la localisation pour ton propre lever et coucher du soleil.';

  @override
  String get sunAllowLocation => 'Autoriser la localisation';

  @override
  String get sunTimes => 'Heures du soleil';

  @override
  String get sunNotKnownYet => 'Pas encore connues';

  @override
  String get sunUpAllDay => 'Soleil levé toute la journée';

  @override
  String get sunDownAllDay => 'Soleil couché toute la journée';

  @override
  String sunAllDayFromTimeZone(String times) {
    return '$times, d\'après ton fuseau horaire';
  }

  @override
  String sunTimesFromTimeZone(String sunrise, String sunset) {
    return 'Vers $sunrise et $sunset, d\'après ton fuseau horaire';
  }

  @override
  String get sunFromLocation => 'D\'après ta position';

  @override
  String sunTimesValue(String sunrise, String sunset) {
    return '$sunrise · $sunset';
  }

  @override
  String get tonightGoodMorning => 'Bonjour';

  @override
  String get tonightGoodAfternoon => 'Bon après-midi';

  @override
  String get tonightGoodEvening => 'Bonsoir';

  @override
  String get tonightCheckIn => 'Faire le point';

  @override
  String get tonightSeeNight => 'Voir ma nuit';

  @override
  String get tonightStartSleep => 'Commencer la nuit';

  @override
  String tonightSourceAppleWatch(String source) {
    return 'Apple Watch · via $source';
  }

  @override
  String tonightSourceWatch(String source) {
    return 'Ta montre · via $source';
  }

  @override
  String get tonightTitle => 'Ce soir';

  @override
  String tonightLastNightScore(int score) {
    return 'Nuit dernière : $score';
  }

  @override
  String get tonightAllowMicrophone => 'Autorise le micro';

  @override
  String tonightNoPhoneWatch(String link) {
    return 'Tes nuits viennent de ta montre. $link pour mesurer aussi avec le téléphone.';
  }

  @override
  String tonightNoPhoneJournal(String link) {
    return 'Tes nuits viennent du Journal. $link pour mesurer avec le téléphone.';
  }

  @override
  String get tonightLastNight => 'Nuit dernière';

  @override
  String tonightTimeRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get tonightAsleep => 'endormi';

  @override
  String get tonightInBed => 'au lit';

  @override
  String get tonightToFallAsleep => 'pour s\'endormir';

  @override
  String get tonightEstimated => 'Estimé par le téléphone';

  @override
  String get tonightTargetsSaveFailed =>
      'Impossible d\'enregistrer tes objectifs de sommeil.';

  @override
  String get tonightBedSheetTitle => 'Coucher';

  @override
  String tonightBedOutOfRange(String earliest, String latest) {
    return 'Le coucher doit être entre $earliest et $latest.';
  }

  @override
  String get tonightSave => 'Enregistrer';

  @override
  String get trackedNightWakeUpBy => 'Réveil au plus tard';

  @override
  String trackedNightWakeUpByTime(String time) {
    return 'Réveil au plus tard à $time';
  }

  @override
  String get trackedNightAlarmOff => 'Désactivée';

  @override
  String get trackedNightAlarmTonight => 'Alarme ce soir';

  @override
  String get trackedNightWindowOff => 'Désactivée';

  @override
  String trackedNightAlarmTooLate(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Peut sonner au plus $hours heures après le début.',
      one: 'Peut sonner au plus $hours heure après le début.',
    );
    return '$_temp0';
  }

  @override
  String trackedNightSmartWindow(String from, String wake) {
    return 'Entre $from et $wake, à ton moment le plus léger.';
  }

  @override
  String get trackedNightAlarmNotificationsOff =>
      'Notifications désactivées : Répéter et Arrêter seulement dans l\'app.';

  @override
  String get trackedNightNoAlarmTonight =>
      'Pas d\'alarme ce soir. Termine toi-même la nuit au matin.';

  @override
  String get trackedNightWakeSheetMessage =>
      'Le réveil intelligent peut sonner plus tôt, jamais plus tard.';

  @override
  String trackedNightWakeTooLate(int hours, String latest) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other:
          'Peut sonner au plus $hours heures après le début. Maintenant, au plus tard à $latest.',
      one:
          'Peut sonner au plus $hours heure après le début. Maintenant, au plus tard à $latest.',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightSave => 'Enregistrer';

  @override
  String get trackedNightCheckInOpenFailedTitle =>
      'Impossible d\'ouvrir la nuit';

  @override
  String get trackedNightCheckInOpenFailedMessage =>
      'Reviens en arrière et réessaie.';

  @override
  String get trackedNightBack => 'Retour';

  @override
  String get trackedNightFinishFailed =>
      'Impossible de terminer la nuit. Réessaie.';

  @override
  String get trackedNightFinishFailedLater =>
      'Impossible de terminer la nuit. Réessaie, ou reviens en arrière : elle sera terminée à la prochaine ouverture de GoodNight.';

  @override
  String get trackedNightBackToTonight => 'Retour à Ce soir';

  @override
  String get trackedNightGoodMorning => 'Bonjour';

  @override
  String get trackedNightHowDoYouFeel => 'Comment te sens-tu ?';

  @override
  String trackedNightCheckInNight(String night, String start, String end) {
    return '$night · $start – $end';
  }

  @override
  String get trackedNightNoteLabel => 'Note';

  @override
  String get trackedNightNoteHint =>
      'Quelque chose à dire sur la nuit ? (facultatif)';

  @override
  String get trackedNightSeeMyNight => 'Voir ma nuit';

  @override
  String get trackedNightTagsTonight => 'Ce soir';

  @override
  String trackedNightTagsHealthSource(String store) {
    return 'Les entraînements et les pas viennent de $store.';
  }

  @override
  String get trackedNightTagsTitle => 'Tags';

  @override
  String get trackedNightTagsEdit => 'Modifier';

  @override
  String get trackedNightTagsNone => 'Aucun tag pour cette nuit.';

  @override
  String trackedNightWorkoutAt(String time) {
    return 'Entraînement $time';
  }

  @override
  String trackedNightWorkoutFrom(String time, String store) {
    return 'L\'entraînement de $time vient de $store.';
  }

  @override
  String get trackedNightDone => 'OK';

  @override
  String get trackedNightDeleteFailed =>
      'Impossible de supprimer la nuit. Réessaie.';

  @override
  String get trackedNightAnswerSaveFailed =>
      'Impossible d\'enregistrer ta réponse. Réessaie.';

  @override
  String get trackedNightTagsSaveFailed =>
      'Impossible d\'enregistrer les tags. Réessaie.';

  @override
  String get trackedNightGoneTitle => 'Cette nuit n\'existe plus';

  @override
  String get trackedNightGoneMessage => 'Elle a peut-être été supprimée.';

  @override
  String trackedNightStoppedPartial(String time) {
    return 'Arrêtée à $time · nuit partielle';
  }

  @override
  String get trackedNightWhy => 'Pourquoi';

  @override
  String get trackedNightSources => 'Sources';

  @override
  String get trackedNightHowWeMeasure => 'Comment on mesure';

  @override
  String trackedNightInterruptedBanner(String time) {
    return 'GoodNight s\'est arrêté à $time, donc la suite de la nuit n\'a pas été mesurée. Voici ce qu\'il a capté.';
  }

  @override
  String get trackedNightNoMovementTitle => 'Aucun mouvement détecté';

  @override
  String get trackedNightNoMovementMessage =>
      'Ce soir, pose le téléphone sur le matelas près de ton oreiller, écran vers le bas.';

  @override
  String get trackedNightStages => 'Phases';

  @override
  String trackedNightMeasuredSpan(String start, String end) {
    return '$start – $end mesuré';
  }

  @override
  String trackedNightInBed(String duration) {
    return '$duration au lit';
  }

  @override
  String get trackedNightFeltAwful => 'Tu te sentais très mal';

  @override
  String get trackedNightFeltPoor => 'Tu ne te sentais pas top';

  @override
  String get trackedNightFeltOkay => 'Tu te sentais correct';

  @override
  String get trackedNightFeltGood => 'Tu te sentais bien';

  @override
  String get trackedNightFeltGreat => 'Tu te sentais super bien';

  @override
  String get trackedNightDeleteNight => 'Supprimer la nuit';

  @override
  String trackedNightAsleepUntil(String time) {
    return 'Endormi jusqu\'à $time';
  }

  @override
  String get trackedNightTimeAsleep => 'Temps de sommeil';

  @override
  String get trackedNightFellAsleepIn => 'Endormi en';

  @override
  String get trackedNightNotRecorded => 'Non enregistré';

  @override
  String get trackedNightNeverSettled => 'Jamais endormi';

  @override
  String get trackedNightEfficiency => 'Efficacité';

  @override
  String trackedNightEfficiencyValue(int percent) {
    return '$percent %';
  }

  @override
  String get trackedNightWokeUp => 'Réveils';

  @override
  String trackedNightAwakenings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fois',
      one: '$count fois',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightLowestHeartRate => 'Fréquence cardiaque minimale';

  @override
  String trackedNightHeartRateValue(int rate) {
    return '$rate bpm';
  }

  @override
  String get trackedNightHeartRateVariability =>
      'Variabilité de la fréquence cardiaque';

  @override
  String trackedNightHrvValue(int milliseconds) {
    return '$milliseconds ms';
  }

  @override
  String get trackedNightHowWeMeasureMessage =>
      'Les phases du téléphone sont des estimations.';

  @override
  String get trackedNightGotIt => 'Compris';

  @override
  String get trackedNightMovementTitle => 'Mouvement';

  @override
  String get trackedNightMovementBody =>
      'Sur le matelas, le téléphone sent quand tu te retournes. Les longues périodes immobiles comptent comme sommeil léger ou profond.';

  @override
  String get trackedNightSoundTitle => 'Son';

  @override
  String get trackedNightSoundBody =>
      'Le micro entend le niveau sonore de la pièce.';

  @override
  String get trackedNightEstimateTitle => 'Une estimation, pas un diagnostic';

  @override
  String get trackedNightEstimateBody =>
      'Un téléphone ne peut pas voir le sommeil paradoxal. Une montre avec capteur cardiaque mesure plus précisément.';

  @override
  String trackedNightSourcesMessage(String watch, String store) {
    return '$watch a mesuré cette nuit. GoodNight l\'a lue depuis $store.';
  }

  @override
  String trackedNightSourcesStages(String watch) {
    return 'Depuis $watch, qui mesure avec ta fréquence cardiaque.';
  }

  @override
  String trackedNightSourcesTimesOnly(String watch) {
    return '$watch a donné les heures de ton sommeil, sans les phases.';
  }

  @override
  String get trackedNightSourcesHeartRateTitle => 'Fréquence cardiaque';

  @override
  String trackedNightSourcesHeartRate(String watch, String store) {
    return 'Depuis $watch, lue depuis $store.';
  }

  @override
  String get trackedNightSourcesSoundsTitle => 'Sons';

  @override
  String get trackedNightSourcesSoundsPhone =>
      'Depuis le téléphone sur ton lit.';

  @override
  String get trackedNightSourcesSoundsNone =>
      'Commence la nuit depuis Ce soir, téléphone sur le lit, pour entendre ronflements et paroles.';

  @override
  String get trackedNightSourcePhoneLowSignal =>
      'Téléphone · heures seulement, sans phases';

  @override
  String get trackedNightSourcePhoneTimes => 'Téléphone · heures seulement';

  @override
  String get trackedNightSourcePhoneStages => 'Téléphone · phases estimées';

  @override
  String get trackedNightSourceManual => 'Manuelle · heures seulement';

  @override
  String trackedNightSourceHealthTimes(String store) {
    return '$store · heures seulement';
  }

  @override
  String trackedNightSourceWatch(String watch, String store) {
    return '$watch · via $store';
  }

  @override
  String trackedNightSourceWatchTimes(String watch, String store) {
    return '$watch · via $store · heures seulement';
  }

  @override
  String trackedNightTitle(String weekday) {
    return 'Nuit de $weekday';
  }

  @override
  String trackedNightOlderTitle(String weekday, String date) {
    return 'Nuit du $weekday $date';
  }

  @override
  String get trackedNightScorePartial => 'Partiel';

  @override
  String get trackedNightScorePoor => 'Faible';

  @override
  String get trackedNightScoreFair => 'Moyen';

  @override
  String get trackedNightScoreGood => 'Bon';

  @override
  String get trackedNightScoreGreat => 'Excellent';

  @override
  String get trackedNightScoreTooShort => 'Trop courte';

  @override
  String get trackedNightMicrophoneDenied =>
      'Active le micro dans Réglages pour mesurer la nuit.';

  @override
  String get trackedNightAlarmUnsupported =>
      'Ce téléphone ne peut pas régler l\'alarme. Désactive-la ce soir.';

  @override
  String get trackedNightStartFailed =>
      'Impossible de commencer la nuit. Réessaie.';

  @override
  String get trackedNightNotificationsOffTitle => 'Notifications désactivées';

  @override
  String get trackedNightNotificationsOffMessage =>
      'L\'alarme sonne quand même, mais ton téléphone verrouillé n\'affichera ni Répéter ni Arrêter. Active-les pour l\'arrêter depuis l\'écran verrouillé.';

  @override
  String get trackedNightTurnOn => 'Activer';

  @override
  String get trackedNightStartAnyway => 'Commencer quand même';

  @override
  String get trackedNightSetupTitle => 'Avant de dormir';

  @override
  String get trackedNightPlacementTitle => 'Téléphone sur le matelas';

  @override
  String get trackedNightPlacementMessage =>
      'Près de ton oreiller, écran vers le bas. Il sent tes mouvements et entend la pièce.';

  @override
  String get trackedNightCharging => 'En charge. Tout est prêt pour la nuit.';

  @override
  String get trackedNightPlugInTitle => 'Branche le chargeur';

  @override
  String get trackedNightPlugInMessage =>
      'Mesurer toute la nuit consomme beaucoup de batterie.';

  @override
  String get trackedNightStart => 'Commencer';

  @override
  String get trackedNightShortTitle => 'Une courte';

  @override
  String trackedNightShortMessage(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other:
          '$minutes minutes, c\'est trop court pour mesurer une nuit. La supprimer ?',
      one:
          '$minutes minute, c\'est trop court pour mesurer une nuit. La supprimer ?',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightDiscard => 'Supprimer';

  @override
  String get trackedNightKeepIt => 'La garder';

  @override
  String get trackedNightDiscardFailed => 'Impossible de supprimer la nuit.';

  @override
  String trackedNightNotKept(String day) {
    return 'Non gardée : le $day a déjà une nuit';
  }

  @override
  String get trackedNightNoAlarm => 'Pas d\'alarme';

  @override
  String trackedNightSmartFrom(String time) {
    return 'Intelligent dès $time';
  }

  @override
  String trackedNightRingsAgainAt(String time) {
    return 'Sonne à nouveau à $time';
  }

  @override
  String trackedNightWakeUpByRangAt(String wake, String rang) {
    return 'Réveil au plus tard à $wake · a sonné à $rang';
  }

  @override
  String trackedNightRangAt(String time) {
    return 'a sonné à $time';
  }

  @override
  String get trackedNightSnoozed => 'Répétée';

  @override
  String trackedNightSnooze(String duration) {
    return 'Répéter $duration';
  }

  @override
  String get trackedNightNoSnoozesLeft => 'Plus de répétitions';

  @override
  String get trackedNightHoldToStop => 'Maintiens pour arrêter';
}
