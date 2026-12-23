// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get accountDeleteRemovesData => 'بياناتك في التطبيق';

  @override
  String accountDeleteRemovesSignIn(String email) {
    return 'بيانات دخولك ($email)';
  }

  @override
  String get accountDeleteSubscriptionNote =>
      'لا يُلغى اشتراكك بهذا: تستمر الفوترة عبر متجر التطبيقات حتى تلغيه هناك.';

  @override
  String get accountDeleteTitle => 'حذف الحساب';

  @override
  String get accountDeleteGuestTitle => 'حذف بياناتي';

  @override
  String get accountDeleteIntro => 'يحذف هذا نهائيًا من خوادمنا، فورًا:';

  @override
  String get accountDeleteAfter => 'سيُسجَّل خروجك. لا يمكن التراجع عن ذلك.';

  @override
  String get accountDeleteAlmostDone =>
      'اقتربنا: حُذفت بياناتك، لكن بيانات دخولك لم تُحذف بعد. حاول مرة أخرى للإنهاء.';

  @override
  String get accountDeleteFinish => 'إعادة المحاولة';

  @override
  String get accountDeleteConfirmTitle => 'حذف كل شيء؟';

  @override
  String get accountDeleteConfirmBody => 'ستختفي بياناتك إلى الأبد.';

  @override
  String get accountDeleteConfirmAppleBody =>
      'ستختفي بياناتك إلى الأبد. سجّل الدخول باستخدام Apple للتأكيد.';

  @override
  String get accountDeleteConfirm => 'حذف';

  @override
  String get accountDeleteSignInTitle => 'أكّد هويتك';

  @override
  String get accountDeletePasswordBody => 'أدخل كلمة المرور لحذف حسابك.';

  @override
  String get accountDeleteSignInBody => 'سجّل الدخول مجددًا لحذف حسابك.';

  @override
  String get accountDeleteSignInGoogleBody =>
      'سجّل الدخول باستخدام Google مجددًا لحذف حسابك.';

  @override
  String get accountDeleteSignInAppleBody =>
      'سجّل الدخول باستخدام Apple مجددًا لحذف حسابك.';

  @override
  String get accountDeleteSignInOr => 'أو';

  @override
  String get accountDeleteUnavailable =>
      'حذف الحسابات غير متاح بعد، لذا لم يُحذف شيء.';

  @override
  String get accountDeleteOffline =>
      'أنت غير متصل، لذا لم يُحذف شيء. اتصل بالإنترنت وحاول مرة أخرى.';

  @override
  String get accountDeletePasswordWrong => 'كلمة المرور غير صحيحة';

  @override
  String get accountDeleteOtherAccount =>
      'هذا حساب مختلف. سجّل الدخول بالحساب الذي تستخدمه هنا.';

  @override
  String get accountDeleteTooManyRequests => 'محاولات كثيرة جدًا. حاول لاحقًا';

  @override
  String get accountDeleteFailed => 'تعذّر حذف بياناتك. حاول مرة أخرى';

  @override
  String get accountPrivacyTitle => 'الخصوصية';

  @override
  String get accountPrivacyShareUsage => 'مشاركة بيانات الاستخدام';

  @override
  String get accountPrivacyShareUsageInfo =>
      'الاستخدام وتقارير الأعطال ونتائج الليالي';

  @override
  String get accountPrivacyPolicy => 'سياسة الخصوصية';

  @override
  String get accountPrivacySaveFailed => 'تعذّر حفظ اختيارك. حاول مرة أخرى';

  @override
  String get accountDeleteAlmostDoneTitle => 'اقتربنا';

  @override
  String get accountDeleteAlmostDoneBody =>
      'حُذفت بياناتك، لكن بيانات دخولك لم تُحذف بعد. حاول مرة أخرى للإنهاء.';

  @override
  String get accountKeepNightsTitle => 'احتفظ بلياليك';

  @override
  String get accountKeepNightsMessage => 'يحفظ الحساب لياليك إن غيّرت هاتفك.';

  @override
  String get accountDeletedTitle => 'حُذف الحساب';

  @override
  String get accountDeletedMessage => 'حُذفت لياليك من هذا الهاتف ومن خادمنا.';

  @override
  String get accountDeletedStartAgain => 'البدء من جديد';

  @override
  String get accountSettingsTitle => 'الإعدادات';

  @override
  String get accountSettingsAccount => 'الحساب';

  @override
  String get accountSettingsHelp => 'المساعدة';

  @override
  String get accountSettingsHelpFeedback => 'المساعدة والملاحظات';

  @override
  String get accountSettingsDataPrivacy => 'البيانات والخصوصية';

  @override
  String get accountCreate => 'إنشاء حساب';

  @override
  String get accountCreateInfo => 'احتفظ بلياليك إن غيّرت هاتفك';

  @override
  String get accountSignIn => 'تسجيل الدخول';

  @override
  String get accountSignedIn => 'مسجّل الدخول';

  @override
  String get accountSignOut => 'تسجيل الخروج';

  @override
  String get accountMethodEmail => 'البريد الإلكتروني';

  @override
  String get accountShareAnalytics => 'مشاركة تحليلات الاستخدام';

  @override
  String get accountShareAnalyticsInfoAppleHealth =>
      'لا قيم من Apple Health ولا تسجيلات أبدًا';

  @override
  String get accountShareAnalyticsInfoHealthConnect =>
      'لا قيم من Health Connect ولا تسجيلات أبدًا';

  @override
  String get alarmNotificationTitle => 'صباح الخير';

  @override
  String get alarmNotificationSnooze => 'غفوة';

  @override
  String get alarmNotificationStop => 'إيقاف';

  @override
  String get alarmChannel => 'المنبّه';

  @override
  String get alarmSettingsUnreadable =>
      'تعذّرت قراءة إعدادات المنبّه. تُعرض الإعدادات الافتراضية.';

  @override
  String get alarmSettingsNotSaved => 'تعذّر حفظ إعدادات المنبّه.';

  @override
  String get alarmSection => 'المنبّه';

  @override
  String get alarmNotificationsOffLead => 'الإشعارات متوقفة:';

  @override
  String get alarmNotificationsOffMessage =>
      'الغفوة والإيقاف داخل التطبيق فقط.';

  @override
  String get alarmTurnOn => 'تشغيل';

  @override
  String get alarmSmartWindow => 'النافذة الذكية';

  @override
  String get alarmSmartWindowOff => 'يرنّ في موعد استيقاظك';

  @override
  String get alarmSmartWindowOn => 'حيث يبدأ إعداد الليلة';

  @override
  String get alarmSmartWindowMessage => 'يبدأ إعداد الليلة من هنا كل ليلة.';

  @override
  String get alarmSnooze => 'الغفوة';

  @override
  String get alarmSnoozeMessage => 'المدة حتى يرنّ مجددًا.';

  @override
  String get alarmSnoozeLimit => 'حدّ الغفوات';

  @override
  String get alarmSnoozeLimitMessage =>
      'بعد آخر غفوة، لا يعرض المنبّه سوى الإيقاف.';

  @override
  String get alarmOff => 'معطّلة';

  @override
  String get alarmNoLimit => 'بلا حدّ';

  @override
  String alarmSnoozes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count غفوة',
      many: '$count غفوة',
      few: '$count غفوات',
      two: 'غفوتان',
      one: 'غفوة واحدة',
      zero: '$count غفوة',
    );
    return '$_temp0';
  }

  @override
  String get announcementsChannelName => 'أخبار من GoodNight';

  @override
  String get announcementsChannelDescription => 'أصوات وميزات ونصائح جديدة.';

  @override
  String get appTitle => 'GoodNight';

  @override
  String get appStartFailedTitle => 'تعذّر بدء التشغيل';

  @override
  String get appStartFailedMessage => 'تحقّق من اتصالك وحاول مرة أخرى.';

  @override
  String get appTryAgain => 'إعادة المحاولة';

  @override
  String get authSignIn => 'تسجيل الدخول';

  @override
  String get authSignUp => 'إنشاء حساب';

  @override
  String get authSignInWithEmail => 'تسجيل الدخول بالبريد الإلكتروني';

  @override
  String get authEmail => 'البريد الإلكتروني';

  @override
  String get authPassword => 'كلمة المرور';

  @override
  String get authForgotPassword => 'نسيت كلمة المرور؟';

  @override
  String get authSwitchToSignUp => 'ليس لديك حساب؟ أنشئ حسابًا';

  @override
  String get authSwitchToSignIn => 'لديك حساب بالفعل؟ سجّل الدخول';

  @override
  String get authContinueWithGoogle => 'المتابعة باستخدام Google';

  @override
  String get authContinueWithApple => 'المتابعة باستخدام Apple';

  @override
  String get authUseEmail => 'استخدام البريد الإلكتروني بدلًا من ذلك';

  @override
  String get authOtherOptions => 'خيارات أخرى';

  @override
  String get authContinueAsGuest => 'المتابعة كضيف';

  @override
  String get authSigningIn => 'جارٍ تسجيل الدخول…';

  @override
  String authTerms(String terms, String privacy) {
    return 'بالمتابعة، أنت توافق على $terms و$privacy.';
  }

  @override
  String get authTermsLink => 'الشروط';

  @override
  String get authPrivacyLink => 'سياسة الخصوصية';

  @override
  String get authInvalidEmail => 'أدخل بريدًا إلكترونيًا صالحًا';

  @override
  String get authShortPassword => 'استخدم 6 أحرف على الأقل';

  @override
  String get authResetSent => 'أُرسل بريد إعادة تعيين كلمة المرور';

  @override
  String get authSignInFailed => 'لم يكتمل تسجيل الدخول. حاول مرة أخرى.';

  @override
  String get authLinkFailed => 'تعذّر تسجيل الدخول. حاول مرة أخرى.';

  @override
  String get authNotNow => 'ليس الآن';

  @override
  String get authReplaceGuestTitle => 'استخدام حسابك الحالي؟';

  @override
  String get authReplaceGuestBody =>
      'تبقى لياليك على هذا الهاتف. تُستخدم إعدادات الحساب نفسه من الآن.';

  @override
  String get authReplaceGuestConfirm => 'استخدام الحساب الحالي';

  @override
  String get authVerifyEmailTitle => 'تحقّق من بريدك';

  @override
  String get authVerifyEmailBody =>
      'انقر على الرابط الذي أرسلناه لإكمال إنشاء حسابك. سنتابع فور تأكيده.';

  @override
  String get authSentTo => 'أُرسل إلى';

  @override
  String get authWaitingForVerification => 'بانتظار التأكيد…';

  @override
  String get authResendEmail => 'إعادة إرسال البريد';

  @override
  String authResendIn(String seconds) {
    return 'إعادة الإرسال بعد $seconds ث';
  }

  @override
  String get authEmailSent => 'أُرسل البريد';

  @override
  String get authUseAnotherAccount => 'استخدام بريد آخر';

  @override
  String get authChangeEmailTitle => 'تغيير البريد الإلكتروني';

  @override
  String get authChangeEmailBody =>
      'سنرسل رابطًا جديدًا. تبقى بياناتك مع هذا الحساب.';

  @override
  String get authNewEmail => 'البريد الإلكتروني الجديد';

  @override
  String get authSendLink => 'إرسال الرابط';

  @override
  String get authSignOutInstead => 'تسجيل الخروج بدلًا من ذلك';

  @override
  String get authVerificationFailed => 'حدث خطأ ما. حاول مرة أخرى.';

  @override
  String get authTooManyEmails => 'انتظر دقيقة قبل إرسال بريد آخر.';

  @override
  String get authErrorWrongCredentials =>
      'البريد الإلكتروني أو كلمة المرور غير صحيحة';

  @override
  String get authErrorEmailInUse => 'هذا البريد الإلكتروني مسجّل بالفعل';

  @override
  String get authErrorWeakPassword => 'كلمة المرور ضعيفة جدًا';

  @override
  String get authErrorInvalidEmail => 'عنوان البريد الإلكتروني غير صالح';

  @override
  String get authErrorRecentLogin => 'سجّل الدخول مجددًا للمتابعة';

  @override
  String get authErrorSignIn => 'تعذّر تسجيل الدخول. حاول مرة أخرى';

  @override
  String get authErrorGeneric => 'حدث خطأ ما. حاول مرة أخرى';

  @override
  String get authSignInWithApple => 'تسجيل الدخول باستخدام Apple';

  @override
  String get authEmailHint => 'you@example.com';

  @override
  String get authPasswordHint => '6 أحرف على الأقل';

  @override
  String get authOrWithEmail => 'أو بالبريد الإلكتروني';

  @override
  String get backupNotYet => 'لم يُنسخ احتياطيًا بعد';

  @override
  String get backupJustNow => 'نُسخ احتياطيًا · الآن';

  @override
  String backupMinutesAgo(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'نُسخ احتياطيًا · منذ $minutes دقيقة',
      many: 'نُسخ احتياطيًا · منذ $minutes دقيقة',
      few: 'نُسخ احتياطيًا · منذ $minutes دقائق',
      two: 'نُسخ احتياطيًا · منذ دقيقتين',
      one: 'نُسخ احتياطيًا · منذ دقيقة',
      zero: 'نُسخ احتياطيًا · منذ $minutes د',
    );
    return '$_temp0';
  }

  @override
  String backupHoursAgo(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'نُسخ احتياطيًا · منذ $hours ساعة',
      many: 'نُسخ احتياطيًا · منذ $hours ساعة',
      few: 'نُسخ احتياطيًا · منذ $hours ساعات',
      two: 'نُسخ احتياطيًا · منذ ساعتين',
      one: 'نُسخ احتياطيًا · منذ ساعة',
      zero: 'نُسخ احتياطيًا · منذ $hours س',
    );
    return '$_temp0';
  }

  @override
  String get backupYesterday => 'نُسخ احتياطيًا · أمس';

  @override
  String backupDaysAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'نُسخ احتياطيًا · منذ $days يوم',
      many: 'نُسخ احتياطيًا · منذ $days يومًا',
      few: 'نُسخ احتياطيًا · منذ $days أيام',
      two: 'نُسخ احتياطيًا · منذ يومين',
      one: 'نُسخ احتياطيًا · منذ يوم',
      zero: 'نُسخ احتياطيًا · منذ $days يوم',
    );
    return '$_temp0';
  }

  @override
  String get backupExport => 'تصدير لياليّ';

  @override
  String get backupExportInfo => 'ملخّص كل ليلة بصيغتَي CSV وJSON';

  @override
  String get backupDeleteAll => 'حذف كل الليالي';

  @override
  String get backupDeleteAllTitle => 'حذف كل الليالي؟';

  @override
  String get backupDeleteAllMessage =>
      'تُحذف كل ليلة ومقطع وسجلّ، على هذا الهاتف وعلى خادمنا. يبقى حسابك وإعداداتك.';

  @override
  String get backupDeleteAllFailed => 'تعذّر حذف كل الليالي. حاول مرة أخرى.';

  @override
  String get backupExportFailed => 'تعذّر تصدير لياليك. حاول مرة أخرى.';

  @override
  String get backupDeletedAll => 'حُذفت كل الليالي';

  @override
  String get captureNotificationChannel => 'الليلة';

  @override
  String get captureNotificationTitle => 'جارٍ تتبّع ليلتك';

  @override
  String get captureMicrophoneOff => 'الميكروفون متوقف.';

  @override
  String get captureMicrophoneOffMessage => 'من دونه لا يمكن قياس الليلة.';

  @override
  String get captureAllowMicrophone => 'السماح بالميكروفون';

  @override
  String get commonCancel => 'إلغاء';

  @override
  String get commonRetry => 'إعادة المحاولة';

  @override
  String get coreStageAwake => 'مستيقظ';

  @override
  String get coreStageRem => 'REM';

  @override
  String get coreStageLight => 'خفيف';

  @override
  String get coreStageDeep => 'عميق';

  @override
  String coreStageDuration(String stage, String duration) {
    return '$stage $duration';
  }

  @override
  String coreStagesLabel(String summary) {
    return 'مراحل النوم: $summary';
  }

  @override
  String coreStageShare(String stage, String percent, String duration) {
    return '$stage $percent، $duration';
  }

  @override
  String coreSharePercent(int percent) {
    return '$percent٪';
  }

  @override
  String corePercent(int percent) {
    return '$percent٪';
  }

  @override
  String get coreSoundSnoring => 'شخير';

  @override
  String get coreSoundCough => 'سعال';

  @override
  String get coreSoundTalking => 'كلام';

  @override
  String get coreSoundNoise => 'ضوضاء';

  @override
  String coreSoundHeard(String sound) {
    return '$sound، مسموع';
  }

  @override
  String get coreBed => 'النوم';

  @override
  String get coreWake => 'الاستيقاظ';

  @override
  String coreNightTime(String name, String time) {
    return '$name $time';
  }

  @override
  String coreNightTimeNote(String name, String time, String note) {
    return '$name $time، $note';
  }

  @override
  String get coreHoldLabel => 'اضغط مطولًا لإنهاء الليلة';

  @override
  String get coreHoldHint => 'اضغط مطولًا للإنهاء';

  @override
  String get coreHoldDone => 'صباح الخير';

  @override
  String get coreHoldKeep => 'واصل الضغط…';

  @override
  String get coreClipDelete => 'حذف';

  @override
  String coreClipPlayed(String position, String length) {
    return 'تم تشغيل $position من $length';
  }

  @override
  String get coreClipPrevious => 'المقطع السابق';

  @override
  String get coreClipNext => 'المقطع التالي';

  @override
  String get corePause => 'إيقاف مؤقت';

  @override
  String get corePlay => 'تشغيل';

  @override
  String get coreClose => 'إغلاق';

  @override
  String get coreBack => 'رجوع';

  @override
  String get coreSettings => 'الإعدادات';

  @override
  String get coreTurnOn => 'تفعيل';

  @override
  String get corePlacementLabel =>
      'الهاتف على المرتبة بجانب الوسادة، ووجهه إلى الأسفل';

  @override
  String get coreTabTonight => 'الليلة';

  @override
  String get coreTabJournal => 'اليوميات';

  @override
  String get coreTabInsights => 'الرؤى';

  @override
  String get coreTabSounds => 'الأصوات';

  @override
  String get coreScoreNone => 'لا نتيجة.';

  @override
  String coreScoreNoneReason(String reason) {
    return 'لا نتيجة. $reason';
  }

  @override
  String coreScore(int score) {
    return 'النتيجة $score';
  }

  @override
  String coreScoreWord(int score, String word) {
    return 'النتيجة $score، $word';
  }

  @override
  String get coreSounds => 'الأصوات';

  @override
  String get coreSoundsNone => 'الأصوات: لا شيء';

  @override
  String coreSoundsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'الأصوات: $count صوت طوال الليل',
      many: 'الأصوات: $count صوتًا طوال الليل',
      few: 'الأصوات: $count أصوات طوال الليل',
      two: 'الأصوات: صوتان طوال الليل',
      one: 'الأصوات: صوت واحد طوال الليل',
      zero: 'الأصوات: $count طوال الليل',
    );
    return '$_temp0';
  }

  @override
  String get corePlayMusic => 'تشغيل الموسيقى';

  @override
  String get coreMuteMusic => 'كتم الموسيقى';

  @override
  String coreProgressSteps(int done, int steps) {
    return '$done من $steps';
  }

  @override
  String get coreMetricNoValue => 'بلا قيمة';

  @override
  String get coreMetricBetter => 'أفضل';

  @override
  String get coreMetricWorse => 'أسوأ';

  @override
  String get coreHours => 'الساعات';

  @override
  String get coreMinutes => 'الدقائق';

  @override
  String get coreHoursUnit => 'س';

  @override
  String get coreMinutesUnit => 'د';

  @override
  String get coreAmPm => 'ص أو م';

  @override
  String get coreMoodAwful => 'سيئ جدًا';

  @override
  String get coreMoodPoor => 'ضعيف';

  @override
  String get coreMoodOkay => 'لا بأس';

  @override
  String get coreMoodGood => 'جيد';

  @override
  String get coreMoodGreat => 'رائع';

  @override
  String get coreMoodLabel => 'كيف تشعر';

  @override
  String coreTimeRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get coreDeleteNightTitle => 'حذف هذه الليلة؟';

  @override
  String coreDeleteNightMessage(String day, String times) {
    return '$day، $times. لا يمكن استعادتها.';
  }

  @override
  String get coreDeleteNight => 'حذف الليلة';

  @override
  String get coreKeepIt => 'الإبقاء عليها';

  @override
  String coreSunsetAt(String time) {
    return 'الغروب $time';
  }

  @override
  String coreSunriseAt(String time) {
    return 'الشروق $time';
  }

  @override
  String coreBpm(int bpm) {
    return '$bpm نبضة/د';
  }

  @override
  String get coreSunset => 'الغروب';

  @override
  String get coreSunrise => 'الشروق';

  @override
  String coreSunsetTime(String time) {
    return 'الغروب $time';
  }

  @override
  String coreSunriseTime(String time) {
    return 'الشروق $time';
  }

  @override
  String get corePuffIdle => 'Puff، هادئ';

  @override
  String get corePuffSleepy => 'Puff، نعسان';

  @override
  String get corePuffAsleep => 'Puff، نائم';

  @override
  String get corePuffWaking => 'Puff، يستيقظ';

  @override
  String get corePuffHappy => 'Puff، سعيد';

  @override
  String get corePuffConcerned => 'Puff، قلق';

  @override
  String get corePuffCelebrating => 'Puff، يحتفل';

  @override
  String get coreSleepWaveWaves =>
      'يأتي النوم على شكل موجات، كل 90 دقيقة تقريبًا.';

  @override
  String get coreSleepWaveLightDeep => 'خفيف، ثم عميق، ثم خفيف مجددًا.';

  @override
  String get coreSleepWaveHeavy =>
      'الاستيقاظ من النوم العميق هو ما يُشعرك بالثقل.';

  @override
  String coreSleepWaveWakeUpBy(String time) {
    return 'تستيقظ بحلول $time. والليلة تمضي بانسياب.';
  }

  @override
  String coreSleepWaveValley(String time) {
    return 'منبّه عادي عند $time قد يقع في وادٍ عميق.';
  }

  @override
  String coreSleepWaveWaits(String time) {
    return 'من $time فصاعدًا، ينتظر أخفّ لحظاتك.';
  }

  @override
  String get coreSleepWaveEarly =>
      'أبكر قليلًا، في نوم خفيف: صباح أفضل، لا نوم ضائع.';

  @override
  String get coreSleepWaveWhatIf => 'ماذا لو';

  @override
  String coreSleepWavePlain(String time) {
    return 'منبّه عادي عند $time: خمول';
  }

  @override
  String get coreSleepWavePlainAlarm => 'منبّه عادي';

  @override
  String coreSleepWaveWakeBy(String time) {
    return 'الاستيقاظ بحلول $time';
  }

  @override
  String get coreSleepWaveLight => 'خفيف';

  @override
  String get coreSleepWaveDeep => 'عميق';

  @override
  String get coreSleepWaveCycle => 'نحو 90 د';

  @override
  String get coreTourPhoneRests => 'يستقر هاتفك على المرتبة، بجانب وسادتك.';

  @override
  String get coreTourFeelsBreathing => 'يستشعر تنفّسك المنتظم وحركاتك الصغيرة.';

  @override
  String get coreTourBecomeStages => 'فتصبح مراحل نومك: خفيف، عميق، مستيقظ.';

  @override
  String get coreTourMicrophone => 'والميكروفون يسمع الليل أيضًا.';

  @override
  String get coreTourSoundsKinds => 'شخير، سعال، بضع كلمات أثناء نومك.';

  @override
  String get coreTourEachLands => 'كلٌّ منها يظهر على ليلتك، في وقته.';

  @override
  String get coreTourBreathing => 'التنفّس، الحركة';

  @override
  String get coreTourStages => 'المراحل';

  @override
  String get coreTapToSkip => 'انقر للتخطي';

  @override
  String get coreTourNightTitle => 'ليلة الجمعة';

  @override
  String get coreTourScoreWord => 'جيد';

  @override
  String get coreTourSource => 'الهاتف · مراحل تقديرية';

  @override
  String get coreTourHowWeMeasure => 'كيف نقيس';

  @override
  String coreTourInBed(String duration) {
    return '$duration في السرير';
  }

  @override
  String coreClips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مقطع',
      many: '$count مقطعًا',
      few: '$count مقاطع',
      two: 'مقطعان',
      one: 'مقطع واحد',
      zero: '$count مقطع',
    );
    return '$_temp0';
  }

  @override
  String get coreTourTimeAsleep => 'مدة النوم';

  @override
  String get coreTourFellAsleepIn => 'غفوت خلال';

  @override
  String get coreTourEfficiency => 'الكفاءة';

  @override
  String get coreTourWokeUp => 'استيقظت';

  @override
  String coreTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مرة',
      many: '$count مرة',
      few: '$count مرات',
      two: 'مرتين',
      one: 'مرة واحدة',
      zero: '$count مرة',
    );
    return '$_temp0';
  }

  @override
  String get coreSkip => 'تخطي';

  @override
  String get coreAllSounds => 'كل الأصوات';

  @override
  String get coreOrbCloseLevel => 'إغلاق مستواه';

  @override
  String get coreOrbSetLevel => 'ضبط مستواه';

  @override
  String coreOrbDownloading(String name) {
    return '$name، جارٍ التنزيل';
  }

  @override
  String coreOrbInMix(String name) {
    return '$name، في مزيجك';
  }

  @override
  String coreOrbNotInMix(String name) {
    return '$name، ليس في مزيجك';
  }

  @override
  String coreOrbVolume(String name) {
    return 'مستوى صوت $name';
  }

  @override
  String get coreHowOften => 'كم مرة';

  @override
  String coreHowOftenOf(int n, int count) {
    return 'كم مرة، $n من $count';
  }

  @override
  String get feedbackTitle => 'المساعدة والملاحظات';

  @override
  String get feedbackMessage => 'الرسالة';

  @override
  String get feedbackMessageHint => 'أخبرنا بما حدث أو بما تودّه…';

  @override
  String get feedbackEmail => 'بريد إلكتروني لردّنا';

  @override
  String get feedbackNote =>
      'نضيف إصدار التطبيق والجهاز ومعرّف الحساب لنساعدك أسرع.';

  @override
  String get feedbackSend => 'إرسال';

  @override
  String get feedbackSent => 'شكرًا! رسالتك في الطريق.';

  @override
  String get feedbackFailed => 'تعذّر إرسال رسالتك. حاول مرة أخرى.';

  @override
  String get feedbackOffline => 'لا يوجد اتصال بالإنترنت';

  @override
  String get feedbackEmptyMessage => 'اكتب رسالة أولًا';

  @override
  String get feedbackBadEmail =>
      'أدخل بريدًا إلكترونيًا صالحًا، أو اتركه فارغًا';

  @override
  String get feedbackEmailHint => 'you@example.com';

  @override
  String formatMinutes(int minutes) {
    return '$minutes د';
  }

  @override
  String formatHours(int hours) {
    return '$hours س';
  }

  @override
  String formatHoursMinutes(int hours, int minutes) {
    return '$hours س $minutes د';
  }

  @override
  String get gateUpdateRequiredTitle => 'حان وقت التحديث';

  @override
  String get gateUpdateRequiredMessage =>
      'لم يعد هذا الإصدار من GoodNight مدعومًا. حدّثه لتواصل تتبّع لياليك.';

  @override
  String get gateUpdate => 'تحديث';

  @override
  String get gateMaintenanceTitle => 'متوقف للصيانة';

  @override
  String get gateMaintenanceMessage =>
      'نُجري بعض التحسينات. حاول مرة أخرى بعد قليل.';

  @override
  String get gateTryAgain => 'إعادة المحاولة';

  @override
  String get gateChecking => 'جارٍ التحقق';

  @override
  String get gateUpdateAvailableTitle => 'إصدار جديد جاهز';

  @override
  String get gateUpdateAvailableMessage =>
      'حدّث GoodNight لتحصل على أحدث الإصلاحات والتحسينات.';

  @override
  String get gateLater => 'لاحقًا';

  @override
  String get hapticsNotSaved => 'تعذّر حفظ الاهتزاز.';

  @override
  String get hapticsTitle => 'الاهتزاز';

  @override
  String get hapticsSubtitle => 'نقرات خفيفة في اللحظات المهمة';

  @override
  String healthNotReached(String source) {
    return 'تعذّر الوصول إلى $source.';
  }

  @override
  String get healthRowSubtitle => 'ليالٍ من ساعتك';

  @override
  String get healthNotInstalled => 'غير مثبّت';

  @override
  String get healthOff => 'متوقف';

  @override
  String get healthNoData => 'لا بيانات بعد';

  @override
  String get healthReading => 'جارٍ القراءة';

  @override
  String get healthOpenHealthApp => 'فتح تطبيق Health';

  @override
  String get healthOpenHealthConnect => 'فتح Health Connect';

  @override
  String get healthReadsSleep => 'النوم ومراحله';

  @override
  String get healthReadsHeart => 'معدل ضربات القلب وتقلّبه (HRV)';

  @override
  String get healthReadsBreathing => 'معدل التنفّس وأكسجين الدم';

  @override
  String get healthReadsTemperature => 'حرارة المعصم';

  @override
  String get healthReadsActivity => 'الخطوات والتمارين';

  @override
  String get healthOnlyReadsHealth =>
      'GoodNight يقرأ فقط. ولا يكتب أبدًا في Health.';

  @override
  String get healthOnlyReadsHealthConnect =>
      'GoodNight يقرأ فقط. ولا يكتب أبدًا في Health Connect.';

  @override
  String get healthConnectNotInstalled =>
      'Health Connect غير موجود على هذا الهاتف بعد.';

  @override
  String get healthGetHealthConnect => 'تنزيل Health Connect';

  @override
  String get healthNothingFromHealth => 'لم يصل شيء من Health بعد.';

  @override
  String get healthNothingFromHealthConnect =>
      'لم يصل شيء من Health Connect بعد.';

  @override
  String get healthNoDataIos =>
      'لا يُخبر iOS التطبيقات بما سمحت به. إن سمحت بالنوم، تظهر ليلة ساعتك التالية هنا في الصباح. وإن لم يصل شيء، فعّل GoodNight في تطبيق Health.';

  @override
  String get healthNoDataAndroid =>
      'إن كان تطبيق ساعتك يكتب النوم في Health Connect، تظهر ليلتها التالية هنا في الصباح.';

  @override
  String get healthOffMessage => 'تصل ليالي ساعتك كل صباح مع مراحلها، ومعها:';

  @override
  String healthConnect(String source) {
    return 'ربط $source';
  }

  @override
  String get healthIosAsksNext => 'سيسألك iOS بعد ذلك.';

  @override
  String get healthHealthConnectAsksNext => 'سيسألك Health Connect بعد ذلك.';

  @override
  String healthLastNight(String source) {
    return 'الليلة الماضية من $source.';
  }

  @override
  String healthLastNightReadAt(String source, String time) {
    return 'الليلة الماضية من $source، قُرئت عند $time.';
  }

  @override
  String get insightsTitle => 'الرؤى';

  @override
  String get insightsFailedTitle => 'تعذّر فتح لياليك';

  @override
  String get insightsFailedMessage => 'حدث خطأ ما على هذا الهاتف.';

  @override
  String get insightsTryAgain => 'إعادة المحاولة';

  @override
  String get insightsWeek => 'أسبوع';

  @override
  String get insightsMonth => 'شهر';

  @override
  String get insightsPreviousWeek => 'الأسبوع السابق';

  @override
  String get insightsPreviousMonth => 'الشهر السابق';

  @override
  String get insightsNextWeek => 'الأسبوع التالي';

  @override
  String get insightsNextMonth => 'الشهر التالي';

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
      other: '$count ليلة',
      many: '$count ليلة',
      few: '$count ليالٍ',
      two: 'ليلتان',
      one: 'ليلة واحدة',
      zero: '$count ليلة',
    );
    return '$_temp0';
  }

  @override
  String insightsPeriodNightsAgainst(int count, String period) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ليلة',
      many: '$count ليلة',
      few: '$count ليالٍ',
      two: 'ليلتان',
      one: 'ليلة واحدة',
      zero: '$count ليلة',
    );
    return '$_temp0 · مقارنةً بـ$period';
  }

  @override
  String insightsNightsToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ثلاث ليالٍ أخرى',
      many: 'ثلاث ليالٍ أخرى',
      few: 'ثلاث ليالٍ أخرى',
      two: 'ليلتان أخريان',
      one: 'ليلة أخرى',
      zero: 'ثلاث ليالٍ أخرى',
    );
    return '$_temp0';
  }

  @override
  String insightsFewNightsWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ليلة فقط هذا الأسبوع',
      many: '$count ليلة فقط هذا الأسبوع',
      few: '$count ليالٍ فقط هذا الأسبوع',
      two: 'ليلتان فقط هذا الأسبوع',
      one: 'ليلة واحدة فقط هذا الأسبوع',
      zero: 'لا ليالٍ هذا الأسبوع',
    );
    return '$_temp0';
  }

  @override
  String insightsFewNightsMonth(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ليلة فقط هذا الشهر',
      many: '$count ليلة فقط هذا الشهر',
      few: '$count ليالٍ فقط هذا الشهر',
      two: 'ليلتان فقط هذا الشهر',
      one: 'ليلة واحدة فقط هذا الشهر',
      zero: 'لا ليالٍ هذا الشهر',
    );
    return '$_temp0';
  }

  @override
  String get insightsFirstWeekMessage =>
      'يظهر أسبوعك الأول هنا بعد ثلاث ليالٍ.';

  @override
  String get insightsFirstMonthMessage => 'يظهر شهرك الأول هنا بعد ثلاث ليالٍ.';

  @override
  String get insightsWeekNeedsNights =>
      'يحتاج الأسبوع إلى ثلاث ليالٍ قبل أن يظهر.';

  @override
  String get insightsMonthNeedsNights =>
      'يحتاج الشهر إلى ثلاث ليالٍ قبل أن يظهر.';

  @override
  String get insightsScore => 'النتيجة';

  @override
  String get insightsAverage => 'المتوسط';

  @override
  String get insightsTimeAsleep => 'مدة النوم';

  @override
  String get insightsScoreSemantic => 'النتيجة لكل ليلة';

  @override
  String insightsScoreSemanticAverage(int average) {
    return 'النتيجة لكل ليلة، المتوسط $average';
  }

  @override
  String get insightsTimeAsleepSemantic => 'مدة النوم لكل ليلة مقارنةً بهدفك';

  @override
  String get insightsScoreSameWeek => 'كما في الأسبوع السابق';

  @override
  String get insightsScoreSameMonth => 'كما في الشهر السابق';

  @override
  String insightsScoreChangeWeek(String change) {
    return '$change مقارنةً بالأسبوع السابق';
  }

  @override
  String insightsScoreChangeMonth(String change) {
    return '$change مقارنةً بالشهر السابق';
  }

  @override
  String get insightsGoalExact => 'هدفك تمامًا';

  @override
  String insightsGoalUnder(String distance, String goal) {
    return 'أقل من هدفك $goal بـ$distance';
  }

  @override
  String insightsGoalOver(String distance, String goal) {
    return 'أكثر من هدفك $goal بـ$distance';
  }

  @override
  String insightsGoalReached(int reached, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ليلة',
      many: '$count ليلة',
      few: '$count ليالٍ',
      two: 'ليلتين',
      one: 'ليلة واحدة',
      zero: '$count ليلة',
    );
    return '$reached من $_temp0 بلغت هدفك.';
  }

  @override
  String get insightsBedAndWake => 'النوم والاستيقاظ';

  @override
  String insightsTargets(String bed, String wake) {
    return 'الهدف $bed – $wake';
  }

  @override
  String insightsClockRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get insightsOnAverage => 'في المتوسط';

  @override
  String insightsBedWakeSemantic(String bed, String wake) {
    return 'موعدا النوم والاستيقاظ لكل ليلة، في المتوسط من $bed إلى $wake';
  }

  @override
  String get insightsSunTitle => 'النوم والاستيقاظ والشمس';

  @override
  String insightsDaylightLength(String length) {
    return 'ضوء النهار $length';
  }

  @override
  String insightsSunSemantic(String sunset, String sunrise) {
    return 'موعدا النوم والاستيقاظ لكل ليلة مقارنةً بضوء النهار، الغروب $sunset، الشروق $sunrise';
  }

  @override
  String get insightsAsleep => 'النوم';

  @override
  String get insightsDaylight => 'ضوء النهار';

  @override
  String get insightsWakeAroundSunrise => 'تستيقظ قرابة الشروق.';

  @override
  String insightsWakeBeforeSunrise(String duration) {
    return 'تستيقظ قبل الشروق بنحو $duration.';
  }

  @override
  String insightsWakeAfterSunrise(String duration) {
    return 'تستيقظ بعد الشروق بنحو $duration.';
  }

  @override
  String insightsDaysAsLong(String day) {
    return 'النهار بطوله في $day.';
  }

  @override
  String insightsDaysShorter(String duration, String day) {
    return 'النهار أقصر بـ$duration منه في $day.';
  }

  @override
  String insightsDaysLonger(String duration, String day) {
    return 'النهار أطول بـ$duration منه في $day.';
  }

  @override
  String insightsDayInYear(String day, int year) {
    return '$day $year';
  }

  @override
  String get insightsRegularity => 'الانتظام';

  @override
  String get insightsBedSpread => 'تفاوت موعد النوم';

  @override
  String get insightsWakeSpread => 'تفاوت موعد الاستيقاظ';

  @override
  String insightsSpreadValue(String duration) {
    return '± $duration';
  }

  @override
  String get insightsSpreadSame => 'ثابت كما كان';

  @override
  String insightsSpreadSteadier(String duration) {
    return 'أثبت بـ$duration';
  }

  @override
  String insightsSpreadLessSteady(String duration) {
    return 'أقل ثباتًا بـ$duration';
  }

  @override
  String get insightsSpreadNote =>
      'مدى ابتعاد الليلة عن موعدك المعتاد، في ليلة عادية.';

  @override
  String get insightsStages => 'المراحل';

  @override
  String insightsStagesNote(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ليلة',
      many: '$count ليلة',
      few: '$count ليالٍ',
      two: 'ليلتان',
      one: 'ليلة واحدة',
      zero: '$count ليلة',
    );
    return '$_temp0 · ليلة متوسطة';
  }

  @override
  String get insightsSleepDebt => 'دَين النوم';

  @override
  String get insightsDebtLastDays => 'آخر 14 يومًا';

  @override
  String get insightsDebtOverLastDays => 'خلال آخر 14 يومًا';

  @override
  String get insightsDebtOverTheseDays => 'خلال هذه الأيام الـ14';

  @override
  String insightsDebtSemanticLastDays(String debt) {
    return 'دَين النوم خلال آخر 14 يومًا: $debt';
  }

  @override
  String insightsDebtSemanticPeriod(String period, String debt) {
    return 'دَين النوم خلال $period: $debt';
  }

  @override
  String insightsDebtNote(String goal) {
    return 'كل ليلة أقل من $goal تزيده، وكل ليلة أكثر تسدّ بعضه.';
  }

  @override
  String get insightsFactors => 'العوامل';

  @override
  String get insightsLast90Days => 'آخر 90 يومًا';

  @override
  String get insightsFactorsWaiting =>
      'يظهر العامل بعد 5 ليالٍ معه و5 بدونه، خلال آخر 90 يومًا.';

  @override
  String get insightsFactorsIntro =>
      'لياليك مع كل عامل، مقارنةً بلياليك بدونه. ليس سببًا، بل ما حدث فقط.';

  @override
  String get insightsFactorBarsScore =>
      'الأعمدة: النتيجة في تلك الليالي، مقارنةً بالليالي بدونه. انقر على أحدها لقراءته.';

  @override
  String get insightsFactorBarsTimeAsleep =>
      'الأعمدة: دقائق النوم في تلك الليالي، مقارنةً بالليالي بدونه. انقر على أحدها لقراءته.';

  @override
  String get insightsFactorActiveDay => 'يوم نشيط';

  @override
  String get insightsFactorWorkout => 'تمرين';

  @override
  String get insightsFactorLateWorkout => 'تمرين متأخر';

  @override
  String get insightsTagCaffeineLate => 'كافيين متأخر';

  @override
  String get insightsTagAlcohol => 'كحول';

  @override
  String get insightsTagLateMeal => 'وجبة متأخرة';

  @override
  String get insightsTagExercise => 'رياضة';

  @override
  String get insightsTagStress => 'توتر';

  @override
  String get insightsTagScreenInBed => 'شاشة في السرير';

  @override
  String get insightsTagNap => 'قيلولة';

  @override
  String get insightsTagUnwell => 'توعّك';

  @override
  String get insightsTagInSentenceCaffeineLate => 'كافيين متأخر';

  @override
  String get insightsTagInSentenceAlcohol => 'كحول';

  @override
  String get insightsTagInSentenceLateMeal => 'وجبة متأخرة';

  @override
  String get insightsTagInSentenceExercise => 'رياضة';

  @override
  String get insightsTagInSentenceStress => 'توتر';

  @override
  String get insightsTagInSentenceScreenInBed => 'شاشة في السرير';

  @override
  String get insightsTagInSentenceNap => 'قيلولة';

  @override
  String get insightsTagInSentenceUnwell => 'توعّك';

  @override
  String get insightsNightsWithCaffeineLate => 'مع كافيين متأخر';

  @override
  String get insightsNightsWithAlcohol => 'مع الكحول';

  @override
  String get insightsNightsWithLateMeal => 'مع وجبة متأخرة';

  @override
  String get insightsNightsWithExercise => 'مع الرياضة';

  @override
  String get insightsNightsWithStress => 'مع التوتر';

  @override
  String get insightsNightsWithScreenInBed => 'مع شاشة في السرير';

  @override
  String get insightsNightsAfterNap => 'بعد قيلولة';

  @override
  String get insightsNightsWhenUnwell => 'حين شعرت بتوعّك';

  @override
  String get insightsNightsAfterActiveDay => 'بعد يوم نشيط';

  @override
  String get insightsNightsAfterWorkout => 'بعد تمرين';

  @override
  String get insightsNightsAfterLateWorkout => 'بعد تمرين متأخر';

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
      other: '$count ليلة',
      many: '$count ليلة',
      few: '$count ليالٍ',
      two: 'ليلتين',
      one: 'ليلة واحدة',
      zero: '$count ليلة',
    );
    String _temp1 = intl.Intl.selectLogic(score, {
      'lower': 'كانت نتيجتك أقل بـ$points',
      'higher': 'كانت نتيجتك أعلى بـ$points',
      'other': 'كانت نتيجتك نفسها',
    });
    String _temp2 = intl.Intl.selectLogic(slept, {
      'less': 'نمت أقل بـ$duration',
      'more': 'نمت أكثر بـ$duration',
      'other': 'نمت المدة نفسها',
    });
    return 'في $_temp0 $nights، $_temp1 و$_temp2.';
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
      other: '$count ليلة',
      many: '$count ليلة',
      few: '$count ليالٍ',
      two: 'ليلتين',
      one: 'ليلة واحدة',
      zero: '$count ليلة',
    );
    String _temp1 = intl.Intl.selectLogic(score, {
      'lower': 'كانت نتيجتك أقل بـ$points',
      'higher': 'كانت نتيجتك أعلى بـ$points',
      'other': 'كانت نتيجتك نفسها',
    });
    String _temp2 = intl.Intl.selectLogic(slept, {
      'less': 'نمت أقل بـ$duration',
      'more': 'نمت أكثر بـ$duration',
      'other': 'نمت المدة نفسها',
    });
    return 'من $source. في $_temp0 $nights، $_temp1 و$_temp2.';
  }

  @override
  String insightsFactorProgressWith(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total ليلة',
      many: '$total ليلة',
      few: '$total ليالٍ',
      two: 'ليلتين',
      one: 'ليلة واحدة',
      zero: '$total ليلة',
    );
    return '$count من $_temp0 معه';
  }

  @override
  String insightsFactorProgressWithout(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total ليلة',
      many: '$total ليلة',
      few: '$total ليالٍ',
      two: 'ليلتين',
      one: 'ليلة واحدة',
      zero: '$total ليلة',
    );
    return '$count من $_temp0 بدونه';
  }

  @override
  String insightsGatheringOne(String first) {
    return '$first: ما زلنا نجمع الليالي.';
  }

  @override
  String insightsGatheringTwo(String first, String second) {
    return '$first و$second: ما زلنا نجمع الليالي.';
  }

  @override
  String insightsGatheringMore(String first, String second, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count وسم آخر',
      many: '$count وسمًا آخر',
      few: '$count وسوم أخرى',
      two: 'وسمان آخران',
      one: 'وسم آخر',
      zero: '$count وسم آخر',
    );
    return '$first و$second و$_temp0: ما زلنا نجمع الليالي.';
  }

  @override
  String get journalTitle => 'اليوميات';

  @override
  String get journalAddNight => 'إضافة ليلة';

  @override
  String get journalDeleteFailed => 'تعذّر حذف الليلة. حاول مرة أخرى.';

  @override
  String get journalLoadFailedTitle => 'تعذّر فتح لياليك';

  @override
  String get journalLoadFailedMessage => 'حدث خطأ ما على هذا الهاتف.';

  @override
  String get journalTryAgain => 'إعادة المحاولة';

  @override
  String get journalEmptyTitle => 'لا ليالٍ بعد';

  @override
  String get journalEmptyMessage => 'ستجتمع لياليك هنا، ليلة كل صباح.';

  @override
  String journalMonthAverages(int score, String duration) {
    return 'المتوسط $score · $duration';
  }

  @override
  String get journalDelete => 'حذف';

  @override
  String get journalManual => 'يدوي';

  @override
  String get journalEditNight => 'تعديل الليلة';

  @override
  String get journalAddNightMessage =>
      'موعدا النوم والاستيقاظ يعطيان نتيجة جزئية.';

  @override
  String get journalEditNightMessage => 'أضفتها أنت · نتيجة جزئية';

  @override
  String get journalSave => 'حفظ';

  @override
  String get journalDeleteNight => 'حذف الليلة';

  @override
  String get journalWakeNotAfterBed => 'يجب أن يكون الاستيقاظ بعد موعد النوم';

  @override
  String journalTooLong(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'لا يمكن أن تتجاوز الليلة $hours ساعة',
      many: 'لا يمكن أن تتجاوز الليلة $hours ساعة',
      few: 'لا يمكن أن تتجاوز الليلة $hours ساعات',
      two: 'لا يمكن أن تتجاوز الليلة ساعتين',
      one: 'لا يمكن أن تتجاوز الليلة ساعة واحدة',
      zero: 'لا يمكن أن تتجاوز الليلة $hours ساعة',
    );
    return '$_temp0';
  }

  @override
  String get journalInFuture => 'لم تنتهِ هذه الليلة بعد';

  @override
  String get journalWokeUpOn => 'يوم الاستيقاظ';

  @override
  String journalDayTaken(String day) {
    return 'لديك ليلة بالفعل في $day';
  }

  @override
  String get journalOpenIt => 'فتحها';

  @override
  String get journalBedTime => 'موعد النوم';

  @override
  String get journalWakeTime => 'موعد الاستيقاظ';

  @override
  String journalInBed(String duration) {
    return '$duration في السرير';
  }

  @override
  String get journalSaveFailed => 'تعذّر حفظ الليلة. حاول مرة أخرى.';

  @override
  String get journalWokeUpOnMessage =>
      'تُنسب الليلة إلى اليوم الذي استيقظت فيه.';

  @override
  String get journalDone => 'تم';

  @override
  String get journalToday => 'اليوم';

  @override
  String get journalYesterday => 'أمس';

  @override
  String get languageTitle => 'اللغة';

  @override
  String get languagePhone => 'لغة الهاتف';

  @override
  String languagePhoneNow(String language) {
    return 'لغة الهاتف ($language)';
  }

  @override
  String get languageSaveFailed => 'تعذّر حفظ اللغة.';

  @override
  String get nightTagCaffeineLate => 'كافيين متأخر';

  @override
  String get nightTagAlcohol => 'كحول';

  @override
  String get nightTagLateMeal => 'وجبة متأخرة';

  @override
  String get nightTagExercise => 'رياضة';

  @override
  String get nightTagStress => 'توتر';

  @override
  String get nightTagScreenInBed => 'شاشة في السرير';

  @override
  String get nightTagNap => 'قيلولة';

  @override
  String get nightTagUnwell => 'توعّك';

  @override
  String get nightTargetsReadFailed => 'تعذّرت قراءة أهداف نومك.';

  @override
  String get nightTargetsSaveFailed => 'تعذّر حفظ أهداف نومك.';

  @override
  String get nightSettingsSection => 'النوم';

  @override
  String get nightSleepGoal => 'هدف النوم';

  @override
  String get nightWakeUpBy => 'الاستيقاظ بحلول';

  @override
  String nightWakeOutOfRange(String earliest, String latest) {
    return 'يجب أن يكون موعد الاستيقاظ بين $earliest و$latest.';
  }

  @override
  String nightGoalTooLong(String longest) {
    return 'أقصى هدف للنوم هو $longest.';
  }

  @override
  String get nightBed => 'موعد النوم';

  @override
  String get nightBedSubtitle => 'من هدفك ونافذة الاستيقاظ الذكي';

  @override
  String get nightSave => 'حفظ';

  @override
  String nightActivityWakeUpBy(String time) {
    return 'الاستيقاظ بحلول $time';
  }

  @override
  String nightActivitySmartFrom(String time) {
    return 'ذكي من $time';
  }

  @override
  String get nightActivitySnoozed => 'مؤجَّل';

  @override
  String nightActivityRingsAgainAt(String time) {
    return 'يرنّ مجددًا $time';
  }

  @override
  String get nightActivityGoodMorning => 'صباح الخير';

  @override
  String nightActivityWakeUpByRangAt(String wake, String rang) {
    return 'الاستيقاظ بحلول $wake · رنّ $rang';
  }

  @override
  String get nightActivityTapToEnd => 'انقر لإنهاء ليلتك';

  @override
  String nightActivitySnooze(String duration) {
    return 'غفوة $duration';
  }

  @override
  String get nightActivityStop => 'إيقاف';

  @override
  String get onboardingContinue => 'متابعة';

  @override
  String get onboardingNotNow => 'ليس الآن';

  @override
  String get onboardingTryAgain => 'إعادة المحاولة';

  @override
  String get onboardingSave => 'حفظ';

  @override
  String get onboardingBack => 'رجوع';

  @override
  String get onboardingHaveAccount => 'لديّ حساب بالفعل';

  @override
  String onboardingSystemAsksNext(String system) {
    return 'سيسألك $system بعد ذلك.';
  }

  @override
  String get onboardingStoreAppleHealth => 'Apple Health';

  @override
  String get onboardingStoreHealthApp => 'Health';

  @override
  String get onboardingStoreHealthConnect => 'Health Connect';

  @override
  String get onboardingFinishSignInFailed => 'تعذّر إكمال تسجيل الدخول.';

  @override
  String get onboardingWelcomeTitle => 'نومك، يُقاس بلطف';

  @override
  String get onboardingWelcomeBody =>
      'سيتعرّف Puff على لياليك معك. بضعة أسئلة، وتبدأ الليلة.';

  @override
  String get onboardingWelcomeStart => 'لنبدأ';

  @override
  String get onboardingReasonsTitle => 'ما الذي أتى بك؟';

  @override
  String get onboardingReasonsSubtitle =>
      'اختر كل ما يناسبك. خطتك تُبنى حولها.';

  @override
  String get onboardingReasonFallingAsleep => 'الغفو';

  @override
  String get onboardingReasonSleepingThrough => 'النوم طوال الليل';

  @override
  String get onboardingReasonWakingRested => 'الاستيقاظ مرتاحًا';

  @override
  String get onboardingReasonUnderstandingSleep => 'فهم نومي';

  @override
  String get onboardingReasonSnoring => 'الشخير';

  @override
  String get onboardingFactorsTitle => 'ما الذي يؤثر في نومك؟';

  @override
  String get onboardingFactorsSubtitle =>
      'اختر ما ينطبق عليك. نصائحك وما يصغي إليه Puff يبدآن من هنا.';

  @override
  String get onboardingFactorStress => 'التوتر';

  @override
  String get onboardingFactorSnoring => 'الشخير';

  @override
  String get onboardingFactorLateScreens => 'الشاشات ليلًا';

  @override
  String get onboardingFactorIrregularSchedule => 'جدول غير منتظم';

  @override
  String get onboardingFactorRacingThoughts => 'أفكار متسارعة';

  @override
  String get onboardingFactorTemperature => 'الحرارة';

  @override
  String get onboardingFactorPartner => 'الشريك';

  @override
  String get onboardingFactorChildren => 'الأطفال';

  @override
  String get onboardingFactorPet => 'حيوان أليف';

  @override
  String get onboardingFactorNoise => 'الضوضاء';

  @override
  String get onboardingFactorBathroomBreaks => 'دخول الحمّام';

  @override
  String get onboardingFactorCaffeine => 'الكافيين';

  @override
  String get onboardingFactorAlcohol => 'الكحول';

  @override
  String get onboardingSexTitle => 'ما جنسك؟';

  @override
  String get onboardingSexSubtitle =>
      'يتغيّر النوم بطرق مختلفة على مدى الحياة. هذا يضبط رؤاك فقط.';

  @override
  String get onboardingSexFemale => 'أنثى';

  @override
  String get onboardingSexMale => 'ذكر';

  @override
  String get onboardingSexNotSaid => 'أفضّل عدم الإجابة';

  @override
  String get onboardingAgeTitle => 'كم عمرك؟';

  @override
  String get onboardingAgeSubtitle => 'حاجتك إلى النوم تتغيّر مع العمر.';

  @override
  String onboardingAgeUnit(int age) {
    String _temp0 = intl.Intl.pluralLogic(
      age,
      locale: localeName,
      other: 'سنة',
      many: 'سنة',
      few: 'سنوات',
      two: 'سنة',
      one: 'سنة',
      zero: 'سنة',
    );
    return '$_temp0';
  }

  @override
  String get onboardingAgeNotSaid => 'أفضّل عدم الإجابة';

  @override
  String get onboardingConsentTitle => 'بيانات نومك';

  @override
  String get onboardingConsentProcessTitle => 'ما الذي نعالجه';

  @override
  String onboardingConsentProcessBody(String store) {
    return 'حركتك وأصوات غرفتك ليلًا، وإجاباتك، و$store إن سمحت بذلك.';
  }

  @override
  String get onboardingConsentWhereTitle => 'إلى أين تذهب';

  @override
  String get onboardingConsentWhereBody =>
      'تُنسخ كل ليلة احتياطيًا إلى حسابك وتساعد في تدريب نموذج النوم في GoodNight. وتُرسل إلى التدريب أيضًا تسجيلات قصيرة لأصوات الليل، حتى لو أوقفت «حفظ المقاطع»، وملاحظات تقنية، مثل متى كان التطبيق مفتوحًا أو شغّل صوتًا، والمقاطعات كالمكالمات، ومستوى صوت هاتفك.';

  @override
  String get onboardingConsentAnalyticsTitle =>
      'تقارير الاستخدام والأعطال مفعّلة';

  @override
  String onboardingConsentAnalyticsBody(String store) {
    return 'مرتبطة بمعرّف عشوائي لا باسمك. الموافقة تضيف نتائج الليالي التي يقيسها هاتفك ومصدر كل ليلة، ولا قيمًا من $store ولا تسجيلات أبدًا. يمكنك إيقافها من الإعدادات.';
  }

  @override
  String get onboardingConsentAgree => 'موافقة ومتابعة';

  @override
  String get onboardingConsentPolicy => 'قراءة سياسة الخصوصية';

  @override
  String get onboardingConsentReadOn => 'متابعة القراءة';

  @override
  String get onboardingConsentNotReady =>
      'لست مستعدًا؟ تبقى إجاباتك على هذا الهاتف حتى توافق.';

  @override
  String get onboardingConsentFailed => 'تعذّر حفظ موافقتك. حاول مرة أخرى.';

  @override
  String get onboardingHealthPastTitle => 'لياليك السابقة';

  @override
  String onboardingHealthPastBody(String store) {
    return 'يقرأ GoodNight الليالي الموجودة في $store، لتبدأ خطتك منها.';
  }

  @override
  String get onboardingHealthStagesTitle => 'المراحل من ساعتك';

  @override
  String get onboardingHealthStagesBodyApple =>
      'ارتدِ Apple Watch في السرير لتنضم مراحلها ومعدل نبضك.';

  @override
  String get onboardingHealthStagesBodyAndroid =>
      'ارتدِ ساعة أو سوارًا في السرير لتنضم مراحله ومعدل نبضك.';

  @override
  String get onboardingHealthReadOnlyTitle => 'قراءة فقط';

  @override
  String get onboardingHealthReadOnlyBody =>
      'لا ساعة لديك؟ يعمل GoodNight من دونها.';

  @override
  String onboardingHealthAllow(String store) {
    return 'السماح بـ$store';
  }

  @override
  String get onboardingSleepSoFarTitle => 'نومك حتى الآن';

  @override
  String onboardingSleepSoFarSubtitle(String store) {
    return 'من $store. انقر على وقت لتغييره.';
  }

  @override
  String get onboardingSleepSoFarConfirm => 'يبدو صحيحًا';

  @override
  String get onboardingUsualSleepTitle => 'متى تنام عادةً؟';

  @override
  String get onboardingUsualSleepSubtitle => 'يمكنك تغييرها في أي وقت.';

  @override
  String onboardingNoHistory(String store) {
    return 'لا سجل نوم من $store بعد، فابدأ من أوقاتك المعتادة.';
  }

  @override
  String get onboardingBedTime => 'موعد النوم';

  @override
  String get onboardingWakeTime => 'موعد الاستيقاظ';

  @override
  String onboardingGoalLine(String goal) {
    return '$goal من النوم · هدفك';
  }

  @override
  String get onboardingGoalNote => 'يمكنك تغييره في الإعدادات.';

  @override
  String onboardingHealthNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'آخر $count ليلة لك',
      many: 'آخر $count ليلة لك',
      few: 'آخر $count ليالٍ لك',
      two: 'ليلتاك الأخيرتان',
      one: 'ليلتك الأخيرة',
      zero: 'آخر $count ليلة لك',
    );
    return '$_temp0';
  }

  @override
  String onboardingHealthSource(String store, String source) {
    return '$store · $source';
  }

  @override
  String get onboardingInBedOnAverage => 'في السرير في المتوسط';

  @override
  String get onboardingUsualBedTime => 'موعد النوم المعتاد';

  @override
  String get onboardingUsualWakeTime => 'موعد الاستيقاظ المعتاد';

  @override
  String onboardingChartNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'آخر $count ليلة',
      many: 'آخر $count ليلة',
      few: 'آخر $count ليالٍ',
      two: 'آخر ليلتين',
      one: 'الليلة الماضية',
      zero: 'آخر $count ليلة',
    );
    return '$_temp0';
  }

  @override
  String onboardingChartSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'موعدا النوم والاستيقاظ في آخر $count ليلة',
      many: 'موعدا النوم والاستيقاظ في آخر $count ليلة',
      few: 'موعدا النوم والاستيقاظ في آخر $count ليالٍ',
      two: 'موعدا النوم والاستيقاظ في آخر ليلتين',
      one: 'موعدا النوم والاستيقاظ في الليلة الماضية',
      zero: 'موعدا النوم والاستيقاظ في آخر $count ليلة',
    );
    return '$_temp0';
  }

  @override
  String onboardingHealthSays(String time) {
    return 'يقول Health $time. اختر ما تشعر أنه صحيح.';
  }

  @override
  String onboardingTimeSemantics(String label, String time) {
    return '$label، $time';
  }

  @override
  String get onboardingWatchTitle => 'هل ترتدي ساعة في السرير؟';

  @override
  String onboardingWatchSubtitle(String store) {
    return 'يقرؤها GoodNight من $store.';
  }

  @override
  String get onboardingWatchPhoneOnly => 'لا، هاتفي فقط';

  @override
  String get onboardingWatchApple => 'Apple Watch';

  @override
  String get onboardingWatchOther => 'ساعة أو سوار آخر';

  @override
  String get onboardingWatchAny => 'ساعة أو سوار';

  @override
  String get onboardingWatchNote =>
      'مع الساعة، تأتي المراحل منها والأصوات من الهاتف.';

  @override
  String get onboardingTourMorningTitle => 'كل صباح، إعادة سريعة';

  @override
  String get onboardingTourMorningBody =>
      'تُعاد ليلتك في ثوانٍ، ثم يستقر التقرير.';

  @override
  String get onboardingListeningFailed => 'تعذّر الاستماع إلى غرفتك.';

  @override
  String get onboardingListeningTitle => 'لنستمع إلى غرفتك';

  @override
  String get onboardingListeningTryIt =>
      'جرّب الآن: قل شيئًا أو صفّق. وراقب المستوى يرتفع.';

  @override
  String get onboardingListeningAllow => 'السماح بالميكروفون';

  @override
  String get onboardingListeningRefusedTitle => 'لا يستطيع Puff سماع غرفتك';

  @override
  String get onboardingListeningRefusedBody =>
      'من دون الميكروفون لا يستطيع الهاتف سماع لياليك. يمكنك السماح به لاحقًا في الإعدادات.';

  @override
  String get onboardingListeningPrompt => 'اسعل، أو تكلّم، أو أحدث صوتًا.';

  @override
  String get onboardingRoomLevelUnknown => 'مستوى الغرفة غير معروف';

  @override
  String onboardingRoomLevel(int level) {
    String _temp0 = intl.Intl.pluralLogic(
      level,
      locale: localeName,
      other: 'مستوى الغرفة $level ديسيبل',
      many: 'مستوى الغرفة $level ديسيبل',
      few: 'مستوى الغرفة $level ديسيبل',
      two: 'مستوى الغرفة $level ديسيبل',
      one: 'مستوى الغرفة $level ديسيبل',
      zero: 'مستوى الغرفة $level ديسيبل',
    );
    return '$_temp0';
  }

  @override
  String get onboardingLevelUnknown => '– ديسيبل';

  @override
  String onboardingLevel(int level) {
    return '$level ديسيبل';
  }

  @override
  String get onboardingOpenSettings => 'فتح الإعدادات';

  @override
  String onboardingRoomRests(int level) {
    return 'هدوء غرفتك عند $level ديسيبل';
  }

  @override
  String get onboardingRoomRestsNote => 'ليلًا يسجّل Puff ما يرتفع فوقه.';

  @override
  String get onboardingAlarmSaveFailed => 'تعذّر حفظ منبّهك.';

  @override
  String get onboardingWakeUpBy => 'الاستيقاظ بحلول';

  @override
  String onboardingWakeUpBySemantics(String time) {
    return 'الاستيقاظ بحلول $time';
  }

  @override
  String get onboardingWindowOff => 'معطّلة';

  @override
  String onboardingAlarmAtWake(String wake) {
    return 'عند $wake، حتى في النوم العميق.';
  }

  @override
  String onboardingAlarmBetween(String from, String wake) {
    return 'بين $from و$wake، في أخفّ لحظاتك.';
  }

  @override
  String onboardingBedStays(String bed, String goal) {
    return 'يبقى موعد النوم $bed لتحصل على $goal.';
  }

  @override
  String onboardingBedMoves(String bed, String goal) {
    return 'ينتقل موعد النوم إلى $bed، لتحصل على $goal.';
  }

  @override
  String onboardingNeverAfter(String wake) {
    return 'لا يرنّ أبدًا بعد $wake.';
  }

  @override
  String get onboardingSetAlarm => 'ضبط المنبّه';

  @override
  String get onboardingWakeSheetMessage =>
      'الاستيقاظ الذكي قد يرنّ أبكر، ولا يتأخر أبدًا.';

  @override
  String onboardingWakeOutOfRange(String earliest, String latest) {
    return 'يجب أن يكون موعد الاستيقاظ بين $earliest و$latest.';
  }

  @override
  String onboardingBedOutOfRange(String earliest, String latest) {
    return 'يجب أن يكون موعد النوم بين $earliest و$latest.';
  }

  @override
  String get onboardingFirstMixTitle => 'هذا ما كان يُعزف.';

  @override
  String get onboardingFirstMixBody =>
      'اجعله لك: اسحب صوتًا إلى الداخل أو الخارج، وانقر عليه لضبط مستواه. تسمعه فورًا، ويُحفظ كمزيجك الأول.';

  @override
  String get onboardingNudgeOff => 'تنبيه النوم متوقف';

  @override
  String get onboardingNudgeTitle => 'تنبيه قبل النوم';

  @override
  String onboardingNudgeNoteTitle(String time) {
    return 'تنبيه هادئ عند $time';
  }

  @override
  String onboardingNudgeLeadHalfHour(String bed) {
    return 'قبل نصف ساعة من موعد نومك $bed.';
  }

  @override
  String onboardingNudgeLeadHour(String bed) {
    return 'قبل ساعة من موعد نومك $bed.';
  }

  @override
  String onboardingNudgeLeadMinutes(int minutes, String bed) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'قبل $minutes دقيقة من موعد نومك $bed.',
      many: 'قبل $minutes دقيقة من موعد نومك $bed.',
      few: 'قبل $minutes دقائق من موعد نومك $bed.',
      two: 'قبل دقيقتين من موعد نومك $bed.',
      one: 'قبل دقيقة من موعد نومك $bed.',
      zero: 'قبل $minutes دقيقة من موعد نومك $bed.',
    );
    return '$_temp0';
  }

  @override
  String get onboardingNudgeOnlyTitle => 'هذا فقط';

  @override
  String get onboardingNudgeOnlyBody =>
      'لا أخبار ولا عروض. فقط التنبيه الذي تضبطه.';

  @override
  String get onboardingNudgeChangeTitle => 'لك أن تغيّره';

  @override
  String get onboardingNudgeChangeBody =>
      'غيّر موعده أو أوقفه في أي وقت من الإعدادات.';

  @override
  String get onboardingNudgeAllow => 'السماح بالإشعارات';

  @override
  String get onboardingNudgeDeclined =>
      'لا تنبيه الآن. فعّله في أي وقت من الإعدادات › الإشعارات.';

  @override
  String get onboardingNudgeOffTitle => 'الإشعارات متوقفة';

  @override
  String onboardingNudgeOffBody(String system, String time) {
    return 'أوقفتها عند المنبّه. فعّلها في إعدادات $system ويصلك التنبيه عند $time.';
  }

  @override
  String get onboardingNudgeTurnOn => 'تفعيل';

  @override
  String get onboardingLocationRealTitle => 'السماء الحقيقية';

  @override
  String get onboardingLocationRealBody =>
      'يغيب مشهد الليلة مع غروبك ويستيقظ مع شروقك.';

  @override
  String get onboardingLocationMorningTitle => 'ضوء الصباح';

  @override
  String get onboardingLocationMorningBody =>
      'كل صباح يخبرك متى تشرق الشمس، لتلحق بضوء النهار باكرًا.';

  @override
  String get onboardingLocationSeasonsTitle => 'فصولك';

  @override
  String get onboardingLocationSeasonsBody => 'تضع الرؤى طول أيامك بجانب نومك.';

  @override
  String get onboardingLocationFromZone => 'حسب منطقتك الزمنية';

  @override
  String get onboardingLocationTitle => 'سماؤك أنت';

  @override
  String get onboardingLocationAllow => 'السماح بالموقع';

  @override
  String onboardingLocationPrivacy(String system) {
    return 'موقعك التقريبي فقط، ويبقى على هذا الهاتف. سيسألك $system بعد ذلك.';
  }

  @override
  String get onboardingLocationRefused =>
      'لا بأس بذلك أيضًا. يمكن لـ«الإعدادات › أوقات الشمس» استخدام موقعك لاحقًا.';

  @override
  String onboardingLocationRefusedCity(String city) {
    return 'لا بأس بذلك أيضًا. سيأتي الشروق والغروب من منطقتك الزمنية، $city. يمكن لـ«الإعدادات › أوقات الشمس» استخدام موقعك لاحقًا.';
  }

  @override
  String onboardingLocationSkyLabel(String month, String dayLength) {
    return '$month · $dayLength';
  }

  @override
  String get onboardingBuildingTitle => 'نبني خطتك';

  @override
  String get onboardingBuildingBody => 'من إجاباتك، خطوة بخطوة.';

  @override
  String get onboardingSeeMyPlan => 'عرض خطتي';

  @override
  String onboardingPlanTargets(String wake, String goal) {
    return 'الاستيقاظ $wake، $goal من النوم';
  }

  @override
  String onboardingPlanTargetsResult(String bed, String lightsOut) {
    return 'النوم عند $bed، وإطفاء الأنوار بحلول $lightsOut';
  }

  @override
  String onboardingPlanConcernsTwo(String first, String second) {
    return '$first، $second';
  }

  @override
  String onboardingPlanConcernsThree(
    String first,
    String second,
    String third,
  ) {
    return '$first، $second، $third';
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
      other: '$count أخرى',
      many: '$count أخرى',
      few: '$count أخرى',
      two: 'اثنان آخران',
      one: 'واحد آخر',
      zero: '$count أخرى',
    );
    return '$first، $second، $third و$_temp0';
  }

  @override
  String onboardingPlanConcernsResult(int count, String countWord) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تقريرك يتابع $countWord جميعًا',
      many: 'تقريرك يتابع $countWord جميعًا',
      few: 'تقريرك يتابع $countWord جميعًا',
      two: 'تقريرك يتابع كليهما',
      one: 'تقريرك يتابعه',
      zero: 'تقريرك يتابع $countWord جميعًا',
    );
    return '$_temp0';
  }

  @override
  String onboardingPlanCountWord(String count) {
    String _temp0 = intl.Intl.selectLogic(count, {
      '3': 'الثلاثة',
      '4': 'الأربعة',
      '5': 'الخمسة',
      '6': 'الستة',
      '7': 'السبعة',
      '8': 'الثمانية',
      '9': 'التسعة',
      '10': 'العشرة',
      'other': 'الـ$count',
    });
    return '$_temp0';
  }

  @override
  String onboardingPlanRoomResult(int level) {
    return 'يسجّل Puff الأصوات فوق $level ديسيبل';
  }

  @override
  String onboardingPlanWatch(int count, String source) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$source، آخر $count ليلة',
      many: '$source، آخر $count ليلة',
      few: '$source، آخر $count ليالٍ',
      two: '$source، آخر ليلتين',
      one: '$source، الليلة الماضية',
      zero: '$source، آخر $count ليلة',
    );
    return '$_temp0';
  }

  @override
  String onboardingPlanWatchAverage(String asleep) {
    return '$asleep في المتوسط';
  }

  @override
  String onboardingPlanWatchAverageGain(String asleep, String gain) {
    return '$asleep في المتوسط · $gain لتكسبها';
  }

  @override
  String onboardingPlanSunrise(String time) {
    return 'الشروق $time حيث أنت';
  }

  @override
  String onboardingPlanSmartWindow(String from, String wake) {
    return 'النافذة الذكية $from – $wake';
  }

  @override
  String onboardingPlanWakeAt(String wake) {
    return 'الاستيقاظ عند $wake';
  }

  @override
  String get onboardingConcernFallingAsleep => 'الغفو';

  @override
  String get onboardingConcernWakingAtNight => 'الاستيقاظ ليلًا';

  @override
  String get onboardingConcernWakingTired => 'الاستيقاظ متعبًا';

  @override
  String get onboardingConcernSnoring => 'الشخير';

  @override
  String get onboardingConcernUnderstandingSleep => 'فهم نومك';

  @override
  String get onboardingConcernStress => 'التوتر';

  @override
  String get onboardingConcernLateScreens => 'الشاشات ليلًا';

  @override
  String get onboardingConcernIrregularSchedule => 'الجدول غير المنتظم';

  @override
  String get onboardingConcernRacingThoughts => 'الأفكار المتسارعة';

  @override
  String get onboardingConcernTemperature => 'حرارة غرفتك';

  @override
  String get onboardingConcernPartner => 'الشريك';

  @override
  String get onboardingConcernChildren => 'الأطفال';

  @override
  String get onboardingConcernPet => 'الحيوان الأليف';

  @override
  String get onboardingConcernNoise => 'الضوضاء';

  @override
  String get onboardingConcernBathroomBreaks => 'دخول الحمّام';

  @override
  String get onboardingConcernCaffeine => 'الكافيين المتأخر';

  @override
  String get onboardingConcernAlcohol => 'الكحول';

  @override
  String get onboardingSummaryChapter => 'الفصل 3 · خطتك';

  @override
  String get onboardingSummaryTitle => 'خطتك';

  @override
  String onboardingSummaryReminder(String time) {
    return 'تذكير النوم عند $time';
  }

  @override
  String get onboardingStagesApple => 'المراحل من Apple Watch';

  @override
  String get onboardingStagesWatch => 'المراحل من ساعتك';

  @override
  String get onboardingSoundsPhone => 'الأصوات من الهاتف';

  @override
  String get onboardingMovementPhone => 'الحركة من الهاتف على المرتبة';

  @override
  String get onboardingJournalNights => 'الليالي التي تضيفها في اليوميات';

  @override
  String get onboardingJournalMicOff => 'الميكروفون متوقف، لذا لا يقيس الهاتف';

  @override
  String get onboardingEveryNight => 'كل ليلة';

  @override
  String onboardingGoalPerNight(String goal) {
    return '$goal في الليلة';
  }

  @override
  String onboardingSmartFrom(String time) {
    return 'ذكي من $time';
  }

  @override
  String get onboardingSignInFailed => 'تعذّر تسجيل الدخول.';

  @override
  String get onboardingSignInTitle => 'احتفظ بلياليك';

  @override
  String get onboardingSignInBody =>
      'تبقى لياليك واشتراكك مع حسابك، على هذا الهاتف والهاتف التالي.';

  @override
  String get onboardingSignInApple => 'تسجيل الدخول باستخدام Apple';

  @override
  String get onboardingSignInGoogle => 'المتابعة باستخدام Google';

  @override
  String get onboardingSignInEmail => 'المتابعة بالبريد الإلكتروني';

  @override
  String get onboardingSoundsGathering => 'نجمع أصوات الليل';

  @override
  String get onboardingSoundsOfflineTitle => 'الأصوات تحتاج إلى اتصال';

  @override
  String get onboardingSoundsFailedTitle => 'تعذّر تحميل الأصوات';

  @override
  String get onboardingSoundsOfflineBody =>
      'يجلب GoodNight أصوات الليل مرة واحدة. ثم تعمل دون اتصال.';

  @override
  String get onboardingSoundsFailedBody =>
      'يعيد GoodNight المحاولة تلقائيًا بعد لحظات.';

  @override
  String onboardingTrialTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'لياليك الـ$count الأولى مجانية',
      many: 'لياليك الـ$count الأولى مجانية',
      few: 'لياليك الـ$count الأولى مجانية',
      two: 'ليلتاك الأوليان مجانيتان',
      one: 'ليلتك الأولى مجانية',
      zero: 'لياليك الأولى مجانية',
    );
    return '$_temp0';
  }

  @override
  String get onboardingTrialTonight => 'الليلة';

  @override
  String onboardingTrialNight(int night) {
    return 'ليلة $night';
  }

  @override
  String get onboardingTrialOpensTitle => 'الليلة: كل شيء متاح';

  @override
  String get onboardingTrialOpensLine => 'لن تدفع شيئًا اليوم.';

  @override
  String onboardingTrialReminderTitle(int night) {
    return 'ليلة $night: نذكّرك';
  }

  @override
  String get onboardingTrialReminderLine => 'رسالة قبل انتهائها بيومين.';

  @override
  String get onboardingTrialCheckDate => 'تحقّق من التاريخ في الإعدادات.';

  @override
  String onboardingTrialPlanTitle(int night) {
    return 'بعد ليلة $night: تبدأ خطتك';
  }

  @override
  String get onboardingTrialPlanLine => 'ألغِ في أي وقت قبلها ولن يُخصم شيء.';

  @override
  String onboardingTrialTryFor(String price) {
    return 'جرّب مقابل $price';
  }

  @override
  String onboardingTrialNightsLabel(int count, int reminder) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ليلة مجانية تبدأ الليلة، مع تذكير في الليلة $reminder.',
      many: '$count ليلة مجانية تبدأ الليلة، مع تذكير في الليلة $reminder.',
      few: '$count ليالٍ مجانية تبدأ الليلة، مع تذكير في الليلة $reminder.',
      two: 'ليلتان مجانيتان تبدآن الليلة، مع تذكير في الليلة $reminder.',
      one: 'ليلة مجانية تبدأ الليلة، مع تذكير في الليلة $reminder.',
      zero: '$count ليلة مجانية تبدأ الليلة، مع تذكير في الليلة $reminder.',
    );
    return '$_temp0';
  }

  @override
  String onboardingTrialNightsLabelNoReminder(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ليلة مجانية تبدأ الليلة.',
      many: '$count ليلة مجانية تبدأ الليلة.',
      few: '$count ليالٍ مجانية تبدأ الليلة.',
      two: 'ليلتان مجانيتان تبدآن الليلة.',
      one: 'ليلة مجانية تبدأ الليلة.',
      zero: '$count ليلة مجانية تبدأ الليلة.',
    );
    return '$_temp0';
  }

  @override
  String get reminderChannelName => 'تذكير موعد النوم';

  @override
  String get reminderChannelDescription => 'تنبيه قبل موعد نومك المستهدف.';

  @override
  String get reminderNotificationTitle => 'حان وقت الاسترخاء';

  @override
  String reminderNotificationBody(String time, String goal) {
    return 'النوم عند $time يحافظ على هدفك $goal.';
  }

  @override
  String get reminderUnreadable =>
      'تعذّرت قراءة تذكير موعد النوم. يُعرض الإعداد الافتراضي.';

  @override
  String get reminderNotSaved => 'تعذّر حفظ تذكير موعد النوم.';

  @override
  String get reminderSection => 'الإشعارات';

  @override
  String get reminderTitle => 'تذكير موعد النوم';

  @override
  String get reminderOff => 'متوقف';

  @override
  String get reminderNotificationsOff =>
      'الإشعارات متوقفة: لا يمكن عرض التذكير.';

  @override
  String reminderSheetMessage(String time) {
    return 'قبل النوم عند $time، حسب موعد استيقاظك وهدف نومك.';
  }

  @override
  String reminderAt(String time) {
    return 'عند $time';
  }

  @override
  String get reminderRemindMe => 'ذكّرني';

  @override
  String reminderLeadBefore(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'قبل $minutes دقيقة',
      many: 'قبل $minutes دقيقة',
      few: 'قبل $minutes دقائق',
      two: 'قبل دقيقتين',
      one: 'قبل دقيقة',
      zero: 'قبل $minutes د',
    );
    return '$_temp0';
  }

  @override
  String get reminderRefusedTitle => 'الإشعارات متوقفة';

  @override
  String reminderRefusedMessage(String system) {
    return 'تذكيرك مفعّل، لكن $system لن يعرضه حتى تسمح بالإشعارات.';
  }

  @override
  String get reminderTurnOn => 'تفعيل';

  @override
  String get reminderNotNow => 'ليس الآن';

  @override
  String get reviewTitle => 'هل يعجبك GoodNight؟';

  @override
  String get reviewMessage => 'إجابتك تساعدنا على التحسين.';

  @override
  String get reviewYes => 'نعم!';

  @override
  String get reviewNo => 'ليس حقًا';

  @override
  String get reviewClose => 'إغلاق';

  @override
  String get reviewThanksTitle => 'شكرًا لإخبارنا';

  @override
  String get reviewThanksMessage => 'أخبرنا بما يمكن تحسينه وسننظر فيه.';

  @override
  String get reviewWriteToUs => 'راسلنا';

  @override
  String get soundsSettingsUnreadable =>
      'تعذّرت قراءة حفظ المقاطع. يُعرض الإعداد الافتراضي.';

  @override
  String get soundsSettingsNotSaved => 'تعذّر حفظ إعداد حفظ المقاطع.';

  @override
  String get soundsSettingsSection => 'أصوات الليل';

  @override
  String get soundsSaveClips => 'حفظ المقاطع';

  @override
  String get soundsSaveClipsSubtitle =>
      'في الحالتين تُدوَّن الأصوات وتُرسل التسجيلات لتدريب GoodNight';

  @override
  String get soundsQuestionsTitle => 'ساعد Puff على التعلّم';

  @override
  String soundsQuestionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ثلاثة أصوات لم نكن متأكدين منها.',
      many: 'أصوات لم نكن متأكدين منها.',
      few: 'ثلاثة أصوات لم نكن متأكدين منها.',
      two: 'صوتان لم نكن متأكدين منهما.',
      one: 'صوت واحد لم نكن متأكدين منه.',
      zero: 'أصوات لم نكن متأكدين منها.',
    );
    return '$_temp0';
  }

  @override
  String get soundsStopClip => 'إيقاف المقطع';

  @override
  String get soundsPlayClip => 'تشغيل المقطع';

  @override
  String get soundsQuestionsThanks => 'شكرًا! هذا يساعد Puff على التعلّم.';

  @override
  String get soundsYes => 'نعم';

  @override
  String get soundsNo => 'لا';

  @override
  String get soundsWhatWasIt => 'ماذا كان؟';

  @override
  String get soundsSomethingElse => 'شيء آخر';

  @override
  String get soundsAskSnoring => 'هل كان هذا شخيرًا؟';

  @override
  String get soundsAskCough => 'هل كان هذا سعالًا؟';

  @override
  String get soundsAskSpeech => 'هل كان هذا كلامًا؟';

  @override
  String get soundsAskNoise => 'هل كانت هذه ضوضاء عالية؟';

  @override
  String get soundsKindSnoring => 'شخير';

  @override
  String get soundsKindCough => 'سعال';

  @override
  String get soundsKindSpeech => 'كلام';

  @override
  String get soundsKindNoise => 'ضوضاء عالية';

  @override
  String soundsSeconds(int seconds) {
    return '$seconds ث';
  }

  @override
  String soundsGroupLine(String kind, String amount) {
    return '$kind · $amount';
  }

  @override
  String soundsGroupLineUnknown(String kind, String amount) {
    return '$kind · $amount · نوع غير معروف';
  }

  @override
  String get soundsChipAll => 'الكل';

  @override
  String get soundsChipNoise => 'ضوضاء';

  @override
  String get soundsNoClipsSnoring => 'لم تبقَ مقاطع شخير.';

  @override
  String get soundsNoClipsCough => 'لم تبقَ مقاطع سعال.';

  @override
  String get soundsNoClipsSpeech => 'لم تبقَ مقاطع كلام.';

  @override
  String get soundsNoClipsNoise => 'لم تبقَ مقاطع ضوضاء عالية.';

  @override
  String get soundsNoneSnoring => 'لم يُسمع شخير.';

  @override
  String get soundsNoneCough => 'لم يُسمع سعال.';

  @override
  String get soundsNoneSpeech => 'لم يُسمع كلام.';

  @override
  String get soundsNoneNoise => 'لم تُسمع ضوضاء عالية.';

  @override
  String soundsSpan(String from, String to) {
    return '$from–$to';
  }

  @override
  String get soundsPageTitle => 'أصوات الليل';

  @override
  String get soundsDeleteFailed => 'تعذّر حذف المقطع. حاول مرة أخرى.';

  @override
  String get soundsNightGoneTitle => 'هذه الليلة لم تعد موجودة';

  @override
  String get soundsNightGoneMessage => 'ربما حُذفت.';

  @override
  String get soundsBack => 'رجوع';

  @override
  String get soundsNightFailedTitle => 'تعذّر فتح الليلة';

  @override
  String get soundsNightFailedMessage => 'ارجع وحاول مرة أخرى.';

  @override
  String soundsHeaderClips(String night, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$night · $count مقطع',
      many: '$night · $count مقطعًا',
      few: '$night · $count مقاطع',
      two: '$night · مقطعان',
      one: '$night · مقطع واحد',
      zero: '$night · $count مقطع',
    );
    return '$_temp0';
  }

  @override
  String soundsHeaderSounds(String night, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$night · $count صوت',
      many: '$night · $count صوتًا',
      few: '$night · $count أصوات',
      two: '$night · صوتان',
      one: '$night · صوت واحد',
      zero: '$night · $count صوت',
    );
    return '$_temp0';
  }

  @override
  String get soundsClipsOff => 'المقاطع متوقفة، لذا لا يمكن تشغيل هذه الأصوات.';

  @override
  String get soundsSettingsLink => 'الإعدادات';

  @override
  String soundsMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'و$count صوت آخر.',
      many: 'و$count صوتًا آخر.',
      few: 'و$count أصوات أخرى.',
      two: 'وصوتان آخران.',
      one: 'وصوت آخر.',
      zero: 'و$count صوت آخر.',
    );
    return '$_temp0';
  }

  @override
  String get soundsPlay => 'تشغيل';

  @override
  String get soundsDelete => 'حذف';

  @override
  String soundsDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'حُذف $count صوت',
      many: 'حُذف $count صوتًا',
      few: 'حُذفت $count أصوات',
      two: 'حُذف صوتان',
      one: 'حُذف المقطع',
      zero: 'حُذف $count صوت',
    );
    return '$_temp0';
  }

  @override
  String get soundsUndo => 'تراجع';

  @override
  String soundsClipPlace(String time, int index, int total) {
    return '$time · $index من $total';
  }

  @override
  String get soundsClipNotPlayed => 'تعذّر تشغيل هذا المقطع.';

  @override
  String soundsDeleteSounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'حذف $count صوت',
      many: 'حذف $count صوتًا',
      few: 'حذف $count أصوات',
      two: 'حذف صوتين',
      one: 'حذف',
      zero: 'حذف $count صوت',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardTitle => 'الأصوات';

  @override
  String soundsCardShaded(String spans) {
    return 'المظلّل: كانت أصواتك تعمل، $spans.';
  }

  @override
  String soundsCardPlayedSpan(String from, String to) {
    return '$from – $to';
  }

  @override
  String get soundsCardAllNight =>
      'عملت أصواتك طوال الليل، لذا لم نستمع إلى أصوات الليلة.';

  @override
  String get soundsCardListen => 'استمع إلى الليلة';

  @override
  String get soundsCardSee => 'عرض أصوات الليلة';

  @override
  String soundsCardClips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مقطع',
      many: '$count مقطعًا',
      few: '$count مقاطع',
      two: 'مقطعان',
      one: 'مقطع واحد',
      zero: '$count مقطع',
    );
    return '$_temp0';
  }

  @override
  String soundsCardSounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count صوت',
      many: '$count صوتًا',
      few: '$count أصوات',
      two: 'صوتان',
      one: 'صوت واحد',
      zero: '$count صوت',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardNone => 'لا شيء';

  @override
  String get soundsCardWearable =>
      'لسماع الشخير والكلام، ابدأ الليلة من «الليلة» والهاتف على السرير.';

  @override
  String get soundsCardQuiet => 'ليلة هادئة. لم يُسمع شخير ولا سعال ولا كلام.';

  @override
  String get soundsCardSnoring => 'شخير';

  @override
  String soundsCardCoughs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'سعلة',
      many: 'سعلة',
      few: 'سعلات',
      two: 'سعلتان',
      one: 'سعلة',
      zero: 'سعلة',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardTalking => 'كلام';

  @override
  String soundsCardNoises(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'صوت عالٍ',
      many: 'صوتًا عاليًا',
      few: 'أصوات عالية',
      two: 'صوتان عاليان',
      one: 'صوت عالٍ',
      zero: 'صوت عالٍ',
    );
    return '$_temp0';
  }

  @override
  String soundsCardCount(String value, String label) {
    return '$value $label';
  }

  @override
  String get soundsActivityPause => 'إيقاف مؤقت';

  @override
  String get soundsActivityPlay => 'تشغيل';

  @override
  String get soundsActivityStop => 'إيقاف';

  @override
  String get soundscapeMixSaved => 'حُفظ المزيج.';

  @override
  String get soundscapeMixNotSaved => 'تعذّر حفظ المزيج.';

  @override
  String get soundscapeTryAgain => 'إعادة المحاولة';

  @override
  String get soundscapeNotPlayed => 'تعذّر تشغيل الأصوات.';

  @override
  String soundscapeNotDownloadedNamed(String name) {
    return 'تعذّر تنزيل $name.';
  }

  @override
  String get soundscapeNotDownloaded => 'تعذّر تنزيل الأصوات.';

  @override
  String get soundscapeGettingSounds => 'جارٍ جلب الأصوات';

  @override
  String get soundscapeStopSounds => 'إيقاف الأصوات';

  @override
  String get soundscapePlaySounds => 'تشغيل الأصوات';

  @override
  String get soundscapeSaveMix => 'حفظ المزيج';

  @override
  String get soundscapeAllNight => 'طوال الليل';

  @override
  String get soundscapeTimerTitle => 'إيقاف الأصوات بعد';

  @override
  String get soundscapeAllSoundsTitle => 'كل الأصوات';

  @override
  String get soundscapeAllSoundsMessage => 'انقر على صوت لإضافته إلى مزيجك.';

  @override
  String get soundscapeMixFullLead => 'مزيجك ممتلئ.';

  @override
  String soundscapeMixFullMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'يتّسع لـ$count صوت: أخرج واحدًا من الحلقة لتضيف آخر.',
      many: 'يتّسع لـ$count صوتًا: أخرج واحدًا من الحلقة لتضيف آخر.',
      few: 'يتّسع لـ$count أصوات: أخرج واحدًا من الحلقة لتضيف آخر.',
      two: 'يتّسع لصوتين: أخرج واحدًا من الحلقة لتضيف آخر.',
      one: 'يتّسع لصوت واحد: أخرجه من الحلقة لتضيف آخر.',
      zero: 'يتّسع لـ$count صوت: أخرج واحدًا من الحلقة لتضيف آخر.',
    );
    return '$_temp0';
  }

  @override
  String soundscapeMinutesLeft(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'بقيت $minutes دقيقة',
      many: 'بقيت $minutes دقيقة',
      few: 'بقيت $minutes دقائق',
      two: 'بقيت دقيقتان',
      one: 'بقيت دقيقة',
      zero: 'بقي $minutes د',
    );
    return '$_temp0';
  }

  @override
  String soundscapeControlLine(String title, String left) {
    return '$title · $left';
  }

  @override
  String soundscapeGetting(String title) {
    return 'جارٍ جلب $title';
  }

  @override
  String soundscapePause(String title) {
    return 'إيقاف $title مؤقتًا';
  }

  @override
  String soundscapePlay(String title) {
    return 'تشغيل $title';
  }

  @override
  String get soundscapeCardTitle => 'الأصوات';

  @override
  String soundscapeCardOn(String title, String timer) {
    return 'الأصوات: $title، $timer';
  }

  @override
  String soundscapeCardOffLabel(String title) {
    return 'الأصوات: $title، متوقفة';
  }

  @override
  String get soundscapeCardOff => 'متوقفة';

  @override
  String get soundscapeCardAllNight =>
      'أصواتك تعمل طوال الليل، لذا لن نستمع إلى أصوات الليلة.';

  @override
  String get soundscapePageFailedTitle => 'تعذّر فتح الأصوات';

  @override
  String get soundscapePageFailedMessage => 'أغلق التطبيق وافتحه مجددًا.';

  @override
  String get soundscapePageLabel => 'الأصوات';

  @override
  String get soundscapePlaybackChannel => 'الأصوات';

  @override
  String get soundscapePlaybackTitle => 'أصواتك قيد التشغيل';

  @override
  String get soundscapeSaveMixTitle => 'حفظ المزيج';

  @override
  String get soundscapeSaveMixMessage => 'امنح مزيجك اسمًا.';

  @override
  String get soundscapeRenameMixTitle => 'إعادة تسمية المزيج';

  @override
  String get soundscapeRenameMixMessage => 'امنح هذا المزيج اسمًا جديدًا.';

  @override
  String get soundscapeMixNameLabel => 'الاسم';

  @override
  String get soundscapeMixNameSave => 'حفظ';

  @override
  String get soundscapeMixRename => 'إعادة تسمية';

  @override
  String get soundscapeMixDelete => 'حذف';

  @override
  String get soundscapeMixDeleted => 'حُذف المزيج.';

  @override
  String get soundscapeUndo => 'تراجع';

  @override
  String get soundscapeMixNotDeleted => 'تعذّر حذف المزيج.';

  @override
  String soundscapeMixesFull(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'لديك $count مزيج محفوظ. احذف واحدًا لتحفظ آخر.',
      many: 'لديك $count مزيجًا محفوظًا. احذف واحدًا لتحفظ آخر.',
      few: 'لديك $count مزيجات محفوظة. احذف واحدًا لتحفظ آخر.',
      two: 'لديك مزيجان محفوظان. احذف واحدًا لتحفظ آخر.',
      one: 'لديك مزيج محفوظ واحد. احذفه لتحفظ آخر.',
      zero: 'لديك $count مزيج محفوظ. احذف واحدًا لتحفظ آخر.',
    );
    return '$_temp0';
  }

  @override
  String get soundscapeMixOptionsHint => 'إعادة التسمية أو الحذف';

  @override
  String get subscriptionPlanMonthly => 'شهري';

  @override
  String get subscriptionPlanYearly => 'سنوي';

  @override
  String get subscriptionPlanLifetime => 'مدى الحياة';

  @override
  String subscriptionPerMonth(String price) {
    return '$price/شهر';
  }

  @override
  String subscriptionPerYear(String price) {
    return '$price/سنة';
  }

  @override
  String get subscriptionTitle => 'احصل على GoodNight';

  @override
  String get subscriptionTitleTrial => 'جرّب GoodNight مجانًا';

  @override
  String get subscriptionSubscribe => 'اشترك';

  @override
  String subscriptionTryFor(String price) {
    return 'جرّب مقابل $price';
  }

  @override
  String subscriptionTermsMonthly(String price) {
    return '$price. يتجدّد شهريًا حتى الإلغاء.';
  }

  @override
  String subscriptionTermsYearly(String price) {
    return '$price. يتجدّد سنويًا حتى الإلغاء.';
  }

  @override
  String subscriptionTermsTrialMonthly(String trial, String price) {
    return '$trial مجانًا، ثم $price. يتجدّد شهريًا حتى الإلغاء.';
  }

  @override
  String subscriptionTermsTrialYearly(String trial, String price) {
    return '$trial مجانًا، ثم $price. يتجدّد سنويًا حتى الإلغاء.';
  }

  @override
  String subscriptionDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count يوم',
      many: '$count يومًا',
      few: '$count أيام',
      two: 'يومان',
      one: 'يوم واحد',
      zero: '$count يوم',
    );
    return '$_temp0';
  }

  @override
  String subscriptionWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count أسبوع',
      many: '$count أسبوعًا',
      few: '$count أسابيع',
      two: 'أسبوعان',
      one: 'أسبوع واحد',
      zero: '$count أسبوع',
    );
    return '$_temp0';
  }

  @override
  String subscriptionMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count شهر',
      many: '$count شهرًا',
      few: '$count أشهر',
      two: 'شهران',
      one: 'شهر واحد',
      zero: '$count شهر',
    );
    return '$_temp0';
  }

  @override
  String subscriptionYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count سنة',
      many: '$count سنة',
      few: '$count سنوات',
      two: 'سنتان',
      one: 'سنة واحدة',
      zero: '$count سنة',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTrialChip(String trial) {
    return '$trial مجانًا';
  }

  @override
  String get subscriptionNoTrial => 'بلا تجربة';

  @override
  String get subscriptionToday => 'اليوم';

  @override
  String get subscriptionTodayFree => 'وصول كامل، مجانًا';

  @override
  String subscriptionDay(int day) {
    return 'اليوم $day';
  }

  @override
  String get subscriptionReminderLine => 'نذكّرك قبل انتهائها بيومين';

  @override
  String get subscriptionCheckDate => 'تحقّق من التاريخ في الإعدادات';

  @override
  String subscriptionChargeLine(String price) {
    return 'يبدأ $price، ما لم تُلغِ';
  }

  @override
  String subscriptionTodayPaid(String price) {
    return '$price، وصول كامل';
  }

  @override
  String get subscriptionEveryMonth => 'كل شهر';

  @override
  String get subscriptionEveryYear => 'كل سنة';

  @override
  String subscriptionRenewsLine(String price) {
    return 'يتجدّد $price، حتى تُلغي';
  }

  @override
  String subscriptionNothingBefore(int day) {
    return 'ألغِ في أي وقت. لا رسوم قبل اليوم $day.';
  }

  @override
  String get subscriptionCancelInSettings => 'ألغِ في أي وقت من الإعدادات.';

  @override
  String subscriptionFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'التجربة المجانية لـ$count يوم',
      many: 'التجربة المجانية لـ$count يومًا',
      few: 'التجربة المجانية لـ$count أيام',
      two: 'التجربة المجانية ليومين',
      one: 'التجربة المجانية ليوم واحد',
      zero: 'التجربة المجانية لـ$count يوم',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'التجربة المجانية لـ$count أسبوع',
      many: 'التجربة المجانية لـ$count أسبوعًا',
      few: 'التجربة المجانية لـ$count أسابيع',
      two: 'التجربة المجانية لأسبوعين',
      one: 'التجربة المجانية لأسبوع واحد',
      zero: 'التجربة المجانية لـ$count أسبوع',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'التجربة المجانية لـ$count شهر',
      many: 'التجربة المجانية لـ$count شهرًا',
      few: 'التجربة المجانية لـ$count أشهر',
      two: 'التجربة المجانية لشهرين',
      one: 'التجربة المجانية لشهر واحد',
      zero: 'التجربة المجانية لـ$count شهر',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'التجربة المجانية لـ$count سنة',
      many: 'التجربة المجانية لـ$count سنة',
      few: 'التجربة المجانية لـ$count سنوات',
      two: 'التجربة المجانية لسنتين',
      one: 'التجربة المجانية لسنة واحدة',
      zero: 'التجربة المجانية لـ$count سنة',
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
    return '$trial متاحة مع «$trialPlan». يبدأ «$plan» اليوم بسعر $price.';
  }

  @override
  String subscriptionWinBackElsewhere(
    String trialPlan,
    String length,
    String plan,
    String price,
  ) {
    return '«$trialPlan» يأتي مع $length مجانًا. يبدأ «$plan» اليوم بسعر $price.';
  }

  @override
  String get subscriptionShieldTitle => 'لا رسوم';

  @override
  String subscriptionShieldLine(int day) {
    return 'قبل اليوم $day';
  }

  @override
  String get subscriptionShieldCancelTitle => 'ألغِ';

  @override
  String get subscriptionShieldCancelLine => 'في أي وقت';

  @override
  String subscriptionShieldRemind(int day, String price, int reminder) {
    return 'مجانًا حتى اليوم $day، ثم $price ما لم تُلغِ. نذكّرك في اليوم $reminder.';
  }

  @override
  String subscriptionShieldCheckDate(int day, String price) {
    return 'مجانًا حتى اليوم $day، ثم $price ما لم تُلغِ. تحقّق من التاريخ في الإعدادات.';
  }

  @override
  String subscriptionShieldFree(int day, String price) {
    return 'مجانًا حتى اليوم $day، ثم $price ما لم تُلغِ.';
  }

  @override
  String subscriptionShieldMonthly(String price) {
    return '$price اليوم، ثم كل شهر حتى تُلغي.';
  }

  @override
  String subscriptionShieldYearly(String price) {
    return '$price اليوم، ثم كل سنة حتى تُلغي.';
  }

  @override
  String get subscriptionNothingToRestore => 'لم يُعثر على اشتراك لاستعادته.';

  @override
  String get subscriptionNotEntitled =>
      'تمّت عملية الشراء لكنها غير مفعّلة بعد. جرّب الاستعادة.';

  @override
  String get subscriptionPending =>
      'بانتظار الموافقة. يُفتح GoodNight فور الموافقة.';

  @override
  String get subscriptionOffline => 'أنت غير متصل. اتصل وحاول مرة أخرى.';

  @override
  String get subscriptionStoreUnavailable =>
      'عمليات الشراء غير متاحة على هذا الجهاز.';

  @override
  String get subscriptionPlanUnavailable => 'هذه الخطة غير متاحة حاليًا.';

  @override
  String get subscriptionAlreadyOwned =>
      'لديك هذه الخطة بالفعل. جرّب الاستعادة.';

  @override
  String get subscriptionFailed => 'حدث خطأ ما. حاول مرة أخرى.';

  @override
  String get subscriptionFinishFailed => 'تعذّر الإكمال. حاول مرة أخرى.';

  @override
  String get subscriptionTryAgain => 'إعادة المحاولة';

  @override
  String get subscriptionLastStep => 'الخطوة الأخيرة';

  @override
  String get subscriptionLoadFailedTitle => 'تعذّر تحميل الخطط';

  @override
  String get subscriptionLoadFailedMessage => 'تحقّق من اتصالك وحاول مرة أخرى.';

  @override
  String get subscriptionRestore => 'استعادة';

  @override
  String get subscriptionRestoring => 'جارٍ الاستعادة…';

  @override
  String get subscriptionTerms => 'الشروط';

  @override
  String get subscriptionPrivacy => 'الخصوصية';

  @override
  String get subscriptionReminderChannel => 'تذكير الفترة المجانية';

  @override
  String get subscriptionReminderChannelInfo =>
      'تنبيه قبل يومين من انتهاء فترتك المجانية.';

  @override
  String get subscriptionReminderTitle => 'تنتهي فترتك المجانية بعد يومين';

  @override
  String get subscriptionReminderBody => 'لا رسوم إن ألغيت اليوم.';

  @override
  String subscriptionRowTitle(String plan) {
    return 'GoodNight $plan';
  }

  @override
  String subscriptionEnds(String date) {
    return 'ينتهي $date';
  }

  @override
  String subscriptionFreeUntil(String date) {
    return 'مجانًا حتى $date';
  }

  @override
  String subscriptionFreeUntilThen(String date, String price) {
    return 'مجانًا حتى $date، ثم $price';
  }

  @override
  String subscriptionRenews(String date) {
    return 'يتجدّد $date';
  }

  @override
  String subscriptionRenewsAt(String date, String price) {
    return 'يتجدّد $date بسعر $price';
  }

  @override
  String get subscriptionBillingIssue =>
      'تعذّر على متجرك تحصيل آخر دفعة. حدّثها في «إدارة الاشتراك».';

  @override
  String get subscriptionManageFailed => 'تعذّر فتح اشتراكات متجرك.';

  @override
  String get subscriptionSection => 'الاشتراك';

  @override
  String get subscriptionManage => 'إدارة الاشتراك';

  @override
  String get subscriptionDeleteTitle => 'لديك اشتراك نشط';

  @override
  String get subscriptionDeleteMessage =>
      'حذف حسابك لا يلغي الاشتراك. يواصل متجرك الفوترة حتى تلغيه هناك.';

  @override
  String get subscriptionDeleteContinue => 'متابعة الحذف';

  @override
  String subscriptionStartFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ابدأ $count يوم مجاني',
      many: 'ابدأ $count يومًا مجانيًا',
      few: 'ابدأ $count أيام مجانية',
      two: 'ابدأ يومين مجانيين',
      one: 'ابدأ يومًا مجانيًا',
      zero: 'ابدأ $count يوم مجاني',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ابدأ $count أسبوع مجاني',
      many: 'ابدأ $count أسبوعًا مجانيًا',
      few: 'ابدأ $count أسابيع مجانية',
      two: 'ابدأ أسبوعين مجانيين',
      one: 'ابدأ أسبوعًا مجانيًا',
      zero: 'ابدأ $count أسبوع مجاني',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ابدأ $count شهر مجاني',
      many: 'ابدأ $count شهرًا مجانيًا',
      few: 'ابدأ $count أشهر مجانية',
      two: 'ابدأ شهرين مجانيين',
      one: 'ابدأ شهرًا مجانيًا',
      zero: 'ابدأ $count شهر مجاني',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ابدأ $count سنة مجانية',
      many: 'ابدأ $count سنة مجانية',
      few: 'ابدأ $count سنوات مجانية',
      two: 'ابدأ سنتين مجانيتين',
      one: 'ابدأ سنة مجانية',
      zero: 'ابدأ $count سنة مجانية',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'وصول كامل، مجانًا لـ$count يوم',
      many: 'وصول كامل، مجانًا لـ$count يومًا',
      few: 'وصول كامل، مجانًا لـ$count أيام',
      two: 'وصول كامل، مجانًا ليومين',
      one: 'وصول كامل، مجانًا ليوم',
      zero: 'وصول كامل، مجانًا لـ$count يوم',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'وصول كامل، مجانًا لـ$count أسبوع',
      many: 'وصول كامل، مجانًا لـ$count أسبوعًا',
      few: 'وصول كامل، مجانًا لـ$count أسابيع',
      two: 'وصول كامل، مجانًا لأسبوعين',
      one: 'وصول كامل، مجانًا لأسبوع',
      zero: 'وصول كامل، مجانًا لـ$count أسبوع',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'وصول كامل، مجانًا لـ$count شهر',
      many: 'وصول كامل، مجانًا لـ$count شهرًا',
      few: 'وصول كامل، مجانًا لـ$count أشهر',
      two: 'وصول كامل، مجانًا لشهرين',
      one: 'وصول كامل، مجانًا لشهر',
      zero: 'وصول كامل، مجانًا لـ$count شهر',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'وصول كامل، مجانًا لـ$count سنة',
      many: 'وصول كامل، مجانًا لـ$count سنة',
      few: 'وصول كامل، مجانًا لـ$count سنوات',
      two: 'وصول كامل، مجانًا لسنتين',
      one: 'وصول كامل، مجانًا لسنة',
      zero: 'وصول كامل، مجانًا لـ$count سنة',
    );
    return '$_temp0';
  }

  @override
  String subscriptionWinBackChip(String length) {
    return 'أهلًا بعودتك · $length مجانًا';
  }

  @override
  String subscriptionNothingBeforeDate(String date) {
    return 'ألغِ في أي وقت. لا رسوم قبل $date.';
  }

  @override
  String subscriptionShieldLineDate(String date) {
    return 'قبل $date';
  }

  @override
  String subscriptionShieldRemindDate(
    String date,
    String price,
    String reminder,
  ) {
    return 'مجانًا حتى $date، ثم $price ما لم تُلغِ. نذكّرك في $reminder.';
  }

  @override
  String subscriptionShieldCheckSettingsDate(String date, String price) {
    return 'مجانًا حتى $date، ثم $price ما لم تُلغِ. تحقّق من التاريخ في الإعدادات.';
  }

  @override
  String subscriptionShieldFreeDate(String date, String price) {
    return 'مجانًا حتى $date، ثم $price ما لم تُلغِ.';
  }

  @override
  String sunUpSince(String time) {
    return 'الشمس مشرقة منذ $time.';
  }

  @override
  String sunUpSinceAbout(String time) {
    return 'الشمس مشرقة منذ $time تقريبًا.';
  }

  @override
  String sunSunriseAt(String time) {
    return 'الشروق عند $time.';
  }

  @override
  String sunSunriseAtAbout(String time) {
    return 'الشروق عند $time تقريبًا.';
  }

  @override
  String get sunDaylightNow =>
      'عشر دقائق من ضوء النهار الآن تساعدك على النوم الليلة.';

  @override
  String get sunDaylightSoon =>
      'عشر دقائق من ضوء النهار بعد الشروق بقليل تساعدك على النوم الليلة.';

  @override
  String get sunSection => 'الشمس والسماء';

  @override
  String get sunEstimated => 'أوقات الشمس تقديرية.';

  @override
  String get sunAllowLocationMessage => 'اسمح بالموقع لتعرف شروقك وغروبك.';

  @override
  String get sunAllowLocation => 'السماح بالموقع';

  @override
  String get sunTimes => 'أوقات الشمس';

  @override
  String get sunNotKnownYet => 'غير معروفة بعد';

  @override
  String get sunUpAllDay => 'الشمس مشرقة طوال اليوم';

  @override
  String get sunDownAllDay => 'الشمس غائبة طوال اليوم';

  @override
  String sunAllDayFromTimeZone(String times) {
    return '$times، حسب منطقتك الزمنية';
  }

  @override
  String sunTimesFromTimeZone(String sunrise, String sunset) {
    return 'نحو $sunrise و$sunset، حسب منطقتك الزمنية';
  }

  @override
  String get sunFromLocation => 'حسب موقعك';

  @override
  String sunTimesValue(String sunrise, String sunset) {
    return '$sunrise · $sunset';
  }

  @override
  String get tonightGoodMorning => 'صباح الخير';

  @override
  String get tonightGoodAfternoon => 'طاب نهارك';

  @override
  String get tonightGoodEvening => 'مساء الخير';

  @override
  String get tonightCheckIn => 'كيف نمت؟';

  @override
  String get tonightSeeNight => 'عرض ليلتي';

  @override
  String get tonightStartSleep => 'بدء النوم';

  @override
  String tonightSourceAppleWatch(String source) {
    return 'Apple Watch · عبر $source';
  }

  @override
  String tonightSourceWatch(String source) {
    return 'ساعتك · عبر $source';
  }

  @override
  String get tonightTitle => 'الليلة';

  @override
  String tonightLastNightScore(int score) {
    return 'الليلة الماضية $score';
  }

  @override
  String get tonightAllowMicrophone => 'اسمح بالميكروفون';

  @override
  String tonightNoPhoneWatch(String link) {
    return 'لياليك تأتي من ساعتك. $link للقياس بالهاتف أيضًا.';
  }

  @override
  String tonightNoPhoneJournal(String link) {
    return 'لياليك تأتي من اليوميات. $link للقياس بالهاتف.';
  }

  @override
  String get tonightLastNight => 'الليلة الماضية';

  @override
  String tonightTimeRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get tonightAsleep => 'من النوم';

  @override
  String get tonightInBed => 'في السرير';

  @override
  String get tonightToFallAsleep => 'حتى الغفو';

  @override
  String get tonightEstimated => 'تقدير من الهاتف';

  @override
  String get tonightTargetsSaveFailed => 'تعذّر حفظ أهداف نومك.';

  @override
  String get tonightBedSheetTitle => 'موعد النوم';

  @override
  String tonightBedOutOfRange(String earliest, String latest) {
    return 'يجب أن يكون موعد النوم بين $earliest و$latest.';
  }

  @override
  String get tonightSave => 'حفظ';

  @override
  String get trackedNightWakeUpBy => 'الاستيقاظ بحلول';

  @override
  String trackedNightWakeUpByTime(String time) {
    return 'الاستيقاظ بحلول $time';
  }

  @override
  String get trackedNightAlarmOff => 'متوقف';

  @override
  String get trackedNightAlarmTonight => 'منبّه الليلة';

  @override
  String get trackedNightWindowOff => 'معطّلة';

  @override
  String trackedNightAlarmTooLate(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'يمكنه الرنين بعد $hours ساعة على الأكثر من بدء الليلة.',
      many: 'يمكنه الرنين بعد $hours ساعة على الأكثر من بدء الليلة.',
      few: 'يمكنه الرنين بعد $hours ساعات على الأكثر من بدء الليلة.',
      two: 'يمكنه الرنين بعد ساعتين على الأكثر من بدء الليلة.',
      one: 'يمكنه الرنين بعد ساعة واحدة على الأكثر من بدء الليلة.',
      zero: 'يمكنه الرنين بعد $hours ساعة على الأكثر من بدء الليلة.',
    );
    return '$_temp0';
  }

  @override
  String trackedNightSmartWindow(String from, String wake) {
    return 'بين $from و$wake، في أخفّ لحظاتك.';
  }

  @override
  String get trackedNightAlarmNotificationsOff =>
      'الإشعارات متوقفة: الغفوة والإيقاف داخل التطبيق فقط.';

  @override
  String get trackedNightNoAlarmTonight =>
      'لا منبّه الليلة. أنهِ الليلة بنفسك في الصباح.';

  @override
  String get trackedNightWakeSheetMessage =>
      'الاستيقاظ الذكي قد يرنّ أبكر، ولا يتأخر أبدًا.';

  @override
  String trackedNightWakeTooLate(int hours, String latest) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other:
          'يمكنه الرنين بعد $hours ساعة على الأكثر من بدء الليلة. آخر وقت الآن هو $latest.',
      many:
          'يمكنه الرنين بعد $hours ساعة على الأكثر من بدء الليلة. آخر وقت الآن هو $latest.',
      few:
          'يمكنه الرنين بعد $hours ساعات على الأكثر من بدء الليلة. آخر وقت الآن هو $latest.',
      two:
          'يمكنه الرنين بعد ساعتين على الأكثر من بدء الليلة. آخر وقت الآن هو $latest.',
      one:
          'يمكنه الرنين بعد ساعة واحدة على الأكثر من بدء الليلة. آخر وقت الآن هو $latest.',
      zero:
          'يمكنه الرنين بعد $hours ساعة على الأكثر من بدء الليلة. آخر وقت الآن هو $latest.',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightSave => 'حفظ';

  @override
  String get trackedNightCheckInOpenFailedTitle => 'تعذّر فتح الليلة';

  @override
  String get trackedNightCheckInOpenFailedMessage => 'ارجع وحاول مرة أخرى.';

  @override
  String get trackedNightBack => 'رجوع';

  @override
  String get trackedNightFinishFailed => 'تعذّر إنهاء الليلة. حاول مرة أخرى.';

  @override
  String get trackedNightFinishFailedLater =>
      'تعذّر إنهاء الليلة. حاول مرة أخرى، أو ارجع: ستُنهى عند فتح GoodNight في المرة القادمة.';

  @override
  String get trackedNightBackToTonight => 'العودة إلى «الليلة»';

  @override
  String get trackedNightGoodMorning => 'صباح الخير';

  @override
  String get trackedNightHowDoYouFeel => 'كيف تشعر؟';

  @override
  String trackedNightCheckInNight(String night, String start, String end) {
    return '$night · $start – $end';
  }

  @override
  String get trackedNightNoteLabel => 'ملاحظة';

  @override
  String get trackedNightNoteHint => 'شيء عن الليلة؟ (اختياري)';

  @override
  String get trackedNightSeeMyNight => 'عرض ليلتي';

  @override
  String get trackedNightTagsTonight => 'الليلة';

  @override
  String trackedNightTagsHealthSource(String store) {
    return 'التمارين والخطوات تأتي من $store.';
  }

  @override
  String get trackedNightTagsTitle => 'الوسوم';

  @override
  String get trackedNightTagsEdit => 'تعديل';

  @override
  String get trackedNightTagsNone => 'لا وسوم لهذه الليلة.';

  @override
  String trackedNightWorkoutAt(String time) {
    return 'تمرين $time';
  }

  @override
  String trackedNightWorkoutFrom(String time, String store) {
    return 'تمرين $time جاء من $store.';
  }

  @override
  String get trackedNightDone => 'تم';

  @override
  String get trackedNightDeleteFailed => 'تعذّر حذف الليلة. حاول مرة أخرى.';

  @override
  String get trackedNightAnswerSaveFailed => 'تعذّر حفظ إجابتك. حاول مرة أخرى.';

  @override
  String get trackedNightTagsSaveFailed => 'تعذّر حفظ الوسوم. حاول مرة أخرى.';

  @override
  String get trackedNightGoneTitle => 'هذه الليلة لم تعد موجودة';

  @override
  String get trackedNightGoneMessage => 'ربما حُذفت.';

  @override
  String trackedNightStoppedPartial(String time) {
    return 'توقف عند $time · ليلة جزئية';
  }

  @override
  String get trackedNightWhy => 'لماذا';

  @override
  String get trackedNightSources => 'المصادر';

  @override
  String get trackedNightHowWeMeasure => 'كيف نقيس';

  @override
  String trackedNightInterruptedBanner(String time) {
    return 'توقف GoodNight عند $time، لذا لم يُقَس باقي الليلة. هذا ما التقطه.';
  }

  @override
  String get trackedNightNoMovementTitle => 'لم تُستشعر أي حركة';

  @override
  String get trackedNightNoMovementMessage =>
      'الليلة، ضع الهاتف على المرتبة بجانب وسادتك، ووجهه إلى الأسفل.';

  @override
  String get trackedNightStages => 'المراحل';

  @override
  String trackedNightMeasuredSpan(String start, String end) {
    return 'قيس $start – $end';
  }

  @override
  String trackedNightInBed(String duration) {
    return '$duration في السرير';
  }

  @override
  String get trackedNightFeltAwful => 'كان شعورك سيئًا جدًا';

  @override
  String get trackedNightFeltPoor => 'كان شعورك سيئًا';

  @override
  String get trackedNightFeltOkay => 'كان شعورك مقبولًا';

  @override
  String get trackedNightFeltGood => 'كان شعورك جيدًا';

  @override
  String get trackedNightFeltGreat => 'كان شعورك رائعًا';

  @override
  String get trackedNightDeleteNight => 'حذف الليلة';

  @override
  String trackedNightAsleepUntil(String time) {
    return 'نائم حتى $time';
  }

  @override
  String get trackedNightTimeAsleep => 'مدة النوم';

  @override
  String get trackedNightFellAsleepIn => 'غفوت خلال';

  @override
  String get trackedNightNotRecorded => 'غير مسجّل';

  @override
  String get trackedNightNeverSettled => 'لم تغفُ';

  @override
  String get trackedNightEfficiency => 'الكفاءة';

  @override
  String trackedNightEfficiencyValue(int percent) {
    return '$percent٪';
  }

  @override
  String get trackedNightWokeUp => 'استيقظت';

  @override
  String trackedNightAwakenings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مرة',
      many: '$count مرة',
      few: '$count مرات',
      two: 'مرتين',
      one: 'مرة واحدة',
      zero: '$count مرة',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightLowestHeartRate => 'أدنى معدل لضربات القلب';

  @override
  String trackedNightHeartRateValue(int rate) {
    return '$rate نبضة/د';
  }

  @override
  String get trackedNightHeartRateVariability => 'تقلّب معدل ضربات القلب';

  @override
  String trackedNightHrvValue(int milliseconds) {
    return '$milliseconds مللي ث';
  }

  @override
  String get trackedNightHowWeMeasureMessage => 'مراحل الهاتف تقديرية.';

  @override
  String get trackedNightGotIt => 'فهمت';

  @override
  String get trackedNightMovementTitle => 'الحركة';

  @override
  String get trackedNightMovementBody =>
      'على المرتبة يستشعر الهاتف تقلّبك. الفترات الطويلة من السكون تُحسب نومًا خفيفًا أو عميقًا.';

  @override
  String get trackedNightSoundTitle => 'الصوت';

  @override
  String get trackedNightSoundBody =>
      'يسمع الميكروفون مدى ارتفاع الصوت في الغرفة.';

  @override
  String get trackedNightEstimateTitle => 'تقدير، لا تشخيص';

  @override
  String get trackedNightEstimateBody =>
      'لا يستطيع الهاتف رؤية نوم REM. الساعة المزوّدة بمستشعر نبض تقيس بدقة أكبر.';

  @override
  String trackedNightSourcesMessage(String watch, String store) {
    return 'قاست $watch هذه الليلة. وقرأها GoodNight من $store.';
  }

  @override
  String trackedNightSourcesStages(String watch) {
    return 'من $watch، التي تقيس عبر معدل ضربات قلبك.';
  }

  @override
  String trackedNightSourcesTimesOnly(String watch) {
    return 'أعطت $watch أوقات نومك، بلا مراحل.';
  }

  @override
  String get trackedNightSourcesHeartRateTitle => 'معدل ضربات القلب';

  @override
  String trackedNightSourcesHeartRate(String watch, String store) {
    return 'من $watch، مقروء من $store.';
  }

  @override
  String get trackedNightSourcesSoundsTitle => 'الأصوات';

  @override
  String get trackedNightSourcesSoundsPhone => 'من الهاتف على سريرك.';

  @override
  String get trackedNightSourcesSoundsNone =>
      'ابدأ الليلة من «الليلة» والهاتف على السرير لسماع الشخير والكلام.';

  @override
  String get trackedNightSourcePhoneLowSignal =>
      'الهاتف · أوقات فقط، بلا مراحل';

  @override
  String get trackedNightSourcePhoneTimes => 'الهاتف · أوقات فقط';

  @override
  String get trackedNightSourcePhoneStages => 'الهاتف · مراحل تقديرية';

  @override
  String get trackedNightSourceManual => 'يدوي · أوقات فقط';

  @override
  String trackedNightSourceHealthTimes(String store) {
    return '$store · أوقات فقط';
  }

  @override
  String trackedNightSourceWatch(String watch, String store) {
    return '$watch · عبر $store';
  }

  @override
  String trackedNightSourceWatchTimes(String watch, String store) {
    return '$watch · عبر $store · أوقات فقط';
  }

  @override
  String trackedNightTitle(String weekday) {
    return 'ليلة $weekday';
  }

  @override
  String trackedNightOlderTitle(String weekday, String date) {
    return '$weekday $date';
  }

  @override
  String get trackedNightScorePartial => 'جزئية';

  @override
  String get trackedNightScorePoor => 'ضعيف';

  @override
  String get trackedNightScoreFair => 'مقبول';

  @override
  String get trackedNightScoreGood => 'جيد';

  @override
  String get trackedNightScoreGreat => 'رائع';

  @override
  String get trackedNightScoreTooShort => 'قصيرة جدًا';

  @override
  String get trackedNightMicrophoneDenied =>
      'فعّل الميكروفون في الإعدادات لقياس الليلة.';

  @override
  String get trackedNightAlarmUnsupported =>
      'لا يستطيع هذا الهاتف ضبط المنبّه. أوقفه الليلة.';

  @override
  String get trackedNightStartFailed => 'تعذّر بدء الليلة. حاول مرة أخرى.';

  @override
  String get trackedNightNotificationsOffTitle => 'الإشعارات متوقفة';

  @override
  String get trackedNightNotificationsOffMessage =>
      'سيرنّ المنبّه، لكن هاتفك المقفل لن يعرض الغفوة أو الإيقاف. فعّل الإشعارات لإيقافه من شاشة القفل.';

  @override
  String get trackedNightTurnOn => 'تفعيل';

  @override
  String get trackedNightStartAnyway => 'البدء على أي حال';

  @override
  String get trackedNightSetupTitle => 'قبل أن تنام';

  @override
  String get trackedNightPlacementTitle => 'الهاتف على المرتبة';

  @override
  String get trackedNightPlacementMessage =>
      'بجانب وسادتك، ووجهه إلى الأسفل. يستشعر حركتك ويسمع الغرفة.';

  @override
  String get trackedNightCharging => 'قيد الشحن. أنت جاهز لليلة.';

  @override
  String get trackedNightPlugInTitle => 'صِل الشاحن';

  @override
  String get trackedNightPlugInMessage =>
      'القياس طوال الليل يستهلك الكثير من البطارية.';

  @override
  String get trackedNightStart => 'بدء';

  @override
  String get trackedNightShortTitle => 'ليلة قصيرة';

  @override
  String trackedNightShortMessage(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes دقيقة مدة قصيرة جدًا لقياس ليلة. هل تريد تجاهلها؟',
      many: '$minutes دقيقة مدة قصيرة جدًا لقياس ليلة. هل تريد تجاهلها؟',
      few: '$minutes دقائق مدة قصيرة جدًا لقياس ليلة. هل تريد تجاهلها؟',
      two: 'دقيقتان مدة قصيرة جدًا لقياس ليلة. هل تريد تجاهلها؟',
      one: 'دقيقة واحدة مدة قصيرة جدًا لقياس ليلة. هل تريد تجاهلها؟',
      zero: '$minutes دقيقة مدة قصيرة جدًا لقياس ليلة. هل تريد تجاهلها؟',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightDiscard => 'تجاهل';

  @override
  String get trackedNightKeepIt => 'الإبقاء عليها';

  @override
  String get trackedNightDiscardFailed => 'تعذّر تجاهل الليلة.';

  @override
  String trackedNightNotKept(String day) {
    return 'لم تُحفظ: لديك ليلة بالفعل في $day';
  }

  @override
  String get trackedNightNoAlarm => 'بلا منبّه';

  @override
  String trackedNightSmartFrom(String time) {
    return 'ذكي من $time';
  }

  @override
  String trackedNightRingsAgainAt(String time) {
    return 'يرنّ مجددًا $time';
  }

  @override
  String trackedNightWakeUpByRangAt(String wake, String rang) {
    return 'الاستيقاظ بحلول $wake · رنّ $rang';
  }

  @override
  String trackedNightRangAt(String time) {
    return 'رنّ $time';
  }

  @override
  String get trackedNightSnoozed => 'مؤجَّل';

  @override
  String trackedNightSnooze(String duration) {
    return 'غفوة $duration';
  }

  @override
  String get trackedNightNoSnoozesLeft => 'لم تبقَ غفوات';

  @override
  String get trackedNightHoldToStop => 'اضغط مطولًا للإيقاف';
}
