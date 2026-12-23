// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get accountDeleteRemovesData => 'ऐप में आपका डेटा';

  @override
  String accountDeleteRemovesSignIn(String email) {
    return 'आपका साइन-इन ($email)';
  }

  @override
  String get accountDeleteSubscriptionNote =>
      'इससे आपका सब्सक्रिप्शन रद्द नहीं होता: जब तक आप ऐप स्टोर में उसे रद्द नहीं करते, बिलिंग जारी रहती है।';

  @override
  String get accountDeleteTitle => 'खाता हटाएं';

  @override
  String get accountDeleteGuestTitle => 'मेरा डेटा हटाएं';

  @override
  String get accountDeleteIntro =>
      'इससे हमारे सर्वर से तुरंत और हमेशा के लिए हट जाएगा:';

  @override
  String get accountDeleteAfter =>
      'आप साइन आउट हो जाएंगे। इसे वापस नहीं लाया जा सकता।';

  @override
  String get accountDeleteAlmostDone =>
      'लगभग हो गया: आपका डेटा हट गया है, पर साइन-इन अभी नहीं। पूरा करने के लिए फिर से कोशिश करें।';

  @override
  String get accountDeleteFinish => 'फिर से कोशिश करें';

  @override
  String get accountDeleteConfirmTitle => 'सब कुछ हटाएं?';

  @override
  String get accountDeleteConfirmBody => 'आपका डेटा हमेशा के लिए चला जाएगा।';

  @override
  String get accountDeleteConfirmAppleBody =>
      'आपका डेटा हमेशा के लिए चला जाएगा। पुष्टि के लिए Apple से साइन इन करें।';

  @override
  String get accountDeleteConfirm => 'हटाएं';

  @override
  String get accountDeleteSignInTitle => 'पुष्टि करें कि यह आप हैं';

  @override
  String get accountDeletePasswordBody =>
      'खाता हटाने के लिए अपना पासवर्ड डालें।';

  @override
  String get accountDeleteSignInBody =>
      'खाता हटाने के लिए फिर से साइन इन करें।';

  @override
  String get accountDeleteSignInGoogleBody =>
      'खाता हटाने के लिए Google से फिर से साइन इन करें।';

  @override
  String get accountDeleteSignInAppleBody =>
      'खाता हटाने के लिए Apple से फिर से साइन इन करें।';

  @override
  String get accountDeleteSignInOr => 'या';

  @override
  String get accountDeleteUnavailable =>
      'खाते हटाना अभी उपलब्ध नहीं है, इसलिए कुछ नहीं हटा।';

  @override
  String get accountDeleteOffline =>
      'आप ऑफ़लाइन हैं, इसलिए कुछ नहीं हटा। इंटरनेट से जुड़ें और फिर से कोशिश करें।';

  @override
  String get accountDeletePasswordWrong => 'यह पासवर्ड गलत है';

  @override
  String get accountDeleteOtherAccount =>
      'यह कोई दूसरा खाता है। उसी से साइन इन करें जो आप यहां इस्तेमाल करते हैं।';

  @override
  String get accountDeleteTooManyRequests =>
      'बहुत ज़्यादा कोशिशें। बाद में फिर से कोशिश करें';

  @override
  String get accountDeleteFailed => 'आपका डेटा नहीं हटा सके। फिर से कोशिश करें';

  @override
  String get accountPrivacyTitle => 'निजता';

  @override
  String get accountPrivacyShareUsage => 'इस्तेमाल का डेटा शेयर करें';

  @override
  String get accountPrivacyShareUsageInfo =>
      'इस्तेमाल, क्रैश रिपोर्ट और रातों के नतीजे';

  @override
  String get accountPrivacyPolicy => 'निजता नीति';

  @override
  String get accountPrivacySaveFailed =>
      'आपकी पसंद सेव नहीं हो सकी। फिर से कोशिश करें';

  @override
  String get accountDeleteAlmostDoneTitle => 'लगभग हो गया';

  @override
  String get accountDeleteAlmostDoneBody =>
      'आपका डेटा हट गया है, पर साइन-इन अभी नहीं। पूरा करने के लिए फिर से कोशिश करें।';

  @override
  String get accountKeepNightsTitle => 'अपनी रातें संभालकर रखें';

  @override
  String get accountKeepNightsMessage =>
      'फ़ोन बदलने पर भी खाता आपकी रातें संभालकर रखता है।';

  @override
  String get accountDeletedTitle => 'खाता हटा दिया गया';

  @override
  String get accountDeletedMessage =>
      'आपकी रातें इस फ़ोन और हमारे सर्वर से हट गई हैं।';

  @override
  String get accountDeletedStartAgain => 'फिर से शुरू करें';

  @override
  String get accountSettingsTitle => 'सेटिंग्स';

  @override
  String get accountSettingsAccount => 'खाता';

  @override
  String get accountSettingsHelp => 'मदद';

  @override
  String get accountSettingsHelpFeedback => 'मदद और फ़ीडबैक';

  @override
  String get accountSettingsDataPrivacy => 'डेटा और निजता';

  @override
  String get accountCreate => 'खाता बनाएं';

  @override
  String get accountCreateInfo => 'फ़ोन बदलने पर भी अपनी रातें संभालकर रखें';

  @override
  String get accountSignIn => 'साइन इन करें';

  @override
  String get accountSignedIn => 'साइन इन है';

  @override
  String get accountSignOut => 'साइन आउट करें';

  @override
  String get accountMethodEmail => 'ईमेल';

  @override
  String get accountShareAnalytics => 'इस्तेमाल के एनालिटिक्स शेयर करें';

  @override
  String get accountShareAnalyticsInfoAppleHealth =>
      'Apple Health के मान या रिकॉर्डिंग कभी नहीं';

  @override
  String get accountShareAnalyticsInfoHealthConnect =>
      'Health Connect के मान या रिकॉर्डिंग कभी नहीं';

  @override
  String get alarmNotificationTitle => 'सुप्रभात';

  @override
  String get alarmNotificationSnooze => 'स्नूज़';

  @override
  String get alarmNotificationStop => 'बंद करें';

  @override
  String get alarmChannel => 'अलार्म';

  @override
  String get alarmSettingsUnreadable =>
      'अलार्म सेटिंग्स पढ़ी नहीं जा सकीं। डिफ़ॉल्ट दिखा रहे हैं।';

  @override
  String get alarmSettingsNotSaved => 'अलार्म सेटिंग्स सेव नहीं हो सकीं।';

  @override
  String get alarmSection => 'अलार्म';

  @override
  String get alarmNotificationsOffLead => 'सूचनाएं बंद हैं:';

  @override
  String get alarmNotificationsOffMessage =>
      'स्नूज़ और बंद करें सिर्फ़ ऐप में।';

  @override
  String get alarmTurnOn => 'चालू करें';

  @override
  String get alarmSmartWindow => 'स्मार्ट विंडो';

  @override
  String get alarmSmartWindowOff => 'आपके जागने के समय पर बजता है';

  @override
  String get alarmSmartWindowOn => 'जहां से रात की तैयारी शुरू होती है';

  @override
  String get alarmSmartWindowMessage =>
      'हर रात की तैयारी यहीं से शुरू होती है।';

  @override
  String get alarmSnooze => 'स्नूज़';

  @override
  String get alarmSnoozeMessage => 'फिर से बजने में कितना समय।';

  @override
  String get alarmSnoozeLimit => 'स्नूज़ सीमा';

  @override
  String get alarmSnoozeLimitMessage =>
      'आखिरी स्नूज़ के बाद अलार्म में सिर्फ़ बंद करें रहता है।';

  @override
  String get alarmOff => 'बंद';

  @override
  String get alarmNoLimit => 'कोई सीमा नहीं';

  @override
  String alarmSnoozes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count स्नूज़',
      one: '$count स्नूज़',
    );
    return '$_temp0';
  }

  @override
  String get announcementsChannelName => 'GoodNight की खबरें';

  @override
  String get announcementsChannelDescription => 'नए साउंड, फ़ीचर और सुझाव।';

  @override
  String get appTitle => 'GoodNight';

  @override
  String get appStartFailedTitle => 'शुरू नहीं हो सका';

  @override
  String get appStartFailedMessage =>
      'अपना कनेक्शन जांचें और फिर से कोशिश करें।';

  @override
  String get appTryAgain => 'फिर से कोशिश करें';

  @override
  String get authSignIn => 'साइन इन करें';

  @override
  String get authSignUp => 'खाता बनाएं';

  @override
  String get authSignInWithEmail => 'ईमेल से साइन इन करें';

  @override
  String get authEmail => 'ईमेल';

  @override
  String get authPassword => 'पासवर्ड';

  @override
  String get authForgotPassword => 'पासवर्ड भूल गए?';

  @override
  String get authSwitchToSignUp => 'खाता नहीं है? एक बनाएं';

  @override
  String get authSwitchToSignIn => 'पहले से खाता है? साइन इन करें';

  @override
  String get authContinueWithGoogle => 'Google से जारी रखें';

  @override
  String get authContinueWithApple => 'Apple से जारी रखें';

  @override
  String get authUseEmail => 'इसके बजाय ईमेल इस्तेमाल करें';

  @override
  String get authOtherOptions => 'दूसरे विकल्प';

  @override
  String get authContinueAsGuest => 'मेहमान के रूप में जारी रखें';

  @override
  String get authSigningIn => 'साइन इन हो रहा है…';

  @override
  String authTerms(String terms, String privacy) {
    return 'जारी रखकर आप $terms और $privacy से सहमत होते हैं।';
  }

  @override
  String get authTermsLink => 'शर्तों';

  @override
  String get authPrivacyLink => 'निजता नीति';

  @override
  String get authInvalidEmail => 'सही ईमेल डालें';

  @override
  String get authShortPassword => 'कम से कम 6 अक्षर इस्तेमाल करें';

  @override
  String get authResetSent => 'पासवर्ड रीसेट ईमेल भेज दिया गया';

  @override
  String get authSignInFailed => 'साइन-इन पूरा नहीं हुआ। फिर से कोशिश करें।';

  @override
  String get authLinkFailed => 'साइन इन नहीं हो सका। फिर से कोशिश करें।';

  @override
  String get authNotNow => 'अभी नहीं';

  @override
  String get authReplaceGuestTitle => 'अपना मौजूदा खाता इस्तेमाल करें?';

  @override
  String get authReplaceGuestBody =>
      'इस फ़ोन पर आपकी रातें बनी रहेंगी। अब से खाते की अपनी सेटिंग्स इस्तेमाल होंगी।';

  @override
  String get authReplaceGuestConfirm => 'मौजूदा खाता इस्तेमाल करें';

  @override
  String get authVerifyEmailTitle => 'अपना ईमेल देखें';

  @override
  String get authVerifyEmailBody =>
      'खाता बनाना पूरा करने के लिए हमारे भेजे लिंक पर टैप करें। पुष्टि होते ही हम आगे बढ़ेंगे।';

  @override
  String get authSentTo => 'भेजा गया';

  @override
  String get authWaitingForVerification => 'पुष्टि का इंतज़ार है…';

  @override
  String get authResendEmail => 'ईमेल फिर से भेजें';

  @override
  String authResendIn(String seconds) {
    return '$seconds सेकंड में फिर से भेजें';
  }

  @override
  String get authEmailSent => 'ईमेल भेज दिया गया';

  @override
  String get authUseAnotherAccount => 'दूसरा ईमेल इस्तेमाल करें';

  @override
  String get authChangeEmailTitle => 'ईमेल बदलें';

  @override
  String get authChangeEmailBody =>
      'हम एक नया लिंक भेजेंगे। आपका डेटा इसी खाते में रहेगा।';

  @override
  String get authNewEmail => 'नया ईमेल';

  @override
  String get authSendLink => 'लिंक भेजें';

  @override
  String get authSignOutInstead => 'इसके बजाय साइन आउट करें';

  @override
  String get authVerificationFailed => 'कुछ गड़बड़ हो गई। फिर से कोशिश करें।';

  @override
  String get authTooManyEmails => 'दूसरा ईमेल भेजने से पहले एक मिनट रुकें।';

  @override
  String get authErrorWrongCredentials => 'ईमेल या पासवर्ड गलत है';

  @override
  String get authErrorEmailInUse => 'यह ईमेल पहले से रजिस्टर है';

  @override
  String get authErrorWeakPassword => 'पासवर्ड बहुत कमज़ोर है';

  @override
  String get authErrorInvalidEmail => 'ईमेल पता सही नहीं है';

  @override
  String get authErrorRecentLogin => 'जारी रखने के लिए फिर से साइन इन करें';

  @override
  String get authErrorSignIn => 'साइन इन नहीं हो सका। फिर से कोशिश करें';

  @override
  String get authErrorGeneric => 'कुछ गड़बड़ हो गई। फिर से कोशिश करें';

  @override
  String get authSignInWithApple => 'Apple से साइन इन करें';

  @override
  String get authEmailHint => 'you@example.com';

  @override
  String get authPasswordHint => 'कम से कम 6 अक्षर';

  @override
  String get authOrWithEmail => 'या ईमेल से';

  @override
  String get backupNotYet => 'अभी बैकअप नहीं हुआ';

  @override
  String get backupJustNow => 'बैकअप हुआ · अभी-अभी';

  @override
  String backupMinutesAgo(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'बैकअप हुआ · $minutes मिनट पहले',
      one: 'बैकअप हुआ · $minutes मिनट पहले',
    );
    return '$_temp0';
  }

  @override
  String backupHoursAgo(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'बैकअप हुआ · $hours घंटे पहले',
      one: 'बैकअप हुआ · $hours घंटा पहले',
    );
    return '$_temp0';
  }

  @override
  String get backupYesterday => 'बैकअप हुआ · कल';

  @override
  String backupDaysAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'बैकअप हुआ · $days दिन पहले',
      one: 'बैकअप हुआ · $days दिन पहले',
    );
    return '$_temp0';
  }

  @override
  String get backupExport => 'मेरी रातें एक्सपोर्ट करें';

  @override
  String get backupExportInfo => 'हर रात का सारांश, CSV और JSON में';

  @override
  String get backupDeleteAll => 'सभी रातें हटाएं';

  @override
  String get backupDeleteAllTitle => 'सभी रातें हटाएं?';

  @override
  String get backupDeleteAllMessage =>
      'हर रात, क्लिप और लॉग इस फ़ोन से और हमारे सर्वर से हट जाएगा। आपका खाता और सेटिंग्स बनी रहेंगी।';

  @override
  String get backupDeleteAllFailed =>
      'सभी रातें नहीं हटा सके। फिर से कोशिश करें।';

  @override
  String get backupExportFailed =>
      'आपकी रातें एक्सपोर्ट नहीं हो सकीं। फिर से कोशिश करें।';

  @override
  String get backupDeletedAll => 'सभी रातें हटा दी गईं';

  @override
  String get captureNotificationChannel => 'रात';

  @override
  String get captureNotificationTitle => 'आपकी रात ट्रैक हो रही है';

  @override
  String get captureMicrophoneOff => 'माइक्रोफ़ोन बंद है।';

  @override
  String get captureMicrophoneOffMessage =>
      'इसके बिना रात को मापा नहीं जा सकता।';

  @override
  String get captureAllowMicrophone => 'माइक्रोफ़ोन की अनुमति दें';

  @override
  String get commonCancel => 'रद्द करें';

  @override
  String get commonRetry => 'फिर से कोशिश करें';

  @override
  String get coreStageAwake => 'जागे';

  @override
  String get coreStageRem => 'REM';

  @override
  String get coreStageLight => 'हल्की';

  @override
  String get coreStageDeep => 'गहरी';

  @override
  String coreStageDuration(String stage, String duration) {
    return '$stage $duration';
  }

  @override
  String coreStagesLabel(String summary) {
    return 'नींद के चरण: $summary';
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
  String get coreSoundSnoring => 'खर्राटे';

  @override
  String get coreSoundCough => 'खांसी';

  @override
  String get coreSoundTalking => 'बड़बड़ाना';

  @override
  String get coreSoundNoise => 'शोर';

  @override
  String coreSoundHeard(String sound) {
    return '$sound, सुनाई दिया';
  }

  @override
  String get coreBed => 'सोना';

  @override
  String get coreWake => 'जागना';

  @override
  String coreNightTime(String name, String time) {
    return '$name $time';
  }

  @override
  String coreNightTimeNote(String name, String time, String note) {
    return '$name $time, $note';
  }

  @override
  String get coreHoldLabel => 'रात खत्म करने के लिए दबाए रखें';

  @override
  String get coreHoldHint => 'खत्म करने के लिए दबाए रखें';

  @override
  String get coreHoldDone => 'सुप्रभात';

  @override
  String get coreHoldKeep => 'दबाए रखें…';

  @override
  String get coreClipDelete => 'हटाएं';

  @override
  String coreClipPlayed(String position, String length) {
    return '$length में से $position चला';
  }

  @override
  String get coreClipPrevious => 'पिछली क्लिप';

  @override
  String get coreClipNext => 'अगली क्लिप';

  @override
  String get corePause => 'रोकें';

  @override
  String get corePlay => 'चलाएं';

  @override
  String get coreClose => 'बंद करें';

  @override
  String get coreBack => 'वापस';

  @override
  String get coreSettings => 'सेटिंग्स';

  @override
  String get coreTurnOn => 'चालू करें';

  @override
  String get corePlacementLabel =>
      'फ़ोन गद्दे पर तकिये के पास, स्क्रीन नीचे की ओर';

  @override
  String get coreTabTonight => 'आज रात';

  @override
  String get coreTabJournal => 'डायरी';

  @override
  String get coreTabInsights => 'इनसाइट्स';

  @override
  String get coreTabSounds => 'साउंड';

  @override
  String get coreScoreNone => 'कोई स्कोर नहीं।';

  @override
  String coreScoreNoneReason(String reason) {
    return 'कोई स्कोर नहीं। $reason';
  }

  @override
  String coreScore(int score) {
    return 'स्कोर $score';
  }

  @override
  String coreScoreWord(int score, String word) {
    return 'स्कोर $score, $word';
  }

  @override
  String get coreSounds => 'आवाज़ें';

  @override
  String get coreSoundsNone => 'आवाज़ें: कोई नहीं';

  @override
  String coreSoundsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'आवाज़ें: रात भर में $count',
      one: 'आवाज़ें: रात भर में $count',
    );
    return '$_temp0';
  }

  @override
  String get corePlayMusic => 'संगीत चलाएं';

  @override
  String get coreMuteMusic => 'संगीत म्यूट करें';

  @override
  String coreProgressSteps(int done, int steps) {
    return '$steps में से $done';
  }

  @override
  String get coreMetricNoValue => 'कोई मान नहीं';

  @override
  String get coreMetricBetter => 'बेहतर';

  @override
  String get coreMetricWorse => 'खराब';

  @override
  String get coreHours => 'घंटे';

  @override
  String get coreMinutes => 'मिनट';

  @override
  String get coreHoursUnit => 'घंटे';

  @override
  String get coreMinutesUnit => 'मिनट';

  @override
  String get coreAmPm => 'AM या PM';

  @override
  String get coreMoodAwful => 'बहुत बुरा';

  @override
  String get coreMoodPoor => 'खराब';

  @override
  String get coreMoodOkay => 'ठीक-ठाक';

  @override
  String get coreMoodGood => 'अच्छा';

  @override
  String get coreMoodGreat => 'बढ़िया';

  @override
  String get coreMoodLabel => 'आप कैसा महसूस कर रहे हैं';

  @override
  String coreTimeRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get coreDeleteNightTitle => 'यह रात हटाएं?';

  @override
  String coreDeleteNightMessage(String day, String times) {
    return '$day, $times। इसे वापस नहीं लाया जा सकता।';
  }

  @override
  String get coreDeleteNight => 'रात हटाएं';

  @override
  String get coreKeepIt => 'रहने दें';

  @override
  String coreSunsetAt(String time) {
    return 'सूर्यास्त $time';
  }

  @override
  String coreSunriseAt(String time) {
    return 'सूर्योदय $time';
  }

  @override
  String coreBpm(int bpm) {
    return '$bpm bpm';
  }

  @override
  String get coreSunset => 'सूर्यास्त';

  @override
  String get coreSunrise => 'सूर्योदय';

  @override
  String coreSunsetTime(String time) {
    return 'सूर्यास्त $time';
  }

  @override
  String coreSunriseTime(String time) {
    return 'सूर्योदय $time';
  }

  @override
  String get corePuffIdle => 'Puff, आराम में';

  @override
  String get corePuffSleepy => 'Puff, उनींदा';

  @override
  String get corePuffAsleep => 'Puff, सोया हुआ';

  @override
  String get corePuffWaking => 'Puff, जाग रहा है';

  @override
  String get corePuffHappy => 'Puff, खुश';

  @override
  String get corePuffConcerned => 'Puff, चिंतित';

  @override
  String get corePuffCelebrating => 'Puff, जश्न मना रहा है';

  @override
  String get coreSleepWaveWaves =>
      'नींद लहरों में आती है, लगभग हर 90 मिनट में।';

  @override
  String get coreSleepWaveLightDeep =>
      'पहले हल्की, फिर गहरी, फिर दोबारा हल्की।';

  @override
  String get coreSleepWaveHeavy => 'गहरी नींद से जागने पर ही भारीपन लगता है।';

  @override
  String coreSleepWaveWakeUpBy(String time) {
    return 'आप $time तक जाग जाते हैं। रात बहती रहती है।';
  }

  @override
  String coreSleepWaveValley(String time) {
    return '$time का साधारण अलार्म गहरी घाटी में बजता।';
  }

  @override
  String coreSleepWaveWaits(String time) {
    return '$time से यह आपके सबसे हल्के पल का इंतज़ार करता है।';
  }

  @override
  String get coreSleepWaveEarly =>
      'थोड़ा जल्दी, हल्की नींद में: बेहतर सुबह, नींद का नुकसान नहीं।';

  @override
  String get coreSleepWaveWhatIf => 'अगर ऐसा होता';

  @override
  String coreSleepWavePlain(String time) {
    return '$time का साधारण अलार्म: सुस्ती';
  }

  @override
  String get coreSleepWavePlainAlarm => 'साधारण अलार्म';

  @override
  String coreSleepWaveWakeBy(String time) {
    return '$time तक जागें';
  }

  @override
  String get coreSleepWaveLight => 'हल्की';

  @override
  String get coreSleepWaveDeep => 'गहरी';

  @override
  String get coreSleepWaveCycle => 'लगभग 90 मिनट';

  @override
  String get coreTourPhoneRests =>
      'आपका फ़ोन गद्दे पर, आपके तकिये के पास रहता है।';

  @override
  String get coreTourFeelsBreathing =>
      'यह आपकी एक-सी सांसें और छोटी हलचलें महसूस करता है।';

  @override
  String get coreTourBecomeStages =>
      'इन्हीं से आपकी नींद के चरण बनते हैं: हल्की, गहरी, जागे।';

  @override
  String get coreTourMicrophone => 'माइक्रोफ़ोन भी रात को सुनता है।';

  @override
  String get coreTourSoundsKinds => 'खर्राटे, खांसी, नींद में बोले कुछ शब्द।';

  @override
  String get coreTourEachLands =>
      'हर आवाज़ अपने समय पर आपकी रात में दर्ज होती है।';

  @override
  String get coreTourBreathing => 'सांस, हलचल';

  @override
  String get coreTourStages => 'चरण';

  @override
  String get coreTapToSkip => 'छोड़ने के लिए टैप करें';

  @override
  String get coreTourNightTitle => 'शुक्रवार की रात';

  @override
  String get coreTourScoreWord => 'अच्छा';

  @override
  String get coreTourSource => 'फ़ोन · अनुमानित चरण';

  @override
  String get coreTourHowWeMeasure => 'हम कैसे मापते हैं';

  @override
  String coreTourInBed(String duration) {
    return '$duration बिस्तर में';
  }

  @override
  String coreClips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count क्लिप',
      one: '$count क्लिप',
    );
    return '$_temp0';
  }

  @override
  String get coreTourTimeAsleep => 'कुल नींद';

  @override
  String get coreTourFellAsleepIn => 'नींद आने में लगा';

  @override
  String get coreTourEfficiency => 'दक्षता';

  @override
  String get coreTourWokeUp => 'जागे';

  @override
  String coreTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count बार',
      one: '$count बार',
    );
    return '$_temp0';
  }

  @override
  String get coreSkip => 'छोड़ें';

  @override
  String get coreAllSounds => 'सभी साउंड';

  @override
  String get coreOrbCloseLevel => 'लेवल बंद करें';

  @override
  String get coreOrbSetLevel => 'लेवल सेट करें';

  @override
  String coreOrbDownloading(String name) {
    return '$name, डाउनलोड हो रहा है';
  }

  @override
  String coreOrbInMix(String name) {
    return '$name, आपके मिक्स में';
  }

  @override
  String coreOrbNotInMix(String name) {
    return '$name, आपके मिक्स में नहीं';
  }

  @override
  String coreOrbVolume(String name) {
    return '$name वॉल्यूम';
  }

  @override
  String get coreHowOften => 'कितनी बार';

  @override
  String coreHowOftenOf(int n, int count) {
    return 'कितनी बार, $count में से $n';
  }

  @override
  String get feedbackTitle => 'मदद और फ़ीडबैक';

  @override
  String get feedbackMessage => 'संदेश';

  @override
  String get feedbackMessageHint => 'बताएं क्या हुआ या आप क्या चाहेंगे…';

  @override
  String get feedbackEmail => 'हमारे जवाब के लिए ईमेल';

  @override
  String get feedbackNote =>
      'हम आपका ऐप वर्ज़न, डिवाइस और खाता ID जोड़ते हैं ताकि जल्दी मदद कर सकें।';

  @override
  String get feedbackSend => 'भेजें';

  @override
  String get feedbackSent => 'धन्यवाद! आपका संदेश भेज दिया गया है।';

  @override
  String get feedbackFailed =>
      'आपका संदेश नहीं भेजा जा सका। फिर से कोशिश करें।';

  @override
  String get feedbackOffline => 'इंटरनेट कनेक्शन नहीं है';

  @override
  String get feedbackEmptyMessage => 'पहले संदेश लिखें';

  @override
  String get feedbackBadEmail => 'सही ईमेल डालें, या इसे खाली छोड़ दें';

  @override
  String get feedbackEmailHint => 'you@example.com';

  @override
  String formatMinutes(int minutes) {
    return '$minutes मिनट';
  }

  @override
  String formatHours(int hours) {
    return '$hours घंटे';
  }

  @override
  String formatHoursMinutes(int hours, int minutes) {
    return '$hours घंटे $minutes मिनट';
  }

  @override
  String get gateUpdateRequiredTitle => 'अपडेट का समय';

  @override
  String get gateUpdateRequiredMessage =>
      'GoodNight का यह वर्ज़न अब काम नहीं करता। अपनी रातें ट्रैक करते रहने के लिए अपडेट करें।';

  @override
  String get gateUpdate => 'अपडेट करें';

  @override
  String get gateMaintenanceTitle => 'मेंटेनेंस चल रहा है';

  @override
  String get gateMaintenanceMessage =>
      'हम कुछ सुधार कर रहे हैं। थोड़ी देर में फिर से कोशिश करें।';

  @override
  String get gateTryAgain => 'फिर से कोशिश करें';

  @override
  String get gateChecking => 'जांच रहे हैं';

  @override
  String get gateUpdateAvailableTitle => 'नया वर्ज़न तैयार है';

  @override
  String get gateUpdateAvailableMessage =>
      'नए सुधारों और बेहतरी के लिए GoodNight अपडेट करें।';

  @override
  String get gateLater => 'बाद में';

  @override
  String get hapticsNotSaved => 'हैप्टिक्स सेटिंग सेव नहीं हो सकी।';

  @override
  String get hapticsTitle => 'हैप्टिक्स';

  @override
  String get hapticsSubtitle => 'खास पलों पर हल्के कंपन';

  @override
  String healthNotReached(String source) {
    return '$source से जुड़ नहीं सके।';
  }

  @override
  String get healthRowSubtitle => 'आपकी घड़ी से रातें';

  @override
  String get healthNotInstalled => 'इंस्टॉल नहीं है';

  @override
  String get healthOff => 'बंद';

  @override
  String get healthNoData => 'अभी कोई डेटा नहीं';

  @override
  String get healthReading => 'पढ़ रहे हैं';

  @override
  String get healthOpenHealthApp => 'स्वास्थ्य ऐप खोलें';

  @override
  String get healthOpenHealthConnect => 'Health Connect खोलें';

  @override
  String get healthReadsSleep => 'नींद और उसके चरण';

  @override
  String get healthReadsHeart => 'हृदय गति और HRV';

  @override
  String get healthReadsBreathing => 'सांस की दर और ब्लड ऑक्सीजन';

  @override
  String get healthReadsTemperature => 'कलाई का तापमान';

  @override
  String get healthReadsActivity => 'कदम और वर्कआउट';

  @override
  String get healthOnlyReadsHealth =>
      'GoodNight सिर्फ़ पढ़ता है। यह स्वास्थ्य में कभी कुछ नहीं लिखता।';

  @override
  String get healthOnlyReadsHealthConnect =>
      'GoodNight सिर्फ़ पढ़ता है। यह Health Connect में कभी कुछ नहीं लिखता।';

  @override
  String get healthConnectNotInstalled =>
      'इस फ़ोन पर अभी Health Connect नहीं है।';

  @override
  String get healthGetHealthConnect => 'Health Connect पाएं';

  @override
  String get healthNothingFromHealth => 'स्वास्थ्य से अभी कुछ नहीं आया।';

  @override
  String get healthNothingFromHealthConnect =>
      'Health Connect से अभी कुछ नहीं आया।';

  @override
  String get healthNoDataIos =>
      'iOS ऐप्स को नहीं बताता कि आपने किस चीज़ की अनुमति दी है। अगर आपने नींद की अनुमति दी है, तो आपकी घड़ी की अगली रात सुबह यहां दिखेगी। अगर कुछ नहीं आता, तो स्वास्थ्य ऐप में GoodNight चालू करें।';

  @override
  String get healthNoDataAndroid =>
      'अगर आपकी घड़ी का ऐप नींद को Health Connect में लिखता है, तो उसकी अगली रात सुबह यहां दिखेगी।';

  @override
  String get healthOffMessage =>
      'आपकी घड़ी की रातें हर सुबह अपने चरणों के साथ आती हैं, और उनके साथ:';

  @override
  String healthConnect(String source) {
    return '$source कनेक्ट करें';
  }

  @override
  String get healthIosAsksNext => 'आगे iOS पूछेगा।';

  @override
  String get healthHealthConnectAsksNext => 'आगे Health Connect पूछेगा।';

  @override
  String healthLastNight(String source) {
    return 'पिछली रात $source से।';
  }

  @override
  String healthLastNightReadAt(String source, String time) {
    return 'पिछली रात $source से, $time पर पढ़ी गई।';
  }

  @override
  String get insightsTitle => 'इनसाइट्स';

  @override
  String get insightsFailedTitle => 'आपकी रातें नहीं खुल सकीं';

  @override
  String get insightsFailedMessage => 'इस फ़ोन पर कुछ गड़बड़ हो गई।';

  @override
  String get insightsTryAgain => 'फिर से कोशिश करें';

  @override
  String get insightsWeek => 'हफ़्ता';

  @override
  String get insightsMonth => 'महीना';

  @override
  String get insightsPreviousWeek => 'पिछला हफ़्ता';

  @override
  String get insightsPreviousMonth => 'पिछला महीना';

  @override
  String get insightsNextWeek => 'अगला हफ़्ता';

  @override
  String get insightsNextMonth => 'अगला महीना';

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
      other: '$count रातें',
      one: '$count रात',
    );
    return '$_temp0';
  }

  @override
  String insightsPeriodNightsAgainst(int count, String period) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count रातें',
      one: '$count रात',
    );
    return '$_temp0 · तुलना $period से';
  }

  @override
  String insightsNightsToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'तीन और रातें',
      two: 'दो और रातें',
      one: 'एक और रात',
    );
    return '$_temp0';
  }

  @override
  String insightsFewNightsWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'इस हफ़्ते सिर्फ़ $count रातें',
      one: 'इस हफ़्ते सिर्फ़ 1 रात',
      zero: 'इस हफ़्ते कोई रात नहीं',
    );
    return '$_temp0';
  }

  @override
  String insightsFewNightsMonth(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'इस महीने सिर्फ़ $count रातें',
      one: 'इस महीने सिर्फ़ 1 रात',
      zero: 'इस महीने कोई रात नहीं',
    );
    return '$_temp0';
  }

  @override
  String get insightsFirstWeekMessage =>
      'तीन रातों के बाद आपका पहला हफ़्ता यहां दिखेगा।';

  @override
  String get insightsFirstMonthMessage =>
      'तीन रातों के बाद आपका पहला महीना यहां दिखेगा।';

  @override
  String get insightsWeekNeedsNights => 'हफ़्ता दिखने से पहले तीन रातें चाहिए।';

  @override
  String get insightsMonthNeedsNights => 'महीना दिखने से पहले तीन रातें चाहिए।';

  @override
  String get insightsScore => 'स्कोर';

  @override
  String get insightsAverage => 'औसत';

  @override
  String get insightsTimeAsleep => 'कुल नींद';

  @override
  String get insightsScoreSemantic => 'हर रात का स्कोर';

  @override
  String insightsScoreSemanticAverage(int average) {
    return 'हर रात का स्कोर, औसत $average';
  }

  @override
  String get insightsTimeAsleepSemantic =>
      'हर रात की नींद, आपके लक्ष्य की तुलना में';

  @override
  String get insightsScoreSameWeek => 'पिछले हफ़्ते जितना';

  @override
  String get insightsScoreSameMonth => 'पिछले महीने जितना';

  @override
  String insightsScoreChangeWeek(String change) {
    return 'पिछले हफ़्ते की तुलना में $change';
  }

  @override
  String insightsScoreChangeMonth(String change) {
    return 'पिछले महीने की तुलना में $change';
  }

  @override
  String get insightsGoalExact => 'ठीक आपके लक्ष्य जितनी';

  @override
  String insightsGoalUnder(String distance, String goal) {
    return 'आपके $goal के लक्ष्य से $distance कम';
  }

  @override
  String insightsGoalOver(String distance, String goal) {
    return 'आपके $goal के लक्ष्य से $distance ज़्यादा';
  }

  @override
  String insightsGoalReached(int reached, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count रातों',
      one: '$count रात',
    );
    return '$_temp0 में से $reached में आपका लक्ष्य पूरा हुआ।';
  }

  @override
  String get insightsBedAndWake => 'सोना और जागना';

  @override
  String insightsTargets(String bed, String wake) {
    return 'लक्ष्य $bed – $wake';
  }

  @override
  String insightsClockRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get insightsOnAverage => 'औसतन';

  @override
  String insightsBedWakeSemantic(String bed, String wake) {
    return 'हर रात सोने और जागने का समय, औसतन $bed से $wake';
  }

  @override
  String get insightsSunTitle => 'सोना, जागना और सूरज';

  @override
  String insightsDaylightLength(String length) {
    return 'दिन की रोशनी $length';
  }

  @override
  String insightsSunSemantic(String sunset, String sunrise) {
    return 'हर रात सोने और जागने का समय दिन की रोशनी की तुलना में, सूर्यास्त $sunset, सूर्योदय $sunrise';
  }

  @override
  String get insightsAsleep => 'नींद';

  @override
  String get insightsDaylight => 'दिन की रोशनी';

  @override
  String get insightsWakeAroundSunrise => 'आप सूर्योदय के आसपास जागते हैं।';

  @override
  String insightsWakeBeforeSunrise(String duration) {
    return 'आप सूर्योदय से लगभग $duration पहले जागते हैं।';
  }

  @override
  String insightsWakeAfterSunrise(String duration) {
    return 'आप सूर्योदय के लगभग $duration बाद जागते हैं।';
  }

  @override
  String insightsDaysAsLong(String day) {
    return 'दिन $day जितने लंबे हैं।';
  }

  @override
  String insightsDaysShorter(String duration, String day) {
    return 'दिन $day से $duration छोटे हैं।';
  }

  @override
  String insightsDaysLonger(String duration, String day) {
    return 'दिन $day से $duration लंबे हैं।';
  }

  @override
  String insightsDayInYear(String day, int year) {
    return '$day $year';
  }

  @override
  String get insightsRegularity => 'नियमितता';

  @override
  String get insightsBedSpread => 'सोने के समय में फ़र्क';

  @override
  String get insightsWakeSpread => 'जागने के समय में फ़र्क';

  @override
  String insightsSpreadValue(String duration) {
    return '± $duration';
  }

  @override
  String get insightsSpreadSame => 'पहले जितना स्थिर';

  @override
  String insightsSpreadSteadier(String duration) {
    return '$duration ज़्यादा स्थिर';
  }

  @override
  String insightsSpreadLessSteady(String duration) {
    return '$duration कम स्थिर';
  }

  @override
  String get insightsSpreadNote =>
      'आम रात में कोई रात आपके औसत समय से कितना हटती है।';

  @override
  String get insightsStages => 'चरण';

  @override
  String insightsStagesNote(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count रातें',
      one: '$count रात',
    );
    return '$_temp0 · औसत रात';
  }

  @override
  String get insightsSleepDebt => 'नींद का कर्ज़';

  @override
  String get insightsDebtLastDays => 'पिछले 14 दिन';

  @override
  String get insightsDebtOverLastDays => 'पिछले 14 दिनों में';

  @override
  String get insightsDebtOverTheseDays => 'इन 14 दिनों में';

  @override
  String insightsDebtSemanticLastDays(String debt) {
    return 'पिछले 14 दिनों में नींद का कर्ज़: $debt';
  }

  @override
  String insightsDebtSemanticPeriod(String period, String debt) {
    return '$period में नींद का कर्ज़: $debt';
  }

  @override
  String insightsDebtNote(String goal) {
    return '$goal से कम की हर रात इसे बढ़ाती है; उससे ज़्यादा की हर रात इसका कुछ हिस्सा चुका देती है।';
  }

  @override
  String get insightsFactors => 'कारक';

  @override
  String get insightsLast90Days => 'पिछले 90 दिन';

  @override
  String get insightsFactorsWaiting =>
      'कोई कारक तब दिखता है जब पिछले 90 दिनों में उसके साथ 5 रातें और उसके बिना 5 रातें हों।';

  @override
  String get insightsFactorsIntro =>
      'हर कारक वाली आपकी रातें, उसके बिना वाली रातों की तुलना में। यह वजह नहीं, सिर्फ़ जो हुआ वह है।';

  @override
  String get insightsFactorBarsScore =>
      'बार: उन रातों का स्कोर, बिना वाली रातों की तुलना में। पढ़ने के लिए किसी पर टैप करें।';

  @override
  String get insightsFactorBarsTimeAsleep =>
      'बार: उन रातों में नींद के मिनट, बिना वाली रातों की तुलना में। पढ़ने के लिए किसी पर टैप करें।';

  @override
  String get insightsFactorActiveDay => 'सक्रिय दिन';

  @override
  String get insightsFactorWorkout => 'वर्कआउट';

  @override
  String get insightsFactorLateWorkout => 'देर से वर्कआउट';

  @override
  String get insightsTagCaffeineLate => 'देर से कैफ़ीन';

  @override
  String get insightsTagAlcohol => 'शराब';

  @override
  String get insightsTagLateMeal => 'देर से खाना';

  @override
  String get insightsTagExercise => 'व्यायाम';

  @override
  String get insightsTagStress => 'तनाव';

  @override
  String get insightsTagScreenInBed => 'बिस्तर में स्क्रीन';

  @override
  String get insightsTagNap => 'झपकी';

  @override
  String get insightsTagUnwell => 'तबीयत खराब';

  @override
  String get insightsTagInSentenceCaffeineLate => 'देर से कैफ़ीन';

  @override
  String get insightsTagInSentenceAlcohol => 'शराब';

  @override
  String get insightsTagInSentenceLateMeal => 'देर से खाना';

  @override
  String get insightsTagInSentenceExercise => 'व्यायाम';

  @override
  String get insightsTagInSentenceStress => 'तनाव';

  @override
  String get insightsTagInSentenceScreenInBed => 'बिस्तर में स्क्रीन';

  @override
  String get insightsTagInSentenceNap => 'झपकी';

  @override
  String get insightsTagInSentenceUnwell => 'तबीयत खराब';

  @override
  String get insightsNightsWithCaffeineLate => 'देर से कैफ़ीन वाली';

  @override
  String get insightsNightsWithAlcohol => 'शराब वाली';

  @override
  String get insightsNightsWithLateMeal => 'देर से खाने वाली';

  @override
  String get insightsNightsWithExercise => 'व्यायाम वाली';

  @override
  String get insightsNightsWithStress => 'तनाव वाली';

  @override
  String get insightsNightsWithScreenInBed => 'बिस्तर में स्क्रीन वाली';

  @override
  String get insightsNightsAfterNap => 'झपकी के बाद की';

  @override
  String get insightsNightsWhenUnwell => 'खराब तबीयत वाली';

  @override
  String get insightsNightsAfterActiveDay => 'सक्रिय दिन के बाद की';

  @override
  String get insightsNightsAfterWorkout => 'वर्कआउट के बाद की';

  @override
  String get insightsNightsAfterLateWorkout => 'देर से वर्कआउट के बाद की';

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
      other: '$count रातों',
      one: '$count रात',
    );
    String _temp1 = intl.Intl.selectLogic(score, {
      'lower': 'आपका स्कोर $points कम था',
      'higher': 'आपका स्कोर $points ज़्यादा था',
      'other': 'आपका स्कोर उतना ही था',
    });
    String _temp2 = intl.Intl.selectLogic(slept, {
      'less': 'आप $duration कम सोए',
      'more': 'आप $duration ज़्यादा सोए',
      'other': 'आप उतना ही सोए',
    });
    return '$nights $_temp0 में $_temp1 और $_temp2।';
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
      other: '$count रातों',
      one: '$count रात',
    );
    String _temp1 = intl.Intl.selectLogic(score, {
      'lower': 'आपका स्कोर $points कम था',
      'higher': 'आपका स्कोर $points ज़्यादा था',
      'other': 'आपका स्कोर उतना ही था',
    });
    String _temp2 = intl.Intl.selectLogic(slept, {
      'less': 'आप $duration कम सोए',
      'more': 'आप $duration ज़्यादा सोए',
      'other': 'आप उतना ही सोए',
    });
    return '$source से। $nights $_temp0 में $_temp1 और $_temp2।';
  }

  @override
  String insightsFactorProgressWith(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total रातें',
      one: '$total रात',
    );
    return 'इसके साथ $count/$_temp0';
  }

  @override
  String insightsFactorProgressWithout(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total रातें',
      one: '$total रात',
    );
    return 'इसके बिना $count/$_temp0';
  }

  @override
  String insightsGatheringOne(String first) {
    return '$first के लिए अभी रातें जुट रही हैं।';
  }

  @override
  String insightsGatheringTwo(String first, String second) {
    return '$first और $second के लिए अभी रातें जुट रही हैं।';
  }

  @override
  String insightsGatheringMore(String first, String second, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count और टैग',
      one: '$count और टैग',
    );
    return '$first, $second और $_temp0 के लिए अभी रातें जुट रही हैं।';
  }

  @override
  String get journalTitle => 'डायरी';

  @override
  String get journalAddNight => 'रात जोड़ें';

  @override
  String get journalDeleteFailed => 'रात नहीं हटा सके। फिर से कोशिश करें।';

  @override
  String get journalLoadFailedTitle => 'आपकी रातें नहीं खुल सकीं';

  @override
  String get journalLoadFailedMessage => 'इस फ़ोन पर कुछ गड़बड़ हो गई।';

  @override
  String get journalTryAgain => 'फिर से कोशिश करें';

  @override
  String get journalEmptyTitle => 'अभी कोई रात नहीं';

  @override
  String get journalEmptyMessage => 'आपकी रातें यहां जमा होंगी, हर सुबह एक।';

  @override
  String journalMonthAverages(int score, String duration) {
    return 'औसत $score · $duration';
  }

  @override
  String get journalDelete => 'हटाएं';

  @override
  String get journalManual => 'मैन्युअल';

  @override
  String get journalEditNight => 'रात बदलें';

  @override
  String get journalAddNightMessage =>
      'सोने और जागने के समय से आंशिक स्कोर मिलता है।';

  @override
  String get journalEditNightMessage => 'आपने जोड़ी · आंशिक स्कोर';

  @override
  String get journalSave => 'सेव करें';

  @override
  String get journalDeleteNight => 'रात हटाएं';

  @override
  String get journalWakeNotAfterBed =>
      'जागने का समय सोने के समय के बाद होना चाहिए';

  @override
  String journalTooLong(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'एक रात ज़्यादा से ज़्यादा $hours घंटे की हो सकती है',
      one: 'एक रात ज़्यादा से ज़्यादा $hours घंटे की हो सकती है',
    );
    return '$_temp0';
  }

  @override
  String get journalInFuture => 'यह रात अभी खत्म नहीं हुई है';

  @override
  String get journalWokeUpOn => 'जागने का दिन';

  @override
  String journalDayTaken(String day) {
    return '$day को आपकी एक रात पहले से है';
  }

  @override
  String get journalOpenIt => 'उसे खोलें';

  @override
  String get journalBedTime => 'सोने का समय';

  @override
  String get journalWakeTime => 'जागने का समय';

  @override
  String journalInBed(String duration) {
    return '$duration बिस्तर में';
  }

  @override
  String get journalSaveFailed => 'रात सेव नहीं हो सकी। फिर से कोशिश करें।';

  @override
  String get journalWokeUpOnMessage =>
      'रात उस दिन की गिनी जाती है जिस दिन आप जागे।';

  @override
  String get journalDone => 'हो गया';

  @override
  String get journalToday => 'आज';

  @override
  String get journalYesterday => 'कल';

  @override
  String get languageTitle => 'भाषा';

  @override
  String get languagePhone => 'फ़ोन की भाषा';

  @override
  String languagePhoneNow(String language) {
    return 'फ़ोन की भाषा ($language)';
  }

  @override
  String get languageSaveFailed => 'भाषा सेव नहीं हो सकी।';

  @override
  String get nightTagCaffeineLate => 'देर से कैफ़ीन';

  @override
  String get nightTagAlcohol => 'शराब';

  @override
  String get nightTagLateMeal => 'देर से खाना';

  @override
  String get nightTagExercise => 'व्यायाम';

  @override
  String get nightTagStress => 'तनाव';

  @override
  String get nightTagScreenInBed => 'बिस्तर में स्क्रीन';

  @override
  String get nightTagNap => 'झपकी';

  @override
  String get nightTagUnwell => 'तबीयत खराब';

  @override
  String get nightTargetsReadFailed => 'आपके नींद के लक्ष्य पढ़े नहीं जा सके।';

  @override
  String get nightTargetsSaveFailed => 'आपके नींद के लक्ष्य सेव नहीं हो सके।';

  @override
  String get nightSettingsSection => 'नींद';

  @override
  String get nightSleepGoal => 'नींद का लक्ष्य';

  @override
  String get nightWakeUpBy => 'कब तक जागना है';

  @override
  String nightWakeOutOfRange(String earliest, String latest) {
    return 'जागने का समय $earliest और $latest के बीच होना चाहिए।';
  }

  @override
  String nightGoalTooLong(String longest) {
    return 'नींद का लक्ष्य ज़्यादा से ज़्यादा $longest हो सकता है।';
  }

  @override
  String get nightBed => 'सोने का समय';

  @override
  String get nightBedSubtitle => 'आपके लक्ष्य और स्मार्ट विंडो से';

  @override
  String get nightSave => 'सेव करें';

  @override
  String nightActivityWakeUpBy(String time) {
    return '$time तक जागें';
  }

  @override
  String nightActivitySmartFrom(String time) {
    return '$time से स्मार्ट';
  }

  @override
  String get nightActivitySnoozed => 'स्नूज़ किया गया';

  @override
  String nightActivityRingsAgainAt(String time) {
    return '$time पर फिर बजेगा';
  }

  @override
  String get nightActivityGoodMorning => 'सुप्रभात';

  @override
  String nightActivityWakeUpByRangAt(String wake, String rang) {
    return '$wake तक जागें · $rang पर बजा';
  }

  @override
  String get nightActivityTapToEnd => 'अपनी रात खत्म करने के लिए टैप करें';

  @override
  String nightActivitySnooze(String duration) {
    return 'स्नूज़ $duration';
  }

  @override
  String get nightActivityStop => 'बंद करें';

  @override
  String get onboardingContinue => 'जारी रखें';

  @override
  String get onboardingNotNow => 'अभी नहीं';

  @override
  String get onboardingTryAgain => 'फिर से कोशिश करें';

  @override
  String get onboardingSave => 'सेव करें';

  @override
  String get onboardingBack => 'वापस';

  @override
  String get onboardingHaveAccount => 'मेरा पहले से खाता है';

  @override
  String onboardingSystemAsksNext(String system) {
    return 'आगे $system पूछेगा।';
  }

  @override
  String get onboardingStoreAppleHealth => 'Apple Health';

  @override
  String get onboardingStoreHealthApp => 'स्वास्थ्य';

  @override
  String get onboardingStoreHealthConnect => 'Health Connect';

  @override
  String get onboardingFinishSignInFailed => 'साइन इन पूरा नहीं हो सका।';

  @override
  String get onboardingWelcomeTitle => 'नींद, नरमी से मापी गई';

  @override
  String get onboardingWelcomeBody =>
      'Puff आपके साथ आपकी रातों को समझेगा। कुछ सवाल, और आप आज रात से शुरू करें।';

  @override
  String get onboardingWelcomeStart => 'शुरू करें';

  @override
  String get onboardingReasonsTitle => 'आप यहां किस लिए आए हैं?';

  @override
  String get onboardingReasonsSubtitle =>
      'जो भी लागू हों, सब चुनें। आपका प्लान इन्हीं के हिसाब से बनेगा।';

  @override
  String get onboardingReasonFallingAsleep => 'नींद आना';

  @override
  String get onboardingReasonSleepingThrough => 'पूरी रात सोना';

  @override
  String get onboardingReasonWakingRested => 'तरोताज़ा होकर जागना';

  @override
  String get onboardingReasonUnderstandingSleep => 'अपनी नींद समझना';

  @override
  String get onboardingReasonSnoring => 'खर्राटे';

  @override
  String get onboardingFactorsTitle => 'आपकी नींद पर किसका असर पड़ता है?';

  @override
  String get onboardingFactorsSubtitle =>
      'जो भी लागू हों, चुनें। आपके सुझाव और Puff किन बातों को सुनेगा, यहीं से तय होता है।';

  @override
  String get onboardingFactorStress => 'तनाव';

  @override
  String get onboardingFactorSnoring => 'खर्राटे';

  @override
  String get onboardingFactorLateScreens => 'देर तक स्क्रीन';

  @override
  String get onboardingFactorIrregularSchedule => 'अनियमित दिनचर्या';

  @override
  String get onboardingFactorRacingThoughts => 'मन में चलते विचार';

  @override
  String get onboardingFactorTemperature => 'तापमान';

  @override
  String get onboardingFactorPartner => 'पार्टनर';

  @override
  String get onboardingFactorChildren => 'बच्चे';

  @override
  String get onboardingFactorPet => 'पालतू जानवर';

  @override
  String get onboardingFactorNoise => 'शोर';

  @override
  String get onboardingFactorBathroomBreaks => 'बाथरूम जाना';

  @override
  String get onboardingFactorCaffeine => 'कैफ़ीन';

  @override
  String get onboardingFactorAlcohol => 'शराब';

  @override
  String get onboardingSexTitle => 'आपका लिंग क्या है?';

  @override
  String get onboardingSexSubtitle =>
      'ज़िंदगी भर में नींद अलग-अलग तरह से बदलती है। इससे सिर्फ़ आपकी इनसाइट्स बेहतर होती हैं।';

  @override
  String get onboardingSexFemale => 'महिला';

  @override
  String get onboardingSexMale => 'पुरुष';

  @override
  String get onboardingSexNotSaid => 'नहीं बताना चाहते';

  @override
  String get onboardingAgeTitle => 'आपकी उम्र क्या है?';

  @override
  String get onboardingAgeSubtitle =>
      'उम्र के साथ बदलता है कि आपको कितनी नींद चाहिए।';

  @override
  String onboardingAgeUnit(int age) {
    String _temp0 = intl.Intl.pluralLogic(
      age,
      locale: localeName,
      other: 'साल',
      one: 'साल',
    );
    return '$_temp0';
  }

  @override
  String get onboardingAgeNotSaid => 'नहीं बताना चाहते';

  @override
  String get onboardingConsentTitle => 'आपकी नींद का डेटा';

  @override
  String get onboardingConsentProcessTitle => 'हम क्या प्रोसेस करते हैं';

  @override
  String onboardingConsentProcessBody(String store) {
    return 'रात में आप कैसे हिलते-डुलते हैं और आपके कमरे में कैसी आवाज़ें होती हैं, आपके जवाब और, अगर आप अनुमति दें, तो $store।';
  }

  @override
  String get onboardingConsentWhereTitle => 'यह कहां जाता है';

  @override
  String get onboardingConsentWhereBody =>
      'हर रात का बैकअप आपके खाते में होता है और यह GoodNight के नींद मॉडल को ट्रेन करने में मदद करती है। ट्रेनिंग में रात की आवाज़ों की छोटी रिकॉर्डिंग भी जाती हैं, भले ही आप ‘क्लिप सेव करें’ बंद कर दें, और तकनीकी नोट्स भी जाते हैं, जैसे ऐप कब खुला था या उसने कब आवाज़ चलाई, कॉल जैसी रुकावटें और आपके फ़ोन का वॉल्यूम।';

  @override
  String get onboardingConsentAnalyticsTitle =>
      'इस्तेमाल और क्रैश रिपोर्ट चालू हैं';

  @override
  String onboardingConsentAnalyticsBody(String store) {
    return 'ये किसी रैंडम ID से जुड़ी होती हैं, आपके नाम से नहीं। सहमति देने पर आपके फ़ोन से मापी गई रातों के नतीजे और हर रात का स्रोत भी जुड़ते हैं, $store के मान या रिकॉर्डिंग कभी नहीं। आप इन्हें सेटिंग्स में बंद कर सकते हैं।';
  }

  @override
  String get onboardingConsentAgree => 'सहमत हूं और जारी रखें';

  @override
  String get onboardingConsentPolicy => 'निजता नीति पढ़ें';

  @override
  String get onboardingConsentReadOn => 'आगे पढ़ें';

  @override
  String get onboardingConsentNotReady =>
      'अभी तैयार नहीं? आपकी सहमति तक आपके जवाब इसी फ़ोन पर रहते हैं।';

  @override
  String get onboardingConsentFailed =>
      'आपकी सहमति सेव नहीं हो सकी। फिर से कोशिश करें।';

  @override
  String get onboardingHealthPastTitle => 'आपकी पिछली रातें';

  @override
  String onboardingHealthPastBody(String store) {
    return 'GoodNight वे रातें पढ़ता है जो $store में पहले से हैं, ताकि आपका प्लान उन्हीं से शुरू हो।';
  }

  @override
  String get onboardingHealthStagesTitle => 'आपकी घड़ी से चरण';

  @override
  String get onboardingHealthStagesBodyApple =>
      'सोते समय Apple Watch पहनें, तो उसके चरण और हृदय गति भी जुड़ जाएंगे।';

  @override
  String get onboardingHealthStagesBodyAndroid =>
      'सोते समय घड़ी या बैंड पहनें, तो उसके चरण और हृदय गति भी जुड़ जाएंगे।';

  @override
  String get onboardingHealthReadOnlyTitle => 'सिर्फ़ पढ़ना';

  @override
  String get onboardingHealthReadOnlyBody =>
      'घड़ी नहीं है? GoodNight उसके बिना भी काम करता है।';

  @override
  String onboardingHealthAllow(String store) {
    return '$store की अनुमति दें';
  }

  @override
  String get onboardingSleepSoFarTitle => 'अब तक आपकी नींद';

  @override
  String onboardingSleepSoFarSubtitle(String store) {
    return '$store से। बदलने के लिए किसी समय पर टैप करें।';
  }

  @override
  String get onboardingSleepSoFarConfirm => 'सही लग रहा है';

  @override
  String get onboardingUsualSleepTitle => 'आप आमतौर पर कब सोते हैं?';

  @override
  String get onboardingUsualSleepSubtitle => 'आप इन्हें कभी भी बदल सकते हैं।';

  @override
  String onboardingNoHistory(String store) {
    return '$store से अभी नींद का कोई इतिहास नहीं है, इसलिए अपने आम समय से शुरू करें।';
  }

  @override
  String get onboardingBedTime => 'सोने का समय';

  @override
  String get onboardingWakeTime => 'जागने का समय';

  @override
  String onboardingGoalLine(String goal) {
    return '$goal नींद · आपका लक्ष्य';
  }

  @override
  String get onboardingGoalNote => 'आप इसे सेटिंग्स में बदल सकते हैं।';

  @override
  String onboardingHealthNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'आपकी पिछली $count रातें',
      one: 'आपकी पिछली रात',
    );
    return '$_temp0';
  }

  @override
  String onboardingHealthSource(String store, String source) {
    return '$store · $source';
  }

  @override
  String get onboardingInBedOnAverage => 'औसतन बिस्तर में';

  @override
  String get onboardingUsualBedTime => 'सोने का आम समय';

  @override
  String get onboardingUsualWakeTime => 'जागने का आम समय';

  @override
  String onboardingChartNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'पिछली $count रातें',
      one: 'पिछली रात',
    );
    return '$_temp0';
  }

  @override
  String onboardingChartSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'पिछली $count रातों के सोने और जागने का समय',
      one: 'पिछली रात के सोने और जागने का समय',
    );
    return '$_temp0';
  }

  @override
  String onboardingHealthSays(String time) {
    return 'स्वास्थ्य के अनुसार $time। जो सही लगे, वह चुनें।';
  }

  @override
  String onboardingTimeSemantics(String label, String time) {
    return '$label, $time';
  }

  @override
  String get onboardingWatchTitle => 'क्या आप सोते समय घड़ी पहनते हैं?';

  @override
  String onboardingWatchSubtitle(String store) {
    return 'GoodNight इसे $store से पढ़ता है।';
  }

  @override
  String get onboardingWatchPhoneOnly => 'नहीं, सिर्फ़ मेरा फ़ोन';

  @override
  String get onboardingWatchApple => 'Apple Watch';

  @override
  String get onboardingWatchOther => 'कोई और घड़ी या बैंड';

  @override
  String get onboardingWatchAny => 'घड़ी या बैंड';

  @override
  String get onboardingWatchNote =>
      'घड़ी के साथ, चरण घड़ी से आते हैं और आवाज़ें फ़ोन से।';

  @override
  String get onboardingTourMorningTitle => 'हर सुबह, एक छोटा रीप्ले';

  @override
  String get onboardingTourMorningBody =>
      'आपकी रात कुछ ही सेकंड में दोबारा चलती है, फिर रिपोर्ट तैयार हो जाती है।';

  @override
  String get onboardingListeningFailed => 'आपके कमरे को सुना नहीं जा सका।';

  @override
  String get onboardingListeningTitle => 'चलिए, आपके कमरे को सुनें';

  @override
  String get onboardingListeningTryIt =>
      'अभी आज़माएं: कुछ बोलें या ताली बजाएं। लेवल बढ़ता देखें।';

  @override
  String get onboardingListeningAllow => 'माइक्रोफ़ोन की अनुमति दें';

  @override
  String get onboardingListeningRefusedTitle => 'Puff आपका कमरा नहीं सुन सकता';

  @override
  String get onboardingListeningRefusedBody =>
      'माइक्रोफ़ोन के बिना फ़ोन आपकी रातें नहीं सुन सकता। आप बाद में सेटिंग्स में इसकी अनुमति दे सकते हैं।';

  @override
  String get onboardingListeningPrompt => 'खांसें, बोलें या कोई आवाज़ करें।';

  @override
  String get onboardingRoomLevelUnknown => 'कमरे का लेवल पता नहीं';

  @override
  String onboardingRoomLevel(int level) {
    String _temp0 = intl.Intl.pluralLogic(
      level,
      locale: localeName,
      other: 'कमरे का लेवल $level डेसिबल',
      one: 'कमरे का लेवल $level डेसिबल',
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
  String get onboardingOpenSettings => 'सेटिंग्स खोलें';

  @override
  String onboardingRoomRests(int level) {
    return 'आपके कमरे का शांत लेवल $level dB है';
  }

  @override
  String get onboardingRoomRestsNote =>
      'रात में Puff उससे ऊपर उठने वाली आवाज़ें दर्ज करता है।';

  @override
  String get onboardingAlarmSaveFailed => 'आपका अलार्म सेव नहीं हो सका।';

  @override
  String get onboardingWakeUpBy => 'कब तक जागना है';

  @override
  String onboardingWakeUpBySemantics(String time) {
    return '$time तक जागना है';
  }

  @override
  String get onboardingWindowOff => 'बंद';

  @override
  String onboardingAlarmAtWake(String wake) {
    return '$wake पर, गहरी नींद में भी।';
  }

  @override
  String onboardingAlarmBetween(String from, String wake) {
    return '$from और $wake के बीच, आपके सबसे हल्के पल में।';
  }

  @override
  String onboardingBedStays(String bed, String goal) {
    return 'आपके $goal के लिए सोने का समय $bed ही रहेगा।';
  }

  @override
  String onboardingBedMoves(String bed, String goal) {
    return 'सोने का समय $bed हो जाएगा, ताकि आपकी $goal की नींद फिर भी पूरी हो।';
  }

  @override
  String onboardingNeverAfter(String wake) {
    return '$wake के बाद कभी नहीं।';
  }

  @override
  String get onboardingSetAlarm => 'अलार्म सेट करें';

  @override
  String get onboardingWakeSheetMessage =>
      'स्मार्ट वेक पहले बज सकता है, बाद में कभी नहीं।';

  @override
  String onboardingWakeOutOfRange(String earliest, String latest) {
    return 'जागने का समय $earliest और $latest के बीच होना चाहिए।';
  }

  @override
  String onboardingBedOutOfRange(String earliest, String latest) {
    return 'सोने का समय $earliest और $latest के बीच होना चाहिए।';
  }

  @override
  String get onboardingFirstMixTitle => 'अभी तक यही चल रहा था।';

  @override
  String get onboardingFirstMixBody =>
      'इसे अपना बनाएं: कोई साउंड अंदर या बाहर खींचें, वॉल्यूम सेट करने के लिए उस पर टैप करें। आप इसे तुरंत सुनेंगे, और यह आपके पहले मिक्स के रूप में सेव हो जाएगा।';

  @override
  String get onboardingNudgeOff => 'सोने का रिमाइंडर बंद';

  @override
  String get onboardingNudgeTitle => 'सोने से पहले एक रिमाइंडर';

  @override
  String onboardingNudgeNoteTitle(String time) {
    return '$time पर एक हल्की-सी याद';
  }

  @override
  String onboardingNudgeLeadHalfHour(String bed) {
    return 'आपके सोने के समय $bed से आधा घंटा पहले।';
  }

  @override
  String onboardingNudgeLeadHour(String bed) {
    return 'आपके सोने के समय $bed से एक घंटा पहले।';
  }

  @override
  String onboardingNudgeLeadMinutes(int minutes, String bed) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'आपके सोने के समय $bed से $minutes मिनट पहले।',
      one: 'आपके सोने के समय $bed से $minutes मिनट पहले।',
    );
    return '$_temp0';
  }

  @override
  String get onboardingNudgeOnlyTitle => 'सिर्फ़ यही एक';

  @override
  String get onboardingNudgeOnlyBody =>
      'कोई खबर नहीं, कोई ऑफ़र नहीं। सिर्फ़ आपका सेट किया रिमाइंडर।';

  @override
  String get onboardingNudgeChangeTitle => 'आप जब चाहें बदलें';

  @override
  String get onboardingNudgeChangeBody =>
      'इसे कभी भी सेटिंग्स में बदलें या बंद करें।';

  @override
  String get onboardingNudgeAllow => 'सूचनाओं की अनुमति दें';

  @override
  String get onboardingNudgeDeclined =>
      'अभी कोई रिमाइंडर नहीं। इसे कभी भी सेटिंग्स › सूचनाएं में चालू करें।';

  @override
  String get onboardingNudgeOffTitle => 'सूचनाएं बंद हैं';

  @override
  String onboardingNudgeOffBody(String system, String time) {
    return 'आपने अलार्म के समय इन्हें बंद किया था। $system सेटिंग्स में इन्हें चालू करें, और रिमाइंडर $time पर आएगा।';
  }

  @override
  String get onboardingNudgeTurnOn => 'चालू करें';

  @override
  String get onboardingLocationRealTitle => 'असली आसमान';

  @override
  String get onboardingLocationRealBody =>
      'आज रात का नज़ारा आपके सूर्यास्त के साथ ढलता है और आपके सूर्योदय के साथ जागता है।';

  @override
  String get onboardingLocationMorningTitle => 'सुबह की रोशनी';

  @override
  String get onboardingLocationMorningBody =>
      'हर सुबह बताती है कि सूरज कब निकला, ताकि आप जल्दी धूप ले सकें।';

  @override
  String get onboardingLocationSeasonsTitle => 'आपके मौसम';

  @override
  String get onboardingLocationSeasonsBody =>
      'इनसाइट्स आपके दिनों की लंबाई को आपकी नींद के साथ दिखाता है।';

  @override
  String get onboardingLocationFromZone => 'आपके टाइम ज़ोन से';

  @override
  String get onboardingLocationTitle => 'आपका अपना आसमान';

  @override
  String get onboardingLocationAllow => 'लोकेशन की अनुमति दें';

  @override
  String onboardingLocationPrivacy(String system) {
    return 'सिर्फ़ आप मोटे तौर पर कहां हैं, और यह इसी फ़ोन पर रहता है। आगे $system पूछेगा।';
  }

  @override
  String get onboardingLocationRefused =>
      'ऐसे भी चलेगा। सेटिंग्स › सूरज के समय बाद में आपकी लोकेशन इस्तेमाल कर सकता है।';

  @override
  String onboardingLocationRefusedCity(String city) {
    return 'ऐसे भी चलेगा। सूर्योदय और सूर्यास्त आपके टाइम ज़ोन, $city, से आएंगे। सेटिंग्स › सूरज के समय बाद में आपकी लोकेशन इस्तेमाल कर सकता है।';
  }

  @override
  String onboardingLocationSkyLabel(String month, String dayLength) {
    return '$month · $dayLength';
  }

  @override
  String get onboardingBuildingTitle => 'आपका प्लान बन रहा है';

  @override
  String get onboardingBuildingBody => 'आपके जवाबों से, एक-एक कदम।';

  @override
  String get onboardingSeeMyPlan => 'मेरा प्लान देखें';

  @override
  String onboardingPlanTargets(String wake, String goal) {
    return 'जागना $wake, $goal नींद';
  }

  @override
  String onboardingPlanTargetsResult(String bed, String lightsOut) {
    return '$bed पर बिस्तर, $lightsOut तक लाइट बंद';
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
      other: '$count और',
      one: '$count और',
    );
    return '$first, $second, $third और $_temp0';
  }

  @override
  String onboardingPlanConcernsResult(int count, String countWord) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'आपकी रिपोर्ट इन सभी $countWord पर नज़र रखती है',
      two: 'आपकी रिपोर्ट दोनों पर नज़र रखती है',
      one: 'आपकी रिपोर्ट इस पर नज़र रखती है',
    );
    return '$_temp0';
  }

  @override
  String onboardingPlanCountWord(String count) {
    String _temp0 = intl.Intl.selectLogic(count, {
      '3': 'तीन',
      '4': 'चार',
      '5': 'पांच',
      '6': 'छह',
      '7': 'सात',
      '8': 'आठ',
      '9': 'नौ',
      '10': 'दस',
      'other': '$count',
    });
    return '$_temp0';
  }

  @override
  String onboardingPlanRoomResult(int level) {
    return 'Puff $level dB से ऊपर की आवाज़ें दर्ज करता है';
  }

  @override
  String onboardingPlanWatch(int count, String source) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$source, पिछली $count रातें',
      one: '$source, पिछली रात',
    );
    return '$_temp0';
  }

  @override
  String onboardingPlanWatchAverage(String asleep) {
    return 'औसतन $asleep';
  }

  @override
  String onboardingPlanWatchAverageGain(String asleep, String gain) {
    return 'औसतन $asleep · $gain और पाना है';
  }

  @override
  String onboardingPlanSunrise(String time) {
    return 'आपके यहां सूर्योदय $time';
  }

  @override
  String onboardingPlanSmartWindow(String from, String wake) {
    return 'स्मार्ट विंडो $from – $wake';
  }

  @override
  String onboardingPlanWakeAt(String wake) {
    return '$wake पर जागना';
  }

  @override
  String get onboardingConcernFallingAsleep => 'नींद आना';

  @override
  String get onboardingConcernWakingAtNight => 'रात में जागना';

  @override
  String get onboardingConcernWakingTired => 'थककर जागना';

  @override
  String get onboardingConcernSnoring => 'खर्राटे';

  @override
  String get onboardingConcernUnderstandingSleep => 'अपनी नींद समझना';

  @override
  String get onboardingConcernStress => 'तनाव';

  @override
  String get onboardingConcernLateScreens => 'देर तक स्क्रीन';

  @override
  String get onboardingConcernIrregularSchedule => 'अनियमित दिनचर्या';

  @override
  String get onboardingConcernRacingThoughts => 'मन में चलते विचार';

  @override
  String get onboardingConcernTemperature => 'कमरे का तापमान';

  @override
  String get onboardingConcernPartner => 'पार्टनर';

  @override
  String get onboardingConcernChildren => 'बच्चे';

  @override
  String get onboardingConcernPet => 'पालतू जानवर';

  @override
  String get onboardingConcernNoise => 'शोर';

  @override
  String get onboardingConcernBathroomBreaks => 'बाथरूम जाना';

  @override
  String get onboardingConcernCaffeine => 'देर से कैफ़ीन';

  @override
  String get onboardingConcernAlcohol => 'शराब';

  @override
  String get onboardingSummaryChapter => 'अध्याय 3 · आपका प्लान';

  @override
  String get onboardingSummaryTitle => 'आपका प्लान';

  @override
  String onboardingSummaryReminder(String time) {
    return '$time पर सोने का रिमाइंडर';
  }

  @override
  String get onboardingStagesApple => 'आपकी Apple Watch से चरण';

  @override
  String get onboardingStagesWatch => 'आपकी घड़ी से चरण';

  @override
  String get onboardingSoundsPhone => 'फ़ोन से आवाज़ें';

  @override
  String get onboardingMovementPhone => 'गद्दे पर रखे फ़ोन से हलचल';

  @override
  String get onboardingJournalNights => 'डायरी में आपकी जोड़ी रातें';

  @override
  String get onboardingJournalMicOff =>
      'माइक्रोफ़ोन बंद है, इसलिए फ़ोन मापता नहीं';

  @override
  String get onboardingEveryNight => 'हर रात';

  @override
  String onboardingGoalPerNight(String goal) {
    return 'हर रात $goal';
  }

  @override
  String onboardingSmartFrom(String time) {
    return '$time से स्मार्ट';
  }

  @override
  String get onboardingSignInFailed => 'साइन इन नहीं हो सका।';

  @override
  String get onboardingSignInTitle => 'अपनी रातें संभालकर रखें';

  @override
  String get onboardingSignInBody =>
      'आपकी रातें और सब्सक्रिप्शन आपके खाते के साथ रहती हैं, इस फ़ोन पर भी और अगले पर भी।';

  @override
  String get onboardingSignInApple => 'Apple से साइन इन करें';

  @override
  String get onboardingSignInGoogle => 'Google से जारी रखें';

  @override
  String get onboardingSignInEmail => 'ईमेल से जारी रखें';

  @override
  String get onboardingSoundsGathering => 'रात के साउंड जुटा रहे हैं';

  @override
  String get onboardingSoundsOfflineTitle => 'साउंड के लिए कनेक्शन चाहिए';

  @override
  String get onboardingSoundsFailedTitle => 'साउंड लोड नहीं हो सके';

  @override
  String get onboardingSoundsOfflineBody =>
      'GoodNight अपने रात के साउंड एक बार डाउनलोड करता है। फिर वे ऑफ़लाइन चलते हैं।';

  @override
  String get onboardingSoundsFailedBody =>
      'GoodNight थोड़ी देर में खुद फिर से कोशिश करेगा।';

  @override
  String onboardingTrialTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'आपकी पहली $count रातें मुफ़्त हैं',
      one: 'आपकी पहली रात मुफ़्त है',
    );
    return '$_temp0';
  }

  @override
  String get onboardingTrialTonight => 'आज रात';

  @override
  String onboardingTrialNight(int night) {
    return 'रात $night';
  }

  @override
  String get onboardingTrialOpensTitle => 'आज रात: सब कुछ खुल जाता है';

  @override
  String get onboardingTrialOpensLine => 'आज आपको कुछ नहीं देना है।';

  @override
  String onboardingTrialReminderTitle(int night) {
    return 'रात $night: हम याद दिलाएंगे';
  }

  @override
  String get onboardingTrialReminderLine =>
      'खत्म होने से दो दिन पहले एक सूचना।';

  @override
  String get onboardingTrialCheckDate => 'सेटिंग्स में तारीख देखें।';

  @override
  String onboardingTrialPlanTitle(int night) {
    return 'रात $night के बाद: आपका प्लान शुरू होता है';
  }

  @override
  String get onboardingTrialPlanLine =>
      'उससे पहले कभी भी रद्द करें, कुछ भी चार्ज नहीं होगा।';

  @override
  String onboardingTrialTryFor(String price) {
    return '$price में आज़माएं';
  }

  @override
  String onboardingTrialNightsLabel(int count, int reminder) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'आज रात से $count मुफ़्त रातें, रात $reminder को एक याद के साथ।',
      one: 'आज रात से 1 मुफ़्त रात, रात $reminder को एक याद के साथ।',
    );
    return '$_temp0';
  }

  @override
  String onboardingTrialNightsLabelNoReminder(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'आज रात से $count मुफ़्त रातें।',
      one: 'आज रात से 1 मुफ़्त रात।',
    );
    return '$_temp0';
  }

  @override
  String get reminderChannelName => 'सोने का रिमाइंडर';

  @override
  String get reminderChannelDescription => 'सोने के तय समय से पहले एक याद।';

  @override
  String get reminderNotificationTitle => 'अब आराम का समय';

  @override
  String reminderNotificationBody(String time, String goal) {
    return '$time पर सोने से आपका $goal का लक्ष्य पूरा होगा।';
  }

  @override
  String get reminderUnreadable =>
      'सोने का रिमाइंडर पढ़ा नहीं जा सका। डिफ़ॉल्ट दिखा रहे हैं।';

  @override
  String get reminderNotSaved => 'सोने का रिमाइंडर सेव नहीं हो सका।';

  @override
  String get reminderSection => 'सूचनाएं';

  @override
  String get reminderTitle => 'सोने का रिमाइंडर';

  @override
  String get reminderOff => 'बंद';

  @override
  String get reminderNotificationsOff =>
      'सूचनाएं बंद हैं: रिमाइंडर नहीं दिख सकता।';

  @override
  String reminderSheetMessage(String time) {
    return '$time पर सोने से पहले, आपके जागने के समय और नींद के लक्ष्य के हिसाब से।';
  }

  @override
  String reminderAt(String time) {
    return '$time पर';
  }

  @override
  String get reminderRemindMe => 'याद दिलाएं';

  @override
  String reminderLeadBefore(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes मिनट पहले',
      one: '$minutes मिनट पहले',
    );
    return '$_temp0';
  }

  @override
  String get reminderRefusedTitle => 'सूचनाएं बंद हैं';

  @override
  String reminderRefusedMessage(String system) {
    return 'आपका रिमाइंडर चालू है, पर जब तक सूचनाओं की अनुमति नहीं मिलती, $system उसे नहीं दिखाएगा।';
  }

  @override
  String get reminderTurnOn => 'चालू करें';

  @override
  String get reminderNotNow => 'अभी नहीं';

  @override
  String get reviewTitle => 'GoodNight पसंद आ रहा है?';

  @override
  String get reviewMessage => 'आपका जवाब हमें बेहतर बनने में मदद करता है।';

  @override
  String get reviewYes => 'हां!';

  @override
  String get reviewNo => 'ज़्यादा नहीं';

  @override
  String get reviewClose => 'बंद करें';

  @override
  String get reviewThanksTitle => 'बताने के लिए धन्यवाद';

  @override
  String get reviewThanksMessage =>
      'बताएं क्या बेहतर करें, हम उस पर ध्यान देंगे।';

  @override
  String get reviewWriteToUs => 'हमें लिखें';

  @override
  String get soundsSettingsUnreadable =>
      '‘क्लिप सेव करें’ सेटिंग पढ़ी नहीं जा सकी। डिफ़ॉल्ट दिखा रहे हैं।';

  @override
  String get soundsSettingsNotSaved =>
      '‘क्लिप सेव करें’ सेटिंग सेव नहीं हो सकी।';

  @override
  String get soundsSettingsSection => 'रात की आवाज़ें';

  @override
  String get soundsSaveClips => 'क्लिप सेव करें';

  @override
  String get soundsSaveClipsSubtitle =>
      'दोनों ही सूरत में आवाज़ें दर्ज होती हैं और रिकॉर्डिंग GoodNight को ट्रेन करने के लिए भेजी जाती हैं';

  @override
  String get soundsQuestionsTitle => 'Puff को सीखने में मदद करें';

  @override
  String soundsQuestionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'तीन आवाज़ें जिनके बारे में हम पक्का नहीं थे।',
      two: 'दो आवाज़ें जिनके बारे में हम पक्का नहीं थे।',
      one: 'एक आवाज़ जिसके बारे में हम पक्का नहीं थे।',
    );
    return '$_temp0';
  }

  @override
  String get soundsStopClip => 'क्लिप रोकें';

  @override
  String get soundsPlayClip => 'क्लिप चलाएं';

  @override
  String get soundsQuestionsThanks =>
      'धन्यवाद! इससे Puff को सीखने में मदद मिलती है।';

  @override
  String get soundsYes => 'हां';

  @override
  String get soundsNo => 'नहीं';

  @override
  String get soundsWhatWasIt => 'यह क्या था?';

  @override
  String get soundsSomethingElse => 'कुछ और';

  @override
  String get soundsAskSnoring => 'क्या ये खर्राटे थे?';

  @override
  String get soundsAskCough => 'क्या यह खांसी थी?';

  @override
  String get soundsAskSpeech => 'क्या यह बड़बड़ाना था?';

  @override
  String get soundsAskNoise => 'क्या यह कोई तेज़ आवाज़ थी?';

  @override
  String get soundsKindSnoring => 'खर्राटे';

  @override
  String get soundsKindCough => 'खांसी';

  @override
  String get soundsKindSpeech => 'बड़बड़ाना';

  @override
  String get soundsKindNoise => 'तेज़ आवाज़';

  @override
  String soundsSeconds(int seconds) {
    return '$seconds सेकंड';
  }

  @override
  String soundsGroupLine(String kind, String amount) {
    return '$kind · $amount';
  }

  @override
  String soundsGroupLineUnknown(String kind, String amount) {
    return '$kind · $amount · प्रकार पता नहीं';
  }

  @override
  String get soundsChipAll => 'सभी';

  @override
  String get soundsChipNoise => 'शोर';

  @override
  String get soundsNoClipsSnoring => 'खर्राटों की कोई क्लिप नहीं बची।';

  @override
  String get soundsNoClipsCough => 'खांसी की कोई क्लिप नहीं बची।';

  @override
  String get soundsNoClipsSpeech => 'बड़बड़ाने की कोई क्लिप नहीं बची।';

  @override
  String get soundsNoClipsNoise => 'तेज़ आवाज़ की कोई क्लिप नहीं बची।';

  @override
  String get soundsNoneSnoring => 'कोई खर्राटे नहीं सुने गए।';

  @override
  String get soundsNoneCough => 'कोई खांसी नहीं सुनी गई।';

  @override
  String get soundsNoneSpeech => 'कोई बड़बड़ाना नहीं सुना गया।';

  @override
  String get soundsNoneNoise => 'कोई तेज़ आवाज़ नहीं सुनी गई।';

  @override
  String soundsSpan(String from, String to) {
    return '$from–$to';
  }

  @override
  String get soundsPageTitle => 'रात की आवाज़ें';

  @override
  String get soundsDeleteFailed => 'क्लिप नहीं हटा सके। फिर से कोशिश करें।';

  @override
  String get soundsNightGoneTitle => 'यह रात अब नहीं है';

  @override
  String get soundsNightGoneMessage => 'शायद इसे हटा दिया गया है।';

  @override
  String get soundsBack => 'वापस';

  @override
  String get soundsNightFailedTitle => 'रात नहीं खुल सकी';

  @override
  String get soundsNightFailedMessage => 'वापस जाएं और फिर से कोशिश करें।';

  @override
  String soundsHeaderClips(String night, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$night · $count क्लिप',
      one: '$night · $count क्लिप',
    );
    return '$_temp0';
  }

  @override
  String soundsHeaderSounds(String night, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$night · $count आवाज़ें',
      one: '$night · $count आवाज़',
    );
    return '$_temp0';
  }

  @override
  String get soundsClipsOff =>
      'क्लिप बंद हैं, इसलिए ये आवाज़ें चलाई नहीं जा सकतीं।';

  @override
  String get soundsSettingsLink => 'सेटिंग्स';

  @override
  String soundsMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count और आवाज़ें।',
      one: '$count और आवाज़।',
    );
    return '$_temp0';
  }

  @override
  String get soundsPlay => 'चलाएं';

  @override
  String get soundsDelete => 'हटाएं';

  @override
  String soundsDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आवाज़ें हटा दी गईं',
      one: 'क्लिप हटा दी गई',
    );
    return '$_temp0';
  }

  @override
  String get soundsUndo => 'पहले जैसा करें';

  @override
  String soundsClipPlace(String time, int index, int total) {
    return '$time · $total में से $index';
  }

  @override
  String get soundsClipNotPlayed => 'यह क्लिप नहीं चल सकी।';

  @override
  String soundsDeleteSounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आवाज़ें हटाएं',
      one: 'हटाएं',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardTitle => 'आवाज़ें';

  @override
  String soundsCardShaded(String spans) {
    return 'छायांकित: आपके साउंड चल रहे थे, $spans।';
  }

  @override
  String soundsCardPlayedSpan(String from, String to) {
    return '$from – $to';
  }

  @override
  String get soundsCardAllNight =>
      'आपके साउंड पूरी रात चले, इसलिए रात की आवाज़ें नहीं सुनी गईं।';

  @override
  String get soundsCardListen => 'रात को सुनें';

  @override
  String get soundsCardSee => 'रात की आवाज़ें देखें';

  @override
  String soundsCardClips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count क्लिप',
      one: '$count क्लिप',
    );
    return '$_temp0';
  }

  @override
  String soundsCardSounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आवाज़ें',
      one: '$count आवाज़',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardNone => 'कोई नहीं';

  @override
  String get soundsCardWearable =>
      'खर्राटे और बड़बड़ाना सुनने के लिए, फ़ोन बिस्तर पर रखकर आज रात टैब से रात शुरू करें।';

  @override
  String get soundsCardQuiet =>
      'एक शांत रात। कोई खर्राटे, खांसी या बड़बड़ाना नहीं सुना गया।';

  @override
  String get soundsCardSnoring => 'खर्राटे';

  @override
  String soundsCardCoughs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'खांसी',
      one: 'खांसी',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardTalking => 'बड़बड़ाना';

  @override
  String soundsCardNoises(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'तेज़ आवाज़ें',
      one: 'तेज़ आवाज़',
    );
    return '$_temp0';
  }

  @override
  String soundsCardCount(String value, String label) {
    return '$value $label';
  }

  @override
  String get soundsActivityPause => 'रोकें';

  @override
  String get soundsActivityPlay => 'चलाएं';

  @override
  String get soundsActivityStop => 'बंद करें';

  @override
  String get soundscapeMixSaved => 'मिक्स सेव हो गया।';

  @override
  String get soundscapeMixNotSaved => 'मिक्स सेव नहीं हो सका।';

  @override
  String get soundscapeTryAgain => 'फिर से कोशिश करें';

  @override
  String get soundscapeNotPlayed => 'साउंड नहीं चल सके।';

  @override
  String soundscapeNotDownloadedNamed(String name) {
    return '$name डाउनलोड नहीं हो सका।';
  }

  @override
  String get soundscapeNotDownloaded => 'साउंड डाउनलोड नहीं हो सके।';

  @override
  String get soundscapeGettingSounds => 'साउंड ला रहे हैं';

  @override
  String get soundscapeStopSounds => 'साउंड रोकें';

  @override
  String get soundscapePlaySounds => 'साउंड चलाएं';

  @override
  String get soundscapeSaveMix => 'मिक्स सेव करें';

  @override
  String get soundscapeAllNight => 'पूरी रात';

  @override
  String get soundscapeTimerTitle => 'साउंड कब बंद हों';

  @override
  String get soundscapeAllSoundsTitle => 'सभी साउंड';

  @override
  String get soundscapeAllSoundsMessage =>
      'किसी साउंड को अपने मिक्स में जोड़ने के लिए उस पर टैप करें।';

  @override
  String get soundscapeMixFullLead => 'आपका मिक्स भर गया है।';

  @override
  String soundscapeMixFullMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'इसमें $count साउंड आते हैं: दूसरा जोड़ने के लिए रिंग से एक हटाएं।',
      one: 'इसमें $count साउंड आते हैं: दूसरा जोड़ने के लिए रिंग से एक हटाएं।',
    );
    return '$_temp0';
  }

  @override
  String soundscapeMinutesLeft(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes मिनट बाकी',
      one: '$minutes मिनट बाकी',
    );
    return '$_temp0';
  }

  @override
  String soundscapeControlLine(String title, String left) {
    return '$title · $left';
  }

  @override
  String soundscapeGetting(String title) {
    return '$title ला रहे हैं';
  }

  @override
  String soundscapePause(String title) {
    return '$title रोकें';
  }

  @override
  String soundscapePlay(String title) {
    return '$title चलाएं';
  }

  @override
  String get soundscapeCardTitle => 'साउंड';

  @override
  String soundscapeCardOn(String title, String timer) {
    return 'साउंड: $title, $timer';
  }

  @override
  String soundscapeCardOffLabel(String title) {
    return 'साउंड: $title, बंद';
  }

  @override
  String get soundscapeCardOff => 'बंद';

  @override
  String get soundscapeCardAllNight =>
      'आपके साउंड पूरी रात चलेंगे, इसलिए आज रात की आवाज़ें नहीं सुनी जाएंगी।';

  @override
  String get soundscapePageFailedTitle => 'साउंड नहीं खुल सके';

  @override
  String get soundscapePageFailedMessage => 'ऐप बंद करें और फिर से खोलें।';

  @override
  String get soundscapePageLabel => 'साउंड';

  @override
  String get soundscapePlaybackChannel => 'साउंड';

  @override
  String get soundscapePlaybackTitle => 'आपके साउंड चल रहे हैं';

  @override
  String get soundscapeSaveMixTitle => 'मिक्स सेव करें';

  @override
  String get soundscapeSaveMixMessage => 'अपने मिक्स को एक नाम दें।';

  @override
  String get soundscapeRenameMixTitle => 'मिक्स का नाम बदलें';

  @override
  String get soundscapeRenameMixMessage => 'इस मिक्स को नया नाम दें।';

  @override
  String get soundscapeMixNameLabel => 'नाम';

  @override
  String get soundscapeMixNameSave => 'सेव करें';

  @override
  String get soundscapeMixRename => 'नाम बदलें';

  @override
  String get soundscapeMixDelete => 'हटाएं';

  @override
  String get soundscapeMixDeleted => 'मिक्स हटा दिया गया।';

  @override
  String get soundscapeUndo => 'पहले जैसा करें';

  @override
  String get soundscapeMixNotDeleted => 'मिक्स हटाया नहीं जा सका।';

  @override
  String soundscapeMixesFull(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'आपके पास $count सेव किए हुए मिक्स हैं। दूसरा सेव करने के लिए एक हटाएं।',
      one:
          'आपके पास $count सेव किया हुआ मिक्स है। दूसरा सेव करने के लिए उसे हटाएं।',
    );
    return '$_temp0';
  }

  @override
  String get soundscapeMixOptionsHint => 'नाम बदलें या हटाएं';

  @override
  String get subscriptionPlanMonthly => 'मासिक';

  @override
  String get subscriptionPlanYearly => 'सालाना';

  @override
  String get subscriptionPlanLifetime => 'लाइफ़टाइम';

  @override
  String subscriptionPerMonth(String price) {
    return '$price/महीना';
  }

  @override
  String subscriptionPerYear(String price) {
    return '$price/साल';
  }

  @override
  String get subscriptionTitle => 'GoodNight पाएं';

  @override
  String get subscriptionTitleTrial => 'GoodNight मुफ़्त आज़माएं';

  @override
  String get subscriptionSubscribe => 'सब्सक्राइब करें';

  @override
  String subscriptionTryFor(String price) {
    return '$price में आज़माएं';
  }

  @override
  String subscriptionTermsMonthly(String price) {
    return '$price। रद्द करने तक हर महीने रिन्यू होता है।';
  }

  @override
  String subscriptionTermsYearly(String price) {
    return '$price। रद्द करने तक हर साल रिन्यू होता है।';
  }

  @override
  String subscriptionTermsTrialMonthly(String trial, String price) {
    return '$trial मुफ़्त, फिर $price। रद्द करने तक हर महीने रिन्यू होता है।';
  }

  @override
  String subscriptionTermsTrialYearly(String trial, String price) {
    return '$trial मुफ़्त, फिर $price। रद्द करने तक हर साल रिन्यू होता है।';
  }

  @override
  String subscriptionDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count दिन',
      one: '$count दिन',
    );
    return '$_temp0';
  }

  @override
  String subscriptionWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count हफ़्ते',
      one: '$count हफ़्ता',
    );
    return '$_temp0';
  }

  @override
  String subscriptionMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count महीने',
      one: '$count महीना',
    );
    return '$_temp0';
  }

  @override
  String subscriptionYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count साल',
      one: '$count साल',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTrialChip(String trial) {
    return '$trial मुफ़्त';
  }

  @override
  String get subscriptionNoTrial => 'कोई ट्रायल नहीं';

  @override
  String get subscriptionToday => 'आज';

  @override
  String get subscriptionTodayFree => 'पूरा एक्सेस, मुफ़्त';

  @override
  String subscriptionDay(int day) {
    return 'दिन $day';
  }

  @override
  String get subscriptionReminderLine =>
      'खत्म होने से दो दिन पहले हम याद दिलाएंगे';

  @override
  String get subscriptionCheckDate => 'सेटिंग्स में तारीख देखें';

  @override
  String subscriptionChargeLine(String price) {
    return '$price शुरू, जब तक आप रद्द न करें';
  }

  @override
  String subscriptionTodayPaid(String price) {
    return '$price, पूरा एक्सेस';
  }

  @override
  String get subscriptionEveryMonth => 'हर महीने';

  @override
  String get subscriptionEveryYear => 'हर साल';

  @override
  String subscriptionRenewsLine(String price) {
    return '$price रिन्यू, जब तक आप रद्द न करें';
  }

  @override
  String subscriptionNothingBefore(int day) {
    return 'कभी भी रद्द करें। दिन $day से पहले कोई शुल्क नहीं।';
  }

  @override
  String get subscriptionCancelInSettings => 'सेटिंग्स में कभी भी रद्द करें।';

  @override
  String subscriptionFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count दिन का मुफ़्त ट्रायल',
      one: 'मुफ़्त दिन',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count हफ़्ते का मुफ़्त ट्रायल',
      one: 'मुफ़्त हफ़्ता',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count महीने का मुफ़्त ट्रायल',
      one: 'मुफ़्त महीना',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count साल का मुफ़्त ट्रायल',
      one: 'मुफ़्त साल',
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
    return '$trial $trialPlan प्लान के साथ मिलता है। $plan आज $price पर शुरू होता है।';
  }

  @override
  String subscriptionWinBackElsewhere(
    String trialPlan,
    String length,
    String plan,
    String price,
  ) {
    return '$trialPlan प्लान के साथ $length मुफ़्त मिलता है। $plan आज $price पर शुरू होता है।';
  }

  @override
  String get subscriptionShieldTitle => 'कोई शुल्क नहीं';

  @override
  String subscriptionShieldLine(int day) {
    return 'दिन $day से पहले';
  }

  @override
  String get subscriptionShieldCancelTitle => 'रद्द करें';

  @override
  String get subscriptionShieldCancelLine => 'कभी भी';

  @override
  String subscriptionShieldRemind(int day, String price, int reminder) {
    return 'दिन $day तक मुफ़्त, फिर $price, जब तक आप रद्द न करें। हम दिन $reminder को याद दिलाएंगे।';
  }

  @override
  String subscriptionShieldCheckDate(int day, String price) {
    return 'दिन $day तक मुफ़्त, फिर $price, जब तक आप रद्द न करें। सेटिंग्स में तारीख देखें।';
  }

  @override
  String subscriptionShieldFree(int day, String price) {
    return 'दिन $day तक मुफ़्त, फिर $price, जब तक आप रद्द न करें।';
  }

  @override
  String subscriptionShieldMonthly(String price) {
    return 'आज $price, फिर रद्द करने तक हर महीने।';
  }

  @override
  String subscriptionShieldYearly(String price) {
    return 'आज $price, फिर रद्द करने तक हर साल।';
  }

  @override
  String get subscriptionNothingToRestore =>
      'रीस्टोर करने के लिए कोई सब्सक्रिप्शन नहीं मिला।';

  @override
  String get subscriptionNotEntitled =>
      'आपकी खरीदारी हो गई है, पर अभी चालू नहीं हुई। रीस्टोर करके देखें।';

  @override
  String get subscriptionPending =>
      'मंज़ूरी का इंतज़ार है। मंज़ूरी मिलते ही GoodNight खुल जाएगा।';

  @override
  String get subscriptionOffline =>
      'आप ऑफ़लाइन हैं। इंटरनेट से जुड़ें और फिर से कोशिश करें।';

  @override
  String get subscriptionStoreUnavailable =>
      'इस डिवाइस पर खरीदारी उपलब्ध नहीं है।';

  @override
  String get subscriptionPlanUnavailable => 'यह प्लान अभी उपलब्ध नहीं है।';

  @override
  String get subscriptionAlreadyOwned =>
      'यह प्लान आपके पास पहले से है। रीस्टोर करके देखें।';

  @override
  String get subscriptionFailed => 'कुछ गड़बड़ हो गई। फिर से कोशिश करें।';

  @override
  String get subscriptionFinishFailed => 'पूरा नहीं हो सका। फिर से कोशिश करें।';

  @override
  String get subscriptionTryAgain => 'फिर से कोशिश करें';

  @override
  String get subscriptionLastStep => 'आखिरी कदम';

  @override
  String get subscriptionLoadFailedTitle => 'प्लान लोड नहीं हो सके';

  @override
  String get subscriptionLoadFailedMessage =>
      'अपना कनेक्शन जांचें और फिर से कोशिश करें।';

  @override
  String get subscriptionRestore => 'रीस्टोर करें';

  @override
  String get subscriptionRestoring => 'रीस्टोर हो रहा है…';

  @override
  String get subscriptionTerms => 'शर्तें';

  @override
  String get subscriptionPrivacy => 'निजता';

  @override
  String get subscriptionReminderChannel => 'मुफ़्त अवधि रिमाइंडर';

  @override
  String get subscriptionReminderChannelInfo =>
      'आपकी मुफ़्त अवधि खत्म होने से दो दिन पहले एक याद।';

  @override
  String get subscriptionReminderTitle =>
      'आपकी मुफ़्त अवधि दो दिन में खत्म हो रही है';

  @override
  String get subscriptionReminderBody =>
      'आज रद्द करने पर कोई शुल्क नहीं लगेगा।';

  @override
  String subscriptionRowTitle(String plan) {
    return 'GoodNight $plan';
  }

  @override
  String subscriptionEnds(String date) {
    return '$date को खत्म';
  }

  @override
  String subscriptionFreeUntil(String date) {
    return '$date तक मुफ़्त';
  }

  @override
  String subscriptionFreeUntilThen(String date, String price) {
    return '$date तक मुफ़्त, फिर $price';
  }

  @override
  String subscriptionRenews(String date) {
    return '$date को रिन्यू';
  }

  @override
  String subscriptionRenewsAt(String date, String price) {
    return '$date को $price पर रिन्यू';
  }

  @override
  String get subscriptionBillingIssue =>
      'आपका स्टोर पिछला भुगतान नहीं ले सका। सब्सक्रिप्शन मैनेज करें में इसे अपडेट करें।';

  @override
  String get subscriptionManageFailed =>
      'आपके स्टोर के सब्सक्रिप्शन नहीं खुल सके।';

  @override
  String get subscriptionSection => 'सब्सक्रिप्शन';

  @override
  String get subscriptionManage => 'सब्सक्रिप्शन मैनेज करें';

  @override
  String get subscriptionDeleteTitle => 'आपका एक सब्सक्रिप्शन चालू है';

  @override
  String get subscriptionDeleteMessage =>
      'खाता हटाने से यह रद्द नहीं होता। जब तक आप स्टोर में इसे रद्द नहीं करते, स्टोर बिलिंग जारी रखता है।';

  @override
  String get subscriptionDeleteContinue => 'हटाना जारी रखें';

  @override
  String subscriptionStartFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count मुफ़्त दिन शुरू करें',
      one: 'मुफ़्त दिन शुरू करें',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count मुफ़्त हफ़्ते शुरू करें',
      one: 'मुफ़्त हफ़्ता शुरू करें',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count मुफ़्त महीने शुरू करें',
      one: 'मुफ़्त महीना शुरू करें',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count मुफ़्त साल शुरू करें',
      one: 'मुफ़्त साल शुरू करें',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'पूरा एक्सेस, $count दिन मुफ़्त',
      one: 'पूरा एक्सेस, एक दिन मुफ़्त',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'पूरा एक्सेस, $count हफ़्ते मुफ़्त',
      one: 'पूरा एक्सेस, एक हफ़्ता मुफ़्त',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'पूरा एक्सेस, $count महीने मुफ़्त',
      one: 'पूरा एक्सेस, एक महीना मुफ़्त',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'पूरा एक्सेस, $count साल मुफ़्त',
      one: 'पूरा एक्सेस, एक साल मुफ़्त',
    );
    return '$_temp0';
  }

  @override
  String subscriptionWinBackChip(String length) {
    return 'फिर से स्वागत है · $length मुफ़्त';
  }

  @override
  String subscriptionNothingBeforeDate(String date) {
    return 'कभी भी रद्द करें। $date से पहले कोई शुल्क नहीं लगेगा।';
  }

  @override
  String subscriptionShieldLineDate(String date) {
    return '$date से पहले';
  }

  @override
  String subscriptionShieldRemindDate(
    String date,
    String price,
    String reminder,
  ) {
    return '$date तक मुफ़्त, फिर $price, जब तक आप रद्द न करें। हम $reminder को याद दिलाएंगे।';
  }

  @override
  String subscriptionShieldCheckSettingsDate(String date, String price) {
    return '$date तक मुफ़्त, फिर $price, जब तक आप रद्द न करें। सेटिंग्स में तारीख देखें।';
  }

  @override
  String subscriptionShieldFreeDate(String date, String price) {
    return '$date तक मुफ़्त, फिर $price, जब तक आप रद्द न करें।';
  }

  @override
  String sunUpSince(String time) {
    return 'सूरज $time से निकला हुआ है।';
  }

  @override
  String sunUpSinceAbout(String time) {
    return 'सूरज लगभग $time से निकला हुआ है।';
  }

  @override
  String sunSunriseAt(String time) {
    return 'सूर्योदय $time पर।';
  }

  @override
  String sunSunriseAtAbout(String time) {
    return 'सूर्योदय लगभग $time पर।';
  }

  @override
  String get sunDaylightNow =>
      'अभी दस मिनट की धूप आज रात अच्छी नींद में मदद करती है।';

  @override
  String get sunDaylightSoon =>
      'उसके थोड़ी देर बाद दस मिनट की धूप आज रात अच्छी नींद में मदद करती है।';

  @override
  String get sunSection => 'सूरज और आसमान';

  @override
  String get sunEstimated => 'सूरज के समय अनुमानित हैं।';

  @override
  String get sunAllowLocationMessage =>
      'अपने सूर्योदय और सूर्यास्त के लिए लोकेशन की अनुमति दें।';

  @override
  String get sunAllowLocation => 'लोकेशन की अनुमति दें';

  @override
  String get sunTimes => 'सूरज के समय';

  @override
  String get sunNotKnownYet => 'अभी पता नहीं';

  @override
  String get sunUpAllDay => 'सूरज पूरे दिन ऊपर';

  @override
  String get sunDownAllDay => 'सूरज पूरे दिन नीचे';

  @override
  String sunAllDayFromTimeZone(String times) {
    return '$times, आपके टाइम ज़ोन से';
  }

  @override
  String sunTimesFromTimeZone(String sunrise, String sunset) {
    return 'लगभग $sunrise और $sunset, आपके टाइम ज़ोन से';
  }

  @override
  String get sunFromLocation => 'आपकी लोकेशन से';

  @override
  String sunTimesValue(String sunrise, String sunset) {
    return '$sunrise · $sunset';
  }

  @override
  String get tonightGoodMorning => 'सुप्रभात';

  @override
  String get tonightGoodAfternoon => 'नमस्ते';

  @override
  String get tonightGoodEvening => 'शुभ संध्या';

  @override
  String get tonightCheckIn => 'चेक इन करें';

  @override
  String get tonightSeeNight => 'मेरी रात देखें';

  @override
  String get tonightStartSleep => 'नींद शुरू करें';

  @override
  String tonightSourceAppleWatch(String source) {
    return 'Apple Watch · $source से';
  }

  @override
  String tonightSourceWatch(String source) {
    return 'आपकी घड़ी · $source से';
  }

  @override
  String get tonightTitle => 'आज रात';

  @override
  String tonightLastNightScore(int score) {
    return 'पिछली रात $score';
  }

  @override
  String get tonightAllowMicrophone => 'माइक्रोफ़ोन की अनुमति दें';

  @override
  String tonightNoPhoneWatch(String link) {
    return 'आपकी रातें आपकी घड़ी से आती हैं। फ़ोन से भी मापने के लिए $link।';
  }

  @override
  String tonightNoPhoneJournal(String link) {
    return 'आपकी रातें डायरी से आती हैं। फ़ोन से मापने के लिए $link।';
  }

  @override
  String get tonightLastNight => 'पिछली रात';

  @override
  String tonightTimeRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get tonightAsleep => 'नींद';

  @override
  String get tonightInBed => 'बिस्तर में';

  @override
  String get tonightToFallAsleep => 'नींद आने में';

  @override
  String get tonightEstimated => 'फ़ोन से अनुमानित';

  @override
  String get tonightTargetsSaveFailed => 'आपके नींद के लक्ष्य सेव नहीं हो सके।';

  @override
  String get tonightBedSheetTitle => 'सोने का समय';

  @override
  String tonightBedOutOfRange(String earliest, String latest) {
    return 'सोने का समय $earliest और $latest के बीच होना चाहिए।';
  }

  @override
  String get tonightSave => 'सेव करें';

  @override
  String get trackedNightWakeUpBy => 'कब तक जागना है';

  @override
  String trackedNightWakeUpByTime(String time) {
    return '$time तक जागें';
  }

  @override
  String get trackedNightAlarmOff => 'बंद';

  @override
  String get trackedNightAlarmTonight => 'आज रात अलार्म';

  @override
  String get trackedNightWindowOff => 'बंद';

  @override
  String trackedNightAlarmTooLate(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'शुरू करने के ज़्यादा से ज़्यादा $hours घंटे बाद बज सकता है।',
      one: 'शुरू करने के ज़्यादा से ज़्यादा $hours घंटे बाद बज सकता है।',
    );
    return '$_temp0';
  }

  @override
  String trackedNightSmartWindow(String from, String wake) {
    return '$from और $wake के बीच, आपके सबसे हल्के पल में।';
  }

  @override
  String get trackedNightAlarmNotificationsOff =>
      'सूचनाएं बंद हैं: स्नूज़ और बंद करें सिर्फ़ ऐप में।';

  @override
  String get trackedNightNoAlarmTonight =>
      'आज रात कोई अलार्म नहीं। सुबह खुद रात खत्म करें।';

  @override
  String get trackedNightWakeSheetMessage =>
      'स्मार्ट वेक पहले बज सकता है, बाद में कभी नहीं।';

  @override
  String trackedNightWakeTooLate(int hours, String latest) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other:
          'शुरू करने के ज़्यादा से ज़्यादा $hours घंटे बाद बज सकता है। अभी सबसे देर का समय $latest है।',
      one:
          'शुरू करने के ज़्यादा से ज़्यादा $hours घंटे बाद बज सकता है। अभी सबसे देर का समय $latest है।',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightSave => 'सेव करें';

  @override
  String get trackedNightCheckInOpenFailedTitle => 'रात नहीं खुल सकी';

  @override
  String get trackedNightCheckInOpenFailedMessage =>
      'वापस जाएं और फिर से कोशिश करें।';

  @override
  String get trackedNightBack => 'वापस';

  @override
  String get trackedNightFinishFailed =>
      'रात खत्म नहीं हो सकी। फिर से कोशिश करें।';

  @override
  String get trackedNightFinishFailedLater =>
      'रात खत्म नहीं हो सकी। फिर से कोशिश करें, या वापस जाएं: अगली बार GoodNight खुलने पर यह खत्म हो जाएगी।';

  @override
  String get trackedNightBackToTonight => 'आज रात पर वापस';

  @override
  String get trackedNightGoodMorning => 'सुप्रभात';

  @override
  String get trackedNightHowDoYouFeel => 'आप कैसा महसूस कर रहे हैं?';

  @override
  String trackedNightCheckInNight(String night, String start, String end) {
    return '$night · $start – $end';
  }

  @override
  String get trackedNightNoteLabel => 'नोट';

  @override
  String get trackedNightNoteHint => 'रात के बारे में कुछ? (वैकल्पिक)';

  @override
  String get trackedNightSeeMyNight => 'मेरी रात देखें';

  @override
  String get trackedNightTagsTonight => 'आज रात';

  @override
  String trackedNightTagsHealthSource(String store) {
    return 'वर्कआउट और कदम $store से आते हैं।';
  }

  @override
  String get trackedNightTagsTitle => 'टैग';

  @override
  String get trackedNightTagsEdit => 'बदलें';

  @override
  String get trackedNightTagsNone => 'इस रात के लिए कोई टैग नहीं।';

  @override
  String trackedNightWorkoutAt(String time) {
    return 'वर्कआउट $time';
  }

  @override
  String trackedNightWorkoutFrom(String time, String store) {
    return '$time का वर्कआउट $store से आया।';
  }

  @override
  String get trackedNightDone => 'हो गया';

  @override
  String get trackedNightDeleteFailed => 'रात नहीं हटा सके। फिर से कोशिश करें।';

  @override
  String get trackedNightAnswerSaveFailed =>
      'आपका जवाब सेव नहीं हो सका। फिर से कोशिश करें।';

  @override
  String get trackedNightTagsSaveFailed =>
      'टैग सेव नहीं हो सके। फिर से कोशिश करें।';

  @override
  String get trackedNightGoneTitle => 'यह रात अब नहीं है';

  @override
  String get trackedNightGoneMessage => 'शायद इसे हटा दिया गया है।';

  @override
  String trackedNightStoppedPartial(String time) {
    return '$time पर रुका · आंशिक रात';
  }

  @override
  String get trackedNightWhy => 'क्यों';

  @override
  String get trackedNightSources => 'स्रोत';

  @override
  String get trackedNightHowWeMeasure => 'हम कैसे मापते हैं';

  @override
  String trackedNightInterruptedBanner(String time) {
    return 'GoodNight $time पर रुक गया, इसलिए बाकी रात मापी नहीं गई। इसने इतना ही दर्ज किया।';
  }

  @override
  String get trackedNightNoMovementTitle => 'कोई हलचल महसूस नहीं हुई';

  @override
  String get trackedNightNoMovementMessage =>
      'आज रात, फ़ोन को गद्दे पर तकिये के पास, स्क्रीन नीचे करके रखें।';

  @override
  String get trackedNightStages => 'चरण';

  @override
  String trackedNightMeasuredSpan(String start, String end) {
    return '$start – $end मापा गया';
  }

  @override
  String trackedNightInBed(String duration) {
    return '$duration बिस्तर में';
  }

  @override
  String get trackedNightFeltAwful => 'आपको बहुत बुरा लगा';

  @override
  String get trackedNightFeltPoor => 'आपको खराब लगा';

  @override
  String get trackedNightFeltOkay => 'आपको ठीक-ठाक लगा';

  @override
  String get trackedNightFeltGood => 'आपको अच्छा लगा';

  @override
  String get trackedNightFeltGreat => 'आपको बढ़िया लगा';

  @override
  String get trackedNightDeleteNight => 'रात हटाएं';

  @override
  String trackedNightAsleepUntil(String time) {
    return '$time तक नींद';
  }

  @override
  String get trackedNightTimeAsleep => 'कुल नींद';

  @override
  String get trackedNightFellAsleepIn => 'नींद आने में लगा';

  @override
  String get trackedNightNotRecorded => 'दर्ज नहीं हुआ';

  @override
  String get trackedNightNeverSettled => 'नींद नहीं आई';

  @override
  String get trackedNightEfficiency => 'दक्षता';

  @override
  String trackedNightEfficiencyValue(int percent) {
    return '$percent %';
  }

  @override
  String get trackedNightWokeUp => 'जागे';

  @override
  String trackedNightAwakenings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count बार',
      one: '$count बार',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightLowestHeartRate => 'सबसे कम हृदय गति';

  @override
  String trackedNightHeartRateValue(int rate) {
    return '$rate bpm';
  }

  @override
  String get trackedNightHeartRateVariability => 'हृदय गति परिवर्तनशीलता';

  @override
  String trackedNightHrvValue(int milliseconds) {
    return '$milliseconds ms';
  }

  @override
  String get trackedNightHowWeMeasureMessage => 'फ़ोन के चरण अनुमान हैं।';

  @override
  String get trackedNightGotIt => 'समझ गए';

  @override
  String get trackedNightMovementTitle => 'हलचल';

  @override
  String get trackedNightMovementBody =>
      'गद्दे पर रखा फ़ोन आपकी करवटें महसूस करता है। लंबे शांत हिस्से हल्की या गहरी नींद गिने जाते हैं।';

  @override
  String get trackedNightSoundTitle => 'आवाज़';

  @override
  String get trackedNightSoundBody =>
      'माइक्रोफ़ोन सुनता है कि कमरे में कितना शोर है।';

  @override
  String get trackedNightEstimateTitle => 'एक अनुमान, निदान नहीं';

  @override
  String get trackedNightEstimateBody =>
      'फ़ोन REM नींद नहीं देख सकता। हृदय गति सेंसर वाली घड़ी ज़्यादा सटीक मापती है।';

  @override
  String trackedNightSourcesMessage(String watch, String store) {
    return 'इस रात को $watch ने मापा। GoodNight ने इसे $store से पढ़ा।';
  }

  @override
  String trackedNightSourcesStages(String watch) {
    return '$watch से, जो आपकी हृदय गति से मापती है।';
  }

  @override
  String trackedNightSourcesTimesOnly(String watch) {
    return '$watch ने आपकी नींद के सिर्फ़ समय दिए, चरण नहीं।';
  }

  @override
  String get trackedNightSourcesHeartRateTitle => 'हृदय गति';

  @override
  String trackedNightSourcesHeartRate(String watch, String store) {
    return '$watch से, $store से पढ़ी गई।';
  }

  @override
  String get trackedNightSourcesSoundsTitle => 'आवाज़ें';

  @override
  String get trackedNightSourcesSoundsPhone => 'आपके बिस्तर पर रखे फ़ोन से।';

  @override
  String get trackedNightSourcesSoundsNone =>
      'खर्राटे और बड़बड़ाना सुनने के लिए, फ़ोन बिस्तर पर रखकर आज रात टैब से रात शुरू करें।';

  @override
  String get trackedNightSourcePhoneLowSignal => 'फ़ोन · सिर्फ़ समय, चरण नहीं';

  @override
  String get trackedNightSourcePhoneTimes => 'फ़ोन · सिर्फ़ समय';

  @override
  String get trackedNightSourcePhoneStages => 'फ़ोन · अनुमानित चरण';

  @override
  String get trackedNightSourceManual => 'मैन्युअल · सिर्फ़ समय';

  @override
  String trackedNightSourceHealthTimes(String store) {
    return '$store · सिर्फ़ समय';
  }

  @override
  String trackedNightSourceWatch(String watch, String store) {
    return '$watch · $store से';
  }

  @override
  String trackedNightSourceWatchTimes(String watch, String store) {
    return '$watch · $store से · सिर्फ़ समय';
  }

  @override
  String trackedNightTitle(String weekday) {
    return '$weekday की रात';
  }

  @override
  String trackedNightOlderTitle(String weekday, String date) {
    return '$weekday $date';
  }

  @override
  String get trackedNightScorePartial => 'आंशिक';

  @override
  String get trackedNightScorePoor => 'खराब';

  @override
  String get trackedNightScoreFair => 'ठीक';

  @override
  String get trackedNightScoreGood => 'अच्छा';

  @override
  String get trackedNightScoreGreat => 'बढ़िया';

  @override
  String get trackedNightScoreTooShort => 'बहुत छोटी';

  @override
  String get trackedNightMicrophoneDenied =>
      'रात मापने के लिए सेटिंग्स में माइक्रोफ़ोन चालू करें।';

  @override
  String get trackedNightAlarmUnsupported =>
      'यह फ़ोन अलार्म सेट नहीं कर सकता। आज रात इसे बंद करें।';

  @override
  String get trackedNightStartFailed =>
      'रात शुरू नहीं हो सकी। फिर से कोशिश करें।';

  @override
  String get trackedNightNotificationsOffTitle => 'सूचनाएं बंद हैं';

  @override
  String get trackedNightNotificationsOffMessage =>
      'अलार्म फिर भी बजेगा, पर लॉक फ़ोन पर स्नूज़ या बंद करें नहीं दिखेगा। लॉक स्क्रीन से बंद करने के लिए सूचनाएं चालू करें।';

  @override
  String get trackedNightTurnOn => 'चालू करें';

  @override
  String get trackedNightStartAnyway => 'फिर भी शुरू करें';

  @override
  String get trackedNightSetupTitle => 'सोने से पहले';

  @override
  String get trackedNightPlacementTitle => 'फ़ोन गद्दे पर';

  @override
  String get trackedNightPlacementMessage =>
      'तकिये के पास, स्क्रीन नीचे करके। यह आपकी हलचल महसूस करता है और कमरे को सुनता है।';

  @override
  String get trackedNightCharging =>
      'चार्ज हो रहा है। आप रात के लिए तैयार हैं।';

  @override
  String get trackedNightPlugInTitle => 'चार्जर लगाएं';

  @override
  String get trackedNightPlugInMessage =>
      'पूरी रात मापने में काफ़ी बैटरी लगती है।';

  @override
  String get trackedNightStart => 'शुरू करें';

  @override
  String get trackedNightShortTitle => 'छोटी-सी रात';

  @override
  String trackedNightShortMessage(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'रात मापने के लिए $minutes मिनट बहुत कम हैं। इसे हटा दें?',
      one: 'रात मापने के लिए $minutes मिनट बहुत कम है। इसे हटा दें?',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightDiscard => 'हटा दें';

  @override
  String get trackedNightKeepIt => 'रहने दें';

  @override
  String get trackedNightDiscardFailed => 'रात हटाई नहीं जा सकी।';

  @override
  String trackedNightNotKept(String day) {
    return 'नहीं रखी गई: $day को आपकी एक रात पहले से है';
  }

  @override
  String get trackedNightNoAlarm => 'कोई अलार्म नहीं';

  @override
  String trackedNightSmartFrom(String time) {
    return '$time से स्मार्ट';
  }

  @override
  String trackedNightRingsAgainAt(String time) {
    return '$time पर फिर बजेगा';
  }

  @override
  String trackedNightWakeUpByRangAt(String wake, String rang) {
    return '$wake तक जागें · $rang पर बजा';
  }

  @override
  String trackedNightRangAt(String time) {
    return '$time पर बजा';
  }

  @override
  String get trackedNightSnoozed => 'स्नूज़ किया गया';

  @override
  String trackedNightSnooze(String duration) {
    return 'स्नूज़ $duration';
  }

  @override
  String get trackedNightNoSnoozesLeft => 'कोई स्नूज़ नहीं बचा';

  @override
  String get trackedNightHoldToStop => 'बंद करने के लिए दबाए रखें';
}
