// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hebrew (`he`).
class AppLocalizationsHe extends AppLocalizations {
  AppLocalizationsHe([String locale = 'he']) : super(locale);

  @override
  String get accountDeleteRemovesData => 'הנתונים שלך באפליקציה';

  @override
  String accountDeleteRemovesSignIn(String email) {
    return 'פרטי ההתחברות שלך ($email)';
  }

  @override
  String get accountDeleteSubscriptionNote =>
      'המינוי שלך לא מבוטל בכך: החיוב נמשך דרך חנות האפליקציות עד שתבטל אותו שם.';

  @override
  String get accountDeleteTitle => 'מחיקת חשבון';

  @override
  String get accountDeleteGuestTitle => 'מחיקת הנתונים שלי';

  @override
  String get accountDeleteIntro => 'פעולה זו מוחקת לצמיתות מהשרתים שלנו, מיד:';

  @override
  String get accountDeleteAfter => 'תתבצע התנתקות. אי אפשר לבטל את זה.';

  @override
  String get accountDeleteAlmostDone =>
      'כמעט סיימנו: הנתונים שלך נמחקו, אבל פרטי ההתחברות עדיין לא. כדאי לנסות שוב כדי לסיים.';

  @override
  String get accountDeleteFinish => 'לנסות שוב';

  @override
  String get accountDeleteConfirmTitle => 'למחוק הכול?';

  @override
  String get accountDeleteConfirmBody => 'הנתונים שלך יימחקו לתמיד.';

  @override
  String get accountDeleteConfirmAppleBody =>
      'הנתונים שלך יימחקו לתמיד. יש להתחבר עם Apple כדי לאשר.';

  @override
  String get accountDeleteConfirm => 'מחיקה';

  @override
  String get accountDeleteSignInTitle => 'אימות זהות';

  @override
  String get accountDeletePasswordBody =>
      'יש להזין את הסיסמה כדי למחוק את החשבון.';

  @override
  String get accountDeleteSignInBody => 'יש להתחבר שוב כדי למחוק את החשבון.';

  @override
  String get accountDeleteSignInGoogleBody =>
      'יש להתחבר שוב עם Google כדי למחוק את החשבון.';

  @override
  String get accountDeleteSignInAppleBody =>
      'יש להתחבר שוב עם Apple כדי למחוק את החשבון.';

  @override
  String get accountDeleteSignInOr => 'או';

  @override
  String get accountDeleteUnavailable =>
      'מחיקת חשבונות עדיין לא זמינה, לכן דבר לא נמחק.';

  @override
  String get accountDeleteOffline =>
      'אין חיבור, לכן דבר לא נמחק. יש להתחבר לאינטרנט ולנסות שוב.';

  @override
  String get accountDeletePasswordWrong => 'הסיסמה שגויה';

  @override
  String get accountDeleteOtherAccount =>
      'זה חשבון אחר. יש להתחבר עם החשבון שבו משתמשים כאן.';

  @override
  String get accountDeleteTooManyRequests =>
      'יותר מדי ניסיונות. כדאי לנסות שוב מאוחר יותר';

  @override
  String get accountDeleteFailed =>
      'לא ניתן למחוק את הנתונים שלך. כדאי לנסות שוב';

  @override
  String get accountPrivacyTitle => 'פרטיות';

  @override
  String get accountPrivacyShareUsage => 'שיתוף נתוני שימוש';

  @override
  String get accountPrivacyShareUsageInfo => 'שימוש, דוחות קריסה ותוצאות לילות';

  @override
  String get accountPrivacyPolicy => 'מדיניות הפרטיות';

  @override
  String get accountPrivacySaveFailed =>
      'לא ניתן לשמור את הבחירה שלך. כדאי לנסות שוב';

  @override
  String get accountDeleteAlmostDoneTitle => 'כמעט סיימנו';

  @override
  String get accountDeleteAlmostDoneBody =>
      'הנתונים שלך נמחקו, אבל פרטי ההתחברות עדיין לא. כדאי לנסות שוב כדי לסיים.';

  @override
  String get accountKeepNightsTitle => 'שמירת הלילות שלך';

  @override
  String get accountKeepNightsMessage =>
      'חשבון שומר את הלילות שלך גם כשמחליפים טלפון.';

  @override
  String get accountDeletedTitle => 'החשבון נמחק';

  @override
  String get accountDeletedMessage =>
      'הלילות שלך נמחקו מהטלפון הזה ומהשרת שלנו.';

  @override
  String get accountDeletedStartAgain => 'להתחיל מחדש';

  @override
  String get accountSettingsTitle => 'הגדרות';

  @override
  String get accountSettingsAccount => 'חשבון';

  @override
  String get accountSettingsHelp => 'עזרה';

  @override
  String get accountSettingsHelpFeedback => 'עזרה ומשוב';

  @override
  String get accountSettingsDataPrivacy => 'נתונים ופרטיות';

  @override
  String get accountCreate => 'יצירת חשבון';

  @override
  String get accountCreateInfo => 'שמירת הלילות שלך גם כשמחליפים טלפון';

  @override
  String get accountSignIn => 'התחברות';

  @override
  String get accountSignedIn => 'מחובר';

  @override
  String get accountSignOut => 'התנתקות';

  @override
  String get accountMethodEmail => 'אימייל';

  @override
  String get accountShareAnalytics => 'שיתוף ניתוח שימוש';

  @override
  String get accountShareAnalyticsInfoAppleHealth =>
      'אף פעם לא ערכים מ-Apple Health או הקלטות';

  @override
  String get accountShareAnalyticsInfoHealthConnect =>
      'אף פעם לא ערכים מ-Health Connect או הקלטות';

  @override
  String get alarmNotificationTitle => 'בוקר טוב';

  @override
  String get alarmNotificationSnooze => 'נודניק';

  @override
  String get alarmNotificationStop => 'עצירה';

  @override
  String get alarmChannel => 'שעון מעורר';

  @override
  String get alarmSettingsUnreadable =>
      'לא ניתן לקרוא את הגדרות השעון המעורר. מוצגות ברירות המחדל.';

  @override
  String get alarmSettingsNotSaved => 'לא ניתן לשמור את הגדרות השעון המעורר.';

  @override
  String get alarmSection => 'שעון מעורר';

  @override
  String get alarmNotificationsOffLead => 'ההתראות כבויות:';

  @override
  String get alarmNotificationsOffMessage => 'נודניק ועצירה רק באפליקציה.';

  @override
  String get alarmTurnOn => 'הפעלה';

  @override
  String get alarmSmartWindow => 'חלון חכם';

  @override
  String get alarmSmartWindowOff => 'מצלצל בשעת ההשכמה שלך';

  @override
  String get alarmSmartWindowOn => 'כאן מתחילה ההכנה ללילה';

  @override
  String get alarmSmartWindowMessage => 'ההכנה ללילה מתחילה כאן בכל לילה.';

  @override
  String get alarmSnooze => 'נודניק';

  @override
  String get alarmSnoozeMessage => 'כמה זמן עד שיצלצל שוב.';

  @override
  String get alarmSnoozeLimit => 'מגבלת נודניק';

  @override
  String get alarmSnoozeLimitMessage =>
      'אחרי הנודניק האחרון, השעון המעורר מציע רק עצירה.';

  @override
  String get alarmOff => 'כבוי';

  @override
  String get alarmNoLimit => 'ללא הגבלה';

  @override
  String alarmSnoozes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count נודניקים',
      two: '2 נודניקים',
      one: 'נודניק אחד',
    );
    return '$_temp0';
  }

  @override
  String get announcementsChannelName => 'חדשות מ-GoodNight';

  @override
  String get announcementsChannelDescription => 'צלילים, תכונות וטיפים חדשים.';

  @override
  String get appTitle => 'GoodNight';

  @override
  String get appStartFailedTitle => 'לא ניתן להפעיל';

  @override
  String get appStartFailedMessage => 'יש לבדוק את החיבור ולנסות שוב.';

  @override
  String get appTryAgain => 'לנסות שוב';

  @override
  String get authSignIn => 'התחברות';

  @override
  String get authSignUp => 'יצירת חשבון';

  @override
  String get authSignInWithEmail => 'התחברות עם אימייל';

  @override
  String get authEmail => 'אימייל';

  @override
  String get authPassword => 'סיסמה';

  @override
  String get authForgotPassword => 'שכחת סיסמה?';

  @override
  String get authSwitchToSignUp => 'אין לך חשבון? יצירת חשבון';

  @override
  String get authSwitchToSignIn => 'כבר יש לך חשבון? התחברות';

  @override
  String get authContinueWithGoogle => 'המשך עם Google';

  @override
  String get authContinueWithApple => 'המשך עם Apple';

  @override
  String get authUseEmail => 'שימוש באימייל במקום';

  @override
  String get authOtherOptions => 'אפשרויות נוספות';

  @override
  String get authContinueAsGuest => 'המשך כאורח';

  @override
  String get authSigningIn => 'מתבצעת התחברות…';

  @override
  String authTerms(String terms, String privacy) {
    return 'המשך מהווה הסכמה ל$terms ול$privacy.';
  }

  @override
  String get authTermsLink => 'תנאים';

  @override
  String get authPrivacyLink => 'מדיניות הפרטיות';

  @override
  String get authInvalidEmail => 'יש להזין אימייל תקין';

  @override
  String get authShortPassword => 'יש להשתמש ב-6 תווים לפחות';

  @override
  String get authResetSent => 'נשלח אימייל לאיפוס סיסמה';

  @override
  String get authSignInFailed => 'ההתחברות לא הושלמה. כדאי לנסות שוב.';

  @override
  String get authLinkFailed => 'לא ניתן להתחבר. כדאי לנסות שוב.';

  @override
  String get authNotNow => 'לא עכשיו';

  @override
  String get authReplaceGuestTitle => 'להשתמש בחשבון הקיים שלך?';

  @override
  String get authReplaceGuestBody =>
      'הלילות שלך בטלפון הזה נשארים. מעכשיו נעשה שימוש בהגדרות של החשבון עצמו.';

  @override
  String get authReplaceGuestConfirm => 'שימוש בחשבון הקיים';

  @override
  String get authVerifyEmailTitle => 'כדאי לבדוק את האימייל';

  @override
  String get authVerifyEmailBody =>
      'יש להקיש על הקישור ששלחנו כדי לסיים את יצירת החשבון. נמשיך ברגע שהוא יאושר.';

  @override
  String get authSentTo => 'נשלח אל';

  @override
  String get authWaitingForVerification => 'ממתינים לאישור…';

  @override
  String get authResendEmail => 'שליחת האימייל שוב';

  @override
  String authResendIn(String seconds) {
    return 'שליחה שוב בעוד $seconds שנ׳';
  }

  @override
  String get authEmailSent => 'האימייל נשלח';

  @override
  String get authUseAnotherAccount => 'שימוש באימייל אחר';

  @override
  String get authChangeEmailTitle => 'שינוי אימייל';

  @override
  String get authChangeEmailBody =>
      'נשלח קישור חדש. הנתונים שלך נשארים בחשבון הזה.';

  @override
  String get authNewEmail => 'אימייל חדש';

  @override
  String get authSendLink => 'שליחת קישור';

  @override
  String get authSignOutInstead => 'התנתקות במקום';

  @override
  String get authVerificationFailed => 'משהו השתבש. כדאי לנסות שוב.';

  @override
  String get authTooManyEmails => 'יש להמתין דקה לפני שליחת אימייל נוסף.';

  @override
  String get authErrorWrongCredentials => 'האימייל או הסיסמה שגויים';

  @override
  String get authErrorEmailInUse => 'האימייל הזה כבר רשום';

  @override
  String get authErrorWeakPassword => 'הסיסמה חלשה מדי';

  @override
  String get authErrorInvalidEmail => 'כתובת האימייל לא תקינה';

  @override
  String get authErrorRecentLogin => 'יש להתחבר שוב כדי להמשיך';

  @override
  String get authErrorSignIn => 'לא ניתן להתחבר. כדאי לנסות שוב';

  @override
  String get authErrorGeneric => 'משהו השתבש. כדאי לנסות שוב';

  @override
  String get authSignInWithApple => 'התחברות עם Apple';

  @override
  String get authEmailHint => 'you@example.com';

  @override
  String get authPasswordHint => '6 תווים לפחות';

  @override
  String get authOrWithEmail => 'או עם אימייל';

  @override
  String get backupNotYet => 'עדיין לא גובה';

  @override
  String get backupJustNow => 'גובה · עכשיו';

  @override
  String backupMinutesAgo(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'גובה · לפני $minutes דק׳',
      two: 'גובה · לפני 2 דק׳',
      one: 'גובה · לפני דקה',
    );
    return '$_temp0';
  }

  @override
  String backupHoursAgo(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'גובה · לפני $hours שע׳',
      two: 'גובה · לפני שעתיים',
      one: 'גובה · לפני שעה',
    );
    return '$_temp0';
  }

  @override
  String get backupYesterday => 'גובה · אתמול';

  @override
  String backupDaysAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'גובה · לפני $days ימים',
      two: 'גובה · לפני יומיים',
      one: 'גובה · לפני יום',
    );
    return '$_temp0';
  }

  @override
  String get backupExport => 'ייצוא הלילות שלי';

  @override
  String get backupExportInfo => 'הסיכום של כל לילה, כ-CSV וכ-JSON';

  @override
  String get backupDeleteAll => 'מחיקת כל הלילות';

  @override
  String get backupDeleteAllTitle => 'למחוק את כל הלילות?';

  @override
  String get backupDeleteAllMessage =>
      'כל לילה, קטע ויומן נמחקים, בטלפון הזה ובשרת שלנו. החשבון וההגדרות שלך נשארים.';

  @override
  String get backupDeleteAllFailed =>
      'לא ניתן למחוק את כל הלילות. כדאי לנסות שוב.';

  @override
  String get backupExportFailed =>
      'לא ניתן לייצא את הלילות שלך. כדאי לנסות שוב.';

  @override
  String get backupDeletedAll => 'כל הלילות נמחקו';

  @override
  String get captureNotificationChannel => 'לילה';

  @override
  String get captureNotificationTitle => 'הלילה שלך במעקב';

  @override
  String get captureMicrophoneOff => 'המיקרופון כבוי.';

  @override
  String get captureMicrophoneOffMessage => 'בלעדיו אי אפשר למדוד את הלילה.';

  @override
  String get captureAllowMicrophone => 'לאפשר מיקרופון';

  @override
  String get commonCancel => 'ביטול';

  @override
  String get commonRetry => 'לנסות שוב';

  @override
  String get coreStageAwake => 'ער';

  @override
  String get coreStageRem => 'REM';

  @override
  String get coreStageLight => 'קלה';

  @override
  String get coreStageDeep => 'עמוקה';

  @override
  String coreStageDuration(String stage, String duration) {
    return '$stage $duration';
  }

  @override
  String coreStagesLabel(String summary) {
    return 'שלבי שינה: $summary';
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
  String get coreSoundSnoring => 'נחירות';

  @override
  String get coreSoundCough => 'שיעול';

  @override
  String get coreSoundTalking => 'דיבור';

  @override
  String get coreSoundNoise => 'רעש';

  @override
  String coreSoundHeard(String sound) {
    return '$sound, נשמע';
  }

  @override
  String get coreBed => 'שינה';

  @override
  String get coreWake => 'השכמה';

  @override
  String coreNightTime(String name, String time) {
    return '$name $time';
  }

  @override
  String coreNightTimeNote(String name, String time, String note) {
    return '$name $time, $note';
  }

  @override
  String get coreHoldLabel => 'לחיצה ארוכה לסיום הלילה';

  @override
  String get coreHoldHint => 'לחיצה ארוכה לסיום';

  @override
  String get coreHoldDone => 'בוקר טוב';

  @override
  String get coreHoldKeep => 'להמשיך ללחוץ…';

  @override
  String get coreClipDelete => 'מחיקה';

  @override
  String coreClipPlayed(String position, String length) {
    return 'הושמעו $position מתוך $length';
  }

  @override
  String get coreClipPrevious => 'הקטע הקודם';

  @override
  String get coreClipNext => 'הקטע הבא';

  @override
  String get corePause => 'השהיה';

  @override
  String get corePlay => 'הפעלה';

  @override
  String get coreClose => 'סגירה';

  @override
  String get coreBack => 'חזרה';

  @override
  String get coreSettings => 'הגדרות';

  @override
  String get coreTurnOn => 'הפעלה';

  @override
  String get corePlacementLabel =>
      'הטלפון על המזרן ליד הכרית, עם המסך כלפי מטה';

  @override
  String get coreTabTonight => 'הלילה';

  @override
  String get coreTabJournal => 'יומן';

  @override
  String get coreTabInsights => 'תובנות';

  @override
  String get coreTabSounds => 'צלילים';

  @override
  String get coreScoreNone => 'אין ציון.';

  @override
  String coreScoreNoneReason(String reason) {
    return 'אין ציון. $reason';
  }

  @override
  String coreScore(int score) {
    return 'ציון $score';
  }

  @override
  String coreScoreWord(int score, String word) {
    return 'ציון $score, $word';
  }

  @override
  String get coreSounds => 'צלילים';

  @override
  String get coreSoundsNone => 'צלילים: אין';

  @override
  String coreSoundsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'צלילים: $count במהלך הלילה',
      two: 'צלילים: 2 במהלך הלילה',
      one: 'צלילים: אחד במהלך הלילה',
    );
    return '$_temp0';
  }

  @override
  String get corePlayMusic => 'הפעלת מוזיקה';

  @override
  String get coreMuteMusic => 'השתקת מוזיקה';

  @override
  String coreProgressSteps(int done, int steps) {
    return '$done מתוך $steps';
  }

  @override
  String get coreMetricNoValue => 'אין ערך';

  @override
  String get coreMetricBetter => 'טוב יותר';

  @override
  String get coreMetricWorse => 'פחות טוב';

  @override
  String get coreHours => 'שעות';

  @override
  String get coreMinutes => 'דקות';

  @override
  String get coreHoursUnit => 'שע׳';

  @override
  String get coreMinutesUnit => 'דק׳';

  @override
  String get coreAmPm => 'AM או PM';

  @override
  String get coreMoodAwful => 'נורא';

  @override
  String get coreMoodPoor => 'לא טוב';

  @override
  String get coreMoodOkay => 'בסדר';

  @override
  String get coreMoodGood => 'טוב';

  @override
  String get coreMoodGreat => 'מצוין';

  @override
  String get coreMoodLabel => 'איך ההרגשה';

  @override
  String coreTimeRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get coreDeleteNightTitle => 'למחוק את הלילה הזה?';

  @override
  String coreDeleteNightMessage(String day, String times) {
    return '$day, $times. אי אפשר לשחזר אותו.';
  }

  @override
  String get coreDeleteNight => 'מחיקת לילה';

  @override
  String get coreKeepIt => 'להשאיר';

  @override
  String coreSunsetAt(String time) {
    return 'שקיעה $time';
  }

  @override
  String coreSunriseAt(String time) {
    return 'זריחה $time';
  }

  @override
  String coreBpm(int bpm) {
    return '$bpm פעימות/דק׳';
  }

  @override
  String get coreSunset => 'שקיעה';

  @override
  String get coreSunrise => 'זריחה';

  @override
  String coreSunsetTime(String time) {
    return 'שקיעה $time';
  }

  @override
  String coreSunriseTime(String time) {
    return 'זריחה $time';
  }

  @override
  String get corePuffIdle => 'Puff, רגוע';

  @override
  String get corePuffSleepy => 'Puff, ישנוני';

  @override
  String get corePuffAsleep => 'Puff, ישן';

  @override
  String get corePuffWaking => 'Puff, מתעורר';

  @override
  String get corePuffHappy => 'Puff, שמח';

  @override
  String get corePuffConcerned => 'Puff, מודאג';

  @override
  String get corePuffCelebrating => 'Puff, חוגג';

  @override
  String get coreSleepWaveWaves => 'השינה מגיעה בגלים, בערך כל 90 דקות.';

  @override
  String get coreSleepWaveLightDeep => 'קלה, אחר כך עמוקה, ושוב קלה.';

  @override
  String get coreSleepWaveHeavy => 'התעוררות משינה עמוקה היא מה שמרגיש כבד.';

  @override
  String coreSleepWaveWakeUpBy(String time) {
    return 'מתעוררים עד $time. הלילה ממשיך לזרום.';
  }

  @override
  String coreSleepWaveValley(String time) {
    return 'שעון מעורר רגיל ב-$time היה נופל בעמק עמוק.';
  }

  @override
  String coreSleepWaveWaits(String time) {
    return 'מ-$time והלאה, הוא מחכה לרגע הקל ביותר שלך.';
  }

  @override
  String get coreSleepWaveEarly =>
      'קצת מוקדם, בשינה קלה: בוקר טוב יותר, לא שינה אבודה.';

  @override
  String get coreSleepWaveWhatIf => 'מה אם';

  @override
  String coreSleepWavePlain(String time) {
    return 'שעון רגיל ב-$time: כבדות';
  }

  @override
  String get coreSleepWavePlainAlarm => 'שעון מעורר רגיל';

  @override
  String coreSleepWaveWakeBy(String time) {
    return 'השכמה עד $time';
  }

  @override
  String get coreSleepWaveLight => 'קלה';

  @override
  String get coreSleepWaveDeep => 'עמוקה';

  @override
  String get coreSleepWaveCycle => 'כ-90 דק׳';

  @override
  String get coreTourPhoneRests => 'הטלפון מונח על המזרן, ליד הכרית.';

  @override
  String get coreTourFeelsBreathing =>
      'הוא מרגיש את הנשימה הסדירה והתנועות הקטנות שלך.';

  @override
  String get coreTourBecomeStages =>
      'הן הופכות לשלבי השינה שלך: קלה, עמוקה, ער.';

  @override
  String get coreTourMicrophone => 'גם המיקרופון שומע את הלילה.';

  @override
  String get coreTourSoundsKinds => 'נחירות, שיעול, כמה מילים מתוך שינה.';

  @override
  String get coreTourEachLands => 'כל אחד מהם נוחת על הלילה שלך, בזמן שלו.';

  @override
  String get coreTourBreathing => 'נשימה, תנועה';

  @override
  String get coreTourStages => 'שלבים';

  @override
  String get coreTapToSkip => 'הקשה לדילוג';

  @override
  String get coreTourNightTitle => 'ליל שישי';

  @override
  String get coreTourScoreWord => 'טוב';

  @override
  String get coreTourSource => 'טלפון · שלבים משוערים';

  @override
  String get coreTourHowWeMeasure => 'איך אנחנו מודדים';

  @override
  String coreTourInBed(String duration) {
    return '$duration במיטה';
  }

  @override
  String coreClips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count קטעים',
      two: '2 קטעים',
      one: 'קטע אחד',
    );
    return '$_temp0';
  }

  @override
  String get coreTourTimeAsleep => 'זמן שינה';

  @override
  String get coreTourFellAsleepIn => 'נרדמת תוך';

  @override
  String get coreTourEfficiency => 'יעילות';

  @override
  String get coreTourWokeUp => 'התעוררת';

  @override
  String coreTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count פעמים',
      two: 'פעמיים',
      one: 'פעם אחת',
    );
    return '$_temp0';
  }

  @override
  String get coreSkip => 'דילוג';

  @override
  String get coreAllSounds => 'כל הצלילים';

  @override
  String get coreOrbCloseLevel => 'סגירת העוצמה';

  @override
  String get coreOrbSetLevel => 'כוונון העוצמה';

  @override
  String coreOrbDownloading(String name) {
    return '$name, בהורדה';
  }

  @override
  String coreOrbInMix(String name) {
    return '$name, במיקס שלך';
  }

  @override
  String coreOrbNotInMix(String name) {
    return '$name, לא במיקס שלך';
  }

  @override
  String coreOrbVolume(String name) {
    return 'עוצמת $name';
  }

  @override
  String get coreHowOften => 'באיזו תדירות';

  @override
  String coreHowOftenOf(int n, int count) {
    return 'באיזו תדירות, $n מתוך $count';
  }

  @override
  String get feedbackTitle => 'עזרה ומשוב';

  @override
  String get feedbackMessage => 'הודעה';

  @override
  String get feedbackMessageHint => 'מה קרה או מה היית רוצה…';

  @override
  String get feedbackEmail => 'אימייל לתשובה שלנו';

  @override
  String get feedbackNote =>
      'אנחנו מצרפים את גרסת האפליקציה, המכשיר ומזהה החשבון כדי לעזור מהר יותר.';

  @override
  String get feedbackSend => 'שליחה';

  @override
  String get feedbackSent => 'תודה! ההודעה שלך בדרך.';

  @override
  String get feedbackFailed => 'לא ניתן לשלוח את ההודעה. כדאי לנסות שוב.';

  @override
  String get feedbackOffline => 'אין חיבור לאינטרנט';

  @override
  String get feedbackEmptyMessage => 'יש לכתוב הודעה קודם';

  @override
  String get feedbackBadEmail => 'יש להזין אימייל תקין, או להשאיר ריק';

  @override
  String get feedbackEmailHint => 'you@example.com';

  @override
  String formatMinutes(int minutes) {
    return '$minutes דק׳';
  }

  @override
  String formatHours(int hours) {
    return '$hours שע׳';
  }

  @override
  String formatHoursMinutes(int hours, int minutes) {
    return '$hours שע׳ $minutes דק׳';
  }

  @override
  String get gateUpdateRequiredTitle => 'הגיע הזמן לעדכן';

  @override
  String get gateUpdateRequiredMessage =>
      'הגרסה הזו של GoodNight כבר לא נתמכת. יש לעדכן כדי להמשיך לעקוב אחרי הלילות שלך.';

  @override
  String get gateUpdate => 'עדכון';

  @override
  String get gateMaintenanceTitle => 'בתחזוקה';

  @override
  String get gateMaintenanceMessage =>
      'אנחנו מבצעים כמה שיפורים. כדאי לנסות שוב בעוד זמן קצר.';

  @override
  String get gateTryAgain => 'לנסות שוב';

  @override
  String get gateChecking => 'בבדיקה';

  @override
  String get gateUpdateAvailableTitle => 'גרסה חדשה מוכנה';

  @override
  String get gateUpdateAvailableMessage =>
      'כדאי לעדכן את GoodNight לתיקונים ולשיפורים האחרונים.';

  @override
  String get gateLater => 'אחר כך';

  @override
  String get hapticsNotSaved => 'לא ניתן לשמור את הרטט.';

  @override
  String get hapticsTitle => 'רטט';

  @override
  String get hapticsSubtitle => 'נקישות קטנות ברגעים חשובים';

  @override
  String healthNotReached(String source) {
    return 'לא ניתן להגיע אל $source.';
  }

  @override
  String get healthRowSubtitle => 'לילות מהשעון שלך';

  @override
  String get healthNotInstalled => 'לא מותקן';

  @override
  String get healthOff => 'כבוי';

  @override
  String get healthNoData => 'עדיין אין נתונים';

  @override
  String get healthReading => 'בקריאה';

  @override
  String get healthOpenHealthApp => 'פתיחת אפליקציית Health';

  @override
  String get healthOpenHealthConnect => 'פתיחת Health Connect';

  @override
  String get healthReadsSleep => 'שינה ושלביה';

  @override
  String get healthReadsHeart => 'דופק ו-HRV';

  @override
  String get healthReadsBreathing => 'קצב נשימה וחמצן בדם';

  @override
  String get healthReadsTemperature => 'טמפרטורת פרק כף היד';

  @override
  String get healthReadsActivity => 'צעדים ואימונים';

  @override
  String get healthOnlyReadsHealth =>
      'GoodNight רק קורא. הוא אף פעם לא כותב ל-Health.';

  @override
  String get healthOnlyReadsHealthConnect =>
      'GoodNight רק קורא. הוא אף פעם לא כותב ל-Health Connect.';

  @override
  String get healthConnectNotInstalled =>
      'Health Connect עדיין לא נמצא בטלפון הזה.';

  @override
  String get healthGetHealthConnect => 'להתקנת Health Connect';

  @override
  String get healthNothingFromHealth => 'עדיין לא הגיע דבר מ-Health.';

  @override
  String get healthNothingFromHealthConnect =>
      'עדיין לא הגיע דבר מ-Health Connect.';

  @override
  String get healthNoDataIos =>
      'iOS לא מספר לאפליקציות מה התרת. אם התרת שינה, הלילה הבא של השעון יופיע כאן בבוקר. אם לא מגיע דבר, יש להפעיל את GoodNight באפליקציית Health.';

  @override
  String get healthNoDataAndroid =>
      'אם אפליקציית השעון כותבת שינה ל-Health Connect, הלילה הבא שלה יופיע כאן בבוקר.';

  @override
  String get healthOffMessage =>
      'לילות מהשעון מגיעים כל בוקר עם השלבים שלהם, ואיתם:';

  @override
  String healthConnect(String source) {
    return 'חיבור $source';
  }

  @override
  String get healthIosAsksNext => 'iOS ישאל בהמשך.';

  @override
  String get healthHealthConnectAsksNext => 'Health Connect ישאל בהמשך.';

  @override
  String healthLastNight(String source) {
    return 'אתמול בלילה מ-$source.';
  }

  @override
  String healthLastNightReadAt(String source, String time) {
    return 'אתמול בלילה מ-$source, נקרא ב-$time.';
  }

  @override
  String get insightsTitle => 'תובנות';

  @override
  String get insightsFailedTitle => 'לא ניתן לפתוח את הלילות שלך';

  @override
  String get insightsFailedMessage => 'משהו השתבש בטלפון הזה.';

  @override
  String get insightsTryAgain => 'לנסות שוב';

  @override
  String get insightsWeek => 'שבוע';

  @override
  String get insightsMonth => 'חודש';

  @override
  String get insightsPreviousWeek => 'השבוע הקודם';

  @override
  String get insightsPreviousMonth => 'החודש הקודם';

  @override
  String get insightsNextWeek => 'השבוע הבא';

  @override
  String get insightsNextMonth => 'החודש הבא';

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
      other: '$count לילות',
      two: '2 לילות',
      one: 'לילה אחד',
    );
    return '$_temp0';
  }

  @override
  String insightsPeriodNightsAgainst(int count, String period) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count לילות',
      two: '2 לילות',
      one: 'לילה אחד',
    );
    return '$_temp0 · לעומת $period';
  }

  @override
  String insightsNightsToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'עוד שלושה לילות',
      two: 'עוד שני לילות',
      one: 'עוד לילה אחד',
    );
    return '$_temp0';
  }

  @override
  String insightsFewNightsWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'רק $count לילות השבוע',
      two: 'רק 2 לילות השבוע',
      one: 'רק לילה אחד השבוע',
      zero: 'אין לילות השבוע',
    );
    return '$_temp0';
  }

  @override
  String insightsFewNightsMonth(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'רק $count לילות החודש',
      two: 'רק 2 לילות החודש',
      one: 'רק לילה אחד החודש',
      zero: 'אין לילות החודש',
    );
    return '$_temp0';
  }

  @override
  String get insightsFirstWeekMessage =>
      'השבוע הראשון שלך יופיע כאן אחרי שלושה לילות.';

  @override
  String get insightsFirstMonthMessage =>
      'החודש הראשון שלך יופיע כאן אחרי שלושה לילות.';

  @override
  String get insightsWeekNeedsNights => 'שבוע צריך שלושה לילות כדי להופיע.';

  @override
  String get insightsMonthNeedsNights => 'חודש צריך שלושה לילות כדי להופיע.';

  @override
  String get insightsScore => 'ציון';

  @override
  String get insightsAverage => 'ממוצע';

  @override
  String get insightsTimeAsleep => 'זמן שינה';

  @override
  String get insightsScoreSemantic => 'ציון לכל לילה';

  @override
  String insightsScoreSemanticAverage(int average) {
    return 'ציון לכל לילה, ממוצע $average';
  }

  @override
  String get insightsTimeAsleepSemantic => 'זמן שינה לכל לילה לעומת היעד שלך';

  @override
  String get insightsScoreSameWeek => 'כמו בשבוע הקודם';

  @override
  String get insightsScoreSameMonth => 'כמו בחודש הקודם';

  @override
  String insightsScoreChangeWeek(String change) {
    return '$change לעומת השבוע הקודם';
  }

  @override
  String insightsScoreChangeMonth(String change) {
    return '$change לעומת החודש הקודם';
  }

  @override
  String get insightsGoalExact => 'בדיוק היעד שלך';

  @override
  String insightsGoalUnder(String distance, String goal) {
    return '$distance מתחת ליעד ה-$goal שלך';
  }

  @override
  String insightsGoalOver(String distance, String goal) {
    return '$distance מעל ליעד ה-$goal שלך';
  }

  @override
  String insightsGoalReached(int reached, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count לילות',
      two: '2 לילות',
      one: 'לילה אחד',
    );
    return '$reached מתוך $_temp0 הגיעו ליעד שלך.';
  }

  @override
  String get insightsBedAndWake => 'שינה והשכמה';

  @override
  String insightsTargets(String bed, String wake) {
    return 'יעדים $bed – $wake';
  }

  @override
  String insightsClockRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get insightsOnAverage => 'בממוצע';

  @override
  String insightsBedWakeSemantic(String bed, String wake) {
    return 'שעות שינה והשכמה לכל לילה, בממוצע $bed עד $wake';
  }

  @override
  String get insightsSunTitle => 'שינה, השכמה והשמש';

  @override
  String insightsDaylightLength(String length) {
    return 'אור יום $length';
  }

  @override
  String insightsSunSemantic(String sunset, String sunrise) {
    return 'שעות שינה והשכמה לכל לילה לעומת אור היום, שקיעה $sunset, זריחה $sunrise';
  }

  @override
  String get insightsAsleep => 'שינה';

  @override
  String get insightsDaylight => 'אור יום';

  @override
  String get insightsWakeAroundSunrise => 'ההשכמה שלך סביב הזריחה.';

  @override
  String insightsWakeBeforeSunrise(String duration) {
    return 'ההשכמה שלך כ-$duration לפני הזריחה.';
  }

  @override
  String insightsWakeAfterSunrise(String duration) {
    return 'ההשכמה שלך כ-$duration אחרי הזריחה.';
  }

  @override
  String insightsDaysAsLong(String day) {
    return 'הימים ארוכים כמו ב-$day.';
  }

  @override
  String insightsDaysShorter(String duration, String day) {
    return 'הימים קצרים ב-$duration מאשר ב-$day.';
  }

  @override
  String insightsDaysLonger(String duration, String day) {
    return 'הימים ארוכים ב-$duration מאשר ב-$day.';
  }

  @override
  String insightsDayInYear(String day, int year) {
    return '$day $year';
  }

  @override
  String get insightsRegularity => 'סדירות';

  @override
  String get insightsBedSpread => 'פיזור שעת השינה';

  @override
  String get insightsWakeSpread => 'פיזור שעת ההשכמה';

  @override
  String insightsSpreadValue(String duration) {
    return '± $duration';
  }

  @override
  String get insightsSpreadSame => 'יציב כמו קודם';

  @override
  String insightsSpreadSteadier(String duration) {
    return 'יציב יותר ב-$duration';
  }

  @override
  String insightsSpreadLessSteady(String duration) {
    return 'פחות יציב ב-$duration';
  }

  @override
  String get insightsSpreadNote => 'כמה לילה רגיל סוטה מהשעה הממוצעת שלך.';

  @override
  String get insightsStages => 'שלבים';

  @override
  String insightsStagesNote(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count לילות',
      two: '2 לילות',
      one: 'לילה אחד',
    );
    return '$_temp0 · לילה ממוצע';
  }

  @override
  String get insightsSleepDebt => 'חוב שינה';

  @override
  String get insightsDebtLastDays => '14 הימים האחרונים';

  @override
  String get insightsDebtOverLastDays => 'ב-14 הימים האחרונים';

  @override
  String get insightsDebtOverTheseDays => 'ב-14 הימים האלה';

  @override
  String insightsDebtSemanticLastDays(String debt) {
    return 'חוב שינה ב-14 הימים האחרונים: $debt';
  }

  @override
  String insightsDebtSemanticPeriod(String period, String debt) {
    return 'חוב שינה ב-$period: $debt';
  }

  @override
  String insightsDebtNote(String goal) {
    return 'כל לילה מתחת ל-$goal מוסיף לו; כל לילה מעל מחזיר ממנו קצת.';
  }

  @override
  String get insightsFactors => 'גורמים';

  @override
  String get insightsLast90Days => '90 הימים האחרונים';

  @override
  String get insightsFactorsWaiting =>
      'גורם מופיע אחרי 5 לילות איתו ו-5 בלעדיו, ב-90 הימים האחרונים.';

  @override
  String get insightsFactorsIntro =>
      'הלילות שלך עם כל גורם, לעומת הלילות בלעדיו. לא סיבה, רק מה שקרה.';

  @override
  String get insightsFactorBarsScore =>
      'עמודות: הציון בלילות האלה, לעומת לילות בלעדיו. הקשה על עמודה מציגה אותה.';

  @override
  String get insightsFactorBarsTimeAsleep =>
      'עמודות: דקות שינה בלילות האלה, לעומת לילות בלעדיו. הקשה על עמודה מציגה אותה.';

  @override
  String get insightsFactorActiveDay => 'יום פעיל';

  @override
  String get insightsFactorWorkout => 'אימון';

  @override
  String get insightsFactorLateWorkout => 'אימון מאוחר';

  @override
  String get insightsTagCaffeineLate => 'קפאין מאוחר';

  @override
  String get insightsTagAlcohol => 'אלכוהול';

  @override
  String get insightsTagLateMeal => 'ארוחה מאוחרת';

  @override
  String get insightsTagExercise => 'פעילות גופנית';

  @override
  String get insightsTagStress => 'לחץ';

  @override
  String get insightsTagScreenInBed => 'מסך במיטה';

  @override
  String get insightsTagNap => 'תנומה';

  @override
  String get insightsTagUnwell => 'לא בקו הבריאות';

  @override
  String get insightsTagInSentenceCaffeineLate => 'קפאין מאוחר';

  @override
  String get insightsTagInSentenceAlcohol => 'אלכוהול';

  @override
  String get insightsTagInSentenceLateMeal => 'ארוחה מאוחרת';

  @override
  String get insightsTagInSentenceExercise => 'פעילות גופנית';

  @override
  String get insightsTagInSentenceStress => 'לחץ';

  @override
  String get insightsTagInSentenceScreenInBed => 'מסך במיטה';

  @override
  String get insightsTagInSentenceNap => 'תנומה';

  @override
  String get insightsTagInSentenceUnwell => 'לא בקו הבריאות';

  @override
  String get insightsNightsWithCaffeineLate => 'עם קפאין מאוחר';

  @override
  String get insightsNightsWithAlcohol => 'עם אלכוהול';

  @override
  String get insightsNightsWithLateMeal => 'עם ארוחה מאוחרת';

  @override
  String get insightsNightsWithExercise => 'עם פעילות גופנית';

  @override
  String get insightsNightsWithStress => 'עם לחץ';

  @override
  String get insightsNightsWithScreenInBed => 'עם מסך במיטה';

  @override
  String get insightsNightsAfterNap => 'אחרי תנומה';

  @override
  String get insightsNightsWhenUnwell => 'כשלא הרגשת טוב';

  @override
  String get insightsNightsAfterActiveDay => 'אחרי יום פעיל';

  @override
  String get insightsNightsAfterWorkout => 'אחרי אימון';

  @override
  String get insightsNightsAfterLateWorkout => 'אחרי אימון מאוחר';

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
      other: 'ב-$count הלילות',
      two: 'בשני הלילות',
      one: 'בלילה האחד',
    );
    String _temp1 = intl.Intl.selectLogic(score, {
      'lower': 'הציון שלך היה נמוך ב-$points',
      'higher': 'הציון שלך היה גבוה ב-$points',
      'other': 'הציון שלך היה זהה',
    });
    String _temp2 = intl.Intl.selectLogic(slept, {
      'less': 'ישנת $duration פחות',
      'more': 'ישנת $duration יותר',
      'other': 'ישנת אותו זמן',
    });
    return '$_temp0 $nights, $_temp1 ו$_temp2.';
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
      other: 'ב-$count הלילות',
      two: 'בשני הלילות',
      one: 'בלילה האחד',
    );
    String _temp1 = intl.Intl.selectLogic(score, {
      'lower': 'הציון שלך היה נמוך ב-$points',
      'higher': 'הציון שלך היה גבוה ב-$points',
      'other': 'הציון שלך היה זהה',
    });
    String _temp2 = intl.Intl.selectLogic(slept, {
      'less': 'ישנת $duration פחות',
      'more': 'ישנת $duration יותר',
      'other': 'ישנת אותו זמן',
    });
    return 'מ-$source. $_temp0 $nights, $_temp1 ו$_temp2.';
  }

  @override
  String insightsFactorProgressWith(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total לילות',
      two: '2 לילות',
      one: 'לילה אחד',
    );
    return '$count מתוך $_temp0 איתו';
  }

  @override
  String insightsFactorProgressWithout(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total לילות',
      two: '2 לילות',
      one: 'לילה אחד',
    );
    return '$count מתוך $_temp0 בלעדיו';
  }

  @override
  String insightsGatheringOne(String first) {
    return '$first: עדיין אוספים לילות.';
  }

  @override
  String insightsGatheringTwo(String first, String second) {
    return '$first ו$second: עדיין אוספים לילות.';
  }

  @override
  String insightsGatheringMore(String first, String second, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'עוד $count תגיות',
      two: 'עוד 2 תגיות',
      one: 'עוד תגית אחת',
    );
    return '$first, $second ו$_temp0: עדיין אוספים לילות.';
  }

  @override
  String get journalTitle => 'יומן';

  @override
  String get journalAddNight => 'הוספת לילה';

  @override
  String get journalDeleteFailed => 'לא ניתן למחוק את הלילה. כדאי לנסות שוב.';

  @override
  String get journalLoadFailedTitle => 'לא ניתן לפתוח את הלילות שלך';

  @override
  String get journalLoadFailedMessage => 'משהו השתבש בטלפון הזה.';

  @override
  String get journalTryAgain => 'לנסות שוב';

  @override
  String get journalEmptyTitle => 'עדיין אין לילות';

  @override
  String get journalEmptyMessage => 'הלילות שלך יתאספו כאן, אחד בכל בוקר.';

  @override
  String journalMonthAverages(int score, String duration) {
    return 'ממוצע $score · $duration';
  }

  @override
  String get journalDelete => 'מחיקה';

  @override
  String get journalManual => 'ידני';

  @override
  String get journalEditNight => 'עריכת לילה';

  @override
  String get journalAddNightMessage => 'שעות שינה והשכמה נותנות ציון חלקי.';

  @override
  String get journalEditNightMessage => 'נוסף על ידך · ציון חלקי';

  @override
  String get journalSave => 'שמירה';

  @override
  String get journalDeleteNight => 'מחיקת לילה';

  @override
  String get journalWakeNotAfterBed => 'שעת ההשכמה חייבת להיות אחרי שעת השינה';

  @override
  String journalTooLong(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'לילה יכול להיות $hours שעות לכל היותר',
      two: 'לילה יכול להיות שעתיים לכל היותר',
      one: 'לילה יכול להיות שעה אחת לכל היותר',
    );
    return '$_temp0';
  }

  @override
  String get journalInFuture => 'הלילה הזה עוד לא הסתיים';

  @override
  String get journalWokeUpOn => 'יום ההשכמה';

  @override
  String journalDayTaken(String day) {
    return 'כבר יש לך לילה ב-$day';
  }

  @override
  String get journalOpenIt => 'לפתוח אותו';

  @override
  String get journalBedTime => 'שעת שינה';

  @override
  String get journalWakeTime => 'שעת השכמה';

  @override
  String journalInBed(String duration) {
    return '$duration במיטה';
  }

  @override
  String get journalSaveFailed => 'לא ניתן לשמור את הלילה. כדאי לנסות שוב.';

  @override
  String get journalWokeUpOnMessage => 'הלילה שייך ליום שבו התעוררת.';

  @override
  String get journalDone => 'סיום';

  @override
  String get journalToday => 'היום';

  @override
  String get journalYesterday => 'אתמול';

  @override
  String get languageTitle => 'שפה';

  @override
  String get languagePhone => 'שפת הטלפון';

  @override
  String languagePhoneNow(String language) {
    return 'שפת הטלפון ($language)';
  }

  @override
  String get languageSaveFailed => 'לא ניתן לשמור את השפה.';

  @override
  String get nightTagCaffeineLate => 'קפאין מאוחר';

  @override
  String get nightTagAlcohol => 'אלכוהול';

  @override
  String get nightTagLateMeal => 'ארוחה מאוחרת';

  @override
  String get nightTagExercise => 'פעילות גופנית';

  @override
  String get nightTagStress => 'לחץ';

  @override
  String get nightTagScreenInBed => 'מסך במיטה';

  @override
  String get nightTagNap => 'תנומה';

  @override
  String get nightTagUnwell => 'לא בקו הבריאות';

  @override
  String get nightTargetsReadFailed => 'לא ניתן לקרוא את יעדי השינה שלך.';

  @override
  String get nightTargetsSaveFailed => 'לא ניתן לשמור את יעדי השינה שלך.';

  @override
  String get nightSettingsSection => 'שינה';

  @override
  String get nightSleepGoal => 'יעד שינה';

  @override
  String get nightWakeUpBy => 'השכמה עד';

  @override
  String nightWakeOutOfRange(String earliest, String latest) {
    return 'שעת ההשכמה צריכה להיות בין $earliest ל-$latest.';
  }

  @override
  String nightGoalTooLong(String longest) {
    return 'יעד השינה יכול להיות $longest לכל היותר.';
  }

  @override
  String get nightBed => 'שעת שינה';

  @override
  String get nightBedSubtitle => 'לפי היעד והחלון החכם שלך';

  @override
  String get nightSave => 'שמירה';

  @override
  String nightActivityWakeUpBy(String time) {
    return 'השכמה עד $time';
  }

  @override
  String nightActivitySmartFrom(String time) {
    return 'חכם מ-$time';
  }

  @override
  String get nightActivitySnoozed => 'בנודניק';

  @override
  String nightActivityRingsAgainAt(String time) {
    return 'יצלצל שוב ב-$time';
  }

  @override
  String get nightActivityGoodMorning => 'בוקר טוב';

  @override
  String nightActivityWakeUpByRangAt(String wake, String rang) {
    return 'השכמה עד $wake · צלצל ב-$rang';
  }

  @override
  String get nightActivityTapToEnd => 'הקשה לסיום הלילה';

  @override
  String nightActivitySnooze(String duration) {
    return 'נודניק $duration';
  }

  @override
  String get nightActivityStop => 'עצירה';

  @override
  String get onboardingContinue => 'המשך';

  @override
  String get onboardingNotNow => 'לא עכשיו';

  @override
  String get onboardingTryAgain => 'לנסות שוב';

  @override
  String get onboardingSave => 'שמירה';

  @override
  String get onboardingBack => 'חזרה';

  @override
  String get onboardingHaveAccount => 'כבר יש לי חשבון';

  @override
  String onboardingSystemAsksNext(String system) {
    return '$system ישאל בהמשך.';
  }

  @override
  String get onboardingStoreAppleHealth => 'Apple Health';

  @override
  String get onboardingStoreHealthApp => 'Health';

  @override
  String get onboardingStoreHealthConnect => 'Health Connect';

  @override
  String get onboardingFinishSignInFailed => 'לא ניתן להשלים את ההתחברות.';

  @override
  String get onboardingWelcomeTitle => 'שינה, נמדדת בעדינות';

  @override
  String get onboardingWelcomeBody =>
      'Puff ילמד את הלילות שלך יחד איתך. כמה שאלות, ומתחילים הלילה.';

  @override
  String get onboardingWelcomeStart => 'מתחילים';

  @override
  String get onboardingReasonsTitle => 'מה מביא אותך לכאן?';

  @override
  String get onboardingReasonsSubtitle =>
      'אפשר לבחור כמה שמתאים. התוכנית שלך תיבנה סביבם.';

  @override
  String get onboardingReasonFallingAsleep => 'להירדם';

  @override
  String get onboardingReasonSleepingThrough => 'לישון לילה שלם';

  @override
  String get onboardingReasonWakingRested => 'לקום רענן';

  @override
  String get onboardingReasonUnderstandingSleep => 'להבין את השינה שלי';

  @override
  String get onboardingReasonSnoring => 'נחירות';

  @override
  String get onboardingFactorsTitle => 'מה משפיע על השינה שלך?';

  @override
  String get onboardingFactorsSubtitle =>
      'אפשר לבחור כל מה שרלוונטי. הטיפים שלך ומה ש-Puff מקשיב לו מתחילים כאן.';

  @override
  String get onboardingFactorStress => 'לחץ';

  @override
  String get onboardingFactorSnoring => 'נחירות';

  @override
  String get onboardingFactorLateScreens => 'מסכים מאוחרים';

  @override
  String get onboardingFactorIrregularSchedule => 'לוח זמנים לא קבוע';

  @override
  String get onboardingFactorRacingThoughts => 'מחשבות מתרוצצות';

  @override
  String get onboardingFactorTemperature => 'טמפרטורה';

  @override
  String get onboardingFactorPartner => 'בן או בת זוג';

  @override
  String get onboardingFactorChildren => 'ילדים';

  @override
  String get onboardingFactorPet => 'חיית מחמד';

  @override
  String get onboardingFactorNoise => 'רעש';

  @override
  String get onboardingFactorBathroomBreaks => 'יציאות לשירותים';

  @override
  String get onboardingFactorCaffeine => 'קפאין';

  @override
  String get onboardingFactorAlcohol => 'אלכוהול';

  @override
  String get onboardingSexTitle => 'מה המין שלך?';

  @override
  String get onboardingSexSubtitle =>
      'השינה משתנה בדרכים שונות לאורך החיים. זה רק מכוונן את התובנות שלך.';

  @override
  String get onboardingSexFemale => 'נקבה';

  @override
  String get onboardingSexMale => 'זכר';

  @override
  String get onboardingSexNotSaid => 'לא לציין';

  @override
  String get onboardingAgeTitle => 'מה הגיל שלך?';

  @override
  String get onboardingAgeSubtitle => 'כמות השינה שצריך משתנה עם הגיל.';

  @override
  String onboardingAgeUnit(int age) {
    String _temp0 = intl.Intl.pluralLogic(
      age,
      locale: localeName,
      other: 'שנים',
      two: 'שנים',
      one: 'שנה',
    );
    return '$_temp0';
  }

  @override
  String get onboardingAgeNotSaid => 'לא לציין';

  @override
  String get onboardingConsentTitle => 'נתוני השינה שלך';

  @override
  String get onboardingConsentProcessTitle => 'מה אנחנו מעבדים';

  @override
  String onboardingConsentProcessBody(String store) {
    return 'איך זזים ואיך החדר נשמע בלילה, התשובות שלך, ואם מאשרים, $store.';
  }

  @override
  String get onboardingConsentWhereTitle => 'לאן זה הולך';

  @override
  String get onboardingConsentWhereBody =>
      'כל לילה מגובה בחשבון שלך ועוזר לאמן את מודל השינה של GoodNight. לאימון נשלחות גם הקלטות קצרות של צלילי הלילה, גם אם מכבים את \"שמירת קטעים\", וגם הערות טכניות, כמו מתי האפליקציה הייתה פתוחה או השמיעה צליל, הפרעות כמו שיחות ועוצמת הקול של הטלפון שלך.';

  @override
  String get onboardingConsentAnalyticsTitle =>
      'ניתוח שימוש ודוחות קריסה פעילים';

  @override
  String onboardingConsentAnalyticsBody(String store) {
    return 'מקושרים למזהה אקראי ולא לשם שלך. ההסכמה מוסיפה את תוצאות הלילות שהטלפון מודד ואת המקור של כל לילה, אף פעם לא ערכים מ-$store או הקלטות. אפשר לכבות אותם בהגדרות.';
  }

  @override
  String get onboardingConsentAgree => 'הסכמה והמשך';

  @override
  String get onboardingConsentPolicy => 'לקריאת מדיניות הפרטיות';

  @override
  String get onboardingConsentReadOn => 'להמשך הקריאה';

  @override
  String get onboardingConsentNotReady =>
      'עוד לא? התשובות שלך נשארות בטלפון הזה עד שמסכימים.';

  @override
  String get onboardingConsentFailed =>
      'לא ניתן לשמור את ההסכמה שלך. כדאי לנסות שוב.';

  @override
  String get onboardingHealthPastTitle => 'הלילות הקודמים שלך';

  @override
  String onboardingHealthPastBody(String store) {
    return 'GoodNight קורא את הלילות שכבר נמצאים ב-$store, כך שהתוכנית שלך מתחילה מהם.';
  }

  @override
  String get onboardingHealthStagesTitle => 'שלבים מהשעון שלך';

  @override
  String get onboardingHealthStagesBodyApple =>
      'עם Apple Watch במיטה, השלבים והדופק שלו מצטרפים.';

  @override
  String get onboardingHealthStagesBodyAndroid =>
      'עם שעון או צמיד במיטה, השלבים והדופק שלו מצטרפים.';

  @override
  String get onboardingHealthReadOnlyTitle => 'קריאה בלבד';

  @override
  String get onboardingHealthReadOnlyBody =>
      'אין שעון? GoodNight עובד גם בלעדיו.';

  @override
  String onboardingHealthAllow(String store) {
    return 'לאפשר $store';
  }

  @override
  String get onboardingSleepSoFarTitle => 'השינה שלך עד עכשיו';

  @override
  String onboardingSleepSoFarSubtitle(String store) {
    return 'מ-$store. הקשה על שעה משנה אותה.';
  }

  @override
  String get onboardingSleepSoFarConfirm => 'נראה נכון';

  @override
  String get onboardingUsualSleepTitle => 'מתי בדרך כלל הולכים לישון?';

  @override
  String get onboardingUsualSleepSubtitle => 'אפשר לשנות אותן בכל עת.';

  @override
  String onboardingNoHistory(String store) {
    return 'עדיין אין היסטוריית שינה מ-$store, אז מתחילים מהשעות הרגילות שלך.';
  }

  @override
  String get onboardingBedTime => 'שעת שינה';

  @override
  String get onboardingWakeTime => 'שעת השכמה';

  @override
  String onboardingGoalLine(String goal) {
    return '$goal שינה · היעד שלך';
  }

  @override
  String get onboardingGoalNote => 'אפשר לשנות אותו בהגדרות.';

  @override
  String onboardingHealthNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count הלילות האחרונים שלך',
      two: 'שני הלילות האחרונים שלך',
      one: 'הלילה האחרון שלך',
    );
    return '$_temp0';
  }

  @override
  String onboardingHealthSource(String store, String source) {
    return '$store · $source';
  }

  @override
  String get onboardingInBedOnAverage => 'במיטה בממוצע';

  @override
  String get onboardingUsualBedTime => 'שעת שינה רגילה';

  @override
  String get onboardingUsualWakeTime => 'שעת השכמה רגילה';

  @override
  String onboardingChartNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count הלילות האחרונים',
      two: 'שני הלילות האחרונים',
      one: 'הלילה האחרון',
    );
    return '$_temp0';
  }

  @override
  String onboardingChartSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'שעות שינה והשכמה ב-$count הלילות האחרונים',
      two: 'שעות שינה והשכמה בשני הלילות האחרונים',
      one: 'שעות שינה והשכמה בלילה האחרון',
    );
    return '$_temp0';
  }

  @override
  String onboardingHealthSays(String time) {
    return 'לפי Health $time. כדאי לבחור את מה שמרגיש נכון.';
  }

  @override
  String onboardingTimeSemantics(String label, String time) {
    return '$label, $time';
  }

  @override
  String get onboardingWatchTitle => 'עונדים שעון במיטה?';

  @override
  String onboardingWatchSubtitle(String store) {
    return 'GoodNight קורא אותו מ-$store.';
  }

  @override
  String get onboardingWatchPhoneOnly => 'לא, רק הטלפון';

  @override
  String get onboardingWatchApple => 'Apple Watch';

  @override
  String get onboardingWatchOther => 'שעון או צמיד אחר';

  @override
  String get onboardingWatchAny => 'שעון או צמיד';

  @override
  String get onboardingWatchNote =>
      'עם שעון, השלבים מגיעים ממנו והצלילים מהטלפון.';

  @override
  String get onboardingTourMorningTitle => 'כל בוקר, שידור חוזר קצר';

  @override
  String get onboardingTourMorningBody =>
      'הלילה שלך מתנגן מחדש בכמה שניות, ואז הדוח מתייצב.';

  @override
  String get onboardingListeningFailed => 'לא ניתן להקשיב לחדר שלך.';

  @override
  String get onboardingListeningTitle => 'בואו נקשיב לחדר שלך';

  @override
  String get onboardingListeningTryIt =>
      'אפשר לנסות עכשיו: להגיד משהו, או למחוא כף. ולראות את הרמה עולה.';

  @override
  String get onboardingListeningAllow => 'לאפשר מיקרופון';

  @override
  String get onboardingListeningRefusedTitle => 'Puff לא שומע את החדר שלך';

  @override
  String get onboardingListeningRefusedBody =>
      'בלי המיקרופון הטלפון לא שומע את הלילות שלך. אפשר לאשר אותו מאוחר יותר בהגדרות.';

  @override
  String get onboardingListeningPrompt => 'להשתעל, לדבר, או להשמיע רעש.';

  @override
  String get onboardingRoomLevelUnknown => 'רמת החדר לא ידועה';

  @override
  String onboardingRoomLevel(int level) {
    String _temp0 = intl.Intl.pluralLogic(
      level,
      locale: localeName,
      other: 'רמת החדר $level דציבלים',
      two: 'רמת החדר $level דציבלים',
      one: 'רמת החדר דציבל אחד',
    );
    return '$_temp0';
  }

  @override
  String get onboardingLevelUnknown => '– דציבל';

  @override
  String onboardingLevel(int level) {
    return '$level דציבל';
  }

  @override
  String get onboardingOpenSettings => 'פתיחת ההגדרות';

  @override
  String onboardingRoomRests(int level) {
    return 'החדר שלך שקט ב-$level דציבל';
  }

  @override
  String get onboardingRoomRestsNote => 'בלילה Puff רושם מה שעולה מעל זה.';

  @override
  String get onboardingAlarmSaveFailed => 'לא ניתן לשמור את השעון המעורר.';

  @override
  String get onboardingWakeUpBy => 'השכמה עד';

  @override
  String onboardingWakeUpBySemantics(String time) {
    return 'השכמה עד $time';
  }

  @override
  String get onboardingWindowOff => 'כבוי';

  @override
  String onboardingAlarmAtWake(String wake) {
    return 'ב-$wake, גם בשינה עמוקה.';
  }

  @override
  String onboardingAlarmBetween(String from, String wake) {
    return 'בין $from ל-$wake, ברגע הקל ביותר שלך.';
  }

  @override
  String onboardingBedStays(String bed, String goal) {
    return 'שעת השינה נשארת $bed, ליעד של $goal.';
  }

  @override
  String onboardingBedMoves(String bed, String goal) {
    return 'שעת השינה זזה ל-$bed, כדי לישון עדיין $goal.';
  }

  @override
  String onboardingNeverAfter(String wake) {
    return 'אף פעם לא אחרי $wake.';
  }

  @override
  String get onboardingSetAlarm => 'כיוון השעון';

  @override
  String get onboardingWakeSheetMessage =>
      'השכמה חכמה עשויה לצלצל מוקדם יותר, אף פעם לא מאוחר יותר.';

  @override
  String onboardingWakeOutOfRange(String earliest, String latest) {
    return 'שעת ההשכמה צריכה להיות בין $earliest ל-$latest.';
  }

  @override
  String onboardingBedOutOfRange(String earliest, String latest) {
    return 'שעת השינה צריכה להיות בין $earliest ל-$latest.';
  }

  @override
  String get onboardingFirstMixTitle => 'זה מה שהתנגן עד עכשיו.';

  @override
  String get onboardingFirstMixBody =>
      'אפשר להתאים אותו: לגרור צליל פנימה או החוצה, להקיש עליו כדי לכוונן את העוצמה. שומעים מיד, והוא נשמר כמיקס הראשון שלך.';

  @override
  String get onboardingNudgeOff => 'תזכורת השינה כבויה';

  @override
  String get onboardingNudgeTitle => 'תזכורת לפני השינה';

  @override
  String onboardingNudgeNoteTitle(String time) {
    return 'הודעה שקטה ב-$time';
  }

  @override
  String onboardingNudgeLeadHalfHour(String bed) {
    return 'חצי שעה לפני שעת השינה שלך, $bed.';
  }

  @override
  String onboardingNudgeLeadHour(String bed) {
    return 'שעה לפני שעת השינה שלך, $bed.';
  }

  @override
  String onboardingNudgeLeadMinutes(int minutes, String bed) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes דקות לפני שעת השינה שלך, $bed.',
      two: '2 דקות לפני שעת השינה שלך, $bed.',
      one: 'דקה לפני שעת השינה שלך, $bed.',
    );
    return '$_temp0';
  }

  @override
  String get onboardingNudgeOnlyTitle => 'רק זו';

  @override
  String get onboardingNudgeOnlyBody =>
      'בלי חדשות ובלי מבצעים. רק התזכורת שקבעת.';

  @override
  String get onboardingNudgeChangeTitle => 'בשליטתך';

  @override
  String get onboardingNudgeChangeBody =>
      'אפשר להזיז או לכבות אותה בכל עת בהגדרות.';

  @override
  String get onboardingNudgeAllow => 'לאפשר התראות';

  @override
  String get onboardingNudgeDeclined =>
      'בינתיים בלי תזכורת. אפשר להפעיל אותה בכל עת בהגדרות › התראות.';

  @override
  String get onboardingNudgeOffTitle => 'ההתראות כבויות';

  @override
  String onboardingNudgeOffBody(String system, String time) {
    return 'כיבית אותן במסך השעון המעורר. אפשר להפעיל אותן בהגדרות של $system, והתזכורת תגיע ב-$time.';
  }

  @override
  String get onboardingNudgeTurnOn => 'הפעלה';

  @override
  String get onboardingLocationRealTitle => 'השמיים האמיתיים';

  @override
  String get onboardingLocationRealBody =>
      'הסצנה של הלילה שוקעת עם השקיעה שלך ומתעוררת עם הזריחה שלך.';

  @override
  String get onboardingLocationMorningTitle => 'אור בוקר';

  @override
  String get onboardingLocationMorningBody =>
      'כל בוקר מראה מתי השמש זורחת, כדי לתפוס אור יום מוקדם.';

  @override
  String get onboardingLocationSeasonsTitle => 'העונות שלך';

  @override
  String get onboardingLocationSeasonsBody =>
      'התובנות מציבות את אורך הימים שלך לצד השינה שלך.';

  @override
  String get onboardingLocationFromZone => 'לפי אזור הזמן שלך';

  @override
  String get onboardingLocationTitle => 'השמיים שלך';

  @override
  String get onboardingLocationAllow => 'לאפשר מיקום';

  @override
  String onboardingLocationPrivacy(String system) {
    return 'רק בערך איפה שנמצאים, וזה נשאר בטלפון הזה. $system ישאל בהמשך.';
  }

  @override
  String get onboardingLocationRefused =>
      'גם זה בסדר. אפשר להשתמש במיקום מאוחר יותר בהגדרות › זמני השמש.';

  @override
  String onboardingLocationRefusedCity(String city) {
    return 'גם זה בסדר. הזריחה והשקיעה יגיעו מאזור הזמן שלך, $city. אפשר להשתמש במיקום מאוחר יותר בהגדרות › זמני השמש.';
  }

  @override
  String onboardingLocationSkyLabel(String month, String dayLength) {
    return '$month · $dayLength';
  }

  @override
  String get onboardingBuildingTitle => 'בונים את התוכנית שלך';

  @override
  String get onboardingBuildingBody => 'מהתשובות שלך, צעד אחר צעד.';

  @override
  String get onboardingSeeMyPlan => 'לתוכנית שלי';

  @override
  String onboardingPlanTargets(String wake, String goal) {
    return 'השכמה $wake, $goal שינה';
  }

  @override
  String onboardingPlanTargetsResult(String bed, String lightsOut) {
    return 'שינה ב-$bed, כיבוי אורות עד $lightsOut';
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
      other: 'עוד $count',
      two: 'עוד 2',
      one: 'עוד אחד',
    );
    return '$first, $second, $third ו$_temp0';
  }

  @override
  String onboardingPlanConcernsResult(int count, String countWord) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'הדוח שלך עוקב אחרי כל $countWord',
      two: 'הדוח שלך עוקב אחרי שניהם',
      one: 'הדוח שלך עוקב אחריו',
    );
    return '$_temp0';
  }

  @override
  String onboardingPlanCountWord(String count) {
    String _temp0 = intl.Intl.selectLogic(count, {
      '3': 'השלושה',
      '4': 'הארבעה',
      '5': 'החמישה',
      '6': 'השישה',
      '7': 'השבעה',
      '8': 'השמונה',
      '9': 'התשעה',
      '10': 'העשרה',
      'other': 'ה-$count',
    });
    return '$_temp0';
  }

  @override
  String onboardingPlanRoomResult(int level) {
    return 'Puff רושם צלילים מעל $level דציבל';
  }

  @override
  String onboardingPlanWatch(int count, String source) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$source, $count הלילות האחרונים',
      two: '$source, שני הלילות האחרונים',
      one: '$source, הלילה האחרון',
    );
    return '$_temp0';
  }

  @override
  String onboardingPlanWatchAverage(String asleep) {
    return '$asleep בממוצע';
  }

  @override
  String onboardingPlanWatchAverageGain(String asleep, String gain) {
    return '$asleep בממוצע · עוד $gain להרוויח';
  }

  @override
  String onboardingPlanSunrise(String time) {
    return 'זריחה ב-$time אצלך';
  }

  @override
  String onboardingPlanSmartWindow(String from, String wake) {
    return 'חלון חכם $from – $wake';
  }

  @override
  String onboardingPlanWakeAt(String wake) {
    return 'השכמה ב-$wake';
  }

  @override
  String get onboardingConcernFallingAsleep => 'הירדמות';

  @override
  String get onboardingConcernWakingAtNight => 'התעוררות בלילה';

  @override
  String get onboardingConcernWakingTired => 'קימה בעייפות';

  @override
  String get onboardingConcernSnoring => 'נחירות';

  @override
  String get onboardingConcernUnderstandingSleep => 'הבנת השינה שלך';

  @override
  String get onboardingConcernStress => 'לחץ';

  @override
  String get onboardingConcernLateScreens => 'מסכים מאוחרים';

  @override
  String get onboardingConcernIrregularSchedule => 'לוח זמנים לא קבוע';

  @override
  String get onboardingConcernRacingThoughts => 'מחשבות מתרוצצות';

  @override
  String get onboardingConcernTemperature => 'הטמפרטורה בחדר';

  @override
  String get onboardingConcernPartner => 'בן או בת זוג';

  @override
  String get onboardingConcernChildren => 'ילדים';

  @override
  String get onboardingConcernPet => 'חיית מחמד';

  @override
  String get onboardingConcernNoise => 'רעש';

  @override
  String get onboardingConcernBathroomBreaks => 'יציאות לשירותים';

  @override
  String get onboardingConcernCaffeine => 'קפאין מאוחר';

  @override
  String get onboardingConcernAlcohol => 'אלכוהול';

  @override
  String get onboardingSummaryChapter => 'פרק 3 · התוכנית שלך';

  @override
  String get onboardingSummaryTitle => 'התוכנית שלך';

  @override
  String onboardingSummaryReminder(String time) {
    return 'תזכורת לשינה ב-$time';
  }

  @override
  String get onboardingStagesApple => 'שלבים מה-Apple Watch שלך';

  @override
  String get onboardingStagesWatch => 'שלבים מהשעון שלך';

  @override
  String get onboardingSoundsPhone => 'צלילים מהטלפון';

  @override
  String get onboardingMovementPhone => 'תנועה מהטלפון שעל המזרן';

  @override
  String get onboardingJournalNights => 'לילות שמוסיפים ביומן';

  @override
  String get onboardingJournalMicOff => 'המיקרופון כבוי, לכן הטלפון לא מודד';

  @override
  String get onboardingEveryNight => 'כל לילה';

  @override
  String onboardingGoalPerNight(String goal) {
    return '$goal בלילה';
  }

  @override
  String onboardingSmartFrom(String time) {
    return 'חכם מ-$time';
  }

  @override
  String get onboardingSignInFailed => 'לא ניתן להתחבר.';

  @override
  String get onboardingSignInTitle => 'שמירת הלילות שלך';

  @override
  String get onboardingSignInBody =>
      'הלילות והמינוי שלך נשארים עם החשבון, בטלפון הזה ובבא אחריו.';

  @override
  String get onboardingSignInApple => 'התחברות עם Apple';

  @override
  String get onboardingSignInGoogle => 'המשך עם Google';

  @override
  String get onboardingSignInEmail => 'המשך עם אימייל';

  @override
  String get onboardingSoundsGathering => 'אוספים את צלילי הלילה';

  @override
  String get onboardingSoundsOfflineTitle => 'הצלילים צריכים חיבור';

  @override
  String get onboardingSoundsFailedTitle => 'לא ניתן לטעון את הצלילים';

  @override
  String get onboardingSoundsOfflineBody =>
      'GoodNight מוריד את צלילי הלילה פעם אחת. אחר כך הם מתנגנים בלי חיבור.';

  @override
  String get onboardingSoundsFailedBody => 'GoodNight ינסה שוב בעצמו בעוד רגע.';

  @override
  String onboardingTrialTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count הלילות הראשונים שלך בחינם',
      two: 'שני הלילות הראשונים שלך בחינם',
      one: 'הלילה הראשון שלך בחינם',
    );
    return '$_temp0';
  }

  @override
  String get onboardingTrialTonight => 'הלילה';

  @override
  String onboardingTrialNight(int night) {
    return 'לילה $night';
  }

  @override
  String get onboardingTrialOpensTitle => 'הלילה: הכול נפתח';

  @override
  String get onboardingTrialOpensLine => 'היום לא משלמים כלום.';

  @override
  String onboardingTrialReminderTitle(int night) {
    return 'לילה $night: נזכיר לך';
  }

  @override
  String get onboardingTrialReminderLine => 'הודעה יומיים לפני שזה נגמר.';

  @override
  String get onboardingTrialCheckDate => 'כדאי לבדוק את התאריך בהגדרות.';

  @override
  String onboardingTrialPlanTitle(int night) {
    return 'אחרי לילה $night: המינוי שלך מתחיל';
  }

  @override
  String get onboardingTrialPlanLine =>
      'אפשר לבטל בכל עת לפני כן, ושום דבר לא יחויב.';

  @override
  String onboardingTrialTryFor(String price) {
    return 'לנסות ב-$price';
  }

  @override
  String onboardingTrialNightsLabel(int count, int reminder) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count לילות בחינם החל מהלילה, עם תזכורת בלילה $reminder.',
      two: 'שני לילות בחינם החל מהלילה, עם תזכורת בלילה $reminder.',
      one: 'לילה אחד בחינם החל מהלילה, עם תזכורת בלילה $reminder.',
    );
    return '$_temp0';
  }

  @override
  String onboardingTrialNightsLabelNoReminder(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count לילות בחינם החל מהלילה.',
      two: 'שני לילות בחינם החל מהלילה.',
      one: 'לילה אחד בחינם החל מהלילה.',
    );
    return '$_temp0';
  }

  @override
  String get reminderChannelName => 'תזכורת לשינה';

  @override
  String get reminderChannelDescription => 'הודעה לפני שעת השינה שלך.';

  @override
  String get reminderNotificationTitle => 'הגיע הזמן להירגע';

  @override
  String reminderNotificationBody(String time, String goal) {
    return 'שינה ב-$time שומרת על יעד ה-$goal שלך.';
  }

  @override
  String get reminderUnreadable =>
      'לא ניתן לקרוא את התזכורת לשינה. מוצגת ברירת המחדל.';

  @override
  String get reminderNotSaved => 'לא ניתן לשמור את התזכורת לשינה.';

  @override
  String get reminderSection => 'התראות';

  @override
  String get reminderTitle => 'תזכורת לשינה';

  @override
  String get reminderOff => 'כבויה';

  @override
  String get reminderNotificationsOff => 'ההתראות כבויות: התזכורת לא תוצג.';

  @override
  String reminderSheetMessage(String time) {
    return 'לפני שינה ב-$time, לפי שעת ההשכמה ויעד השינה שלך.';
  }

  @override
  String reminderAt(String time) {
    return 'ב-$time';
  }

  @override
  String get reminderRemindMe => 'להזכיר לי';

  @override
  String reminderLeadBefore(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes דק׳ לפני',
      two: '2 דק׳ לפני',
      one: 'דקה לפני',
    );
    return '$_temp0';
  }

  @override
  String get reminderRefusedTitle => 'ההתראות כבויות';

  @override
  String reminderRefusedMessage(String system) {
    return 'התזכורת פועלת, אבל $system לא יציג אותה עד שההתראות יאושרו.';
  }

  @override
  String get reminderTurnOn => 'הפעלה';

  @override
  String get reminderNotNow => 'לא עכשיו';

  @override
  String get reviewTitle => 'נהנים מ-GoodNight?';

  @override
  String get reviewMessage => 'התשובה שלך עוזרת לנו להשתפר.';

  @override
  String get reviewYes => 'כן!';

  @override
  String get reviewNo => 'לא ממש';

  @override
  String get reviewClose => 'סגירה';

  @override
  String get reviewThanksTitle => 'תודה שסיפרת לנו';

  @override
  String get reviewThanksMessage => 'אפשר לספר לנו מה לשפר, ונבדוק את זה.';

  @override
  String get reviewWriteToUs => 'כתיבה אלינו';

  @override
  String get soundsSettingsUnreadable =>
      'לא ניתן לקרוא את שמירת הקטעים. מוצגת ברירת המחדל.';

  @override
  String get soundsSettingsNotSaved => 'לא ניתן לשמור את שמירת הקטעים.';

  @override
  String get soundsSettingsSection => 'צלילי הלילה';

  @override
  String get soundsSaveClips => 'שמירת קטעים';

  @override
  String get soundsSaveClipsSubtitle =>
      'בכל מקרה הצלילים נרשמים וההקלטות נשלחות לאימון GoodNight';

  @override
  String get soundsQuestionsTitle => 'לעזור ל-Puff ללמוד';

  @override
  String soundsQuestionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'שלושה צלילים שלא היינו בטוחים לגביהם.',
      two: 'שני צלילים שלא היינו בטוחים לגביהם.',
      one: 'צליל אחד שלא היינו בטוחים לגביו.',
    );
    return '$_temp0';
  }

  @override
  String get soundsStopClip => 'עצירת הקטע';

  @override
  String get soundsPlayClip => 'הפעלת הקטע';

  @override
  String get soundsQuestionsThanks => 'תודה! זה עוזר ל-Puff ללמוד.';

  @override
  String get soundsYes => 'כן';

  @override
  String get soundsNo => 'לא';

  @override
  String get soundsWhatWasIt => 'מה זה היה?';

  @override
  String get soundsSomethingElse => 'משהו אחר';

  @override
  String get soundsAskSnoring => 'האם אלה היו נחירות?';

  @override
  String get soundsAskCough => 'האם זה היה שיעול?';

  @override
  String get soundsAskSpeech => 'האם זה היה דיבור?';

  @override
  String get soundsAskNoise => 'האם זה היה רעש חזק?';

  @override
  String get soundsKindSnoring => 'נחירות';

  @override
  String get soundsKindCough => 'שיעול';

  @override
  String get soundsKindSpeech => 'דיבור';

  @override
  String get soundsKindNoise => 'רעש חזק';

  @override
  String soundsSeconds(int seconds) {
    return '$seconds שנ׳';
  }

  @override
  String soundsGroupLine(String kind, String amount) {
    return '$kind · $amount';
  }

  @override
  String soundsGroupLineUnknown(String kind, String amount) {
    return '$kind · $amount · סוג לא ידוע';
  }

  @override
  String get soundsChipAll => 'הכול';

  @override
  String get soundsChipNoise => 'רעש';

  @override
  String get soundsNoClipsSnoring => 'לא נותרו קטעי נחירות.';

  @override
  String get soundsNoClipsCough => 'לא נותרו קטעי שיעול.';

  @override
  String get soundsNoClipsSpeech => 'לא נותרו קטעי דיבור.';

  @override
  String get soundsNoClipsNoise => 'לא נותרו קטעי רעש חזק.';

  @override
  String get soundsNoneSnoring => 'לא נשמעו נחירות.';

  @override
  String get soundsNoneCough => 'לא נשמע שיעול.';

  @override
  String get soundsNoneSpeech => 'לא נשמע דיבור.';

  @override
  String get soundsNoneNoise => 'לא נשמעו רעשים חזקים.';

  @override
  String soundsSpan(String from, String to) {
    return '$from–$to';
  }

  @override
  String get soundsPageTitle => 'צלילי הלילה';

  @override
  String get soundsDeleteFailed => 'לא ניתן למחוק את הקטע. כדאי לנסות שוב.';

  @override
  String get soundsNightGoneTitle => 'הלילה הזה כבר לא קיים';

  @override
  String get soundsNightGoneMessage => 'ייתכן שהוא נמחק.';

  @override
  String get soundsBack => 'חזרה';

  @override
  String get soundsNightFailedTitle => 'לא ניתן לפתוח את הלילה';

  @override
  String get soundsNightFailedMessage => 'יש לחזור ולנסות שוב.';

  @override
  String soundsHeaderClips(String night, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$night · $count קטעים',
      two: '$night · 2 קטעים',
      one: '$night · קטע אחד',
    );
    return '$_temp0';
  }

  @override
  String soundsHeaderSounds(String night, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$night · $count צלילים',
      two: '$night · 2 צלילים',
      one: '$night · צליל אחד',
    );
    return '$_temp0';
  }

  @override
  String get soundsClipsOff =>
      'הקטעים כבויים, לכן אי אפשר להשמיע את הצלילים האלה.';

  @override
  String get soundsSettingsLink => 'הגדרות';

  @override
  String soundsMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ועוד $count צלילים.',
      two: 'ועוד 2 צלילים.',
      one: 'ועוד צליל אחד.',
    );
    return '$_temp0';
  }

  @override
  String get soundsPlay => 'הפעלה';

  @override
  String get soundsDelete => 'מחיקה';

  @override
  String soundsDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count צלילים נמחקו',
      two: '2 צלילים נמחקו',
      one: 'הקטע נמחק',
    );
    return '$_temp0';
  }

  @override
  String get soundsUndo => 'ביטול';

  @override
  String soundsClipPlace(String time, int index, int total) {
    return '$time · $index מתוך $total';
  }

  @override
  String get soundsClipNotPlayed => 'לא ניתן להשמיע את הקטע הזה.';

  @override
  String soundsDeleteSounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'מחיקת $count צלילים',
      two: 'מחיקת 2 צלילים',
      one: 'מחיקה',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardTitle => 'צלילים';

  @override
  String soundsCardShaded(String spans) {
    return 'מוצלל: הצלילים שלך התנגנו, $spans.';
  }

  @override
  String soundsCardPlayedSpan(String from, String to) {
    return '$from – $to';
  }

  @override
  String get soundsCardAllNight =>
      'הצלילים שלך התנגנו כל הלילה, לכן לא האזנו לצלילי הלילה.';

  @override
  String get soundsCardListen => 'האזנה ללילה';

  @override
  String get soundsCardSee => 'צלילי הלילה';

  @override
  String soundsCardClips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count קטעים',
      two: '2 קטעים',
      one: 'קטע אחד',
    );
    return '$_temp0';
  }

  @override
  String soundsCardSounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count צלילים',
      two: '2 צלילים',
      one: 'צליל אחד',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardNone => 'אין';

  @override
  String get soundsCardWearable =>
      'כדי לשמוע נחירות ודיבור, יש להתחיל את הלילה בלשונית ״הלילה״ כשהטלפון על המיטה.';

  @override
  String get soundsCardQuiet => 'לילה שקט. לא נשמעו נחירות, שיעול או דיבור.';

  @override
  String get soundsCardSnoring => 'נחירות';

  @override
  String soundsCardCoughs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'שיעולים',
      two: 'שיעולים',
      one: 'שיעול',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardTalking => 'דיבור';

  @override
  String soundsCardNoises(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'רעשים חזקים',
      two: 'רעשים חזקים',
      one: 'רעש חזק',
    );
    return '$_temp0';
  }

  @override
  String soundsCardCount(String value, String label) {
    return '$value $label';
  }

  @override
  String get soundsActivityPause => 'השהיה';

  @override
  String get soundsActivityPlay => 'הפעלה';

  @override
  String get soundsActivityStop => 'עצירה';

  @override
  String get soundscapeMixSaved => 'המיקס נשמר.';

  @override
  String get soundscapeMixNotSaved => 'לא ניתן לשמור את המיקס.';

  @override
  String get soundscapeTryAgain => 'לנסות שוב';

  @override
  String get soundscapeNotPlayed => 'לא ניתן להשמיע את הצלילים.';

  @override
  String soundscapeNotDownloadedNamed(String name) {
    return 'לא ניתן להוריד את $name.';
  }

  @override
  String get soundscapeNotDownloaded => 'לא ניתן להוריד את הצלילים.';

  @override
  String get soundscapeGettingSounds => 'הצלילים בדרך';

  @override
  String get soundscapeStopSounds => 'עצירת הצלילים';

  @override
  String get soundscapePlaySounds => 'הפעלת הצלילים';

  @override
  String get soundscapeSaveMix => 'שמירת המיקס';

  @override
  String get soundscapeAllNight => 'כל הלילה';

  @override
  String get soundscapeTimerTitle => 'עצירת הצלילים אחרי';

  @override
  String get soundscapeAllSoundsTitle => 'כל הצלילים';

  @override
  String get soundscapeAllSoundsMessage => 'הקשה על צליל מוסיפה אותו למיקס.';

  @override
  String get soundscapeMixFullLead => 'המיקס שלך מלא.';

  @override
  String soundscapeMixFullMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'יש בו מקום ל-$count צלילים: יש להוציא אחד מהטבעת כדי להוסיף אחר.',
      two: 'יש בו מקום ל-2 צלילים: יש להוציא אחד מהטבעת כדי להוסיף אחר.',
      one: 'יש בו מקום לצליל אחד: יש להוציא אותו מהטבעת כדי להוסיף אחר.',
    );
    return '$_temp0';
  }

  @override
  String soundscapeMinutesLeft(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'נותרו $minutes דק׳',
      two: 'נותרו 2 דק׳',
      one: 'נותרה דקה',
    );
    return '$_temp0';
  }

  @override
  String soundscapeControlLine(String title, String left) {
    return '$title · $left';
  }

  @override
  String soundscapeGetting(String title) {
    return '$title בדרך';
  }

  @override
  String soundscapePause(String title) {
    return 'השהיית $title';
  }

  @override
  String soundscapePlay(String title) {
    return 'הפעלת $title';
  }

  @override
  String get soundscapeCardTitle => 'צלילים';

  @override
  String soundscapeCardOn(String title, String timer) {
    return 'צלילים: $title, $timer';
  }

  @override
  String soundscapeCardOffLabel(String title) {
    return 'צלילים: $title, כבוי';
  }

  @override
  String get soundscapeCardOff => 'כבוי';

  @override
  String get soundscapeCardAllNight =>
      'הצלילים שלך מתנגנים כל הלילה, לכן לא נאזין לצלילי הלילה.';

  @override
  String get soundscapePageFailedTitle => 'לא ניתן לפתוח את הצלילים';

  @override
  String get soundscapePageFailedMessage =>
      'יש לסגור את האפליקציה ולפתוח אותה שוב.';

  @override
  String get soundscapePageLabel => 'צלילים';

  @override
  String get soundscapePlaybackChannel => 'צלילים';

  @override
  String get soundscapePlaybackTitle => 'הצלילים שלך מתנגנים';

  @override
  String get soundscapeSaveMixTitle => 'שמירת המיקס';

  @override
  String get soundscapeSaveMixMessage => 'יש לתת שם למיקס.';

  @override
  String get soundscapeRenameMixTitle => 'שינוי שם המיקס';

  @override
  String get soundscapeRenameMixMessage => 'יש לתת למיקס הזה שם חדש.';

  @override
  String get soundscapeMixNameLabel => 'שם';

  @override
  String get soundscapeMixNameSave => 'שמירה';

  @override
  String get soundscapeMixRename => 'שינוי שם';

  @override
  String get soundscapeMixDelete => 'מחיקה';

  @override
  String get soundscapeMixDeleted => 'המיקס נמחק.';

  @override
  String get soundscapeUndo => 'ביטול';

  @override
  String get soundscapeMixNotDeleted => 'לא ניתן למחוק את המיקס.';

  @override
  String soundscapeMixesFull(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'יש $count מיקסים שמורים. יש למחוק אחד כדי לשמור אחר.',
      two: 'יש 2 מיקסים שמורים. יש למחוק אחד כדי לשמור אחר.',
      one: 'יש מיקס שמור אחד. יש למחוק אותו כדי לשמור אחר.',
    );
    return '$_temp0';
  }

  @override
  String get soundscapeMixOptionsHint => 'שינוי שם או מחיקה';

  @override
  String get subscriptionPlanMonthly => 'חודשי';

  @override
  String get subscriptionPlanYearly => 'שנתי';

  @override
  String get subscriptionPlanLifetime => 'לכל החיים';

  @override
  String subscriptionPerMonth(String price) {
    return '$price/חודש';
  }

  @override
  String subscriptionPerYear(String price) {
    return '$price/שנה';
  }

  @override
  String get subscriptionTitle => 'להשיג את GoodNight';

  @override
  String get subscriptionTitleTrial => 'לנסות את GoodNight בחינם';

  @override
  String get subscriptionSubscribe => 'הרשמה למינוי';

  @override
  String subscriptionTryFor(String price) {
    return 'לנסות ב-$price';
  }

  @override
  String subscriptionTermsMonthly(String price) {
    return '$price. מתחדש מדי חודש עד לביטול.';
  }

  @override
  String subscriptionTermsYearly(String price) {
    return '$price. מתחדש מדי שנה עד לביטול.';
  }

  @override
  String subscriptionTermsTrialMonthly(String trial, String price) {
    return '$trial בחינם, ואז $price. מתחדש מדי חודש עד לביטול.';
  }

  @override
  String subscriptionTermsTrialYearly(String trial, String price) {
    return '$trial בחינם, ואז $price. מתחדש מדי שנה עד לביטול.';
  }

  @override
  String subscriptionDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ימים',
      two: 'יומיים',
      one: 'יום אחד',
    );
    return '$_temp0';
  }

  @override
  String subscriptionWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count שבועות',
      two: 'שבועיים',
      one: 'שבוע אחד',
    );
    return '$_temp0';
  }

  @override
  String subscriptionMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count חודשים',
      two: 'חודשיים',
      one: 'חודש אחד',
    );
    return '$_temp0';
  }

  @override
  String subscriptionYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count שנים',
      two: 'שנתיים',
      one: 'שנה אחת',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTrialChip(String trial) {
    return '$trial בחינם';
  }

  @override
  String get subscriptionNoTrial => 'ללא תקופת ניסיון';

  @override
  String get subscriptionToday => 'היום';

  @override
  String get subscriptionTodayFree => 'גישה מלאה, בחינם';

  @override
  String subscriptionDay(int day) {
    return 'יום $day';
  }

  @override
  String get subscriptionReminderLine => 'נזכיר לך יומיים לפני שזה נגמר';

  @override
  String get subscriptionCheckDate => 'כדאי לבדוק את התאריך בהגדרות';

  @override
  String subscriptionChargeLine(String price) {
    return '$price מתחיל, אלא אם תבטל';
  }

  @override
  String subscriptionTodayPaid(String price) {
    return '$price, גישה מלאה';
  }

  @override
  String get subscriptionEveryMonth => 'כל חודש';

  @override
  String get subscriptionEveryYear => 'כל שנה';

  @override
  String subscriptionRenewsLine(String price) {
    return '$price מתחדש, עד שתבטל';
  }

  @override
  String subscriptionNothingBefore(int day) {
    return 'אפשר לבטל בכל עת. אין חיוב לפני יום $day.';
  }

  @override
  String get subscriptionCancelInSettings => 'אפשר לבטל בכל עת בהגדרות.';

  @override
  String subscriptionFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ניסיון חינם של $count ימים',
      two: 'ניסיון חינם של יומיים',
      one: 'יום חינם',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ניסיון חינם של $count שבועות',
      two: 'ניסיון חינם של שבועיים',
      one: 'שבוע חינם',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ניסיון חינם של $count חודשים',
      two: 'ניסיון חינם של חודשיים',
      one: 'חודש חינם',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ניסיון חינם של $count שנים',
      two: 'ניסיון חינם של שנתיים',
      one: 'שנה חינם',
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
    return '$trial מגיע עם מסלול ״$trialPlan״. מסלול ״$plan״ מתחיל היום ב-$price.';
  }

  @override
  String subscriptionWinBackElsewhere(
    String trialPlan,
    String length,
    String plan,
    String price,
  ) {
    return 'מסלול ״$trialPlan״ כולל $length בחינם. מסלול ״$plan״ מתחיל היום ב-$price.';
  }

  @override
  String get subscriptionShieldTitle => 'אין חיוב';

  @override
  String subscriptionShieldLine(int day) {
    return 'לפני יום $day';
  }

  @override
  String get subscriptionShieldCancelTitle => 'ביטול';

  @override
  String get subscriptionShieldCancelLine => 'בכל עת';

  @override
  String subscriptionShieldRemind(int day, String price, int reminder) {
    return 'בחינם עד יום $day, ואז $price אלא אם תבטל. נזכיר לך ביום $reminder.';
  }

  @override
  String subscriptionShieldCheckDate(int day, String price) {
    return 'בחינם עד יום $day, ואז $price אלא אם תבטל. כדאי לבדוק את התאריך בהגדרות.';
  }

  @override
  String subscriptionShieldFree(int day, String price) {
    return 'בחינם עד יום $day, ואז $price אלא אם תבטל.';
  }

  @override
  String subscriptionShieldMonthly(String price) {
    return '$price היום, ואז כל חודש עד שתבטל.';
  }

  @override
  String subscriptionShieldYearly(String price) {
    return '$price היום, ואז כל שנה עד שתבטל.';
  }

  @override
  String get subscriptionNothingToRestore => 'לא נמצא מינוי לשחזור.';

  @override
  String get subscriptionNotEntitled =>
      'הרכישה בוצעה אבל עדיין לא פעילה. כדאי לנסות שחזור.';

  @override
  String get subscriptionPending =>
      'ממתין לאישור. GoodNight ייפתח מיד לאחר האישור.';

  @override
  String get subscriptionOffline => 'אין חיבור. יש להתחבר ולנסות שוב.';

  @override
  String get subscriptionStoreUnavailable => 'רכישות לא זמינות במכשיר הזה.';

  @override
  String get subscriptionPlanUnavailable => 'המסלול הזה לא זמין כרגע.';

  @override
  String get subscriptionAlreadyOwned =>
      'המסלול הזה כבר שלך. כדאי לנסות שחזור.';

  @override
  String get subscriptionFailed => 'משהו השתבש. כדאי לנסות שוב.';

  @override
  String get subscriptionFinishFailed => 'לא ניתן לסיים. כדאי לנסות שוב.';

  @override
  String get subscriptionTryAgain => 'לנסות שוב';

  @override
  String get subscriptionLastStep => 'שלב אחרון';

  @override
  String get subscriptionLoadFailedTitle => 'לא ניתן לטעון את המסלולים';

  @override
  String get subscriptionLoadFailedMessage => 'יש לבדוק את החיבור ולנסות שוב.';

  @override
  String get subscriptionRestore => 'שחזור';

  @override
  String get subscriptionRestoring => 'מתבצע שחזור…';

  @override
  String get subscriptionTerms => 'תנאים';

  @override
  String get subscriptionPrivacy => 'פרטיות';

  @override
  String get subscriptionReminderChannel => 'תזכורת לתקופה בחינם';

  @override
  String get subscriptionReminderChannelInfo =>
      'הודעה יומיים לפני שהתקופה בחינם מסתיימת.';

  @override
  String get subscriptionReminderTitle => 'התקופה בחינם מסתיימת בעוד יומיים';

  @override
  String get subscriptionReminderBody => 'אין חיוב אם מבטלים היום.';

  @override
  String subscriptionRowTitle(String plan) {
    return 'GoodNight $plan';
  }

  @override
  String subscriptionEnds(String date) {
    return 'מסתיים ב-$date';
  }

  @override
  String subscriptionFreeUntil(String date) {
    return 'בחינם עד $date';
  }

  @override
  String subscriptionFreeUntilThen(String date, String price) {
    return 'בחינם עד $date, ואז $price';
  }

  @override
  String subscriptionRenews(String date) {
    return 'מתחדש ב-$date';
  }

  @override
  String subscriptionRenewsAt(String date, String price) {
    return 'מתחדש ב-$date ב-$price';
  }

  @override
  String get subscriptionBillingIssue =>
      'החנות לא הצליחה לגבות את התשלום האחרון. יש לעדכן אותו בניהול המינוי.';

  @override
  String get subscriptionManageFailed => 'לא ניתן לפתוח את המינויים בחנות.';

  @override
  String get subscriptionSection => 'מינוי';

  @override
  String get subscriptionManage => 'ניהול המינוי';

  @override
  String get subscriptionDeleteTitle => 'יש לך מינוי פעיל';

  @override
  String get subscriptionDeleteMessage =>
      'מחיקת החשבון לא מבטלת אותו. החנות ממשיכה לחייב עד שתבטל אותו שם.';

  @override
  String get subscriptionDeleteContinue => 'להמשיך במחיקה';

  @override
  String subscriptionStartFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'להתחיל $count ימים חינם',
      two: 'להתחיל יומיים חינם',
      one: 'להתחיל יום חינם',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'להתחיל $count שבועות חינם',
      two: 'להתחיל שבועיים חינם',
      one: 'להתחיל שבוע חינם',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'להתחיל $count חודשים חינם',
      two: 'להתחיל חודשיים חינם',
      one: 'להתחיל חודש חינם',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'להתחיל $count שנים חינם',
      two: 'להתחיל שנתיים חינם',
      one: 'להתחיל שנה חינם',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'גישה מלאה, בחינם ל-$count ימים',
      two: 'גישה מלאה, בחינם ליומיים',
      one: 'גישה מלאה, בחינם ליום',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'גישה מלאה, בחינם ל-$count שבועות',
      two: 'גישה מלאה, בחינם לשבועיים',
      one: 'גישה מלאה, בחינם לשבוע',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'גישה מלאה, בחינם ל-$count חודשים',
      two: 'גישה מלאה, בחינם לחודשיים',
      one: 'גישה מלאה, בחינם לחודש',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'גישה מלאה, בחינם ל-$count שנים',
      two: 'גישה מלאה, בחינם לשנתיים',
      one: 'גישה מלאה, בחינם לשנה',
    );
    return '$_temp0';
  }

  @override
  String subscriptionWinBackChip(String length) {
    return 'ברוך שובך · $length בחינם';
  }

  @override
  String subscriptionNothingBeforeDate(String date) {
    return 'אפשר לבטל בכל עת. אין חיוב לפני $date.';
  }

  @override
  String subscriptionShieldLineDate(String date) {
    return 'לפני $date';
  }

  @override
  String subscriptionShieldRemindDate(
    String date,
    String price,
    String reminder,
  ) {
    return 'בחינם עד $date, ואז $price אלא אם תבטל. נזכיר לך ב-$reminder.';
  }

  @override
  String subscriptionShieldCheckSettingsDate(String date, String price) {
    return 'בחינם עד $date, ואז $price אלא אם תבטל. כדאי לבדוק את התאריך בהגדרות.';
  }

  @override
  String subscriptionShieldFreeDate(String date, String price) {
    return 'בחינם עד $date, ואז $price אלא אם תבטל.';
  }

  @override
  String sunUpSince(String time) {
    return 'השמש זורחת מאז $time.';
  }

  @override
  String sunUpSinceAbout(String time) {
    return 'השמש זורחת מאז $time בערך.';
  }

  @override
  String sunSunriseAt(String time) {
    return 'זריחה ב-$time.';
  }

  @override
  String sunSunriseAtAbout(String time) {
    return 'זריחה בערך ב-$time.';
  }

  @override
  String get sunDaylightNow =>
      'עשר דקות של אור יום עכשיו יעזרו לך לישון הלילה.';

  @override
  String get sunDaylightSoon =>
      'עשר דקות של אור יום זמן קצר אחרי הזריחה יעזרו לך לישון הלילה.';

  @override
  String get sunSection => 'שמש ושמיים';

  @override
  String get sunEstimated => 'זמני השמש משוערים.';

  @override
  String get sunAllowLocationMessage => 'כדאי לאפשר מיקום לזריחה ולשקיעה שלך.';

  @override
  String get sunAllowLocation => 'לאפשר מיקום';

  @override
  String get sunTimes => 'זמני השמש';

  @override
  String get sunNotKnownYet => 'עדיין לא ידוע';

  @override
  String get sunUpAllDay => 'שמש כל היום';

  @override
  String get sunDownAllDay => 'בלי שמש כל היום';

  @override
  String sunAllDayFromTimeZone(String times) {
    return '$times, לפי אזור הזמן שלך';
  }

  @override
  String sunTimesFromTimeZone(String sunrise, String sunset) {
    return 'בערך $sunrise ו-$sunset, לפי אזור הזמן שלך';
  }

  @override
  String get sunFromLocation => 'לפי המיקום שלך';

  @override
  String sunTimesValue(String sunrise, String sunset) {
    return '$sunrise · $sunset';
  }

  @override
  String get tonightGoodMorning => 'בוקר טוב';

  @override
  String get tonightGoodAfternoon => 'צהריים טובים';

  @override
  String get tonightGoodEvening => 'ערב טוב';

  @override
  String get tonightCheckIn => 'איך ישנת?';

  @override
  String get tonightSeeNight => 'הלילה שלי';

  @override
  String get tonightStartSleep => 'התחלת שינה';

  @override
  String tonightSourceAppleWatch(String source) {
    return 'Apple Watch · דרך $source';
  }

  @override
  String tonightSourceWatch(String source) {
    return 'השעון שלך · דרך $source';
  }

  @override
  String get tonightTitle => 'הלילה';

  @override
  String tonightLastNightScore(int score) {
    return 'אתמול בלילה $score';
  }

  @override
  String get tonightAllowMicrophone => 'לאפשר את המיקרופון';

  @override
  String tonightNoPhoneWatch(String link) {
    return 'הלילות שלך מגיעים מהשעון. $link כדי למדוד גם עם הטלפון.';
  }

  @override
  String tonightNoPhoneJournal(String link) {
    return 'הלילות שלך מגיעים מהיומן. $link כדי למדוד עם הטלפון.';
  }

  @override
  String get tonightLastNight => 'אתמול בלילה';

  @override
  String tonightTimeRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get tonightAsleep => 'שינה';

  @override
  String get tonightInBed => 'במיטה';

  @override
  String get tonightToFallAsleep => 'עד ההירדמות';

  @override
  String get tonightEstimated => 'הערכה מהטלפון';

  @override
  String get tonightTargetsSaveFailed => 'לא ניתן לשמור את יעדי השינה שלך.';

  @override
  String get tonightBedSheetTitle => 'שעת שינה';

  @override
  String tonightBedOutOfRange(String earliest, String latest) {
    return 'שעת השינה צריכה להיות בין $earliest ל-$latest.';
  }

  @override
  String get tonightSave => 'שמירה';

  @override
  String get trackedNightWakeUpBy => 'השכמה עד';

  @override
  String trackedNightWakeUpByTime(String time) {
    return 'השכמה עד $time';
  }

  @override
  String get trackedNightAlarmOff => 'כבוי';

  @override
  String get trackedNightAlarmTonight => 'שעון מעורר הלילה';

  @override
  String get trackedNightWindowOff => 'כבוי';

  @override
  String trackedNightAlarmTooLate(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'יכול לצלצל לכל היותר $hours שעות אחרי ההתחלה.',
      two: 'יכול לצלצל לכל היותר שעתיים אחרי ההתחלה.',
      one: 'יכול לצלצל לכל היותר שעה אחרי ההתחלה.',
    );
    return '$_temp0';
  }

  @override
  String trackedNightSmartWindow(String from, String wake) {
    return 'בין $from ל-$wake, ברגע הקל ביותר שלך.';
  }

  @override
  String get trackedNightAlarmNotificationsOff =>
      'ההתראות כבויות: נודניק ועצירה רק באפליקציה.';

  @override
  String get trackedNightNoAlarmTonight =>
      'אין שעון מעורר הלילה. יש לסיים את הלילה בעצמך בבוקר.';

  @override
  String get trackedNightWakeSheetMessage =>
      'השכמה חכמה עשויה לצלצל מוקדם יותר, אף פעם לא מאוחר יותר.';

  @override
  String trackedNightWakeTooLate(int hours, String latest) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other:
          'יכול לצלצל לכל היותר $hours שעות אחרי ההתחלה. כרגע, לכל המאוחר ב-$latest.',
      two:
          'יכול לצלצל לכל היותר שעתיים אחרי ההתחלה. כרגע, לכל המאוחר ב-$latest.',
      one: 'יכול לצלצל לכל היותר שעה אחרי ההתחלה. כרגע, לכל המאוחר ב-$latest.',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightSave => 'שמירה';

  @override
  String get trackedNightCheckInOpenFailedTitle => 'לא ניתן לפתוח את הלילה';

  @override
  String get trackedNightCheckInOpenFailedMessage => 'יש לחזור ולנסות שוב.';

  @override
  String get trackedNightBack => 'חזרה';

  @override
  String get trackedNightFinishFailed =>
      'לא ניתן לסיים את הלילה. כדאי לנסות שוב.';

  @override
  String get trackedNightFinishFailedLater =>
      'לא ניתן לסיים את הלילה. כדאי לנסות שוב, או לחזור: הוא יסתיים בפעם הבאה ש-GoodNight ייפתח.';

  @override
  String get trackedNightBackToTonight => 'חזרה ל״הלילה״';

  @override
  String get trackedNightGoodMorning => 'בוקר טוב';

  @override
  String get trackedNightHowDoYouFeel => 'איך ההרגשה?';

  @override
  String trackedNightCheckInNight(String night, String start, String end) {
    return '$night · $start – $end';
  }

  @override
  String get trackedNightNoteLabel => 'הערה';

  @override
  String get trackedNightNoteHint => 'משהו על הלילה? (לא חובה)';

  @override
  String get trackedNightSeeMyNight => 'הלילה שלי';

  @override
  String get trackedNightTagsTonight => 'הלילה';

  @override
  String trackedNightTagsHealthSource(String store) {
    return 'אימונים וצעדים מגיעים מ-$store.';
  }

  @override
  String get trackedNightTagsTitle => 'תגיות';

  @override
  String get trackedNightTagsEdit => 'עריכה';

  @override
  String get trackedNightTagsNone => 'אין תגיות ללילה הזה.';

  @override
  String trackedNightWorkoutAt(String time) {
    return 'אימון $time';
  }

  @override
  String trackedNightWorkoutFrom(String time, String store) {
    return 'האימון ב-$time הגיע מ-$store.';
  }

  @override
  String get trackedNightDone => 'סיום';

  @override
  String get trackedNightDeleteFailed =>
      'לא ניתן למחוק את הלילה. כדאי לנסות שוב.';

  @override
  String get trackedNightAnswerSaveFailed =>
      'לא ניתן לשמור את התשובה שלך. כדאי לנסות שוב.';

  @override
  String get trackedNightTagsSaveFailed =>
      'לא ניתן לשמור את התגיות. כדאי לנסות שוב.';

  @override
  String get trackedNightGoneTitle => 'הלילה הזה כבר לא קיים';

  @override
  String get trackedNightGoneMessage => 'ייתכן שהוא נמחק.';

  @override
  String trackedNightStoppedPartial(String time) {
    return 'נעצר ב-$time · לילה חלקי';
  }

  @override
  String get trackedNightWhy => 'למה';

  @override
  String get trackedNightSources => 'מקורות';

  @override
  String get trackedNightHowWeMeasure => 'איך אנחנו מודדים';

  @override
  String trackedNightInterruptedBanner(String time) {
    return 'GoodNight נעצר ב-$time, לכן שאר הלילה לא נמדד. זה מה שהוא קלט.';
  }

  @override
  String get trackedNightNoMovementTitle => 'לא הורגשה תנועה';

  @override
  String get trackedNightNoMovementMessage =>
      'הלילה, כדאי להניח את הטלפון על המזרן ליד הכרית, עם המסך כלפי מטה.';

  @override
  String get trackedNightStages => 'שלבים';

  @override
  String trackedNightMeasuredSpan(String start, String end) {
    return 'נמדד $start – $end';
  }

  @override
  String trackedNightInBed(String duration) {
    return '$duration במיטה';
  }

  @override
  String get trackedNightFeltAwful => 'הרגשת נורא';

  @override
  String get trackedNightFeltPoor => 'הרגשת לא טוב';

  @override
  String get trackedNightFeltOkay => 'הרגשת בסדר';

  @override
  String get trackedNightFeltGood => 'הרגשת טוב';

  @override
  String get trackedNightFeltGreat => 'הרגשת מצוין';

  @override
  String get trackedNightDeleteNight => 'מחיקת לילה';

  @override
  String trackedNightAsleepUntil(String time) {
    return 'שינה עד $time';
  }

  @override
  String get trackedNightTimeAsleep => 'זמן שינה';

  @override
  String get trackedNightFellAsleepIn => 'נרדמת תוך';

  @override
  String get trackedNightNotRecorded => 'לא נרשם';

  @override
  String get trackedNightNeverSettled => 'לא נרדמת';

  @override
  String get trackedNightEfficiency => 'יעילות';

  @override
  String trackedNightEfficiencyValue(int percent) {
    return '$percent%';
  }

  @override
  String get trackedNightWokeUp => 'התעוררת';

  @override
  String trackedNightAwakenings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count פעמים',
      two: 'פעמיים',
      one: 'פעם אחת',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightLowestHeartRate => 'הדופק הנמוך ביותר';

  @override
  String trackedNightHeartRateValue(int rate) {
    return '$rate פעימות/דק׳';
  }

  @override
  String get trackedNightHeartRateVariability => 'השתנות הדופק';

  @override
  String trackedNightHrvValue(int milliseconds) {
    return '$milliseconds מ״ש';
  }

  @override
  String get trackedNightHowWeMeasureMessage => 'השלבים מהטלפון הם הערכה.';

  @override
  String get trackedNightGotIt => 'הבנתי';

  @override
  String get trackedNightMovementTitle => 'תנועה';

  @override
  String get trackedNightMovementBody =>
      'על המזרן הטלפון מרגיש כשמתהפכים. פרקי זמן ארוכים של שקט נחשבים לשינה קלה או עמוקה.';

  @override
  String get trackedNightSoundTitle => 'צליל';

  @override
  String get trackedNightSoundBody => 'המיקרופון שומע כמה החדר רועש.';

  @override
  String get trackedNightEstimateTitle => 'הערכה, לא אבחנה';

  @override
  String get trackedNightEstimateBody =>
      'טלפון לא יכול לראות שנת REM. שעון עם חיישן דופק מודד מקרוב יותר.';

  @override
  String trackedNightSourcesMessage(String watch, String store) {
    return '$watch מדד את הלילה הזה. GoodNight קרא אותו מ-$store.';
  }

  @override
  String trackedNightSourcesStages(String watch) {
    return 'מ-$watch, שמודד לפי הדופק שלך.';
  }

  @override
  String trackedNightSourcesTimesOnly(String watch) {
    return '$watch נתן את זמני השינה שלך, בלי שלבים.';
  }

  @override
  String get trackedNightSourcesHeartRateTitle => 'דופק';

  @override
  String trackedNightSourcesHeartRate(String watch, String store) {
    return 'מ-$watch, נקרא מ-$store.';
  }

  @override
  String get trackedNightSourcesSoundsTitle => 'צלילים';

  @override
  String get trackedNightSourcesSoundsPhone => 'מהטלפון שעל המיטה.';

  @override
  String get trackedNightSourcesSoundsNone =>
      'כדי לשמוע נחירות ודיבור, יש להתחיל את הלילה בלשונית ״הלילה״ כשהטלפון על המיטה.';

  @override
  String get trackedNightSourcePhoneLowSignal =>
      'טלפון · זמנים בלבד, בלי שלבים';

  @override
  String get trackedNightSourcePhoneTimes => 'טלפון · זמנים בלבד';

  @override
  String get trackedNightSourcePhoneStages => 'טלפון · שלבים משוערים';

  @override
  String get trackedNightSourceManual => 'ידני · זמנים בלבד';

  @override
  String trackedNightSourceHealthTimes(String store) {
    return '$store · זמנים בלבד';
  }

  @override
  String trackedNightSourceWatch(String watch, String store) {
    return '$watch · דרך $store';
  }

  @override
  String trackedNightSourceWatchTimes(String watch, String store) {
    return '$watch · דרך $store · זמנים בלבד';
  }

  @override
  String trackedNightTitle(String weekday) {
    return 'ליל $weekday';
  }

  @override
  String trackedNightOlderTitle(String weekday, String date) {
    return '$weekday $date';
  }

  @override
  String get trackedNightScorePartial => 'חלקי';

  @override
  String get trackedNightScorePoor => 'חלש';

  @override
  String get trackedNightScoreFair => 'סביר';

  @override
  String get trackedNightScoreGood => 'טוב';

  @override
  String get trackedNightScoreGreat => 'מצוין';

  @override
  String get trackedNightScoreTooShort => 'קצר מדי';

  @override
  String get trackedNightMicrophoneDenied =>
      'יש להפעיל את המיקרופון בהגדרות כדי למדוד את הלילה.';

  @override
  String get trackedNightAlarmUnsupported =>
      'הטלפון הזה לא יכול לכוון את השעון המעורר. יש לכבות אותו הלילה.';

  @override
  String get trackedNightStartFailed =>
      'לא ניתן להתחיל את הלילה. כדאי לנסות שוב.';

  @override
  String get trackedNightNotificationsOffTitle => 'ההתראות כבויות';

  @override
  String get trackedNightNotificationsOffMessage =>
      'השעון המעורר עדיין יצלצל, אבל הטלפון הנעול לא יציג נודניק או עצירה. אפשר להפעיל אותן כדי לעצור אותו ממסך הנעילה.';

  @override
  String get trackedNightTurnOn => 'הפעלה';

  @override
  String get trackedNightStartAnyway => 'להתחיל בכל זאת';

  @override
  String get trackedNightSetupTitle => 'לפני השינה';

  @override
  String get trackedNightPlacementTitle => 'הטלפון על המזרן';

  @override
  String get trackedNightPlacementMessage =>
      'ליד הכרית, עם המסך כלפי מטה. הוא מרגיש את התנועה שלך ושומע את החדר.';

  @override
  String get trackedNightCharging => 'בטעינה. הכול מוכן ללילה.';

  @override
  String get trackedNightPlugInTitle => 'לחבר את המטען';

  @override
  String get trackedNightPlugInMessage =>
      'מדידה לאורך כל הלילה צורכת הרבה סוללה.';

  @override
  String get trackedNightStart => 'התחלה';

  @override
  String get trackedNightShortTitle => 'לילה קצר';

  @override
  String trackedNightShortMessage(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes דקות קצרות מדי כדי למדוד לילה. למחוק אותו?',
      two: '2 דקות קצרות מדי כדי למדוד לילה. למחוק אותו?',
      one: 'דקה אחת קצרה מדי כדי למדוד לילה. למחוק אותו?',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightDiscard => 'מחיקה';

  @override
  String get trackedNightKeepIt => 'להשאיר';

  @override
  String get trackedNightDiscardFailed => 'לא ניתן למחוק את הלילה.';

  @override
  String trackedNightNotKept(String day) {
    return 'לא נשמר: כבר יש לך לילה ב-$day';
  }

  @override
  String get trackedNightNoAlarm => 'ללא שעון מעורר';

  @override
  String trackedNightSmartFrom(String time) {
    return 'חכם מ-$time';
  }

  @override
  String trackedNightRingsAgainAt(String time) {
    return 'יצלצל שוב ב-$time';
  }

  @override
  String trackedNightWakeUpByRangAt(String wake, String rang) {
    return 'השכמה עד $wake · צלצל ב-$rang';
  }

  @override
  String trackedNightRangAt(String time) {
    return 'צלצל ב-$time';
  }

  @override
  String get trackedNightSnoozed => 'בנודניק';

  @override
  String trackedNightSnooze(String duration) {
    return 'נודניק $duration';
  }

  @override
  String get trackedNightNoSnoozesLeft => 'לא נותרו נודניקים';

  @override
  String get trackedNightHoldToStop => 'לחיצה ארוכה לעצירה';
}
