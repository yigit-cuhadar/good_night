// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Modern Greek (`el`).
class AppLocalizationsEl extends AppLocalizations {
  AppLocalizationsEl([String locale = 'el']) : super(locale);

  @override
  String get accountDeleteRemovesData => 'Τα δεδομένα σου στην εφαρμογή';

  @override
  String accountDeleteRemovesSignIn(String email) {
    return 'Η σύνδεσή σου ($email)';
  }

  @override
  String get accountDeleteSubscriptionNote =>
      'Η συνδρομή σου δεν ακυρώνεται έτσι: η χρέωση συνεχίζεται μέσω του καταστήματος εφαρμογών μέχρι να την ακυρώσεις εκεί.';

  @override
  String get accountDeleteTitle => 'Διαγραφή λογαριασμού';

  @override
  String get accountDeleteGuestTitle => 'Διαγραφή των δεδομένων μου';

  @override
  String get accountDeleteIntro =>
      'Διαγράφονται οριστικά από τους διακομιστές μας, αμέσως:';

  @override
  String get accountDeleteAfter => 'Θα αποσυνδεθείς. Αυτό δεν αναιρείται.';

  @override
  String get accountDeleteAlmostDone =>
      'Σχεδόν έτοιμο: τα δεδομένα σου διαγράφηκαν, αλλά η σύνδεσή σου όχι ακόμη. Δοκίμασε ξανά για να ολοκληρωθεί.';

  @override
  String get accountDeleteFinish => 'Δοκίμασε ξανά';

  @override
  String get accountDeleteConfirmTitle => 'Διαγραφή όλων;';

  @override
  String get accountDeleteConfirmBody => 'Τα δεδομένα σου θα χαθούν οριστικά.';

  @override
  String get accountDeleteConfirmAppleBody =>
      'Τα δεδομένα σου θα χαθούν οριστικά. Συνδέσου με την Apple για επιβεβαίωση.';

  @override
  String get accountDeleteConfirm => 'Διαγραφή';

  @override
  String get accountDeleteSignInTitle => 'Επιβεβαίωσε ότι είσαι εσύ';

  @override
  String get accountDeletePasswordBody =>
      'Γράψε τον κωδικό σου για να διαγράψεις τον λογαριασμό σου.';

  @override
  String get accountDeleteSignInBody =>
      'Συνδέσου ξανά για να διαγράψεις τον λογαριασμό σου.';

  @override
  String get accountDeleteSignInGoogleBody =>
      'Συνδέσου ξανά με Google για να διαγράψεις τον λογαριασμό σου.';

  @override
  String get accountDeleteSignInAppleBody =>
      'Συνδέσου ξανά με την Apple για να διαγράψεις τον λογαριασμό σου.';

  @override
  String get accountDeleteSignInOr => 'ή';

  @override
  String get accountDeleteUnavailable =>
      'Η διαγραφή λογαριασμών δεν είναι ακόμη διαθέσιμη, οπότε δεν διαγράφηκε τίποτα.';

  @override
  String get accountDeleteOffline =>
      'Είσαι εκτός σύνδεσης, οπότε δεν διαγράφηκε τίποτα. Συνδέσου στο διαδίκτυο και δοκίμασε ξανά.';

  @override
  String get accountDeletePasswordWrong => 'Ο κωδικός είναι λάθος';

  @override
  String get accountDeleteOtherAccount =>
      'Αυτός είναι άλλος λογαριασμός. Συνδέσου με αυτόν που χρησιμοποιείς εδώ.';

  @override
  String get accountDeleteTooManyRequests =>
      'Πάρα πολλές προσπάθειες. Δοκίμασε αργότερα';

  @override
  String get accountDeleteFailed =>
      'Δεν ήταν δυνατή η διαγραφή των δεδομένων σου. Δοκίμασε ξανά';

  @override
  String get accountPrivacyTitle => 'Απόρρητο';

  @override
  String get accountPrivacyShareUsage => 'Κοινοποίηση δεδομένων χρήσης';

  @override
  String get accountPrivacyShareUsageInfo =>
      'Χρήση, αναφορές σφαλμάτων και αποτελέσματα νυχτών';

  @override
  String get accountPrivacyPolicy => 'Πολιτική απορρήτου';

  @override
  String get accountPrivacySaveFailed =>
      'Δεν ήταν δυνατή η αποθήκευση της επιλογής σου. Δοκίμασε ξανά';

  @override
  String get accountDeleteAlmostDoneTitle => 'Σχεδόν έτοιμο';

  @override
  String get accountDeleteAlmostDoneBody =>
      'τα δεδομένα σου διαγράφηκαν, αλλά η σύνδεσή σου όχι ακόμη. Δοκίμασε ξανά για να ολοκληρωθεί.';

  @override
  String get accountKeepNightsTitle => 'Κράτα τις νύχτες σου';

  @override
  String get accountKeepNightsMessage =>
      'Ένας λογαριασμός κρατά τις νύχτες σου αν αλλάξεις κινητό.';

  @override
  String get accountDeletedTitle => 'Ο λογαριασμός διαγράφηκε';

  @override
  String get accountDeletedMessage =>
      'Οι νύχτες σου διαγράφηκαν από αυτό το κινητό και από τον διακομιστή μας.';

  @override
  String get accountDeletedStartAgain => 'Ξεκίνα από την αρχή';

  @override
  String get accountSettingsTitle => 'Ρυθμίσεις';

  @override
  String get accountSettingsAccount => 'Λογαριασμός';

  @override
  String get accountSettingsHelp => 'Βοήθεια';

  @override
  String get accountSettingsHelpFeedback => 'Βοήθεια και σχόλια';

  @override
  String get accountSettingsDataPrivacy => 'Δεδομένα και απόρρητο';

  @override
  String get accountCreate => 'Δημιουργία λογαριασμού';

  @override
  String get accountCreateInfo => 'Κράτα τις νύχτες σου αν αλλάξεις κινητό';

  @override
  String get accountSignIn => 'Σύνδεση';

  @override
  String get accountSignedIn => 'Έχεις συνδεθεί';

  @override
  String get accountSignOut => 'Αποσύνδεση';

  @override
  String get accountMethodEmail => 'Email';

  @override
  String get accountShareAnalytics => 'Κοινοποίηση στατιστικών χρήσης';

  @override
  String get accountShareAnalyticsInfoAppleHealth =>
      'Ποτέ τιμές από το Apple Health ή ηχογραφήσεις';

  @override
  String get accountShareAnalyticsInfoHealthConnect =>
      'Ποτέ τιμές από το Health Connect ή ηχογραφήσεις';

  @override
  String get alarmNotificationTitle => 'Καλημέρα';

  @override
  String get alarmNotificationSnooze => 'Αναβολή';

  @override
  String get alarmNotificationStop => 'Διακοπή';

  @override
  String get alarmChannel => 'Ξυπνητήρι';

  @override
  String get alarmSettingsUnreadable =>
      'Δεν ήταν δυνατή η ανάγνωση των ρυθμίσεων ξυπνητηριού. Εμφανίζονται οι προεπιλογές.';

  @override
  String get alarmSettingsNotSaved =>
      'Δεν ήταν δυνατή η αποθήκευση των ρυθμίσεων ξυπνητηριού.';

  @override
  String get alarmSection => 'Ξυπνητήρι';

  @override
  String get alarmNotificationsOffLead => 'Οι ειδοποιήσεις είναι ανενεργές:';

  @override
  String get alarmNotificationsOffMessage =>
      '«Αναβολή» και «Διακοπή» μόνο μέσα στην εφαρμογή.';

  @override
  String get alarmTurnOn => 'Ενεργοποίηση';

  @override
  String get alarmSmartWindow => 'Έξυπνο παράθυρο';

  @override
  String get alarmSmartWindowOff => 'Χτυπά στην ώρα αφύπνισης';

  @override
  String get alarmSmartWindowOn => 'Από εκεί ξεκινά η «Προετοιμασία νύχτας»';

  @override
  String get alarmSmartWindowMessage =>
      'Η «Προετοιμασία νύχτας» ξεκινά εδώ κάθε βράδυ.';

  @override
  String get alarmSnooze => 'Αναβολή';

  @override
  String get alarmSnoozeMessage => 'Σε πόση ώρα χτυπά ξανά.';

  @override
  String get alarmSnoozeLimit => 'Όριο αναβολών';

  @override
  String get alarmSnoozeLimitMessage =>
      'Μετά την τελευταία αναβολή, το ξυπνητήρι προσφέρει μόνο «Διακοπή».';

  @override
  String get alarmOff => 'Όχι';

  @override
  String get alarmNoLimit => 'Χωρίς όριο';

  @override
  String alarmSnoozes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count αναβολές',
      one: '1 αναβολή',
    );
    return '$_temp0';
  }

  @override
  String get announcementsChannelName => 'Νέα από το GoodNight';

  @override
  String get announcementsChannelDescription =>
      'Νέοι ήχοι, λειτουργίες και συμβουλές.';

  @override
  String get appTitle => 'GoodNight';

  @override
  String get appStartFailedTitle => 'Δεν ήταν δυνατή η εκκίνηση';

  @override
  String get appStartFailedMessage =>
      'Έλεγξε τη σύνδεσή σου και δοκίμασε ξανά.';

  @override
  String get appTryAgain => 'Δοκίμασε ξανά';

  @override
  String get authSignIn => 'Σύνδεση';

  @override
  String get authSignUp => 'Δημιουργία λογαριασμού';

  @override
  String get authSignInWithEmail => 'Σύνδεση με email';

  @override
  String get authEmail => 'Email';

  @override
  String get authPassword => 'Κωδικός';

  @override
  String get authForgotPassword => 'Ξέχασες τον κωδικό;';

  @override
  String get authSwitchToSignUp => 'Δεν έχεις λογαριασμό; Δημιούργησε έναν';

  @override
  String get authSwitchToSignIn => 'Έχεις ήδη λογαριασμό; Συνδέσου';

  @override
  String get authContinueWithGoogle => 'Συνέχεια με Google';

  @override
  String get authContinueWithApple => 'Συνέχεια με Apple';

  @override
  String get authUseEmail => 'Χρήση email';

  @override
  String get authOtherOptions => 'Άλλες επιλογές';

  @override
  String get authContinueAsGuest => 'Συνέχεια ως επισκέπτης';

  @override
  String get authSigningIn => 'Σύνδεση…';

  @override
  String authTerms(String terms, String privacy) {
    return 'Συνεχίζοντας, αποδέχεσαι τους $terms και την $privacy.';
  }

  @override
  String get authTermsLink => 'Όρους';

  @override
  String get authPrivacyLink => 'Πολιτική απορρήτου';

  @override
  String get authInvalidEmail => 'Γράψε ένα έγκυρο email';

  @override
  String get authShortPassword => 'Χρησιμοποίησε τουλάχιστον 6 χαρακτήρες';

  @override
  String get authResetSent => 'Στάλθηκε email επαναφοράς κωδικού';

  @override
  String get authSignInFailed => 'Η σύνδεση δεν ολοκληρώθηκε. Δοκίμασε ξανά.';

  @override
  String get authLinkFailed => 'Δεν ήταν δυνατή η σύνδεση. Δοκίμασε ξανά.';

  @override
  String get authNotNow => 'Όχι τώρα';

  @override
  String get authReplaceGuestTitle => 'Χρήση του υπάρχοντος λογαριασμού σου;';

  @override
  String get authReplaceGuestBody =>
      'Οι νύχτες σου σε αυτό το κινητό μένουν. Από εδώ και πέρα ισχύουν οι ρυθμίσεις του λογαριασμού.';

  @override
  String get authReplaceGuestConfirm => 'Χρήση υπάρχοντος λογαριασμού';

  @override
  String get authVerifyEmailTitle => 'Έλεγξε το email σου';

  @override
  String get authVerifyEmailBody =>
      'Πάτησε τον σύνδεσμο που σου στείλαμε για να ολοκληρωθεί η δημιουργία του λογαριασμού σου. Θα συνεχίσουμε μόλις επιβεβαιωθεί.';

  @override
  String get authSentTo => 'Στάλθηκε στο';

  @override
  String get authWaitingForVerification => 'Αναμονή επιβεβαίωσης…';

  @override
  String get authResendEmail => 'Επαναποστολή email';

  @override
  String authResendIn(String seconds) {
    return 'Επαναποστολή σε $seconds δ.';
  }

  @override
  String get authEmailSent => 'Το email στάλθηκε';

  @override
  String get authUseAnotherAccount => 'Χρήση άλλου email';

  @override
  String get authChangeEmailTitle => 'Αλλαγή email';

  @override
  String get authChangeEmailBody =>
      'Θα στείλουμε νέο σύνδεσμο. Τα δεδομένα σου μένουν σε αυτόν τον λογαριασμό.';

  @override
  String get authNewEmail => 'Νέο email';

  @override
  String get authSendLink => 'Αποστολή συνδέσμου';

  @override
  String get authSignOutInstead => 'Αποσύνδεση αντί γι\' αυτό';

  @override
  String get authVerificationFailed => 'Κάτι πήγε στραβά. Δοκίμασε ξανά.';

  @override
  String get authTooManyEmails =>
      'Περίμενε ένα λεπτό πριν στείλεις άλλο email.';

  @override
  String get authErrorWrongCredentials => 'Το email ή ο κωδικός είναι λάθος';

  @override
  String get authErrorEmailInUse => 'Αυτό το email είναι ήδη καταχωρισμένο';

  @override
  String get authErrorWeakPassword => 'Ο κωδικός είναι πολύ αδύναμος';

  @override
  String get authErrorInvalidEmail => 'Η διεύθυνση email δεν είναι έγκυρη';

  @override
  String get authErrorRecentLogin => 'Συνδέσου ξανά για να συνεχίσεις';

  @override
  String get authErrorSignIn => 'Δεν ήταν δυνατή η σύνδεση. Δοκίμασε ξανά';

  @override
  String get authErrorGeneric => 'Κάτι πήγε στραβά. Δοκίμασε ξανά';

  @override
  String get authSignInWithApple => 'Σύνδεση με Apple';

  @override
  String get authEmailHint => 'you@example.com';

  @override
  String get authPasswordHint => 'Τουλάχιστον 6 χαρακτήρες';

  @override
  String get authOrWithEmail => 'ή με email';

  @override
  String get backupNotYet => 'Χωρίς αντίγραφο ασφαλείας ακόμη';

  @override
  String get backupJustNow => 'Αντίγραφο ασφαλείας · μόλις τώρα';

  @override
  String backupMinutesAgo(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Αντίγραφο ασφαλείας · πριν από $minutes λεπτά',
      one: 'Αντίγραφο ασφαλείας · πριν από 1 λεπτό',
    );
    return '$_temp0';
  }

  @override
  String backupHoursAgo(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Αντίγραφο ασφαλείας · πριν από $hours ώρες',
      one: 'Αντίγραφο ασφαλείας · πριν από 1 ώρα',
    );
    return '$_temp0';
  }

  @override
  String get backupYesterday => 'Αντίγραφο ασφαλείας · χθες';

  @override
  String backupDaysAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Αντίγραφο ασφαλείας · πριν από $days ημέρες',
      one: 'Αντίγραφο ασφαλείας · πριν από 1 ημέρα',
    );
    return '$_temp0';
  }

  @override
  String get backupExport => 'Εξαγωγή των νυχτών μου';

  @override
  String get backupExportInfo => 'Η σύνοψη κάθε νύχτας, σε CSV και JSON';

  @override
  String get backupDeleteAll => 'Διαγραφή όλων των νυχτών';

  @override
  String get backupDeleteAllTitle => 'Διαγραφή όλων των νυχτών;';

  @override
  String get backupDeleteAllMessage =>
      'Κάθε νύχτα, κλιπ και καταγραφή διαγράφεται, σε αυτό το κινητό και στον διακομιστή μας. Ο λογαριασμός και οι ρυθμίσεις σου μένουν.';

  @override
  String get backupDeleteAllFailed =>
      'Δεν ήταν δυνατή η διαγραφή όλων των νυχτών. Δοκίμασε ξανά.';

  @override
  String get backupExportFailed =>
      'Δεν ήταν δυνατή η εξαγωγή των νυχτών σου. Δοκίμασε ξανά.';

  @override
  String get backupDeletedAll => 'Όλες οι νύχτες διαγράφηκαν';

  @override
  String get captureNotificationChannel => 'Νύχτα';

  @override
  String get captureNotificationTitle => 'Καταγραφή της νύχτας σου';

  @override
  String get captureMicrophoneOff => 'Το μικρόφωνο είναι ανενεργό.';

  @override
  String get captureMicrophoneOffMessage =>
      'Χωρίς αυτό η νύχτα δεν μπορεί να μετρηθεί.';

  @override
  String get captureAllowMicrophone => 'Επίτρεψε το μικρόφωνο';

  @override
  String get commonCancel => 'Ακύρωση';

  @override
  String get commonRetry => 'Επανάληψη';

  @override
  String get coreStageAwake => 'Εγρήγορση';

  @override
  String get coreStageRem => 'REM';

  @override
  String get coreStageLight => 'Ελαφρύς';

  @override
  String get coreStageDeep => 'Βαθύς';

  @override
  String coreStageDuration(String stage, String duration) {
    return '$stage $duration';
  }

  @override
  String coreStagesLabel(String summary) {
    return 'Στάδια ύπνου: $summary';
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
    return '$percent%';
  }

  @override
  String get coreSoundSnoring => 'Ροχαλητό';

  @override
  String get coreSoundCough => 'Βήχας';

  @override
  String get coreSoundTalking => 'Ομιλία';

  @override
  String get coreSoundNoise => 'Θόρυβος';

  @override
  String coreSoundHeard(String sound) {
    return '$sound, ακούστηκε';
  }

  @override
  String get coreBed => 'Ύπνος';

  @override
  String get coreWake => 'Ξύπνημα';

  @override
  String coreNightTime(String name, String time) {
    return '$name $time';
  }

  @override
  String coreNightTimeNote(String name, String time, String note) {
    return '$name $time, $note';
  }

  @override
  String get coreHoldLabel => 'Κράτα πατημένο για να τελειώσει η νύχτα';

  @override
  String get coreHoldHint => 'Κράτα για τέλος';

  @override
  String get coreHoldDone => 'Καλημέρα';

  @override
  String get coreHoldKeep => 'Κράτα πατημένο…';

  @override
  String get coreClipDelete => 'Διαγραφή';

  @override
  String coreClipPlayed(String position, String length) {
    return 'Αναπαράχθηκαν $position από $length';
  }

  @override
  String get coreClipPrevious => 'Προηγούμενο κλιπ';

  @override
  String get coreClipNext => 'Επόμενο κλιπ';

  @override
  String get corePause => 'Παύση';

  @override
  String get corePlay => 'Αναπαραγωγή';

  @override
  String get coreClose => 'Κλείσιμο';

  @override
  String get coreBack => 'Πίσω';

  @override
  String get coreSettings => 'Ρυθμίσεις';

  @override
  String get coreTurnOn => 'Ενεργοποίηση';

  @override
  String get corePlacementLabel =>
      'Το κινητό στο στρώμα δίπλα στο μαξιλάρι, με την οθόνη προς τα κάτω';

  @override
  String get coreTabTonight => 'Απόψε';

  @override
  String get coreTabJournal => 'Ημερολόγιο';

  @override
  String get coreTabInsights => 'Αναλύσεις';

  @override
  String get coreTabSounds => 'Ήχοι';

  @override
  String get coreScoreNone => 'Χωρίς βαθμολογία.';

  @override
  String coreScoreNoneReason(String reason) {
    return 'Χωρίς βαθμολογία. $reason';
  }

  @override
  String coreScore(int score) {
    return 'Βαθμολογία $score';
  }

  @override
  String coreScoreWord(int score, String word) {
    return 'Βαθμολογία $score, $word';
  }

  @override
  String get coreSounds => 'Ήχοι';

  @override
  String get coreSoundsNone => 'Ήχοι: κανένας';

  @override
  String coreSoundsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ήχοι: $count μέσα στη νύχτα',
      one: 'Ήχοι: 1 μέσα στη νύχτα',
    );
    return '$_temp0';
  }

  @override
  String get corePlayMusic => 'Αναπαραγωγή μουσικής';

  @override
  String get coreMuteMusic => 'Σίγαση μουσικής';

  @override
  String coreProgressSteps(int done, int steps) {
    return '$done από $steps';
  }

  @override
  String get coreMetricNoValue => 'χωρίς τιμή';

  @override
  String get coreMetricBetter => 'καλύτερα';

  @override
  String get coreMetricWorse => 'χειρότερα';

  @override
  String get coreHours => 'Ώρες';

  @override
  String get coreMinutes => 'Λεπτά';

  @override
  String get coreHoursUnit => 'ώρ.';

  @override
  String get coreMinutesUnit => 'λεπ.';

  @override
  String get coreAmPm => 'π.μ. ή μ.μ.';

  @override
  String get coreMoodAwful => 'Χάλια';

  @override
  String get coreMoodPoor => 'Άσχημα';

  @override
  String get coreMoodOkay => 'Εντάξει';

  @override
  String get coreMoodGood => 'Καλά';

  @override
  String get coreMoodGreat => 'Τέλεια';

  @override
  String get coreMoodLabel => 'Πώς νιώθεις';

  @override
  String coreTimeRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get coreDeleteNightTitle => 'Διαγραφή αυτής της νύχτας;';

  @override
  String coreDeleteNightMessage(String day, String times) {
    return '$day, $times. Δεν μπορεί να ανακτηθεί.';
  }

  @override
  String get coreDeleteNight => 'Διαγραφή νύχτας';

  @override
  String get coreKeepIt => 'Να μείνει';

  @override
  String coreSunsetAt(String time) {
    return 'δύση $time';
  }

  @override
  String coreSunriseAt(String time) {
    return 'ανατολή $time';
  }

  @override
  String coreBpm(int bpm) {
    return '$bpm bpm';
  }

  @override
  String get coreSunset => 'Δύση ηλίου';

  @override
  String get coreSunrise => 'Ανατολή ηλίου';

  @override
  String coreSunsetTime(String time) {
    return 'Δύση $time';
  }

  @override
  String coreSunriseTime(String time) {
    return 'Ανατολή $time';
  }

  @override
  String get corePuffIdle => 'Puff, ήρεμος';

  @override
  String get corePuffSleepy => 'Puff, νυσταγμένος';

  @override
  String get corePuffAsleep => 'Puff, κοιμάται';

  @override
  String get corePuffWaking => 'Puff, ξυπνά';

  @override
  String get corePuffHappy => 'Puff, χαρούμενος';

  @override
  String get corePuffConcerned => 'Puff, ανήσυχος';

  @override
  String get corePuffCelebrating => 'Puff, γιορτάζει';

  @override
  String get coreSleepWaveWaves =>
      'Ο ύπνος έρχεται σε κύματα, περίπου κάθε 90 λεπτά.';

  @override
  String get coreSleepWaveLightDeep =>
      'Ελαφρύς, μετά βαθύς, μετά πάλι ελαφρύς.';

  @override
  String get coreSleepWaveHeavy =>
      'Το ξύπνημα από βαθύ ύπνο είναι αυτό που σε βαραίνει.';

  @override
  String coreSleepWaveWakeUpBy(String time) {
    return 'Ξυπνάς έως τις $time. Η νύχτα κυλά κανονικά.';
  }

  @override
  String coreSleepWaveValley(String time) {
    return 'Ένα απλό ξυπνητήρι στις $time θα έπεφτε σε βαθιά κοιλάδα.';
  }

  @override
  String coreSleepWaveWaits(String time) {
    return 'Από τις $time και μετά, περιμένει την πιο ελαφριά σου στιγμή.';
  }

  @override
  String get coreSleepWaveEarly =>
      'Λίγο νωρίτερα, σε ελαφρύ ύπνο: καλύτερο πρωινό, όχι χαμένος ύπνος.';

  @override
  String get coreSleepWaveWhatIf => 'ΚΑΙ ΑΝ';

  @override
  String coreSleepWavePlain(String time) {
    return 'Απλό ξυπνητήρι στις $time: βαρύ ξύπνημα';
  }

  @override
  String get coreSleepWavePlainAlarm => 'απλό ξυπνητήρι';

  @override
  String coreSleepWaveWakeBy(String time) {
    return 'Ξύπνημα έως τις $time';
  }

  @override
  String get coreSleepWaveLight => 'ελαφρύς';

  @override
  String get coreSleepWaveDeep => 'βαθύς';

  @override
  String get coreSleepWaveCycle => 'περίπου 90 λεπ.';

  @override
  String get coreTourPhoneRests =>
      'Το κινητό σου ακουμπά στο στρώμα, δίπλα στο μαξιλάρι.';

  @override
  String get coreTourFeelsBreathing =>
      'Νιώθει τη σταθερή αναπνοή σου και τις μικρές κινήσεις.';

  @override
  String get coreTourBecomeStages =>
      'Γίνονται τα στάδια του ύπνου σου: ελαφρύς, βαθύς, εγρήγορση.';

  @override
  String get coreTourMicrophone => 'Το μικρόφωνο ακούει κι αυτό τη νύχτα.';

  @override
  String get coreTourSoundsKinds =>
      'Ροχαλητό, ένας βήχας, λίγα λόγια στον ύπνο σου.';

  @override
  String get coreTourEachLands =>
      'Το καθένα μπαίνει στη νύχτα σου, στην ώρα του.';

  @override
  String get coreTourBreathing => 'Αναπνοή, κίνηση';

  @override
  String get coreTourStages => 'Στάδια';

  @override
  String get coreTapToSkip => 'Πάτησε για παράλειψη';

  @override
  String get coreTourNightTitle => 'Παρασκευή βράδυ';

  @override
  String get coreTourScoreWord => 'Καλή';

  @override
  String get coreTourSource => 'Κινητό · εκτιμώμενα στάδια';

  @override
  String get coreTourHowWeMeasure => 'Πώς μετράμε';

  @override
  String coreTourInBed(String duration) {
    return '$duration στο κρεβάτι';
  }

  @override
  String coreClips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count κλιπ',
      one: '1 κλιπ',
    );
    return '$_temp0';
  }

  @override
  String get coreTourTimeAsleep => 'Χρόνος ύπνου';

  @override
  String get coreTourFellAsleepIn => 'Αποκοιμήθηκες σε';

  @override
  String get coreTourEfficiency => 'Αποδοτικότητα';

  @override
  String get coreTourWokeUp => 'Ξύπνησες';

  @override
  String coreTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count φορές',
      one: '1 φορά',
    );
    return '$_temp0';
  }

  @override
  String get coreSkip => 'Παράλειψη';

  @override
  String get coreAllSounds => 'Όλοι οι ήχοι';

  @override
  String get coreOrbCloseLevel => 'Κλείσιμο έντασης';

  @override
  String get coreOrbSetLevel => 'Ρύθμιση έντασης';

  @override
  String coreOrbDownloading(String name) {
    return '$name, λήψη';
  }

  @override
  String coreOrbInMix(String name) {
    return '$name, στη μίξη σου';
  }

  @override
  String coreOrbNotInMix(String name) {
    return '$name, εκτός μίξης';
  }

  @override
  String coreOrbVolume(String name) {
    return 'Ένταση: $name';
  }

  @override
  String get coreHowOften => 'Πόσο συχνά';

  @override
  String coreHowOftenOf(int n, int count) {
    return 'Πόσο συχνά, $n από $count';
  }

  @override
  String get feedbackTitle => 'Βοήθεια και σχόλια';

  @override
  String get feedbackMessage => 'Μήνυμα';

  @override
  String get feedbackMessageHint => 'Πες μας τι συνέβη ή τι θα ήθελες…';

  @override
  String get feedbackEmail => 'Email για την απάντησή μας';

  @override
  String get feedbackNote =>
      'Προσθέτουμε την έκδοση της εφαρμογής, τη συσκευή και το ID του λογαριασμού σου για να βοηθήσουμε πιο γρήγορα.';

  @override
  String get feedbackSend => 'Αποστολή';

  @override
  String get feedbackSent => 'Ευχαριστούμε! Το μήνυμά σου στάλθηκε.';

  @override
  String get feedbackFailed =>
      'Δεν ήταν δυνατή η αποστολή του μηνύματός σου. Δοκίμασε ξανά.';

  @override
  String get feedbackOffline => 'Δεν υπάρχει σύνδεση στο διαδίκτυο';

  @override
  String get feedbackEmptyMessage => 'Γράψε πρώτα ένα μήνυμα';

  @override
  String get feedbackBadEmail => 'Γράψε ένα έγκυρο email ή άφησέ το κενό';

  @override
  String get feedbackEmailHint => 'you@example.com';

  @override
  String formatMinutes(int minutes) {
    return '$minutes λεπ.';
  }

  @override
  String formatHours(int hours) {
    return '$hours ώρ.';
  }

  @override
  String formatHoursMinutes(int hours, int minutes) {
    return '$hours ώρ. $minutes λεπ.';
  }

  @override
  String get gateUpdateRequiredTitle => 'Ώρα για ενημέρωση';

  @override
  String get gateUpdateRequiredMessage =>
      'Αυτή η έκδοση του GoodNight δεν υποστηρίζεται πια. Ενημέρωσέ το για να συνεχίσεις να καταγράφεις τις νύχτες σου.';

  @override
  String get gateUpdate => 'Ενημέρωση';

  @override
  String get gateMaintenanceTitle => 'Σε συντήρηση';

  @override
  String get gateMaintenanceMessage =>
      'Κάνουμε κάποιες βελτιώσεις. Δοκίμασε ξανά σε λίγο.';

  @override
  String get gateTryAgain => 'Δοκίμασε ξανά';

  @override
  String get gateChecking => 'Έλεγχος';

  @override
  String get gateUpdateAvailableTitle => 'Μια νέα έκδοση είναι έτοιμη';

  @override
  String get gateUpdateAvailableMessage =>
      'Ενημέρωσε το GoodNight για τις τελευταίες διορθώσεις και βελτιώσεις.';

  @override
  String get gateLater => 'Αργότερα';

  @override
  String get hapticsNotSaved =>
      'Δεν ήταν δυνατή η αποθήκευση της απτικής απόκρισης.';

  @override
  String get hapticsTitle => 'Απτική απόκριση';

  @override
  String get hapticsSubtitle => 'Ελαφριές δονήσεις σε βασικές στιγμές';

  @override
  String healthNotReached(String source) {
    return 'Δεν ήταν δυνατή η σύνδεση με $source.';
  }

  @override
  String get healthRowSubtitle => 'Νύχτες από το ρολόι σου';

  @override
  String get healthNotInstalled => 'Δεν είναι εγκατεστημένο';

  @override
  String get healthOff => 'Ανενεργό';

  @override
  String get healthNoData => 'Κανένα δεδομένο ακόμη';

  @override
  String get healthReading => 'Ανάγνωση';

  @override
  String get healthOpenHealthApp => 'Άνοιγμα της εφαρμογής Υγεία';

  @override
  String get healthOpenHealthConnect => 'Άνοιγμα του Health Connect';

  @override
  String get healthReadsSleep => 'Ύπνος και στάδιά του';

  @override
  String get healthReadsHeart => 'Καρδιακός ρυθμός και HRV';

  @override
  String get healthReadsBreathing => 'Ρυθμός αναπνοής και οξυγόνο αίματος';

  @override
  String get healthReadsTemperature => 'Θερμοκρασία καρπού';

  @override
  String get healthReadsActivity => 'Βήματα και προπονήσεις';

  @override
  String get healthOnlyReadsHealth =>
      'Το GoodNight μόνο διαβάζει. Δεν γράφει ποτέ στην εφαρμογή Υγεία.';

  @override
  String get healthOnlyReadsHealthConnect =>
      'Το GoodNight μόνο διαβάζει. Δεν γράφει ποτέ στο Health Connect.';

  @override
  String get healthConnectNotInstalled =>
      'Το Health Connect δεν υπάρχει ακόμη σε αυτό το κινητό.';

  @override
  String get healthGetHealthConnect => 'Λήψη του Health Connect';

  @override
  String get healthNothingFromHealth =>
      'Δεν έχει έρθει τίποτα από την εφαρμογή Υγεία ακόμη.';

  @override
  String get healthNothingFromHealthConnect =>
      'Δεν έχει έρθει τίποτα από το Health Connect ακόμη.';

  @override
  String get healthNoDataIos =>
      'Το iOS δεν λέει στις εφαρμογές τι επέτρεψες. Αν επέτρεψες τον ύπνο, η επόμενη νύχτα του ρολογιού σου εμφανίζεται εδώ το πρωί. Αν δεν έρθει τίποτα, ενεργοποίησε το GoodNight στην εφαρμογή Υγεία.';

  @override
  String get healthNoDataAndroid =>
      'Αν η εφαρμογή του ρολογιού σου γράφει τον ύπνο στο Health Connect, η επόμενη νύχτα του εμφανίζεται εδώ το πρωί.';

  @override
  String get healthOffMessage =>
      'Οι νύχτες από το ρολόι σου έρχονται κάθε πρωί με τα στάδιά τους και μαζί τους:';

  @override
  String healthConnect(String source) {
    return 'Σύνδεση με $source';
  }

  @override
  String get healthIosAsksNext => 'Στη συνέχεια ρωτά το iOS.';

  @override
  String get healthHealthConnectAsksNext =>
      'Στη συνέχεια ρωτά το Health Connect.';

  @override
  String healthLastNight(String source) {
    return 'Χθες βράδυ από $source.';
  }

  @override
  String healthLastNightReadAt(String source, String time) {
    return 'Χθες βράδυ από $source, διαβάστηκε στις $time.';
  }

  @override
  String get insightsTitle => 'Αναλύσεις';

  @override
  String get insightsFailedTitle => 'Δεν ήταν δυνατό το άνοιγμα των νυχτών σου';

  @override
  String get insightsFailedMessage => 'Κάτι πήγε στραβά σε αυτό το κινητό.';

  @override
  String get insightsTryAgain => 'Δοκίμασε ξανά';

  @override
  String get insightsWeek => 'Εβδομάδα';

  @override
  String get insightsMonth => 'Μήνας';

  @override
  String get insightsPreviousWeek => 'Προηγούμενη εβδομάδα';

  @override
  String get insightsPreviousMonth => 'Προηγούμενος μήνας';

  @override
  String get insightsNextWeek => 'Επόμενη εβδομάδα';

  @override
  String get insightsNextMonth => 'Επόμενος μήνας';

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
      other: '$count νύχτες',
      one: '1 νύχτα',
    );
    return '$_temp0';
  }

  @override
  String insightsPeriodNightsAgainst(int count, String period) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count νύχτες',
      one: '1 νύχτα',
    );
    return '$_temp0 · έναντι $period';
  }

  @override
  String insightsNightsToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ακόμη τρεις νύχτες',
      two: 'Ακόμη δύο νύχτες',
      one: 'Ακόμη μία νύχτα',
    );
    return '$_temp0';
  }

  @override
  String insightsFewNightsWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Μόνο $count νύχτες αυτή την εβδομάδα',
      one: 'Μόνο 1 νύχτα αυτή την εβδομάδα',
      zero: 'Καμία νύχτα αυτή την εβδομάδα',
    );
    return '$_temp0';
  }

  @override
  String insightsFewNightsMonth(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Μόνο $count νύχτες αυτόν τον μήνα',
      one: 'Μόνο 1 νύχτα αυτόν τον μήνα',
      zero: 'Καμία νύχτα αυτόν τον μήνα',
    );
    return '$_temp0';
  }

  @override
  String get insightsFirstWeekMessage =>
      'Η πρώτη σου εβδομάδα εμφανίζεται εδώ μετά από τρεις νύχτες.';

  @override
  String get insightsFirstMonthMessage =>
      'Ο πρώτος σου μήνας εμφανίζεται εδώ μετά από τρεις νύχτες.';

  @override
  String get insightsWeekNeedsNights =>
      'Μια εβδομάδα χρειάζεται τρεις νύχτες για να εμφανιστεί.';

  @override
  String get insightsMonthNeedsNights =>
      'Ένας μήνας χρειάζεται τρεις νύχτες για να εμφανιστεί.';

  @override
  String get insightsScore => 'Βαθμολογία';

  @override
  String get insightsAverage => 'μέσος όρος';

  @override
  String get insightsTimeAsleep => 'Χρόνος ύπνου';

  @override
  String get insightsScoreSemantic => 'Βαθμολογία ανά νύχτα';

  @override
  String insightsScoreSemanticAverage(int average) {
    return 'Βαθμολογία ανά νύχτα, μέσος όρος $average';
  }

  @override
  String get insightsTimeAsleepSemantic =>
      'Χρόνος ύπνου ανά νύχτα σε σχέση με τον στόχο σου';

  @override
  String get insightsScoreSameWeek => 'Ίδια με την προηγούμενη εβδομάδα';

  @override
  String get insightsScoreSameMonth => 'Ίδια με τον προηγούμενο μήνα';

  @override
  String insightsScoreChangeWeek(String change) {
    return '$change σε σχέση με την προηγούμενη εβδομάδα';
  }

  @override
  String insightsScoreChangeMonth(String change) {
    return '$change σε σχέση με τον προηγούμενο μήνα';
  }

  @override
  String get insightsGoalExact => 'ακριβώς ο στόχος σου';

  @override
  String insightsGoalUnder(String distance, String goal) {
    return '$distance κάτω από τον στόχο των $goal';
  }

  @override
  String insightsGoalOver(String distance, String goal) {
    return '$distance πάνω από τον στόχο των $goal';
  }

  @override
  String insightsGoalReached(int reached, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count νύχτες',
      one: '1 νύχτα',
    );
    return 'Ο στόχος σου επιτεύχθηκε σε $reached από $_temp0.';
  }

  @override
  String get insightsBedAndWake => 'Ύπνος και ξύπνημα';

  @override
  String insightsTargets(String bed, String wake) {
    return 'στόχοι $bed – $wake';
  }

  @override
  String insightsClockRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get insightsOnAverage => 'κατά μέσο όρο';

  @override
  String insightsBedWakeSemantic(String bed, String wake) {
    return 'Ώρες ύπνου και ξυπνήματος ανά νύχτα, κατά μέσο όρο $bed έως $wake';
  }

  @override
  String get insightsSunTitle => 'Ύπνος, ξύπνημα και ήλιος';

  @override
  String insightsDaylightLength(String length) {
    return 'Φως ημέρας $length';
  }

  @override
  String insightsSunSemantic(String sunset, String sunrise) {
    return 'Ώρες ύπνου και ξυπνήματος ανά νύχτα σε σχέση με το φως της ημέρας, δύση $sunset, ανατολή $sunrise';
  }

  @override
  String get insightsAsleep => 'Ύπνος';

  @override
  String get insightsDaylight => 'Φως ημέρας';

  @override
  String get insightsWakeAroundSunrise => 'Ξυπνάς γύρω στην ανατολή.';

  @override
  String insightsWakeBeforeSunrise(String duration) {
    return 'Ξυπνάς περίπου $duration πριν από την ανατολή.';
  }

  @override
  String insightsWakeAfterSunrise(String duration) {
    return 'Ξυπνάς περίπου $duration μετά την ανατολή.';
  }

  @override
  String insightsDaysAsLong(String day) {
    return 'Οι μέρες είναι τόσο μεγάλες όσο στις $day.';
  }

  @override
  String insightsDaysShorter(String duration, String day) {
    return 'Οι μέρες είναι $duration μικρότερες από ό,τι στις $day.';
  }

  @override
  String insightsDaysLonger(String duration, String day) {
    return 'Οι μέρες είναι $duration μεγαλύτερες από ό,τι στις $day.';
  }

  @override
  String insightsDayInYear(String day, int year) {
    return '$day $year';
  }

  @override
  String get insightsRegularity => 'Τακτικότητα';

  @override
  String get insightsBedSpread => 'Διακύμανση ώρας ύπνου';

  @override
  String get insightsWakeSpread => 'Διακύμανση ώρας ξυπνήματος';

  @override
  String insightsSpreadValue(String duration) {
    return '± $duration';
  }

  @override
  String get insightsSpreadSame => 'Ίδια σταθερότητα με πριν';

  @override
  String insightsSpreadSteadier(String duration) {
    return '$duration πιο σταθερά';
  }

  @override
  String insightsSpreadLessSteady(String duration) {
    return '$duration λιγότερο σταθερά';
  }

  @override
  String get insightsSpreadNote =>
      'Πόσο απέχει μια νύχτα από τη μέση ώρα σου, σε μια συνηθισμένη νύχτα.';

  @override
  String get insightsStages => 'Στάδια';

  @override
  String insightsStagesNote(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count νύχτες',
      one: '1 νύχτα',
    );
    return '$_temp0 · μέση νύχτα';
  }

  @override
  String get insightsSleepDebt => 'Χρέος ύπνου';

  @override
  String get insightsDebtLastDays => 'τελευταίες 14 ημέρες';

  @override
  String get insightsDebtOverLastDays => 'τις τελευταίες 14 ημέρες';

  @override
  String get insightsDebtOverTheseDays => 'σε αυτές τις 14 ημέρες';

  @override
  String insightsDebtSemanticLastDays(String debt) {
    return 'Χρέος ύπνου τις τελευταίες 14 ημέρες: $debt';
  }

  @override
  String insightsDebtSemanticPeriod(String period, String debt) {
    return 'Χρέος ύπνου για το διάστημα $period: $debt';
  }

  @override
  String insightsDebtNote(String goal) {
    return 'Κάθε νύχτα κάτω από $goal το αυξάνει, κάθε νύχτα πάνω από τον στόχο ξεπληρώνει λίγο.';
  }

  @override
  String get insightsFactors => 'Παράγοντες';

  @override
  String get insightsLast90Days => 'τελευταίες 90 ημέρες';

  @override
  String get insightsFactorsWaiting =>
      'Ένας παράγοντας εμφανίζεται όταν έχει 5 νύχτες με αυτόν και 5 χωρίς, μέσα στις τελευταίες 90 ημέρες.';

  @override
  String get insightsFactorsIntro =>
      'Οι νύχτες σου με τον καθένα, σε σύγκριση με τις νύχτες χωρίς αυτόν. Όχι αιτία, μόνο ό,τι συνέβη.';

  @override
  String get insightsFactorBarsScore =>
      'Μπάρες: η βαθμολογία σε εκείνες τις νύχτες, έναντι των νυχτών χωρίς. Πάτησε μία για να τη διαβάσεις.';

  @override
  String get insightsFactorBarsTimeAsleep =>
      'Μπάρες: τα λεπτά ύπνου σε εκείνες τις νύχτες, έναντι των νυχτών χωρίς. Πάτησε μία για να τη διαβάσεις.';

  @override
  String get insightsFactorActiveDay => 'Δραστήρια μέρα';

  @override
  String get insightsFactorWorkout => 'Προπόνηση';

  @override
  String get insightsFactorLateWorkout => 'Προπόνηση αργά';

  @override
  String get insightsTagCaffeineLate => 'Καφεΐνη αργά';

  @override
  String get insightsTagAlcohol => 'Αλκοόλ';

  @override
  String get insightsTagLateMeal => 'Γεύμα αργά';

  @override
  String get insightsTagExercise => 'Άσκηση';

  @override
  String get insightsTagStress => 'Άγχος';

  @override
  String get insightsTagScreenInBed => 'Οθόνη στο κρεβάτι';

  @override
  String get insightsTagNap => 'Υπνάκος';

  @override
  String get insightsTagUnwell => 'Αδιαθεσία';

  @override
  String get insightsTagInSentenceCaffeineLate => 'καφεΐνη αργά';

  @override
  String get insightsTagInSentenceAlcohol => 'αλκοόλ';

  @override
  String get insightsTagInSentenceLateMeal => 'γεύμα αργά';

  @override
  String get insightsTagInSentenceExercise => 'άσκηση';

  @override
  String get insightsTagInSentenceStress => 'άγχος';

  @override
  String get insightsTagInSentenceScreenInBed => 'οθόνη στο κρεβάτι';

  @override
  String get insightsTagInSentenceNap => 'υπνάκος';

  @override
  String get insightsTagInSentenceUnwell => 'αδιαθεσία';

  @override
  String get insightsNightsWithCaffeineLate => 'με καφεΐνη αργά';

  @override
  String get insightsNightsWithAlcohol => 'με αλκοόλ';

  @override
  String get insightsNightsWithLateMeal => 'με γεύμα αργά';

  @override
  String get insightsNightsWithExercise => 'με άσκηση';

  @override
  String get insightsNightsWithStress => 'με άγχος';

  @override
  String get insightsNightsWithScreenInBed => 'με οθόνη στο κρεβάτι';

  @override
  String get insightsNightsAfterNap => 'μετά από υπνάκο';

  @override
  String get insightsNightsWhenUnwell => 'όταν ένιωθες αδιαθεσία';

  @override
  String get insightsNightsAfterActiveDay => 'μετά από δραστήρια μέρα';

  @override
  String get insightsNightsAfterWorkout => 'μετά από προπόνηση';

  @override
  String get insightsNightsAfterLateWorkout => 'μετά από προπόνηση αργά';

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
      other: 'Τις $count νύχτες',
      one: 'Τη μία νύχτα',
    );
    String _temp1 = intl.Intl.selectLogic(score, {
      'lower': 'η βαθμολογία σου ήταν χαμηλότερη κατά $points',
      'higher': 'η βαθμολογία σου ήταν υψηλότερη κατά $points',
      'other': 'η βαθμολογία σου ήταν ίδια',
    });
    String _temp2 = intl.Intl.selectLogic(slept, {
      'less': 'κοιμήθηκες $duration λιγότερο',
      'more': 'κοιμήθηκες $duration περισσότερο',
      'other': 'κοιμήθηκες το ίδιο',
    });
    return '$_temp0 $nights, $_temp1 και $_temp2.';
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
      other: 'Τις $count νύχτες',
      one: 'Τη μία νύχτα',
    );
    String _temp1 = intl.Intl.selectLogic(score, {
      'lower': 'η βαθμολογία σου ήταν χαμηλότερη κατά $points',
      'higher': 'η βαθμολογία σου ήταν υψηλότερη κατά $points',
      'other': 'η βαθμολογία σου ήταν ίδια',
    });
    String _temp2 = intl.Intl.selectLogic(slept, {
      'less': 'κοιμήθηκες $duration λιγότερο',
      'more': 'κοιμήθηκες $duration περισσότερο',
      'other': 'κοιμήθηκες το ίδιο',
    });
    return 'Από $source. $_temp0 $nights, $_temp1 και $_temp2.';
  }

  @override
  String insightsFactorProgressWith(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total νύχτες',
      one: '1 νύχτα',
    );
    return '$count από $_temp0 με';
  }

  @override
  String insightsFactorProgressWithout(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total νύχτες',
      one: '1 νύχτα',
    );
    return '$count από $_temp0 χωρίς';
  }

  @override
  String insightsGatheringOne(String first) {
    return '$first: μαζεύονται ακόμη νύχτες.';
  }

  @override
  String insightsGatheringTwo(String first, String second) {
    return '$first και $second: μαζεύονται ακόμη νύχτες.';
  }

  @override
  String insightsGatheringMore(String first, String second, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ακόμη ετικέτες',
      one: '1 ακόμη ετικέτα',
    );
    return '$first, $second και $_temp0: μαζεύονται ακόμη νύχτες.';
  }

  @override
  String get journalTitle => 'Ημερολόγιο';

  @override
  String get journalAddNight => 'Προσθήκη νύχτας';

  @override
  String get journalDeleteFailed =>
      'Δεν ήταν δυνατή η διαγραφή της νύχτας. Δοκίμασε ξανά.';

  @override
  String get journalLoadFailedTitle =>
      'Δεν ήταν δυνατό το άνοιγμα των νυχτών σου';

  @override
  String get journalLoadFailedMessage => 'Κάτι πήγε στραβά σε αυτό το κινητό.';

  @override
  String get journalTryAgain => 'Δοκίμασε ξανά';

  @override
  String get journalEmptyTitle => 'Καμία νύχτα ακόμη';

  @override
  String get journalEmptyMessage =>
      'Οι νύχτες σου θα μαζεύονται εδώ, μία κάθε πρωί.';

  @override
  String journalMonthAverages(int score, String duration) {
    return 'Μ.Ο. $score · $duration';
  }

  @override
  String get journalDelete => 'Διαγραφή';

  @override
  String get journalManual => 'Χειροκίνητη';

  @override
  String get journalEditNight => 'Επεξεργασία νύχτας';

  @override
  String get journalAddNightMessage =>
      'Οι ώρες ύπνου και ξυπνήματος δίνουν μερική βαθμολογία.';

  @override
  String get journalEditNightMessage =>
      'Προστέθηκε από εσένα · μερική βαθμολογία';

  @override
  String get journalSave => 'Αποθήκευση';

  @override
  String get journalDeleteNight => 'Διαγραφή νύχτας';

  @override
  String get journalWakeNotAfterBed =>
      'Η ώρα ξυπνήματος πρέπει να είναι μετά την ώρα ύπνου';

  @override
  String journalTooLong(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Μια νύχτα διαρκεί το πολύ $hours ώρες',
      one: 'Μια νύχτα διαρκεί το πολύ 1 ώρα',
    );
    return '$_temp0';
  }

  @override
  String get journalInFuture => 'Αυτή η νύχτα δεν έχει τελειώσει ακόμη';

  @override
  String get journalWokeUpOn => 'Ημέρα ξυπνήματος';

  @override
  String journalDayTaken(String day) {
    return 'Υπάρχει ήδη νύχτα για $day';
  }

  @override
  String get journalOpenIt => 'Άνοιγμα';

  @override
  String get journalBedTime => 'Ώρα ύπνου';

  @override
  String get journalWakeTime => 'Ώρα ξυπνήματος';

  @override
  String journalInBed(String duration) {
    return '$duration στο κρεβάτι';
  }

  @override
  String get journalSaveFailed =>
      'Δεν ήταν δυνατή η αποθήκευση της νύχτας. Δοκίμασε ξανά.';

  @override
  String get journalWokeUpOnMessage =>
      'Η νύχτα ανήκει στην ημέρα που ξύπνησες.';

  @override
  String get journalDone => 'Τέλος';

  @override
  String get journalToday => 'Σήμερα';

  @override
  String get journalYesterday => 'Χθες';

  @override
  String get languageTitle => 'Γλώσσα';

  @override
  String get languagePhone => 'Γλώσσα κινητού';

  @override
  String languagePhoneNow(String language) {
    return 'Γλώσσα κινητού ($language)';
  }

  @override
  String get languageSaveFailed => 'Δεν ήταν δυνατή η αποθήκευση της γλώσσας.';

  @override
  String get nightTagCaffeineLate => 'Καφεΐνη αργά';

  @override
  String get nightTagAlcohol => 'Αλκοόλ';

  @override
  String get nightTagLateMeal => 'Γεύμα αργά';

  @override
  String get nightTagExercise => 'Άσκηση';

  @override
  String get nightTagStress => 'Άγχος';

  @override
  String get nightTagScreenInBed => 'Οθόνη στο κρεβάτι';

  @override
  String get nightTagNap => 'Υπνάκος';

  @override
  String get nightTagUnwell => 'Αδιαθεσία';

  @override
  String get nightTargetsReadFailed =>
      'Δεν ήταν δυνατή η ανάγνωση των στόχων ύπνου σου.';

  @override
  String get nightTargetsSaveFailed =>
      'Δεν ήταν δυνατή η αποθήκευση των στόχων ύπνου σου.';

  @override
  String get nightSettingsSection => 'Ύπνος';

  @override
  String get nightSleepGoal => 'Στόχος ύπνου';

  @override
  String get nightWakeUpBy => 'Ξύπνημα έως';

  @override
  String nightWakeOutOfRange(String earliest, String latest) {
    return 'Η ώρα ξυπνήματος πρέπει να είναι μεταξύ $earliest και $latest.';
  }

  @override
  String nightGoalTooLong(String longest) {
    return 'Μέχρι $longest μπορεί να είναι ο στόχος ύπνου.';
  }

  @override
  String get nightBed => 'Ώρα ύπνου';

  @override
  String get nightBedSubtitle => 'Από τον στόχο σου και το έξυπνο παράθυρο';

  @override
  String get nightSave => 'Αποθήκευση';

  @override
  String nightActivityWakeUpBy(String time) {
    return 'Ξύπνημα έως τις $time';
  }

  @override
  String nightActivitySmartFrom(String time) {
    return 'Έξυπνο από τις $time';
  }

  @override
  String get nightActivitySnoozed => 'Σε αναβολή';

  @override
  String nightActivityRingsAgainAt(String time) {
    return 'Χτυπά ξανά στις $time';
  }

  @override
  String get nightActivityGoodMorning => 'Καλημέρα';

  @override
  String nightActivityWakeUpByRangAt(String wake, String rang) {
    return 'Ξύπνημα έως τις $wake · χτύπησε στις $rang';
  }

  @override
  String get nightActivityTapToEnd => 'Πάτησε για να τελειώσει η νύχτα σου';

  @override
  String nightActivitySnooze(String duration) {
    return 'Αναβολή $duration';
  }

  @override
  String get nightActivityStop => 'Διακοπή';

  @override
  String get onboardingContinue => 'Συνέχεια';

  @override
  String get onboardingNotNow => 'Όχι τώρα';

  @override
  String get onboardingTryAgain => 'Δοκίμασε ξανά';

  @override
  String get onboardingSave => 'Αποθήκευση';

  @override
  String get onboardingBack => 'Πίσω';

  @override
  String get onboardingHaveAccount => 'Έχω ήδη λογαριασμό';

  @override
  String onboardingSystemAsksNext(String system) {
    return 'Στη συνέχεια ρωτά το $system.';
  }

  @override
  String get onboardingStoreAppleHealth => 'Apple Health';

  @override
  String get onboardingStoreHealthApp => 'Υγεία';

  @override
  String get onboardingStoreHealthConnect => 'Health Connect';

  @override
  String get onboardingFinishSignInFailed =>
      'Δεν ήταν δυνατή η ολοκλήρωση της σύνδεσης.';

  @override
  String get onboardingWelcomeTitle => 'Ο ύπνος σου, μετρημένος απαλά';

  @override
  String get onboardingWelcomeBody =>
      'Ο Puff θα μάθει τις νύχτες σου μαζί σου. Λίγες ερωτήσεις και ξεκινάς απόψε.';

  @override
  String get onboardingWelcomeStart => 'Ας ξεκινήσουμε';

  @override
  String get onboardingReasonsTitle => 'Τι σε φέρνει εδώ;';

  @override
  String get onboardingReasonsSubtitle =>
      'Διάλεξε όσα ταιριάζουν. Το πλάνο σου διαμορφώνεται γύρω από αυτά.';

  @override
  String get onboardingReasonFallingAsleep => 'Να αποκοιμιέμαι εύκολα';

  @override
  String get onboardingReasonSleepingThrough => 'Ύπνος χωρίς διακοπές';

  @override
  String get onboardingReasonWakingRested => 'Ξεκούραστο ξύπνημα';

  @override
  String get onboardingReasonUnderstandingSleep => 'Να καταλάβω τον ύπνο μου';

  @override
  String get onboardingReasonSnoring => 'Ροχαλητό';

  @override
  String get onboardingFactorsTitle => 'Τι επηρεάζει τον ύπνο σου;';

  @override
  String get onboardingFactorsSubtitle =>
      'Διάλεξε όσα ισχύουν. Από εδώ ξεκινούν οι συμβουλές σου και ό,τι προσέχει ο Puff.';

  @override
  String get onboardingFactorStress => 'Άγχος';

  @override
  String get onboardingFactorSnoring => 'Ροχαλητό';

  @override
  String get onboardingFactorLateScreens => 'Οθόνες αργά';

  @override
  String get onboardingFactorIrregularSchedule => 'Ακανόνιστο πρόγραμμα';

  @override
  String get onboardingFactorRacingThoughts => 'Ασταμάτητες σκέψεις';

  @override
  String get onboardingFactorTemperature => 'Θερμοκρασία';

  @override
  String get onboardingFactorPartner => 'Σύντροφος';

  @override
  String get onboardingFactorChildren => 'Παιδιά';

  @override
  String get onboardingFactorPet => 'Κατοικίδιο';

  @override
  String get onboardingFactorNoise => 'Θόρυβος';

  @override
  String get onboardingFactorBathroomBreaks => 'Τουαλέτα τη νύχτα';

  @override
  String get onboardingFactorCaffeine => 'Καφεΐνη';

  @override
  String get onboardingFactorAlcohol => 'Αλκοόλ';

  @override
  String get onboardingSexTitle => 'Ποιο είναι το φύλο σου;';

  @override
  String get onboardingSexSubtitle =>
      'Ο ύπνος αλλάζει με διαφορετικούς τρόπους στη διάρκεια της ζωής. Αυτό απλώς προσαρμόζει τις αναλύσεις σου.';

  @override
  String get onboardingSexFemale => 'Γυναίκα';

  @override
  String get onboardingSexMale => 'Άντρας';

  @override
  String get onboardingSexNotSaid => 'Προτιμώ να μην πω';

  @override
  String get onboardingAgeTitle => 'Πόσο χρονών είσαι;';

  @override
  String get onboardingAgeSubtitle =>
      'Ο ύπνος που χρειάζεσαι αλλάζει με την ηλικία.';

  @override
  String onboardingAgeUnit(int age) {
    String _temp0 = intl.Intl.pluralLogic(
      age,
      locale: localeName,
      other: 'έτη',
      one: 'έτος',
    );
    return '$_temp0';
  }

  @override
  String get onboardingAgeNotSaid => 'Προτιμώ να μην πω';

  @override
  String get onboardingConsentTitle => 'Τα δεδομένα ύπνου σου';

  @override
  String get onboardingConsentProcessTitle => 'Τι επεξεργαζόμαστε';

  @override
  String onboardingConsentProcessBody(String store) {
    return 'Πώς κινείσαι και πώς ακούγεται το δωμάτιό σου τη νύχτα, τις απαντήσεις σου και, αν το επιτρέψεις, δεδομένα από την εφαρμογή $store.';
  }

  @override
  String get onboardingConsentWhereTitle => 'Πού πηγαίνουν';

  @override
  String get onboardingConsentWhereBody =>
      'Κάθε νύχτα αποθηκεύεται ως αντίγραφο ασφαλείας στον λογαριασμό σου και βοηθά στην εκπαίδευση του μοντέλου ύπνου του GoodNight. Στην εκπαίδευση πηγαίνουν και σύντομες ηχογραφήσεις των ήχων της νύχτας, ακόμη κι αν απενεργοποιήσεις την «Αποθήκευση κλιπ», και τεχνικές σημειώσεις, όπως πότε ήταν ανοιχτή η εφαρμογή ή έπαιξε ήχο, διακοπές όπως οι κλήσεις και η ένταση ήχου του κινητού σου.';

  @override
  String get onboardingConsentAnalyticsTitle =>
      'Στατιστικά χρήσης και αναφορές σφαλμάτων ενεργά';

  @override
  String onboardingConsentAnalyticsBody(String store) {
    return 'Συνδέονται με ένα τυχαίο ID, όχι με το όνομά σου. Συμφωνώντας, προστίθενται και τα αποτελέσματα των νυχτών που μετρά το κινητό σου και η προέλευση κάθε νύχτας, ποτέ τιμές από την εφαρμογή $store ή ηχογραφήσεις. Μπορείς να τα απενεργοποιήσεις στις Ρυθμίσεις.';
  }

  @override
  String get onboardingConsentAgree => 'Συμφωνώ και συνεχίζω';

  @override
  String get onboardingConsentPolicy => 'Διάβασε την πολιτική απορρήτου';

  @override
  String get onboardingConsentReadOn => 'Συνέχισε την ανάγνωση';

  @override
  String get onboardingConsentNotReady =>
      'Όχι ακόμη; Οι απαντήσεις σου μένουν σε αυτό το κινητό μέχρι να συμφωνήσεις.';

  @override
  String get onboardingConsentFailed =>
      'Δεν ήταν δυνατή η αποθήκευση της συγκατάθεσής σου. Δοκίμασε ξανά.';

  @override
  String get onboardingHealthPastTitle => 'Οι προηγούμενες νύχτες σου';

  @override
  String onboardingHealthPastBody(String store) {
    return 'Το GoodNight διαβάζει τις νύχτες που έχει ήδη η εφαρμογή $store, ώστε το πλάνο σου να ξεκινά από αυτές.';
  }

  @override
  String get onboardingHealthStagesTitle => 'Στάδια από το ρολόι σου';

  @override
  String get onboardingHealthStagesBodyApple =>
      'Φόρεσε ένα Apple Watch στο κρεβάτι και θα προστεθούν τα στάδια και ο καρδιακός ρυθμός του.';

  @override
  String get onboardingHealthStagesBodyAndroid =>
      'Φόρεσε ένα ρολόι ή βραχιόλι στο κρεβάτι και θα προστεθούν τα στάδια και ο καρδιακός ρυθμός του.';

  @override
  String get onboardingHealthReadOnlyTitle => 'Μόνο ανάγνωση';

  @override
  String get onboardingHealthReadOnlyBody =>
      'Δεν έχεις ρολόι; Το GoodNight λειτουργεί και χωρίς.';

  @override
  String onboardingHealthAllow(String store) {
    return 'Άδεια για $store';
  }

  @override
  String get onboardingSleepSoFarTitle => 'Ο ύπνος σου μέχρι τώρα';

  @override
  String onboardingSleepSoFarSubtitle(String store) {
    return 'Από την εφαρμογή $store. Πάτησε μια ώρα για να την αλλάξεις.';
  }

  @override
  String get onboardingSleepSoFarConfirm => 'Φαίνεται σωστό';

  @override
  String get onboardingUsualSleepTitle => 'Πότε κοιμάσαι συνήθως;';

  @override
  String get onboardingUsualSleepSubtitle =>
      'Μπορείς να τις αλλάξεις όποτε θέλεις.';

  @override
  String onboardingNoHistory(String store) {
    return 'Δεν υπάρχει ακόμη ιστορικό ύπνου στην εφαρμογή $store, οπότε ξεκίνα από τις συνηθισμένες ώρες σου.';
  }

  @override
  String get onboardingBedTime => 'Ώρα ύπνου';

  @override
  String get onboardingWakeTime => 'Ώρα ξυπνήματος';

  @override
  String onboardingGoalLine(String goal) {
    return '$goal ύπνου · ο στόχος σου';
  }

  @override
  String get onboardingGoalNote => 'Μπορείς να τον αλλάξεις στις Ρυθμίσεις.';

  @override
  String onboardingHealthNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Οι τελευταίες $count νύχτες σου',
      one: 'Η τελευταία σου νύχτα',
    );
    return '$_temp0';
  }

  @override
  String onboardingHealthSource(String store, String source) {
    return '$store · $source';
  }

  @override
  String get onboardingInBedOnAverage => 'στο κρεβάτι κατά μέσο όρο';

  @override
  String get onboardingUsualBedTime => 'Συνήθης ώρα ύπνου';

  @override
  String get onboardingUsualWakeTime => 'Συνήθης ώρα ξυπνήματος';

  @override
  String onboardingChartNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Τελευταίες $count νύχτες',
      one: 'Χθες βράδυ',
    );
    return '$_temp0';
  }

  @override
  String onboardingChartSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ώρες ύπνου και ξυπνήματος των τελευταίων $count νυχτών',
      one: 'Ώρες ύπνου και ξυπνήματος της τελευταίας νύχτας',
    );
    return '$_temp0';
  }

  @override
  String onboardingHealthSays(String time) {
    return 'Τα δεδομένα υγείας λένε $time. Διάλεξε ό,τι ισχύει.';
  }

  @override
  String onboardingTimeSemantics(String label, String time) {
    return '$label, $time';
  }

  @override
  String get onboardingWatchTitle => 'Φοράς ρολόι στο κρεβάτι;';

  @override
  String onboardingWatchSubtitle(String store) {
    return 'Το GoodNight το διαβάζει από την εφαρμογή $store.';
  }

  @override
  String get onboardingWatchPhoneOnly => 'Όχι, μόνο το κινητό μου';

  @override
  String get onboardingWatchApple => 'Apple Watch';

  @override
  String get onboardingWatchOther => 'Άλλο ρολόι ή βραχιόλι';

  @override
  String get onboardingWatchAny => 'Ρολόι ή βραχιόλι';

  @override
  String get onboardingWatchNote =>
      'Με ρολόι, τα στάδια έρχονται από αυτό και οι ήχοι από το κινητό.';

  @override
  String get onboardingTourMorningTitle => 'Κάθε πρωί, μια γρήγορη επανάληψη';

  @override
  String get onboardingTourMorningBody =>
      'Η νύχτα σου ξαναπαίζει σε λίγα δευτερόλεπτα και μετά εμφανίζεται η αναφορά.';

  @override
  String get onboardingListeningFailed =>
      'Δεν ήταν δυνατό να ακούσουμε το δωμάτιό σου.';

  @override
  String get onboardingListeningTitle => 'Ας ακούσουμε το δωμάτιό σου';

  @override
  String get onboardingListeningTryIt =>
      'Δοκίμασέ το τώρα: πες κάτι ή χτύπησε παλαμάκια. Δες την ένδειξη να ανεβαίνει.';

  @override
  String get onboardingListeningAllow => 'Επίτρεψε το μικρόφωνο';

  @override
  String get onboardingListeningRefusedTitle =>
      'Ο Puff δεν ακούει το δωμάτιό σου';

  @override
  String get onboardingListeningRefusedBody =>
      'Χωρίς το μικρόφωνο το κινητό δεν μπορεί να ακούσει τις νύχτες σου. Μπορείς να το επιτρέψεις αργότερα στις Ρυθμίσεις.';

  @override
  String get onboardingListeningPrompt => 'Βήξε, μίλησε ή κάνε έναν θόρυβο.';

  @override
  String get onboardingRoomLevelUnknown => 'Άγνωστη στάθμη δωματίου';

  @override
  String onboardingRoomLevel(int level) {
    String _temp0 = intl.Intl.pluralLogic(
      level,
      locale: localeName,
      other: 'Στάθμη δωματίου $level ντεσιμπέλ',
      one: 'Στάθμη δωματίου 1 ντεσιμπέλ',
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
  String get onboardingOpenSettings => 'Άνοιγμα Ρυθμίσεων';

  @override
  String onboardingRoomRests(int level) {
    return 'Στην ησυχία, το δωμάτιό σου είναι στα $level dB';
  }

  @override
  String get onboardingRoomRestsNote =>
      'Τη νύχτα ο Puff σημειώνει ό,τι ξεπερνά αυτό το επίπεδο.';

  @override
  String get onboardingAlarmSaveFailed =>
      'Δεν ήταν δυνατή η αποθήκευση του ξυπνητηριού σου.';

  @override
  String get onboardingWakeUpBy => 'Ξύπνημα έως';

  @override
  String onboardingWakeUpBySemantics(String time) {
    return 'Ξύπνημα έως τις $time';
  }

  @override
  String get onboardingWindowOff => 'Όχι';

  @override
  String onboardingAlarmAtWake(String wake) {
    return 'Στις $wake, ακόμη και σε βαθύ ύπνο.';
  }

  @override
  String onboardingAlarmBetween(String from, String wake) {
    return 'Μεταξύ $from και $wake, στην πιο ελαφριά σου στιγμή.';
  }

  @override
  String onboardingBedStays(String bed, String goal) {
    return 'Για στόχο $goal, η ώρα ύπνου μένει στις $bed.';
  }

  @override
  String onboardingBedMoves(String bed, String goal) {
    return 'Η ώρα ύπνου πάει στις $bed, ώστε να έχεις και πάλι $goal ύπνου.';
  }

  @override
  String onboardingNeverAfter(String wake) {
    return 'Ποτέ μετά τις $wake.';
  }

  @override
  String get onboardingSetAlarm => 'Ορισμός ξυπνητηριού';

  @override
  String get onboardingWakeSheetMessage =>
      'Το έξυπνο ξύπνημα μπορεί να χτυπήσει νωρίτερα, ποτέ αργότερα.';

  @override
  String onboardingWakeOutOfRange(String earliest, String latest) {
    return 'Η ώρα ξυπνήματος πρέπει να είναι μεταξύ $earliest και $latest.';
  }

  @override
  String onboardingBedOutOfRange(String earliest, String latest) {
    return 'Η ώρα ύπνου πρέπει να είναι μεταξύ $earliest και $latest.';
  }

  @override
  String get onboardingFirstMixTitle => 'Αυτό έπαιζε μέχρι τώρα.';

  @override
  String get onboardingFirstMixBody =>
      'Κάν\' το δικό σου: σύρε έναν ήχο μέσα ή έξω, πάτησέ τον για να ρυθμίσεις την ένταση. Το ακούς αμέσως και αποθηκεύεται ως η πρώτη σου μίξη.';

  @override
  String get onboardingNudgeOff => 'Υπενθύμιση ύπνου ανενεργή';

  @override
  String get onboardingNudgeTitle => 'Μια υπενθύμιση πριν τον ύπνο';

  @override
  String onboardingNudgeNoteTitle(String time) {
    return 'Ένα διακριτικό σημείωμα στις $time';
  }

  @override
  String onboardingNudgeLeadHalfHour(String bed) {
    return 'Μισή ώρα πριν από την ώρα ύπνου σου, στις $bed.';
  }

  @override
  String onboardingNudgeLeadHour(String bed) {
    return 'Μία ώρα πριν από την ώρα ύπνου σου, στις $bed.';
  }

  @override
  String onboardingNudgeLeadMinutes(int minutes, String bed) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes λεπτά πριν από την ώρα ύπνου σου, στις $bed.',
      one: '1 λεπτό πριν από την ώρα ύπνου σου, στις $bed.',
    );
    return '$_temp0';
  }

  @override
  String get onboardingNudgeOnlyTitle => 'Μόνο αυτή';

  @override
  String get onboardingNudgeOnlyBody =>
      'Χωρίς νέα και χωρίς προσφορές. Μόνο η υπενθύμιση που ορίζεις.';

  @override
  String get onboardingNudgeChangeTitle => 'Στο χέρι σου';

  @override
  String get onboardingNudgeChangeBody =>
      'Άλλαξέ την ή απενεργοποίησέ την όποτε θέλεις στις Ρυθμίσεις.';

  @override
  String get onboardingNudgeAllow => 'Επίτρεψε τις ειδοποιήσεις';

  @override
  String get onboardingNudgeDeclined =>
      'Καμία υπενθύμιση προς το παρόν. Ενεργοποίησέ την όποτε θέλεις στις Ρυθμίσεις › Ειδοποιήσεις.';

  @override
  String get onboardingNudgeOffTitle => 'Οι ειδοποιήσεις είναι ανενεργές';

  @override
  String onboardingNudgeOffBody(String system, String time) {
    return 'Τις απενεργοποίησες στο βήμα του ξυπνητηριού. Ενεργοποίησέ τες στις Ρυθμίσεις του $system και η υπενθύμιση θα έρχεται στις $time.';
  }

  @override
  String get onboardingNudgeTurnOn => 'Ενεργοποίηση';

  @override
  String get onboardingLocationRealTitle => 'Ο πραγματικός ουρανός';

  @override
  String get onboardingLocationRealBody =>
      'Η αποψινή σκηνή σκοτεινιάζει με τη δική σου δύση και ξυπνά με τη δική σου ανατολή.';

  @override
  String get onboardingLocationMorningTitle => 'Πρωινό φως';

  @override
  String get onboardingLocationMorningBody =>
      'Κάθε πρωί σού λέει πότε βγαίνει ο ήλιος, για να πιάσεις νωρίς φως ημέρας.';

  @override
  String get onboardingLocationSeasonsTitle => 'Οι εποχές σου';

  @override
  String get onboardingLocationSeasonsBody =>
      'Οι «Αναλύσεις» βάζουν τη διάρκεια της μέρας σου δίπλα στον ύπνο σου.';

  @override
  String get onboardingLocationFromZone => 'Από τη ζώνη ώρας σου';

  @override
  String get onboardingLocationTitle => 'Ο δικός σου ουρανός';

  @override
  String get onboardingLocationAllow => 'Επίτρεψε την τοποθεσία';

  @override
  String onboardingLocationPrivacy(String system) {
    return 'Μόνο κατά προσέγγιση πού βρίσκεσαι, και μένει σε αυτό το κινητό. Στη συνέχεια ρωτά το $system.';
  }

  @override
  String get onboardingLocationRefused =>
      'Κανένα πρόβλημα. Οι Ρυθμίσεις › Ώρες ηλίου μπορούν να χρησιμοποιήσουν την τοποθεσία σου αργότερα.';

  @override
  String onboardingLocationRefusedCity(String city) {
    return 'Κανένα πρόβλημα. Η ανατολή και η δύση θα υπολογίζονται από τη ζώνη ώρας σου, $city. Οι Ρυθμίσεις › Ώρες ηλίου μπορούν να χρησιμοποιήσουν την τοποθεσία σου αργότερα.';
  }

  @override
  String onboardingLocationSkyLabel(String month, String dayLength) {
    return '$month · $dayLength';
  }

  @override
  String get onboardingBuildingTitle => 'Φτιάχνουμε το πλάνο σου';

  @override
  String get onboardingBuildingBody => 'Από τις απαντήσεις σου, βήμα βήμα.';

  @override
  String get onboardingSeeMyPlan => 'Το πλάνο μου';

  @override
  String onboardingPlanTargets(String wake, String goal) {
    return 'Ξύπνημα $wake, $goal ύπνου';
  }

  @override
  String onboardingPlanTargetsResult(String bed, String lightsOut) {
    return 'ύπνος στις $bed, φώτα σβηστά έως τις $lightsOut';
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
      other: '$count ακόμη',
      one: '1 ακόμη',
    );
    return '$first, $second, $third και $_temp0';
  }

  @override
  String onboardingPlanConcernsResult(int count, String countWord) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'η αναφορά σου παρακολουθεί και τα $countWord',
      two: 'η αναφορά σου παρακολουθεί και τα δύο',
      one: 'η αναφορά σου το παρακολουθεί',
    );
    return '$_temp0';
  }

  @override
  String onboardingPlanCountWord(String count) {
    String _temp0 = intl.Intl.selectLogic(count, {
      '3': 'τρία',
      '4': 'τέσσερα',
      '5': 'πέντε',
      '6': 'έξι',
      '7': 'επτά',
      '8': 'οκτώ',
      '9': 'εννέα',
      '10': 'δέκα',
      'other': '$count',
    });
    return '$_temp0';
  }

  @override
  String onboardingPlanRoomResult(int level) {
    return 'Ο Puff σημειώνει ήχους πάνω από $level dB';
  }

  @override
  String onboardingPlanWatch(int count, String source) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$source, τελευταίες $count νύχτες',
      one: '$source, χθες βράδυ',
    );
    return '$_temp0';
  }

  @override
  String onboardingPlanWatchAverage(String asleep) {
    return '$asleep κατά μέσο όρο';
  }

  @override
  String onboardingPlanWatchAverageGain(String asleep, String gain) {
    return '$asleep κατά μέσο όρο · $gain ακόμη για τον στόχο';
  }

  @override
  String onboardingPlanSunrise(String time) {
    return 'Ανατολή $time εκεί που βρίσκεσαι';
  }

  @override
  String onboardingPlanSmartWindow(String from, String wake) {
    return 'έξυπνο παράθυρο $from – $wake';
  }

  @override
  String onboardingPlanWakeAt(String wake) {
    return 'ξύπνημα στις $wake';
  }

  @override
  String get onboardingConcernFallingAsleep => 'δύσκολη αποκοίμηση';

  @override
  String get onboardingConcernWakingAtNight => 'ξύπνημα τη νύχτα';

  @override
  String get onboardingConcernWakingTired => 'κουρασμένο ξύπνημα';

  @override
  String get onboardingConcernSnoring => 'ροχαλητό';

  @override
  String get onboardingConcernUnderstandingSleep => 'κατανόηση του ύπνου σου';

  @override
  String get onboardingConcernStress => 'άγχος';

  @override
  String get onboardingConcernLateScreens => 'οθόνες αργά';

  @override
  String get onboardingConcernIrregularSchedule => 'ακανόνιστο πρόγραμμα';

  @override
  String get onboardingConcernRacingThoughts => 'ασταμάτητες σκέψεις';

  @override
  String get onboardingConcernTemperature => 'θερμοκρασία δωματίου';

  @override
  String get onboardingConcernPartner => 'σύντροφος';

  @override
  String get onboardingConcernChildren => 'παιδιά';

  @override
  String get onboardingConcernPet => 'κατοικίδιο';

  @override
  String get onboardingConcernNoise => 'θόρυβος';

  @override
  String get onboardingConcernBathroomBreaks => 'τουαλέτα τη νύχτα';

  @override
  String get onboardingConcernCaffeine => 'καφεΐνη αργά';

  @override
  String get onboardingConcernAlcohol => 'αλκοόλ';

  @override
  String get onboardingSummaryChapter => 'ΚΕΦΑΛΑΙΟ 3 · ΤΟ ΠΛΑΝΟ ΣΟΥ';

  @override
  String get onboardingSummaryTitle => 'Το πλάνο σου';

  @override
  String onboardingSummaryReminder(String time) {
    return 'Υπενθύμιση ύπνου στις $time';
  }

  @override
  String get onboardingStagesApple => 'Στάδια από το Apple Watch σου';

  @override
  String get onboardingStagesWatch => 'Στάδια από το ρολόι σου';

  @override
  String get onboardingSoundsPhone => 'Ήχοι από το κινητό';

  @override
  String get onboardingMovementPhone => 'Κίνηση από το κινητό στο στρώμα';

  @override
  String get onboardingJournalNights => 'Νύχτες που προσθέτεις στο Ημερολόγιο';

  @override
  String get onboardingJournalMicOff =>
      'Το μικρόφωνο είναι ανενεργό, οπότε το κινητό δεν μετρά';

  @override
  String get onboardingEveryNight => 'Κάθε νύχτα';

  @override
  String onboardingGoalPerNight(String goal) {
    return '$goal τη νύχτα';
  }

  @override
  String onboardingSmartFrom(String time) {
    return 'Έξυπνο από τις $time';
  }

  @override
  String get onboardingSignInFailed => 'Δεν ήταν δυνατή η σύνδεση.';

  @override
  String get onboardingSignInTitle => 'Κράτα τις νύχτες σου';

  @override
  String get onboardingSignInBody =>
      'Οι νύχτες και η συνδρομή σου μένουν στον λογαριασμό σου, σε αυτό το κινητό και στο επόμενο.';

  @override
  String get onboardingSignInApple => 'Σύνδεση με Apple';

  @override
  String get onboardingSignInGoogle => 'Συνέχεια με Google';

  @override
  String get onboardingSignInEmail => 'Συνέχεια με email';

  @override
  String get onboardingSoundsGathering => 'Συλλέγουμε τους ήχους της νύχτας';

  @override
  String get onboardingSoundsOfflineTitle => 'Οι ήχοι χρειάζονται σύνδεση';

  @override
  String get onboardingSoundsFailedTitle =>
      'Δεν ήταν δυνατή η φόρτωση των ήχων';

  @override
  String get onboardingSoundsOfflineBody =>
      'Το GoodNight κατεβάζει τους ήχους της νύχτας μία φορά. Μετά παίζουν χωρίς σύνδεση.';

  @override
  String get onboardingSoundsFailedBody =>
      'Το GoodNight θα ξαναδοκιμάσει μόνο του σε λίγο.';

  @override
  String onboardingTrialTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Οι πρώτες σου $count νύχτες είναι δωρεάν',
      one: 'Η πρώτη σου νύχτα είναι δωρεάν',
    );
    return '$_temp0';
  }

  @override
  String get onboardingTrialTonight => 'Απόψε';

  @override
  String onboardingTrialNight(int night) {
    return 'Νύχτα $night';
  }

  @override
  String get onboardingTrialOpensTitle => 'Απόψε: όλα ανοίγουν';

  @override
  String get onboardingTrialOpensLine => 'Σήμερα δεν πληρώνεις τίποτα.';

  @override
  String onboardingTrialReminderTitle(int night) {
    return 'Νύχτα $night: σου το θυμίζουμε';
  }

  @override
  String get onboardingTrialReminderLine =>
      'Ένα μήνυμα δύο μέρες πριν από τη λήξη.';

  @override
  String get onboardingTrialCheckDate =>
      'Έλεγξε την ημερομηνία στις Ρυθμίσεις.';

  @override
  String onboardingTrialPlanTitle(int night) {
    return 'Μετά τη νύχτα $night: ξεκινά το πρόγραμμά σου';
  }

  @override
  String get onboardingTrialPlanLine =>
      'Ακύρωσε όποτε θες πριν από αυτό και δεν χρεώνεται τίποτα.';

  @override
  String onboardingTrialTryFor(String price) {
    return 'Δοκίμασε με $price';
  }

  @override
  String onboardingTrialNightsLabel(int count, int reminder) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count δωρεάν νύχτες από απόψε, με υπενθύμιση τη νύχτα $reminder.',
      one: '1 δωρεάν νύχτα από απόψε, με υπενθύμιση τη νύχτα $reminder.',
    );
    return '$_temp0';
  }

  @override
  String onboardingTrialNightsLabelNoReminder(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count δωρεάν νύχτες από απόψε.',
      one: '1 δωρεάν νύχτα από απόψε.',
    );
    return '$_temp0';
  }

  @override
  String get reminderChannelName => 'Υπενθύμιση ύπνου';

  @override
  String get reminderChannelDescription =>
      'Ένα σημείωμα πριν από την ώρα ύπνου που έχεις ορίσει.';

  @override
  String get reminderNotificationTitle => 'Ώρα να χαλαρώσεις';

  @override
  String reminderNotificationBody(String time, String goal) {
    return 'Με ύπνο στις $time πετυχαίνεις τον στόχο των $goal ύπνου.';
  }

  @override
  String get reminderUnreadable =>
      'Δεν ήταν δυνατή η ανάγνωση της υπενθύμισης ύπνου. Εμφανίζεται η προεπιλογή.';

  @override
  String get reminderNotSaved =>
      'Δεν ήταν δυνατή η αποθήκευση της υπενθύμισης ύπνου.';

  @override
  String get reminderSection => 'Ειδοποιήσεις';

  @override
  String get reminderTitle => 'Υπενθύμιση ύπνου';

  @override
  String get reminderOff => 'Ανενεργή';

  @override
  String get reminderNotificationsOff =>
      'Οι ειδοποιήσεις είναι ανενεργές: η υπενθύμιση δεν μπορεί να εμφανιστεί.';

  @override
  String reminderSheetMessage(String time) {
    return 'Πριν από τον ύπνο στις $time, με βάση την ώρα ξυπνήματος και τον στόχο ύπνου σου.';
  }

  @override
  String reminderAt(String time) {
    return 'Στις $time';
  }

  @override
  String get reminderRemindMe => 'Υπενθύμιση';

  @override
  String reminderLeadBefore(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes λεπτά πριν',
      one: '1 λεπτό πριν',
    );
    return '$_temp0';
  }

  @override
  String get reminderRefusedTitle => 'Οι ειδοποιήσεις είναι ανενεργές';

  @override
  String reminderRefusedMessage(String system) {
    return 'Η υπενθύμισή σου είναι ενεργή, αλλά το $system δεν θα την εμφανίσει μέχρι να επιτρέψεις τις ειδοποιήσεις.';
  }

  @override
  String get reminderTurnOn => 'Ενεργοποίηση';

  @override
  String get reminderNotNow => 'Όχι τώρα';

  @override
  String get reviewTitle => 'Σου αρέσει το GoodNight;';

  @override
  String get reviewMessage => 'Η απάντησή σου μας βοηθά να βελτιωθούμε.';

  @override
  String get reviewYes => 'Ναι!';

  @override
  String get reviewNo => 'Όχι ιδιαίτερα';

  @override
  String get reviewClose => 'Κλείσιμο';

  @override
  String get reviewThanksTitle => 'Ευχαριστούμε που μας το είπες';

  @override
  String get reviewThanksMessage =>
      'Πες μας τι να βελτιώσουμε και θα το εξετάσουμε.';

  @override
  String get reviewWriteToUs => 'Γράψε μας';

  @override
  String get soundsSettingsUnreadable =>
      'Δεν ήταν δυνατή η ανάγνωση της ρύθμισης «Αποθήκευση κλιπ». Εμφανίζεται η προεπιλογή.';

  @override
  String get soundsSettingsNotSaved =>
      'Δεν ήταν δυνατή η αποθήκευση της ρύθμισης «Αποθήκευση κλιπ».';

  @override
  String get soundsSettingsSection => 'Ήχοι της νύχτας';

  @override
  String get soundsSaveClips => 'Αποθήκευση κλιπ';

  @override
  String get soundsSaveClipsSubtitle =>
      'Σε κάθε περίπτωση, οι ήχοι καταγράφονται και οι ηχογραφήσεις στέλνονται για την εκπαίδευση του GoodNight';

  @override
  String get soundsQuestionsTitle => 'Βοήθησε τον Puff να μάθει';

  @override
  String soundsQuestionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Τρεις ήχοι για τους οποίους δεν ήμασταν σίγουροι.',
      two: 'Δύο ήχοι για τους οποίους δεν ήμασταν σίγουροι.',
      one: 'Ένας ήχος για τον οποίο δεν ήμασταν σίγουροι.',
    );
    return '$_temp0';
  }

  @override
  String get soundsStopClip => 'Διακοπή κλιπ';

  @override
  String get soundsPlayClip => 'Αναπαραγωγή κλιπ';

  @override
  String get soundsQuestionsThanks =>
      'Ευχαριστούμε! Αυτό βοηθά τον Puff να μάθει.';

  @override
  String get soundsYes => 'Ναι';

  @override
  String get soundsNo => 'Όχι';

  @override
  String get soundsWhatWasIt => 'Τι ήταν;';

  @override
  String get soundsSomethingElse => 'Κάτι άλλο';

  @override
  String get soundsAskSnoring => 'Ήταν ροχαλητό;';

  @override
  String get soundsAskCough => 'Ήταν βήχας;';

  @override
  String get soundsAskSpeech => 'Ήταν ομιλία;';

  @override
  String get soundsAskNoise => 'Ήταν δυνατός θόρυβος;';

  @override
  String get soundsKindSnoring => 'Ροχαλητό';

  @override
  String get soundsKindCough => 'Βήχας';

  @override
  String get soundsKindSpeech => 'Ομιλία';

  @override
  String get soundsKindNoise => 'Δυνατός θόρυβος';

  @override
  String soundsSeconds(int seconds) {
    return '$seconds δ.';
  }

  @override
  String soundsGroupLine(String kind, String amount) {
    return '$kind · $amount';
  }

  @override
  String soundsGroupLineUnknown(String kind, String amount) {
    return '$kind · $amount · άγνωστο είδος';
  }

  @override
  String get soundsChipAll => 'Όλοι';

  @override
  String get soundsChipNoise => 'Θόρυβος';

  @override
  String get soundsNoClipsSnoring => 'Δεν έμειναν κλιπ ροχαλητού.';

  @override
  String get soundsNoClipsCough => 'Δεν έμειναν κλιπ βήχα.';

  @override
  String get soundsNoClipsSpeech => 'Δεν έμειναν κλιπ ομιλίας.';

  @override
  String get soundsNoClipsNoise => 'Δεν έμειναν κλιπ δυνατού θορύβου.';

  @override
  String get soundsNoneSnoring => 'Δεν ακούστηκε ροχαλητό.';

  @override
  String get soundsNoneCough => 'Δεν ακούστηκε βήχας.';

  @override
  String get soundsNoneSpeech => 'Δεν ακούστηκε ομιλία.';

  @override
  String get soundsNoneNoise => 'Δεν ακούστηκαν δυνατοί θόρυβοι.';

  @override
  String soundsSpan(String from, String to) {
    return '$from–$to';
  }

  @override
  String get soundsPageTitle => 'Ήχοι της νύχτας';

  @override
  String get soundsDeleteFailed =>
      'Δεν ήταν δυνατή η διαγραφή του κλιπ. Δοκίμασε ξανά.';

  @override
  String get soundsNightGoneTitle => 'Αυτή η νύχτα δεν υπάρχει πια';

  @override
  String get soundsNightGoneMessage => 'Μπορεί να διαγράφηκε.';

  @override
  String get soundsBack => 'Πίσω';

  @override
  String get soundsNightFailedTitle => 'Δεν ήταν δυνατό το άνοιγμα της νύχτας';

  @override
  String get soundsNightFailedMessage => 'Γύρνα πίσω και δοκίμασε ξανά.';

  @override
  String soundsHeaderClips(String night, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$night · $count κλιπ',
      one: '$night · 1 κλιπ',
    );
    return '$_temp0';
  }

  @override
  String soundsHeaderSounds(String night, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$night · $count ήχοι',
      one: '$night · 1 ήχος',
    );
    return '$_temp0';
  }

  @override
  String get soundsClipsOff =>
      'Τα κλιπ είναι ανενεργά, οπότε αυτοί οι ήχοι δεν μπορούν να αναπαραχθούν.';

  @override
  String get soundsSettingsLink => 'Ρυθμίσεις';

  @override
  String soundsMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ακόμη $count ήχοι.',
      one: 'Ακόμη 1 ήχος.',
    );
    return '$_temp0';
  }

  @override
  String get soundsPlay => 'Αναπαραγωγή';

  @override
  String get soundsDelete => 'Διαγραφή';

  @override
  String soundsDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Διαγράφηκαν $count ήχοι',
      one: 'Το κλιπ διαγράφηκε',
    );
    return '$_temp0';
  }

  @override
  String get soundsUndo => 'Αναίρεση';

  @override
  String soundsClipPlace(String time, int index, int total) {
    return '$time · $index από $total';
  }

  @override
  String get soundsClipNotPlayed =>
      'Δεν ήταν δυνατή η αναπαραγωγή αυτού του κλιπ.';

  @override
  String soundsDeleteSounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Διαγραφή $count ήχων',
      one: 'Διαγραφή',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardTitle => 'Ήχοι';

  @override
  String soundsCardShaded(String spans) {
    return 'Σκιασμένα: έπαιζαν οι ήχοι σου, $spans.';
  }

  @override
  String soundsCardPlayedSpan(String from, String to) {
    return '$from – $to';
  }

  @override
  String get soundsCardAllNight =>
      'Οι ήχοι σου έπαιζαν όλη τη νύχτα, οπότε οι ήχοι της νύχτας δεν καταγράφηκαν.';

  @override
  String get soundsCardListen => 'Άκου τη νύχτα';

  @override
  String get soundsCardSee => 'Δες τους ήχους της νύχτας';

  @override
  String soundsCardClips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count κλιπ',
      one: '1 κλιπ',
    );
    return '$_temp0';
  }

  @override
  String soundsCardSounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ήχοι',
      one: '1 ήχος',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardNone => 'Κανένας';

  @override
  String get soundsCardWearable =>
      'Για να ακούγεται ροχαλητό και ομιλία, ξεκίνα τη νύχτα από το «Απόψε» με το κινητό στο κρεβάτι.';

  @override
  String get soundsCardQuiet =>
      'Ήσυχη νύχτα. Δεν ακούστηκε ροχαλητό, βήχας ή ομιλία.';

  @override
  String get soundsCardSnoring => 'Ροχαλητό';

  @override
  String soundsCardCoughs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Βήχες',
      one: 'Βήχας',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardTalking => 'Ομιλία';

  @override
  String soundsCardNoises(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Δυνατοί θόρυβοι',
      one: 'Δυνατός θόρυβος',
    );
    return '$_temp0';
  }

  @override
  String soundsCardCount(String value, String label) {
    return '$value $label';
  }

  @override
  String get soundsActivityPause => 'Παύση';

  @override
  String get soundsActivityPlay => 'Αναπαραγωγή';

  @override
  String get soundsActivityStop => 'Διακοπή';

  @override
  String get soundscapeMixSaved => 'Η μίξη αποθηκεύτηκε.';

  @override
  String get soundscapeMixNotSaved => 'Δεν ήταν δυνατή η αποθήκευση της μίξης.';

  @override
  String get soundscapeTryAgain => 'Δοκίμασε ξανά';

  @override
  String get soundscapeNotPlayed => 'Δεν ήταν δυνατή η αναπαραγωγή των ήχων.';

  @override
  String soundscapeNotDownloadedNamed(String name) {
    return 'Δεν ήταν δυνατή η λήψη: $name.';
  }

  @override
  String get soundscapeNotDownloaded => 'Δεν ήταν δυνατή η λήψη των ήχων.';

  @override
  String get soundscapeGettingSounds => 'Λήψη των ήχων';

  @override
  String get soundscapeStopSounds => 'Διακοπή ήχων';

  @override
  String get soundscapePlaySounds => 'Αναπαραγωγή ήχων';

  @override
  String get soundscapeSaveMix => 'Αποθήκευση μίξης';

  @override
  String get soundscapeAllNight => 'Όλη νύχτα';

  @override
  String get soundscapeTimerTitle => 'Διακοπή ήχων μετά από';

  @override
  String get soundscapeAllSoundsTitle => 'Όλοι οι ήχοι';

  @override
  String get soundscapeAllSoundsMessage =>
      'Πάτησε έναν ήχο για να τον προσθέσεις στη μίξη σου.';

  @override
  String get soundscapeMixFullLead => 'Η μίξη σου είναι γεμάτη.';

  @override
  String soundscapeMixFullMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Χωράει $count ήχους: βγάλε έναν από τον κύκλο για να προσθέσεις άλλον.',
    );
    return '$_temp0';
  }

  @override
  String soundscapeMinutesLeft(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Απομένουν $minutes λεπ.',
      one: 'Απομένει 1 λεπ.',
    );
    return '$_temp0';
  }

  @override
  String soundscapeControlLine(String title, String left) {
    return '$title · $left';
  }

  @override
  String soundscapeGetting(String title) {
    return 'Λήψη: $title';
  }

  @override
  String soundscapePause(String title) {
    return 'Παύση: $title';
  }

  @override
  String soundscapePlay(String title) {
    return 'Αναπαραγωγή: $title';
  }

  @override
  String get soundscapeCardTitle => 'Ήχοι';

  @override
  String soundscapeCardOn(String title, String timer) {
    return 'Ήχοι: $title, $timer';
  }

  @override
  String soundscapeCardOffLabel(String title) {
    return 'Ήχοι: $title, ανενεργοί';
  }

  @override
  String get soundscapeCardOff => 'Ανενεργοί';

  @override
  String get soundscapeCardAllNight =>
      'Οι ήχοι σου παίζουν όλη τη νύχτα, οπότε οι αποψινοί ήχοι δεν θα καταγραφούν.';

  @override
  String get soundscapePageFailedTitle => 'Δεν ήταν δυνατό το άνοιγμα των ήχων';

  @override
  String get soundscapePageFailedMessage =>
      'Κλείσε την εφαρμογή και άνοιξέ την ξανά.';

  @override
  String get soundscapePageLabel => 'ΗΧΟΙ';

  @override
  String get soundscapePlaybackChannel => 'Ήχοι';

  @override
  String get soundscapePlaybackTitle => 'Οι ήχοι σου παίζουν';

  @override
  String get soundscapeSaveMixTitle => 'Αποθήκευση μίξης';

  @override
  String get soundscapeSaveMixMessage => 'Δώσε ένα όνομα στη μίξη σου.';

  @override
  String get soundscapeRenameMixTitle => 'Μετονομασία μίξης';

  @override
  String get soundscapeRenameMixMessage =>
      'Δώσε ένα νέο όνομα σε αυτή τη μίξη.';

  @override
  String get soundscapeMixNameLabel => 'Όνομα';

  @override
  String get soundscapeMixNameSave => 'Αποθήκευση';

  @override
  String get soundscapeMixRename => 'Μετονομασία';

  @override
  String get soundscapeMixDelete => 'Διαγραφή';

  @override
  String get soundscapeMixDeleted => 'Η μίξη διαγράφηκε.';

  @override
  String get soundscapeUndo => 'Αναίρεση';

  @override
  String get soundscapeMixNotDeleted => 'Δεν ήταν δυνατή η διαγραφή της μίξης.';

  @override
  String soundscapeMixesFull(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Έχεις $count αποθηκευμένες μίξεις. Διάγραψε μία για να αποθηκεύσεις άλλη.',
      one:
          'Έχεις $count αποθηκευμένη μίξη. Διάγραψέ τη για να αποθηκεύσεις άλλη.',
    );
    return '$_temp0';
  }

  @override
  String get soundscapeMixOptionsHint => 'Μετονομασία ή διαγραφή';

  @override
  String get subscriptionPlanMonthly => 'Μηνιαία';

  @override
  String get subscriptionPlanYearly => 'Ετήσια';

  @override
  String get subscriptionPlanLifetime => 'Εφ\' όρου ζωής';

  @override
  String subscriptionPerMonth(String price) {
    return '$price/μήνα';
  }

  @override
  String subscriptionPerYear(String price) {
    return '$price/έτος';
  }

  @override
  String get subscriptionTitle => 'Απόκτησε το GoodNight';

  @override
  String get subscriptionTitleTrial => 'Δοκίμασε το GoodNight δωρεάν';

  @override
  String get subscriptionSubscribe => 'Συνδρομή';

  @override
  String subscriptionTryFor(String price) {
    return 'Δοκίμασε με $price';
  }

  @override
  String subscriptionTermsMonthly(String price) {
    return '$price. Ανανεώνεται κάθε μήνα μέχρι να ακυρωθεί.';
  }

  @override
  String subscriptionTermsYearly(String price) {
    return '$price. Ανανεώνεται κάθε χρόνο μέχρι να ακυρωθεί.';
  }

  @override
  String subscriptionTermsTrialMonthly(String trial, String price) {
    return '$trial δωρεάν, μετά $price. Ανανεώνεται κάθε μήνα μέχρι να ακυρωθεί.';
  }

  @override
  String subscriptionTermsTrialYearly(String trial, String price) {
    return '$trial δωρεάν, μετά $price. Ανανεώνεται κάθε χρόνο μέχρι να ακυρωθεί.';
  }

  @override
  String subscriptionDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ημέρες',
      one: '1 ημέρα',
    );
    return '$_temp0';
  }

  @override
  String subscriptionWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count εβδομάδες',
      one: '1 εβδομάδα',
    );
    return '$_temp0';
  }

  @override
  String subscriptionMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count μήνες',
      one: '1 μήνας',
    );
    return '$_temp0';
  }

  @override
  String subscriptionYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count έτη',
      one: '1 έτος',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTrialChip(String trial) {
    return '$trial δωρεάν';
  }

  @override
  String get subscriptionNoTrial => 'χωρίς δοκιμή';

  @override
  String get subscriptionToday => 'Σήμερα';

  @override
  String get subscriptionTodayFree => 'Πλήρης πρόσβαση, δωρεάν';

  @override
  String subscriptionDay(int day) {
    return 'Ημέρα $day';
  }

  @override
  String get subscriptionReminderLine => 'Σε ειδοποιούμε δύο μέρες πριν λήξει';

  @override
  String get subscriptionCheckDate => 'Έλεγξε την ημερομηνία στις Ρυθμίσεις';

  @override
  String subscriptionChargeLine(String price) {
    return 'Ξεκινά η χρέωση $price, εκτός αν ακυρώσεις';
  }

  @override
  String subscriptionTodayPaid(String price) {
    return '$price, πλήρης πρόσβαση';
  }

  @override
  String get subscriptionEveryMonth => 'Κάθε μήνα';

  @override
  String get subscriptionEveryYear => 'Κάθε χρόνο';

  @override
  String subscriptionRenewsLine(String price) {
    return 'Ανανέωση με $price, μέχρι να ακυρώσεις';
  }

  @override
  String subscriptionNothingBefore(int day) {
    return 'Ακύρωσε όποτε θέλεις. Καμία χρέωση πριν από την ημέρα $day.';
  }

  @override
  String get subscriptionCancelInSettings =>
      'Ακύρωσε όποτε θέλεις στις Ρυθμίσεις.';

  @override
  String subscriptionFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'δωρεάν δοκιμή $count ημερών',
      one: 'δωρεάν δοκιμή 1 ημέρας',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'δωρεάν δοκιμή $count εβδομάδων',
      one: 'δωρεάν δοκιμή 1 εβδομάδας',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'δωρεάν δοκιμή $count μηνών',
      one: 'δωρεάν δοκιμή 1 μήνα',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'δωρεάν δοκιμή $count ετών',
      one: 'δωρεάν δοκιμή 1 έτους',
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
    return 'Η $trial περιλαμβάνεται στη συνδρομή «$trialPlan». Η συνδρομή «$plan» ξεκινά σήμερα με $price.';
  }

  @override
  String subscriptionWinBackElsewhere(
    String trialPlan,
    String length,
    String plan,
    String price,
  ) {
    return '$length δωρεάν με τη συνδρομή «$trialPlan». Η συνδρομή «$plan» ξεκινά σήμερα με $price.';
  }

  @override
  String get subscriptionShieldTitle => 'Καμία χρέωση';

  @override
  String subscriptionShieldLine(int day) {
    return 'πριν από την ημέρα $day';
  }

  @override
  String get subscriptionShieldCancelTitle => 'Ακύρωση';

  @override
  String get subscriptionShieldCancelLine => 'οποιαδήποτε στιγμή';

  @override
  String subscriptionShieldRemind(int day, String price, int reminder) {
    return 'Δωρεάν έως την ημέρα $day, μετά $price, εκτός αν ακυρώσεις. Θα σου το θυμίσουμε την ημέρα $reminder.';
  }

  @override
  String subscriptionShieldCheckDate(int day, String price) {
    return 'Δωρεάν έως την ημέρα $day, μετά $price, εκτός αν ακυρώσεις. Έλεγξε την ημερομηνία στις Ρυθμίσεις.';
  }

  @override
  String subscriptionShieldFree(int day, String price) {
    return 'Δωρεάν έως την ημέρα $day, μετά $price, εκτός αν ακυρώσεις.';
  }

  @override
  String subscriptionShieldMonthly(String price) {
    return '$price σήμερα και μετά κάθε μήνα μέχρι να ακυρώσεις.';
  }

  @override
  String subscriptionShieldYearly(String price) {
    return '$price σήμερα και μετά κάθε χρόνο μέχρι να ακυρώσεις.';
  }

  @override
  String get subscriptionNothingToRestore =>
      'Δεν βρέθηκε συνδρομή για επαναφορά.';

  @override
  String get subscriptionNotEntitled =>
      'Η αγορά σου ολοκληρώθηκε, αλλά δεν είναι ακόμη ενεργή. Δοκίμασε «Επαναφορά».';

  @override
  String get subscriptionPending =>
      'Αναμονή έγκρισης. Το GoodNight θα ανοίξει μόλις εγκριθεί.';

  @override
  String get subscriptionOffline =>
      'Είσαι εκτός σύνδεσης. Συνδέσου και δοκίμασε ξανά.';

  @override
  String get subscriptionStoreUnavailable =>
      'Οι αγορές δεν είναι διαθέσιμες σε αυτή τη συσκευή.';

  @override
  String get subscriptionPlanUnavailable =>
      'Αυτή η συνδρομή δεν είναι διαθέσιμη αυτή τη στιγμή.';

  @override
  String get subscriptionAlreadyOwned =>
      'Έχεις ήδη αυτή τη συνδρομή. Δοκίμασε «Επαναφορά».';

  @override
  String get subscriptionFailed => 'Κάτι πήγε στραβά. Δοκίμασε ξανά.';

  @override
  String get subscriptionFinishFailed =>
      'Δεν ήταν δυνατή η ολοκλήρωση. Δοκίμασε ξανά.';

  @override
  String get subscriptionTryAgain => 'Δοκίμασε ξανά';

  @override
  String get subscriptionLastStep => 'Τελευταίο βήμα';

  @override
  String get subscriptionLoadFailedTitle =>
      'Δεν ήταν δυνατή η φόρτωση των συνδρομών';

  @override
  String get subscriptionLoadFailedMessage =>
      'Έλεγξε τη σύνδεσή σου και δοκίμασε ξανά.';

  @override
  String get subscriptionRestore => 'Επαναφορά';

  @override
  String get subscriptionRestoring => 'Επαναφορά…';

  @override
  String get subscriptionTerms => 'Όροι';

  @override
  String get subscriptionPrivacy => 'Απόρρητο';

  @override
  String get subscriptionReminderChannel => 'Υπενθύμιση δωρεάν περιόδου';

  @override
  String get subscriptionReminderChannelInfo =>
      'Ένα σημείωμα δύο μέρες πριν λήξει η δωρεάν περίοδός σου.';

  @override
  String get subscriptionReminderTitle =>
      'Η δωρεάν περίοδός σου λήγει σε δύο μέρες';

  @override
  String get subscriptionReminderBody =>
      'Δεν χρεώνεσαι τίποτα αν ακυρώσεις σήμερα.';

  @override
  String subscriptionRowTitle(String plan) {
    return 'GoodNight $plan';
  }

  @override
  String subscriptionEnds(String date) {
    return 'Λήγει στις $date';
  }

  @override
  String subscriptionFreeUntil(String date) {
    return 'Δωρεάν έως τις $date';
  }

  @override
  String subscriptionFreeUntilThen(String date, String price) {
    return 'Δωρεάν έως τις $date, μετά $price';
  }

  @override
  String subscriptionRenews(String date) {
    return 'Ανανεώνεται στις $date';
  }

  @override
  String subscriptionRenewsAt(String date, String price) {
    return 'Ανανεώνεται στις $date με $price';
  }

  @override
  String get subscriptionBillingIssue =>
      'Το κατάστημα δεν μπόρεσε να εισπράξει την τελευταία πληρωμή. Ενημέρωσέ την στη «Διαχείριση συνδρομής».';

  @override
  String get subscriptionManageFailed =>
      'Δεν ήταν δυνατό το άνοιγμα των συνδρομών του καταστήματος.';

  @override
  String get subscriptionSection => 'Συνδρομή';

  @override
  String get subscriptionManage => 'Διαχείριση συνδρομής';

  @override
  String get subscriptionDeleteTitle => 'Έχεις ενεργή συνδρομή';

  @override
  String get subscriptionDeleteMessage =>
      'Η διαγραφή του λογαριασμού σου δεν την ακυρώνει. Το κατάστημα συνεχίζει τις χρεώσεις μέχρι να την ακυρώσεις εκεί.';

  @override
  String get subscriptionDeleteContinue => 'Συνέχεια στη διαγραφή';

  @override
  String subscriptionStartFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ξεκίνα $count δωρεάν ημέρες',
      one: 'Ξεκίνα 1 δωρεάν ημέρα',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ξεκίνα $count δωρεάν εβδομάδες',
      one: 'Ξεκίνα 1 δωρεάν εβδομάδα',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ξεκίνα $count δωρεάν μήνες',
      one: 'Ξεκίνα 1 δωρεάν μήνα',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ξεκίνα $count δωρεάν έτη',
      one: 'Ξεκίνα 1 δωρεάν έτος',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Πλήρης πρόσβαση, δωρεάν για $count ημέρες',
      one: 'Πλήρης πρόσβαση, δωρεάν για μία ημέρα',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Πλήρης πρόσβαση, δωρεάν για $count εβδομάδες',
      one: 'Πλήρης πρόσβαση, δωρεάν για μία εβδομάδα',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Πλήρης πρόσβαση, δωρεάν για $count μήνες',
      one: 'Πλήρης πρόσβαση, δωρεάν για έναν μήνα',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Πλήρης πρόσβαση, δωρεάν για $count έτη',
      one: 'Πλήρης πρόσβαση, δωρεάν για ένα έτος',
    );
    return '$_temp0';
  }

  @override
  String subscriptionWinBackChip(String length) {
    return 'Καλώς ήρθες ξανά · $length δωρεάν';
  }

  @override
  String subscriptionNothingBeforeDate(String date) {
    return 'Καμία χρέωση πριν από τις $date, ακύρωσε όποτε θέλεις.';
  }

  @override
  String subscriptionShieldLineDate(String date) {
    return 'πριν από τις $date';
  }

  @override
  String subscriptionShieldRemindDate(
    String date,
    String price,
    String reminder,
  ) {
    return 'Θα σου το θυμίσουμε στις $reminder. Δωρεάν έως τις $date, μετά $price, εκτός αν ακυρώσεις.';
  }

  @override
  String subscriptionShieldCheckSettingsDate(String date, String price) {
    return 'Δωρεάν έως τις $date, μετά $price, εκτός αν ακυρώσεις. Έλεγξε την ημερομηνία στις Ρυθμίσεις.';
  }

  @override
  String subscriptionShieldFreeDate(String date, String price) {
    return 'Δωρεάν έως τις $date, μετά $price, εκτός αν ακυρώσεις.';
  }

  @override
  String sunUpSince(String time) {
    return 'Ο ήλιος έχει βγει από τις $time.';
  }

  @override
  String sunUpSinceAbout(String time) {
    return 'Ο ήλιος έχει βγει περίπου από τις $time.';
  }

  @override
  String sunSunriseAt(String time) {
    return 'Ανατολή στις $time.';
  }

  @override
  String sunSunriseAtAbout(String time) {
    return 'Ανατολή περίπου στις $time.';
  }

  @override
  String get sunDaylightNow =>
      'Δέκα λεπτά φως της ημέρας τώρα σε βοηθούν να κοιμηθείς απόψε.';

  @override
  String get sunDaylightSoon =>
      'Δέκα λεπτά φως της ημέρας λίγο μετά σε βοηθούν να κοιμηθείς απόψε.';

  @override
  String get sunSection => 'Ήλιος και ουρανός';

  @override
  String get sunEstimated => 'Οι ώρες του ήλιου είναι κατ\' εκτίμηση.';

  @override
  String get sunAllowLocationMessage =>
      'Επίτρεψε την τοποθεσία για τη δική σου ανατολή και δύση.';

  @override
  String get sunAllowLocation => 'Επίτρεψε την τοποθεσία';

  @override
  String get sunTimes => 'Ώρες ηλίου';

  @override
  String get sunNotKnownYet => 'Άγνωστες ακόμη';

  @override
  String get sunUpAllDay => 'Ήλιος όλη μέρα';

  @override
  String get sunDownAllDay => 'Χωρίς ήλιο όλη μέρα';

  @override
  String sunAllDayFromTimeZone(String times) {
    return '$times, από τη ζώνη ώρας σου';
  }

  @override
  String sunTimesFromTimeZone(String sunrise, String sunset) {
    return 'Περίπου $sunrise και $sunset, από τη ζώνη ώρας σου';
  }

  @override
  String get sunFromLocation => 'Από την τοποθεσία σου';

  @override
  String sunTimesValue(String sunrise, String sunset) {
    return '$sunrise · $sunset';
  }

  @override
  String get tonightGoodMorning => 'Καλημέρα';

  @override
  String get tonightGoodAfternoon => 'Καλό απόγευμα';

  @override
  String get tonightGoodEvening => 'Καλησπέρα';

  @override
  String get tonightCheckIn => 'Check-in';

  @override
  String get tonightSeeNight => 'Η νύχτα μου';

  @override
  String get tonightStartSleep => 'Έναρξη ύπνου';

  @override
  String tonightSourceAppleWatch(String source) {
    return 'Apple Watch · μέσω $source';
  }

  @override
  String tonightSourceWatch(String source) {
    return 'Το ρολόι σου · μέσω $source';
  }

  @override
  String get tonightTitle => 'Απόψε';

  @override
  String tonightLastNightScore(int score) {
    return 'Χθες βράδυ $score';
  }

  @override
  String get tonightAllowMicrophone => 'Επίτρεψε το μικρόφωνο';

  @override
  String tonightNoPhoneWatch(String link) {
    return 'Οι νύχτες σου έρχονται από το ρολόι σου. $link για να μετράς και με το κινητό.';
  }

  @override
  String tonightNoPhoneJournal(String link) {
    return 'Οι νύχτες σου έρχονται από το Ημερολόγιο. $link για να μετράς με το κινητό.';
  }

  @override
  String get tonightLastNight => 'Χθες βράδυ';

  @override
  String tonightTimeRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get tonightAsleep => 'ύπνος';

  @override
  String get tonightInBed => 'στο κρεβάτι';

  @override
  String get tonightToFallAsleep => 'για να αποκοιμηθείς';

  @override
  String get tonightEstimated => 'Εκτίμηση από το κινητό';

  @override
  String get tonightTargetsSaveFailed =>
      'Δεν ήταν δυνατή η αποθήκευση των στόχων ύπνου σου.';

  @override
  String get tonightBedSheetTitle => 'Ώρα ύπνου';

  @override
  String tonightBedOutOfRange(String earliest, String latest) {
    return 'Η ώρα ύπνου πρέπει να είναι μεταξύ $earliest και $latest.';
  }

  @override
  String get tonightSave => 'Αποθήκευση';

  @override
  String get trackedNightWakeUpBy => 'Ξύπνημα έως';

  @override
  String trackedNightWakeUpByTime(String time) {
    return 'Ξύπνημα έως τις $time';
  }

  @override
  String get trackedNightAlarmOff => 'Ανενεργό';

  @override
  String get trackedNightAlarmTonight => 'Ξυπνητήρι απόψε';

  @override
  String get trackedNightWindowOff => 'Όχι';

  @override
  String trackedNightAlarmTooLate(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Μπορεί να χτυπήσει το πολύ $hours ώρες αφού ξεκινήσεις.',
      one: 'Μπορεί να χτυπήσει το πολύ 1 ώρα αφού ξεκινήσεις.',
    );
    return '$_temp0';
  }

  @override
  String trackedNightSmartWindow(String from, String wake) {
    return 'Μεταξύ $from και $wake, στην πιο ελαφριά σου στιγμή.';
  }

  @override
  String get trackedNightAlarmNotificationsOff =>
      'Οι ειδοποιήσεις είναι ανενεργές: «Αναβολή» και «Διακοπή» μόνο μέσα στην εφαρμογή.';

  @override
  String get trackedNightNoAlarmTonight =>
      'Χωρίς ξυπνητήρι απόψε. Τελείωσε εσύ τη νύχτα το πρωί.';

  @override
  String get trackedNightWakeSheetMessage =>
      'Το έξυπνο ξύπνημα μπορεί να χτυπήσει νωρίτερα, ποτέ αργότερα.';

  @override
  String trackedNightWakeTooLate(int hours, String latest) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other:
          'Μπορεί να χτυπήσει το πολύ $hours ώρες αφού ξεκινήσεις. Τώρα, το αργότερο στις $latest.',
      one:
          'Μπορεί να χτυπήσει το πολύ 1 ώρα αφού ξεκινήσεις. Τώρα, το αργότερο στις $latest.',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightSave => 'Αποθήκευση';

  @override
  String get trackedNightCheckInOpenFailedTitle =>
      'Δεν ήταν δυνατό το άνοιγμα της νύχτας';

  @override
  String get trackedNightCheckInOpenFailedMessage =>
      'Γύρνα πίσω και δοκίμασε ξανά.';

  @override
  String get trackedNightBack => 'Πίσω';

  @override
  String get trackedNightFinishFailed =>
      'Δεν ήταν δυνατό το κλείσιμο της νύχτας. Δοκίμασε ξανά.';

  @override
  String get trackedNightFinishFailedLater =>
      'Δεν ήταν δυνατό το κλείσιμο της νύχτας. Δοκίμασε ξανά ή γύρνα πίσω: θα κλείσει την επόμενη φορά που θα ανοίξει το GoodNight.';

  @override
  String get trackedNightBackToTonight => 'Πίσω στο «Απόψε»';

  @override
  String get trackedNightGoodMorning => 'Καλημέρα';

  @override
  String get trackedNightHowDoYouFeel => 'Πώς νιώθεις;';

  @override
  String trackedNightCheckInNight(String night, String start, String end) {
    return '$night · $start – $end';
  }

  @override
  String get trackedNightNoteLabel => 'Σημείωση';

  @override
  String get trackedNightNoteHint => 'Κάτι για τη νύχτα; (προαιρετικό)';

  @override
  String get trackedNightSeeMyNight => 'Η νύχτα μου';

  @override
  String get trackedNightTagsTonight => 'Απόψε';

  @override
  String trackedNightTagsHealthSource(String store) {
    return 'Οι προπονήσεις και τα βήματα έρχονται από $store.';
  }

  @override
  String get trackedNightTagsTitle => 'Ετικέτες';

  @override
  String get trackedNightTagsEdit => 'Επεξεργασία';

  @override
  String get trackedNightTagsNone => 'Καμία ετικέτα για αυτή τη νύχτα.';

  @override
  String trackedNightWorkoutAt(String time) {
    return 'Προπόνηση $time';
  }

  @override
  String trackedNightWorkoutFrom(String time, String store) {
    return 'Η προπόνηση των $time ήρθε από $store.';
  }

  @override
  String get trackedNightDone => 'Τέλος';

  @override
  String get trackedNightDeleteFailed =>
      'Δεν ήταν δυνατή η διαγραφή της νύχτας. Δοκίμασε ξανά.';

  @override
  String get trackedNightAnswerSaveFailed =>
      'Δεν ήταν δυνατή η αποθήκευση της απάντησής σου. Δοκίμασε ξανά.';

  @override
  String get trackedNightTagsSaveFailed =>
      'Δεν ήταν δυνατή η αποθήκευση των ετικετών. Δοκίμασε ξανά.';

  @override
  String get trackedNightGoneTitle => 'Αυτή η νύχτα δεν υπάρχει πια';

  @override
  String get trackedNightGoneMessage => 'Μπορεί να διαγράφηκε.';

  @override
  String trackedNightStoppedPartial(String time) {
    return 'Σταμάτησε στις $time · μερική νύχτα';
  }

  @override
  String get trackedNightWhy => 'Γιατί';

  @override
  String get trackedNightSources => 'Πηγές';

  @override
  String get trackedNightHowWeMeasure => 'Πώς μετράμε';

  @override
  String trackedNightInterruptedBanner(String time) {
    return 'Το GoodNight σταμάτησε στις $time, οπότε το υπόλοιπο της νύχτας δεν μετρήθηκε. Αυτό είναι ό,τι κατέγραψε.';
  }

  @override
  String get trackedNightNoMovementTitle => 'Δεν εντοπίστηκε κίνηση';

  @override
  String get trackedNightNoMovementMessage =>
      'Απόψε, βάλε το κινητό στο στρώμα δίπλα στο μαξιλάρι σου, με την οθόνη προς τα κάτω.';

  @override
  String get trackedNightStages => 'Στάδια';

  @override
  String trackedNightMeasuredSpan(String start, String end) {
    return 'Μετρήθηκε $start – $end';
  }

  @override
  String trackedNightInBed(String duration) {
    return '$duration στο κρεβάτι';
  }

  @override
  String get trackedNightFeltAwful => 'Ένιωσες χάλια';

  @override
  String get trackedNightFeltPoor => 'Ένιωσες άσχημα';

  @override
  String get trackedNightFeltOkay => 'Ένιωσες εντάξει';

  @override
  String get trackedNightFeltGood => 'Ένιωσες καλά';

  @override
  String get trackedNightFeltGreat => 'Ένιωσες τέλεια';

  @override
  String get trackedNightDeleteNight => 'Διαγραφή νύχτας';

  @override
  String trackedNightAsleepUntil(String time) {
    return 'Ύπνος έως τις $time';
  }

  @override
  String get trackedNightTimeAsleep => 'Χρόνος ύπνου';

  @override
  String get trackedNightFellAsleepIn => 'Αποκοιμήθηκες σε';

  @override
  String get trackedNightNotRecorded => 'Δεν καταγράφηκε';

  @override
  String get trackedNightNeverSettled => 'Δεν αποκοιμήθηκες';

  @override
  String get trackedNightEfficiency => 'Αποδοτικότητα';

  @override
  String trackedNightEfficiencyValue(int percent) {
    return '$percent %';
  }

  @override
  String get trackedNightWokeUp => 'Ξύπνησες';

  @override
  String trackedNightAwakenings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count φορές',
      one: '1 φορά',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightLowestHeartRate => 'Χαμηλότερος καρδιακός ρυθμός';

  @override
  String trackedNightHeartRateValue(int rate) {
    return '$rate bpm';
  }

  @override
  String get trackedNightHeartRateVariability =>
      'Μεταβλητότητα καρδιακού ρυθμού';

  @override
  String trackedNightHrvValue(int milliseconds) {
    return '$milliseconds ms';
  }

  @override
  String get trackedNightHowWeMeasureMessage =>
      'Τα στάδια από το κινητό είναι εκτιμήσεις.';

  @override
  String get trackedNightGotIt => 'Εντάξει';

  @override
  String get trackedNightMovementTitle => 'Κίνηση';

  @override
  String get trackedNightMovementBody =>
      'Πάνω στο στρώμα το κινητό νιώθει όταν γυρίζεις. Μεγάλα διαστήματα ακινησίας μετρούν ως ελαφρύς ή βαθύς ύπνος.';

  @override
  String get trackedNightSoundTitle => 'Ήχος';

  @override
  String get trackedNightSoundBody =>
      'Το μικρόφωνο ακούει πόσο θόρυβο έχει το δωμάτιο.';

  @override
  String get trackedNightEstimateTitle => 'Εκτίμηση, όχι διάγνωση';

  @override
  String get trackedNightEstimateBody =>
      'Ένα κινητό δεν μπορεί να δει τον ύπνο REM. Ένα ρολόι με αισθητήρα καρδιακού ρυθμού μετρά με μεγαλύτερη ακρίβεια.';

  @override
  String trackedNightSourcesMessage(String watch, String store) {
    return 'Το $watch μέτρησε αυτή τη νύχτα. Το GoodNight τη διάβασε από $store.';
  }

  @override
  String trackedNightSourcesStages(String watch) {
    return 'Από το $watch, που μετρά με τον καρδιακό σου ρυθμό.';
  }

  @override
  String trackedNightSourcesTimesOnly(String watch) {
    return 'Το $watch έδωσε τις ώρες του ύπνου σου, χωρίς στάδια.';
  }

  @override
  String get trackedNightSourcesHeartRateTitle => 'Καρδιακός ρυθμός';

  @override
  String trackedNightSourcesHeartRate(String watch, String store) {
    return 'Από το $watch, μέσω $store.';
  }

  @override
  String get trackedNightSourcesSoundsTitle => 'Ήχοι';

  @override
  String get trackedNightSourcesSoundsPhone => 'Από το κινητό στο κρεβάτι σου.';

  @override
  String get trackedNightSourcesSoundsNone =>
      'Ξεκίνα τη νύχτα από το «Απόψε» με το κινητό στο κρεβάτι για να ακούγεται ροχαλητό και ομιλία.';

  @override
  String get trackedNightSourcePhoneLowSignal =>
      'Κινητό · μόνο ώρες, χωρίς στάδια';

  @override
  String get trackedNightSourcePhoneTimes => 'Κινητό · μόνο ώρες';

  @override
  String get trackedNightSourcePhoneStages => 'Κινητό · εκτιμώμενα στάδια';

  @override
  String get trackedNightSourceManual => 'Χειροκίνητα · μόνο ώρες';

  @override
  String trackedNightSourceHealthTimes(String store) {
    return '$store · μόνο ώρες';
  }

  @override
  String trackedNightSourceWatch(String watch, String store) {
    return '$watch · μέσω $store';
  }

  @override
  String trackedNightSourceWatchTimes(String watch, String store) {
    return '$watch · μέσω $store · μόνο ώρες';
  }

  @override
  String trackedNightTitle(String weekday) {
    return '$weekday βράδυ';
  }

  @override
  String trackedNightOlderTitle(String weekday, String date) {
    return '$weekday $date';
  }

  @override
  String get trackedNightScorePartial => 'Μερική';

  @override
  String get trackedNightScorePoor => 'Χαμηλή';

  @override
  String get trackedNightScoreFair => 'Μέτρια';

  @override
  String get trackedNightScoreGood => 'Καλή';

  @override
  String get trackedNightScoreGreat => 'Εξαιρετική';

  @override
  String get trackedNightScoreTooShort => 'Πολύ σύντομη';

  @override
  String get trackedNightMicrophoneDenied =>
      'Ενεργοποίησε το μικρόφωνο στις Ρυθμίσεις για να μετρηθεί η νύχτα.';

  @override
  String get trackedNightAlarmUnsupported =>
      'Αυτό το κινητό δεν μπορεί να ορίσει το ξυπνητήρι. Απενεργοποίησέ το για απόψε.';

  @override
  String get trackedNightStartFailed =>
      'Δεν ήταν δυνατή η έναρξη της νύχτας. Δοκίμασε ξανά.';

  @override
  String get trackedNightNotificationsOffTitle =>
      'Οι ειδοποιήσεις είναι ανενεργές';

  @override
  String get trackedNightNotificationsOffMessage =>
      'Το ξυπνητήρι θα χτυπήσει κανονικά, αλλά στο κλειδωμένο κινητό σου δεν θα εμφανίζονται «Αναβολή» και «Διακοπή». Ενεργοποίησέ τες για να το σταματάς από την οθόνη κλειδώματος.';

  @override
  String get trackedNightTurnOn => 'Ενεργοποίηση';

  @override
  String get trackedNightStartAnyway => 'Έναρξη παρ\' όλα αυτά';

  @override
  String get trackedNightSetupTitle => 'Πριν κοιμηθείς';

  @override
  String get trackedNightPlacementTitle => 'Το κινητό στο στρώμα';

  @override
  String get trackedNightPlacementMessage =>
      'Δίπλα στο μαξιλάρι σου, με την οθόνη προς τα κάτω. Νιώθει τις κινήσεις σου και ακούει το δωμάτιο.';

  @override
  String get trackedNightCharging => 'Φορτίζει. Όλα έτοιμα για τη νύχτα.';

  @override
  String get trackedNightPlugInTitle => 'Σύνδεσε τον φορτιστή';

  @override
  String get trackedNightPlugInMessage =>
      'Η μέτρηση όλη τη νύχτα καταναλώνει πολλή μπαταρία.';

  @override
  String get trackedNightStart => 'Έναρξη';

  @override
  String get trackedNightShortTitle => 'Πολύ σύντομη νύχτα';

  @override
  String trackedNightShortMessage(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other:
          '$minutes λεπτά είναι πολύ λίγα για να μετρηθεί μια νύχτα. Να απορριφθεί;',
      one: '1 λεπτό είναι πολύ λίγο για να μετρηθεί μια νύχτα. Να απορριφθεί;',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightDiscard => 'Απόρριψη';

  @override
  String get trackedNightKeepIt => 'Να μείνει';

  @override
  String get trackedNightDiscardFailed =>
      'Δεν ήταν δυνατή η απόρριψη της νύχτας.';

  @override
  String trackedNightNotKept(String day) {
    return 'Δεν κρατήθηκε: υπάρχει ήδη νύχτα για $day';
  }

  @override
  String get trackedNightNoAlarm => 'Χωρίς ξυπνητήρι';

  @override
  String trackedNightSmartFrom(String time) {
    return 'Έξυπνο από τις $time';
  }

  @override
  String trackedNightRingsAgainAt(String time) {
    return 'Χτυπά ξανά στις $time';
  }

  @override
  String trackedNightWakeUpByRangAt(String wake, String rang) {
    return 'Ξύπνημα έως τις $wake · χτύπησε στις $rang';
  }

  @override
  String trackedNightRangAt(String time) {
    return 'χτύπησε στις $time';
  }

  @override
  String get trackedNightSnoozed => 'Σε αναβολή';

  @override
  String trackedNightSnooze(String duration) {
    return 'Αναβολή $duration';
  }

  @override
  String get trackedNightNoSnoozesLeft => 'Δεν απομένουν αναβολές';

  @override
  String get trackedNightHoldToStop => 'Κράτα για διακοπή';
}
