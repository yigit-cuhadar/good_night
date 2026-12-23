// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class AppLocalizationsTh extends AppLocalizations {
  AppLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get accountDeleteRemovesData => 'ข้อมูลของคุณในแอป';

  @override
  String accountDeleteRemovesSignIn(String email) {
    return 'ข้อมูลการลงชื่อเข้าใช้ ($email)';
  }

  @override
  String get accountDeleteSubscriptionNote =>
      'การลบนี้ไม่ได้ยกเลิกการสมัครสมาชิก: สโตร์แอปจะยังเรียกเก็บเงินจนกว่าคุณจะยกเลิกที่นั่น';

  @override
  String get accountDeleteTitle => 'ลบบัญชี';

  @override
  String get accountDeleteGuestTitle => 'ลบข้อมูลของฉัน';

  @override
  String get accountDeleteIntro =>
      'การดำเนินการนี้จะลบออกจากเซิร์ฟเวอร์ของเราอย่างถาวรทันที:';

  @override
  String get accountDeleteAfter => 'คุณจะออกจากระบบ และย้อนกลับไม่ได้';

  @override
  String get accountDeleteAlmostDone =>
      'ใกล้เสร็จแล้ว: ข้อมูลของคุณถูกลบแล้ว แต่ข้อมูลการลงชื่อเข้าใช้ยังไม่ถูกลบ ลองอีกครั้งเพื่อให้เสร็จ';

  @override
  String get accountDeleteFinish => 'ลองอีกครั้ง';

  @override
  String get accountDeleteConfirmTitle => 'ลบทั้งหมดไหม';

  @override
  String get accountDeleteConfirmBody => 'ข้อมูลของคุณจะหายไปอย่างถาวร';

  @override
  String get accountDeleteConfirmAppleBody =>
      'ข้อมูลของคุณจะหายไปอย่างถาวร ลงชื่อเข้าใช้ด้วย Apple เพื่อยืนยัน';

  @override
  String get accountDeleteConfirm => 'ลบ';

  @override
  String get accountDeleteSignInTitle => 'ยืนยันว่าเป็นคุณ';

  @override
  String get accountDeletePasswordBody => 'ป้อนรหัสผ่านเพื่อลบบัญชี';

  @override
  String get accountDeleteSignInBody => 'ลงชื่อเข้าใช้อีกครั้งเพื่อลบบัญชี';

  @override
  String get accountDeleteSignInGoogleBody =>
      'ลงชื่อเข้าใช้ด้วย Google อีกครั้งเพื่อลบบัญชี';

  @override
  String get accountDeleteSignInAppleBody =>
      'ลงชื่อเข้าใช้ด้วย Apple อีกครั้งเพื่อลบบัญชี';

  @override
  String get accountDeleteSignInOr => 'หรือ';

  @override
  String get accountDeleteUnavailable =>
      'ยังลบบัญชีไม่ได้ จึงยังไม่มีอะไรถูกลบ';

  @override
  String get accountDeleteOffline =>
      'คุณออฟไลน์อยู่ จึงยังไม่มีอะไรถูกลบ เชื่อมต่ออินเทอร์เน็ตแล้วลองอีกครั้ง';

  @override
  String get accountDeletePasswordWrong => 'รหัสผ่านไม่ถูกต้อง';

  @override
  String get accountDeleteOtherAccount =>
      'นี่เป็นบัญชีอื่น ลงชื่อเข้าใช้ด้วยบัญชีที่คุณใช้ที่นี่';

  @override
  String get accountDeleteTooManyRequests =>
      'ลองหลายครั้งเกินไป ลองใหม่ภายหลัง';

  @override
  String get accountDeleteFailed => 'ลบข้อมูลไม่ได้ ลองอีกครั้ง';

  @override
  String get accountPrivacyTitle => 'ความเป็นส่วนตัว';

  @override
  String get accountPrivacyShareUsage => 'แชร์ข้อมูลการใช้งาน';

  @override
  String get accountPrivacyShareUsageInfo =>
      'การใช้งาน รายงานข้อขัดข้อง และผลของแต่ละคืน';

  @override
  String get accountPrivacyPolicy => 'นโยบายความเป็นส่วนตัว';

  @override
  String get accountPrivacySaveFailed => 'บันทึกตัวเลือกไม่ได้ ลองอีกครั้ง';

  @override
  String get accountDeleteAlmostDoneTitle => 'ใกล้เสร็จแล้ว';

  @override
  String get accountDeleteAlmostDoneBody =>
      'ข้อมูลของคุณถูกลบแล้ว แต่ข้อมูลการลงชื่อเข้าใช้ยังไม่ถูกลบ ลองอีกครั้งเพื่อให้เสร็จ';

  @override
  String get accountKeepNightsTitle => 'เก็บคืนของคุณไว้';

  @override
  String get accountKeepNightsMessage =>
      'บัญชีจะเก็บคืนของคุณไว้หากคุณเปลี่ยนโทรศัพท์';

  @override
  String get accountDeletedTitle => 'ลบบัญชีแล้ว';

  @override
  String get accountDeletedMessage =>
      'คืนของคุณถูกลบออกจากโทรศัพท์เครื่องนี้และเซิร์ฟเวอร์ของเราแล้ว';

  @override
  String get accountDeletedStartAgain => 'เริ่มใหม่';

  @override
  String get accountSettingsTitle => 'การตั้งค่า';

  @override
  String get accountSettingsAccount => 'บัญชี';

  @override
  String get accountSettingsHelp => 'ความช่วยเหลือ';

  @override
  String get accountSettingsHelpFeedback => 'ความช่วยเหลือและคำติชม';

  @override
  String get accountSettingsDataPrivacy => 'ข้อมูลและความเป็นส่วนตัว';

  @override
  String get accountCreate => 'สร้างบัญชี';

  @override
  String get accountCreateInfo => 'เก็บคืนของคุณไว้เมื่อเปลี่ยนโทรศัพท์';

  @override
  String get accountSignIn => 'ลงชื่อเข้าใช้';

  @override
  String get accountSignedIn => 'ลงชื่อเข้าใช้แล้ว';

  @override
  String get accountSignOut => 'ออกจากระบบ';

  @override
  String get accountMethodEmail => 'อีเมล';

  @override
  String get accountShareAnalytics => 'แชร์การวิเคราะห์การใช้งาน';

  @override
  String get accountShareAnalyticsInfoAppleHealth =>
      'ไม่มีค่าจาก Apple Health หรือไฟล์บันทึกเสียงเด็ดขาด';

  @override
  String get accountShareAnalyticsInfoHealthConnect =>
      'ไม่มีค่าจาก Health Connect หรือไฟล์บันทึกเสียงเด็ดขาด';

  @override
  String get alarmNotificationTitle => 'อรุณสวัสดิ์';

  @override
  String get alarmNotificationSnooze => 'เลื่อนปลุก';

  @override
  String get alarmNotificationStop => 'หยุด';

  @override
  String get alarmChannel => 'นาฬิกาปลุก';

  @override
  String get alarmSettingsUnreadable =>
      'อ่านการตั้งค่านาฬิกาปลุกไม่ได้ กำลังแสดงค่าเริ่มต้น';

  @override
  String get alarmSettingsNotSaved => 'บันทึกการตั้งค่านาฬิกาปลุกไม่ได้';

  @override
  String get alarmSection => 'นาฬิกาปลุก';

  @override
  String get alarmNotificationsOffLead => 'การแจ้งเตือนปิดอยู่:';

  @override
  String get alarmNotificationsOffMessage =>
      'เลื่อนปลุกและหยุดได้ในแอปเท่านั้น';

  @override
  String get alarmTurnOn => 'เปิด';

  @override
  String get alarmSmartWindow => 'ช่วงปลุกอัจฉริยะ';

  @override
  String get alarmSmartWindowOff => 'ปลุกตรงเวลาตื่น';

  @override
  String get alarmSmartWindowOn => 'จุดเริ่มของการเตรียมคืน';

  @override
  String get alarmSmartWindowMessage => 'การเตรียมคืนเริ่มที่นี่ทุกคืน';

  @override
  String get alarmSnooze => 'เลื่อนปลุก';

  @override
  String get alarmSnoozeMessage => 'นานเท่าไรก่อนจะปลุกอีกครั้ง';

  @override
  String get alarmSnoozeLimit => 'จำนวนครั้งเลื่อนปลุก';

  @override
  String get alarmSnoozeLimitMessage =>
      'หลังเลื่อนปลุกครั้งสุดท้าย นาฬิกาปลุกจะมีแค่ปุ่มหยุด';

  @override
  String get alarmOff => 'ปิด';

  @override
  String get alarmNoLimit => 'ไม่จำกัด';

  @override
  String alarmSnoozes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ครั้ง',
    );
    return '$_temp0';
  }

  @override
  String get announcementsChannelName => 'ข่าวจาก GoodNight';

  @override
  String get announcementsChannelDescription => 'เสียงใหม่ ฟีเจอร์ และเคล็ดลับ';

  @override
  String get appTitle => 'GoodNight';

  @override
  String get appStartFailedTitle => 'เริ่มแอปไม่ได้';

  @override
  String get appStartFailedMessage => 'ตรวจสอบการเชื่อมต่อแล้วลองอีกครั้ง';

  @override
  String get appTryAgain => 'ลองอีกครั้ง';

  @override
  String get authSignIn => 'ลงชื่อเข้าใช้';

  @override
  String get authSignUp => 'สร้างบัญชี';

  @override
  String get authSignInWithEmail => 'ลงชื่อเข้าใช้ด้วยอีเมล';

  @override
  String get authEmail => 'อีเมล';

  @override
  String get authPassword => 'รหัสผ่าน';

  @override
  String get authForgotPassword => 'ลืมรหัสผ่าน';

  @override
  String get authSwitchToSignUp => 'ยังไม่มีบัญชี สร้างบัญชี';

  @override
  String get authSwitchToSignIn => 'มีบัญชีอยู่แล้ว ลงชื่อเข้าใช้';

  @override
  String get authContinueWithGoogle => 'ดำเนินการต่อด้วย Google';

  @override
  String get authContinueWithApple => 'ดำเนินการต่อด้วย Apple';

  @override
  String get authUseEmail => 'ใช้อีเมลแทน';

  @override
  String get authOtherOptions => 'ตัวเลือกอื่น';

  @override
  String get authContinueAsGuest => 'ใช้ต่อในฐานะผู้เยี่ยมชม';

  @override
  String get authSigningIn => 'กำลังลงชื่อเข้าใช้…';

  @override
  String authTerms(String terms, String privacy) {
    return 'เมื่อดำเนินการต่อ คุณยอมรับ$termsและ$privacy';
  }

  @override
  String get authTermsLink => 'ข้อกำหนด';

  @override
  String get authPrivacyLink => 'นโยบายความเป็นส่วนตัว';

  @override
  String get authInvalidEmail => 'ป้อนอีเมลที่ถูกต้อง';

  @override
  String get authShortPassword => 'ใช้อย่างน้อย 6 ตัวอักษร';

  @override
  String get authResetSent => 'ส่งอีเมลรีเซ็ตรหัสผ่านแล้ว';

  @override
  String get authSignInFailed => 'ลงชื่อเข้าใช้ไม่สำเร็จ ลองอีกครั้ง';

  @override
  String get authLinkFailed => 'ลงชื่อเข้าใช้ไม่ได้ ลองอีกครั้ง';

  @override
  String get authNotNow => 'ไว้ทีหลัง';

  @override
  String get authReplaceGuestTitle => 'ใช้บัญชีที่มีอยู่ไหม';

  @override
  String get authReplaceGuestBody =>
      'คืนบนโทรศัพท์เครื่องนี้ยังอยู่ จากนี้จะใช้การตั้งค่าของบัญชีนั้น';

  @override
  String get authReplaceGuestConfirm => 'ใช้บัญชีที่มีอยู่';

  @override
  String get authVerifyEmailTitle => 'ตรวจสอบอีเมล';

  @override
  String get authVerifyEmailBody =>
      'แตะลิงก์ที่เราส่งไปเพื่อสร้างบัญชีให้เสร็จ เราจะไปต่อทันทีที่ยืนยันแล้ว';

  @override
  String get authSentTo => 'ส่งไปที่';

  @override
  String get authWaitingForVerification => 'กำลังรอการยืนยัน…';

  @override
  String get authResendEmail => 'ส่งอีเมลอีกครั้ง';

  @override
  String authResendIn(String seconds) {
    return 'ส่งอีกครั้งใน $seconds วิ';
  }

  @override
  String get authEmailSent => 'ส่งอีเมลแล้ว';

  @override
  String get authUseAnotherAccount => 'ใช้อีเมลอื่น';

  @override
  String get authChangeEmailTitle => 'เปลี่ยนอีเมล';

  @override
  String get authChangeEmailBody =>
      'เราจะส่งลิงก์ใหม่ ข้อมูลของคุณยังอยู่กับบัญชีนี้';

  @override
  String get authNewEmail => 'อีเมลใหม่';

  @override
  String get authSendLink => 'ส่งลิงก์';

  @override
  String get authSignOutInstead => 'ออกจากระบบแทน';

  @override
  String get authVerificationFailed => 'เกิดข้อผิดพลาด ลองอีกครั้ง';

  @override
  String get authTooManyEmails => 'รอสักครู่ก่อนส่งอีเมลอีกฉบับ';

  @override
  String get authErrorWrongCredentials => 'อีเมลหรือรหัสผ่านไม่ถูกต้อง';

  @override
  String get authErrorEmailInUse => 'อีเมลนี้ลงทะเบียนแล้ว';

  @override
  String get authErrorWeakPassword => 'รหัสผ่านคาดเดาง่ายเกินไป';

  @override
  String get authErrorInvalidEmail => 'ที่อยู่อีเมลไม่ถูกต้อง';

  @override
  String get authErrorRecentLogin => 'ลงชื่อเข้าใช้อีกครั้งเพื่อดำเนินการต่อ';

  @override
  String get authErrorSignIn => 'ลงชื่อเข้าใช้ไม่ได้ ลองอีกครั้ง';

  @override
  String get authErrorGeneric => 'เกิดข้อผิดพลาด ลองอีกครั้ง';

  @override
  String get authSignInWithApple => 'ลงชื่อเข้าใช้ด้วย Apple';

  @override
  String get authEmailHint => 'you@example.com';

  @override
  String get authPasswordHint => 'อย่างน้อย 6 ตัวอักษร';

  @override
  String get authOrWithEmail => 'หรือใช้อีเมล';

  @override
  String get backupNotYet => 'ยังไม่ได้สำรองข้อมูล';

  @override
  String get backupJustNow => 'สำรองแล้ว · เมื่อสักครู่';

  @override
  String backupMinutesAgo(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'สำรองแล้ว · $minutes นาทีที่แล้ว',
    );
    return '$_temp0';
  }

  @override
  String backupHoursAgo(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'สำรองแล้ว · $hours ชม. ที่แล้ว',
    );
    return '$_temp0';
  }

  @override
  String get backupYesterday => 'สำรองแล้ว · เมื่อวาน';

  @override
  String backupDaysAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'สำรองแล้ว · $days วันที่แล้ว',
    );
    return '$_temp0';
  }

  @override
  String get backupExport => 'ส่งออกคืนของฉัน';

  @override
  String get backupExportInfo => 'สรุปของทุกคืน เป็น CSV และ JSON';

  @override
  String get backupDeleteAll => 'ลบทุกคืน';

  @override
  String get backupDeleteAllTitle => 'ลบทุกคืนไหม';

  @override
  String get backupDeleteAllMessage =>
      'ทุกคืน คลิป และบันทึกจะถูกลบ ทั้งบนโทรศัพท์เครื่องนี้และเซิร์ฟเวอร์ของเรา บัญชีและการตั้งค่ายังอยู่';

  @override
  String get backupDeleteAllFailed => 'ลบทุกคืนไม่ได้ ลองอีกครั้ง';

  @override
  String get backupExportFailed => 'ส่งออกคืนของคุณไม่ได้ ลองอีกครั้ง';

  @override
  String get backupDeletedAll => 'ลบทุกคืนแล้ว';

  @override
  String get captureNotificationChannel => 'คืน';

  @override
  String get captureNotificationTitle => 'กำลังติดตามคืนของคุณ';

  @override
  String get captureMicrophoneOff => 'ไมโครโฟนปิดอยู่';

  @override
  String get captureMicrophoneOffMessage => 'หากไม่มีไมโครโฟนจะวัดคืนไม่ได้';

  @override
  String get captureAllowMicrophone => 'อนุญาตไมโครโฟน';

  @override
  String get commonCancel => 'ยกเลิก';

  @override
  String get commonRetry => 'ลองใหม่';

  @override
  String get coreStageAwake => 'ตื่น';

  @override
  String get coreStageRem => 'REM';

  @override
  String get coreStageLight => 'หลับตื้น';

  @override
  String get coreStageDeep => 'หลับลึก';

  @override
  String coreStageDuration(String stage, String duration) {
    return '$stage $duration';
  }

  @override
  String coreStagesLabel(String summary) {
    return 'ระยะการนอน: $summary';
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
  String get coreSoundSnoring => 'กรน';

  @override
  String get coreSoundCough => 'ไอ';

  @override
  String get coreSoundTalking => 'ละเมอพูด';

  @override
  String get coreSoundNoise => 'เสียงดัง';

  @override
  String coreSoundHeard(String sound) {
    return '$sound ได้ยินแล้ว';
  }

  @override
  String get coreBed => 'เข้านอน';

  @override
  String get coreWake => 'ตื่น';

  @override
  String coreNightTime(String name, String time) {
    return '$name $time';
  }

  @override
  String coreNightTimeNote(String name, String time, String note) {
    return '$name $time, $note';
  }

  @override
  String get coreHoldLabel => 'กดค้างเพื่อจบคืน';

  @override
  String get coreHoldHint => 'กดค้างเพื่อจบ';

  @override
  String get coreHoldDone => 'อรุณสวัสดิ์';

  @override
  String get coreHoldKeep => 'กดค้างต่อไป…';

  @override
  String get coreClipDelete => 'ลบ';

  @override
  String coreClipPlayed(String position, String length) {
    return 'เล่นแล้ว $position จาก $length';
  }

  @override
  String get coreClipPrevious => 'คลิปก่อนหน้า';

  @override
  String get coreClipNext => 'คลิปถัดไป';

  @override
  String get corePause => 'หยุดชั่วคราว';

  @override
  String get corePlay => 'เล่น';

  @override
  String get coreClose => 'ปิด';

  @override
  String get coreBack => 'กลับ';

  @override
  String get coreSettings => 'การตั้งค่า';

  @override
  String get coreTurnOn => 'เปิด';

  @override
  String get corePlacementLabel => 'โทรศัพท์คว่ำหน้าบนที่นอน ข้างหมอน';

  @override
  String get coreTabTonight => 'คืนนี้';

  @override
  String get coreTabJournal => 'สมุดบันทึก';

  @override
  String get coreTabInsights => 'วิเคราะห์';

  @override
  String get coreTabSounds => 'เสียง';

  @override
  String get coreScoreNone => 'ไม่มีคะแนน';

  @override
  String coreScoreNoneReason(String reason) {
    return 'ไม่มีคะแนน $reason';
  }

  @override
  String coreScore(int score) {
    return 'คะแนน $score';
  }

  @override
  String coreScoreWord(int score, String word) {
    return 'คะแนน $score, $word';
  }

  @override
  String get coreSounds => 'เสียง';

  @override
  String get coreSoundsNone => 'เสียง: ไม่มี';

  @override
  String coreSoundsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'เสียง: $count ตลอดคืน',
    );
    return '$_temp0';
  }

  @override
  String get corePlayMusic => 'เล่นเพลง';

  @override
  String get coreMuteMusic => 'ปิดเสียงเพลง';

  @override
  String coreProgressSteps(int done, int steps) {
    return '$done จาก $steps';
  }

  @override
  String get coreMetricNoValue => 'ไม่มีค่า';

  @override
  String get coreMetricBetter => 'ดีขึ้น';

  @override
  String get coreMetricWorse => 'แย่ลง';

  @override
  String get coreHours => 'ชั่วโมง';

  @override
  String get coreMinutes => 'นาที';

  @override
  String get coreHoursUnit => 'ชม.';

  @override
  String get coreMinutesUnit => 'นาที';

  @override
  String get coreAmPm => 'ก่อนเที่ยงหรือหลังเที่ยง';

  @override
  String get coreMoodAwful => 'แย่มาก';

  @override
  String get coreMoodPoor => 'ไม่ดี';

  @override
  String get coreMoodOkay => 'พอใช้';

  @override
  String get coreMoodGood => 'ดี';

  @override
  String get coreMoodGreat => 'ดีมาก';

  @override
  String get coreMoodLabel => 'คุณรู้สึกอย่างไร';

  @override
  String coreTimeRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get coreDeleteNightTitle => 'ลบคืนนี้ไหม';

  @override
  String coreDeleteNightMessage(String day, String times) {
    return '$day, $times กู้คืนไม่ได้';
  }

  @override
  String get coreDeleteNight => 'ลบคืน';

  @override
  String get coreKeepIt => 'เก็บไว้';

  @override
  String coreSunsetAt(String time) {
    return 'อาทิตย์ตก $time';
  }

  @override
  String coreSunriseAt(String time) {
    return 'อาทิตย์ขึ้น $time';
  }

  @override
  String coreBpm(int bpm) {
    return '$bpm ครั้ง/นาที';
  }

  @override
  String get coreSunset => 'พระอาทิตย์ตก';

  @override
  String get coreSunrise => 'พระอาทิตย์ขึ้น';

  @override
  String coreSunsetTime(String time) {
    return 'พระอาทิตย์ตก $time';
  }

  @override
  String coreSunriseTime(String time) {
    return 'พระอาทิตย์ขึ้น $time';
  }

  @override
  String get corePuffIdle => 'Puff กำลังพัก';

  @override
  String get corePuffSleepy => 'Puff ง่วงนอน';

  @override
  String get corePuffAsleep => 'Puff หลับอยู่';

  @override
  String get corePuffWaking => 'Puff กำลังตื่น';

  @override
  String get corePuffHappy => 'Puff มีความสุข';

  @override
  String get corePuffConcerned => 'Puff เป็นห่วง';

  @override
  String get corePuffCelebrating => 'Puff กำลังฉลอง';

  @override
  String get coreSleepWaveWaves => 'การนอนมาเป็นคลื่น ราวทุก 90 นาที';

  @override
  String get coreSleepWaveLightDeep => 'ตื้น แล้วลึก แล้วกลับมาตื้น';

  @override
  String get coreSleepWaveHeavy =>
      'การตื่นจากหลับลึกคือสิ่งที่ทำให้รู้สึกหนักหัว';

  @override
  String coreSleepWaveWakeUpBy(String time) {
    return 'คุณตื่นก่อน $time คืนยังดำเนินต่อไป';
  }

  @override
  String coreSleepWaveValley(String time) {
    return 'นาฬิกาปลุกธรรมดาตอน $time จะปลุกตอนหลับลึก';
  }

  @override
  String coreSleepWaveWaits(String time) {
    return 'ตั้งแต่ $time จะรอจังหวะที่คุณหลับตื้นที่สุด';
  }

  @override
  String get coreSleepWaveEarly =>
      'เร็วขึ้นนิด ตอนหลับตื้น: เช้าที่ดีกว่า ไม่ใช่การนอนที่เสียไป';

  @override
  String get coreSleepWaveWhatIf => 'ถ้าหาก';

  @override
  String coreSleepWavePlain(String time) {
    return 'ปลุกธรรมดาตอน $time: งัวเงีย';
  }

  @override
  String get coreSleepWavePlainAlarm => 'นาฬิกาปลุกธรรมดา';

  @override
  String coreSleepWaveWakeBy(String time) {
    return 'ตื่นก่อน $time';
  }

  @override
  String get coreSleepWaveLight => 'ตื้น';

  @override
  String get coreSleepWaveDeep => 'ลึก';

  @override
  String get coreSleepWaveCycle => 'ราว 90 นาที';

  @override
  String get coreTourPhoneRests => 'โทรศัพท์วางอยู่บนที่นอน ข้างหมอนของคุณ';

  @override
  String get coreTourFeelsBreathing =>
      'มันรับรู้ลมหายใจที่สม่ำเสมอและการขยับเล็กๆ ของคุณ';

  @override
  String get coreTourBecomeStages => 'แล้วกลายเป็นระยะการนอน: ตื้น ลึก ตื่น';

  @override
  String get coreTourMicrophone => 'ไมโครโฟนก็ฟังเสียงตลอดคืนด้วย';

  @override
  String get coreTourSoundsKinds => 'เสียงกรน เสียงไอ คำละเมอสองสามคำ';

  @override
  String get coreTourEachLands => 'แต่ละเสียงปรากฏบนคืนของคุณ ตรงเวลาที่เกิด';

  @override
  String get coreTourBreathing => 'ลมหายใจ การขยับ';

  @override
  String get coreTourStages => 'ระยะการนอน';

  @override
  String get coreTapToSkip => 'แตะเพื่อข้าม';

  @override
  String get coreTourNightTitle => 'คืนวันศุกร์';

  @override
  String get coreTourScoreWord => 'ดี';

  @override
  String get coreTourSource => 'โทรศัพท์ · ระยะการนอนโดยประมาณ';

  @override
  String get coreTourHowWeMeasure => 'วิธีที่เราวัด';

  @override
  String coreTourInBed(String duration) {
    return 'อยู่บนเตียง $duration';
  }

  @override
  String coreClips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count คลิป',
    );
    return '$_temp0';
  }

  @override
  String get coreTourTimeAsleep => 'เวลาที่หลับ';

  @override
  String get coreTourFellAsleepIn => 'เวลาก่อนหลับ';

  @override
  String get coreTourEfficiency => 'ประสิทธิภาพ';

  @override
  String get coreTourWokeUp => 'ตื่นกลางดึก';

  @override
  String coreTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ครั้ง',
    );
    return '$_temp0';
  }

  @override
  String get coreSkip => 'ข้าม';

  @override
  String get coreAllSounds => 'เสียงทั้งหมด';

  @override
  String get coreOrbCloseLevel => 'ปิดระดับเสียง';

  @override
  String get coreOrbSetLevel => 'ปรับระดับเสียง';

  @override
  String coreOrbDownloading(String name) {
    return '$name กำลังดาวน์โหลด';
  }

  @override
  String coreOrbInMix(String name) {
    return '$name อยู่ในมิกซ์ของคุณ';
  }

  @override
  String coreOrbNotInMix(String name) {
    return '$name ไม่อยู่ในมิกซ์ของคุณ';
  }

  @override
  String coreOrbVolume(String name) {
    return 'ระดับเสียง $name';
  }

  @override
  String get coreHowOften => 'ความถี่';

  @override
  String coreHowOftenOf(int n, int count) {
    return 'ความถี่ $n จาก $count';
  }

  @override
  String get feedbackTitle => 'ความช่วยเหลือและคำติชม';

  @override
  String get feedbackMessage => 'ข้อความ';

  @override
  String get feedbackMessageHint =>
      'เล่าให้เราฟังว่าเกิดอะไรขึ้น หรือคุณอยากได้อะไร…';

  @override
  String get feedbackEmail => 'อีเมลสำหรับการตอบกลับ';

  @override
  String get feedbackNote =>
      'เราแนบเวอร์ชันแอป อุปกรณ์ และ ID บัญชีไปด้วย เพื่อช่วยได้เร็วขึ้น';

  @override
  String get feedbackSend => 'ส่ง';

  @override
  String get feedbackSent => 'ขอบคุณ ข้อความของคุณกำลังส่งไป';

  @override
  String get feedbackFailed => 'ส่งข้อความไม่ได้ ลองอีกครั้ง';

  @override
  String get feedbackOffline => 'ไม่มีการเชื่อมต่ออินเทอร์เน็ต';

  @override
  String get feedbackEmptyMessage => 'เขียนข้อความก่อน';

  @override
  String get feedbackBadEmail => 'ป้อนอีเมลที่ถูกต้อง หรือเว้นว่างไว้';

  @override
  String get feedbackEmailHint => 'you@example.com';

  @override
  String formatMinutes(int minutes) {
    return '$minutes นาที';
  }

  @override
  String formatHours(int hours) {
    return '$hours ชม.';
  }

  @override
  String formatHoursMinutes(int hours, int minutes) {
    return '$hours ชม. $minutes นาที';
  }

  @override
  String get gateUpdateRequiredTitle => 'ถึงเวลาอัปเดต';

  @override
  String get gateUpdateRequiredMessage =>
      'GoodNight เวอร์ชันนี้ไม่รองรับแล้ว อัปเดตเพื่อติดตามคืนของคุณต่อ';

  @override
  String get gateUpdate => 'อัปเดต';

  @override
  String get gateMaintenanceTitle => 'ปิดปรับปรุงชั่วคราว';

  @override
  String get gateMaintenanceMessage =>
      'เรากำลังปรับปรุงบางอย่าง ลองอีกครั้งในอีกสักครู่';

  @override
  String get gateTryAgain => 'ลองอีกครั้ง';

  @override
  String get gateChecking => 'กำลังตรวจสอบ';

  @override
  String get gateUpdateAvailableTitle => 'มีเวอร์ชันใหม่แล้ว';

  @override
  String get gateUpdateAvailableMessage =>
      'อัปเดต GoodNight เพื่อรับการแก้ไขและการปรับปรุงล่าสุด';

  @override
  String get gateLater => 'ภายหลัง';

  @override
  String get hapticsNotSaved => 'บันทึกการสั่นตอบสนองไม่ได้';

  @override
  String get hapticsTitle => 'การสั่นตอบสนอง';

  @override
  String get hapticsSubtitle => 'สั่นเบาๆ ในจังหวะสำคัญ';

  @override
  String healthNotReached(String source) {
    return 'เชื่อมต่อ $source ไม่ได้';
  }

  @override
  String get healthRowSubtitle => 'คืนจากนาฬิกาของคุณ';

  @override
  String get healthNotInstalled => 'ไม่ได้ติดตั้ง';

  @override
  String get healthOff => 'ปิด';

  @override
  String get healthNoData => 'ยังไม่มีข้อมูล';

  @override
  String get healthReading => 'กำลังอ่าน';

  @override
  String get healthOpenHealthApp => 'เปิดแอปสุขภาพ';

  @override
  String get healthOpenHealthConnect => 'เปิด Health Connect';

  @override
  String get healthReadsSleep => 'การนอนและระยะการนอน';

  @override
  String get healthReadsHeart => 'อัตราการเต้นของหัวใจและ HRV';

  @override
  String get healthReadsBreathing => 'อัตราการหายใจและออกซิเจนในเลือด';

  @override
  String get healthReadsTemperature => 'อุณหภูมิข้อมือ';

  @override
  String get healthReadsActivity => 'จำนวนก้าวและการออกกำลังกาย';

  @override
  String get healthOnlyReadsHealth =>
      'GoodNight อ่านอย่างเดียว ไม่เขียนลงในสุขภาพเลย';

  @override
  String get healthOnlyReadsHealthConnect =>
      'GoodNight อ่านอย่างเดียว ไม่เขียนลงใน Health Connect เลย';

  @override
  String get healthConnectNotInstalled =>
      'โทรศัพท์เครื่องนี้ยังไม่มี Health Connect';

  @override
  String get healthGetHealthConnect => 'ติดตั้ง Health Connect';

  @override
  String get healthNothingFromHealth => 'ยังไม่มีอะไรมาจากสุขภาพ';

  @override
  String get healthNothingFromHealthConnect =>
      'ยังไม่มีอะไรมาจาก Health Connect';

  @override
  String get healthNoDataIos =>
      'iOS ไม่บอกแอปว่าคุณอนุญาตอะไรไว้ หากคุณอนุญาตการนอนแล้ว คืนถัดไปจากนาฬิกาจะแสดงที่นี่ในตอนเช้า หากไม่มีอะไรมา ให้เปิด GoodNight ในแอปสุขภาพ';

  @override
  String get healthNoDataAndroid =>
      'หากแอปของนาฬิกาเขียนการนอนลงใน Health Connect คืนถัดไปจะแสดงที่นี่ในตอนเช้า';

  @override
  String get healthOffMessage =>
      'คืนจากนาฬิกาจะเข้ามาทุกเช้าพร้อมระยะการนอน และพร้อมกับ:';

  @override
  String healthConnect(String source) {
    return 'เชื่อมต่อ $source';
  }

  @override
  String get healthIosAsksNext => 'iOS จะถามต่อไป';

  @override
  String get healthHealthConnectAsksNext => 'Health Connect จะถามต่อไป';

  @override
  String healthLastNight(String source) {
    return 'เมื่อคืนจาก $source';
  }

  @override
  String healthLastNightReadAt(String source, String time) {
    return 'เมื่อคืนจาก $source อ่านเมื่อ $time';
  }

  @override
  String get insightsTitle => 'วิเคราะห์';

  @override
  String get insightsFailedTitle => 'เปิดคืนของคุณไม่ได้';

  @override
  String get insightsFailedMessage => 'เกิดข้อผิดพลาดบนโทรศัพท์เครื่องนี้';

  @override
  String get insightsTryAgain => 'ลองอีกครั้ง';

  @override
  String get insightsWeek => 'สัปดาห์';

  @override
  String get insightsMonth => 'เดือน';

  @override
  String get insightsPreviousWeek => 'สัปดาห์ก่อน';

  @override
  String get insightsPreviousMonth => 'เดือนก่อน';

  @override
  String get insightsNextWeek => 'สัปดาห์ถัดไป';

  @override
  String get insightsNextMonth => 'เดือนถัดไป';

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
      other: '$count คืน',
    );
    return '$_temp0';
  }

  @override
  String insightsPeriodNightsAgainst(int count, String period) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count คืน',
    );
    return '$_temp0 · เทียบกับ $period';
  }

  @override
  String insightsNightsToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'อีกสามคืน',
      two: 'อีกสองคืน',
      one: 'อีกหนึ่งคืน',
    );
    return '$_temp0';
  }

  @override
  String insightsFewNightsWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'สัปดาห์นี้มีเพียง $count คืน',
      zero: 'สัปดาห์นี้ยังไม่มีคืน',
    );
    return '$_temp0';
  }

  @override
  String insightsFewNightsMonth(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'เดือนนี้มีเพียง $count คืน',
      zero: 'เดือนนี้ยังไม่มีคืน',
    );
    return '$_temp0';
  }

  @override
  String get insightsFirstWeekMessage =>
      'สัปดาห์แรกของคุณจะแสดงที่นี่หลังจากสามคืน';

  @override
  String get insightsFirstMonthMessage =>
      'เดือนแรกของคุณจะแสดงที่นี่หลังจากสามคืน';

  @override
  String get insightsWeekNeedsNights => 'ต้องมีสามคืนก่อนจึงจะแสดงสัปดาห์';

  @override
  String get insightsMonthNeedsNights => 'ต้องมีสามคืนก่อนจึงจะแสดงเดือน';

  @override
  String get insightsScore => 'คะแนน';

  @override
  String get insightsAverage => 'เฉลี่ย';

  @override
  String get insightsTimeAsleep => 'เวลาที่หลับ';

  @override
  String get insightsScoreSemantic => 'คะแนนแต่ละคืน';

  @override
  String insightsScoreSemanticAverage(int average) {
    return 'คะแนนแต่ละคืน เฉลี่ย $average';
  }

  @override
  String get insightsTimeAsleepSemantic =>
      'เวลาที่หลับแต่ละคืนเทียบกับเป้าหมาย';

  @override
  String get insightsScoreSameWeek => 'เท่ากับสัปดาห์ก่อน';

  @override
  String get insightsScoreSameMonth => 'เท่ากับเดือนก่อน';

  @override
  String insightsScoreChangeWeek(String change) {
    return '$change เทียบกับสัปดาห์ก่อน';
  }

  @override
  String insightsScoreChangeMonth(String change) {
    return '$change เทียบกับเดือนก่อน';
  }

  @override
  String get insightsGoalExact => 'ตรงเป้าหมายพอดี';

  @override
  String insightsGoalUnder(String distance, String goal) {
    return 'ต่ำกว่าเป้าหมาย $goal อยู่ $distance';
  }

  @override
  String insightsGoalOver(String distance, String goal) {
    return 'เกินเป้าหมาย $goal อยู่ $distance';
  }

  @override
  String insightsGoalReached(int reached, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count คืน',
    );
    return '$reached จาก $_temp0 ถึงเป้าหมาย';
  }

  @override
  String get insightsBedAndWake => 'เข้านอนและตื่น';

  @override
  String insightsTargets(String bed, String wake) {
    return 'เป้าหมาย $bed – $wake';
  }

  @override
  String insightsClockRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get insightsOnAverage => 'โดยเฉลี่ย';

  @override
  String insightsBedWakeSemantic(String bed, String wake) {
    return 'เวลาเข้านอนและตื่นแต่ละคืน เฉลี่ย $bed ถึง $wake';
  }

  @override
  String get insightsSunTitle => 'เข้านอน ตื่น และดวงอาทิตย์';

  @override
  String insightsDaylightLength(String length) {
    return 'กลางวัน $length';
  }

  @override
  String insightsSunSemantic(String sunset, String sunrise) {
    return 'เวลาเข้านอนและตื่นแต่ละคืนเทียบกับช่วงกลางวัน พระอาทิตย์ตก $sunset พระอาทิตย์ขึ้น $sunrise';
  }

  @override
  String get insightsAsleep => 'หลับ';

  @override
  String get insightsDaylight => 'กลางวัน';

  @override
  String get insightsWakeAroundSunrise => 'คุณตื่นราวพระอาทิตย์ขึ้น';

  @override
  String insightsWakeBeforeSunrise(String duration) {
    return 'คุณตื่นก่อนพระอาทิตย์ขึ้นราว $duration';
  }

  @override
  String insightsWakeAfterSunrise(String duration) {
    return 'คุณตื่นหลังพระอาทิตย์ขึ้นราว $duration';
  }

  @override
  String insightsDaysAsLong(String day) {
    return 'กลางวันยาวเท่ากับวันที่ $day';
  }

  @override
  String insightsDaysShorter(String duration, String day) {
    return 'กลางวันสั้นกว่าวันที่ $day อยู่ $duration';
  }

  @override
  String insightsDaysLonger(String duration, String day) {
    return 'กลางวันยาวกว่าวันที่ $day อยู่ $duration';
  }

  @override
  String insightsDayInYear(String day, int year) {
    return '$day $year';
  }

  @override
  String get insightsRegularity => 'ความสม่ำเสมอ';

  @override
  String get insightsBedSpread => 'ความคลาดเคลื่อนเวลาเข้านอน';

  @override
  String get insightsWakeSpread => 'ความคลาดเคลื่อนเวลาตื่น';

  @override
  String insightsSpreadValue(String duration) {
    return '± $duration';
  }

  @override
  String get insightsSpreadSame => 'สม่ำเสมอเหมือนเดิม';

  @override
  String insightsSpreadSteadier(String duration) {
    return 'สม่ำเสมอขึ้น $duration';
  }

  @override
  String insightsSpreadLessSteady(String duration) {
    return 'สม่ำเสมอน้อยลง $duration';
  }

  @override
  String get insightsSpreadNote =>
      'ในคืนปกติ เวลาคลาดจากค่าเฉลี่ยของคุณมากแค่ไหน';

  @override
  String get insightsStages => 'ระยะการนอน';

  @override
  String insightsStagesNote(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count คืน',
    );
    return '$_temp0 · คืนเฉลี่ย';
  }

  @override
  String get insightsSleepDebt => 'หนี้การนอน';

  @override
  String get insightsDebtLastDays => '14 วันล่าสุด';

  @override
  String get insightsDebtOverLastDays => 'ใน 14 วันล่าสุด';

  @override
  String get insightsDebtOverTheseDays => 'ใน 14 วันนี้';

  @override
  String insightsDebtSemanticLastDays(String debt) {
    return 'หนี้การนอนใน 14 วันล่าสุด: $debt';
  }

  @override
  String insightsDebtSemanticPeriod(String period, String debt) {
    return 'หนี้การนอนช่วง $period: $debt';
  }

  @override
  String insightsDebtNote(String goal) {
    return 'ทุกคืนที่นอนน้อยกว่า $goal จะเพิ่มหนี้ ทุกคืนที่นอนเกินจะช่วยใช้คืนบางส่วน';
  }

  @override
  String get insightsFactors => 'ปัจจัย';

  @override
  String get insightsLast90Days => '90 วันล่าสุด';

  @override
  String get insightsFactorsWaiting =>
      'ปัจจัยจะแสดงเมื่อมี 5 คืนที่มีและ 5 คืนที่ไม่มี ภายใน 90 วันล่าสุด';

  @override
  String get insightsFactorsIntro =>
      'คืนที่มีแต่ละปัจจัย เทียบกับคืนที่ไม่มี ไม่ใช่สาเหตุ แค่สิ่งที่เกิดขึ้น';

  @override
  String get insightsFactorBarsScore =>
      'แถบ: คะแนนในคืนเหล่านั้น เทียบกับคืนที่ไม่มี แตะเพื่ออ่าน';

  @override
  String get insightsFactorBarsTimeAsleep =>
      'แถบ: นาทีที่หลับในคืนเหล่านั้น เทียบกับคืนที่ไม่มี แตะเพื่ออ่าน';

  @override
  String get insightsFactorActiveDay => 'วันที่แอคทีฟ';

  @override
  String get insightsFactorWorkout => 'ออกกำลังกาย';

  @override
  String get insightsFactorLateWorkout => 'ออกกำลังกายดึก';

  @override
  String get insightsTagCaffeineLate => 'คาเฟอีนช่วงเย็น';

  @override
  String get insightsTagAlcohol => 'แอลกอฮอล์';

  @override
  String get insightsTagLateMeal => 'มื้อดึก';

  @override
  String get insightsTagExercise => 'ออกกำลังกาย';

  @override
  String get insightsTagStress => 'ความเครียด';

  @override
  String get insightsTagScreenInBed => 'จอบนเตียง';

  @override
  String get insightsTagNap => 'งีบหลับ';

  @override
  String get insightsTagUnwell => 'ไม่สบาย';

  @override
  String get insightsTagInSentenceCaffeineLate => 'คาเฟอีนช่วงเย็น';

  @override
  String get insightsTagInSentenceAlcohol => 'แอลกอฮอล์';

  @override
  String get insightsTagInSentenceLateMeal => 'มื้อดึก';

  @override
  String get insightsTagInSentenceExercise => 'ออกกำลังกาย';

  @override
  String get insightsTagInSentenceStress => 'ความเครียด';

  @override
  String get insightsTagInSentenceScreenInBed => 'จอบนเตียง';

  @override
  String get insightsTagInSentenceNap => 'งีบหลับ';

  @override
  String get insightsTagInSentenceUnwell => 'ไม่สบาย';

  @override
  String get insightsNightsWithCaffeineLate => 'ที่มีคาเฟอีนช่วงเย็น';

  @override
  String get insightsNightsWithAlcohol => 'ที่มีแอลกอฮอล์';

  @override
  String get insightsNightsWithLateMeal => 'ที่กินมื้อดึก';

  @override
  String get insightsNightsWithExercise => 'ที่ออกกำลังกาย';

  @override
  String get insightsNightsWithStress => 'ที่เครียด';

  @override
  String get insightsNightsWithScreenInBed => 'ที่ใช้จอบนเตียง';

  @override
  String get insightsNightsAfterNap => 'หลังงีบหลับ';

  @override
  String get insightsNightsWhenUnwell => 'ที่คุณรู้สึกไม่สบาย';

  @override
  String get insightsNightsAfterActiveDay => 'หลังวันที่แอคทีฟ';

  @override
  String get insightsNightsAfterWorkout => 'หลังออกกำลังกาย';

  @override
  String get insightsNightsAfterLateWorkout => 'หลังออกกำลังกายดึก';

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
      other: '$count คืน',
    );
    String _temp1 = intl.Intl.selectLogic(score, {
      'lower': 'คะแนนของคุณต่ำลง $points',
      'higher': 'คะแนนของคุณสูงขึ้น $points',
      'other': 'คะแนนของคุณเท่าเดิม',
    });
    String _temp2 = intl.Intl.selectLogic(slept, {
      'less': 'คุณนอนน้อยลง $duration',
      'more': 'คุณนอนมากขึ้น $duration',
      'other': 'คุณนอนนานเท่าเดิม',
    });
    return 'ใน $_temp0$nights $_temp1 และ$_temp2';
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
      other: '$count คืน',
    );
    String _temp1 = intl.Intl.selectLogic(score, {
      'lower': 'คะแนนของคุณต่ำลง $points',
      'higher': 'คะแนนของคุณสูงขึ้น $points',
      'other': 'คะแนนของคุณเท่าเดิม',
    });
    String _temp2 = intl.Intl.selectLogic(slept, {
      'less': 'คุณนอนน้อยลง $duration',
      'more': 'คุณนอนมากขึ้น $duration',
      'other': 'คุณนอนนานเท่าเดิม',
    });
    return 'จาก $source ใน $_temp0$nights $_temp1 และ$_temp2';
  }

  @override
  String insightsFactorProgressWith(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total คืน',
    );
    return '$count จาก $_temp0 ที่มี';
  }

  @override
  String insightsFactorProgressWithout(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total คืน',
    );
    return '$count จาก $_temp0 ที่ไม่มี';
  }

  @override
  String insightsGatheringOne(String first) {
    return '$first ยังรวบรวมคืนอยู่';
  }

  @override
  String insightsGatheringTwo(String first, String second) {
    return '$first และ$second ยังรวบรวมคืนอยู่';
  }

  @override
  String insightsGatheringMore(String first, String second, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count แท็ก',
    );
    return '$first, $second และอีก $_temp0 ยังรวบรวมคืนอยู่';
  }

  @override
  String get journalTitle => 'สมุดบันทึก';

  @override
  String get journalAddNight => 'เพิ่มคืน';

  @override
  String get journalDeleteFailed => 'ลบคืนไม่ได้ ลองอีกครั้ง';

  @override
  String get journalLoadFailedTitle => 'เปิดคืนของคุณไม่ได้';

  @override
  String get journalLoadFailedMessage => 'เกิดข้อผิดพลาดบนโทรศัพท์เครื่องนี้';

  @override
  String get journalTryAgain => 'ลองอีกครั้ง';

  @override
  String get journalEmptyTitle => 'ยังไม่มีคืน';

  @override
  String get journalEmptyMessage => 'คืนของคุณจะมารวมกันที่นี่ เช้าละหนึ่งคืน';

  @override
  String journalMonthAverages(int score, String duration) {
    return 'เฉลี่ย $score · $duration';
  }

  @override
  String get journalDelete => 'ลบ';

  @override
  String get journalManual => 'ป้อนเอง';

  @override
  String get journalEditNight => 'แก้ไขคืน';

  @override
  String get journalAddNightMessage => 'เวลาเข้านอนและตื่นให้คะแนนบางส่วน';

  @override
  String get journalEditNightMessage => 'คุณเพิ่มเอง · คะแนนบางส่วน';

  @override
  String get journalSave => 'บันทึก';

  @override
  String get journalDeleteNight => 'ลบคืน';

  @override
  String get journalWakeNotAfterBed => 'เวลาตื่นต้องอยู่หลังเวลาเข้านอน';

  @override
  String journalTooLong(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'หนึ่งคืนยาวได้ไม่เกิน $hours ชั่วโมง',
    );
    return '$_temp0';
  }

  @override
  String get journalInFuture => 'คืนนี้ยังไม่จบ';

  @override
  String get journalWokeUpOn => 'ตื่นวันที่';

  @override
  String journalDayTaken(String day) {
    return 'คุณมีคืนของวันที่ $day อยู่แล้ว';
  }

  @override
  String get journalOpenIt => 'เปิดดู';

  @override
  String get journalBedTime => 'เวลาเข้านอน';

  @override
  String get journalWakeTime => 'เวลาตื่น';

  @override
  String journalInBed(String duration) {
    return 'อยู่บนเตียง $duration';
  }

  @override
  String get journalSaveFailed => 'บันทึกคืนไม่ได้ ลองอีกครั้ง';

  @override
  String get journalWokeUpOnMessage => 'คืนนั้นนับเป็นของวันที่คุณตื่น';

  @override
  String get journalDone => 'เสร็จ';

  @override
  String get journalToday => 'วันนี้';

  @override
  String get journalYesterday => 'เมื่อวาน';

  @override
  String get languageTitle => 'ภาษา';

  @override
  String get languagePhone => 'ภาษาของโทรศัพท์';

  @override
  String languagePhoneNow(String language) {
    return 'ภาษาของโทรศัพท์ ($language)';
  }

  @override
  String get languageSaveFailed => 'บันทึกภาษาไม่ได้';

  @override
  String get nightTagCaffeineLate => 'คาเฟอีนช่วงเย็น';

  @override
  String get nightTagAlcohol => 'แอลกอฮอล์';

  @override
  String get nightTagLateMeal => 'มื้อดึก';

  @override
  String get nightTagExercise => 'ออกกำลังกาย';

  @override
  String get nightTagStress => 'ความเครียด';

  @override
  String get nightTagScreenInBed => 'จอบนเตียง';

  @override
  String get nightTagNap => 'งีบหลับ';

  @override
  String get nightTagUnwell => 'ไม่สบาย';

  @override
  String get nightTargetsReadFailed => 'อ่านเป้าหมายการนอนไม่ได้';

  @override
  String get nightTargetsSaveFailed => 'บันทึกเป้าหมายการนอนไม่ได้';

  @override
  String get nightSettingsSection => 'การนอน';

  @override
  String get nightSleepGoal => 'เป้าหมายการนอน';

  @override
  String get nightWakeUpBy => 'ตื่นก่อน';

  @override
  String nightWakeOutOfRange(String earliest, String latest) {
    return 'เวลาตื่นต้องอยู่ระหว่าง $earliest ถึง $latest';
  }

  @override
  String nightGoalTooLong(String longest) {
    return 'เป้าหมายการนอนต้องไม่เกิน $longest';
  }

  @override
  String get nightBed => 'เข้านอน';

  @override
  String get nightBedSubtitle => 'จากเป้าหมายและช่วงปลุกอัจฉริยะ';

  @override
  String get nightSave => 'บันทึก';

  @override
  String nightActivityWakeUpBy(String time) {
    return 'ตื่นก่อน $time';
  }

  @override
  String nightActivitySmartFrom(String time) {
    return 'ปลุกอัจฉริยะตั้งแต่ $time';
  }

  @override
  String get nightActivitySnoozed => 'เลื่อนปลุกแล้ว';

  @override
  String nightActivityRingsAgainAt(String time) {
    return 'ปลุกอีกครั้งเวลา $time';
  }

  @override
  String get nightActivityGoodMorning => 'อรุณสวัสดิ์';

  @override
  String nightActivityWakeUpByRangAt(String wake, String rang) {
    return 'ตื่นก่อน $wake · ปลุกเมื่อ $rang';
  }

  @override
  String get nightActivityTapToEnd => 'แตะเพื่อจบคืนของคุณ';

  @override
  String nightActivitySnooze(String duration) {
    return 'เลื่อนปลุก $duration';
  }

  @override
  String get nightActivityStop => 'หยุด';

  @override
  String get onboardingContinue => 'ต่อไป';

  @override
  String get onboardingNotNow => 'ไว้ทีหลัง';

  @override
  String get onboardingTryAgain => 'ลองอีกครั้ง';

  @override
  String get onboardingSave => 'บันทึก';

  @override
  String get onboardingBack => 'กลับ';

  @override
  String get onboardingHaveAccount => 'ฉันมีบัญชีอยู่แล้ว';

  @override
  String onboardingSystemAsksNext(String system) {
    return '$system จะถามต่อไป';
  }

  @override
  String get onboardingStoreAppleHealth => 'Apple Health';

  @override
  String get onboardingStoreHealthApp => 'สุขภาพ';

  @override
  String get onboardingStoreHealthConnect => 'Health Connect';

  @override
  String get onboardingFinishSignInFailed => 'ลงชื่อเข้าใช้ให้เสร็จไม่ได้';

  @override
  String get onboardingWelcomeTitle => 'วัดการนอนอย่างอ่อนโยน';

  @override
  String get onboardingWelcomeBody =>
      'Puff จะเรียนรู้คืนของคุณไปพร้อมกับคุณ ตอบคำถามไม่กี่ข้อ แล้วเริ่มได้คืนนี้เลย';

  @override
  String get onboardingWelcomeStart => 'เริ่มต้น';

  @override
  String get onboardingReasonsTitle => 'อะไรพาคุณมาที่นี่';

  @override
  String get onboardingReasonsSubtitle =>
      'เลือกทุกข้อที่ตรงกับคุณ แผนของคุณจะสร้างจากสิ่งเหล่านี้';

  @override
  String get onboardingReasonFallingAsleep => 'หลับง่ายขึ้น';

  @override
  String get onboardingReasonSleepingThrough => 'หลับยาวตลอดคืน';

  @override
  String get onboardingReasonWakingRested => 'ตื่นมาสดชื่น';

  @override
  String get onboardingReasonUnderstandingSleep => 'เข้าใจการนอนของฉัน';

  @override
  String get onboardingReasonSnoring => 'การกรน';

  @override
  String get onboardingFactorsTitle => 'อะไรส่งผลต่อการนอนของคุณ';

  @override
  String get onboardingFactorsSubtitle =>
      'เลือกข้อที่ตรงกับคุณ เคล็ดลับและสิ่งที่ Puff ฟังจะเริ่มจากตรงนี้';

  @override
  String get onboardingFactorStress => 'ความเครียด';

  @override
  String get onboardingFactorSnoring => 'การกรน';

  @override
  String get onboardingFactorLateScreens => 'จอก่อนนอน';

  @override
  String get onboardingFactorIrregularSchedule => 'เวลาไม่แน่นอน';

  @override
  String get onboardingFactorRacingThoughts => 'คิดไม่หยุด';

  @override
  String get onboardingFactorTemperature => 'อุณหภูมิ';

  @override
  String get onboardingFactorPartner => 'คู่นอน';

  @override
  String get onboardingFactorChildren => 'ลูก';

  @override
  String get onboardingFactorPet => 'สัตว์เลี้ยง';

  @override
  String get onboardingFactorNoise => 'เสียงรบกวน';

  @override
  String get onboardingFactorBathroomBreaks => 'ลุกเข้าห้องน้ำ';

  @override
  String get onboardingFactorCaffeine => 'คาเฟอีน';

  @override
  String get onboardingFactorAlcohol => 'แอลกอฮอล์';

  @override
  String get onboardingSexTitle => 'เพศของคุณ';

  @override
  String get onboardingSexSubtitle =>
      'การนอนเปลี่ยนไปต่างกันในแต่ละช่วงชีวิต ข้อมูลนี้ใช้ปรับการวิเคราะห์เท่านั้น';

  @override
  String get onboardingSexFemale => 'หญิง';

  @override
  String get onboardingSexMale => 'ชาย';

  @override
  String get onboardingSexNotSaid => 'ไม่ขอระบุ';

  @override
  String get onboardingAgeTitle => 'คุณอายุเท่าไร';

  @override
  String get onboardingAgeSubtitle =>
      'ปริมาณการนอนที่คุณต้องการเปลี่ยนไปตามอายุ';

  @override
  String onboardingAgeUnit(int age) {
    String _temp0 = intl.Intl.pluralLogic(age, locale: localeName, other: 'ปี');
    return '$_temp0';
  }

  @override
  String get onboardingAgeNotSaid => 'ไม่ขอระบุ';

  @override
  String get onboardingConsentTitle => 'ข้อมูลการนอนของคุณ';

  @override
  String get onboardingConsentProcessTitle => 'สิ่งที่เราประมวลผล';

  @override
  String onboardingConsentProcessBody(String store) {
    return 'การขยับตัวและเสียงในห้องของคุณตอนกลางคืน คำตอบของคุณ และ$storeหากคุณอนุญาต';
  }

  @override
  String get onboardingConsentWhereTitle => 'ข้อมูลไปที่ไหน';

  @override
  String get onboardingConsentWhereBody =>
      'ทุกคืนจะสำรองไว้ในบัญชีของคุณ และช่วยฝึกโมเดลการนอนของ GoodNight การฝึกยังได้รับเสียงบันทึกสั้นๆ ของเสียงในตอนกลางคืน แม้คุณจะปิด “บันทึกคลิป” และบันทึกทางเทคนิคด้วย เช่น เวลาที่แอปเปิดอยู่หรือเล่นเสียง การขัดจังหวะอย่างสายโทรเข้า และระดับเสียงของโทรศัพท์';

  @override
  String get onboardingConsentAnalyticsTitle =>
      'การวิเคราะห์การใช้งานและรายงานข้อขัดข้องเปิดอยู่';

  @override
  String onboardingConsentAnalyticsBody(String store) {
    return 'ผูกกับ ID แบบสุ่ม ไม่ใช่ชื่อของคุณ การยอมรับจะเพิ่มผลของคืนที่โทรศัพท์วัดได้และแหล่งที่มาของแต่ละคืนด้วย แต่ไม่มีค่าจาก $store หรือไฟล์บันทึกเสียงเด็ดขาด คุณปิดได้ในการตั้งค่า';
  }

  @override
  String get onboardingConsentAgree => 'ยอมรับและไปต่อ';

  @override
  String get onboardingConsentPolicy => 'อ่านนโยบายความเป็นส่วนตัว';

  @override
  String get onboardingConsentReadOn => 'อ่านต่อ';

  @override
  String get onboardingConsentNotReady =>
      'ยังไม่พร้อมใช่ไหม คำตอบของคุณจะอยู่ในโทรศัพท์เครื่องนี้จนกว่าคุณจะยอมรับ';

  @override
  String get onboardingConsentFailed => 'บันทึกความยินยอมไม่ได้ ลองอีกครั้ง';

  @override
  String get onboardingHealthPastTitle => 'คืนที่ผ่านมาของคุณ';

  @override
  String onboardingHealthPastBody(String store) {
    return 'GoodNight อ่านคืนที่มีอยู่แล้วใน$store เพื่อให้แผนของคุณเริ่มจากตรงนั้น';
  }

  @override
  String get onboardingHealthStagesTitle => 'ระยะการนอนจากนาฬิกา';

  @override
  String get onboardingHealthStagesBodyApple =>
      'สวม Apple Watch เข้านอน แล้วระยะการนอนและอัตราการเต้นของหัวใจจะเข้ามาด้วย';

  @override
  String get onboardingHealthStagesBodyAndroid =>
      'สวมนาฬิกาหรือสายรัดข้อมือเข้านอน แล้วระยะการนอนและอัตราการเต้นของหัวใจจะเข้ามาด้วย';

  @override
  String get onboardingHealthReadOnlyTitle => 'อ่านอย่างเดียว';

  @override
  String get onboardingHealthReadOnlyBody =>
      'ไม่มีนาฬิกาใช่ไหม GoodNight ใช้ได้โดยไม่ต้องมี';

  @override
  String onboardingHealthAllow(String store) {
    return 'อนุญาต $store';
  }

  @override
  String get onboardingSleepSoFarTitle => 'การนอนของคุณที่ผ่านมา';

  @override
  String onboardingSleepSoFarSubtitle(String store) {
    return 'จาก $store แตะเวลาเพื่อเปลี่ยน';
  }

  @override
  String get onboardingSleepSoFarConfirm => 'ถูกต้องแล้ว';

  @override
  String get onboardingUsualSleepTitle => 'ปกติคุณนอนกี่โมง';

  @override
  String get onboardingUsualSleepSubtitle => 'คุณเปลี่ยนได้ทุกเมื่อ';

  @override
  String onboardingNoHistory(String store) {
    return 'ยังไม่มีประวัติการนอนจาก $store มาเริ่มจากเวลาปกติของคุณกัน';
  }

  @override
  String get onboardingBedTime => 'เวลาเข้านอน';

  @override
  String get onboardingWakeTime => 'เวลาตื่น';

  @override
  String onboardingGoalLine(String goal) {
    return 'นอน $goal · เป้าหมายของคุณ';
  }

  @override
  String get onboardingGoalNote => 'คุณเปลี่ยนได้ในการตั้งค่า';

  @override
  String onboardingHealthNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count คืนล่าสุดของคุณ',
      one: 'เมื่อคืนของคุณ',
    );
    return '$_temp0';
  }

  @override
  String onboardingHealthSource(String store, String source) {
    return '$store · $source';
  }

  @override
  String get onboardingInBedOnAverage => 'บนเตียงโดยเฉลี่ย';

  @override
  String get onboardingUsualBedTime => 'เวลาเข้านอนปกติ';

  @override
  String get onboardingUsualWakeTime => 'เวลาตื่นปกติ';

  @override
  String onboardingChartNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count คืนล่าสุด',
      one: 'เมื่อคืน',
    );
    return '$_temp0';
  }

  @override
  String onboardingChartSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'เวลาเข้านอนและตื่นของ $count คืนล่าสุด',
      one: 'เวลาเข้านอนและตื่นของเมื่อคืน',
    );
    return '$_temp0';
  }

  @override
  String onboardingHealthSays(String time) {
    return 'สุขภาพบอกว่า $time เลือกเวลาที่รู้สึกว่าจริง';
  }

  @override
  String onboardingTimeSemantics(String label, String time) {
    return '$label, $time';
  }

  @override
  String get onboardingWatchTitle => 'คุณสวมนาฬิกาเข้านอนไหม';

  @override
  String onboardingWatchSubtitle(String store) {
    return 'GoodNight อ่านข้อมูลจาก $store';
  }

  @override
  String get onboardingWatchPhoneOnly => 'ไม่ ใช้แค่โทรศัพท์';

  @override
  String get onboardingWatchApple => 'Apple Watch';

  @override
  String get onboardingWatchOther => 'นาฬิกาหรือสายรัดข้อมืออื่น';

  @override
  String get onboardingWatchAny => 'นาฬิกาหรือสายรัดข้อมือ';

  @override
  String get onboardingWatchNote =>
      'เมื่อมีนาฬิกา ระยะการนอนมาจากนาฬิกา และเสียงมาจากโทรศัพท์';

  @override
  String get onboardingTourMorningTitle => 'ทุกเช้า มีรีเพลย์สั้นๆ';

  @override
  String get onboardingTourMorningBody =>
      'คืนของคุณเล่นย้อนในไม่กี่วินาที แล้วรายงานก็ปรากฏ';

  @override
  String get onboardingListeningFailed => 'ฟังเสียงในห้องของคุณไม่ได้';

  @override
  String get onboardingListeningTitle => 'มาฟังเสียงในห้องของคุณกัน';

  @override
  String get onboardingListeningTryIt =>
      'ลองเลย: พูดอะไรสักอย่าง หรือปรบมือ แล้วดูระดับเสียงขึ้น';

  @override
  String get onboardingListeningAllow => 'อนุญาตไมโครโฟน';

  @override
  String get onboardingListeningRefusedTitle =>
      'Puff ไม่ได้ยินเสียงในห้องของคุณ';

  @override
  String get onboardingListeningRefusedBody =>
      'หากไม่มีไมโครโฟน โทรศัพท์จะไม่ได้ยินคืนของคุณ คุณอนุญาตทีหลังได้ในการตั้งค่า';

  @override
  String get onboardingListeningPrompt => 'ไอ พูด หรือทำเสียงอะไรก็ได้';

  @override
  String get onboardingRoomLevelUnknown => 'ไม่ทราบระดับเสียงในห้อง';

  @override
  String onboardingRoomLevel(int level) {
    String _temp0 = intl.Intl.pluralLogic(
      level,
      locale: localeName,
      other: 'ระดับเสียงในห้อง $level เดซิเบล',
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
  String get onboardingOpenSettings => 'เปิดการตั้งค่า';

  @override
  String onboardingRoomRests(int level) {
    return 'ห้องของคุณเงียบอยู่ที่ $level dB';
  }

  @override
  String get onboardingRoomRestsNote =>
      'ตอนกลางคืน Puff จะจดเสียงที่ดังเกินระดับนี้';

  @override
  String get onboardingAlarmSaveFailed => 'บันทึกนาฬิกาปลุกไม่ได้';

  @override
  String get onboardingWakeUpBy => 'ตื่นก่อน';

  @override
  String onboardingWakeUpBySemantics(String time) {
    return 'ตื่นก่อน $time';
  }

  @override
  String get onboardingWindowOff => 'ปิด';

  @override
  String onboardingAlarmAtWake(String wake) {
    return 'เวลา $wake แม้กำลังหลับลึก';
  }

  @override
  String onboardingAlarmBetween(String from, String wake) {
    return 'ระหว่าง $from ถึง $wake ตอนที่คุณหลับตื้นที่สุด';
  }

  @override
  String onboardingBedStays(String bed, String goal) {
    return 'เวลาเข้านอนยังเป็น $bed เพื่อให้ได้ $goal';
  }

  @override
  String onboardingBedMoves(String bed, String goal) {
    return 'เวลาเข้านอนเลื่อนเป็น $bed เพื่อให้คุณยังได้ $goal';
  }

  @override
  String onboardingNeverAfter(String wake) {
    return 'ไม่ปลุกหลัง $wake';
  }

  @override
  String get onboardingSetAlarm => 'ตั้งปลุก';

  @override
  String get onboardingWakeSheetMessage =>
      'ปลุกอัจฉริยะอาจปลุกเร็วขึ้น แต่ไม่ช้ากว่าเดิม';

  @override
  String onboardingWakeOutOfRange(String earliest, String latest) {
    return 'เวลาตื่นต้องอยู่ระหว่าง $earliest ถึง $latest';
  }

  @override
  String onboardingBedOutOfRange(String earliest, String latest) {
    return 'เวลาเข้านอนต้องอยู่ระหว่าง $earliest ถึง $latest';
  }

  @override
  String get onboardingFirstMixTitle => 'นี่คือเสียงที่เล่นอยู่';

  @override
  String get onboardingFirstMixBody =>
      'ปรับให้เป็นของคุณ: ลากเสียงเข้าหรือออก แตะเพื่อปรับระดับเสียง คุณจะได้ยินทันที และจะบันทึกเป็นมิกซ์แรกของคุณ';

  @override
  String get onboardingNudgeOff => 'ปิดการเตือนก่อนนอน';

  @override
  String get onboardingNudgeTitle => 'เตือนเบาๆ ก่อนนอน';

  @override
  String onboardingNudgeNoteTitle(String time) {
    return 'ข้อความเงียบๆ เวลา $time';
  }

  @override
  String onboardingNudgeLeadHalfHour(String bed) {
    return 'ครึ่งชั่วโมงก่อนเวลาเข้านอน $bed';
  }

  @override
  String onboardingNudgeLeadHour(String bed) {
    return 'หนึ่งชั่วโมงก่อนเวลาเข้านอน $bed';
  }

  @override
  String onboardingNudgeLeadMinutes(int minutes, String bed) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes นาทีก่อนเวลาเข้านอน $bed',
    );
    return '$_temp0';
  }

  @override
  String get onboardingNudgeOnlyTitle => 'แค่อันนี้อันเดียว';

  @override
  String get onboardingNudgeOnlyBody =>
      'ไม่มีข่าวสาร ไม่มีโปรโมชัน มีแค่การเตือนที่คุณตั้งไว้';

  @override
  String get onboardingNudgeChangeTitle => 'เปลี่ยนได้ตามใจ';

  @override
  String get onboardingNudgeChangeBody =>
      'เลื่อนหรือปิดได้ทุกเมื่อในการตั้งค่า';

  @override
  String get onboardingNudgeAllow => 'อนุญาตการแจ้งเตือน';

  @override
  String get onboardingNudgeDeclined =>
      'ยังไม่เตือนตอนนี้ เปิดได้ทุกเมื่อในการตั้งค่า › การแจ้งเตือน';

  @override
  String get onboardingNudgeOffTitle => 'การแจ้งเตือนปิดอยู่';

  @override
  String onboardingNudgeOffBody(String system, String time) {
    return 'คุณปิดไว้ตอนตั้งนาฬิกาปลุก เปิดในการตั้งค่าของ $system แล้วการเตือนจะมาเวลา $time';
  }

  @override
  String get onboardingNudgeTurnOn => 'เปิด';

  @override
  String get onboardingLocationRealTitle => 'ท้องฟ้าจริง';

  @override
  String get onboardingLocationRealBody =>
      'ฉากคืนนี้จะมืดลงตามพระอาทิตย์ตกและตื่นตามพระอาทิตย์ขึ้นที่คุณอยู่';

  @override
  String get onboardingLocationMorningTitle => 'แสงยามเช้า';

  @override
  String get onboardingLocationMorningBody =>
      'ทุกเช้าจะบอกว่าพระอาทิตย์ขึ้นเมื่อไร เพื่อให้คุณรับแสงแดดแต่เช้า';

  @override
  String get onboardingLocationSeasonsTitle => 'ฤดูกาลของคุณ';

  @override
  String get onboardingLocationSeasonsBody =>
      'วิเคราะห์จะแสดงความยาวของวันคู่กับการนอนของคุณ';

  @override
  String get onboardingLocationFromZone => 'จากเขตเวลาของคุณ';

  @override
  String get onboardingLocationTitle => 'ท้องฟ้าของคุณเอง';

  @override
  String get onboardingLocationAllow => 'อนุญาตตำแหน่ง';

  @override
  String onboardingLocationPrivacy(String system) {
    return 'แค่ตำแหน่งคร่าวๆ และอยู่บนโทรศัพท์เครื่องนี้เท่านั้น $system จะถามต่อไป';
  }

  @override
  String get onboardingLocationRefused =>
      'แบบนี้ก็ได้ การตั้งค่า › เวลาดวงอาทิตย์ ใช้ตำแหน่งของคุณทีหลังได้';

  @override
  String onboardingLocationRefusedCity(String city) {
    return 'แบบนี้ก็ได้ เวลาพระอาทิตย์ขึ้นและตกจะมาจากเขตเวลาของคุณ $city การตั้งค่า › เวลาดวงอาทิตย์ ใช้ตำแหน่งของคุณทีหลังได้';
  }

  @override
  String onboardingLocationSkyLabel(String month, String dayLength) {
    return '$month · $dayLength';
  }

  @override
  String get onboardingBuildingTitle => 'กำลังสร้างแผนของคุณ';

  @override
  String get onboardingBuildingBody => 'จากคำตอบของคุณ ทีละขั้น';

  @override
  String get onboardingSeeMyPlan => 'ดูแผนของฉัน';

  @override
  String onboardingPlanTargets(String wake, String goal) {
    return 'ตื่น $wake นอน $goal';
  }

  @override
  String onboardingPlanTargetsResult(String bed, String lightsOut) {
    return 'เข้านอน $bed ปิดไฟก่อน $lightsOut';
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
      other: '$count ข้อ',
    );
    return '$first, $second, $third และอีก $_temp0';
  }

  @override
  String onboardingPlanConcernsResult(int count, String countWord) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'รายงานจะติดตามทั้ง $countWord เรื่อง',
      two: 'รายงานจะติดตามทั้งสองเรื่อง',
      one: 'รายงานจะติดตามเรื่องนี้',
    );
    return '$_temp0';
  }

  @override
  String onboardingPlanCountWord(String count) {
    String _temp0 = intl.Intl.selectLogic(count, {
      '3': 'สาม',
      '4': 'สี่',
      '5': 'ห้า',
      '6': 'หก',
      '7': 'เจ็ด',
      '8': 'แปด',
      '9': 'เก้า',
      '10': 'สิบ',
      'other': '$count',
    });
    return '$_temp0';
  }

  @override
  String onboardingPlanRoomResult(int level) {
    return 'Puff จะจดเสียงที่ดังเกิน $level dB';
  }

  @override
  String onboardingPlanWatch(int count, String source) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$source, $count คืนล่าสุด',
      one: '$source, เมื่อคืน',
    );
    return '$_temp0';
  }

  @override
  String onboardingPlanWatchAverage(String asleep) {
    return 'เฉลี่ย $asleep';
  }

  @override
  String onboardingPlanWatchAverageGain(String asleep, String gain) {
    return 'เฉลี่ย $asleep · ขาดอีก $gain';
  }

  @override
  String onboardingPlanSunrise(String time) {
    return 'พระอาทิตย์ขึ้น $time ที่คุณอยู่';
  }

  @override
  String onboardingPlanSmartWindow(String from, String wake) {
    return 'ช่วงปลุกอัจฉริยะ $from – $wake';
  }

  @override
  String onboardingPlanWakeAt(String wake) {
    return 'ตื่น $wake';
  }

  @override
  String get onboardingConcernFallingAsleep => 'การหลับยาก';

  @override
  String get onboardingConcernWakingAtNight => 'การตื่นกลางดึก';

  @override
  String get onboardingConcernWakingTired => 'ตื่นมาเหนื่อย';

  @override
  String get onboardingConcernSnoring => 'การกรน';

  @override
  String get onboardingConcernUnderstandingSleep => 'การเข้าใจการนอนของคุณ';

  @override
  String get onboardingConcernStress => 'ความเครียด';

  @override
  String get onboardingConcernLateScreens => 'จอก่อนนอน';

  @override
  String get onboardingConcernIrregularSchedule => 'เวลาที่ไม่แน่นอน';

  @override
  String get onboardingConcernRacingThoughts => 'ความคิดไม่หยุด';

  @override
  String get onboardingConcernTemperature => 'อุณหภูมิห้อง';

  @override
  String get onboardingConcernPartner => 'คู่นอน';

  @override
  String get onboardingConcernChildren => 'ลูก';

  @override
  String get onboardingConcernPet => 'สัตว์เลี้ยง';

  @override
  String get onboardingConcernNoise => 'เสียงรบกวน';

  @override
  String get onboardingConcernBathroomBreaks => 'การลุกเข้าห้องน้ำ';

  @override
  String get onboardingConcernCaffeine => 'คาเฟอีนช่วงเย็น';

  @override
  String get onboardingConcernAlcohol => 'แอลกอฮอล์';

  @override
  String get onboardingSummaryChapter => 'บทที่ 3 · แผนของคุณ';

  @override
  String get onboardingSummaryTitle => 'แผนของคุณ';

  @override
  String onboardingSummaryReminder(String time) {
    return 'เตือนก่อนนอนเวลา $time';
  }

  @override
  String get onboardingStagesApple => 'ระยะการนอนจาก Apple Watch';

  @override
  String get onboardingStagesWatch => 'ระยะการนอนจากนาฬิกา';

  @override
  String get onboardingSoundsPhone => 'เสียงจากโทรศัพท์';

  @override
  String get onboardingMovementPhone => 'การขยับจากโทรศัพท์บนที่นอน';

  @override
  String get onboardingJournalNights => 'คืนที่คุณเพิ่มในสมุดบันทึก';

  @override
  String get onboardingJournalMicOff => 'ไมโครโฟนปิดอยู่ โทรศัพท์จึงไม่วัด';

  @override
  String get onboardingEveryNight => 'ทุกคืน';

  @override
  String onboardingGoalPerNight(String goal) {
    return 'คืนละ $goal';
  }

  @override
  String onboardingSmartFrom(String time) {
    return 'ปลุกอัจฉริยะตั้งแต่ $time';
  }

  @override
  String get onboardingSignInFailed => 'ลงชื่อเข้าใช้ไม่ได้';

  @override
  String get onboardingSignInTitle => 'เก็บคืนของคุณไว้';

  @override
  String get onboardingSignInBody =>
      'คืนและการสมัครสมาชิกของคุณจะอยู่กับบัญชี ทั้งบนโทรศัพท์เครื่องนี้และเครื่องถัดไป';

  @override
  String get onboardingSignInApple => 'ลงชื่อเข้าใช้ด้วย Apple';

  @override
  String get onboardingSignInGoogle => 'ดำเนินการต่อด้วย Google';

  @override
  String get onboardingSignInEmail => 'ดำเนินการต่อด้วยอีเมล';

  @override
  String get onboardingSoundsGathering => 'กำลังรวบรวมเสียงยามค่ำคืน';

  @override
  String get onboardingSoundsOfflineTitle => 'เสียงต้องใช้การเชื่อมต่อ';

  @override
  String get onboardingSoundsFailedTitle => 'โหลดเสียงไม่ได้';

  @override
  String get onboardingSoundsOfflineBody =>
      'GoodNight ดาวน์โหลดเสียงยามค่ำคืนเพียงครั้งเดียว จากนั้นเล่นแบบออฟไลน์ได้';

  @override
  String get onboardingSoundsFailedBody => 'GoodNight จะลองใหม่เองในอีกสักครู่';

  @override
  String onboardingTrialTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count คืนแรกฟรี',
      one: 'คืนแรกฟรี',
    );
    return '$_temp0';
  }

  @override
  String get onboardingTrialTonight => 'คืนนี้';

  @override
  String onboardingTrialNight(int night) {
    return 'คืนที่ $night';
  }

  @override
  String get onboardingTrialOpensTitle => 'คืนนี้: ใช้ได้ทุกอย่าง';

  @override
  String get onboardingTrialOpensLine => 'วันนี้ยังไม่ต้องจ่ายอะไร';

  @override
  String onboardingTrialReminderTitle(int night) {
    return 'คืนที่ $night: เราจะเตือนคุณ';
  }

  @override
  String get onboardingTrialReminderLine => 'แจ้งเตือนสองวันก่อนหมดเวลา';

  @override
  String get onboardingTrialCheckDate => 'ดูวันที่ในการตั้งค่า';

  @override
  String onboardingTrialPlanTitle(int night) {
    return 'หลังคืนที่ $night: แพ็กเกจของคุณเริ่มต้น';
  }

  @override
  String get onboardingTrialPlanLine =>
      'ยกเลิกได้ทุกเมื่อก่อนหน้านั้น และจะไม่มีการเรียกเก็บเงิน';

  @override
  String onboardingTrialTryFor(String price) {
    return 'ลองใช้ในราคา $price';
  }

  @override
  String onboardingTrialNightsLabel(int count, int reminder) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ฟรี $count คืนเริ่มคืนนี้ พร้อมการเตือนในคืนที่ $reminder',
    );
    return '$_temp0';
  }

  @override
  String onboardingTrialNightsLabelNoReminder(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ฟรี $count คืนเริ่มคืนนี้',
    );
    return '$_temp0';
  }

  @override
  String get reminderChannelName => 'เตือนก่อนนอน';

  @override
  String get reminderChannelDescription =>
      'ข้อความก่อนถึงเวลาเข้านอนที่ตั้งไว้';

  @override
  String get reminderNotificationTitle => 'ถึงเวลาผ่อนคลาย';

  @override
  String reminderNotificationBody(String time, String goal) {
    return 'เข้านอนเวลา $time เพื่อให้ได้ตามเป้าหมาย $goal';
  }

  @override
  String get reminderUnreadable =>
      'อ่านการเตือนก่อนนอนไม่ได้ กำลังแสดงค่าเริ่มต้น';

  @override
  String get reminderNotSaved => 'บันทึกการเตือนก่อนนอนไม่ได้';

  @override
  String get reminderSection => 'การแจ้งเตือน';

  @override
  String get reminderTitle => 'เตือนก่อนนอน';

  @override
  String get reminderOff => 'ปิด';

  @override
  String get reminderNotificationsOff =>
      'การแจ้งเตือนปิดอยู่: การเตือนจึงแสดงไม่ได้';

  @override
  String reminderSheetMessage(String time) {
    return 'ก่อนเข้านอนเวลา $time คำนวณจากเวลาตื่นและเป้าหมายการนอน';
  }

  @override
  String reminderAt(String time) {
    return 'เวลา $time';
  }

  @override
  String get reminderRemindMe => 'เตือนฉัน';

  @override
  String reminderLeadBefore(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes นาทีก่อน',
    );
    return '$_temp0';
  }

  @override
  String get reminderRefusedTitle => 'การแจ้งเตือนปิดอยู่';

  @override
  String reminderRefusedMessage(String system) {
    return 'การเตือนเปิดอยู่ แต่ $system จะไม่แสดงจนกว่าจะอนุญาตการแจ้งเตือน';
  }

  @override
  String get reminderTurnOn => 'เปิด';

  @override
  String get reminderNotNow => 'ไว้ทีหลัง';

  @override
  String get reviewTitle => 'ชอบ GoodNight ไหม';

  @override
  String get reviewMessage => 'คำตอบของคุณช่วยให้เราพัฒนา';

  @override
  String get reviewYes => 'ชอบ!';

  @override
  String get reviewNo => 'ไม่เชิง';

  @override
  String get reviewClose => 'ปิด';

  @override
  String get reviewThanksTitle => 'ขอบคุณที่บอกเรา';

  @override
  String get reviewThanksMessage => 'บอกเราว่าควรปรับปรุงอะไร แล้วเราจะดูให้';

  @override
  String get reviewWriteToUs => 'เขียนถึงเรา';

  @override
  String get soundsSettingsUnreadable =>
      'อ่านการตั้งค่าบันทึกคลิปไม่ได้ กำลังแสดงค่าเริ่มต้น';

  @override
  String get soundsSettingsNotSaved => 'บันทึกการตั้งค่าบันทึกคลิปไม่ได้';

  @override
  String get soundsSettingsSection => 'เสียงยามค่ำคืน';

  @override
  String get soundsSaveClips => 'บันทึกคลิป';

  @override
  String get soundsSaveClipsSubtitle =>
      'ไม่ว่าแบบไหน เสียงจะถูกจดไว้ และไฟล์บันทึกเสียงจะถูกส่งไปฝึก GoodNight';

  @override
  String get soundsQuestionsTitle => 'ช่วย Puff เรียนรู้';

  @override
  String soundsQuestionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'มีสามเสียงที่เราไม่แน่ใจ',
      two: 'มีสองเสียงที่เราไม่แน่ใจ',
      one: 'มีหนึ่งเสียงที่เราไม่แน่ใจ',
    );
    return '$_temp0';
  }

  @override
  String get soundsStopClip => 'หยุดคลิป';

  @override
  String get soundsPlayClip => 'เล่นคลิป';

  @override
  String get soundsQuestionsThanks => 'ขอบคุณ ช่วยให้ Puff เรียนรู้ได้';

  @override
  String get soundsYes => 'ใช่';

  @override
  String get soundsNo => 'ไม่ใช่';

  @override
  String get soundsWhatWasIt => 'เป็นเสียงอะไร';

  @override
  String get soundsSomethingElse => 'อย่างอื่น';

  @override
  String get soundsAskSnoring => 'นี่คือเสียงกรนไหม';

  @override
  String get soundsAskCough => 'นี่คือเสียงไอไหม';

  @override
  String get soundsAskSpeech => 'นี่คือเสียงพูดไหม';

  @override
  String get soundsAskNoise => 'นี่คือเสียงดังไหม';

  @override
  String get soundsKindSnoring => 'กรน';

  @override
  String get soundsKindCough => 'ไอ';

  @override
  String get soundsKindSpeech => 'ละเมอพูด';

  @override
  String get soundsKindNoise => 'เสียงดัง';

  @override
  String soundsSeconds(int seconds) {
    return '$seconds วิ';
  }

  @override
  String soundsGroupLine(String kind, String amount) {
    return '$kind · $amount';
  }

  @override
  String soundsGroupLineUnknown(String kind, String amount) {
    return '$kind · $amount · ไม่ทราบชนิด';
  }

  @override
  String get soundsChipAll => 'ทั้งหมด';

  @override
  String get soundsChipNoise => 'เสียงดัง';

  @override
  String get soundsNoClipsSnoring => 'ไม่มีคลิปเสียงกรนเหลือแล้ว';

  @override
  String get soundsNoClipsCough => 'ไม่มีคลิปเสียงไอเหลือแล้ว';

  @override
  String get soundsNoClipsSpeech => 'ไม่มีคลิปเสียงพูดเหลือแล้ว';

  @override
  String get soundsNoClipsNoise => 'ไม่มีคลิปเสียงดังเหลือแล้ว';

  @override
  String get soundsNoneSnoring => 'ไม่ได้ยินเสียงกรน';

  @override
  String get soundsNoneCough => 'ไม่ได้ยินเสียงไอ';

  @override
  String get soundsNoneSpeech => 'ไม่ได้ยินเสียงพูด';

  @override
  String get soundsNoneNoise => 'ไม่ได้ยินเสียงดัง';

  @override
  String soundsSpan(String from, String to) {
    return '$from–$to';
  }

  @override
  String get soundsPageTitle => 'เสียงยามค่ำคืน';

  @override
  String get soundsDeleteFailed => 'ลบคลิปไม่ได้ ลองอีกครั้ง';

  @override
  String get soundsNightGoneTitle => 'คืนนี้ไม่มีแล้ว';

  @override
  String get soundsNightGoneMessage => 'อาจถูกลบไปแล้ว';

  @override
  String get soundsBack => 'กลับ';

  @override
  String get soundsNightFailedTitle => 'เปิดคืนไม่ได้';

  @override
  String get soundsNightFailedMessage => 'กลับไปแล้วลองอีกครั้ง';

  @override
  String soundsHeaderClips(String night, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$night · $count คลิป',
    );
    return '$_temp0';
  }

  @override
  String soundsHeaderSounds(String night, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$night · $count เสียง',
    );
    return '$_temp0';
  }

  @override
  String get soundsClipsOff => 'บันทึกคลิปปิดอยู่ จึงเล่นเสียงเหล่านี้ไม่ได้';

  @override
  String get soundsSettingsLink => 'การตั้งค่า';

  @override
  String soundsMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'อีก $count เสียง',
    );
    return '$_temp0';
  }

  @override
  String get soundsPlay => 'เล่น';

  @override
  String get soundsDelete => 'ลบ';

  @override
  String soundsDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ลบ $count เสียงแล้ว',
      one: 'ลบคลิปแล้ว',
    );
    return '$_temp0';
  }

  @override
  String get soundsUndo => 'เลิกทำ';

  @override
  String soundsClipPlace(String time, int index, int total) {
    return '$time · $index จาก $total';
  }

  @override
  String get soundsClipNotPlayed => 'เล่นคลิปนี้ไม่ได้';

  @override
  String soundsDeleteSounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ลบ $count เสียง',
      one: 'ลบ',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardTitle => 'เสียง';

  @override
  String soundsCardShaded(String spans) {
    return 'ช่วงที่แรเงา: เสียงของคุณกำลังเล่น $spans';
  }

  @override
  String soundsCardPlayedSpan(String from, String to) {
    return '$from – $to';
  }

  @override
  String get soundsCardAllNight =>
      'เสียงของคุณเล่นทั้งคืน จึงไม่ได้ฟังเสียงในคืนนั้น';

  @override
  String get soundsCardListen => 'ฟังคืนนั้น';

  @override
  String get soundsCardSee => 'ดูเสียงในคืนนั้น';

  @override
  String soundsCardClips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count คลิป',
    );
    return '$_temp0';
  }

  @override
  String soundsCardSounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count เสียง',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardNone => 'ไม่มี';

  @override
  String get soundsCardWearable =>
      'หากต้องการฟังเสียงกรนและละเมอพูด ให้เริ่มคืนที่แท็บคืนนี้โดยวางโทรศัพท์บนเตียง';

  @override
  String get soundsCardQuiet =>
      'คืนที่เงียบสงบ ไม่ได้ยินเสียงกรน ไอ หรือละเมอพูด';

  @override
  String get soundsCardSnoring => 'กรน';

  @override
  String soundsCardCoughs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ไอ',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardTalking => 'ละเมอพูด';

  @override
  String soundsCardNoises(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'เสียงดัง',
    );
    return '$_temp0';
  }

  @override
  String soundsCardCount(String value, String label) {
    return '$value $label';
  }

  @override
  String get soundsActivityPause => 'หยุดชั่วคราว';

  @override
  String get soundsActivityPlay => 'เล่น';

  @override
  String get soundsActivityStop => 'หยุด';

  @override
  String get soundscapeMixSaved => 'บันทึกมิกซ์แล้ว';

  @override
  String get soundscapeMixNotSaved => 'บันทึกมิกซ์ไม่ได้';

  @override
  String get soundscapeTryAgain => 'ลองอีกครั้ง';

  @override
  String get soundscapeNotPlayed => 'เล่นเสียงไม่ได้';

  @override
  String soundscapeNotDownloadedNamed(String name) {
    return 'ดาวน์โหลด $name ไม่ได้';
  }

  @override
  String get soundscapeNotDownloaded => 'ดาวน์โหลดเสียงไม่ได้';

  @override
  String get soundscapeGettingSounds => 'กำลังโหลดเสียง';

  @override
  String get soundscapeStopSounds => 'หยุดเสียง';

  @override
  String get soundscapePlaySounds => 'เล่นเสียง';

  @override
  String get soundscapeSaveMix => 'บันทึกมิกซ์';

  @override
  String get soundscapeAllNight => 'ทั้งคืน';

  @override
  String get soundscapeTimerTitle => 'หยุดเสียงหลังจาก';

  @override
  String get soundscapeAllSoundsTitle => 'เสียงทั้งหมด';

  @override
  String get soundscapeAllSoundsMessage => 'แตะเสียงเพื่อเพิ่มลงในมิกซ์';

  @override
  String get soundscapeMixFullLead => 'มิกซ์ของคุณเต็มแล้ว';

  @override
  String soundscapeMixFullMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'มิกซ์ใส่ได้ $count เสียง: นำเสียงหนึ่งออกจากวงเพื่อเพิ่มเสียงอื่น',
    );
    return '$_temp0';
  }

  @override
  String soundscapeMinutesLeft(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'เหลือ $minutes นาที',
    );
    return '$_temp0';
  }

  @override
  String soundscapeControlLine(String title, String left) {
    return '$title · $left';
  }

  @override
  String soundscapeGetting(String title) {
    return 'กำลังโหลด $title';
  }

  @override
  String soundscapePause(String title) {
    return 'หยุด $title ชั่วคราว';
  }

  @override
  String soundscapePlay(String title) {
    return 'เล่น $title';
  }

  @override
  String get soundscapeCardTitle => 'เสียง';

  @override
  String soundscapeCardOn(String title, String timer) {
    return 'เสียง: $title, $timer';
  }

  @override
  String soundscapeCardOffLabel(String title) {
    return 'เสียง: $title, ปิด';
  }

  @override
  String get soundscapeCardOff => 'ปิด';

  @override
  String get soundscapeCardAllNight =>
      'เสียงของคุณเล่นทั้งคืน คืนนี้จึงจะไม่ฟังเสียงรอบตัว';

  @override
  String get soundscapePageFailedTitle => 'เปิดหน้าเสียงไม่ได้';

  @override
  String get soundscapePageFailedMessage => 'ปิดแอปแล้วเปิดใหม่';

  @override
  String get soundscapePageLabel => 'เสียง';

  @override
  String get soundscapePlaybackChannel => 'เสียง';

  @override
  String get soundscapePlaybackTitle => 'เสียงของคุณกำลังเล่น';

  @override
  String get soundscapeSaveMixTitle => 'บันทึกมิกซ์';

  @override
  String get soundscapeSaveMixMessage => 'ตั้งชื่อให้มิกซ์ของคุณ';

  @override
  String get soundscapeRenameMixTitle => 'เปลี่ยนชื่อมิกซ์';

  @override
  String get soundscapeRenameMixMessage => 'ตั้งชื่อใหม่ให้มิกซ์นี้';

  @override
  String get soundscapeMixNameLabel => 'ชื่อ';

  @override
  String get soundscapeMixNameSave => 'บันทึก';

  @override
  String get soundscapeMixRename => 'เปลี่ยนชื่อ';

  @override
  String get soundscapeMixDelete => 'ลบ';

  @override
  String get soundscapeMixDeleted => 'ลบมิกซ์แล้ว';

  @override
  String get soundscapeUndo => 'เลิกทำ';

  @override
  String get soundscapeMixNotDeleted => 'ลบมิกซ์ไม่ได้';

  @override
  String soundscapeMixesFull(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'คุณมีมิกซ์ที่บันทึกไว้ $count รายการ ลบหนึ่งรายการเพื่อบันทึกมิกซ์ใหม่',
    );
    return '$_temp0';
  }

  @override
  String get soundscapeMixOptionsHint => 'เปลี่ยนชื่อหรือลบ';

  @override
  String get subscriptionPlanMonthly => 'รายเดือน';

  @override
  String get subscriptionPlanYearly => 'รายปี';

  @override
  String get subscriptionPlanLifetime => 'ตลอดชีพ';

  @override
  String subscriptionPerMonth(String price) {
    return '$price/เดือน';
  }

  @override
  String subscriptionPerYear(String price) {
    return '$price/ปี';
  }

  @override
  String get subscriptionTitle => 'ใช้ GoodNight';

  @override
  String get subscriptionTitleTrial => 'ลองใช้ GoodNight ฟรี';

  @override
  String get subscriptionSubscribe => 'สมัครสมาชิก';

  @override
  String subscriptionTryFor(String price) {
    return 'ลองใช้ในราคา $price';
  }

  @override
  String subscriptionTermsMonthly(String price) {
    return '$price ต่ออายุทุกเดือนจนกว่าจะยกเลิก';
  }

  @override
  String subscriptionTermsYearly(String price) {
    return '$price ต่ออายุทุกปีจนกว่าจะยกเลิก';
  }

  @override
  String subscriptionTermsTrialMonthly(String trial, String price) {
    return 'ฟรี $trial จากนั้น $price ต่ออายุทุกเดือนจนกว่าจะยกเลิก';
  }

  @override
  String subscriptionTermsTrialYearly(String trial, String price) {
    return 'ฟรี $trial จากนั้น $price ต่ออายุทุกปีจนกว่าจะยกเลิก';
  }

  @override
  String subscriptionDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count วัน',
    );
    return '$_temp0';
  }

  @override
  String subscriptionWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count สัปดาห์',
    );
    return '$_temp0';
  }

  @override
  String subscriptionMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count เดือน',
    );
    return '$_temp0';
  }

  @override
  String subscriptionYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ปี',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTrialChip(String trial) {
    return 'ฟรี $trial';
  }

  @override
  String get subscriptionNoTrial => 'ไม่มีทดลองใช้';

  @override
  String get subscriptionToday => 'วันนี้';

  @override
  String get subscriptionTodayFree => 'ใช้ได้เต็มที่ ฟรี';

  @override
  String subscriptionDay(int day) {
    return 'วันที่ $day';
  }

  @override
  String get subscriptionReminderLine => 'เราจะเตือนก่อนหมดช่วงใช้ฟรีสองวัน';

  @override
  String get subscriptionCheckDate => 'ดูวันที่ในการตั้งค่า';

  @override
  String subscriptionChargeLine(String price) {
    return 'เริ่มเรียกเก็บ $price หากคุณไม่ยกเลิก';
  }

  @override
  String subscriptionTodayPaid(String price) {
    return '$price ใช้ได้เต็มที่';
  }

  @override
  String get subscriptionEveryMonth => 'ทุกเดือน';

  @override
  String get subscriptionEveryYear => 'ทุกปี';

  @override
  String subscriptionRenewsLine(String price) {
    return 'ต่ออายุ $price จนกว่าคุณจะยกเลิก';
  }

  @override
  String subscriptionNothingBefore(int day) {
    return 'ยกเลิกได้ทุกเมื่อ ไม่มีการเรียกเก็บเงินก่อนวันที่ $day';
  }

  @override
  String get subscriptionCancelInSettings => 'ยกเลิกได้ทุกเมื่อในการตั้งค่า';

  @override
  String subscriptionFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ทดลองใช้ฟรี $count วัน',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ทดลองใช้ฟรี $count สัปดาห์',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ทดลองใช้ฟรี $count เดือน',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ทดลองใช้ฟรี $count ปี',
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
    return 'แผน$trialPlanมี$trial แผน$planเริ่มวันนี้ในราคา $price';
  }

  @override
  String subscriptionWinBackElsewhere(
    String trialPlan,
    String length,
    String plan,
    String price,
  ) {
    return 'แผน$trialPlanใช้ฟรี $length แผน$planเริ่มวันนี้ในราคา $price';
  }

  @override
  String get subscriptionShieldTitle => 'ไม่เรียกเก็บเงิน';

  @override
  String subscriptionShieldLine(int day) {
    return 'ก่อนวันที่ $day';
  }

  @override
  String get subscriptionShieldCancelTitle => 'ยกเลิก';

  @override
  String get subscriptionShieldCancelLine => 'ได้ทุกเมื่อ';

  @override
  String subscriptionShieldRemind(int day, String price, int reminder) {
    return 'ฟรีถึงวันที่ $day จากนั้น $price หากคุณไม่ยกเลิก เราจะเตือนในวันที่ $reminder';
  }

  @override
  String subscriptionShieldCheckDate(int day, String price) {
    return 'ฟรีถึงวันที่ $day จากนั้น $price หากคุณไม่ยกเลิก ดูวันที่ในการตั้งค่า';
  }

  @override
  String subscriptionShieldFree(int day, String price) {
    return 'ฟรีถึงวันที่ $day จากนั้น $price หากคุณไม่ยกเลิก';
  }

  @override
  String subscriptionShieldMonthly(String price) {
    return '$price วันนี้ จากนั้นทุกเดือนจนกว่าคุณจะยกเลิก';
  }

  @override
  String subscriptionShieldYearly(String price) {
    return '$price วันนี้ จากนั้นทุกปีจนกว่าคุณจะยกเลิก';
  }

  @override
  String get subscriptionNothingToRestore => 'ไม่พบการสมัครสมาชิกที่จะกู้คืน';

  @override
  String get subscriptionNotEntitled =>
      'การซื้อสำเร็จแล้วแต่ยังไม่เปิดใช้งาน ลองกู้คืน';

  @override
  String get subscriptionPending =>
      'กำลังรอการอนุมัติ GoodNight จะเปิดเมื่ออนุมัติแล้ว';

  @override
  String get subscriptionOffline => 'คุณออฟไลน์อยู่ เชื่อมต่อแล้วลองอีกครั้ง';

  @override
  String get subscriptionStoreUnavailable => 'อุปกรณ์นี้ซื้อสินค้าไม่ได้';

  @override
  String get subscriptionPlanUnavailable => 'แผนนี้ไม่พร้อมใช้งานในตอนนี้';

  @override
  String get subscriptionAlreadyOwned => 'คุณมีแผนนี้อยู่แล้ว ลองกู้คืน';

  @override
  String get subscriptionFailed => 'เกิดข้อผิดพลาด ลองอีกครั้ง';

  @override
  String get subscriptionFinishFailed => 'ทำให้เสร็จไม่ได้ ลองอีกครั้ง';

  @override
  String get subscriptionTryAgain => 'ลองอีกครั้ง';

  @override
  String get subscriptionLastStep => 'ขั้นตอนสุดท้าย';

  @override
  String get subscriptionLoadFailedTitle => 'โหลดแผนไม่ได้';

  @override
  String get subscriptionLoadFailedMessage =>
      'ตรวจสอบการเชื่อมต่อแล้วลองอีกครั้ง';

  @override
  String get subscriptionRestore => 'กู้คืน';

  @override
  String get subscriptionRestoring => 'กำลังกู้คืน…';

  @override
  String get subscriptionTerms => 'ข้อกำหนด';

  @override
  String get subscriptionPrivacy => 'ความเป็นส่วนตัว';

  @override
  String get subscriptionReminderChannel => 'เตือนช่วงใช้ฟรี';

  @override
  String get subscriptionReminderChannelInfo =>
      'ข้อความสองวันก่อนช่วงใช้ฟรีสิ้นสุด';

  @override
  String get subscriptionReminderTitle => 'ช่วงใช้ฟรีจะสิ้นสุดในอีกสองวัน';

  @override
  String get subscriptionReminderBody =>
      'หากยกเลิกวันนี้จะไม่มีการเรียกเก็บเงิน';

  @override
  String subscriptionRowTitle(String plan) {
    return 'GoodNight $plan';
  }

  @override
  String subscriptionEnds(String date) {
    return 'สิ้นสุด $date';
  }

  @override
  String subscriptionFreeUntil(String date) {
    return 'ใช้ฟรีถึง $date';
  }

  @override
  String subscriptionFreeUntilThen(String date, String price) {
    return 'ใช้ฟรีถึง $date จากนั้น $price';
  }

  @override
  String subscriptionRenews(String date) {
    return 'ต่ออายุ $date';
  }

  @override
  String subscriptionRenewsAt(String date, String price) {
    return 'ต่ออายุ $date ในราคา $price';
  }

  @override
  String get subscriptionBillingIssue =>
      'สโตร์เรียกเก็บเงินครั้งล่าสุดไม่สำเร็จ อัปเดตได้ในจัดการการสมัครสมาชิก';

  @override
  String get subscriptionManageFailed => 'เปิดหน้าการสมัครสมาชิกของสโตร์ไม่ได้';

  @override
  String get subscriptionSection => 'การสมัครสมาชิก';

  @override
  String get subscriptionManage => 'จัดการการสมัครสมาชิก';

  @override
  String get subscriptionDeleteTitle => 'คุณมีการสมัครสมาชิกที่ใช้งานอยู่';

  @override
  String get subscriptionDeleteMessage =>
      'การลบบัญชีไม่ได้ยกเลิกการสมัครสมาชิก สโตร์จะเรียกเก็บเงินต่อจนกว่าคุณจะยกเลิกที่นั่น';

  @override
  String get subscriptionDeleteContinue => 'ลบต่อ';

  @override
  String subscriptionStartFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'เริ่มใช้ฟรี $count วัน',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'เริ่มใช้ฟรี $count สัปดาห์',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'เริ่มใช้ฟรี $count เดือน',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'เริ่มใช้ฟรี $count ปี',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ใช้ได้เต็มที่ ฟรี $count วัน',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ใช้ได้เต็มที่ ฟรี $count สัปดาห์',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ใช้ได้เต็มที่ ฟรี $count เดือน',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ใช้ได้เต็มที่ ฟรี $count ปี',
    );
    return '$_temp0';
  }

  @override
  String subscriptionWinBackChip(String length) {
    return 'ยินดีต้อนรับกลับ · ฟรี $length';
  }

  @override
  String subscriptionNothingBeforeDate(String date) {
    return 'ยกเลิกได้ทุกเมื่อ ไม่มีการเรียกเก็บเงินก่อน $date';
  }

  @override
  String subscriptionShieldLineDate(String date) {
    return 'ก่อน $date';
  }

  @override
  String subscriptionShieldRemindDate(
    String date,
    String price,
    String reminder,
  ) {
    return 'ฟรีถึง $date จากนั้น $price หากคุณไม่ยกเลิก เราจะเตือนใน $reminder';
  }

  @override
  String subscriptionShieldCheckSettingsDate(String date, String price) {
    return 'ฟรีถึง $date จากนั้น $price หากคุณไม่ยกเลิก ดูวันที่ในการตั้งค่า';
  }

  @override
  String subscriptionShieldFreeDate(String date, String price) {
    return 'ฟรีถึง $date จากนั้น $price หากคุณไม่ยกเลิก';
  }

  @override
  String sunUpSince(String time) {
    return 'พระอาทิตย์ขึ้นตั้งแต่ $time';
  }

  @override
  String sunUpSinceAbout(String time) {
    return 'พระอาทิตย์ขึ้นตั้งแต่ราว $time';
  }

  @override
  String sunSunriseAt(String time) {
    return 'พระอาทิตย์ขึ้นเวลา $time';
  }

  @override
  String sunSunriseAtAbout(String time) {
    return 'พระอาทิตย์ขึ้นราว $time';
  }

  @override
  String get sunDaylightNow => 'รับแสงแดดสิบนาทีตอนนี้ช่วยให้คุณหลับคืนนี้';

  @override
  String get sunDaylightSoon =>
      'รับแสงแดดสิบนาทีไม่นานหลังจากนั้นช่วยให้คุณหลับคืนนี้';

  @override
  String get sunSection => 'ดวงอาทิตย์และท้องฟ้า';

  @override
  String get sunEstimated => 'เวลาดวงอาทิตย์เป็นค่าประมาณ';

  @override
  String get sunAllowLocationMessage =>
      'อนุญาตตำแหน่งเพื่อดูเวลาพระอาทิตย์ขึ้นและตกของคุณเอง';

  @override
  String get sunAllowLocation => 'อนุญาตตำแหน่ง';

  @override
  String get sunTimes => 'เวลาดวงอาทิตย์';

  @override
  String get sunNotKnownYet => 'ยังไม่ทราบ';

  @override
  String get sunUpAllDay => 'พระอาทิตย์ไม่ตกทั้งวัน';

  @override
  String get sunDownAllDay => 'พระอาทิตย์ไม่ขึ้นทั้งวัน';

  @override
  String sunAllDayFromTimeZone(String times) {
    return '$times จากเขตเวลาของคุณ';
  }

  @override
  String sunTimesFromTimeZone(String sunrise, String sunset) {
    return 'ราว $sunrise และ $sunset จากเขตเวลาของคุณ';
  }

  @override
  String get sunFromLocation => 'จากตำแหน่งของคุณ';

  @override
  String sunTimesValue(String sunrise, String sunset) {
    return '$sunrise · $sunset';
  }

  @override
  String get tonightGoodMorning => 'อรุณสวัสดิ์';

  @override
  String get tonightGoodAfternoon => 'สวัสดีตอนบ่าย';

  @override
  String get tonightGoodEvening => 'สวัสดีตอนเย็น';

  @override
  String get tonightCheckIn => 'บันทึกความรู้สึก';

  @override
  String get tonightSeeNight => 'ดูคืนของฉัน';

  @override
  String get tonightStartSleep => 'เริ่มนอน';

  @override
  String tonightSourceAppleWatch(String source) {
    return 'Apple Watch · ผ่าน $source';
  }

  @override
  String tonightSourceWatch(String source) {
    return 'นาฬิกาของคุณ · ผ่าน $source';
  }

  @override
  String get tonightTitle => 'คืนนี้';

  @override
  String tonightLastNightScore(int score) {
    return 'เมื่อคืน $score';
  }

  @override
  String get tonightAllowMicrophone => 'อนุญาตไมโครโฟน';

  @override
  String tonightNoPhoneWatch(String link) {
    return 'คืนของคุณมาจากนาฬิกา $link เพื่อวัดด้วยโทรศัพท์ด้วย';
  }

  @override
  String tonightNoPhoneJournal(String link) {
    return 'คืนของคุณมาจากสมุดบันทึก $link เพื่อวัดด้วยโทรศัพท์';
  }

  @override
  String get tonightLastNight => 'เมื่อคืน';

  @override
  String tonightTimeRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get tonightAsleep => 'หลับ';

  @override
  String get tonightInBed => 'บนเตียง';

  @override
  String get tonightToFallAsleep => 'ก่อนหลับ';

  @override
  String get tonightEstimated => 'ประมาณจากโทรศัพท์';

  @override
  String get tonightTargetsSaveFailed => 'บันทึกเป้าหมายการนอนไม่ได้';

  @override
  String get tonightBedSheetTitle => 'เวลาเข้านอน';

  @override
  String tonightBedOutOfRange(String earliest, String latest) {
    return 'เวลาเข้านอนต้องอยู่ระหว่าง $earliest ถึง $latest';
  }

  @override
  String get tonightSave => 'บันทึก';

  @override
  String get trackedNightWakeUpBy => 'ตื่นก่อน';

  @override
  String trackedNightWakeUpByTime(String time) {
    return 'ตื่นก่อน $time';
  }

  @override
  String get trackedNightAlarmOff => 'ปิด';

  @override
  String get trackedNightAlarmTonight => 'นาฬิกาปลุกคืนนี้';

  @override
  String get trackedNightWindowOff => 'ปิด';

  @override
  String trackedNightAlarmTooLate(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'ปลุกได้ไม่เกิน $hours ชั่วโมงหลังเริ่ม',
    );
    return '$_temp0';
  }

  @override
  String trackedNightSmartWindow(String from, String wake) {
    return 'ระหว่าง $from ถึง $wake ตอนที่คุณหลับตื้นที่สุด';
  }

  @override
  String get trackedNightAlarmNotificationsOff =>
      'การแจ้งเตือนปิดอยู่: เลื่อนปลุกและหยุดได้ในแอปเท่านั้น';

  @override
  String get trackedNightNoAlarmTonight =>
      'คืนนี้ไม่มีนาฬิกาปลุก จบคืนเองในตอนเช้า';

  @override
  String get trackedNightWakeSheetMessage =>
      'ปลุกอัจฉริยะอาจปลุกเร็วขึ้น แต่ไม่ช้ากว่าเดิม';

  @override
  String trackedNightWakeTooLate(int hours, String latest) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other:
          'ปลุกได้ไม่เกิน $hours ชั่วโมงหลังเริ่ม ตอนนี้ช้าที่สุดคือ $latest',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightSave => 'บันทึก';

  @override
  String get trackedNightCheckInOpenFailedTitle => 'เปิดคืนไม่ได้';

  @override
  String get trackedNightCheckInOpenFailedMessage => 'กลับไปแล้วลองอีกครั้ง';

  @override
  String get trackedNightBack => 'กลับ';

  @override
  String get trackedNightFinishFailed => 'จบคืนไม่ได้ ลองอีกครั้ง';

  @override
  String get trackedNightFinishFailedLater =>
      'จบคืนไม่ได้ ลองอีกครั้ง หรือกลับไปก่อน: คืนจะจบเมื่อเปิด GoodNight ครั้งถัดไป';

  @override
  String get trackedNightBackToTonight => 'กลับไปคืนนี้';

  @override
  String get trackedNightGoodMorning => 'อรุณสวัสดิ์';

  @override
  String get trackedNightHowDoYouFeel => 'คุณรู้สึกอย่างไร';

  @override
  String trackedNightCheckInNight(String night, String start, String end) {
    return '$night · $start – $end';
  }

  @override
  String get trackedNightNoteLabel => 'โน้ต';

  @override
  String get trackedNightNoteHint => 'มีอะไรเกี่ยวกับคืนนี้ไหม (ไม่บังคับ)';

  @override
  String get trackedNightSeeMyNight => 'ดูคืนของฉัน';

  @override
  String get trackedNightTagsTonight => 'คืนนี้';

  @override
  String trackedNightTagsHealthSource(String store) {
    return 'การออกกำลังกายและจำนวนก้าวมาจาก $store';
  }

  @override
  String get trackedNightTagsTitle => 'แท็ก';

  @override
  String get trackedNightTagsEdit => 'แก้ไข';

  @override
  String get trackedNightTagsNone => 'คืนนี้ไม่มีแท็ก';

  @override
  String trackedNightWorkoutAt(String time) {
    return 'ออกกำลังกาย $time';
  }

  @override
  String trackedNightWorkoutFrom(String time, String store) {
    return 'การออกกำลังกายเวลา $time มาจาก $store';
  }

  @override
  String get trackedNightDone => 'เสร็จ';

  @override
  String get trackedNightDeleteFailed => 'ลบคืนไม่ได้ ลองอีกครั้ง';

  @override
  String get trackedNightAnswerSaveFailed => 'บันทึกคำตอบไม่ได้ ลองอีกครั้ง';

  @override
  String get trackedNightTagsSaveFailed => 'บันทึกแท็กไม่ได้ ลองอีกครั้ง';

  @override
  String get trackedNightGoneTitle => 'คืนนี้ไม่มีแล้ว';

  @override
  String get trackedNightGoneMessage => 'อาจถูกลบไปแล้ว';

  @override
  String trackedNightStoppedPartial(String time) {
    return 'หยุดเมื่อ $time · คืนไม่ครบ';
  }

  @override
  String get trackedNightWhy => 'ทำไม';

  @override
  String get trackedNightSources => 'แหล่งข้อมูล';

  @override
  String get trackedNightHowWeMeasure => 'วิธีที่เราวัด';

  @override
  String trackedNightInterruptedBanner(String time) {
    return 'GoodNight หยุดเมื่อ $time ช่วงที่เหลือของคืนจึงไม่ได้วัด นี่คือสิ่งที่เก็บได้';
  }

  @override
  String get trackedNightNoMovementTitle => 'ไม่รับรู้การขยับ';

  @override
  String get trackedNightNoMovementMessage =>
      'คืนนี้ วางโทรศัพท์คว่ำหน้าบนที่นอน ข้างหมอนของคุณ';

  @override
  String get trackedNightStages => 'ระยะการนอน';

  @override
  String trackedNightMeasuredSpan(String start, String end) {
    return 'วัดแล้ว $start – $end';
  }

  @override
  String trackedNightInBed(String duration) {
    return 'อยู่บนเตียง $duration';
  }

  @override
  String get trackedNightFeltAwful => 'คุณรู้สึกแย่มาก';

  @override
  String get trackedNightFeltPoor => 'คุณรู้สึกไม่ดี';

  @override
  String get trackedNightFeltOkay => 'คุณรู้สึกพอใช้';

  @override
  String get trackedNightFeltGood => 'คุณรู้สึกดี';

  @override
  String get trackedNightFeltGreat => 'คุณรู้สึกดีมาก';

  @override
  String get trackedNightDeleteNight => 'ลบคืน';

  @override
  String trackedNightAsleepUntil(String time) {
    return 'หลับถึง $time';
  }

  @override
  String get trackedNightTimeAsleep => 'เวลาที่หลับ';

  @override
  String get trackedNightFellAsleepIn => 'เวลาก่อนหลับ';

  @override
  String get trackedNightNotRecorded => 'ไม่ได้บันทึก';

  @override
  String get trackedNightNeverSettled => 'ไม่ได้หลับ';

  @override
  String get trackedNightEfficiency => 'ประสิทธิภาพ';

  @override
  String trackedNightEfficiencyValue(int percent) {
    return '$percent%';
  }

  @override
  String get trackedNightWokeUp => 'ตื่นกลางดึก';

  @override
  String trackedNightAwakenings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ครั้ง',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightLowestHeartRate => 'อัตราการเต้นของหัวใจต่ำสุด';

  @override
  String trackedNightHeartRateValue(int rate) {
    return '$rate ครั้ง/นาที';
  }

  @override
  String get trackedNightHeartRateVariability =>
      'ความแปรปรวนของอัตราการเต้นของหัวใจ';

  @override
  String trackedNightHrvValue(int milliseconds) {
    return '$milliseconds มิลลิวินาที';
  }

  @override
  String get trackedNightHowWeMeasureMessage =>
      'ระยะการนอนจากโทรศัพท์เป็นค่าประมาณ';

  @override
  String get trackedNightGotIt => 'เข้าใจแล้ว';

  @override
  String get trackedNightMovementTitle => 'การขยับ';

  @override
  String get trackedNightMovementBody =>
      'บนที่นอน โทรศัพท์รับรู้เมื่อคุณพลิกตัว ช่วงที่นิ่งนานนับเป็นหลับตื้นหรือหลับลึก';

  @override
  String get trackedNightSoundTitle => 'เสียง';

  @override
  String get trackedNightSoundBody => 'ไมโครโฟนฟังว่าห้องดังแค่ไหน';

  @override
  String get trackedNightEstimateTitle => 'เป็นค่าประมาณ ไม่ใช่การวินิจฉัย';

  @override
  String get trackedNightEstimateBody =>
      'โทรศัพท์มองไม่เห็นการนอนช่วง REM นาฬิกาที่มีเซนเซอร์วัดอัตราการเต้นของหัวใจวัดได้ใกล้เคียงกว่า';

  @override
  String trackedNightSourcesMessage(String watch, String store) {
    return '$watch วัดคืนนี้ GoodNight อ่านจาก $store';
  }

  @override
  String trackedNightSourcesStages(String watch) {
    return 'จาก $watch ซึ่งวัดด้วยอัตราการเต้นของหัวใจ';
  }

  @override
  String trackedNightSourcesTimesOnly(String watch) {
    return '$watch ให้เวลานอนของคุณ ไม่มีระยะการนอน';
  }

  @override
  String get trackedNightSourcesHeartRateTitle => 'อัตราการเต้นของหัวใจ';

  @override
  String trackedNightSourcesHeartRate(String watch, String store) {
    return 'จาก $watch อ่านจาก $store';
  }

  @override
  String get trackedNightSourcesSoundsTitle => 'เสียง';

  @override
  String get trackedNightSourcesSoundsPhone => 'จากโทรศัพท์บนเตียงของคุณ';

  @override
  String get trackedNightSourcesSoundsNone =>
      'เริ่มคืนที่แท็บคืนนี้โดยวางโทรศัพท์บนเตียง เพื่อฟังเสียงกรนและละเมอพูด';

  @override
  String get trackedNightSourcePhoneLowSignal =>
      'โทรศัพท์ · มีแค่เวลา ไม่มีระยะการนอน';

  @override
  String get trackedNightSourcePhoneTimes => 'โทรศัพท์ · มีแค่เวลา';

  @override
  String get trackedNightSourcePhoneStages => 'โทรศัพท์ · ระยะการนอนโดยประมาณ';

  @override
  String get trackedNightSourceManual => 'ป้อนเอง · มีแค่เวลา';

  @override
  String trackedNightSourceHealthTimes(String store) {
    return '$store · มีแค่เวลา';
  }

  @override
  String trackedNightSourceWatch(String watch, String store) {
    return '$watch · ผ่าน $store';
  }

  @override
  String trackedNightSourceWatchTimes(String watch, String store) {
    return '$watch · ผ่าน $store · มีแค่เวลา';
  }

  @override
  String trackedNightTitle(String weekday) {
    return 'คืน$weekday';
  }

  @override
  String trackedNightOlderTitle(String weekday, String date) {
    return '$weekday $date';
  }

  @override
  String get trackedNightScorePartial => 'บางส่วน';

  @override
  String get trackedNightScorePoor => 'ไม่ดี';

  @override
  String get trackedNightScoreFair => 'พอใช้';

  @override
  String get trackedNightScoreGood => 'ดี';

  @override
  String get trackedNightScoreGreat => 'ดีมาก';

  @override
  String get trackedNightScoreTooShort => 'สั้นเกินไป';

  @override
  String get trackedNightMicrophoneDenied =>
      'เปิดไมโครโฟนในการตั้งค่าเพื่อวัดคืน';

  @override
  String get trackedNightAlarmUnsupported =>
      'โทรศัพท์เครื่องนี้ตั้งนาฬิกาปลุกไม่ได้ ปิดนาฬิกาปลุกสำหรับคืนนี้';

  @override
  String get trackedNightStartFailed => 'เริ่มคืนไม่ได้ ลองอีกครั้ง';

  @override
  String get trackedNightNotificationsOffTitle => 'การแจ้งเตือนปิดอยู่';

  @override
  String get trackedNightNotificationsOffMessage =>
      'นาฬิกาปลุกยังดังอยู่ แต่หน้าจอล็อกจะไม่มีปุ่มเลื่อนปลุกหรือหยุด เปิดการแจ้งเตือนเพื่อหยุดจากหน้าจอล็อก';

  @override
  String get trackedNightTurnOn => 'เปิด';

  @override
  String get trackedNightStartAnyway => 'เริ่มเลย';

  @override
  String get trackedNightSetupTitle => 'ก่อนนอน';

  @override
  String get trackedNightPlacementTitle => 'โทรศัพท์บนที่นอน';

  @override
  String get trackedNightPlacementMessage =>
      'ข้างหมอน คว่ำหน้าลง รับรู้การขยับและฟังเสียงในห้อง';

  @override
  String get trackedNightCharging => 'กำลังชาร์จ พร้อมสำหรับคืนนี้แล้ว';

  @override
  String get trackedNightPlugInTitle => 'เสียบที่ชาร์จ';

  @override
  String get trackedNightPlugInMessage => 'การวัดทั้งคืนใช้แบตเตอรี่มาก';

  @override
  String get trackedNightStart => 'เริ่ม';

  @override
  String get trackedNightShortTitle => 'สั้นไปหน่อย';

  @override
  String trackedNightShortMessage(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes นาทีสั้นเกินกว่าจะวัดคืนได้ ทิ้งคืนนี้ไหม',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightDiscard => 'ทิ้ง';

  @override
  String get trackedNightKeepIt => 'เก็บไว้';

  @override
  String get trackedNightDiscardFailed => 'ทิ้งคืนนี้ไม่ได้';

  @override
  String trackedNightNotKept(String day) {
    return 'ไม่ได้เก็บไว้ เพราะคุณมีคืนของวันที่ $day อยู่แล้ว';
  }

  @override
  String get trackedNightNoAlarm => 'ไม่มีนาฬิกาปลุก';

  @override
  String trackedNightSmartFrom(String time) {
    return 'ปลุกอัจฉริยะตั้งแต่ $time';
  }

  @override
  String trackedNightRingsAgainAt(String time) {
    return 'ปลุกอีกครั้งเวลา $time';
  }

  @override
  String trackedNightWakeUpByRangAt(String wake, String rang) {
    return 'ตื่นก่อน $wake · ปลุกเมื่อ $rang';
  }

  @override
  String trackedNightRangAt(String time) {
    return 'ปลุกเมื่อ $time';
  }

  @override
  String get trackedNightSnoozed => 'เลื่อนปลุกแล้ว';

  @override
  String trackedNightSnooze(String duration) {
    return 'เลื่อนปลุก $duration';
  }

  @override
  String get trackedNightNoSnoozesLeft => 'เลื่อนปลุกครบแล้ว';

  @override
  String get trackedNightHoldToStop => 'กดค้างเพื่อหยุด';
}
