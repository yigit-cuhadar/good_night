// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get accountDeleteRemovesData => 'Dữ liệu của bạn trong ứng dụng';

  @override
  String accountDeleteRemovesSignIn(String email) {
    return 'Thông tin đăng nhập ($email)';
  }

  @override
  String get accountDeleteSubscriptionNote =>
      'Việc này không hủy gói đăng ký: bạn vẫn bị tính phí qua kho ứng dụng cho đến khi hủy ở đó.';

  @override
  String get accountDeleteTitle => 'Xóa tài khoản';

  @override
  String get accountDeleteGuestTitle => 'Xóa dữ liệu của tôi';

  @override
  String get accountDeleteIntro =>
      'Thao tác này xóa vĩnh viễn khỏi máy chủ của chúng tôi, ngay lập tức:';

  @override
  String get accountDeleteAfter => 'Bạn sẽ bị đăng xuất. Không thể hoàn tác.';

  @override
  String get accountDeleteAlmostDone =>
      'Sắp xong: dữ liệu đã bị xóa, nhưng thông tin đăng nhập thì chưa. Hãy thử lại để hoàn tất.';

  @override
  String get accountDeleteFinish => 'Thử lại';

  @override
  String get accountDeleteConfirmTitle => 'Xóa tất cả?';

  @override
  String get accountDeleteConfirmBody => 'Dữ liệu của bạn sẽ mất vĩnh viễn.';

  @override
  String get accountDeleteConfirmAppleBody =>
      'Dữ liệu của bạn sẽ mất vĩnh viễn. Đăng nhập bằng Apple để xác nhận.';

  @override
  String get accountDeleteConfirm => 'Xóa';

  @override
  String get accountDeleteSignInTitle => 'Xác nhận là bạn';

  @override
  String get accountDeletePasswordBody => 'Nhập mật khẩu để xóa tài khoản.';

  @override
  String get accountDeleteSignInBody => 'Đăng nhập lại để xóa tài khoản.';

  @override
  String get accountDeleteSignInGoogleBody =>
      'Đăng nhập lại bằng Google để xóa tài khoản.';

  @override
  String get accountDeleteSignInAppleBody =>
      'Đăng nhập lại bằng Apple để xóa tài khoản.';

  @override
  String get accountDeleteSignInOr => 'hoặc';

  @override
  String get accountDeleteUnavailable =>
      'Chưa thể xóa tài khoản, nên chưa có gì bị xóa.';

  @override
  String get accountDeleteOffline =>
      'Bạn đang ngoại tuyến, nên chưa có gì bị xóa. Hãy kết nối internet và thử lại.';

  @override
  String get accountDeletePasswordWrong => 'Mật khẩu không đúng';

  @override
  String get accountDeleteOtherAccount =>
      'Đây là tài khoản khác. Hãy đăng nhập bằng tài khoản bạn dùng ở đây.';

  @override
  String get accountDeleteTooManyRequests =>
      'Quá nhiều lần thử. Hãy thử lại sau';

  @override
  String get accountDeleteFailed => 'Không thể xóa dữ liệu. Hãy thử lại';

  @override
  String get accountPrivacyTitle => 'Quyền riêng tư';

  @override
  String get accountPrivacyShareUsage => 'Chia sẻ dữ liệu sử dụng';

  @override
  String get accountPrivacyShareUsageInfo =>
      'Sử dụng, báo cáo lỗi và kết quả các đêm';

  @override
  String get accountPrivacyPolicy => 'Chính sách quyền riêng tư';

  @override
  String get accountPrivacySaveFailed => 'Không thể lưu lựa chọn. Hãy thử lại';

  @override
  String get accountDeleteAlmostDoneTitle => 'Sắp xong';

  @override
  String get accountDeleteAlmostDoneBody =>
      'dữ liệu đã bị xóa, nhưng thông tin đăng nhập thì chưa. Hãy thử lại để hoàn tất.';

  @override
  String get accountKeepNightsTitle => 'Giữ lại các đêm';

  @override
  String get accountKeepNightsMessage =>
      'Tài khoản giữ lại các đêm của bạn khi bạn đổi điện thoại.';

  @override
  String get accountDeletedTitle => 'Đã xóa tài khoản';

  @override
  String get accountDeletedMessage =>
      'Các đêm của bạn đã bị xóa khỏi điện thoại này và máy chủ của chúng tôi.';

  @override
  String get accountDeletedStartAgain => 'Bắt đầu lại';

  @override
  String get accountSettingsTitle => 'Cài đặt';

  @override
  String get accountSettingsAccount => 'Tài khoản';

  @override
  String get accountSettingsHelp => 'Trợ giúp';

  @override
  String get accountSettingsHelpFeedback => 'Trợ giúp và góp ý';

  @override
  String get accountSettingsDataPrivacy => 'Dữ liệu và quyền riêng tư';

  @override
  String get accountCreate => 'Tạo tài khoản';

  @override
  String get accountCreateInfo => 'Giữ lại các đêm khi đổi điện thoại';

  @override
  String get accountSignIn => 'Đăng nhập';

  @override
  String get accountSignedIn => 'Đã đăng nhập';

  @override
  String get accountSignOut => 'Đăng xuất';

  @override
  String get accountMethodEmail => 'Email';

  @override
  String get accountShareAnalytics => 'Chia sẻ phân tích sử dụng';

  @override
  String get accountShareAnalyticsInfoAppleHealth =>
      'Không bao giờ có giá trị từ Apple Health hay bản ghi âm';

  @override
  String get accountShareAnalyticsInfoHealthConnect =>
      'Không bao giờ có giá trị từ Health Connect hay bản ghi âm';

  @override
  String get alarmNotificationTitle => 'Chào buổi sáng';

  @override
  String get alarmNotificationSnooze => 'Báo lại';

  @override
  String get alarmNotificationStop => 'Dừng';

  @override
  String get alarmChannel => 'Báo thức';

  @override
  String get alarmSettingsUnreadable =>
      'Không đọc được cài đặt báo thức. Đang hiển thị mặc định.';

  @override
  String get alarmSettingsNotSaved => 'Không lưu được cài đặt báo thức.';

  @override
  String get alarmSection => 'Báo thức';

  @override
  String get alarmNotificationsOffLead => 'Thông báo đang tắt:';

  @override
  String get alarmNotificationsOffMessage =>
      'Báo lại và Dừng chỉ có trong ứng dụng.';

  @override
  String get alarmTurnOn => 'Bật';

  @override
  String get alarmSmartWindow => 'Khung giờ thông minh';

  @override
  String get alarmSmartWindowOff => 'Reo đúng giờ thức dậy';

  @override
  String get alarmSmartWindowOn => 'Nơi bắt đầu Chuẩn bị đêm';

  @override
  String get alarmSmartWindowMessage => 'Chuẩn bị đêm bắt đầu từ đây mỗi đêm.';

  @override
  String get alarmSnooze => 'Báo lại';

  @override
  String get alarmSnoozeMessage => 'Bao lâu thì báo thức reo lại.';

  @override
  String get alarmSnoozeLimit => 'Giới hạn báo lại';

  @override
  String get alarmSnoozeLimitMessage =>
      'Sau lần báo lại cuối, báo thức chỉ còn nút Dừng.';

  @override
  String get alarmOff => 'Tắt';

  @override
  String get alarmNoLimit => 'Không giới hạn';

  @override
  String alarmSnoozes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lần báo lại',
    );
    return '$_temp0';
  }

  @override
  String get announcementsChannelName => 'Tin từ GoodNight';

  @override
  String get announcementsChannelDescription =>
      'Âm thanh mới, tính năng và mẹo hay.';

  @override
  String get appTitle => 'GoodNight';

  @override
  String get appStartFailedTitle => 'Không thể khởi động';

  @override
  String get appStartFailedMessage => 'Kiểm tra kết nối và thử lại.';

  @override
  String get appTryAgain => 'Thử lại';

  @override
  String get authSignIn => 'Đăng nhập';

  @override
  String get authSignUp => 'Tạo tài khoản';

  @override
  String get authSignInWithEmail => 'Đăng nhập bằng email';

  @override
  String get authEmail => 'Email';

  @override
  String get authPassword => 'Mật khẩu';

  @override
  String get authForgotPassword => 'Quên mật khẩu?';

  @override
  String get authSwitchToSignUp => 'Chưa có tài khoản? Tạo ngay';

  @override
  String get authSwitchToSignIn => 'Đã có tài khoản? Đăng nhập';

  @override
  String get authContinueWithGoogle => 'Tiếp tục với Google';

  @override
  String get authContinueWithApple => 'Tiếp tục với Apple';

  @override
  String get authUseEmail => 'Dùng email';

  @override
  String get authOtherOptions => 'Cách khác';

  @override
  String get authContinueAsGuest => 'Tiếp tục với tư cách khách';

  @override
  String get authSigningIn => 'Đang đăng nhập…';

  @override
  String authTerms(String terms, String privacy) {
    return 'Khi tiếp tục, bạn đồng ý với $terms và $privacy.';
  }

  @override
  String get authTermsLink => 'Điều khoản';

  @override
  String get authPrivacyLink => 'Chính sách quyền riêng tư';

  @override
  String get authInvalidEmail => 'Nhập email hợp lệ';

  @override
  String get authShortPassword => 'Dùng ít nhất 6 ký tự';

  @override
  String get authResetSent => 'Đã gửi email đặt lại mật khẩu';

  @override
  String get authSignInFailed => 'Chưa đăng nhập xong. Hãy thử lại.';

  @override
  String get authLinkFailed => 'Không thể đăng nhập. Hãy thử lại.';

  @override
  String get authNotNow => 'Để sau';

  @override
  String get authReplaceGuestTitle => 'Dùng tài khoản hiện có?';

  @override
  String get authReplaceGuestBody =>
      'Các đêm trên điện thoại này vẫn được giữ. Từ giờ sẽ dùng cài đặt của tài khoản đó.';

  @override
  String get authReplaceGuestConfirm => 'Dùng tài khoản hiện có';

  @override
  String get authVerifyEmailTitle => 'Kiểm tra email';

  @override
  String get authVerifyEmailBody =>
      'Nhấn vào liên kết chúng tôi đã gửi để hoàn tất tạo tài khoản. Ứng dụng sẽ tiếp tục ngay khi được xác nhận.';

  @override
  String get authSentTo => 'Đã gửi tới';

  @override
  String get authWaitingForVerification => 'Đang chờ xác nhận…';

  @override
  String get authResendEmail => 'Gửi lại email';

  @override
  String authResendIn(String seconds) {
    return 'Gửi lại sau $seconds giây';
  }

  @override
  String get authEmailSent => 'Đã gửi email';

  @override
  String get authUseAnotherAccount => 'Dùng email khác';

  @override
  String get authChangeEmailTitle => 'Đổi email';

  @override
  String get authChangeEmailBody =>
      'Chúng tôi sẽ gửi liên kết mới. Dữ liệu của bạn vẫn ở tài khoản này.';

  @override
  String get authNewEmail => 'Email mới';

  @override
  String get authSendLink => 'Gửi liên kết';

  @override
  String get authSignOutInstead => 'Đăng xuất';

  @override
  String get authVerificationFailed => 'Đã có lỗi. Hãy thử lại.';

  @override
  String get authTooManyEmails => 'Chờ một phút trước khi gửi email khác.';

  @override
  String get authErrorWrongCredentials => 'Email hoặc mật khẩu không đúng';

  @override
  String get authErrorEmailInUse => 'Email này đã được đăng ký';

  @override
  String get authErrorWeakPassword => 'Mật khẩu quá yếu';

  @override
  String get authErrorInvalidEmail => 'Địa chỉ email không hợp lệ';

  @override
  String get authErrorRecentLogin => 'Đăng nhập lại để tiếp tục';

  @override
  String get authErrorSignIn => 'Không thể đăng nhập. Hãy thử lại';

  @override
  String get authErrorGeneric => 'Đã có lỗi. Hãy thử lại';

  @override
  String get authSignInWithApple => 'Đăng nhập bằng Apple';

  @override
  String get authEmailHint => 'ban@example.com';

  @override
  String get authPasswordHint => 'Ít nhất 6 ký tự';

  @override
  String get authOrWithEmail => 'hoặc bằng email';

  @override
  String get backupNotYet => 'Chưa sao lưu';

  @override
  String get backupJustNow => 'Đã sao lưu · vừa xong';

  @override
  String backupMinutesAgo(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Đã sao lưu · $minutes phút trước',
    );
    return '$_temp0';
  }

  @override
  String backupHoursAgo(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Đã sao lưu · $hours giờ trước',
    );
    return '$_temp0';
  }

  @override
  String get backupYesterday => 'Đã sao lưu · hôm qua';

  @override
  String backupDaysAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Đã sao lưu · $days ngày trước',
    );
    return '$_temp0';
  }

  @override
  String get backupExport => 'Xuất các đêm của tôi';

  @override
  String get backupExportInfo => 'Tóm tắt từng đêm, dạng CSV và JSON';

  @override
  String get backupDeleteAll => 'Xóa mọi đêm';

  @override
  String get backupDeleteAllTitle => 'Xóa mọi đêm?';

  @override
  String get backupDeleteAllMessage =>
      'Mọi đêm, đoạn ghi âm và nhật ký sẽ bị xóa, trên điện thoại này và máy chủ của chúng tôi. Tài khoản và cài đặt vẫn được giữ.';

  @override
  String get backupDeleteAllFailed => 'Không thể xóa mọi đêm. Hãy thử lại.';

  @override
  String get backupExportFailed => 'Không thể xuất các đêm. Hãy thử lại.';

  @override
  String get backupDeletedAll => 'Đã xóa mọi đêm';

  @override
  String get captureNotificationChannel => 'Đêm';

  @override
  String get captureNotificationTitle => 'Đang theo dõi đêm của bạn';

  @override
  String get captureMicrophoneOff => 'Micrô đang tắt.';

  @override
  String get captureMicrophoneOffMessage =>
      'Không có micrô thì không thể đo đêm.';

  @override
  String get captureAllowMicrophone => 'Cho phép micrô';

  @override
  String get commonCancel => 'Hủy';

  @override
  String get commonRetry => 'Thử lại';

  @override
  String get coreStageAwake => 'Thức';

  @override
  String get coreStageRem => 'REM';

  @override
  String get coreStageLight => 'Nông';

  @override
  String get coreStageDeep => 'Sâu';

  @override
  String coreStageDuration(String stage, String duration) {
    return '$stage $duration';
  }

  @override
  String coreStagesLabel(String summary) {
    return 'Giai đoạn ngủ: $summary';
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
  String get coreSoundSnoring => 'Ngáy';

  @override
  String get coreSoundCough => 'Ho';

  @override
  String get coreSoundTalking => 'Nói mớ';

  @override
  String get coreSoundNoise => 'Tiếng ồn';

  @override
  String coreSoundHeard(String sound) {
    return '$sound, đã nghe thấy';
  }

  @override
  String get coreBed => 'Đi ngủ';

  @override
  String get coreWake => 'Thức dậy';

  @override
  String coreNightTime(String name, String time) {
    return '$name $time';
  }

  @override
  String coreNightTimeNote(String name, String time, String note) {
    return '$name $time, $note';
  }

  @override
  String get coreHoldLabel => 'Giữ để kết thúc đêm';

  @override
  String get coreHoldHint => 'Giữ để kết thúc';

  @override
  String get coreHoldDone => 'Chào buổi sáng';

  @override
  String get coreHoldKeep => 'Tiếp tục giữ…';

  @override
  String get coreClipDelete => 'Xóa';

  @override
  String coreClipPlayed(String position, String length) {
    return 'Đã phát $position / $length';
  }

  @override
  String get coreClipPrevious => 'Đoạn trước';

  @override
  String get coreClipNext => 'Đoạn sau';

  @override
  String get corePause => 'Tạm dừng';

  @override
  String get corePlay => 'Phát';

  @override
  String get coreClose => 'Đóng';

  @override
  String get coreBack => 'Quay lại';

  @override
  String get coreSettings => 'Cài đặt';

  @override
  String get coreTurnOn => 'Bật';

  @override
  String get corePlacementLabel => 'Điện thoại úp mặt trên nệm, cạnh gối';

  @override
  String get coreTabTonight => 'Đêm nay';

  @override
  String get coreTabJournal => 'Nhật ký';

  @override
  String get coreTabInsights => 'Phân tích';

  @override
  String get coreTabSounds => 'Âm thanh';

  @override
  String get coreScoreNone => 'Không có điểm.';

  @override
  String coreScoreNoneReason(String reason) {
    return 'Không có điểm. $reason';
  }

  @override
  String coreScore(int score) {
    return 'Điểm $score';
  }

  @override
  String coreScoreWord(int score, String word) {
    return 'Điểm $score, $word';
  }

  @override
  String get coreSounds => 'Âm thanh';

  @override
  String get coreSoundsNone => 'Âm thanh: không có';

  @override
  String coreSoundsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Âm thanh: $count trong đêm',
    );
    return '$_temp0';
  }

  @override
  String get corePlayMusic => 'Phát nhạc';

  @override
  String get coreMuteMusic => 'Tắt tiếng nhạc';

  @override
  String coreProgressSteps(int done, int steps) {
    return '$done / $steps';
  }

  @override
  String get coreMetricNoValue => 'không có giá trị';

  @override
  String get coreMetricBetter => 'tốt hơn';

  @override
  String get coreMetricWorse => 'kém hơn';

  @override
  String get coreHours => 'Giờ';

  @override
  String get coreMinutes => 'Phút';

  @override
  String get coreHoursUnit => 'giờ';

  @override
  String get coreMinutesUnit => 'phút';

  @override
  String get coreAmPm => 'SA hoặc CH';

  @override
  String get coreMoodAwful => 'Rất tệ';

  @override
  String get coreMoodPoor => 'Tệ';

  @override
  String get coreMoodOkay => 'Tạm ổn';

  @override
  String get coreMoodGood => 'Tốt';

  @override
  String get coreMoodGreat => 'Tuyệt';

  @override
  String get coreMoodLabel => 'Bạn thấy thế nào';

  @override
  String coreTimeRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get coreDeleteNightTitle => 'Xóa đêm này?';

  @override
  String coreDeleteNightMessage(String day, String times) {
    return '$day, $times. Không thể khôi phục.';
  }

  @override
  String get coreDeleteNight => 'Xóa đêm';

  @override
  String get coreKeepIt => 'Giữ lại';

  @override
  String coreSunsetAt(String time) {
    return 'hoàng hôn $time';
  }

  @override
  String coreSunriseAt(String time) {
    return 'bình minh $time';
  }

  @override
  String coreBpm(int bpm) {
    return '$bpm nhịp/phút';
  }

  @override
  String get coreSunset => 'Hoàng hôn';

  @override
  String get coreSunrise => 'Bình minh';

  @override
  String coreSunsetTime(String time) {
    return 'Hoàng hôn $time';
  }

  @override
  String coreSunriseTime(String time) {
    return 'Bình minh $time';
  }

  @override
  String get corePuffIdle => 'Puff, đang nghỉ';

  @override
  String get corePuffSleepy => 'Puff, buồn ngủ';

  @override
  String get corePuffAsleep => 'Puff, đang ngủ';

  @override
  String get corePuffWaking => 'Puff, đang thức dậy';

  @override
  String get corePuffHappy => 'Puff, vui vẻ';

  @override
  String get corePuffConcerned => 'Puff, lo lắng';

  @override
  String get corePuffCelebrating => 'Puff, ăn mừng';

  @override
  String get coreSleepWaveWaves =>
      'Giấc ngủ đến theo từng đợt, khoảng 90 phút một lần.';

  @override
  String get coreSleepWaveLightDeep => 'Nông, rồi sâu, rồi lại nông.';

  @override
  String get coreSleepWaveHeavy =>
      'Thức dậy từ giấc ngủ sâu mới khiến bạn thấy nặng nề.';

  @override
  String coreSleepWaveWakeUpBy(String time) {
    return 'Bạn thức dậy trước $time. Đêm vẫn trôi tiếp.';
  }

  @override
  String coreSleepWaveValley(String time) {
    return 'Báo thức thường lúc $time sẽ rơi vào giấc ngủ sâu.';
  }

  @override
  String coreSleepWaveWaits(String time) {
    return 'Từ $time, nó chờ lúc bạn ngủ nông nhất.';
  }

  @override
  String get coreSleepWaveEarly =>
      'Sớm hơn chút, khi đang ngủ nông: buổi sáng dễ chịu hơn, không mất giấc ngủ.';

  @override
  String get coreSleepWaveWhatIf => 'NẾU NHƯ';

  @override
  String coreSleepWavePlain(String time) {
    return 'Báo thức thường lúc $time: uể oải';
  }

  @override
  String get coreSleepWavePlainAlarm => 'báo thức thường';

  @override
  String coreSleepWaveWakeBy(String time) {
    return 'Thức dậy trước $time';
  }

  @override
  String get coreSleepWaveLight => 'nông';

  @override
  String get coreSleepWaveDeep => 'sâu';

  @override
  String get coreSleepWaveCycle => 'khoảng 90 phút';

  @override
  String get coreTourPhoneRests => 'Điện thoại nằm trên nệm, cạnh gối của bạn.';

  @override
  String get coreTourFeelsBreathing =>
      'Nó cảm nhận nhịp thở đều và cử động nhỏ của bạn.';

  @override
  String get coreTourBecomeStages =>
      'Từ đó ra các giai đoạn ngủ: nông, sâu, thức.';

  @override
  String get coreTourMicrophone => 'Micrô cũng lắng nghe cả đêm.';

  @override
  String get coreTourSoundsKinds => 'Tiếng ngáy, tiếng ho, vài lời nói mớ.';

  @override
  String get coreTourEachLands =>
      'Mỗi âm thanh hiện trên đêm của bạn, đúng lúc nó xảy ra.';

  @override
  String get coreTourBreathing => 'Nhịp thở, cử động';

  @override
  String get coreTourStages => 'Giai đoạn';

  @override
  String get coreTapToSkip => 'Chạm để bỏ qua';

  @override
  String get coreTourNightTitle => 'Đêm thứ Sáu';

  @override
  String get coreTourScoreWord => 'Tốt';

  @override
  String get coreTourSource => 'Điện thoại · giai đoạn ước tính';

  @override
  String get coreTourHowWeMeasure => 'Cách chúng tôi đo';

  @override
  String coreTourInBed(String duration) {
    return '$duration trên giường';
  }

  @override
  String coreClips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count đoạn ghi',
    );
    return '$_temp0';
  }

  @override
  String get coreTourTimeAsleep => 'Thời gian ngủ';

  @override
  String get coreTourFellAsleepIn => 'Thời gian vào giấc';

  @override
  String get coreTourEfficiency => 'Hiệu quả';

  @override
  String get coreTourWokeUp => 'Thức giấc';

  @override
  String coreTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lần',
    );
    return '$_temp0';
  }

  @override
  String get coreSkip => 'Bỏ qua';

  @override
  String get coreAllSounds => 'Mọi âm thanh';

  @override
  String get coreOrbCloseLevel => 'Đóng mức âm lượng';

  @override
  String get coreOrbSetLevel => 'Chỉnh mức âm lượng';

  @override
  String coreOrbDownloading(String name) {
    return '$name, đang tải';
  }

  @override
  String coreOrbInMix(String name) {
    return '$name, có trong bản phối';
  }

  @override
  String coreOrbNotInMix(String name) {
    return '$name, không có trong bản phối';
  }

  @override
  String coreOrbVolume(String name) {
    return 'Âm lượng $name';
  }

  @override
  String get coreHowOften => 'Tần suất';

  @override
  String coreHowOftenOf(int n, int count) {
    return 'Tần suất, $n / $count';
  }

  @override
  String get feedbackTitle => 'Trợ giúp và góp ý';

  @override
  String get feedbackMessage => 'Tin nhắn';

  @override
  String get feedbackMessageHint =>
      'Kể cho chúng tôi điều đã xảy ra hoặc điều bạn mong muốn…';

  @override
  String get feedbackEmail => 'Email để nhận phản hồi';

  @override
  String get feedbackNote =>
      'Chúng tôi đính kèm phiên bản ứng dụng, thiết bị và ID tài khoản để hỗ trợ nhanh hơn.';

  @override
  String get feedbackSend => 'Gửi';

  @override
  String get feedbackSent => 'Cảm ơn bạn! Tin nhắn đang được gửi đi.';

  @override
  String get feedbackFailed => 'Không gửi được tin nhắn. Hãy thử lại.';

  @override
  String get feedbackOffline => 'Không có kết nối internet';

  @override
  String get feedbackEmptyMessage => 'Hãy viết tin nhắn trước';

  @override
  String get feedbackBadEmail => 'Nhập email hợp lệ, hoặc để trống';

  @override
  String get feedbackEmailHint => 'ban@example.com';

  @override
  String formatMinutes(int minutes) {
    return '$minutes phút';
  }

  @override
  String formatHours(int hours) {
    return '$hours giờ';
  }

  @override
  String formatHoursMinutes(int hours, int minutes) {
    return '$hours giờ $minutes phút';
  }

  @override
  String get gateUpdateRequiredTitle => 'Đã đến lúc cập nhật';

  @override
  String get gateUpdateRequiredMessage =>
      'Phiên bản GoodNight này không còn được hỗ trợ. Hãy cập nhật để tiếp tục theo dõi các đêm.';

  @override
  String get gateUpdate => 'Cập nhật';

  @override
  String get gateMaintenanceTitle => 'Đang bảo trì';

  @override
  String get gateMaintenanceMessage =>
      'Chúng tôi đang cải thiện vài thứ. Hãy thử lại sau ít phút.';

  @override
  String get gateTryAgain => 'Thử lại';

  @override
  String get gateChecking => 'Đang kiểm tra';

  @override
  String get gateUpdateAvailableTitle => 'Đã có phiên bản mới';

  @override
  String get gateUpdateAvailableMessage =>
      'Cập nhật GoodNight để có các bản sửa lỗi và cải tiến mới nhất.';

  @override
  String get gateLater => 'Để sau';

  @override
  String get hapticsNotSaved => 'Không lưu được Rung phản hồi.';

  @override
  String get hapticsTitle => 'Rung phản hồi';

  @override
  String get hapticsSubtitle => 'Rung nhẹ vào những lúc quan trọng';

  @override
  String healthNotReached(String source) {
    return 'Không thể kết nối $source.';
  }

  @override
  String get healthRowSubtitle => 'Các đêm từ đồng hồ của bạn';

  @override
  String get healthNotInstalled => 'Chưa cài đặt';

  @override
  String get healthOff => 'Tắt';

  @override
  String get healthNoData => 'Chưa có dữ liệu';

  @override
  String get healthReading => 'Đang đọc';

  @override
  String get healthOpenHealthApp => 'Mở ứng dụng Sức khỏe';

  @override
  String get healthOpenHealthConnect => 'Mở Health Connect';

  @override
  String get healthReadsSleep => 'Giấc ngủ và các giai đoạn';

  @override
  String get healthReadsHeart => 'Nhịp tim và HRV';

  @override
  String get healthReadsBreathing => 'Nhịp thở và oxy trong máu';

  @override
  String get healthReadsTemperature => 'Nhiệt độ cổ tay';

  @override
  String get healthReadsActivity => 'Số bước và bài tập';

  @override
  String get healthOnlyReadsHealth =>
      'GoodNight chỉ đọc. Không bao giờ ghi vào Sức khỏe.';

  @override
  String get healthOnlyReadsHealthConnect =>
      'GoodNight chỉ đọc. Không bao giờ ghi vào Health Connect.';

  @override
  String get healthConnectNotInstalled =>
      'Điện thoại này chưa có Health Connect.';

  @override
  String get healthGetHealthConnect => 'Tải Health Connect';

  @override
  String get healthNothingFromHealth => 'Chưa có gì từ Sức khỏe.';

  @override
  String get healthNothingFromHealthConnect => 'Chưa có gì từ Health Connect.';

  @override
  String get healthNoDataIos =>
      'iOS không cho ứng dụng biết bạn đã cho phép những gì. Nếu bạn đã cho phép giấc ngủ, đêm tiếp theo từ đồng hồ sẽ hiện ở đây vào buổi sáng. Nếu không thấy gì, hãy bật GoodNight trong ứng dụng Sức khỏe.';

  @override
  String get healthNoDataAndroid =>
      'Nếu ứng dụng của đồng hồ ghi giấc ngủ vào Health Connect, đêm tiếp theo sẽ hiện ở đây vào buổi sáng.';

  @override
  String get healthOffMessage =>
      'Mỗi sáng, các đêm từ đồng hồ được đưa vào cùng các giai đoạn ngủ, kèm theo:';

  @override
  String healthConnect(String source) {
    return 'Kết nối $source';
  }

  @override
  String get healthIosAsksNext => 'Tiếp theo iOS sẽ hỏi.';

  @override
  String get healthHealthConnectAsksNext => 'Tiếp theo Health Connect sẽ hỏi.';

  @override
  String healthLastNight(String source) {
    return 'Đêm qua từ $source.';
  }

  @override
  String healthLastNightReadAt(String source, String time) {
    return 'Đêm qua từ $source, đọc lúc $time.';
  }

  @override
  String get insightsTitle => 'Phân tích';

  @override
  String get insightsFailedTitle => 'Không thể mở các đêm';

  @override
  String get insightsFailedMessage => 'Đã có lỗi trên điện thoại này.';

  @override
  String get insightsTryAgain => 'Thử lại';

  @override
  String get insightsWeek => 'Tuần';

  @override
  String get insightsMonth => 'Tháng';

  @override
  String get insightsPreviousWeek => 'Tuần trước';

  @override
  String get insightsPreviousMonth => 'Tháng trước';

  @override
  String get insightsNextWeek => 'Tuần sau';

  @override
  String get insightsNextMonth => 'Tháng sau';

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
      other: '$count đêm',
    );
    return '$_temp0';
  }

  @override
  String insightsPeriodNightsAgainst(int count, String period) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count đêm',
    );
    return '$_temp0 · so với $period';
  }

  @override
  String insightsNightsToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Thêm ba đêm nữa',
      two: 'Thêm hai đêm nữa',
      one: 'Thêm một đêm nữa',
    );
    return '$_temp0';
  }

  @override
  String insightsFewNightsWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tuần này chỉ có $count đêm',
      zero: 'Tuần này chưa có đêm nào',
    );
    return '$_temp0';
  }

  @override
  String insightsFewNightsMonth(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tháng này chỉ có $count đêm',
      zero: 'Tháng này chưa có đêm nào',
    );
    return '$_temp0';
  }

  @override
  String get insightsFirstWeekMessage =>
      'Tuần đầu tiên sẽ hiện ở đây sau ba đêm.';

  @override
  String get insightsFirstMonthMessage =>
      'Tháng đầu tiên sẽ hiện ở đây sau ba đêm.';

  @override
  String get insightsWeekNeedsNights => 'Cần ba đêm để hiện một tuần.';

  @override
  String get insightsMonthNeedsNights => 'Cần ba đêm để hiện một tháng.';

  @override
  String get insightsScore => 'Điểm';

  @override
  String get insightsAverage => 'trung bình';

  @override
  String get insightsTimeAsleep => 'Thời gian ngủ';

  @override
  String get insightsScoreSemantic => 'Điểm mỗi đêm';

  @override
  String insightsScoreSemanticAverage(int average) {
    return 'Điểm mỗi đêm, trung bình $average';
  }

  @override
  String get insightsTimeAsleepSemantic =>
      'Thời gian ngủ mỗi đêm so với mục tiêu';

  @override
  String get insightsScoreSameWeek => 'Bằng tuần trước';

  @override
  String get insightsScoreSameMonth => 'Bằng tháng trước';

  @override
  String insightsScoreChangeWeek(String change) {
    return '$change so với tuần trước';
  }

  @override
  String insightsScoreChangeMonth(String change) {
    return '$change so với tháng trước';
  }

  @override
  String get insightsGoalExact => 'đúng mục tiêu';

  @override
  String insightsGoalUnder(String distance, String goal) {
    return 'thiếu $distance so với mục tiêu $goal';
  }

  @override
  String insightsGoalOver(String distance, String goal) {
    return 'dư $distance so với mục tiêu $goal';
  }

  @override
  String insightsGoalReached(int reached, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count đêm',
    );
    return '$reached/$_temp0 đạt mục tiêu.';
  }

  @override
  String get insightsBedAndWake => 'Giờ ngủ và giờ dậy';

  @override
  String insightsTargets(String bed, String wake) {
    return 'mục tiêu $bed – $wake';
  }

  @override
  String insightsClockRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get insightsOnAverage => 'trung bình';

  @override
  String insightsBedWakeSemantic(String bed, String wake) {
    return 'Giờ ngủ và giờ dậy mỗi đêm, trung bình từ $bed đến $wake';
  }

  @override
  String get insightsSunTitle => 'Giờ ngủ, giờ dậy và mặt trời';

  @override
  String insightsDaylightLength(String length) {
    return 'Ban ngày $length';
  }

  @override
  String insightsSunSemantic(String sunset, String sunrise) {
    return 'Giờ ngủ và giờ dậy mỗi đêm so với ánh sáng ban ngày, hoàng hôn $sunset, bình minh $sunrise';
  }

  @override
  String get insightsAsleep => 'Ngủ';

  @override
  String get insightsDaylight => 'Ban ngày';

  @override
  String get insightsWakeAroundSunrise => 'Bạn thức dậy khoảng lúc bình minh.';

  @override
  String insightsWakeBeforeSunrise(String duration) {
    return 'Bạn thức dậy khoảng $duration trước bình minh.';
  }

  @override
  String insightsWakeAfterSunrise(String duration) {
    return 'Bạn thức dậy khoảng $duration sau bình minh.';
  }

  @override
  String insightsDaysAsLong(String day) {
    return 'Ngày dài bằng ngày $day.';
  }

  @override
  String insightsDaysShorter(String duration, String day) {
    return 'Ngày ngắn hơn $duration so với ngày $day.';
  }

  @override
  String insightsDaysLonger(String duration, String day) {
    return 'Ngày dài hơn $duration so với ngày $day.';
  }

  @override
  String insightsDayInYear(String day, int year) {
    return '$day $year';
  }

  @override
  String get insightsRegularity => 'Độ đều đặn';

  @override
  String get insightsBedSpread => 'Độ lệch giờ ngủ';

  @override
  String get insightsWakeSpread => 'Độ lệch giờ dậy';

  @override
  String insightsSpreadValue(String duration) {
    return '± $duration';
  }

  @override
  String get insightsSpreadSame => 'Đều như trước';

  @override
  String insightsSpreadSteadier(String duration) {
    return 'Đều hơn $duration';
  }

  @override
  String insightsSpreadLessSteady(String duration) {
    return 'Kém đều $duration';
  }

  @override
  String get insightsSpreadNote =>
      'Một đêm bình thường lệch bao xa so với giờ trung bình của bạn.';

  @override
  String get insightsStages => 'Giai đoạn';

  @override
  String insightsStagesNote(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count đêm',
    );
    return '$_temp0 · đêm trung bình';
  }

  @override
  String get insightsSleepDebt => 'Nợ ngủ';

  @override
  String get insightsDebtLastDays => '14 ngày qua';

  @override
  String get insightsDebtOverLastDays => 'trong 14 ngày qua';

  @override
  String get insightsDebtOverTheseDays => 'trong 14 ngày này';

  @override
  String insightsDebtSemanticLastDays(String debt) {
    return 'Nợ ngủ trong 14 ngày qua: $debt';
  }

  @override
  String insightsDebtSemanticPeriod(String period, String debt) {
    return 'Nợ ngủ trong $period: $debt';
  }

  @override
  String insightsDebtNote(String goal) {
    return 'Mỗi đêm ngủ dưới $goal làm nợ tăng; mỗi đêm ngủ hơn sẽ trả bớt.';
  }

  @override
  String get insightsFactors => 'Yếu tố';

  @override
  String get insightsLast90Days => '90 ngày qua';

  @override
  String get insightsFactorsWaiting =>
      'Một yếu tố sẽ hiện khi có 5 đêm có nó và 5 đêm không có, trong 90 ngày qua.';

  @override
  String get insightsFactorsIntro =>
      'Các đêm có từng yếu tố, so với các đêm không có. Không phải nguyên nhân, chỉ là điều đã xảy ra.';

  @override
  String get insightsFactorBarsScore =>
      'Thanh: điểm của những đêm đó, so với các đêm không có. Chạm để xem.';

  @override
  String get insightsFactorBarsTimeAsleep =>
      'Thanh: số phút ngủ của những đêm đó, so với các đêm không có. Chạm để xem.';

  @override
  String get insightsFactorActiveDay => 'Ngày năng động';

  @override
  String get insightsFactorWorkout => 'Tập luyện';

  @override
  String get insightsFactorLateWorkout => 'Tập luyện muộn';

  @override
  String get insightsTagCaffeineLate => 'Cà phê muộn';

  @override
  String get insightsTagAlcohol => 'Rượu bia';

  @override
  String get insightsTagLateMeal => 'Ăn khuya';

  @override
  String get insightsTagExercise => 'Thể dục';

  @override
  String get insightsTagStress => 'Căng thẳng';

  @override
  String get insightsTagScreenInBed => 'Màn hình trên giường';

  @override
  String get insightsTagNap => 'Ngủ trưa';

  @override
  String get insightsTagUnwell => 'Không khỏe';

  @override
  String get insightsTagInSentenceCaffeineLate => 'cà phê muộn';

  @override
  String get insightsTagInSentenceAlcohol => 'rượu bia';

  @override
  String get insightsTagInSentenceLateMeal => 'ăn khuya';

  @override
  String get insightsTagInSentenceExercise => 'thể dục';

  @override
  String get insightsTagInSentenceStress => 'căng thẳng';

  @override
  String get insightsTagInSentenceScreenInBed => 'màn hình trên giường';

  @override
  String get insightsTagInSentenceNap => 'ngủ trưa';

  @override
  String get insightsTagInSentenceUnwell => 'không khỏe';

  @override
  String get insightsNightsWithCaffeineLate => 'có cà phê muộn';

  @override
  String get insightsNightsWithAlcohol => 'có rượu bia';

  @override
  String get insightsNightsWithLateMeal => 'có ăn khuya';

  @override
  String get insightsNightsWithExercise => 'có tập thể dục';

  @override
  String get insightsNightsWithStress => 'bị căng thẳng';

  @override
  String get insightsNightsWithScreenInBed => 'dùng màn hình trên giường';

  @override
  String get insightsNightsAfterNap => 'sau khi ngủ trưa';

  @override
  String get insightsNightsWhenUnwell => 'khi bạn thấy không khỏe';

  @override
  String get insightsNightsAfterActiveDay => 'sau một ngày năng động';

  @override
  String get insightsNightsAfterWorkout => 'sau khi tập luyện';

  @override
  String get insightsNightsAfterLateWorkout => 'sau khi tập luyện muộn';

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
      other: '$count đêm',
    );
    String _temp1 = intl.Intl.selectLogic(score, {
      'lower': 'điểm của bạn thấp hơn $points',
      'higher': 'điểm của bạn cao hơn $points',
      'other': 'điểm của bạn không đổi',
    });
    String _temp2 = intl.Intl.selectLogic(slept, {
      'less': 'bạn ngủ ít hơn $duration',
      'more': 'bạn ngủ nhiều hơn $duration',
      'other': 'bạn ngủ lâu như thường',
    });
    return 'Vào $_temp0 $nights, $_temp1 và $_temp2.';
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
      other: '$count đêm',
    );
    String _temp1 = intl.Intl.selectLogic(score, {
      'lower': 'điểm của bạn thấp hơn $points',
      'higher': 'điểm của bạn cao hơn $points',
      'other': 'điểm của bạn không đổi',
    });
    String _temp2 = intl.Intl.selectLogic(slept, {
      'less': 'bạn ngủ ít hơn $duration',
      'more': 'bạn ngủ nhiều hơn $duration',
      'other': 'bạn ngủ lâu như thường',
    });
    return 'Từ $source. Vào $_temp0 $nights, $_temp1 và $_temp2.';
  }

  @override
  String insightsFactorProgressWith(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total đêm',
    );
    return '$count/$_temp0 có';
  }

  @override
  String insightsFactorProgressWithout(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total đêm',
    );
    return '$count/$_temp0 không có';
  }

  @override
  String insightsGatheringOne(String first) {
    return '$first vẫn đang thu thập đêm.';
  }

  @override
  String insightsGatheringTwo(String first, String second) {
    return '$first và $second vẫn đang thu thập đêm.';
  }

  @override
  String insightsGatheringMore(String first, String second, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count thẻ khác',
    );
    return '$first, $second và $_temp0 vẫn đang thu thập đêm.';
  }

  @override
  String get journalTitle => 'Nhật ký';

  @override
  String get journalAddNight => 'Thêm đêm';

  @override
  String get journalDeleteFailed => 'Không thể xóa đêm. Hãy thử lại.';

  @override
  String get journalLoadFailedTitle => 'Không thể mở các đêm';

  @override
  String get journalLoadFailedMessage => 'Đã có lỗi trên điện thoại này.';

  @override
  String get journalTryAgain => 'Thử lại';

  @override
  String get journalEmptyTitle => 'Chưa có đêm nào';

  @override
  String get journalEmptyMessage =>
      'Các đêm sẽ lần lượt hiện ở đây, mỗi sáng một đêm.';

  @override
  String journalMonthAverages(int score, String duration) {
    return 'TB $score · $duration';
  }

  @override
  String get journalDelete => 'Xóa';

  @override
  String get journalManual => 'Thủ công';

  @override
  String get journalEditNight => 'Sửa đêm';

  @override
  String get journalAddNightMessage =>
      'Giờ ngủ và giờ dậy cho ra điểm một phần.';

  @override
  String get journalEditNightMessage => 'Do bạn thêm · điểm một phần';

  @override
  String get journalSave => 'Lưu';

  @override
  String get journalDeleteNight => 'Xóa đêm';

  @override
  String get journalWakeNotAfterBed => 'Giờ dậy phải sau giờ ngủ';

  @override
  String journalTooLong(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Một đêm dài tối đa $hours giờ',
    );
    return '$_temp0';
  }

  @override
  String get journalInFuture => 'Đêm này chưa kết thúc';

  @override
  String get journalWokeUpOn => 'Thức dậy vào';

  @override
  String journalDayTaken(String day) {
    return 'Bạn đã có một đêm vào $day';
  }

  @override
  String get journalOpenIt => 'Mở';

  @override
  String get journalBedTime => 'Giờ ngủ';

  @override
  String get journalWakeTime => 'Giờ dậy';

  @override
  String journalInBed(String duration) {
    return '$duration trên giường';
  }

  @override
  String get journalSaveFailed => 'Không thể lưu đêm. Hãy thử lại.';

  @override
  String get journalWokeUpOnMessage => 'Đêm thuộc về ngày bạn thức dậy.';

  @override
  String get journalDone => 'Xong';

  @override
  String get journalToday => 'Hôm nay';

  @override
  String get journalYesterday => 'Hôm qua';

  @override
  String get languageTitle => 'Ngôn ngữ';

  @override
  String get languagePhone => 'Ngôn ngữ điện thoại';

  @override
  String languagePhoneNow(String language) {
    return 'Ngôn ngữ điện thoại ($language)';
  }

  @override
  String get languageSaveFailed => 'Không lưu được ngôn ngữ.';

  @override
  String get nightTagCaffeineLate => 'Cà phê muộn';

  @override
  String get nightTagAlcohol => 'Rượu bia';

  @override
  String get nightTagLateMeal => 'Ăn khuya';

  @override
  String get nightTagExercise => 'Thể dục';

  @override
  String get nightTagStress => 'Căng thẳng';

  @override
  String get nightTagScreenInBed => 'Màn hình trên giường';

  @override
  String get nightTagNap => 'Ngủ trưa';

  @override
  String get nightTagUnwell => 'Không khỏe';

  @override
  String get nightTargetsReadFailed => 'Không đọc được mục tiêu giấc ngủ.';

  @override
  String get nightTargetsSaveFailed => 'Không lưu được mục tiêu giấc ngủ.';

  @override
  String get nightSettingsSection => 'Giấc ngủ';

  @override
  String get nightSleepGoal => 'Mục tiêu giấc ngủ';

  @override
  String get nightWakeUpBy => 'Thức dậy trước';

  @override
  String nightWakeOutOfRange(String earliest, String latest) {
    return 'Giờ dậy phải từ $earliest đến $latest.';
  }

  @override
  String nightGoalTooLong(String longest) {
    return 'Mục tiêu giấc ngủ tối đa là $longest.';
  }

  @override
  String get nightBed => 'Đi ngủ';

  @override
  String get nightBedSubtitle => 'Từ mục tiêu và khung giờ thông minh';

  @override
  String get nightSave => 'Lưu';

  @override
  String nightActivityWakeUpBy(String time) {
    return 'Thức dậy trước $time';
  }

  @override
  String nightActivitySmartFrom(String time) {
    return 'Báo thông minh từ $time';
  }

  @override
  String get nightActivitySnoozed => 'Đang báo lại';

  @override
  String nightActivityRingsAgainAt(String time) {
    return 'Reo lại lúc $time';
  }

  @override
  String get nightActivityGoodMorning => 'Chào buổi sáng';

  @override
  String nightActivityWakeUpByRangAt(String wake, String rang) {
    return 'Thức dậy trước $wake · đã reo lúc $rang';
  }

  @override
  String get nightActivityTapToEnd => 'Chạm để kết thúc đêm';

  @override
  String nightActivitySnooze(String duration) {
    return 'Báo lại $duration';
  }

  @override
  String get nightActivityStop => 'Dừng';

  @override
  String get onboardingContinue => 'Tiếp tục';

  @override
  String get onboardingNotNow => 'Để sau';

  @override
  String get onboardingTryAgain => 'Thử lại';

  @override
  String get onboardingSave => 'Lưu';

  @override
  String get onboardingBack => 'Quay lại';

  @override
  String get onboardingHaveAccount => 'Tôi đã có tài khoản';

  @override
  String onboardingSystemAsksNext(String system) {
    return 'Tiếp theo $system sẽ hỏi.';
  }

  @override
  String get onboardingStoreAppleHealth => 'Apple Health';

  @override
  String get onboardingStoreHealthApp => 'Sức khỏe';

  @override
  String get onboardingStoreHealthConnect => 'Health Connect';

  @override
  String get onboardingFinishSignInFailed => 'Không thể hoàn tất đăng nhập.';

  @override
  String get onboardingWelcomeTitle => 'Giấc ngủ, được đo nhẹ nhàng';

  @override
  String get onboardingWelcomeBody =>
      'Puff sẽ cùng bạn tìm hiểu các đêm. Vài câu hỏi, và bạn bắt đầu ngay tối nay.';

  @override
  String get onboardingWelcomeStart => 'Bắt đầu';

  @override
  String get onboardingReasonsTitle => 'Điều gì đưa bạn đến đây?';

  @override
  String get onboardingReasonsSubtitle =>
      'Chọn mọi điều phù hợp. Kế hoạch của bạn được xây quanh chúng.';

  @override
  String get onboardingReasonFallingAsleep => 'Vào giấc';

  @override
  String get onboardingReasonSleepingThrough => 'Ngủ một mạch đến sáng';

  @override
  String get onboardingReasonWakingRested => 'Thức dậy khỏe khoắn';

  @override
  String get onboardingReasonUnderstandingSleep => 'Hiểu giấc ngủ của tôi';

  @override
  String get onboardingReasonSnoring => 'Ngáy';

  @override
  String get onboardingFactorsTitle => 'Điều gì ảnh hưởng giấc ngủ của bạn?';

  @override
  String get onboardingFactorsSubtitle =>
      'Chọn những điều đúng với bạn. Mẹo và những gì Puff lắng nghe bắt đầu từ đây.';

  @override
  String get onboardingFactorStress => 'Căng thẳng';

  @override
  String get onboardingFactorSnoring => 'Ngáy';

  @override
  String get onboardingFactorLateScreens => 'Màn hình về khuya';

  @override
  String get onboardingFactorIrregularSchedule => 'Lịch thất thường';

  @override
  String get onboardingFactorRacingThoughts => 'Suy nghĩ miên man';

  @override
  String get onboardingFactorTemperature => 'Nhiệt độ';

  @override
  String get onboardingFactorPartner => 'Người ngủ cùng';

  @override
  String get onboardingFactorChildren => 'Con nhỏ';

  @override
  String get onboardingFactorPet => 'Thú cưng';

  @override
  String get onboardingFactorNoise => 'Tiếng ồn';

  @override
  String get onboardingFactorBathroomBreaks => 'Dậy đi vệ sinh';

  @override
  String get onboardingFactorCaffeine => 'Cafein';

  @override
  String get onboardingFactorAlcohol => 'Rượu bia';

  @override
  String get onboardingSexTitle => 'Giới tính của bạn?';

  @override
  String get onboardingSexSubtitle =>
      'Giấc ngủ thay đổi khác nhau qua từng giai đoạn cuộc đời. Điều này chỉ dùng để tinh chỉnh phân tích.';

  @override
  String get onboardingSexFemale => 'Nữ';

  @override
  String get onboardingSexMale => 'Nam';

  @override
  String get onboardingSexNotSaid => 'Không muốn nói';

  @override
  String get onboardingAgeTitle => 'Bạn bao nhiêu tuổi?';

  @override
  String get onboardingAgeSubtitle => 'Nhu cầu ngủ thay đổi theo tuổi.';

  @override
  String onboardingAgeUnit(int age) {
    String _temp0 = intl.Intl.pluralLogic(
      age,
      locale: localeName,
      other: 'tuổi',
    );
    return '$_temp0';
  }

  @override
  String get onboardingAgeNotSaid => 'Không muốn nói';

  @override
  String get onboardingConsentTitle => 'Dữ liệu giấc ngủ của bạn';

  @override
  String get onboardingConsentProcessTitle => 'Chúng tôi xử lý gì';

  @override
  String onboardingConsentProcessBody(String store) {
    return 'Cách bạn cử động và âm thanh trong phòng vào ban đêm, câu trả lời của bạn và, nếu bạn cho phép, $store.';
  }

  @override
  String get onboardingConsentWhereTitle => 'Dữ liệu đi đâu';

  @override
  String get onboardingConsentWhereBody =>
      'Mỗi đêm được sao lưu vào tài khoản của bạn và giúp huấn luyện mô hình giấc ngủ của GoodNight. Việc huấn luyện cũng nhận các bản ghi âm ngắn về âm thanh trong đêm, kể cả khi bạn tắt “Lưu đoạn ghi”, và các ghi chú kỹ thuật, như khi nào ứng dụng đang mở hoặc phát âm thanh, các gián đoạn như cuộc gọi và âm lượng điện thoại của bạn.';

  @override
  String get onboardingConsentAnalyticsTitle =>
      'Phân tích sử dụng và báo cáo lỗi đang bật';

  @override
  String onboardingConsentAnalyticsBody(String store) {
    return 'Gắn với một ID ngẫu nhiên, không phải tên bạn. Khi đồng ý, kết quả các đêm do điện thoại đo và nguồn của mỗi đêm cũng được thêm vào, nhưng không bao giờ có giá trị từ $store hay bản ghi âm. Bạn có thể tắt trong Cài đặt.';
  }

  @override
  String get onboardingConsentAgree => 'Đồng ý và tiếp tục';

  @override
  String get onboardingConsentPolicy => 'Đọc chính sách quyền riêng tư';

  @override
  String get onboardingConsentReadOn => 'Đọc tiếp';

  @override
  String get onboardingConsentNotReady =>
      'Chưa sẵn sàng? Câu trả lời của bạn ở lại trên điện thoại này cho đến khi bạn đồng ý.';

  @override
  String get onboardingConsentFailed =>
      'Không lưu được sự đồng ý. Hãy thử lại.';

  @override
  String get onboardingHealthPastTitle => 'Các đêm đã qua';

  @override
  String onboardingHealthPastBody(String store) {
    return 'GoodNight đọc các đêm đã có trong $store, để kế hoạch bắt đầu từ đó.';
  }

  @override
  String get onboardingHealthStagesTitle => 'Giai đoạn từ đồng hồ';

  @override
  String get onboardingHealthStagesBodyApple =>
      'Đeo Apple Watch khi ngủ để thêm giai đoạn ngủ và nhịp tim.';

  @override
  String get onboardingHealthStagesBodyAndroid =>
      'Đeo đồng hồ hoặc vòng tay khi ngủ để thêm giai đoạn ngủ và nhịp tim.';

  @override
  String get onboardingHealthReadOnlyTitle => 'Chỉ đọc';

  @override
  String get onboardingHealthReadOnlyBody =>
      'Không có đồng hồ? GoodNight vẫn hoạt động.';

  @override
  String onboardingHealthAllow(String store) {
    return 'Cho phép $store';
  }

  @override
  String get onboardingSleepSoFarTitle => 'Giấc ngủ của bạn đến nay';

  @override
  String onboardingSleepSoFarSubtitle(String store) {
    return 'Từ $store. Chạm vào giờ để đổi.';
  }

  @override
  String get onboardingSleepSoFarConfirm => 'Có vẻ đúng';

  @override
  String get onboardingUsualSleepTitle => 'Bạn thường ngủ lúc nào?';

  @override
  String get onboardingUsualSleepSubtitle => 'Bạn có thể đổi bất cứ lúc nào.';

  @override
  String onboardingNoHistory(String store) {
    return 'Chưa có lịch sử giấc ngủ từ $store, nên hãy bắt đầu từ giờ quen thuộc của bạn.';
  }

  @override
  String get onboardingBedTime => 'Giờ ngủ';

  @override
  String get onboardingWakeTime => 'Giờ dậy';

  @override
  String onboardingGoalLine(String goal) {
    return 'Ngủ $goal · mục tiêu của bạn';
  }

  @override
  String get onboardingGoalNote => 'Bạn có thể đổi trong Cài đặt.';

  @override
  String onboardingHealthNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count đêm gần nhất',
      one: 'Đêm qua của bạn',
    );
    return '$_temp0';
  }

  @override
  String onboardingHealthSource(String store, String source) {
    return '$store · $source';
  }

  @override
  String get onboardingInBedOnAverage => 'trên giường trung bình';

  @override
  String get onboardingUsualBedTime => 'Giờ ngủ thường lệ';

  @override
  String get onboardingUsualWakeTime => 'Giờ dậy thường lệ';

  @override
  String onboardingChartNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count đêm gần nhất',
      one: 'Đêm qua',
    );
    return '$_temp0';
  }

  @override
  String onboardingChartSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Giờ ngủ và giờ dậy của $count đêm gần nhất',
      one: 'Giờ ngủ và giờ dậy của đêm qua',
    );
    return '$_temp0';
  }

  @override
  String onboardingHealthSays(String time) {
    return 'Sức khỏe ghi $time. Chọn giờ bạn thấy đúng.';
  }

  @override
  String onboardingTimeSemantics(String label, String time) {
    return '$label, $time';
  }

  @override
  String get onboardingWatchTitle => 'Bạn có đeo đồng hồ khi ngủ?';

  @override
  String onboardingWatchSubtitle(String store) {
    return 'GoodNight đọc dữ liệu từ $store.';
  }

  @override
  String get onboardingWatchPhoneOnly => 'Không, chỉ điện thoại';

  @override
  String get onboardingWatchApple => 'Apple Watch';

  @override
  String get onboardingWatchOther => 'Đồng hồ hoặc vòng tay khác';

  @override
  String get onboardingWatchAny => 'Đồng hồ hoặc vòng tay';

  @override
  String get onboardingWatchNote =>
      'Có đồng hồ thì giai đoạn ngủ lấy từ đồng hồ, âm thanh lấy từ điện thoại.';

  @override
  String get onboardingTourMorningTitle => 'Mỗi sáng, một đoạn phát lại ngắn';

  @override
  String get onboardingTourMorningBody =>
      'Đêm của bạn phát lại trong vài giây, rồi báo cáo hiện ra.';

  @override
  String get onboardingListeningFailed => 'Không thể nghe phòng của bạn.';

  @override
  String get onboardingListeningTitle => 'Hãy nghe thử phòng của bạn';

  @override
  String get onboardingListeningTryIt =>
      'Thử ngay: nói gì đó, hoặc vỗ tay. Xem mức âm tăng lên.';

  @override
  String get onboardingListeningAllow => 'Cho phép micrô';

  @override
  String get onboardingListeningRefusedTitle =>
      'Puff không nghe được phòng của bạn';

  @override
  String get onboardingListeningRefusedBody =>
      'Không có micrô, điện thoại không nghe được các đêm. Bạn có thể cho phép sau trong Cài đặt.';

  @override
  String get onboardingListeningPrompt => 'Ho, nói, hoặc tạo tiếng động.';

  @override
  String get onboardingRoomLevelUnknown => 'Chưa rõ mức âm trong phòng';

  @override
  String onboardingRoomLevel(int level) {
    String _temp0 = intl.Intl.pluralLogic(
      level,
      locale: localeName,
      other: 'Mức âm trong phòng $level decibel',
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
  String get onboardingOpenSettings => 'Mở Cài đặt';

  @override
  String onboardingRoomRests(int level) {
    return 'Phòng bạn yên ở mức $level dB';
  }

  @override
  String get onboardingRoomRestsNote =>
      'Ban đêm, Puff ghi lại những gì vượt qua mức này.';

  @override
  String get onboardingAlarmSaveFailed => 'Không lưu được báo thức.';

  @override
  String get onboardingWakeUpBy => 'Thức dậy trước';

  @override
  String onboardingWakeUpBySemantics(String time) {
    return 'Thức dậy trước $time';
  }

  @override
  String get onboardingWindowOff => 'Tắt';

  @override
  String onboardingAlarmAtWake(String wake) {
    return 'Lúc $wake, kể cả khi đang ngủ sâu.';
  }

  @override
  String onboardingAlarmBetween(String from, String wake) {
    return 'Từ $from đến $wake, lúc bạn ngủ nông nhất.';
  }

  @override
  String onboardingBedStays(String bed, String goal) {
    return 'Giờ ngủ giữ ở $bed để bạn ngủ đủ $goal.';
  }

  @override
  String onboardingBedMoves(String bed, String goal) {
    return 'Giờ ngủ dời sang $bed, để bạn vẫn ngủ đủ $goal.';
  }

  @override
  String onboardingNeverAfter(String wake) {
    return 'Không bao giờ sau $wake.';
  }

  @override
  String get onboardingSetAlarm => 'Đặt báo thức';

  @override
  String get onboardingWakeSheetMessage =>
      'Đánh thức thông minh có thể reo sớm hơn, không bao giờ muộn hơn.';

  @override
  String onboardingWakeOutOfRange(String earliest, String latest) {
    return 'Giờ dậy phải từ $earliest đến $latest.';
  }

  @override
  String onboardingBedOutOfRange(String earliest, String latest) {
    return 'Giờ ngủ phải từ $earliest đến $latest.';
  }

  @override
  String get onboardingFirstMixTitle => 'Đây là những gì đang phát.';

  @override
  String get onboardingFirstMixBody =>
      'Biến nó thành của bạn: kéo âm thanh vào hoặc ra, chạm để chỉnh âm lượng. Bạn nghe ngay, và nó được lưu thành bản phối đầu tiên.';

  @override
  String get onboardingNudgeOff => 'Đã tắt nhắc giờ ngủ';

  @override
  String get onboardingNudgeTitle => 'Lời nhắc trước giờ ngủ';

  @override
  String onboardingNudgeNoteTitle(String time) {
    return 'Một lời nhắc khẽ lúc $time';
  }

  @override
  String onboardingNudgeLeadHalfHour(String bed) {
    return 'Nửa tiếng trước giờ ngủ $bed.';
  }

  @override
  String onboardingNudgeLeadHour(String bed) {
    return 'Một tiếng trước giờ ngủ $bed.';
  }

  @override
  String onboardingNudgeLeadMinutes(int minutes, String bed) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes phút trước giờ ngủ $bed.',
    );
    return '$_temp0';
  }

  @override
  String get onboardingNudgeOnlyTitle => 'Chỉ một lời nhắc này';

  @override
  String get onboardingNudgeOnlyBody =>
      'Không tin tức, không khuyến mãi. Chỉ lời nhắc bạn đặt.';

  @override
  String get onboardingNudgeChangeTitle => 'Bạn tùy chỉnh';

  @override
  String get onboardingNudgeChangeBody =>
      'Dời hoặc tắt bất cứ lúc nào trong Cài đặt.';

  @override
  String get onboardingNudgeAllow => 'Cho phép thông báo';

  @override
  String get onboardingNudgeDeclined =>
      'Tạm chưa có lời nhắc. Bật bất cứ lúc nào trong Cài đặt › Thông báo.';

  @override
  String get onboardingNudgeOffTitle => 'Thông báo đang tắt';

  @override
  String onboardingNudgeOffBody(String system, String time) {
    return 'Bạn đã tắt chúng ở bước báo thức. Bật lại trong Cài đặt $system và lời nhắc sẽ đến lúc $time.';
  }

  @override
  String get onboardingNudgeTurnOn => 'Bật';

  @override
  String get onboardingLocationRealTitle => 'Bầu trời thật';

  @override
  String get onboardingLocationRealBody =>
      'Cảnh đêm nay lặn theo hoàng hôn và thức dậy theo bình minh của bạn.';

  @override
  String get onboardingLocationMorningTitle => 'Ánh sáng buổi sáng';

  @override
  String get onboardingLocationMorningBody =>
      'Mỗi sáng cho bạn biết khi mặt trời lên, để bạn đón ánh sáng sớm.';

  @override
  String get onboardingLocationSeasonsTitle => 'Mùa của bạn';

  @override
  String get onboardingLocationSeasonsBody =>
      'Phân tích đặt độ dài ngày cạnh giấc ngủ của bạn.';

  @override
  String get onboardingLocationFromZone => 'Theo múi giờ của bạn';

  @override
  String get onboardingLocationTitle => 'Bầu trời của riêng bạn';

  @override
  String get onboardingLocationAllow => 'Cho phép vị trí';

  @override
  String onboardingLocationPrivacy(String system) {
    return 'Chỉ vị trí gần đúng, và nó ở lại trên điện thoại này. Tiếp theo $system sẽ hỏi.';
  }

  @override
  String get onboardingLocationRefused =>
      'Vậy cũng được. Cài đặt › Giờ mặt trời có thể dùng vị trí sau.';

  @override
  String onboardingLocationRefusedCity(String city) {
    return 'Vậy cũng được. Bình minh và hoàng hôn sẽ theo múi giờ của bạn, $city. Cài đặt › Giờ mặt trời có thể dùng vị trí sau.';
  }

  @override
  String onboardingLocationSkyLabel(String month, String dayLength) {
    return '$month · $dayLength';
  }

  @override
  String get onboardingBuildingTitle => 'Đang lập kế hoạch';

  @override
  String get onboardingBuildingBody => 'Từ câu trả lời của bạn, từng bước một.';

  @override
  String get onboardingSeeMyPlan => 'Xem kế hoạch';

  @override
  String onboardingPlanTargets(String wake, String goal) {
    return 'Dậy lúc $wake, ngủ $goal';
  }

  @override
  String onboardingPlanTargetsResult(String bed, String lightsOut) {
    return 'đi ngủ lúc $bed, tắt đèn trước $lightsOut';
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
      other: '$count điều khác',
    );
    return '$first, $second, $third và $_temp0';
  }

  @override
  String onboardingPlanConcernsResult(int count, String countWord) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'báo cáo sẽ theo dõi cả $countWord',
      two: 'báo cáo sẽ theo dõi cả hai',
      one: 'báo cáo sẽ theo dõi điều này',
    );
    return '$_temp0';
  }

  @override
  String onboardingPlanCountWord(String count) {
    String _temp0 = intl.Intl.selectLogic(count, {
      '3': 'ba',
      '4': 'bốn',
      '5': 'năm',
      '6': 'sáu',
      '7': 'bảy',
      '8': 'tám',
      '9': 'chín',
      '10': 'mười',
      'other': '$count',
    });
    return '$_temp0';
  }

  @override
  String onboardingPlanRoomResult(int level) {
    return 'Puff ghi lại âm thanh trên $level dB';
  }

  @override
  String onboardingPlanWatch(int count, String source) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$source, $count đêm gần nhất',
      one: '$source, đêm qua',
    );
    return '$_temp0';
  }

  @override
  String onboardingPlanWatchAverage(String asleep) {
    return 'trung bình $asleep';
  }

  @override
  String onboardingPlanWatchAverageGain(String asleep, String gain) {
    return 'trung bình $asleep · cần thêm $gain';
  }

  @override
  String onboardingPlanSunrise(String time) {
    return 'Bình minh lúc $time ở nơi bạn';
  }

  @override
  String onboardingPlanSmartWindow(String from, String wake) {
    return 'khung giờ thông minh $from – $wake';
  }

  @override
  String onboardingPlanWakeAt(String wake) {
    return 'dậy lúc $wake';
  }

  @override
  String get onboardingConcernFallingAsleep => 'khó vào giấc';

  @override
  String get onboardingConcernWakingAtNight => 'thức giấc giữa đêm';

  @override
  String get onboardingConcernWakingTired => 'dậy vẫn mệt';

  @override
  String get onboardingConcernSnoring => 'ngáy';

  @override
  String get onboardingConcernUnderstandingSleep => 'hiểu giấc ngủ của bạn';

  @override
  String get onboardingConcernStress => 'căng thẳng';

  @override
  String get onboardingConcernLateScreens => 'màn hình về khuya';

  @override
  String get onboardingConcernIrregularSchedule => 'lịch thất thường';

  @override
  String get onboardingConcernRacingThoughts => 'suy nghĩ miên man';

  @override
  String get onboardingConcernTemperature => 'nhiệt độ phòng';

  @override
  String get onboardingConcernPartner => 'người ngủ cùng';

  @override
  String get onboardingConcernChildren => 'con nhỏ';

  @override
  String get onboardingConcernPet => 'thú cưng';

  @override
  String get onboardingConcernNoise => 'tiếng ồn';

  @override
  String get onboardingConcernBathroomBreaks => 'dậy đi vệ sinh';

  @override
  String get onboardingConcernCaffeine => 'cà phê muộn';

  @override
  String get onboardingConcernAlcohol => 'rượu bia';

  @override
  String get onboardingSummaryChapter => 'CHƯƠNG 3 · KẾ HOẠCH CỦA BẠN';

  @override
  String get onboardingSummaryTitle => 'Kế hoạch của bạn';

  @override
  String onboardingSummaryReminder(String time) {
    return 'Nhắc giờ ngủ lúc $time';
  }

  @override
  String get onboardingStagesApple => 'Giai đoạn ngủ từ Apple Watch';

  @override
  String get onboardingStagesWatch => 'Giai đoạn ngủ từ đồng hồ';

  @override
  String get onboardingSoundsPhone => 'Âm thanh từ điện thoại';

  @override
  String get onboardingMovementPhone => 'Cử động từ điện thoại trên nệm';

  @override
  String get onboardingJournalNights => 'Các đêm bạn thêm vào Nhật ký';

  @override
  String get onboardingJournalMicOff =>
      'Micrô đang tắt nên điện thoại không đo';

  @override
  String get onboardingEveryNight => 'Mỗi đêm';

  @override
  String onboardingGoalPerNight(String goal) {
    return '$goal mỗi đêm';
  }

  @override
  String onboardingSmartFrom(String time) {
    return 'Báo thông minh từ $time';
  }

  @override
  String get onboardingSignInFailed => 'Không thể đăng nhập.';

  @override
  String get onboardingSignInTitle => 'Giữ lại các đêm';

  @override
  String get onboardingSignInBody =>
      'Các đêm và gói đăng ký đi cùng tài khoản của bạn, trên điện thoại này và cả chiếc tiếp theo.';

  @override
  String get onboardingSignInApple => 'Đăng nhập bằng Apple';

  @override
  String get onboardingSignInGoogle => 'Tiếp tục với Google';

  @override
  String get onboardingSignInEmail => 'Tiếp tục với email';

  @override
  String get onboardingSoundsGathering => 'Đang tải âm thanh cho đêm';

  @override
  String get onboardingSoundsOfflineTitle => 'Âm thanh cần kết nối mạng';

  @override
  String get onboardingSoundsFailedTitle => 'Không tải được âm thanh';

  @override
  String get onboardingSoundsOfflineBody =>
      'GoodNight tải âm thanh ban đêm một lần. Sau đó chúng phát ngoại tuyến.';

  @override
  String get onboardingSoundsFailedBody =>
      'GoodNight sẽ tự thử lại sau giây lát.';

  @override
  String onboardingTrialTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count đêm đầu tiên của bạn miễn phí',
      one: 'Đêm đầu tiên của bạn miễn phí',
    );
    return '$_temp0';
  }

  @override
  String get onboardingTrialTonight => 'Đêm nay';

  @override
  String onboardingTrialNight(int night) {
    return 'Đêm $night';
  }

  @override
  String get onboardingTrialOpensTitle => 'Đêm nay: mọi thứ đều mở';

  @override
  String get onboardingTrialOpensLine => 'Hôm nay bạn không phải trả gì.';

  @override
  String onboardingTrialReminderTitle(int night) {
    return 'Đêm $night: chúng tôi nhắc bạn';
  }

  @override
  String get onboardingTrialReminderLine =>
      'Một lời nhắc hai ngày trước khi kết thúc.';

  @override
  String get onboardingTrialCheckDate => 'Xem ngày trong Cài đặt.';

  @override
  String onboardingTrialPlanTitle(int night) {
    return 'Sau đêm $night: gói của bạn bắt đầu';
  }

  @override
  String get onboardingTrialPlanLine =>
      'Hủy bất cứ lúc nào trước đó và không bị tính phí.';

  @override
  String onboardingTrialTryFor(String price) {
    return 'Dùng thử với $price';
  }

  @override
  String onboardingTrialNightsLabel(int count, int reminder) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count đêm miễn phí từ đêm nay, có lời nhắc vào đêm $reminder.',
    );
    return '$_temp0';
  }

  @override
  String onboardingTrialNightsLabelNoReminder(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count đêm miễn phí từ đêm nay.',
    );
    return '$_temp0';
  }

  @override
  String get reminderChannelName => 'Nhắc giờ ngủ';

  @override
  String get reminderChannelDescription => 'Lời nhắc trước giờ ngủ mục tiêu.';

  @override
  String get reminderNotificationTitle => 'Đến lúc thư giãn';

  @override
  String reminderNotificationBody(String time, String goal) {
    return 'Ngủ lúc $time để giữ mục tiêu $goal.';
  }

  @override
  String get reminderUnreadable =>
      'Không đọc được lời nhắc giờ ngủ. Đang hiển thị mặc định.';

  @override
  String get reminderNotSaved => 'Không lưu được lời nhắc giờ ngủ.';

  @override
  String get reminderSection => 'Thông báo';

  @override
  String get reminderTitle => 'Nhắc giờ ngủ';

  @override
  String get reminderOff => 'Tắt';

  @override
  String get reminderNotificationsOff =>
      'Thông báo đang tắt: lời nhắc không thể hiện.';

  @override
  String reminderSheetMessage(String time) {
    return 'Trước giờ ngủ lúc $time, tính từ giờ dậy và mục tiêu giấc ngủ.';
  }

  @override
  String reminderAt(String time) {
    return 'Lúc $time';
  }

  @override
  String get reminderRemindMe => 'Nhắc tôi';

  @override
  String reminderLeadBefore(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes phút trước',
    );
    return '$_temp0';
  }

  @override
  String get reminderRefusedTitle => 'Thông báo đang tắt';

  @override
  String reminderRefusedMessage(String system) {
    return 'Lời nhắc đã bật, nhưng $system sẽ không hiện cho đến khi bạn cho phép thông báo.';
  }

  @override
  String get reminderTurnOn => 'Bật';

  @override
  String get reminderNotNow => 'Để sau';

  @override
  String get reviewTitle => 'Bạn thích GoodNight chứ?';

  @override
  String get reviewMessage => 'Câu trả lời giúp chúng tôi cải thiện.';

  @override
  String get reviewYes => 'Có!';

  @override
  String get reviewNo => 'Không hẳn';

  @override
  String get reviewClose => 'Đóng';

  @override
  String get reviewThanksTitle => 'Cảm ơn bạn đã chia sẻ';

  @override
  String get reviewThanksMessage =>
      'Hãy cho chúng tôi biết cần cải thiện gì, chúng tôi sẽ xem xét.';

  @override
  String get reviewWriteToUs => 'Viết cho chúng tôi';

  @override
  String get soundsSettingsUnreadable =>
      'Không đọc được Lưu đoạn ghi. Đang hiển thị mặc định.';

  @override
  String get soundsSettingsNotSaved => 'Không lưu được Lưu đoạn ghi.';

  @override
  String get soundsSettingsSection => 'Âm thanh ban đêm';

  @override
  String get soundsSaveClips => 'Lưu đoạn ghi';

  @override
  String get soundsSaveClipsSubtitle =>
      'Dù bật hay tắt, âm thanh vẫn được ghi nhận và bản ghi âm được gửi để huấn luyện GoodNight';

  @override
  String get soundsQuestionsTitle => 'Giúp Puff học hỏi';

  @override
  String soundsQuestionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ba âm thanh chúng tôi chưa chắc.',
      two: 'Hai âm thanh chúng tôi chưa chắc.',
      one: 'Một âm thanh chúng tôi chưa chắc.',
    );
    return '$_temp0';
  }

  @override
  String get soundsStopClip => 'Dừng đoạn ghi';

  @override
  String get soundsPlayClip => 'Phát đoạn ghi';

  @override
  String get soundsQuestionsThanks => 'Cảm ơn bạn! Puff học thêm được rồi.';

  @override
  String get soundsYes => 'Có';

  @override
  String get soundsNo => 'Không';

  @override
  String get soundsWhatWasIt => 'Đó là gì?';

  @override
  String get soundsSomethingElse => 'Thứ khác';

  @override
  String get soundsAskSnoring => 'Đây có phải tiếng ngáy?';

  @override
  String get soundsAskCough => 'Đây có phải tiếng ho?';

  @override
  String get soundsAskSpeech => 'Đây có phải tiếng nói?';

  @override
  String get soundsAskNoise => 'Đây có phải tiếng ồn lớn?';

  @override
  String get soundsKindSnoring => 'Ngáy';

  @override
  String get soundsKindCough => 'Ho';

  @override
  String get soundsKindSpeech => 'Nói mớ';

  @override
  String get soundsKindNoise => 'Tiếng ồn lớn';

  @override
  String soundsSeconds(int seconds) {
    return '$seconds giây';
  }

  @override
  String soundsGroupLine(String kind, String amount) {
    return '$kind · $amount';
  }

  @override
  String soundsGroupLineUnknown(String kind, String amount) {
    return '$kind · $amount · không rõ loại';
  }

  @override
  String get soundsChipAll => 'Tất cả';

  @override
  String get soundsChipNoise => 'Tiếng ồn';

  @override
  String get soundsNoClipsSnoring => 'Không còn đoạn ghi tiếng ngáy.';

  @override
  String get soundsNoClipsCough => 'Không còn đoạn ghi tiếng ho.';

  @override
  String get soundsNoClipsSpeech => 'Không còn đoạn ghi tiếng nói.';

  @override
  String get soundsNoClipsNoise => 'Không còn đoạn ghi tiếng ồn lớn.';

  @override
  String get soundsNoneSnoring => 'Không nghe thấy tiếng ngáy.';

  @override
  String get soundsNoneCough => 'Không nghe thấy tiếng ho.';

  @override
  String get soundsNoneSpeech => 'Không nghe thấy tiếng nói.';

  @override
  String get soundsNoneNoise => 'Không nghe thấy tiếng ồn lớn.';

  @override
  String soundsSpan(String from, String to) {
    return '$from–$to';
  }

  @override
  String get soundsPageTitle => 'Âm thanh ban đêm';

  @override
  String get soundsDeleteFailed => 'Không thể xóa đoạn ghi. Hãy thử lại.';

  @override
  String get soundsNightGoneTitle => 'Đêm này không còn';

  @override
  String get soundsNightGoneMessage => 'Có thể nó đã bị xóa.';

  @override
  String get soundsBack => 'Quay lại';

  @override
  String get soundsNightFailedTitle => 'Không thể mở đêm';

  @override
  String get soundsNightFailedMessage => 'Quay lại và thử lại.';

  @override
  String soundsHeaderClips(String night, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$night · $count đoạn ghi',
    );
    return '$_temp0';
  }

  @override
  String soundsHeaderSounds(String night, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$night · $count âm thanh',
    );
    return '$_temp0';
  }

  @override
  String get soundsClipsOff =>
      'Lưu đoạn ghi đang tắt, nên không thể phát các âm thanh này.';

  @override
  String get soundsSettingsLink => 'Cài đặt';

  @override
  String soundsMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Thêm $count âm thanh.',
    );
    return '$_temp0';
  }

  @override
  String get soundsPlay => 'Phát';

  @override
  String get soundsDelete => 'Xóa';

  @override
  String soundsDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã xóa $count âm thanh',
      one: 'Đã xóa đoạn ghi',
    );
    return '$_temp0';
  }

  @override
  String get soundsUndo => 'Hoàn tác';

  @override
  String soundsClipPlace(String time, int index, int total) {
    return '$time · $index/$total';
  }

  @override
  String get soundsClipNotPlayed => 'Không thể phát đoạn ghi này.';

  @override
  String soundsDeleteSounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Xóa $count âm thanh',
      one: 'Xóa',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardTitle => 'Âm thanh';

  @override
  String soundsCardShaded(String spans) {
    return 'Vùng tô màu: âm thanh của bạn đang phát, $spans.';
  }

  @override
  String soundsCardPlayedSpan(String from, String to) {
    return '$from – $to';
  }

  @override
  String get soundsCardAllNight =>
      'Âm thanh của bạn phát suốt đêm, nên không lắng nghe âm thanh trong đêm.';

  @override
  String get soundsCardListen => 'Nghe lại đêm';

  @override
  String get soundsCardSee => 'Xem âm thanh trong đêm';

  @override
  String soundsCardClips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count đoạn ghi',
    );
    return '$_temp0';
  }

  @override
  String soundsCardSounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count âm thanh',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardNone => 'Không có';

  @override
  String get soundsCardWearable =>
      'Để nghe tiếng ngáy và nói mớ, hãy bắt đầu đêm ở Đêm nay với điện thoại trên giường.';

  @override
  String get soundsCardQuiet =>
      'Một đêm yên tĩnh. Không nghe thấy tiếng ngáy, ho hay nói mớ.';

  @override
  String get soundsCardSnoring => 'Ngáy';

  @override
  String soundsCardCoughs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ho',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardTalking => 'Nói mớ';

  @override
  String soundsCardNoises(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tiếng ồn lớn',
    );
    return '$_temp0';
  }

  @override
  String soundsCardCount(String value, String label) {
    return '$value $label';
  }

  @override
  String get soundsActivityPause => 'Tạm dừng';

  @override
  String get soundsActivityPlay => 'Phát';

  @override
  String get soundsActivityStop => 'Dừng';

  @override
  String get soundscapeMixSaved => 'Đã lưu bản phối.';

  @override
  String get soundscapeMixNotSaved => 'Không lưu được bản phối.';

  @override
  String get soundscapeTryAgain => 'Thử lại';

  @override
  String get soundscapeNotPlayed => 'Không thể phát âm thanh.';

  @override
  String soundscapeNotDownloadedNamed(String name) {
    return 'Không tải được $name.';
  }

  @override
  String get soundscapeNotDownloaded => 'Không tải được âm thanh.';

  @override
  String get soundscapeGettingSounds => 'Đang tải âm thanh';

  @override
  String get soundscapeStopSounds => 'Dừng âm thanh';

  @override
  String get soundscapePlaySounds => 'Phát âm thanh';

  @override
  String get soundscapeSaveMix => 'Lưu bản phối';

  @override
  String get soundscapeAllNight => 'Cả đêm';

  @override
  String get soundscapeTimerTitle => 'Dừng âm thanh sau';

  @override
  String get soundscapeAllSoundsTitle => 'Mọi âm thanh';

  @override
  String get soundscapeAllSoundsMessage =>
      'Chạm vào một âm thanh để thêm vào bản phối.';

  @override
  String get soundscapeMixFullLead => 'Bản phối đã đầy.';

  @override
  String soundscapeMixFullMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Bản phối chứa được $count âm thanh: bỏ một âm thanh khỏi vòng để thêm âm thanh khác.',
    );
    return '$_temp0';
  }

  @override
  String soundscapeMinutesLeft(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'còn $minutes phút',
    );
    return '$_temp0';
  }

  @override
  String soundscapeControlLine(String title, String left) {
    return '$title · $left';
  }

  @override
  String soundscapeGetting(String title) {
    return 'Đang tải $title';
  }

  @override
  String soundscapePause(String title) {
    return 'Tạm dừng $title';
  }

  @override
  String soundscapePlay(String title) {
    return 'Phát $title';
  }

  @override
  String get soundscapeCardTitle => 'Âm thanh';

  @override
  String soundscapeCardOn(String title, String timer) {
    return 'Âm thanh: $title, $timer';
  }

  @override
  String soundscapeCardOffLabel(String title) {
    return 'Âm thanh: $title, tắt';
  }

  @override
  String get soundscapeCardOff => 'Tắt';

  @override
  String get soundscapeCardAllNight =>
      'Âm thanh của bạn phát suốt đêm, nên đêm nay sẽ không lắng nghe âm thanh.';

  @override
  String get soundscapePageFailedTitle => 'Không thể mở Âm thanh';

  @override
  String get soundscapePageFailedMessage => 'Đóng ứng dụng rồi mở lại.';

  @override
  String get soundscapePageLabel => 'ÂM THANH';

  @override
  String get soundscapePlaybackChannel => 'Âm thanh';

  @override
  String get soundscapePlaybackTitle => 'Âm thanh của bạn đang phát';

  @override
  String get soundscapeSaveMixTitle => 'Lưu bản phối';

  @override
  String get soundscapeSaveMixMessage => 'Đặt tên cho bản phối của bạn.';

  @override
  String get soundscapeRenameMixTitle => 'Đổi tên bản phối';

  @override
  String get soundscapeRenameMixMessage => 'Đặt tên mới cho bản phối này.';

  @override
  String get soundscapeMixNameLabel => 'Tên';

  @override
  String get soundscapeMixNameSave => 'Lưu';

  @override
  String get soundscapeMixRename => 'Đổi tên';

  @override
  String get soundscapeMixDelete => 'Xóa';

  @override
  String get soundscapeMixDeleted => 'Đã xóa bản phối.';

  @override
  String get soundscapeUndo => 'Hoàn tác';

  @override
  String get soundscapeMixNotDeleted => 'Không xóa được bản phối.';

  @override
  String soundscapeMixesFull(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bạn có $count bản phối đã lưu. Xóa một bản để lưu bản khác.',
    );
    return '$_temp0';
  }

  @override
  String get soundscapeMixOptionsHint => 'Đổi tên hoặc xóa';

  @override
  String get subscriptionPlanMonthly => 'Hàng tháng';

  @override
  String get subscriptionPlanYearly => 'Hàng năm';

  @override
  String get subscriptionPlanLifetime => 'Trọn đời';

  @override
  String subscriptionPerMonth(String price) {
    return '$price/tháng';
  }

  @override
  String subscriptionPerYear(String price) {
    return '$price/năm';
  }

  @override
  String get subscriptionTitle => 'Dùng GoodNight';

  @override
  String get subscriptionTitleTrial => 'Dùng thử GoodNight miễn phí';

  @override
  String get subscriptionSubscribe => 'Đăng ký';

  @override
  String subscriptionTryFor(String price) {
    return 'Dùng thử với $price';
  }

  @override
  String subscriptionTermsMonthly(String price) {
    return '$price. Tự gia hạn hàng tháng cho đến khi hủy.';
  }

  @override
  String subscriptionTermsYearly(String price) {
    return '$price. Tự gia hạn hàng năm cho đến khi hủy.';
  }

  @override
  String subscriptionTermsTrialMonthly(String trial, String price) {
    return 'Miễn phí $trial, sau đó $price. Tự gia hạn hàng tháng cho đến khi hủy.';
  }

  @override
  String subscriptionTermsTrialYearly(String trial, String price) {
    return 'Miễn phí $trial, sau đó $price. Tự gia hạn hàng năm cho đến khi hủy.';
  }

  @override
  String subscriptionDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ngày',
    );
    return '$_temp0';
  }

  @override
  String subscriptionWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tuần',
    );
    return '$_temp0';
  }

  @override
  String subscriptionMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tháng',
    );
    return '$_temp0';
  }

  @override
  String subscriptionYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count năm',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTrialChip(String trial) {
    return 'Miễn phí $trial';
  }

  @override
  String get subscriptionNoTrial => 'không dùng thử';

  @override
  String get subscriptionToday => 'Hôm nay';

  @override
  String get subscriptionTodayFree => 'Toàn quyền truy cập, miễn phí';

  @override
  String subscriptionDay(int day) {
    return 'Ngày $day';
  }

  @override
  String get subscriptionReminderLine =>
      'Nhắc bạn hai ngày trước khi hết miễn phí';

  @override
  String get subscriptionCheckDate => 'Xem ngày trong Cài đặt';

  @override
  String subscriptionChargeLine(String price) {
    return 'Bắt đầu tính $price, trừ khi bạn hủy';
  }

  @override
  String subscriptionTodayPaid(String price) {
    return '$price, toàn quyền truy cập';
  }

  @override
  String get subscriptionEveryMonth => 'Mỗi tháng';

  @override
  String get subscriptionEveryYear => 'Mỗi năm';

  @override
  String subscriptionRenewsLine(String price) {
    return 'Gia hạn $price, cho đến khi bạn hủy';
  }

  @override
  String subscriptionNothingBefore(int day) {
    return 'Hủy bất cứ lúc nào. Không tính phí trước ngày $day.';
  }

  @override
  String get subscriptionCancelInSettings =>
      'Hủy bất cứ lúc nào trong Cài đặt.';

  @override
  String subscriptionFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ngày dùng thử miễn phí',
      one: 'một ngày miễn phí',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tuần dùng thử miễn phí',
      one: 'một tuần miễn phí',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tháng dùng thử miễn phí',
      one: 'một tháng miễn phí',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count năm dùng thử miễn phí',
      one: 'một năm miễn phí',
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
    return 'Gói $trialPlan có $trial. Gói $plan bắt đầu hôm nay với giá $price.';
  }

  @override
  String subscriptionWinBackElsewhere(
    String trialPlan,
    String length,
    String plan,
    String price,
  ) {
    return 'Gói $trialPlan được miễn phí $length. Gói $plan bắt đầu hôm nay với giá $price.';
  }

  @override
  String get subscriptionShieldTitle => 'Không tính phí';

  @override
  String subscriptionShieldLine(int day) {
    return 'trước ngày $day';
  }

  @override
  String get subscriptionShieldCancelTitle => 'Hủy';

  @override
  String get subscriptionShieldCancelLine => 'bất cứ lúc nào';

  @override
  String subscriptionShieldRemind(int day, String price, int reminder) {
    return 'Miễn phí đến ngày $day, sau đó $price trừ khi bạn hủy. Chúng tôi sẽ nhắc bạn vào ngày $reminder.';
  }

  @override
  String subscriptionShieldCheckDate(int day, String price) {
    return 'Miễn phí đến ngày $day, sau đó $price trừ khi bạn hủy. Xem ngày trong Cài đặt.';
  }

  @override
  String subscriptionShieldFree(int day, String price) {
    return 'Miễn phí đến ngày $day, sau đó $price trừ khi bạn hủy.';
  }

  @override
  String subscriptionShieldMonthly(String price) {
    return '$price hôm nay, sau đó mỗi tháng cho đến khi bạn hủy.';
  }

  @override
  String subscriptionShieldYearly(String price) {
    return '$price hôm nay, sau đó mỗi năm cho đến khi bạn hủy.';
  }

  @override
  String get subscriptionNothingToRestore =>
      'Không tìm thấy gói đăng ký để khôi phục.';

  @override
  String get subscriptionNotEntitled =>
      'Giao dịch đã thành công nhưng chưa được kích hoạt. Hãy thử Khôi phục.';

  @override
  String get subscriptionPending =>
      'Đang chờ phê duyệt. GoodNight sẽ mở khi được duyệt.';

  @override
  String get subscriptionOffline =>
      'Bạn đang ngoại tuyến. Hãy kết nối và thử lại.';

  @override
  String get subscriptionStoreUnavailable =>
      'Thiết bị này không hỗ trợ mua hàng.';

  @override
  String get subscriptionPlanUnavailable => 'Gói này hiện không khả dụng.';

  @override
  String get subscriptionAlreadyOwned =>
      'Bạn đã có gói này. Hãy thử Khôi phục.';

  @override
  String get subscriptionFailed => 'Đã có lỗi. Hãy thử lại.';

  @override
  String get subscriptionFinishFailed => 'Không thể hoàn tất. Hãy thử lại.';

  @override
  String get subscriptionTryAgain => 'Thử lại';

  @override
  String get subscriptionLastStep => 'Bước cuối';

  @override
  String get subscriptionLoadFailedTitle => 'Không tải được các gói';

  @override
  String get subscriptionLoadFailedMessage => 'Kiểm tra kết nối và thử lại.';

  @override
  String get subscriptionRestore => 'Khôi phục';

  @override
  String get subscriptionRestoring => 'Đang khôi phục…';

  @override
  String get subscriptionTerms => 'Điều khoản';

  @override
  String get subscriptionPrivacy => 'Quyền riêng tư';

  @override
  String get subscriptionReminderChannel => 'Nhắc thời gian miễn phí';

  @override
  String get subscriptionReminderChannelInfo =>
      'Lời nhắc hai ngày trước khi thời gian miễn phí kết thúc.';

  @override
  String get subscriptionReminderTitle =>
      'Thời gian miễn phí của bạn kết thúc sau hai ngày';

  @override
  String get subscriptionReminderBody =>
      'Bạn sẽ không bị tính phí nếu hủy hôm nay.';

  @override
  String subscriptionRowTitle(String plan) {
    return 'GoodNight $plan';
  }

  @override
  String subscriptionEnds(String date) {
    return 'Kết thúc $date';
  }

  @override
  String subscriptionFreeUntil(String date) {
    return 'Miễn phí đến ngày $date';
  }

  @override
  String subscriptionFreeUntilThen(String date, String price) {
    return 'Miễn phí đến ngày $date, sau đó $price';
  }

  @override
  String subscriptionRenews(String date) {
    return 'Gia hạn $date';
  }

  @override
  String subscriptionRenewsAt(String date, String price) {
    return 'Gia hạn $date với giá $price';
  }

  @override
  String get subscriptionBillingIssue =>
      'Kho ứng dụng không thu được khoản thanh toán gần nhất. Hãy cập nhật trong Quản lý gói đăng ký.';

  @override
  String get subscriptionManageFailed =>
      'Không mở được trang gói đăng ký của kho ứng dụng.';

  @override
  String get subscriptionSection => 'Gói đăng ký';

  @override
  String get subscriptionManage => 'Quản lý gói đăng ký';

  @override
  String get subscriptionDeleteTitle => 'Bạn đang có gói đăng ký';

  @override
  String get subscriptionDeleteMessage =>
      'Xóa tài khoản không hủy gói đăng ký. Kho ứng dụng vẫn tính phí cho đến khi bạn hủy ở đó.';

  @override
  String get subscriptionDeleteContinue => 'Tiếp tục xóa';

  @override
  String subscriptionStartFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bắt đầu $count ngày miễn phí',
      one: 'Bắt đầu một ngày miễn phí',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bắt đầu $count tuần miễn phí',
      one: 'Bắt đầu một tuần miễn phí',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bắt đầu $count tháng miễn phí',
      one: 'Bắt đầu một tháng miễn phí',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bắt đầu $count năm miễn phí',
      one: 'Bắt đầu một năm miễn phí',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Toàn quyền truy cập, miễn phí $count ngày',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Toàn quyền truy cập, miễn phí $count tuần',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Toàn quyền truy cập, miễn phí $count tháng',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Toàn quyền truy cập, miễn phí $count năm',
    );
    return '$_temp0';
  }

  @override
  String subscriptionWinBackChip(String length) {
    return 'Chào mừng trở lại · miễn phí $length';
  }

  @override
  String subscriptionNothingBeforeDate(String date) {
    return 'Hủy bất cứ lúc nào. Không tính phí trước ngày $date.';
  }

  @override
  String subscriptionShieldLineDate(String date) {
    return 'trước ngày $date';
  }

  @override
  String subscriptionShieldRemindDate(
    String date,
    String price,
    String reminder,
  ) {
    return 'Miễn phí đến ngày $date, sau đó $price trừ khi bạn hủy. Chúng tôi sẽ nhắc bạn vào ngày $reminder.';
  }

  @override
  String subscriptionShieldCheckSettingsDate(String date, String price) {
    return 'Miễn phí đến ngày $date, sau đó $price trừ khi bạn hủy. Xem ngày trong Cài đặt.';
  }

  @override
  String subscriptionShieldFreeDate(String date, String price) {
    return 'Miễn phí đến ngày $date, sau đó $price trừ khi bạn hủy.';
  }

  @override
  String sunUpSince(String time) {
    return 'Mặt trời đã lên từ $time.';
  }

  @override
  String sunUpSinceAbout(String time) {
    return 'Mặt trời đã lên từ khoảng $time.';
  }

  @override
  String sunSunriseAt(String time) {
    return 'Bình minh lúc $time.';
  }

  @override
  String sunSunriseAtAbout(String time) {
    return 'Bình minh khoảng $time.';
  }

  @override
  String get sunDaylightNow =>
      'Mười phút ánh sáng ban ngày lúc này giúp bạn ngủ ngon tối nay.';

  @override
  String get sunDaylightSoon =>
      'Mười phút ánh sáng ban ngày ngay sau đó giúp bạn ngủ ngon tối nay.';

  @override
  String get sunSection => 'Mặt trời và bầu trời';

  @override
  String get sunEstimated => 'Giờ mặt trời là ước tính.';

  @override
  String get sunAllowLocationMessage =>
      'Cho phép vị trí để có giờ bình minh và hoàng hôn của riêng bạn.';

  @override
  String get sunAllowLocation => 'Cho phép vị trí';

  @override
  String get sunTimes => 'Giờ mặt trời';

  @override
  String get sunNotKnownYet => 'Chưa xác định';

  @override
  String get sunUpAllDay => 'Mặt trời không lặn';

  @override
  String get sunDownAllDay => 'Mặt trời không mọc';

  @override
  String sunAllDayFromTimeZone(String times) {
    return '$times, theo múi giờ của bạn';
  }

  @override
  String sunTimesFromTimeZone(String sunrise, String sunset) {
    return 'Khoảng $sunrise và $sunset, theo múi giờ của bạn';
  }

  @override
  String get sunFromLocation => 'Theo vị trí của bạn';

  @override
  String sunTimesValue(String sunrise, String sunset) {
    return '$sunrise · $sunset';
  }

  @override
  String get tonightGoodMorning => 'Chào buổi sáng';

  @override
  String get tonightGoodAfternoon => 'Chào buổi chiều';

  @override
  String get tonightGoodEvening => 'Chào buổi tối';

  @override
  String get tonightCheckIn => 'Ghi cảm nhận';

  @override
  String get tonightSeeNight => 'Xem đêm của tôi';

  @override
  String get tonightStartSleep => 'Bắt đầu ngủ';

  @override
  String tonightSourceAppleWatch(String source) {
    return 'Apple Watch · qua $source';
  }

  @override
  String tonightSourceWatch(String source) {
    return 'Đồng hồ của bạn · qua $source';
  }

  @override
  String get tonightTitle => 'Đêm nay';

  @override
  String tonightLastNightScore(int score) {
    return 'Đêm qua $score';
  }

  @override
  String get tonightAllowMicrophone => 'Cho phép micrô';

  @override
  String tonightNoPhoneWatch(String link) {
    return 'Các đêm lấy từ đồng hồ của bạn. $link để đo bằng cả điện thoại.';
  }

  @override
  String tonightNoPhoneJournal(String link) {
    return 'Các đêm lấy từ Nhật ký. $link để đo bằng điện thoại.';
  }

  @override
  String get tonightLastNight => 'Đêm qua';

  @override
  String tonightTimeRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get tonightAsleep => 'ngủ';

  @override
  String get tonightInBed => 'trên giường';

  @override
  String get tonightToFallAsleep => 'để vào giấc';

  @override
  String get tonightEstimated => 'Ước tính từ điện thoại';

  @override
  String get tonightTargetsSaveFailed => 'Không lưu được mục tiêu giấc ngủ.';

  @override
  String get tonightBedSheetTitle => 'Giờ ngủ';

  @override
  String tonightBedOutOfRange(String earliest, String latest) {
    return 'Giờ ngủ phải từ $earliest đến $latest.';
  }

  @override
  String get tonightSave => 'Lưu';

  @override
  String get trackedNightWakeUpBy => 'Thức dậy trước';

  @override
  String trackedNightWakeUpByTime(String time) {
    return 'Thức dậy trước $time';
  }

  @override
  String get trackedNightAlarmOff => 'Tắt';

  @override
  String get trackedNightAlarmTonight => 'Báo thức đêm nay';

  @override
  String get trackedNightWindowOff => 'Tắt';

  @override
  String trackedNightAlarmTooLate(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Chỉ có thể reo tối đa $hours giờ sau khi bắt đầu.',
    );
    return '$_temp0';
  }

  @override
  String trackedNightSmartWindow(String from, String wake) {
    return 'Từ $from đến $wake, lúc bạn ngủ nông nhất.';
  }

  @override
  String get trackedNightAlarmNotificationsOff =>
      'Thông báo đang tắt: Báo lại và Dừng chỉ có trong ứng dụng.';

  @override
  String get trackedNightNoAlarmTonight =>
      'Đêm nay không có báo thức. Sáng mai bạn tự kết thúc đêm.';

  @override
  String get trackedNightWakeSheetMessage =>
      'Đánh thức thông minh có thể reo sớm hơn, không bao giờ muộn hơn.';

  @override
  String trackedNightWakeTooLate(int hours, String latest) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other:
          'Chỉ có thể reo tối đa $hours giờ sau khi bắt đầu. Bây giờ muộn nhất là $latest.',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightSave => 'Lưu';

  @override
  String get trackedNightCheckInOpenFailedTitle => 'Không thể mở đêm';

  @override
  String get trackedNightCheckInOpenFailedMessage => 'Quay lại và thử lại.';

  @override
  String get trackedNightBack => 'Quay lại';

  @override
  String get trackedNightFinishFailed => 'Không thể kết thúc đêm. Hãy thử lại.';

  @override
  String get trackedNightFinishFailedLater =>
      'Không thể kết thúc đêm. Hãy thử lại, hoặc quay lại: đêm sẽ được kết thúc khi GoodNight mở lần sau.';

  @override
  String get trackedNightBackToTonight => 'Về Đêm nay';

  @override
  String get trackedNightGoodMorning => 'Chào buổi sáng';

  @override
  String get trackedNightHowDoYouFeel => 'Bạn thấy thế nào?';

  @override
  String trackedNightCheckInNight(String night, String start, String end) {
    return '$night · $start – $end';
  }

  @override
  String get trackedNightNoteLabel => 'Ghi chú';

  @override
  String get trackedNightNoteHint => 'Có gì về đêm qua không? (không bắt buộc)';

  @override
  String get trackedNightSeeMyNight => 'Xem đêm của tôi';

  @override
  String get trackedNightTagsTonight => 'Đêm nay';

  @override
  String trackedNightTagsHealthSource(String store) {
    return 'Bài tập và số bước lấy từ $store.';
  }

  @override
  String get trackedNightTagsTitle => 'Thẻ';

  @override
  String get trackedNightTagsEdit => 'Sửa';

  @override
  String get trackedNightTagsNone => 'Đêm này không có thẻ.';

  @override
  String trackedNightWorkoutAt(String time) {
    return 'Tập luyện $time';
  }

  @override
  String trackedNightWorkoutFrom(String time, String store) {
    return 'Buổi tập $time lấy từ $store.';
  }

  @override
  String get trackedNightDone => 'Xong';

  @override
  String get trackedNightDeleteFailed => 'Không thể xóa đêm. Hãy thử lại.';

  @override
  String get trackedNightAnswerSaveFailed =>
      'Không lưu được câu trả lời. Hãy thử lại.';

  @override
  String get trackedNightTagsSaveFailed => 'Không lưu được thẻ. Hãy thử lại.';

  @override
  String get trackedNightGoneTitle => 'Đêm này không còn';

  @override
  String get trackedNightGoneMessage => 'Có thể nó đã bị xóa.';

  @override
  String trackedNightStoppedPartial(String time) {
    return 'Dừng lúc $time · đêm không trọn';
  }

  @override
  String get trackedNightWhy => 'Vì sao';

  @override
  String get trackedNightSources => 'Nguồn';

  @override
  String get trackedNightHowWeMeasure => 'Cách chúng tôi đo';

  @override
  String trackedNightInterruptedBanner(String time) {
    return 'GoodNight đã dừng lúc $time, nên phần còn lại của đêm không được đo. Đây là những gì đã ghi nhận.';
  }

  @override
  String get trackedNightNoMovementTitle => 'Không cảm nhận được cử động';

  @override
  String get trackedNightNoMovementMessage =>
      'Tối nay, hãy úp điện thoại trên nệm, cạnh gối.';

  @override
  String get trackedNightStages => 'Giai đoạn';

  @override
  String trackedNightMeasuredSpan(String start, String end) {
    return 'Đã đo $start – $end';
  }

  @override
  String trackedNightInBed(String duration) {
    return '$duration trên giường';
  }

  @override
  String get trackedNightFeltAwful => 'Bạn thấy rất tệ';

  @override
  String get trackedNightFeltPoor => 'Bạn thấy tệ';

  @override
  String get trackedNightFeltOkay => 'Bạn thấy tạm ổn';

  @override
  String get trackedNightFeltGood => 'Bạn thấy tốt';

  @override
  String get trackedNightFeltGreat => 'Bạn thấy tuyệt';

  @override
  String get trackedNightDeleteNight => 'Xóa đêm';

  @override
  String trackedNightAsleepUntil(String time) {
    return 'Ngủ đến $time';
  }

  @override
  String get trackedNightTimeAsleep => 'Thời gian ngủ';

  @override
  String get trackedNightFellAsleepIn => 'Thời gian vào giấc';

  @override
  String get trackedNightNotRecorded => 'Không ghi nhận';

  @override
  String get trackedNightNeverSettled => 'Không ngủ được';

  @override
  String get trackedNightEfficiency => 'Hiệu quả';

  @override
  String trackedNightEfficiencyValue(int percent) {
    return '$percent%';
  }

  @override
  String get trackedNightWokeUp => 'Thức giấc';

  @override
  String trackedNightAwakenings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lần',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightLowestHeartRate => 'Nhịp tim thấp nhất';

  @override
  String trackedNightHeartRateValue(int rate) {
    return '$rate nhịp/phút';
  }

  @override
  String get trackedNightHeartRateVariability => 'Biến thiên nhịp tim';

  @override
  String trackedNightHrvValue(int milliseconds) {
    return '$milliseconds ms';
  }

  @override
  String get trackedNightHowWeMeasureMessage =>
      'Giai đoạn ngủ từ điện thoại là ước tính.';

  @override
  String get trackedNightGotIt => 'Đã hiểu';

  @override
  String get trackedNightMovementTitle => 'Cử động';

  @override
  String get trackedNightMovementBody =>
      'Trên nệm, điện thoại cảm nhận khi bạn trở mình. Những quãng nằm yên lâu được tính là ngủ nông hoặc ngủ sâu.';

  @override
  String get trackedNightSoundTitle => 'Âm thanh';

  @override
  String get trackedNightSoundBody => 'Micrô nghe căn phòng ồn đến mức nào.';

  @override
  String get trackedNightEstimateTitle => 'Ước tính, không phải chẩn đoán';

  @override
  String get trackedNightEstimateBody =>
      'Điện thoại không thấy được giấc ngủ REM. Đồng hồ có cảm biến nhịp tim đo sát hơn.';

  @override
  String trackedNightSourcesMessage(String watch, String store) {
    return '$watch đã đo đêm này. GoodNight đọc từ $store.';
  }

  @override
  String trackedNightSourcesStages(String watch) {
    return 'Từ $watch, đo bằng nhịp tim của bạn.';
  }

  @override
  String trackedNightSourcesTimesOnly(String watch) {
    return '$watch cho biết giờ ngủ, không có giai đoạn.';
  }

  @override
  String get trackedNightSourcesHeartRateTitle => 'Nhịp tim';

  @override
  String trackedNightSourcesHeartRate(String watch, String store) {
    return 'Từ $watch, đọc qua $store.';
  }

  @override
  String get trackedNightSourcesSoundsTitle => 'Âm thanh';

  @override
  String get trackedNightSourcesSoundsPhone => 'Từ điện thoại trên giường.';

  @override
  String get trackedNightSourcesSoundsNone =>
      'Bắt đầu đêm ở Đêm nay với điện thoại trên giường để nghe tiếng ngáy và nói mớ.';

  @override
  String get trackedNightSourcePhoneLowSignal =>
      'Điện thoại · chỉ có giờ, không có giai đoạn';

  @override
  String get trackedNightSourcePhoneTimes => 'Điện thoại · chỉ có giờ';

  @override
  String get trackedNightSourcePhoneStages => 'Điện thoại · giai đoạn ước tính';

  @override
  String get trackedNightSourceManual => 'Thủ công · chỉ có giờ';

  @override
  String trackedNightSourceHealthTimes(String store) {
    return '$store · chỉ có giờ';
  }

  @override
  String trackedNightSourceWatch(String watch, String store) {
    return '$watch · qua $store';
  }

  @override
  String trackedNightSourceWatchTimes(String watch, String store) {
    return '$watch · qua $store · chỉ có giờ';
  }

  @override
  String trackedNightTitle(String weekday) {
    return 'Đêm $weekday';
  }

  @override
  String trackedNightOlderTitle(String weekday, String date) {
    return '$weekday $date';
  }

  @override
  String get trackedNightScorePartial => 'Một phần';

  @override
  String get trackedNightScorePoor => 'Kém';

  @override
  String get trackedNightScoreFair => 'Khá';

  @override
  String get trackedNightScoreGood => 'Tốt';

  @override
  String get trackedNightScoreGreat => 'Tuyệt';

  @override
  String get trackedNightScoreTooShort => 'Quá ngắn';

  @override
  String get trackedNightMicrophoneDenied =>
      'Bật micrô trong Cài đặt để đo đêm.';

  @override
  String get trackedNightAlarmUnsupported =>
      'Điện thoại này không đặt được báo thức. Hãy tắt báo thức tối nay.';

  @override
  String get trackedNightStartFailed => 'Không thể bắt đầu đêm. Hãy thử lại.';

  @override
  String get trackedNightNotificationsOffTitle => 'Thông báo đang tắt';

  @override
  String get trackedNightNotificationsOffMessage =>
      'Báo thức vẫn reo, nhưng màn hình khóa sẽ không có Báo lại hay Dừng. Bật thông báo để tắt báo thức từ màn hình khóa.';

  @override
  String get trackedNightTurnOn => 'Bật';

  @override
  String get trackedNightStartAnyway => 'Vẫn bắt đầu';

  @override
  String get trackedNightSetupTitle => 'Trước khi ngủ';

  @override
  String get trackedNightPlacementTitle => 'Điện thoại trên nệm';

  @override
  String get trackedNightPlacementMessage =>
      'Cạnh gối, úp mặt xuống. Nó cảm nhận cử động và nghe căn phòng.';

  @override
  String get trackedNightCharging => 'Đang sạc. Bạn đã sẵn sàng cho đêm nay.';

  @override
  String get trackedNightPlugInTitle => 'Cắm sạc';

  @override
  String get trackedNightPlugInMessage => 'Đo cả đêm tốn khá nhiều pin.';

  @override
  String get trackedNightStart => 'Bắt đầu';

  @override
  String get trackedNightShortTitle => 'Hơi ngắn';

  @override
  String trackedNightShortMessage(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes phút là quá ngắn để đo một đêm. Bỏ đêm này?',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightDiscard => 'Bỏ';

  @override
  String get trackedNightKeepIt => 'Giữ lại';

  @override
  String get trackedNightDiscardFailed => 'Không thể bỏ đêm này.';

  @override
  String trackedNightNotKept(String day) {
    return 'Không giữ lại: bạn đã có một đêm vào $day';
  }

  @override
  String get trackedNightNoAlarm => 'Không báo thức';

  @override
  String trackedNightSmartFrom(String time) {
    return 'Báo thông minh từ $time';
  }

  @override
  String trackedNightRingsAgainAt(String time) {
    return 'Reo lại lúc $time';
  }

  @override
  String trackedNightWakeUpByRangAt(String wake, String rang) {
    return 'Thức dậy trước $wake · đã reo lúc $rang';
  }

  @override
  String trackedNightRangAt(String time) {
    return 'đã reo lúc $time';
  }

  @override
  String get trackedNightSnoozed => 'Đang báo lại';

  @override
  String trackedNightSnooze(String duration) {
    return 'Báo lại $duration';
  }

  @override
  String get trackedNightNoSnoozesLeft => 'Hết lượt báo lại';

  @override
  String get trackedNightHoldToStop => 'Giữ để dừng';
}
