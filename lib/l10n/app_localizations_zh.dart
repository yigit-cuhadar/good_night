// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get accountDeleteRemovesData => '你在 App 中的資料';

  @override
  String accountDeleteRemovesSignIn(String email) {
    return '你的登入資訊（$email）';
  }

  @override
  String get accountDeleteSubscriptionNote =>
      '這不會取消你的訂閱：在你到 App 商店取消之前，仍會持續扣款。';

  @override
  String get accountDeleteTitle => '刪除帳號';

  @override
  String get accountDeleteGuestTitle => '刪除我的資料';

  @override
  String get accountDeleteIntro => '以下內容會立即從我們的伺服器上永久刪除：';

  @override
  String get accountDeleteAfter => '你將會登出。此操作無法復原。';

  @override
  String get accountDeleteAlmostDone => '快完成了：你的資料已刪除，但登入資訊尚未刪除。請再試一次以完成。';

  @override
  String get accountDeleteFinish => '再試一次';

  @override
  String get accountDeleteConfirmTitle => '要刪除所有內容嗎？';

  @override
  String get accountDeleteConfirmBody => '你的資料將永久消失。';

  @override
  String get accountDeleteConfirmAppleBody => '你的資料將永久消失。請使用 Apple 登入以確認。';

  @override
  String get accountDeleteConfirm => '刪除';

  @override
  String get accountDeleteSignInTitle => '確認是你本人';

  @override
  String get accountDeletePasswordBody => '輸入密碼以刪除你的帳號。';

  @override
  String get accountDeleteSignInBody => '請重新登入以刪除你的帳號。';

  @override
  String get accountDeleteSignInGoogleBody => '請重新使用 Google 登入以刪除你的帳號。';

  @override
  String get accountDeleteSignInAppleBody => '請重新使用 Apple 登入以刪除你的帳號。';

  @override
  String get accountDeleteSignInOr => '或';

  @override
  String get accountDeleteUnavailable => '目前還無法刪除帳號，因此沒有刪除任何內容。';

  @override
  String get accountDeleteOffline => '你目前離線，因此沒有刪除任何內容。請連上網路後再試一次。';

  @override
  String get accountDeletePasswordWrong => '密碼不正確';

  @override
  String get accountDeleteOtherAccount => '這是另一個帳號。請使用你在這裡的帳號登入。';

  @override
  String get accountDeleteTooManyRequests => '嘗試次數過多，請稍後再試';

  @override
  String get accountDeleteFailed => '無法刪除你的資料，請再試一次';

  @override
  String get accountPrivacyTitle => '隱私權';

  @override
  String get accountPrivacyShareUsage => '分享使用資料';

  @override
  String get accountPrivacyShareUsageInfo => '使用情形、當機報告與夜晚結果';

  @override
  String get accountPrivacyPolicy => '隱私權政策';

  @override
  String get accountPrivacySaveFailed => '無法儲存你的選擇，請再試一次';

  @override
  String get accountDeleteAlmostDoneTitle => '快完成了';

  @override
  String get accountDeleteAlmostDoneBody => '你的資料已刪除，但登入資訊尚未刪除。請再試一次以完成。';

  @override
  String get accountKeepNightsTitle => '保留你的夜晚';

  @override
  String get accountKeepNightsMessage => '有了帳號，換手機也能保留你的夜晚。';

  @override
  String get accountDeletedTitle => '帳號已刪除';

  @override
  String get accountDeletedMessage => '你的夜晚已從這支手機和我們的伺服器上刪除。';

  @override
  String get accountDeletedStartAgain => '重新開始';

  @override
  String get accountSettingsTitle => '設定';

  @override
  String get accountSettingsAccount => '帳號';

  @override
  String get accountSettingsHelp => '幫助';

  @override
  String get accountSettingsHelpFeedback => '幫助與意見回饋';

  @override
  String get accountSettingsDataPrivacy => '資料與隱私權';

  @override
  String get accountCreate => '建立帳號';

  @override
  String get accountCreateInfo => '換手機也能保留你的夜晚';

  @override
  String get accountSignIn => '登入';

  @override
  String get accountSignedIn => '已登入';

  @override
  String get accountSignOut => '登出';

  @override
  String get accountMethodEmail => '電子郵件';

  @override
  String get accountShareAnalytics => '分享使用分析';

  @override
  String get accountShareAnalyticsInfoAppleHealth =>
      '絕不包含來自 Apple Health 的數值或錄音';

  @override
  String get accountShareAnalyticsInfoHealthConnect =>
      '絕不包含來自 Health Connect 的數值或錄音';

  @override
  String get alarmNotificationTitle => '早安';

  @override
  String get alarmNotificationSnooze => '貪睡';

  @override
  String get alarmNotificationStop => '停止';

  @override
  String get alarmChannel => '鬧鐘';

  @override
  String get alarmSettingsUnreadable => '無法讀取鬧鐘設定，正在顯示預設值。';

  @override
  String get alarmSettingsNotSaved => '無法儲存鬧鐘設定。';

  @override
  String get alarmSection => '鬧鐘';

  @override
  String get alarmNotificationsOffLead => '通知已關閉：';

  @override
  String get alarmNotificationsOffMessage => '只能在 App 內貪睡或停止。';

  @override
  String get alarmTurnOn => '開啟';

  @override
  String get alarmSmartWindow => '智慧時段';

  @override
  String get alarmSmartWindowOff => '在起床時間響起';

  @override
  String get alarmSmartWindowOn => '睡前準備的起點';

  @override
  String get alarmSmartWindowMessage => '每晚的睡前準備都從這裡開始。';

  @override
  String get alarmSnooze => '貪睡';

  @override
  String get alarmSnoozeMessage => '多久後再次響起。';

  @override
  String get alarmSnoozeLimit => '貪睡上限';

  @override
  String get alarmSnoozeLimitMessage => '最後一次貪睡後，鬧鐘只會顯示停止。';

  @override
  String get alarmOff => '關閉';

  @override
  String get alarmNoLimit => '無上限';

  @override
  String alarmSnoozes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 次',
    );
    return '$_temp0';
  }

  @override
  String get announcementsChannelName => 'GoodNight 最新消息';

  @override
  String get announcementsChannelDescription => '新聲音、新功能與小提示。';

  @override
  String get appTitle => 'GoodNight';

  @override
  String get appStartFailedTitle => '無法啟動';

  @override
  String get appStartFailedMessage => '請檢查網路連線後再試一次。';

  @override
  String get appTryAgain => '再試一次';

  @override
  String get authSignIn => '登入';

  @override
  String get authSignUp => '建立帳號';

  @override
  String get authSignInWithEmail => '使用電子郵件登入';

  @override
  String get authEmail => '電子郵件';

  @override
  String get authPassword => '密碼';

  @override
  String get authForgotPassword => '忘記密碼？';

  @override
  String get authSwitchToSignUp => '還沒有帳號？建立一個';

  @override
  String get authSwitchToSignIn => '已經有帳號了？登入';

  @override
  String get authContinueWithGoogle => '使用 Google 繼續';

  @override
  String get authContinueWithApple => '使用 Apple 繼續';

  @override
  String get authUseEmail => '改用電子郵件';

  @override
  String get authOtherOptions => '其他方式';

  @override
  String get authContinueAsGuest => '以訪客身分繼續';

  @override
  String get authSigningIn => '登入中…';

  @override
  String authTerms(String terms, String privacy) {
    return '繼續即表示你同意$terms與$privacy。';
  }

  @override
  String get authTermsLink => '使用條款';

  @override
  String get authPrivacyLink => '隱私權政策';

  @override
  String get authInvalidEmail => '請輸入有效的電子郵件';

  @override
  String get authShortPassword => '請至少使用 6 個字元';

  @override
  String get authResetSent => '已寄出重設密碼的郵件';

  @override
  String get authSignInFailed => '登入未完成，請再試一次。';

  @override
  String get authLinkFailed => '無法登入，請再試一次。';

  @override
  String get authNotNow => '以後再說';

  @override
  String get authReplaceGuestTitle => '要使用你現有的帳號嗎？';

  @override
  String get authReplaceGuestBody => '這支手機上的夜晚會保留。之後將改用該帳號自己的設定。';

  @override
  String get authReplaceGuestConfirm => '使用現有帳號';

  @override
  String get authVerifyEmailTitle => '請查看你的電子郵件';

  @override
  String get authVerifyEmailBody => '點一下我們寄給你的連結，完成建立帳號。確認後我們就會繼續。';

  @override
  String get authSentTo => '寄送至';

  @override
  String get authWaitingForVerification => '等待確認中…';

  @override
  String get authResendEmail => '重新寄送郵件';

  @override
  String authResendIn(String seconds) {
    return '$seconds 秒後可重新寄送';
  }

  @override
  String get authEmailSent => '郵件已寄出';

  @override
  String get authUseAnotherAccount => '使用其他電子郵件';

  @override
  String get authChangeEmailTitle => '變更電子郵件';

  @override
  String get authChangeEmailBody => '我們會寄出新的連結。你的資料會留在這個帳號。';

  @override
  String get authNewEmail => '新的電子郵件';

  @override
  String get authSendLink => '寄送連結';

  @override
  String get authSignOutInstead => '改為登出';

  @override
  String get authVerificationFailed => '發生了一些問題，請再試一次。';

  @override
  String get authTooManyEmails => '請等一分鐘再寄送下一封郵件。';

  @override
  String get authErrorWrongCredentials => '電子郵件或密碼不正確';

  @override
  String get authErrorEmailInUse => '這個電子郵件已經註冊過了';

  @override
  String get authErrorWeakPassword => '密碼強度太弱';

  @override
  String get authErrorInvalidEmail => '電子郵件地址無效';

  @override
  String get authErrorRecentLogin => '請重新登入以繼續';

  @override
  String get authErrorSignIn => '無法登入，請再試一次';

  @override
  String get authErrorGeneric => '發生了一些問題，請再試一次';

  @override
  String get authSignInWithApple => '使用 Apple 登入';

  @override
  String get authEmailHint => 'you@example.com';

  @override
  String get authPasswordHint => '至少 6 個字元';

  @override
  String get authOrWithEmail => '或使用電子郵件';

  @override
  String get backupNotYet => '尚未備份';

  @override
  String get backupJustNow => '已備份 · 剛剛';

  @override
  String backupMinutesAgo(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '已備份 · $minutes 分鐘前',
    );
    return '$_temp0';
  }

  @override
  String backupHoursAgo(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '已備份 · $hours 小時前',
    );
    return '$_temp0';
  }

  @override
  String get backupYesterday => '已備份 · 昨天';

  @override
  String backupDaysAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '已備份 · $days 天前',
    );
    return '$_temp0';
  }

  @override
  String get backupExport => '匯出我的夜晚';

  @override
  String get backupExportInfo => '每晚的摘要，CSV 與 JSON 格式';

  @override
  String get backupDeleteAll => '刪除所有夜晚';

  @override
  String get backupDeleteAllTitle => '要刪除所有夜晚嗎？';

  @override
  String get backupDeleteAllMessage =>
      '每一晚、每段片段和紀錄都會從這支手機和我們的伺服器上刪除。你的帳號和設定會保留。';

  @override
  String get backupDeleteAllFailed => '無法刪除所有夜晚，請再試一次。';

  @override
  String get backupExportFailed => '無法匯出你的夜晚，請再試一次。';

  @override
  String get backupDeletedAll => '已刪除所有夜晚';

  @override
  String get captureNotificationChannel => '夜晚';

  @override
  String get captureNotificationTitle => '正在記錄你的夜晚';

  @override
  String get captureMicrophoneOff => '麥克風已關閉。';

  @override
  String get captureMicrophoneOffMessage => '沒有麥克風就無法測量夜晚。';

  @override
  String get captureAllowMicrophone => '允許使用麥克風';

  @override
  String get commonCancel => '取消';

  @override
  String get commonRetry => '重試';

  @override
  String get coreStageAwake => '清醒';

  @override
  String get coreStageRem => '快速動眼';

  @override
  String get coreStageLight => '淺眠';

  @override
  String get coreStageDeep => '深眠';

  @override
  String coreStageDuration(String stage, String duration) {
    return '$stage $duration';
  }

  @override
  String coreStagesLabel(String summary) {
    return '睡眠階段：$summary';
  }

  @override
  String coreStageShare(String stage, String percent, String duration) {
    return '$stage $percent，$duration';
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
  String get coreSoundSnoring => '打鼾';

  @override
  String get coreSoundCough => '咳嗽';

  @override
  String get coreSoundTalking => '夢話';

  @override
  String get coreSoundNoise => '聲響';

  @override
  String coreSoundHeard(String sound) {
    return '$sound，有聽到';
  }

  @override
  String get coreBed => '就寢';

  @override
  String get coreWake => '起床';

  @override
  String coreNightTime(String name, String time) {
    return '$name $time';
  }

  @override
  String coreNightTimeNote(String name, String time, String note) {
    return '$name $time，$note';
  }

  @override
  String get coreHoldLabel => '按住以結束夜晚';

  @override
  String get coreHoldHint => '按住以結束';

  @override
  String get coreHoldDone => '早安';

  @override
  String get coreHoldKeep => '繼續按住…';

  @override
  String get coreClipDelete => '刪除';

  @override
  String coreClipPlayed(String position, String length) {
    return '已播放 $position／$length';
  }

  @override
  String get coreClipPrevious => '上一段片段';

  @override
  String get coreClipNext => '下一段片段';

  @override
  String get corePause => '暫停';

  @override
  String get corePlay => '播放';

  @override
  String get coreClose => '關閉';

  @override
  String get coreBack => '返回';

  @override
  String get coreSettings => '設定';

  @override
  String get coreTurnOn => '開啟';

  @override
  String get corePlacementLabel => '手機螢幕朝下，放在枕頭旁的床墊上';

  @override
  String get coreTabTonight => '今晚';

  @override
  String get coreTabJournal => '日誌';

  @override
  String get coreTabInsights => '洞察';

  @override
  String get coreTabSounds => '聲音';

  @override
  String get coreScoreNone => '沒有分數。';

  @override
  String coreScoreNoneReason(String reason) {
    return '沒有分數。$reason';
  }

  @override
  String coreScore(int score) {
    return '分數 $score';
  }

  @override
  String coreScoreWord(int score, String word) {
    return '分數 $score，$word';
  }

  @override
  String get coreSounds => '聲音';

  @override
  String get coreSoundsNone => '聲音：無';

  @override
  String coreSoundsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '聲音：整晚 $count 次',
    );
    return '$_temp0';
  }

  @override
  String get corePlayMusic => '播放音樂';

  @override
  String get coreMuteMusic => '音樂靜音';

  @override
  String coreProgressSteps(int done, int steps) {
    return '第 $done 步，共 $steps 步';
  }

  @override
  String get coreMetricNoValue => '沒有數值';

  @override
  String get coreMetricBetter => '變好';

  @override
  String get coreMetricWorse => '變差';

  @override
  String get coreHours => '小時';

  @override
  String get coreMinutes => '分鐘';

  @override
  String get coreHoursUnit => '小時';

  @override
  String get coreMinutesUnit => '分';

  @override
  String get coreAmPm => '上午或下午';

  @override
  String get coreMoodAwful => '很糟';

  @override
  String get coreMoodPoor => '不太好';

  @override
  String get coreMoodOkay => '還好';

  @override
  String get coreMoodGood => '不錯';

  @override
  String get coreMoodGreat => '很棒';

  @override
  String get coreMoodLabel => '你感覺如何';

  @override
  String coreTimeRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get coreDeleteNightTitle => '要刪除這一晚嗎？';

  @override
  String coreDeleteNightMessage(String day, String times) {
    return '$day，$times。刪除後無法復原。';
  }

  @override
  String get coreDeleteNight => '刪除夜晚';

  @override
  String get coreKeepIt => '保留';

  @override
  String coreSunsetAt(String time) {
    return '日落 $time';
  }

  @override
  String coreSunriseAt(String time) {
    return '日出 $time';
  }

  @override
  String coreBpm(int bpm) {
    return '$bpm bpm';
  }

  @override
  String get coreSunset => '日落';

  @override
  String get coreSunrise => '日出';

  @override
  String coreSunsetTime(String time) {
    return '日落 $time';
  }

  @override
  String coreSunriseTime(String time) {
    return '日出 $time';
  }

  @override
  String get corePuffIdle => 'Puff，閒著';

  @override
  String get corePuffSleepy => 'Puff，想睡';

  @override
  String get corePuffAsleep => 'Puff，睡著了';

  @override
  String get corePuffWaking => 'Puff，正在醒來';

  @override
  String get corePuffHappy => 'Puff，很開心';

  @override
  String get corePuffConcerned => 'Puff，有點擔心';

  @override
  String get corePuffCelebrating => 'Puff，正在慶祝';

  @override
  String get coreSleepWaveWaves => '睡眠像波浪，大約每 90 分鐘一次。';

  @override
  String get coreSleepWaveLightDeep => '先淺，再深，然後又變淺。';

  @override
  String get coreSleepWaveHeavy => '從深眠中醒來，才會覺得沉重。';

  @override
  String coreSleepWaveWakeUpBy(String time) {
    return '你會在 $time 前醒來，夜晚繼續流動。';
  }

  @override
  String coreSleepWaveValley(String time) {
    return '普通鬧鐘在 $time 響起，可能正落在深深的谷底。';
  }

  @override
  String coreSleepWaveWaits(String time) {
    return '從 $time 起，它會等待你睡得最淺的時刻。';
  }

  @override
  String get coreSleepWaveEarly => '在淺眠時稍早醒來：換來更好的早晨，而不是少睡。';

  @override
  String get coreSleepWaveWhatIf => '如果';

  @override
  String coreSleepWavePlain(String time) {
    return '$time 的普通鬧鐘：昏昏沉沉';
  }

  @override
  String get coreSleepWavePlainAlarm => '普通鬧鐘';

  @override
  String coreSleepWaveWakeBy(String time) {
    return '$time 前起床';
  }

  @override
  String get coreSleepWaveLight => '淺';

  @override
  String get coreSleepWaveDeep => '深';

  @override
  String get coreSleepWaveCycle => '約 90 分鐘';

  @override
  String get coreTourPhoneRests => '你的手機放在枕頭旁的床墊上。';

  @override
  String get coreTourFeelsBreathing => '它感受你平穩的呼吸和細微的動作。';

  @override
  String get coreTourBecomeStages => '這些會變成你的睡眠階段：淺眠、深眠、清醒。';

  @override
  String get coreTourMicrophone => '麥克風也會聆聽夜晚。';

  @override
  String get coreTourSoundsKinds => '打鼾、咳嗽、睡夢中的幾句話。';

  @override
  String get coreTourEachLands => '每一個都會落在你夜晚的那個時刻。';

  @override
  String get coreTourBreathing => '呼吸、動作';

  @override
  String get coreTourStages => '階段';

  @override
  String get coreTapToSkip => '點一下即可略過';

  @override
  String get coreTourNightTitle => '星期五晚上';

  @override
  String get coreTourScoreWord => '不錯';

  @override
  String get coreTourSource => '手機 · 階段為估計值';

  @override
  String get coreTourHowWeMeasure => '我們如何測量';

  @override
  String coreTourInBed(String duration) {
    return '在床上 $duration';
  }

  @override
  String coreClips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 段片段',
    );
    return '$_temp0';
  }

  @override
  String get coreTourTimeAsleep => '睡眠時間';

  @override
  String get coreTourFellAsleepIn => '入睡耗時';

  @override
  String get coreTourEfficiency => '睡眠效率';

  @override
  String get coreTourWokeUp => '醒來';

  @override
  String coreTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 次',
    );
    return '$_temp0';
  }

  @override
  String get coreSkip => '略過';

  @override
  String get coreAllSounds => '所有聲音';

  @override
  String get coreOrbCloseLevel => '關閉音量調整';

  @override
  String get coreOrbSetLevel => '調整音量';

  @override
  String coreOrbDownloading(String name) {
    return '$name，下載中';
  }

  @override
  String coreOrbInMix(String name) {
    return '$name，在你的混音中';
  }

  @override
  String coreOrbNotInMix(String name) {
    return '$name，不在你的混音中';
  }

  @override
  String coreOrbVolume(String name) {
    return '$name音量';
  }

  @override
  String get coreHowOften => '頻率';

  @override
  String coreHowOftenOf(int n, int count) {
    return '頻率，第 $n 級，共 $count 級';
  }

  @override
  String get feedbackTitle => '幫助與意見回饋';

  @override
  String get feedbackMessage => '訊息';

  @override
  String get feedbackMessageHint => '告訴我們發生了什麼，或你希望有什麼…';

  @override
  String get feedbackEmail => '回覆用的電子郵件';

  @override
  String get feedbackNote => '我們會附上你的 App 版本、裝置和帳號 ID，以便更快協助你。';

  @override
  String get feedbackSend => '傳送';

  @override
  String get feedbackSent => '謝謝！你的訊息已送出。';

  @override
  String get feedbackFailed => '無法傳送你的訊息，請再試一次。';

  @override
  String get feedbackOffline => '沒有網路連線';

  @override
  String get feedbackEmptyMessage => '請先寫下訊息';

  @override
  String get feedbackBadEmail => '請輸入有效的電子郵件，或留空';

  @override
  String get feedbackEmailHint => 'you@example.com';

  @override
  String formatMinutes(int minutes) {
    return '$minutes 分鐘';
  }

  @override
  String formatHours(int hours) {
    return '$hours 小時';
  }

  @override
  String formatHoursMinutes(int hours, int minutes) {
    return '$hours 小時 $minutes 分鐘';
  }

  @override
  String get gateUpdateRequiredTitle => '該更新了';

  @override
  String get gateUpdateRequiredMessage => '這個版本的 GoodNight 已不再支援。請更新以繼續記錄你的夜晚。';

  @override
  String get gateUpdate => '更新';

  @override
  String get gateMaintenanceTitle => '維護中';

  @override
  String get gateMaintenanceMessage => '我們正在進行一些改善，請稍後再試。';

  @override
  String get gateTryAgain => '再試一次';

  @override
  String get gateChecking => '檢查中';

  @override
  String get gateUpdateAvailableTitle => '新版本已推出';

  @override
  String get gateUpdateAvailableMessage => '更新 GoodNight，取得最新的修正與改善。';

  @override
  String get gateLater => '稍後';

  @override
  String get hapticsNotSaved => '無法儲存觸覺回饋設定。';

  @override
  String get hapticsTitle => '觸覺回饋';

  @override
  String get hapticsSubtitle => '在重要時刻輕輕震動';

  @override
  String healthNotReached(String source) {
    return '無法連線至 $source。';
  }

  @override
  String get healthRowSubtitle => '來自手錶的夜晚';

  @override
  String get healthNotInstalled => '未安裝';

  @override
  String get healthOff => '關閉';

  @override
  String get healthNoData => '尚無資料';

  @override
  String get healthReading => '讀取中';

  @override
  String get healthOpenHealthApp => '打開「健康」App';

  @override
  String get healthOpenHealthConnect => '打開 Health Connect';

  @override
  String get healthReadsSleep => '睡眠及睡眠階段';

  @override
  String get healthReadsHeart => '心率與心率變異度';

  @override
  String get healthReadsBreathing => '呼吸速率與血氧';

  @override
  String get healthReadsTemperature => '手腕溫度';

  @override
  String get healthReadsActivity => '步數與體能訓練';

  @override
  String get healthOnlyReadsHealth => 'GoodNight 只會讀取，絕不會寫入「健康」。';

  @override
  String get healthOnlyReadsHealthConnect =>
      'GoodNight 只會讀取，絕不會寫入 Health Connect。';

  @override
  String get healthConnectNotInstalled => '這支手機還沒有 Health Connect。';

  @override
  String get healthGetHealthConnect => '取得 Health Connect';

  @override
  String get healthNothingFromHealth => '還沒有從「健康」收到任何資料。';

  @override
  String get healthNothingFromHealthConnect => '還沒有從 Health Connect 收到任何資料。';

  @override
  String get healthNoDataIos =>
      'iOS 不會告訴 App 你允許了哪些項目。如果你允許了睡眠，手錶記錄的下一晚會在早上出現在這裡。如果什麼都沒收到，請在「健康」App 中為 GoodNight 開啟權限。';

  @override
  String get healthNoDataAndroid =>
      '如果你的手錶 App 會將睡眠寫入 Health Connect，下一晚會在早上出現在這裡。';

  @override
  String get healthOffMessage => '手錶記錄的夜晚每天早上會連同睡眠階段一起傳來，還有：';

  @override
  String healthConnect(String source) {
    return '連結 $source';
  }

  @override
  String get healthIosAsksNext => '接下來 iOS 會詢問你。';

  @override
  String get healthHealthConnectAsksNext => '接下來 Health Connect 會詢問你。';

  @override
  String healthLastNight(String source) {
    return '昨晚的資料來自 $source。';
  }

  @override
  String healthLastNightReadAt(String source, String time) {
    return '昨晚的資料來自 $source，於 $time 讀取。';
  }

  @override
  String get insightsTitle => '洞察';

  @override
  String get insightsFailedTitle => '無法開啟你的夜晚';

  @override
  String get insightsFailedMessage => '這支手機上發生了問題。';

  @override
  String get insightsTryAgain => '再試一次';

  @override
  String get insightsWeek => '週';

  @override
  String get insightsMonth => '月';

  @override
  String get insightsPreviousWeek => '上一週';

  @override
  String get insightsPreviousMonth => '上個月';

  @override
  String get insightsNextWeek => '下一週';

  @override
  String get insightsNextMonth => '下個月';

  @override
  String insightsPeriodSameMonth(int firstDay, String last) {
    return '$firstDay日 – $last';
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
    return '$firstYear年$first – $lastYear年$last';
  }

  @override
  String insightsNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 晚',
    );
    return '$_temp0';
  }

  @override
  String insightsPeriodNightsAgainst(int count, String period) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 晚',
    );
    return '$_temp0 · 對比 $period';
  }

  @override
  String insightsNightsToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '還差 $count 晚',
    );
    return '$_temp0';
  }

  @override
  String insightsFewNightsWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '本週只有 $count 晚',
      zero: '本週沒有夜晚',
    );
    return '$_temp0';
  }

  @override
  String insightsFewNightsMonth(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '本月只有 $count 晚',
      zero: '本月沒有夜晚',
    );
    return '$_temp0';
  }

  @override
  String get insightsFirstWeekMessage => '累積三晚後，你的第一週就會顯示在這裡。';

  @override
  String get insightsFirstMonthMessage => '累積三晚後，你的第一個月就會顯示在這裡。';

  @override
  String get insightsWeekNeedsNights => '一週需要三晚才會顯示。';

  @override
  String get insightsMonthNeedsNights => '一個月需要三晚才會顯示。';

  @override
  String get insightsScore => '分數';

  @override
  String get insightsAverage => '平均';

  @override
  String get insightsTimeAsleep => '睡眠時間';

  @override
  String get insightsScoreSemantic => '每晚分數';

  @override
  String insightsScoreSemanticAverage(int average) {
    return '每晚分數，平均 $average';
  }

  @override
  String get insightsTimeAsleepSemantic => '每晚睡眠時間與你的目標對比';

  @override
  String get insightsScoreSameWeek => '與上一週相同';

  @override
  String get insightsScoreSameMonth => '與上個月相同';

  @override
  String insightsScoreChangeWeek(String change) {
    return '較上一週 $change';
  }

  @override
  String insightsScoreChangeMonth(String change) {
    return '較上個月 $change';
  }

  @override
  String get insightsGoalExact => '剛好達到目標';

  @override
  String insightsGoalUnder(String distance, String goal) {
    return '比 $goal 目標少 $distance';
  }

  @override
  String insightsGoalOver(String distance, String goal) {
    return '比 $goal 目標多 $distance';
  }

  @override
  String insightsGoalReached(int reached, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 晚',
    );
    return '$_temp0中有 $reached 晚達成目標。';
  }

  @override
  String get insightsBedAndWake => '就寢與起床';

  @override
  String insightsTargets(String bed, String wake) {
    return '目標 $bed – $wake';
  }

  @override
  String insightsClockRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get insightsOnAverage => '平均';

  @override
  String insightsBedWakeSemantic(String bed, String wake) {
    return '每晚就寢與起床時間，平均 $bed 到 $wake';
  }

  @override
  String get insightsSunTitle => '就寢、起床與太陽';

  @override
  String insightsDaylightLength(String length) {
    return '日照 $length';
  }

  @override
  String insightsSunSemantic(String sunset, String sunrise) {
    return '每晚就寢與起床時間對比日照，日落 $sunset，日出 $sunrise';
  }

  @override
  String get insightsAsleep => '睡眠';

  @override
  String get insightsDaylight => '日照';

  @override
  String get insightsWakeAroundSunrise => '你在日出前後醒來。';

  @override
  String insightsWakeBeforeSunrise(String duration) {
    return '你在日出前約 $duration 醒來。';
  }

  @override
  String insightsWakeAfterSunrise(String duration) {
    return '你在日出後約 $duration 醒來。';
  }

  @override
  String insightsDaysAsLong(String day) {
    return '白天和 $day 一樣長。';
  }

  @override
  String insightsDaysShorter(String duration, String day) {
    return '白天比 $day 短了 $duration。';
  }

  @override
  String insightsDaysLonger(String duration, String day) {
    return '白天比 $day 長了 $duration。';
  }

  @override
  String insightsDayInYear(String day, int year) {
    return '$year年$day';
  }

  @override
  String get insightsRegularity => '規律性';

  @override
  String get insightsBedSpread => '就寢時間波動';

  @override
  String get insightsWakeSpread => '起床時間波動';

  @override
  String insightsSpreadValue(String duration) {
    return '± $duration';
  }

  @override
  String get insightsSpreadSame => '和之前一樣穩定';

  @override
  String insightsSpreadSteadier(String duration) {
    return '波動少了 $duration';
  }

  @override
  String insightsSpreadLessSteady(String duration) {
    return '波動多了 $duration';
  }

  @override
  String get insightsSpreadNote => '平常的一晚，與你的平均時間相差多少。';

  @override
  String get insightsStages => '睡眠階段';

  @override
  String insightsStagesNote(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 晚',
    );
    return '$_temp0 · 平均一晚';
  }

  @override
  String get insightsSleepDebt => '睡眠負債';

  @override
  String get insightsDebtLastDays => '過去 14 天';

  @override
  String get insightsDebtOverLastDays => '過去 14 天內';

  @override
  String get insightsDebtOverTheseDays => '這 14 天內';

  @override
  String insightsDebtSemanticLastDays(String debt) {
    return '過去 14 天的睡眠負債：$debt';
  }

  @override
  String insightsDebtSemanticPeriod(String period, String debt) {
    return '$period的睡眠負債：$debt';
  }

  @override
  String insightsDebtNote(String goal) {
    return '每晚睡不到 $goal 就會增加負債；睡超過的夜晚會還回一些。';
  }

  @override
  String get insightsFactors => '因素';

  @override
  String get insightsLast90Days => '過去 90 天';

  @override
  String get insightsFactorsWaiting => '過去 90 天內，有該因素和沒有該因素的夜晚各滿 5 晚後，就會顯示。';

  @override
  String get insightsFactorsIntro => '有該因素的夜晚，對比沒有的夜晚。這不是原因，只是發生過的事。';

  @override
  String get insightsFactorBarsScore => '長條：那些夜晚的分數，對比沒有的夜晚。點一下即可查看。';

  @override
  String get insightsFactorBarsTimeAsleep => '長條：那些夜晚的睡眠分鐘數，對比沒有的夜晚。點一下即可查看。';

  @override
  String get insightsFactorActiveDay => '活躍的一天';

  @override
  String get insightsFactorWorkout => '體能訓練';

  @override
  String get insightsFactorLateWorkout => '晚間運動';

  @override
  String get insightsTagCaffeineLate => '晚間咖啡因';

  @override
  String get insightsTagAlcohol => '喝酒';

  @override
  String get insightsTagLateMeal => '吃宵夜';

  @override
  String get insightsTagExercise => '運動';

  @override
  String get insightsTagStress => '壓力';

  @override
  String get insightsTagScreenInBed => '睡前滑手機';

  @override
  String get insightsTagNap => '午睡';

  @override
  String get insightsTagUnwell => '身體不適';

  @override
  String get insightsTagInSentenceCaffeineLate => '晚間咖啡因';

  @override
  String get insightsTagInSentenceAlcohol => '喝酒';

  @override
  String get insightsTagInSentenceLateMeal => '吃宵夜';

  @override
  String get insightsTagInSentenceExercise => '運動';

  @override
  String get insightsTagInSentenceStress => '壓力';

  @override
  String get insightsTagInSentenceScreenInBed => '睡前滑手機';

  @override
  String get insightsTagInSentenceNap => '午睡';

  @override
  String get insightsTagInSentenceUnwell => '身體不適';

  @override
  String get insightsNightsWithCaffeineLate => '晚間喝咖啡因';

  @override
  String get insightsNightsWithAlcohol => '喝了酒';

  @override
  String get insightsNightsWithLateMeal => '吃了宵夜';

  @override
  String get insightsNightsWithExercise => '有運動';

  @override
  String get insightsNightsWithStress => '有壓力';

  @override
  String get insightsNightsWithScreenInBed => '睡前滑手機';

  @override
  String get insightsNightsAfterNap => '午睡過後';

  @override
  String get insightsNightsWhenUnwell => '身體不適';

  @override
  String get insightsNightsAfterActiveDay => '活躍一天後';

  @override
  String get insightsNightsAfterWorkout => '體能訓練後';

  @override
  String get insightsNightsAfterLateWorkout => '晚間運動後';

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
      other: ' $count 晚',
    );
    String _temp1 = intl.Intl.selectLogic(score, {
      'lower': '你的分數低了 $points 分',
      'higher': '你的分數高了 $points 分',
      'other': '你的分數相同',
    });
    String _temp2 = intl.Intl.selectLogic(slept, {
      'less': '睡眠少了 $duration',
      'more': '睡眠多了 $duration',
      'other': '睡眠時間相同',
    });
    return '在$nights的$_temp0，$_temp1，$_temp2。';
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
      other: ' $count 晚',
    );
    String _temp1 = intl.Intl.selectLogic(score, {
      'lower': '你的分數低了 $points 分',
      'higher': '你的分數高了 $points 分',
      'other': '你的分數相同',
    });
    String _temp2 = intl.Intl.selectLogic(slept, {
      'less': '睡眠少了 $duration',
      'more': '睡眠多了 $duration',
      'other': '睡眠時間相同',
    });
    return '來自 $source。在$nights的$_temp0，$_temp1，$_temp2。';
  }

  @override
  String insightsFactorProgressWith(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total 晚',
    );
    return '有：$count／$_temp0';
  }

  @override
  String insightsFactorProgressWithout(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total 晚',
    );
    return '沒有：$count／$_temp0';
  }

  @override
  String insightsGatheringOne(String first) {
    return '$first仍在累積夜晚。';
  }

  @override
  String insightsGatheringTwo(String first, String second) {
    return '$first和$second仍在累積夜晚。';
  }

  @override
  String insightsGatheringMore(String first, String second, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: ' $count 個標籤',
    );
    return '$first、$second和其他$_temp0仍在累積夜晚。';
  }

  @override
  String get journalTitle => '日誌';

  @override
  String get journalAddNight => '新增夜晚';

  @override
  String get journalDeleteFailed => '無法刪除這一晚，請再試一次。';

  @override
  String get journalLoadFailedTitle => '無法開啟你的夜晚';

  @override
  String get journalLoadFailedMessage => '這支手機上發生了問題。';

  @override
  String get journalTryAgain => '再試一次';

  @override
  String get journalEmptyTitle => '還沒有夜晚';

  @override
  String get journalEmptyMessage => '你的夜晚會在這裡累積，每天早上一晚。';

  @override
  String journalMonthAverages(int score, String duration) {
    return '平均 $score · $duration';
  }

  @override
  String get journalDelete => '刪除';

  @override
  String get journalManual => '手動';

  @override
  String get journalEditNight => '編輯夜晚';

  @override
  String get journalAddNightMessage => '就寢與起床時間可算出部分分數。';

  @override
  String get journalEditNightMessage => '由你新增 · 部分分數';

  @override
  String get journalSave => '儲存';

  @override
  String get journalDeleteNight => '刪除夜晚';

  @override
  String get journalWakeNotAfterBed => '起床時間必須晚於就寢時間';

  @override
  String journalTooLong(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '一晚最長 $hours 小時',
    );
    return '$_temp0';
  }

  @override
  String get journalInFuture => '這一晚還沒結束';

  @override
  String get journalWokeUpOn => '起床日期';

  @override
  String journalDayTaken(String day) {
    return '$day 已經有一晚了';
  }

  @override
  String get journalOpenIt => '打開';

  @override
  String get journalBedTime => '就寢時間';

  @override
  String get journalWakeTime => '起床時間';

  @override
  String journalInBed(String duration) {
    return '在床上 $duration';
  }

  @override
  String get journalSaveFailed => '無法儲存這一晚，請再試一次。';

  @override
  String get journalWokeUpOnMessage => '每一晚都歸在你起床的那一天。';

  @override
  String get journalDone => '完成';

  @override
  String get journalToday => '今天';

  @override
  String get journalYesterday => '昨天';

  @override
  String get languageTitle => '語言';

  @override
  String get languagePhone => '手機的語言';

  @override
  String languagePhoneNow(String language) {
    return '手機的語言（$language）';
  }

  @override
  String get languageSaveFailed => '無法儲存語言設定。';

  @override
  String get nightTagCaffeineLate => '晚間咖啡因';

  @override
  String get nightTagAlcohol => '喝酒';

  @override
  String get nightTagLateMeal => '吃宵夜';

  @override
  String get nightTagExercise => '運動';

  @override
  String get nightTagStress => '壓力';

  @override
  String get nightTagScreenInBed => '睡前滑手機';

  @override
  String get nightTagNap => '午睡';

  @override
  String get nightTagUnwell => '身體不適';

  @override
  String get nightTargetsReadFailed => '無法讀取你的睡眠目標。';

  @override
  String get nightTargetsSaveFailed => '無法儲存你的睡眠目標。';

  @override
  String get nightSettingsSection => '睡眠';

  @override
  String get nightSleepGoal => '睡眠目標';

  @override
  String get nightWakeUpBy => '起床時間';

  @override
  String nightWakeOutOfRange(String earliest, String latest) {
    return '起床時間必須在 $earliest 到 $latest 之間。';
  }

  @override
  String nightGoalTooLong(String longest) {
    return '睡眠目標最長為 $longest。';
  }

  @override
  String get nightBed => '就寢';

  @override
  String get nightBedSubtitle => '依你的目標與智慧時段計算';

  @override
  String get nightSave => '儲存';

  @override
  String nightActivityWakeUpBy(String time) {
    return '$time 前起床';
  }

  @override
  String nightActivitySmartFrom(String time) {
    return '$time 起智慧喚醒';
  }

  @override
  String get nightActivitySnoozed => '貪睡中';

  @override
  String nightActivityRingsAgainAt(String time) {
    return '$time 再次響起';
  }

  @override
  String get nightActivityGoodMorning => '早安';

  @override
  String nightActivityWakeUpByRangAt(String wake, String rang) {
    return '$wake 前起床 · $rang 已響';
  }

  @override
  String get nightActivityTapToEnd => '點一下結束你的夜晚';

  @override
  String nightActivitySnooze(String duration) {
    return '貪睡 $duration';
  }

  @override
  String get nightActivityStop => '停止';

  @override
  String get onboardingContinue => '繼續';

  @override
  String get onboardingNotNow => '以後再說';

  @override
  String get onboardingTryAgain => '再試一次';

  @override
  String get onboardingSave => '儲存';

  @override
  String get onboardingBack => '返回';

  @override
  String get onboardingHaveAccount => '我已經有帳號了';

  @override
  String onboardingSystemAsksNext(String system) {
    return '接下來 $system 會詢問你。';
  }

  @override
  String get onboardingStoreAppleHealth => 'Apple Health';

  @override
  String get onboardingStoreHealthApp => '健康';

  @override
  String get onboardingStoreHealthConnect => 'Health Connect';

  @override
  String get onboardingFinishSignInFailed => '無法完成登入。';

  @override
  String get onboardingWelcomeTitle => '睡眠，溫柔地測量';

  @override
  String get onboardingWelcomeBody => 'Puff 會陪你一起認識你的夜晚。回答幾個問題，今晚就能開始。';

  @override
  String get onboardingWelcomeStart => '開始';

  @override
  String get onboardingReasonsTitle => '你為什麼來這裡？';

  @override
  String get onboardingReasonsSubtitle => '選出所有符合的項目，你的計畫會依此量身打造。';

  @override
  String get onboardingReasonFallingAsleep => '入睡';

  @override
  String get onboardingReasonSleepingThrough => '一覺到天亮';

  @override
  String get onboardingReasonWakingRested => '醒來神清氣爽';

  @override
  String get onboardingReasonUnderstandingSleep => '了解我的睡眠';

  @override
  String get onboardingReasonSnoring => '打鼾';

  @override
  String get onboardingFactorsTitle => '什麼會影響你的睡眠？';

  @override
  String get onboardingFactorsSubtitle => '選出符合的項目。你的小提示和 Puff 留意的聲音都從這裡開始。';

  @override
  String get onboardingFactorStress => '壓力';

  @override
  String get onboardingFactorSnoring => '打鼾';

  @override
  String get onboardingFactorLateScreens => '睡前看螢幕';

  @override
  String get onboardingFactorIrregularSchedule => '作息不規律';

  @override
  String get onboardingFactorRacingThoughts => '思緒停不下來';

  @override
  String get onboardingFactorTemperature => '溫度';

  @override
  String get onboardingFactorPartner => '伴侶';

  @override
  String get onboardingFactorChildren => '孩子';

  @override
  String get onboardingFactorPet => '寵物';

  @override
  String get onboardingFactorNoise => '噪音';

  @override
  String get onboardingFactorBathroomBreaks => '起床上廁所';

  @override
  String get onboardingFactorCaffeine => '咖啡因';

  @override
  String get onboardingFactorAlcohol => '酒精';

  @override
  String get onboardingSexTitle => '你的生理性別是？';

  @override
  String get onboardingSexSubtitle => '睡眠在一生中會以不同方式變化。這只用來調整你的洞察。';

  @override
  String get onboardingSexFemale => '女性';

  @override
  String get onboardingSexMale => '男性';

  @override
  String get onboardingSexNotSaid => '不願透露';

  @override
  String get onboardingAgeTitle => '你幾歲？';

  @override
  String get onboardingAgeSubtitle => '你需要的睡眠量會隨年齡改變。';

  @override
  String onboardingAgeUnit(int age) {
    String _temp0 = intl.Intl.pluralLogic(age, locale: localeName, other: '歲');
    return '$_temp0';
  }

  @override
  String get onboardingAgeNotSaid => '不願透露';

  @override
  String get onboardingConsentTitle => '你的睡眠資料';

  @override
  String get onboardingConsentProcessTitle => '我們處理的內容';

  @override
  String onboardingConsentProcessBody(String store) {
    return '你夜裡的動作和房間的聲音、你的回答，以及你允許時的 $store。';
  }

  @override
  String get onboardingConsentWhereTitle => '資料去向';

  @override
  String get onboardingConsentWhereBody =>
      '每一晚都會備份到你的帳號，並協助訓練 GoodNight 的睡眠模型。即使關閉「儲存片段」，夜間聲響的簡短錄音仍會傳送去訓練。訓練也會用到技術紀錄，例如 App 何時開著或播放聲音、來電等中斷，以及手機音量。';

  @override
  String get onboardingConsentAnalyticsTitle => '使用情形與當機報告已開啟';

  @override
  String onboardingConsentAnalyticsBody(String store) {
    return '連結的是隨機 ID，而不是你的名字。同意後也會加入手機測量的夜晚結果及每晚的來源，但絕不包含來自 $store 的數值或錄音。你可以在「設定」中關閉。';
  }

  @override
  String get onboardingConsentAgree => '同意並繼續';

  @override
  String get onboardingConsentPolicy => '閱讀隱私權政策';

  @override
  String get onboardingConsentReadOn => '繼續閱讀';

  @override
  String get onboardingConsentNotReady => '還沒準備好？在你同意之前，你的回答只會留在這支手機上。';

  @override
  String get onboardingConsentFailed => '無法儲存你的同意，請再試一次。';

  @override
  String get onboardingHealthPastTitle => '你過去的夜晚';

  @override
  String onboardingHealthPastBody(String store) {
    return 'GoodNight 會讀取「$store」中已有的夜晚，讓你的計畫從這裡開始。';
  }

  @override
  String get onboardingHealthStagesTitle => '來自手錶的睡眠階段';

  @override
  String get onboardingHealthStagesBodyApple =>
      '戴著 Apple Watch 睡覺，它的睡眠階段和心率也會一起加入。';

  @override
  String get onboardingHealthStagesBodyAndroid => '戴著手錶或手環睡覺，它的睡眠階段和心率也會一起加入。';

  @override
  String get onboardingHealthReadOnlyTitle => '僅讀取';

  @override
  String get onboardingHealthReadOnlyBody => '沒有手錶？GoodNight 一樣能用。';

  @override
  String onboardingHealthAllow(String store) {
    return '允許 $store';
  }

  @override
  String get onboardingSleepSoFarTitle => '你目前的睡眠';

  @override
  String onboardingSleepSoFarSubtitle(String store) {
    return '來自 $store。點一下時間即可更改。';
  }

  @override
  String get onboardingSleepSoFarConfirm => '看起來沒錯';

  @override
  String get onboardingUsualSleepTitle => '你通常幾點睡？';

  @override
  String get onboardingUsualSleepSubtitle => '你隨時都可以更改。';

  @override
  String onboardingNoHistory(String store) {
    return '$store 還沒有睡眠紀錄，先從你平常的時間開始吧。';
  }

  @override
  String get onboardingBedTime => '就寢時間';

  @override
  String get onboardingWakeTime => '起床時間';

  @override
  String onboardingGoalLine(String goal) {
    return '睡眠 $goal · 你的目標';
  }

  @override
  String get onboardingGoalNote => '你可以在「設定」中更改。';

  @override
  String onboardingHealthNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '你最近 $count 晚',
      one: '你的昨晚',
    );
    return '$_temp0';
  }

  @override
  String onboardingHealthSource(String store, String source) {
    return '$store · $source';
  }

  @override
  String get onboardingInBedOnAverage => '平均在床上';

  @override
  String get onboardingUsualBedTime => '平常就寢時間';

  @override
  String get onboardingUsualWakeTime => '平常起床時間';

  @override
  String onboardingChartNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '最近 $count 晚',
      one: '昨晚',
    );
    return '$_temp0';
  }

  @override
  String onboardingChartSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '最近 $count 晚的就寢與起床時間',
      one: '昨晚的就寢與起床時間',
    );
    return '$_temp0';
  }

  @override
  String onboardingHealthSays(String time) {
    return '「健康」顯示 $time。選擇你覺得正確的時間。';
  }

  @override
  String onboardingTimeSemantics(String label, String time) {
    return '$label，$time';
  }

  @override
  String get onboardingWatchTitle => '你睡覺時會戴手錶嗎？';

  @override
  String onboardingWatchSubtitle(String store) {
    return 'GoodNight 會從 $store 讀取。';
  }

  @override
  String get onboardingWatchPhoneOnly => '不會，只用手機';

  @override
  String get onboardingWatchApple => 'Apple Watch';

  @override
  String get onboardingWatchOther => '其他手錶或手環';

  @override
  String get onboardingWatchAny => '手錶或手環';

  @override
  String get onboardingWatchNote => '有手錶時，睡眠階段來自手錶，聲音來自手機。';

  @override
  String get onboardingTourMorningTitle => '每天早上，快速重播';

  @override
  String get onboardingTourMorningBody => '你的夜晚會在幾秒內重播一次，接著顯示報告。';

  @override
  String get onboardingListeningFailed => '無法聆聽你的房間。';

  @override
  String get onboardingListeningTitle => '來聽聽你的房間';

  @override
  String get onboardingListeningTryIt => '現在試試看：說點什麼或拍拍手，看音量升起來。';

  @override
  String get onboardingListeningAllow => '允許使用麥克風';

  @override
  String get onboardingListeningRefusedTitle => 'Puff 聽不到你的房間';

  @override
  String get onboardingListeningRefusedBody =>
      '沒有麥克風，手機就聽不到你的夜晚。你之後可以在「設定」中允許。';

  @override
  String get onboardingListeningPrompt => '咳一聲、說說話，或發出一點聲音。';

  @override
  String get onboardingRoomLevelUnknown => '室內音量不明';

  @override
  String onboardingRoomLevel(int level) {
    String _temp0 = intl.Intl.pluralLogic(
      level,
      locale: localeName,
      other: '室內音量 $level 分貝',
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
  String get onboardingOpenSettings => '打開設定';

  @override
  String onboardingRoomRests(int level) {
    return '你的房間平時為 $level dB';
  }

  @override
  String get onboardingRoomRestsNote => '夜裡，Puff 會記下超過這個音量的聲音。';

  @override
  String get onboardingAlarmSaveFailed => '無法儲存你的鬧鐘。';

  @override
  String get onboardingWakeUpBy => '起床時間';

  @override
  String onboardingWakeUpBySemantics(String time) {
    return '$time 前起床';
  }

  @override
  String get onboardingWindowOff => '關閉';

  @override
  String onboardingAlarmAtWake(String wake) {
    return '在 $wake 響起，即使你正在深眠。';
  }

  @override
  String onboardingAlarmBetween(String from, String wake) {
    return '在 $from 到 $wake 之間，於你睡得最淺的時刻。';
  }

  @override
  String onboardingBedStays(String bed, String goal) {
    return '就寢時間維持在 $bed，讓你睡滿 $goal。';
  }

  @override
  String onboardingBedMoves(String bed, String goal) {
    return '就寢時間改為 $bed，讓你仍能睡滿 $goal。';
  }

  @override
  String onboardingNeverAfter(String wake) {
    return '絕不晚於 $wake。';
  }

  @override
  String get onboardingSetAlarm => '設定鬧鐘';

  @override
  String get onboardingWakeSheetMessage => '智慧喚醒可能提早響起，但絕不會延後。';

  @override
  String onboardingWakeOutOfRange(String earliest, String latest) {
    return '起床時間必須在 $earliest 到 $latest 之間。';
  }

  @override
  String onboardingBedOutOfRange(String earliest, String latest) {
    return '就寢時間必須在 $earliest 到 $latest 之間。';
  }

  @override
  String get onboardingFirstMixTitle => '這就是剛才播放的聲音。';

  @override
  String get onboardingFirstMixBody =>
      '打造你的專屬混音：把聲音拖進或拖出，點一下調整音量。你會立刻聽到，並儲存為你的第一個混音。';

  @override
  String get onboardingNudgeOff => '睡前提醒已關閉';

  @override
  String get onboardingNudgeTitle => '睡前輕聲提醒';

  @override
  String onboardingNudgeNoteTitle(String time) {
    return '在 $time 輕聲提醒你';
  }

  @override
  String onboardingNudgeLeadHalfHour(String bed) {
    return '在 $bed 就寢前半小時。';
  }

  @override
  String onboardingNudgeLeadHour(String bed) {
    return '在 $bed 就寢前一小時。';
  }

  @override
  String onboardingNudgeLeadMinutes(int minutes, String bed) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '在 $bed 就寢前 $minutes 分鐘。',
    );
    return '$_temp0';
  }

  @override
  String get onboardingNudgeOnlyTitle => '只有這一則';

  @override
  String get onboardingNudgeOnlyBody => '沒有新聞，沒有優惠，只有你設定的提醒。';

  @override
  String get onboardingNudgeChangeTitle => '由你決定';

  @override
  String get onboardingNudgeChangeBody => '隨時可在「設定」中調整或關閉。';

  @override
  String get onboardingNudgeAllow => '允許通知';

  @override
  String get onboardingNudgeDeclined => '暫時不提醒。隨時可在「設定 › 通知」中開啟。';

  @override
  String get onboardingNudgeOffTitle => '通知已關閉';

  @override
  String onboardingNudgeOffBody(String system, String time) {
    return '你在設定鬧鐘時關閉了通知。到 $system 的「設定」中開啟，提醒就會在 $time 出現。';
  }

  @override
  String get onboardingNudgeTurnOn => '開啟';

  @override
  String get onboardingLocationRealTitle => '真實的天空';

  @override
  String get onboardingLocationRealBody => '今晚的景色隨你那裡的日落暗下，隨日出醒來。';

  @override
  String get onboardingLocationMorningTitle => '晨光';

  @override
  String get onboardingLocationMorningBody => '每天早上告訴你太陽何時升起，讓你早點曬到陽光。';

  @override
  String get onboardingLocationSeasonsTitle => '你的季節';

  @override
  String get onboardingLocationSeasonsBody => '「洞察」會把白天的長度放在你的睡眠旁邊。';

  @override
  String get onboardingLocationFromZone => '依你的時區';

  @override
  String get onboardingLocationTitle => '屬於你的天空';

  @override
  String get onboardingLocationAllow => '允許取用位置';

  @override
  String onboardingLocationPrivacy(String system) {
    return '只用大致位置，而且只留在這支手機上。接下來 $system 會詢問你。';
  }

  @override
  String get onboardingLocationRefused => '這樣也可以。之後可在「設定 › 日出日落」中使用你的位置。';

  @override
  String onboardingLocationRefusedCity(String city) {
    return '這樣也可以。日出和日落會依你的時區（$city）推算。之後可在「設定 › 日出日落」中使用你的位置。';
  }

  @override
  String onboardingLocationSkyLabel(String month, String dayLength) {
    return '$month · $dayLength';
  }

  @override
  String get onboardingBuildingTitle => '正在建立你的計畫';

  @override
  String get onboardingBuildingBody => '依據你的回答，一步一步來。';

  @override
  String get onboardingSeeMyPlan => '查看我的計畫';

  @override
  String onboardingPlanTargets(String wake, String goal) {
    return '$wake 起床，睡眠 $goal';
  }

  @override
  String onboardingPlanTargetsResult(String bed, String lightsOut) {
    return '$bed 上床，$lightsOut 前熄燈';
  }

  @override
  String onboardingPlanConcernsTwo(String first, String second) {
    return '$first、$second';
  }

  @override
  String onboardingPlanConcernsThree(
    String first,
    String second,
    String third,
  ) {
    return '$first、$second、$third';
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
      other: ' $count 項',
    );
    return '$first、$second、$third和其他$_temp0';
  }

  @override
  String onboardingPlanConcernsResult(int count, String countWord) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '你的報告會留意全部$countWord項',
      two: '你的報告會留意這兩項',
      one: '你的報告會留意它',
    );
    return '$_temp0';
  }

  @override
  String onboardingPlanCountWord(String count) {
    String _temp0 = intl.Intl.selectLogic(count, {
      '3': '三',
      '4': '四',
      '5': '五',
      '6': '六',
      '7': '七',
      '8': '八',
      '9': '九',
      '10': '十',
      'other': ' $count ',
    });
    return '$_temp0';
  }

  @override
  String onboardingPlanRoomResult(int level) {
    return 'Puff 會記下超過 $level dB 的聲音';
  }

  @override
  String onboardingPlanWatch(int count, String source) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$source，最近 $count 晚',
      one: '$source，昨晚',
    );
    return '$_temp0';
  }

  @override
  String onboardingPlanWatchAverage(String asleep) {
    return '平均 $asleep';
  }

  @override
  String onboardingPlanWatchAverageGain(String asleep, String gain) {
    return '平均 $asleep · 還差 $gain';
  }

  @override
  String onboardingPlanSunrise(String time) {
    return '你所在地的日出 $time';
  }

  @override
  String onboardingPlanSmartWindow(String from, String wake) {
    return '智慧時段 $from – $wake';
  }

  @override
  String onboardingPlanWakeAt(String wake) {
    return '$wake 起床';
  }

  @override
  String get onboardingConcernFallingAsleep => '入睡';

  @override
  String get onboardingConcernWakingAtNight => '半夜醒來';

  @override
  String get onboardingConcernWakingTired => '醒來仍疲倦';

  @override
  String get onboardingConcernSnoring => '打鼾';

  @override
  String get onboardingConcernUnderstandingSleep => '了解你的睡眠';

  @override
  String get onboardingConcernStress => '壓力';

  @override
  String get onboardingConcernLateScreens => '睡前看螢幕';

  @override
  String get onboardingConcernIrregularSchedule => '作息不規律';

  @override
  String get onboardingConcernRacingThoughts => '思緒停不下來';

  @override
  String get onboardingConcernTemperature => '房間溫度';

  @override
  String get onboardingConcernPartner => '伴侶';

  @override
  String get onboardingConcernChildren => '孩子';

  @override
  String get onboardingConcernPet => '寵物';

  @override
  String get onboardingConcernNoise => '噪音';

  @override
  String get onboardingConcernBathroomBreaks => '起床上廁所';

  @override
  String get onboardingConcernCaffeine => '晚間咖啡因';

  @override
  String get onboardingConcernAlcohol => '酒精';

  @override
  String get onboardingSummaryChapter => '第 3 章 · 你的計畫';

  @override
  String get onboardingSummaryTitle => '你的計畫';

  @override
  String onboardingSummaryReminder(String time) {
    return '$time 就寢提醒';
  }

  @override
  String get onboardingStagesApple => '睡眠階段來自你的 Apple Watch';

  @override
  String get onboardingStagesWatch => '睡眠階段來自你的手錶';

  @override
  String get onboardingSoundsPhone => '聲音來自手機';

  @override
  String get onboardingMovementPhone => '動作來自床墊上的手機';

  @override
  String get onboardingJournalNights => '你在日誌中新增的夜晚';

  @override
  String get onboardingJournalMicOff => '麥克風已關閉，所以手機不會測量';

  @override
  String get onboardingEveryNight => '每晚';

  @override
  String onboardingGoalPerNight(String goal) {
    return '每晚 $goal';
  }

  @override
  String onboardingSmartFrom(String time) {
    return '$time 起智慧喚醒';
  }

  @override
  String get onboardingSignInFailed => '無法登入。';

  @override
  String get onboardingSignInTitle => '保留你的夜晚';

  @override
  String get onboardingSignInBody => '你的夜晚和訂閱都會跟著帳號，無論是這支手機還是下一支。';

  @override
  String get onboardingSignInApple => '使用 Apple 登入';

  @override
  String get onboardingSignInGoogle => '使用 Google 繼續';

  @override
  String get onboardingSignInEmail => '使用電子郵件繼續';

  @override
  String get onboardingSoundsGathering => '正在準備夜晚的聲音';

  @override
  String get onboardingSoundsOfflineTitle => '聲音需要網路連線';

  @override
  String get onboardingSoundsFailedTitle => '無法載入聲音';

  @override
  String get onboardingSoundsOfflineBody => 'GoodNight 只需下載一次夜晚的聲音，之後就能離線播放。';

  @override
  String get onboardingSoundsFailedBody => 'GoodNight 稍後會自動再試一次。';

  @override
  String onboardingTrialTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '前 $count 晚免費',
      one: '第一晚免費',
    );
    return '$_temp0';
  }

  @override
  String get onboardingTrialTonight => '今晚';

  @override
  String onboardingTrialNight(int night) {
    return '第 $night 晚';
  }

  @override
  String get onboardingTrialOpensTitle => '今晚：全部功能開放';

  @override
  String get onboardingTrialOpensLine => '今天不用付任何費用。';

  @override
  String onboardingTrialReminderTitle(int night) {
    return '第 $night 晚：我們會提醒你';
  }

  @override
  String get onboardingTrialReminderLine => '結束前兩天通知你。';

  @override
  String get onboardingTrialCheckDate => '請在「設定」中查看日期。';

  @override
  String onboardingTrialPlanTitle(int night) {
    return '第 $night 晚之後：方案開始';
  }

  @override
  String get onboardingTrialPlanLine => '在那之前隨時取消，就不會收費。';

  @override
  String onboardingTrialTryFor(String price) {
    return '以 $price 試用';
  }

  @override
  String onboardingTrialNightsLabel(int count, int reminder) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '從今晚起免費 $count 晚，第 $reminder 晚提醒你。',
    );
    return '$_temp0';
  }

  @override
  String onboardingTrialNightsLabelNoReminder(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '從今晚起免費 $count 晚。',
    );
    return '$_temp0';
  }

  @override
  String get reminderChannelName => '就寢提醒';

  @override
  String get reminderChannelDescription => '在目標就寢時間前提醒你。';

  @override
  String get reminderNotificationTitle => '該放鬆準備睡了';

  @override
  String reminderNotificationBody(String time, String goal) {
    return '$time 上床，就能達成 $goal 的目標。';
  }

  @override
  String get reminderUnreadable => '無法讀取就寢提醒，正在顯示預設值。';

  @override
  String get reminderNotSaved => '無法儲存就寢提醒。';

  @override
  String get reminderSection => '通知';

  @override
  String get reminderTitle => '就寢提醒';

  @override
  String get reminderOff => '關閉';

  @override
  String get reminderNotificationsOff => '通知已關閉：無法顯示提醒。';

  @override
  String reminderSheetMessage(String time) {
    return '在 $time 就寢前提醒，依你的起床時間與睡眠目標計算。';
  }

  @override
  String reminderAt(String time) {
    return '$time';
  }

  @override
  String get reminderRemindMe => '提醒時間';

  @override
  String reminderLeadBefore(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '提前 $minutes 分鐘',
    );
    return '$_temp0';
  }

  @override
  String get reminderRefusedTitle => '通知已關閉';

  @override
  String reminderRefusedMessage(String system) {
    return '提醒已開啟，但在允許通知前，$system 不會顯示提醒。';
  }

  @override
  String get reminderTurnOn => '開啟';

  @override
  String get reminderNotNow => '以後再說';

  @override
  String get reviewTitle => '喜歡 GoodNight 嗎？';

  @override
  String get reviewMessage => '你的回答能幫助我們改進。';

  @override
  String get reviewYes => '喜歡！';

  @override
  String get reviewNo => '不太喜歡';

  @override
  String get reviewClose => '關閉';

  @override
  String get reviewThanksTitle => '謝謝你告訴我們';

  @override
  String get reviewThanksMessage => '告訴我們哪裡需要改進，我們會好好研究。';

  @override
  String get reviewWriteToUs => '寫信給我們';

  @override
  String get soundsSettingsUnreadable => '無法讀取「儲存片段」，正在顯示預設值。';

  @override
  String get soundsSettingsNotSaved => '無法儲存「儲存片段」。';

  @override
  String get soundsSettingsSection => '夜間聲響';

  @override
  String get soundsSaveClips => '儲存片段';

  @override
  String get soundsSaveClipsSubtitle => '無論如何都會記下聲響，並傳送錄音來訓練 GoodNight';

  @override
  String get soundsQuestionsTitle => '幫 Puff 學習';

  @override
  String soundsQuestionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '有 $count 個聲響我們不太確定。',
    );
    return '$_temp0';
  }

  @override
  String get soundsStopClip => '停止片段';

  @override
  String get soundsPlayClip => '播放片段';

  @override
  String get soundsQuestionsThanks => '謝謝！這能幫 Puff 學習。';

  @override
  String get soundsYes => '是';

  @override
  String get soundsNo => '不是';

  @override
  String get soundsWhatWasIt => '那是什麼？';

  @override
  String get soundsSomethingElse => '其他';

  @override
  String get soundsAskSnoring => '這是打鼾嗎？';

  @override
  String get soundsAskCough => '這是咳嗽嗎？';

  @override
  String get soundsAskSpeech => '這是說夢話嗎？';

  @override
  String get soundsAskNoise => '這是很大的聲響嗎？';

  @override
  String get soundsKindSnoring => '打鼾';

  @override
  String get soundsKindCough => '咳嗽';

  @override
  String get soundsKindSpeech => '夢話';

  @override
  String get soundsKindNoise => '大聲響';

  @override
  String soundsSeconds(int seconds) {
    return '$seconds 秒';
  }

  @override
  String soundsGroupLine(String kind, String amount) {
    return '$kind · $amount';
  }

  @override
  String soundsGroupLineUnknown(String kind, String amount) {
    return '$kind · $amount · 種類不明';
  }

  @override
  String get soundsChipAll => '全部';

  @override
  String get soundsChipNoise => '聲響';

  @override
  String get soundsNoClipsSnoring => '沒有剩下的打鼾片段。';

  @override
  String get soundsNoClipsCough => '沒有剩下的咳嗽片段。';

  @override
  String get soundsNoClipsSpeech => '沒有剩下的夢話片段。';

  @override
  String get soundsNoClipsNoise => '沒有剩下的大聲響片段。';

  @override
  String get soundsNoneSnoring => '沒有聽到打鼾。';

  @override
  String get soundsNoneCough => '沒有聽到咳嗽。';

  @override
  String get soundsNoneSpeech => '沒有聽到夢話。';

  @override
  String get soundsNoneNoise => '沒有聽到大聲響。';

  @override
  String soundsSpan(String from, String to) {
    return '$from–$to';
  }

  @override
  String get soundsPageTitle => '夜間聲響';

  @override
  String get soundsDeleteFailed => '無法刪除片段，請再試一次。';

  @override
  String get soundsNightGoneTitle => '這一晚不見了';

  @override
  String get soundsNightGoneMessage => '它可能已被刪除。';

  @override
  String get soundsBack => '返回';

  @override
  String get soundsNightFailedTitle => '無法開啟這一晚';

  @override
  String get soundsNightFailedMessage => '請返回後再試一次。';

  @override
  String soundsHeaderClips(String night, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$night · $count 段片段',
    );
    return '$_temp0';
  }

  @override
  String soundsHeaderSounds(String night, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$night · $count 個聲響',
    );
    return '$_temp0';
  }

  @override
  String get soundsClipsOff => '片段已關閉，所以無法播放這些聲響。';

  @override
  String get soundsSettingsLink => '設定';

  @override
  String soundsMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '還有 $count 個聲響。',
    );
    return '$_temp0';
  }

  @override
  String get soundsPlay => '播放';

  @override
  String get soundsDelete => '刪除';

  @override
  String soundsDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已刪除 $count 個聲響',
      one: '片段已刪除',
    );
    return '$_temp0';
  }

  @override
  String get soundsUndo => '復原';

  @override
  String soundsClipPlace(String time, int index, int total) {
    return '$time · 第 $index 段，共 $total 段';
  }

  @override
  String get soundsClipNotPlayed => '無法播放這段片段。';

  @override
  String soundsDeleteSounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '刪除 $count 個聲響',
      one: '刪除',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardTitle => '聲響';

  @override
  String soundsCardShaded(String spans) {
    return '陰影處：你的聲音正在播放，$spans。';
  }

  @override
  String soundsCardPlayedSpan(String from, String to) {
    return '$from – $to';
  }

  @override
  String get soundsCardAllNight => '你的聲音整晚都在播放，所以沒有聆聽夜裡的聲響。';

  @override
  String get soundsCardListen => '聆聽這一晚';

  @override
  String get soundsCardSee => '查看這一晚的聲響';

  @override
  String soundsCardClips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 段片段',
    );
    return '$_temp0';
  }

  @override
  String soundsCardSounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個聲響',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardNone => '無';

  @override
  String get soundsCardWearable => '若要聽見打鼾和夢話，請把手機放在床上，從「今晚」開始這一晚。';

  @override
  String get soundsCardQuiet => '安靜的一晚。沒有聽到打鼾、咳嗽或夢話。';

  @override
  String get soundsCardSnoring => '打鼾';

  @override
  String soundsCardCoughs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '咳嗽',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardTalking => '夢話';

  @override
  String soundsCardNoises(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '大聲響',
    );
    return '$_temp0';
  }

  @override
  String soundsCardCount(String value, String label) {
    return '$label $value';
  }

  @override
  String get soundsActivityPause => '暫停';

  @override
  String get soundsActivityPlay => '播放';

  @override
  String get soundsActivityStop => '停止';

  @override
  String get soundscapeMixSaved => '混音已儲存。';

  @override
  String get soundscapeMixNotSaved => '無法儲存混音。';

  @override
  String get soundscapeTryAgain => '再試一次';

  @override
  String get soundscapeNotPlayed => '無法播放聲音。';

  @override
  String soundscapeNotDownloadedNamed(String name) {
    return '無法下載$name。';
  }

  @override
  String get soundscapeNotDownloaded => '無法下載聲音。';

  @override
  String get soundscapeGettingSounds => '正在取得聲音';

  @override
  String get soundscapeStopSounds => '停止聲音';

  @override
  String get soundscapePlaySounds => '播放聲音';

  @override
  String get soundscapeSaveMix => '儲存混音';

  @override
  String get soundscapeAllNight => '整晚';

  @override
  String get soundscapeTimerTitle => '多久後停止';

  @override
  String get soundscapeAllSoundsTitle => '所有聲音';

  @override
  String get soundscapeAllSoundsMessage => '點一下聲音，即可加入你的混音。';

  @override
  String get soundscapeMixFullLead => '你的混音已滿。';

  @override
  String soundscapeMixFullMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '最多可放 $count 種聲音：從圓環中移除一個，才能加入新的。',
    );
    return '$_temp0';
  }

  @override
  String soundscapeMinutesLeft(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '剩 $minutes 分鐘',
    );
    return '$_temp0';
  }

  @override
  String soundscapeControlLine(String title, String left) {
    return '$title · $left';
  }

  @override
  String soundscapeGetting(String title) {
    return '正在取得$title';
  }

  @override
  String soundscapePause(String title) {
    return '暫停$title';
  }

  @override
  String soundscapePlay(String title) {
    return '播放$title';
  }

  @override
  String get soundscapeCardTitle => '聲音';

  @override
  String soundscapeCardOn(String title, String timer) {
    return '聲音：$title，$timer';
  }

  @override
  String soundscapeCardOffLabel(String title) {
    return '聲音：$title，關閉';
  }

  @override
  String get soundscapeCardOff => '關閉';

  @override
  String get soundscapeCardAllNight => '你的聲音會整晚播放，所以今晚不會聆聽夜裡的聲響。';

  @override
  String get soundscapePageFailedTitle => '無法開啟聲音';

  @override
  String get soundscapePageFailedMessage => '請關閉 App 後重新開啟。';

  @override
  String get soundscapePageLabel => '聲音';

  @override
  String get soundscapePlaybackChannel => '聲音';

  @override
  String get soundscapePlaybackTitle => '你的聲音正在播放';

  @override
  String get soundscapeSaveMixTitle => '儲存混音';

  @override
  String get soundscapeSaveMixMessage => '為你的混音取個名字。';

  @override
  String get soundscapeRenameMixTitle => '重新命名混音';

  @override
  String get soundscapeRenameMixMessage => '為這個混音取個新名字。';

  @override
  String get soundscapeMixNameLabel => '名稱';

  @override
  String get soundscapeMixNameSave => '儲存';

  @override
  String get soundscapeMixRename => '重新命名';

  @override
  String get soundscapeMixDelete => '刪除';

  @override
  String get soundscapeMixDeleted => '已刪除混音。';

  @override
  String get soundscapeUndo => '復原';

  @override
  String get soundscapeMixNotDeleted => '無法刪除混音。';

  @override
  String soundscapeMixesFull(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '你已儲存 $count 個混音。刪除一個才能再儲存。',
    );
    return '$_temp0';
  }

  @override
  String get soundscapeMixOptionsHint => '重新命名或刪除';

  @override
  String get subscriptionPlanMonthly => '月訂閱';

  @override
  String get subscriptionPlanYearly => '年訂閱';

  @override
  String get subscriptionPlanLifetime => '終身';

  @override
  String subscriptionPerMonth(String price) {
    return '$price／月';
  }

  @override
  String subscriptionPerYear(String price) {
    return '$price／年';
  }

  @override
  String get subscriptionTitle => '開始使用 GoodNight';

  @override
  String get subscriptionTitleTrial => '免費使用 GoodNight';

  @override
  String get subscriptionSubscribe => '訂閱';

  @override
  String subscriptionTryFor(String price) {
    return '以 $price 試用';
  }

  @override
  String subscriptionTermsMonthly(String price) {
    return '$price。每月自動續訂，直到你取消為止。';
  }

  @override
  String subscriptionTermsYearly(String price) {
    return '$price。每年自動續訂，直到你取消為止。';
  }

  @override
  String subscriptionTermsTrialMonthly(String trial, String price) {
    return '免費 $trial，之後 $price。每月自動續訂，直到你取消為止。';
  }

  @override
  String subscriptionTermsTrialYearly(String trial, String price) {
    return '免費 $trial，之後 $price。每年自動續訂，直到你取消為止。';
  }

  @override
  String subscriptionDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 天',
    );
    return '$_temp0';
  }

  @override
  String subscriptionWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 週',
    );
    return '$_temp0';
  }

  @override
  String subscriptionMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個月',
    );
    return '$_temp0';
  }

  @override
  String subscriptionYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 年',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTrialChip(String trial) {
    return '免費 $trial';
  }

  @override
  String get subscriptionNoTrial => '無試用期';

  @override
  String get subscriptionToday => '今天';

  @override
  String get subscriptionTodayFree => '完整功能，免費';

  @override
  String subscriptionDay(int day) {
    return '第 $day 天';
  }

  @override
  String get subscriptionReminderLine => '結束前兩天我們會提醒你';

  @override
  String get subscriptionCheckDate => '請在「設定」中查看日期';

  @override
  String subscriptionChargeLine(String price) {
    return '除非你取消，否則開始收取 $price';
  }

  @override
  String subscriptionTodayPaid(String price) {
    return '$price，完整功能';
  }

  @override
  String get subscriptionEveryMonth => '每月';

  @override
  String get subscriptionEveryYear => '每年';

  @override
  String subscriptionRenewsLine(String price) {
    return '以 $price 續訂，直到你取消';
  }

  @override
  String subscriptionNothingBefore(int day) {
    return '隨時可取消。第 $day 天之前不會收費。';
  }

  @override
  String get subscriptionCancelInSettings => '隨時可在「設定」中取消。';

  @override
  String subscriptionFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 天免費試用',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 週免費試用',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個月免費試用',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 年免費試用',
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
    return '$trial僅限$trialPlan方案。$plan方案今天起以 $price 開始。';
  }

  @override
  String subscriptionWinBackElsewhere(
    String trialPlan,
    String length,
    String plan,
    String price,
  ) {
    return '$trialPlan方案可免費使用 $length。$plan方案今天起以 $price 開始。';
  }

  @override
  String get subscriptionShieldTitle => '不會收費';

  @override
  String subscriptionShieldLine(int day) {
    return '第 $day 天之前';
  }

  @override
  String get subscriptionShieldCancelTitle => '取消';

  @override
  String get subscriptionShieldCancelLine => '隨時都可以';

  @override
  String subscriptionShieldRemind(int day, String price, int reminder) {
    return '第 $day 天前免費，之後除非你取消，否則收取 $price。我們會在第 $reminder 天提醒你。';
  }

  @override
  String subscriptionShieldCheckDate(int day, String price) {
    return '第 $day 天前免費，之後除非你取消，否則收取 $price。請在「設定」中查看日期。';
  }

  @override
  String subscriptionShieldFree(int day, String price) {
    return '第 $day 天前免費，之後除非你取消，否則收取 $price。';
  }

  @override
  String subscriptionShieldMonthly(String price) {
    return '今天 $price，之後每月收費，直到你取消。';
  }

  @override
  String subscriptionShieldYearly(String price) {
    return '今天 $price，之後每年收費，直到你取消。';
  }

  @override
  String get subscriptionNothingToRestore => '找不到可恢復的訂閱。';

  @override
  String get subscriptionNotEntitled => '你已完成購買，但尚未生效。請試試「恢復購買」。';

  @override
  String get subscriptionPending => '等待核准中。核准後 GoodNight 就會開啟。';

  @override
  String get subscriptionOffline => '你目前離線。請連上網路後再試一次。';

  @override
  String get subscriptionStoreUnavailable => '這部裝置無法購買。';

  @override
  String get subscriptionPlanUnavailable => '這個方案目前無法使用。';

  @override
  String get subscriptionAlreadyOwned => '你已經擁有這個方案。請試試「恢復購買」。';

  @override
  String get subscriptionFailed => '發生了一些問題，請再試一次。';

  @override
  String get subscriptionFinishFailed => '無法完成，請再試一次。';

  @override
  String get subscriptionTryAgain => '再試一次';

  @override
  String get subscriptionLastStep => '最後一步';

  @override
  String get subscriptionLoadFailedTitle => '無法載入方案';

  @override
  String get subscriptionLoadFailedMessage => '請檢查網路連線後再試一次。';

  @override
  String get subscriptionRestore => '恢復購買';

  @override
  String get subscriptionRestoring => '恢復中…';

  @override
  String get subscriptionTerms => '條款';

  @override
  String get subscriptionPrivacy => '隱私權';

  @override
  String get subscriptionReminderChannel => '免費期提醒';

  @override
  String get subscriptionReminderChannelInfo => '在免費期結束前兩天提醒你。';

  @override
  String get subscriptionReminderTitle => '你的免費期兩天後結束';

  @override
  String get subscriptionReminderBody => '今天取消就不會收費。';

  @override
  String subscriptionRowTitle(String plan) {
    return 'GoodNight $plan';
  }

  @override
  String subscriptionEnds(String date) {
    return '$date 結束';
  }

  @override
  String subscriptionFreeUntil(String date) {
    return '免費至 $date';
  }

  @override
  String subscriptionFreeUntilThen(String date, String price) {
    return '免費至 $date，之後 $price';
  }

  @override
  String subscriptionRenews(String date) {
    return '$date 續訂';
  }

  @override
  String subscriptionRenewsAt(String date, String price) {
    return '$date 以 $price 續訂';
  }

  @override
  String get subscriptionBillingIssue => '商店無法收取上一筆款項。請在「管理訂閱」中更新。';

  @override
  String get subscriptionManageFailed => '無法開啟商店的訂閱頁面。';

  @override
  String get subscriptionSection => '訂閱';

  @override
  String get subscriptionManage => '管理訂閱';

  @override
  String get subscriptionDeleteTitle => '你有生效中的訂閱';

  @override
  String get subscriptionDeleteMessage => '刪除帳號並不會取消訂閱。在你到商店取消之前，商店會持續收費。';

  @override
  String get subscriptionDeleteContinue => '繼續刪除';

  @override
  String subscriptionStartFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '開始 $count 天免費使用',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '開始 $count 週免費使用',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '開始 $count 個月免費使用',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '開始 $count 年免費使用',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '完整功能，免費 $count 天',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '完整功能，免費 $count 週',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '完整功能，免費 $count 個月',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '完整功能，免費 $count 年',
    );
    return '$_temp0';
  }

  @override
  String subscriptionWinBackChip(String length) {
    return '歡迎回來 · 免費 $length';
  }

  @override
  String subscriptionNothingBeforeDate(String date) {
    return '隨時可取消。$date之前不會收費。';
  }

  @override
  String subscriptionShieldLineDate(String date) {
    return '$date之前';
  }

  @override
  String subscriptionShieldRemindDate(
    String date,
    String price,
    String reminder,
  ) {
    return '$date前免費，之後除非你取消，否則收取 $price。我們會在 $reminder 提醒你。';
  }

  @override
  String subscriptionShieldCheckSettingsDate(String date, String price) {
    return '$date前免費，之後除非你取消，否則收取 $price。請在「設定」中查看日期。';
  }

  @override
  String subscriptionShieldFreeDate(String date, String price) {
    return '$date前免費，之後除非你取消，否則收取 $price。';
  }

  @override
  String sunUpSince(String time) {
    return '太陽從 $time 就升起了。';
  }

  @override
  String sunUpSinceAbout(String time) {
    return '太陽大約從 $time 就升起了。';
  }

  @override
  String sunSunriseAt(String time) {
    return '日出時間 $time。';
  }

  @override
  String sunSunriseAtAbout(String time) {
    return '日出時間約 $time。';
  }

  @override
  String get sunDaylightNow => '現在曬十分鐘太陽，今晚會睡得更好。';

  @override
  String get sunDaylightSoon => '日出後不久曬十分鐘太陽，今晚會睡得更好。';

  @override
  String get sunSection => '太陽與天空';

  @override
  String get sunEstimated => '日出日落時間為估計值。';

  @override
  String get sunAllowLocationMessage => '允許取用位置，取得你所在地的日出與日落。';

  @override
  String get sunAllowLocation => '允許取用位置';

  @override
  String get sunTimes => '日出日落';

  @override
  String get sunNotKnownYet => '尚不清楚';

  @override
  String get sunUpAllDay => '整天不落';

  @override
  String get sunDownAllDay => '整天不升';

  @override
  String sunAllDayFromTimeZone(String times) {
    return '$times，依你的時區推估';
  }

  @override
  String sunTimesFromTimeZone(String sunrise, String sunset) {
    return '約 $sunrise 和 $sunset，依你的時區推估';
  }

  @override
  String get sunFromLocation => '依你的位置';

  @override
  String sunTimesValue(String sunrise, String sunset) {
    return '$sunrise · $sunset';
  }

  @override
  String get tonightGoodMorning => '早安';

  @override
  String get tonightGoodAfternoon => '午安';

  @override
  String get tonightGoodEvening => '晚安';

  @override
  String get tonightCheckIn => '回顧昨晚';

  @override
  String get tonightSeeNight => '查看我的夜晚';

  @override
  String get tonightStartSleep => '開始睡眠';

  @override
  String tonightSourceAppleWatch(String source) {
    return 'Apple Watch · 透過 $source';
  }

  @override
  String tonightSourceWatch(String source) {
    return '你的手錶 · 透過 $source';
  }

  @override
  String get tonightTitle => '今晚';

  @override
  String tonightLastNightScore(int score) {
    return '昨晚 $score';
  }

  @override
  String get tonightAllowMicrophone => '允許使用麥克風';

  @override
  String tonightNoPhoneWatch(String link) {
    return '你的夜晚來自手錶。$link，也能用手機測量。';
  }

  @override
  String tonightNoPhoneJournal(String link) {
    return '你的夜晚來自日誌。$link，就能用手機測量。';
  }

  @override
  String get tonightLastNight => '昨晚';

  @override
  String tonightTimeRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get tonightAsleep => '睡眠';

  @override
  String get tonightInBed => '在床上';

  @override
  String get tonightToFallAsleep => '入睡時間';

  @override
  String get tonightEstimated => '由手機估計';

  @override
  String get tonightTargetsSaveFailed => '無法儲存你的睡眠目標。';

  @override
  String get tonightBedSheetTitle => '就寢時間';

  @override
  String tonightBedOutOfRange(String earliest, String latest) {
    return '就寢時間必須在 $earliest 到 $latest 之間。';
  }

  @override
  String get tonightSave => '儲存';

  @override
  String get trackedNightWakeUpBy => '起床時間';

  @override
  String trackedNightWakeUpByTime(String time) {
    return '$time 前起床';
  }

  @override
  String get trackedNightAlarmOff => '關閉';

  @override
  String get trackedNightAlarmTonight => '今晚的鬧鐘';

  @override
  String get trackedNightWindowOff => '關閉';

  @override
  String trackedNightAlarmTooLate(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '最多只能在開始後 $hours 小時內響起。',
    );
    return '$_temp0';
  }

  @override
  String trackedNightSmartWindow(String from, String wake) {
    return '在 $from 到 $wake 之間，於你睡得最淺的時刻。';
  }

  @override
  String get trackedNightAlarmNotificationsOff => '通知已關閉：只能在 App 內貪睡或停止。';

  @override
  String get trackedNightNoAlarmTonight => '今晚沒有鬧鐘。早上請自己結束這一晚。';

  @override
  String get trackedNightWakeSheetMessage => '智慧喚醒可能提早響起，但絕不會延後。';

  @override
  String trackedNightWakeTooLate(int hours, String latest) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '最多只能在開始後 $hours 小時內響起。現在最晚可設為 $latest。',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightSave => '儲存';

  @override
  String get trackedNightCheckInOpenFailedTitle => '無法開啟這一晚';

  @override
  String get trackedNightCheckInOpenFailedMessage => '請返回後再試一次。';

  @override
  String get trackedNightBack => '返回';

  @override
  String get trackedNightFinishFailed => '無法結束這一晚，請再試一次。';

  @override
  String get trackedNightFinishFailedLater =>
      '無法結束這一晚。請再試一次，或先返回：下次開啟 GoodNight 時就會完成。';

  @override
  String get trackedNightBackToTonight => '回到「今晚」';

  @override
  String get trackedNightGoodMorning => '早安';

  @override
  String get trackedNightHowDoYouFeel => '你感覺如何？';

  @override
  String trackedNightCheckInNight(String night, String start, String end) {
    return '$night · $start – $end';
  }

  @override
  String get trackedNightNoteLabel => '備註';

  @override
  String get trackedNightNoteHint => '關於這一晚有什麼想記下的嗎？（選填）';

  @override
  String get trackedNightSeeMyNight => '查看我的夜晚';

  @override
  String get trackedNightTagsTonight => '今晚';

  @override
  String trackedNightTagsHealthSource(String store) {
    return '體能訓練和步數來自 $store。';
  }

  @override
  String get trackedNightTagsTitle => '標籤';

  @override
  String get trackedNightTagsEdit => '編輯';

  @override
  String get trackedNightTagsNone => '這一晚沒有標籤。';

  @override
  String trackedNightWorkoutAt(String time) {
    return '體能訓練 $time';
  }

  @override
  String trackedNightWorkoutFrom(String time, String store) {
    return '$time 的體能訓練來自 $store。';
  }

  @override
  String get trackedNightDone => '完成';

  @override
  String get trackedNightDeleteFailed => '無法刪除這一晚，請再試一次。';

  @override
  String get trackedNightAnswerSaveFailed => '無法儲存你的回答，請再試一次。';

  @override
  String get trackedNightTagsSaveFailed => '無法儲存標籤，請再試一次。';

  @override
  String get trackedNightGoneTitle => '這一晚不見了';

  @override
  String get trackedNightGoneMessage => '它可能已被刪除。';

  @override
  String trackedNightStoppedPartial(String time) {
    return '於 $time 停止 · 部分夜晚';
  }

  @override
  String get trackedNightWhy => '原因';

  @override
  String get trackedNightSources => '資料來源';

  @override
  String get trackedNightHowWeMeasure => '我們如何測量';

  @override
  String trackedNightInterruptedBanner(String time) {
    return 'GoodNight 在 $time 停止了，所以之後的夜晚沒有測量到。以下是它記錄到的內容。';
  }

  @override
  String get trackedNightNoMovementTitle => '沒有感應到動作';

  @override
  String get trackedNightNoMovementMessage => '今晚請把手機螢幕朝下，放在枕頭旁的床墊上。';

  @override
  String get trackedNightStages => '睡眠階段';

  @override
  String trackedNightMeasuredSpan(String start, String end) {
    return '已測量 $start – $end';
  }

  @override
  String trackedNightInBed(String duration) {
    return '在床上 $duration';
  }

  @override
  String get trackedNightFeltAwful => '你覺得很糟';

  @override
  String get trackedNightFeltPoor => '你覺得不太好';

  @override
  String get trackedNightFeltOkay => '你覺得還好';

  @override
  String get trackedNightFeltGood => '你覺得不錯';

  @override
  String get trackedNightFeltGreat => '你覺得很棒';

  @override
  String get trackedNightDeleteNight => '刪除夜晚';

  @override
  String trackedNightAsleepUntil(String time) {
    return '睡到 $time';
  }

  @override
  String get trackedNightTimeAsleep => '睡眠時間';

  @override
  String get trackedNightFellAsleepIn => '入睡耗時';

  @override
  String get trackedNightNotRecorded => '未記錄';

  @override
  String get trackedNightNeverSettled => '未能入睡';

  @override
  String get trackedNightEfficiency => '睡眠效率';

  @override
  String trackedNightEfficiencyValue(int percent) {
    return '$percent%';
  }

  @override
  String get trackedNightWokeUp => '醒來';

  @override
  String trackedNightAwakenings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 次',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightLowestHeartRate => '最低心率';

  @override
  String trackedNightHeartRateValue(int rate) {
    return '$rate bpm';
  }

  @override
  String get trackedNightHeartRateVariability => '心率變異度';

  @override
  String trackedNightHrvValue(int milliseconds) {
    return '$milliseconds 毫秒';
  }

  @override
  String get trackedNightHowWeMeasureMessage => '手機測得的睡眠階段是估計值。';

  @override
  String get trackedNightGotIt => '知道了';

  @override
  String get trackedNightMovementTitle => '動作';

  @override
  String get trackedNightMovementBody => '放在床墊上的手機能感受到你翻身。長時間靜止會算作淺眠或深眠。';

  @override
  String get trackedNightSoundTitle => '聲音';

  @override
  String get trackedNightSoundBody => '麥克風會聽房間裡有多吵。';

  @override
  String get trackedNightEstimateTitle => '這是估計，不是診斷';

  @override
  String get trackedNightEstimateBody => '手機無法辨識快速動眼期睡眠。配有心率感測器的手錶能測得更精確。';

  @override
  String trackedNightSourcesMessage(String watch, String store) {
    return '這一晚由 $watch 測量。GoodNight 從 $store 讀取。';
  }

  @override
  String trackedNightSourcesStages(String watch) {
    return '來自 $watch，以你的心率測量。';
  }

  @override
  String trackedNightSourcesTimesOnly(String watch) {
    return '$watch 只提供了你的睡眠時間，沒有睡眠階段。';
  }

  @override
  String get trackedNightSourcesHeartRateTitle => '心率';

  @override
  String trackedNightSourcesHeartRate(String watch, String store) {
    return '來自 $watch，從 $store 讀取。';
  }

  @override
  String get trackedNightSourcesSoundsTitle => '聲響';

  @override
  String get trackedNightSourcesSoundsPhone => '來自你床上的手機。';

  @override
  String get trackedNightSourcesSoundsNone => '若要聽見打鼾和夢話，請把手機放在床上，從「今晚」開始這一晚。';

  @override
  String get trackedNightSourcePhoneLowSignal => '手機 · 僅時間，無睡眠階段';

  @override
  String get trackedNightSourcePhoneTimes => '手機 · 僅時間';

  @override
  String get trackedNightSourcePhoneStages => '手機 · 階段為估計值';

  @override
  String get trackedNightSourceManual => '手動 · 僅時間';

  @override
  String trackedNightSourceHealthTimes(String store) {
    return '$store · 僅時間';
  }

  @override
  String trackedNightSourceWatch(String watch, String store) {
    return '$watch · 透過 $store';
  }

  @override
  String trackedNightSourceWatchTimes(String watch, String store) {
    return '$watch · 透過 $store · 僅時間';
  }

  @override
  String trackedNightTitle(String weekday) {
    return '$weekday晚上';
  }

  @override
  String trackedNightOlderTitle(String weekday, String date) {
    return '$date $weekday';
  }

  @override
  String get trackedNightScorePartial => '部分';

  @override
  String get trackedNightScorePoor => '不佳';

  @override
  String get trackedNightScoreFair => '普通';

  @override
  String get trackedNightScoreGood => '不錯';

  @override
  String get trackedNightScoreGreat => '很棒';

  @override
  String get trackedNightScoreTooShort => '太短';

  @override
  String get trackedNightMicrophoneDenied => '請在「設定」中開啟麥克風，才能測量夜晚。';

  @override
  String get trackedNightAlarmUnsupported => '這支手機無法設定鬧鐘。請關閉今晚的鬧鐘。';

  @override
  String get trackedNightStartFailed => '無法開始這一晚，請再試一次。';

  @override
  String get trackedNightNotificationsOffTitle => '通知已關閉';

  @override
  String get trackedNightNotificationsOffMessage =>
      '鬧鐘仍會響，但鎖定的手機不會顯示貪睡或停止。開啟通知，就能從鎖定畫面關掉鬧鐘。';

  @override
  String get trackedNightTurnOn => '開啟';

  @override
  String get trackedNightStartAnyway => '仍要開始';

  @override
  String get trackedNightSetupTitle => '睡前準備';

  @override
  String get trackedNightPlacementTitle => '手機放在床墊上';

  @override
  String get trackedNightPlacementMessage => '放在枕頭旁，螢幕朝下。它能感受你的動作，聽見房間的聲音。';

  @override
  String get trackedNightCharging => '充電中。今晚準備好了。';

  @override
  String get trackedNightPlugInTitle => '接上充電器';

  @override
  String get trackedNightPlugInMessage => '整晚測量會用掉很多電量。';

  @override
  String get trackedNightStart => '開始';

  @override
  String get trackedNightShortTitle => '有點短';

  @override
  String trackedNightShortMessage(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes 分鐘太短，無法測量一晚。要捨棄嗎？',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightDiscard => '捨棄';

  @override
  String get trackedNightKeepIt => '保留';

  @override
  String get trackedNightDiscardFailed => '無法捨棄這一晚。';

  @override
  String trackedNightNotKept(String day) {
    return '未保留：$day 已經有一晚了';
  }

  @override
  String get trackedNightNoAlarm => '無鬧鐘';

  @override
  String trackedNightSmartFrom(String time) {
    return '$time 起智慧喚醒';
  }

  @override
  String trackedNightRingsAgainAt(String time) {
    return '$time 再次響起';
  }

  @override
  String trackedNightWakeUpByRangAt(String wake, String rang) {
    return '$wake 前起床 · $rang 已響';
  }

  @override
  String trackedNightRangAt(String time) {
    return '$time 已響';
  }

  @override
  String get trackedNightSnoozed => '貪睡中';

  @override
  String trackedNightSnooze(String duration) {
    return '貪睡 $duration';
  }

  @override
  String get trackedNightNoSnoozesLeft => '沒有剩餘的貪睡次數';

  @override
  String get trackedNightHoldToStop => '按住以停止';
}

/// The translations for Chinese, using the Han script (`zh_Hans`).
class AppLocalizationsZhHans extends AppLocalizationsZh {
  AppLocalizationsZhHans() : super('zh_Hans');

  @override
  String get accountDeleteRemovesData => '你在 App 中的数据';

  @override
  String accountDeleteRemovesSignIn(String email) {
    return '你的登录信息（$email）';
  }

  @override
  String get accountDeleteSubscriptionNote =>
      '这不会取消你的订阅：在你到 App 商店取消之前，仍会继续扣费。';

  @override
  String get accountDeleteTitle => '删除账户';

  @override
  String get accountDeleteGuestTitle => '删除我的数据';

  @override
  String get accountDeleteIntro => '以下内容会立即从我们的服务器上永久删除：';

  @override
  String get accountDeleteAfter => '你将退出登录。此操作无法撤销。';

  @override
  String get accountDeleteAlmostDone => '快完成了：你的数据已删除，但登录信息尚未删除。请再试一次以完成。';

  @override
  String get accountDeleteFinish => '再试一次';

  @override
  String get accountDeleteConfirmTitle => '要删除所有内容吗？';

  @override
  String get accountDeleteConfirmBody => '你的数据将被永久删除。';

  @override
  String get accountDeleteConfirmAppleBody => '你的数据将被永久删除。请通过 Apple 登录以确认。';

  @override
  String get accountDeleteConfirm => '删除';

  @override
  String get accountDeleteSignInTitle => '确认是你本人';

  @override
  String get accountDeletePasswordBody => '输入密码以删除你的账户。';

  @override
  String get accountDeleteSignInBody => '请重新登录以删除你的账户。';

  @override
  String get accountDeleteSignInGoogleBody => '请重新通过 Google 登录以删除你的账户。';

  @override
  String get accountDeleteSignInAppleBody => '请重新通过 Apple 登录以删除你的账户。';

  @override
  String get accountDeleteSignInOr => '或';

  @override
  String get accountDeleteUnavailable => '目前还无法删除账户，因此没有删除任何内容。';

  @override
  String get accountDeleteOffline => '你目前处于离线状态，因此没有删除任何内容。请连接网络后再试一次。';

  @override
  String get accountDeletePasswordWrong => '密码不正确';

  @override
  String get accountDeleteOtherAccount => '这是另一个账户。请使用你在这里的账户登录。';

  @override
  String get accountDeleteTooManyRequests => '尝试次数过多，请稍后再试';

  @override
  String get accountDeleteFailed => '无法删除你的数据，请再试一次';

  @override
  String get accountPrivacyTitle => '隐私';

  @override
  String get accountPrivacyShareUsage => '共享使用数据';

  @override
  String get accountPrivacyShareUsageInfo => '使用情况、崩溃报告和夜晚结果';

  @override
  String get accountPrivacyPolicy => '隐私政策';

  @override
  String get accountPrivacySaveFailed => '无法保存你的选择，请再试一次';

  @override
  String get accountDeleteAlmostDoneTitle => '快完成了';

  @override
  String get accountDeleteAlmostDoneBody => '你的数据已删除，但登录信息尚未删除。请再试一次以完成。';

  @override
  String get accountKeepNightsTitle => '保留你的夜晚';

  @override
  String get accountKeepNightsMessage => '有了账户，换手机也能保留你的夜晚。';

  @override
  String get accountDeletedTitle => '账户已删除';

  @override
  String get accountDeletedMessage => '你的夜晚已从这部手机和我们的服务器上删除。';

  @override
  String get accountDeletedStartAgain => '重新开始';

  @override
  String get accountSettingsTitle => '设置';

  @override
  String get accountSettingsAccount => '账户';

  @override
  String get accountSettingsHelp => '帮助';

  @override
  String get accountSettingsHelpFeedback => '帮助与反馈';

  @override
  String get accountSettingsDataPrivacy => '数据与隐私';

  @override
  String get accountCreate => '创建账户';

  @override
  String get accountCreateInfo => '换手机也能保留你的夜晚';

  @override
  String get accountSignIn => '登录';

  @override
  String get accountSignedIn => '已登录';

  @override
  String get accountSignOut => '退出登录';

  @override
  String get accountMethodEmail => '邮箱';

  @override
  String get accountShareAnalytics => '共享使用分析';

  @override
  String get accountShareAnalyticsInfoAppleHealth => '绝不包含来自“健康”App 的数值或录音';

  @override
  String get accountShareAnalyticsInfoHealthConnect =>
      '绝不包含来自 Health Connect 的数值或录音';

  @override
  String get alarmNotificationTitle => '早上好';

  @override
  String get alarmNotificationSnooze => '稍后提醒';

  @override
  String get alarmNotificationStop => '停止';

  @override
  String get alarmChannel => '闹钟';

  @override
  String get alarmSettingsUnreadable => '无法读取闹钟设置，正在显示默认值。';

  @override
  String get alarmSettingsNotSaved => '无法保存闹钟设置。';

  @override
  String get alarmSection => '闹钟';

  @override
  String get alarmNotificationsOffLead => '通知已关闭：';

  @override
  String get alarmNotificationsOffMessage => '只能在 App 内稍后提醒或停止。';

  @override
  String get alarmTurnOn => '打开';

  @override
  String get alarmSmartWindow => '智能时段';

  @override
  String get alarmSmartWindowOff => '在起床时间响起';

  @override
  String get alarmSmartWindowOn => '睡前准备的起点';

  @override
  String get alarmSmartWindowMessage => '每晚的睡前准备都从这里开始。';

  @override
  String get alarmSnooze => '稍后提醒';

  @override
  String get alarmSnoozeMessage => '多久后再次响起。';

  @override
  String get alarmSnoozeLimit => '稍后提醒上限';

  @override
  String get alarmSnoozeLimitMessage => '最后一次稍后提醒后，闹钟只提供停止。';

  @override
  String get alarmOff => '关闭';

  @override
  String get alarmNoLimit => '无上限';

  @override
  String alarmSnoozes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 次',
    );
    return '$_temp0';
  }

  @override
  String get announcementsChannelName => 'GoodNight 最新消息';

  @override
  String get announcementsChannelDescription => '新声音、新功能和小贴士。';

  @override
  String get appTitle => 'GoodNight';

  @override
  String get appStartFailedTitle => '无法启动';

  @override
  String get appStartFailedMessage => '请检查网络连接后再试一次。';

  @override
  String get appTryAgain => '再试一次';

  @override
  String get authSignIn => '登录';

  @override
  String get authSignUp => '创建账户';

  @override
  String get authSignInWithEmail => '使用邮箱登录';

  @override
  String get authEmail => '邮箱';

  @override
  String get authPassword => '密码';

  @override
  String get authForgotPassword => '忘记密码？';

  @override
  String get authSwitchToSignUp => '还没有账户？创建一个';

  @override
  String get authSwitchToSignIn => '已有账户？登录';

  @override
  String get authContinueWithGoogle => '通过 Google 继续';

  @override
  String get authContinueWithApple => '通过 Apple 继续';

  @override
  String get authUseEmail => '改用邮箱';

  @override
  String get authOtherOptions => '其他方式';

  @override
  String get authContinueAsGuest => '以游客身份继续';

  @override
  String get authSigningIn => '正在登录…';

  @override
  String authTerms(String terms, String privacy) {
    return '继续即表示你同意$terms和$privacy。';
  }

  @override
  String get authTermsLink => '使用条款';

  @override
  String get authPrivacyLink => '隐私政策';

  @override
  String get authInvalidEmail => '请输入有效的邮箱地址';

  @override
  String get authShortPassword => '请至少使用 6 个字符';

  @override
  String get authResetSent => '重置密码的邮件已发送';

  @override
  String get authSignInFailed => '登录未完成，请再试一次。';

  @override
  String get authLinkFailed => '无法登录，请再试一次。';

  @override
  String get authNotNow => '以后再说';

  @override
  String get authReplaceGuestTitle => '要使用你现有的账户吗？';

  @override
  String get authReplaceGuestBody => '这部手机上的夜晚会保留。之后将改用该账户自己的设置。';

  @override
  String get authReplaceGuestConfirm => '使用现有账户';

  @override
  String get authVerifyEmailTitle => '请查收邮件';

  @override
  String get authVerifyEmailBody => '轻点我们发给你的链接，完成账户创建。确认后我们会立即继续。';

  @override
  String get authSentTo => '已发送至';

  @override
  String get authWaitingForVerification => '正在等待确认…';

  @override
  String get authResendEmail => '重新发送邮件';

  @override
  String authResendIn(String seconds) {
    return '$seconds 秒后可重新发送';
  }

  @override
  String get authEmailSent => '邮件已发送';

  @override
  String get authUseAnotherAccount => '使用其他邮箱';

  @override
  String get authChangeEmailTitle => '更改邮箱';

  @override
  String get authChangeEmailBody => '我们会发送新的链接。你的数据仍保留在这个账户中。';

  @override
  String get authNewEmail => '新邮箱';

  @override
  String get authSendLink => '发送链接';

  @override
  String get authSignOutInstead => '改为退出登录';

  @override
  String get authVerificationFailed => '出了点问题，请再试一次。';

  @override
  String get authTooManyEmails => '请等一分钟再发送下一封邮件。';

  @override
  String get authErrorWrongCredentials => '邮箱或密码不正确';

  @override
  String get authErrorEmailInUse => '这个邮箱已被注册';

  @override
  String get authErrorWeakPassword => '密码强度太弱';

  @override
  String get authErrorInvalidEmail => '邮箱地址无效';

  @override
  String get authErrorRecentLogin => '请重新登录以继续';

  @override
  String get authErrorSignIn => '无法登录，请再试一次';

  @override
  String get authErrorGeneric => '出了点问题，请再试一次';

  @override
  String get authSignInWithApple => '通过 Apple 登录';

  @override
  String get authEmailHint => 'you@example.com';

  @override
  String get authPasswordHint => '至少 6 个字符';

  @override
  String get authOrWithEmail => '或使用邮箱';

  @override
  String get backupNotYet => '尚未备份';

  @override
  String get backupJustNow => '已备份 · 刚刚';

  @override
  String backupMinutesAgo(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '已备份 · $minutes 分钟前',
    );
    return '$_temp0';
  }

  @override
  String backupHoursAgo(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '已备份 · $hours 小时前',
    );
    return '$_temp0';
  }

  @override
  String get backupYesterday => '已备份 · 昨天';

  @override
  String backupDaysAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '已备份 · $days 天前',
    );
    return '$_temp0';
  }

  @override
  String get backupExport => '导出我的夜晚';

  @override
  String get backupExportInfo => '每晚的摘要，CSV 和 JSON 格式';

  @override
  String get backupDeleteAll => '删除所有夜晚';

  @override
  String get backupDeleteAllTitle => '要删除所有夜晚吗？';

  @override
  String get backupDeleteAllMessage =>
      '每一晚、每段片段和记录都会从这部手机和我们的服务器上删除。你的账户和设置会保留。';

  @override
  String get backupDeleteAllFailed => '无法删除所有夜晚，请再试一次。';

  @override
  String get backupExportFailed => '无法导出你的夜晚，请再试一次。';

  @override
  String get backupDeletedAll => '已删除所有夜晚';

  @override
  String get captureNotificationChannel => '夜晚';

  @override
  String get captureNotificationTitle => '正在记录你的夜晚';

  @override
  String get captureMicrophoneOff => '麦克风已关闭。';

  @override
  String get captureMicrophoneOffMessage => '没有麦克风就无法测量夜晚。';

  @override
  String get captureAllowMicrophone => '允许使用麦克风';

  @override
  String get commonCancel => '取消';

  @override
  String get commonRetry => '重试';

  @override
  String get coreStageAwake => '清醒';

  @override
  String get coreStageRem => '快速眼动';

  @override
  String get coreStageLight => '浅睡';

  @override
  String get coreStageDeep => '深睡';

  @override
  String coreStageDuration(String stage, String duration) {
    return '$stage $duration';
  }

  @override
  String coreStagesLabel(String summary) {
    return '睡眠阶段：$summary';
  }

  @override
  String coreStageShare(String stage, String percent, String duration) {
    return '$stage $percent，$duration';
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
  String get coreSoundSnoring => '打鼾';

  @override
  String get coreSoundCough => '咳嗽';

  @override
  String get coreSoundTalking => '梦话';

  @override
  String get coreSoundNoise => '声响';

  @override
  String coreSoundHeard(String sound) {
    return '$sound，有听到';
  }

  @override
  String get coreBed => '就寝';

  @override
  String get coreWake => '起床';

  @override
  String coreNightTime(String name, String time) {
    return '$name $time';
  }

  @override
  String coreNightTimeNote(String name, String time, String note) {
    return '$name $time，$note';
  }

  @override
  String get coreHoldLabel => '按住以结束夜晚';

  @override
  String get coreHoldHint => '按住以结束';

  @override
  String get coreHoldDone => '早上好';

  @override
  String get coreHoldKeep => '继续按住…';

  @override
  String get coreClipDelete => '删除';

  @override
  String coreClipPlayed(String position, String length) {
    return '已播放 $position／$length';
  }

  @override
  String get coreClipPrevious => '上一段片段';

  @override
  String get coreClipNext => '下一段片段';

  @override
  String get corePause => '暂停';

  @override
  String get corePlay => '播放';

  @override
  String get coreClose => '关闭';

  @override
  String get coreBack => '返回';

  @override
  String get coreSettings => '设置';

  @override
  String get coreTurnOn => '打开';

  @override
  String get corePlacementLabel => '手机屏幕朝下，放在枕头旁的床垫上';

  @override
  String get coreTabTonight => '今晚';

  @override
  String get coreTabJournal => '日志';

  @override
  String get coreTabInsights => '洞察';

  @override
  String get coreTabSounds => '声音';

  @override
  String get coreScoreNone => '没有分数。';

  @override
  String coreScoreNoneReason(String reason) {
    return '没有分数。$reason';
  }

  @override
  String coreScore(int score) {
    return '分数 $score';
  }

  @override
  String coreScoreWord(int score, String word) {
    return '分数 $score，$word';
  }

  @override
  String get coreSounds => '声音';

  @override
  String get coreSoundsNone => '声音：无';

  @override
  String coreSoundsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '声音：整晚 $count 次',
    );
    return '$_temp0';
  }

  @override
  String get corePlayMusic => '播放音乐';

  @override
  String get coreMuteMusic => '音乐静音';

  @override
  String coreProgressSteps(int done, int steps) {
    return '第 $done 步，共 $steps 步';
  }

  @override
  String get coreMetricNoValue => '没有数值';

  @override
  String get coreMetricBetter => '变好';

  @override
  String get coreMetricWorse => '变差';

  @override
  String get coreHours => '小时';

  @override
  String get coreMinutes => '分钟';

  @override
  String get coreHoursUnit => '小时';

  @override
  String get coreMinutesUnit => '分';

  @override
  String get coreAmPm => '上午或下午';

  @override
  String get coreMoodAwful => '很糟';

  @override
  String get coreMoodPoor => '不太好';

  @override
  String get coreMoodOkay => '还行';

  @override
  String get coreMoodGood => '不错';

  @override
  String get coreMoodGreat => '很棒';

  @override
  String get coreMoodLabel => '你感觉如何';

  @override
  String coreTimeRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get coreDeleteNightTitle => '要删除这一晚吗？';

  @override
  String coreDeleteNightMessage(String day, String times) {
    return '$day，$times。删除后无法恢复。';
  }

  @override
  String get coreDeleteNight => '删除夜晚';

  @override
  String get coreKeepIt => '保留';

  @override
  String coreSunsetAt(String time) {
    return '日落 $time';
  }

  @override
  String coreSunriseAt(String time) {
    return '日出 $time';
  }

  @override
  String coreBpm(int bpm) {
    return '$bpm 次/分';
  }

  @override
  String get coreSunset => '日落';

  @override
  String get coreSunrise => '日出';

  @override
  String coreSunsetTime(String time) {
    return '日落 $time';
  }

  @override
  String coreSunriseTime(String time) {
    return '日出 $time';
  }

  @override
  String get corePuffIdle => 'Puff，闲着';

  @override
  String get corePuffSleepy => 'Puff，困了';

  @override
  String get corePuffAsleep => 'Puff，睡着了';

  @override
  String get corePuffWaking => 'Puff，正在醒来';

  @override
  String get corePuffHappy => 'Puff，很开心';

  @override
  String get corePuffConcerned => 'Puff，有点担心';

  @override
  String get corePuffCelebrating => 'Puff，正在庆祝';

  @override
  String get coreSleepWaveWaves => '睡眠像波浪，大约每 90 分钟一个周期。';

  @override
  String get coreSleepWaveLightDeep => '先浅，再深，然后又变浅。';

  @override
  String get coreSleepWaveHeavy => '从深睡中醒来，才会觉得昏沉。';

  @override
  String coreSleepWaveWakeUpBy(String time) {
    return '你会在 $time 前醒来，夜晚继续流淌。';
  }

  @override
  String coreSleepWaveValley(String time) {
    return '普通闹钟在 $time 响起，可能正落在深深的谷底。';
  }

  @override
  String coreSleepWaveWaits(String time) {
    return '从 $time 起，它会等待你睡得最浅的时刻。';
  }

  @override
  String get coreSleepWaveEarly => '在浅睡时稍早醒来：换来更好的早晨，而不是少睡。';

  @override
  String get coreSleepWaveWhatIf => '如果';

  @override
  String coreSleepWavePlain(String time) {
    return '$time 的普通闹钟：昏昏沉沉';
  }

  @override
  String get coreSleepWavePlainAlarm => '普通闹钟';

  @override
  String coreSleepWaveWakeBy(String time) {
    return '$time 前起床';
  }

  @override
  String get coreSleepWaveLight => '浅';

  @override
  String get coreSleepWaveDeep => '深';

  @override
  String get coreSleepWaveCycle => '约 90 分钟';

  @override
  String get coreTourPhoneRests => '你的手机放在枕头旁的床垫上。';

  @override
  String get coreTourFeelsBreathing => '它能感知你平稳的呼吸和细微的动作。';

  @override
  String get coreTourBecomeStages => '这些会变成你的睡眠阶段：浅睡、深睡、清醒。';

  @override
  String get coreTourMicrophone => '麦克风也会聆听夜晚。';

  @override
  String get coreTourSoundsKinds => '打鼾、咳嗽、梦里的几句话。';

  @override
  String get coreTourEachLands => '每一个都会落在你夜晚中的那个时刻。';

  @override
  String get coreTourBreathing => '呼吸、动作';

  @override
  String get coreTourStages => '阶段';

  @override
  String get coreTapToSkip => '轻点即可跳过';

  @override
  String get coreTourNightTitle => '星期五晚上';

  @override
  String get coreTourScoreWord => '不错';

  @override
  String get coreTourSource => '手机 · 阶段为估计值';

  @override
  String get coreTourHowWeMeasure => '我们如何测量';

  @override
  String coreTourInBed(String duration) {
    return '在床上 $duration';
  }

  @override
  String coreClips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 段片段',
    );
    return '$_temp0';
  }

  @override
  String get coreTourTimeAsleep => '睡眠时长';

  @override
  String get coreTourFellAsleepIn => '入睡用时';

  @override
  String get coreTourEfficiency => '睡眠效率';

  @override
  String get coreTourWokeUp => '醒来';

  @override
  String coreTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 次',
    );
    return '$_temp0';
  }

  @override
  String get coreSkip => '跳过';

  @override
  String get coreAllSounds => '所有声音';

  @override
  String get coreOrbCloseLevel => '关闭音量调节';

  @override
  String get coreOrbSetLevel => '调节音量';

  @override
  String coreOrbDownloading(String name) {
    return '$name，正在下载';
  }

  @override
  String coreOrbInMix(String name) {
    return '$name，在你的混音中';
  }

  @override
  String coreOrbNotInMix(String name) {
    return '$name，不在你的混音中';
  }

  @override
  String coreOrbVolume(String name) {
    return '$name音量';
  }

  @override
  String get coreHowOften => '频率';

  @override
  String coreHowOftenOf(int n, int count) {
    return '频率，第 $n 级，共 $count 级';
  }

  @override
  String get feedbackTitle => '帮助与反馈';

  @override
  String get feedbackMessage => '消息';

  @override
  String get feedbackMessageHint => '告诉我们发生了什么，或你希望有什么…';

  @override
  String get feedbackEmail => '用于回复的邮箱';

  @override
  String get feedbackNote => '我们会附上你的 App 版本、设备和账户 ID，以便更快地帮助你。';

  @override
  String get feedbackSend => '发送';

  @override
  String get feedbackSent => '谢谢！你的消息已发出。';

  @override
  String get feedbackFailed => '无法发送你的消息，请再试一次。';

  @override
  String get feedbackOffline => '没有网络连接';

  @override
  String get feedbackEmptyMessage => '请先写下消息';

  @override
  String get feedbackBadEmail => '请输入有效的邮箱地址，或留空';

  @override
  String get feedbackEmailHint => 'you@example.com';

  @override
  String formatMinutes(int minutes) {
    return '$minutes 分钟';
  }

  @override
  String formatHours(int hours) {
    return '$hours 小时';
  }

  @override
  String formatHoursMinutes(int hours, int minutes) {
    return '$hours 小时 $minutes 分钟';
  }

  @override
  String get gateUpdateRequiredTitle => '该更新了';

  @override
  String get gateUpdateRequiredMessage =>
      '这个版本的 GoodNight 已不再受支持。请更新以继续记录你的夜晚。';

  @override
  String get gateUpdate => '更新';

  @override
  String get gateMaintenanceTitle => '维护中';

  @override
  String get gateMaintenanceMessage => '我们正在进行一些改进，请稍后再试。';

  @override
  String get gateTryAgain => '再试一次';

  @override
  String get gateChecking => '正在检查';

  @override
  String get gateUpdateAvailableTitle => '新版本已推出';

  @override
  String get gateUpdateAvailableMessage => '更新 GoodNight，获取最新的修复和改进。';

  @override
  String get gateLater => '稍后';

  @override
  String get hapticsNotSaved => '无法保存触感反馈设置。';

  @override
  String get hapticsTitle => '触感反馈';

  @override
  String get hapticsSubtitle => '在关键时刻轻轻振动';

  @override
  String healthNotReached(String source) {
    return '无法连接到 $source。';
  }

  @override
  String get healthRowSubtitle => '来自手表的夜晚';

  @override
  String get healthNotInstalled => '未安装';

  @override
  String get healthOff => '关闭';

  @override
  String get healthNoData => '暂无数据';

  @override
  String get healthReading => '正在读取';

  @override
  String get healthOpenHealthApp => '打开“健康”App';

  @override
  String get healthOpenHealthConnect => '打开 Health Connect';

  @override
  String get healthReadsSleep => '睡眠及睡眠阶段';

  @override
  String get healthReadsHeart => '心率和心率变异性';

  @override
  String get healthReadsBreathing => '呼吸频率和血氧';

  @override
  String get healthReadsTemperature => '手腕温度';

  @override
  String get healthReadsActivity => '步数和体能训练';

  @override
  String get healthOnlyReadsHealth => 'GoodNight 只读取，绝不会写入“健康”。';

  @override
  String get healthOnlyReadsHealthConnect =>
      'GoodNight 只读取，绝不会写入 Health Connect。';

  @override
  String get healthConnectNotInstalled => '这部手机上还没有 Health Connect。';

  @override
  String get healthGetHealthConnect => '获取 Health Connect';

  @override
  String get healthNothingFromHealth => '还没有从“健康”收到任何数据。';

  @override
  String get healthNothingFromHealthConnect => '还没有从 Health Connect 收到任何数据。';

  @override
  String get healthNoDataIos =>
      'iOS 不会告诉 App 你允许了哪些项目。如果你允许了睡眠，手表记录的下一晚会在早上出现在这里。如果什么都没收到，请在“健康”App 中为 GoodNight 打开权限。';

  @override
  String get healthNoDataAndroid =>
      '如果你的手表 App 会将睡眠写入 Health Connect，下一晚会在早上出现在这里。';

  @override
  String get healthOffMessage => '手表记录的夜晚每天早上会连同睡眠阶段一起传来，还有：';

  @override
  String healthConnect(String source) {
    return '连接 $source';
  }

  @override
  String get healthIosAsksNext => '接下来 iOS 会询问你。';

  @override
  String get healthHealthConnectAsksNext => '接下来 Health Connect 会询问你。';

  @override
  String healthLastNight(String source) {
    return '昨晚的数据来自 $source。';
  }

  @override
  String healthLastNightReadAt(String source, String time) {
    return '昨晚的数据来自 $source，于 $time 读取。';
  }

  @override
  String get insightsTitle => '洞察';

  @override
  String get insightsFailedTitle => '无法打开你的夜晚';

  @override
  String get insightsFailedMessage => '这部手机上出了点问题。';

  @override
  String get insightsTryAgain => '再试一次';

  @override
  String get insightsWeek => '周';

  @override
  String get insightsMonth => '月';

  @override
  String get insightsPreviousWeek => '上一周';

  @override
  String get insightsPreviousMonth => '上个月';

  @override
  String get insightsNextWeek => '下一周';

  @override
  String get insightsNextMonth => '下个月';

  @override
  String insightsPeriodSameMonth(int firstDay, String last) {
    return '$firstDay日 – $last';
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
    return '$firstYear年$first – $lastYear年$last';
  }

  @override
  String insightsNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 晚',
    );
    return '$_temp0';
  }

  @override
  String insightsPeriodNightsAgainst(int count, String period) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 晚',
    );
    return '$_temp0 · 对比 $period';
  }

  @override
  String insightsNightsToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '还差 $count 晚',
    );
    return '$_temp0';
  }

  @override
  String insightsFewNightsWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '本周只有 $count 晚',
      zero: '本周没有夜晚',
    );
    return '$_temp0';
  }

  @override
  String insightsFewNightsMonth(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '本月只有 $count 晚',
      zero: '本月没有夜晚',
    );
    return '$_temp0';
  }

  @override
  String get insightsFirstWeekMessage => '积累三晚后，你的第一周就会显示在这里。';

  @override
  String get insightsFirstMonthMessage => '积累三晚后，你的第一个月就会显示在这里。';

  @override
  String get insightsWeekNeedsNights => '一周需要三晚才会显示。';

  @override
  String get insightsMonthNeedsNights => '一个月需要三晚才会显示。';

  @override
  String get insightsScore => '分数';

  @override
  String get insightsAverage => '平均';

  @override
  String get insightsTimeAsleep => '睡眠时长';

  @override
  String get insightsScoreSemantic => '每晚分数';

  @override
  String insightsScoreSemanticAverage(int average) {
    return '每晚分数，平均 $average';
  }

  @override
  String get insightsTimeAsleepSemantic => '每晚睡眠时长与你的目标对比';

  @override
  String get insightsScoreSameWeek => '与上一周相同';

  @override
  String get insightsScoreSameMonth => '与上个月相同';

  @override
  String insightsScoreChangeWeek(String change) {
    return '较上一周 $change';
  }

  @override
  String insightsScoreChangeMonth(String change) {
    return '较上个月 $change';
  }

  @override
  String get insightsGoalExact => '刚好达到目标';

  @override
  String insightsGoalUnder(String distance, String goal) {
    return '比 $goal 目标少 $distance';
  }

  @override
  String insightsGoalOver(String distance, String goal) {
    return '比 $goal 目标多 $distance';
  }

  @override
  String insightsGoalReached(int reached, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 晚',
    );
    return '$_temp0中有 $reached 晚达成目标。';
  }

  @override
  String get insightsBedAndWake => '就寝与起床';

  @override
  String insightsTargets(String bed, String wake) {
    return '目标 $bed – $wake';
  }

  @override
  String insightsClockRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get insightsOnAverage => '平均';

  @override
  String insightsBedWakeSemantic(String bed, String wake) {
    return '每晚就寝与起床时间，平均 $bed 到 $wake';
  }

  @override
  String get insightsSunTitle => '就寝、起床与太阳';

  @override
  String insightsDaylightLength(String length) {
    return '日照 $length';
  }

  @override
  String insightsSunSemantic(String sunset, String sunrise) {
    return '每晚就寝与起床时间对比日照，日落 $sunset，日出 $sunrise';
  }

  @override
  String get insightsAsleep => '睡眠';

  @override
  String get insightsDaylight => '日照';

  @override
  String get insightsWakeAroundSunrise => '你在日出前后醒来。';

  @override
  String insightsWakeBeforeSunrise(String duration) {
    return '你在日出前约 $duration 醒来。';
  }

  @override
  String insightsWakeAfterSunrise(String duration) {
    return '你在日出后约 $duration 醒来。';
  }

  @override
  String insightsDaysAsLong(String day) {
    return '白天和 $day 一样长。';
  }

  @override
  String insightsDaysShorter(String duration, String day) {
    return '白天比 $day 短了 $duration。';
  }

  @override
  String insightsDaysLonger(String duration, String day) {
    return '白天比 $day 长了 $duration。';
  }

  @override
  String insightsDayInYear(String day, int year) {
    return '$year年$day';
  }

  @override
  String get insightsRegularity => '规律性';

  @override
  String get insightsBedSpread => '就寝时间波动';

  @override
  String get insightsWakeSpread => '起床时间波动';

  @override
  String insightsSpreadValue(String duration) {
    return '± $duration';
  }

  @override
  String get insightsSpreadSame => '和之前一样稳定';

  @override
  String insightsSpreadSteadier(String duration) {
    return '波动少了 $duration';
  }

  @override
  String insightsSpreadLessSteady(String duration) {
    return '波动多了 $duration';
  }

  @override
  String get insightsSpreadNote => '平常的一晚，与你的平均时间相差多少。';

  @override
  String get insightsStages => '睡眠阶段';

  @override
  String insightsStagesNote(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 晚',
    );
    return '$_temp0 · 平均一晚';
  }

  @override
  String get insightsSleepDebt => '睡眠负债';

  @override
  String get insightsDebtLastDays => '过去 14 天';

  @override
  String get insightsDebtOverLastDays => '过去 14 天内';

  @override
  String get insightsDebtOverTheseDays => '这 14 天内';

  @override
  String insightsDebtSemanticLastDays(String debt) {
    return '过去 14 天的睡眠负债：$debt';
  }

  @override
  String insightsDebtSemanticPeriod(String period, String debt) {
    return '$period的睡眠负债：$debt';
  }

  @override
  String insightsDebtNote(String goal) {
    return '每晚睡不到 $goal 就会增加负债；睡得更久的夜晚会偿还一些。';
  }

  @override
  String get insightsFactors => '因素';

  @override
  String get insightsLast90Days => '过去 90 天';

  @override
  String get insightsFactorsWaiting => '过去 90 天内，有该因素和没有该因素的夜晚各满 5 晚后，就会显示。';

  @override
  String get insightsFactorsIntro => '有该因素的夜晚，对比没有的夜晚。这不是原因，只是发生过的事。';

  @override
  String get insightsFactorBarsScore => '条形：那些夜晚的分数，对比没有的夜晚。轻点即可查看。';

  @override
  String get insightsFactorBarsTimeAsleep => '条形：那些夜晚的睡眠分钟数，对比没有的夜晚。轻点即可查看。';

  @override
  String get insightsFactorActiveDay => '活跃的一天';

  @override
  String get insightsFactorWorkout => '体能训练';

  @override
  String get insightsFactorLateWorkout => '晚间运动';

  @override
  String get insightsTagCaffeineLate => '晚间咖啡因';

  @override
  String get insightsTagAlcohol => '饮酒';

  @override
  String get insightsTagLateMeal => '吃夜宵';

  @override
  String get insightsTagExercise => '运动';

  @override
  String get insightsTagStress => '压力';

  @override
  String get insightsTagScreenInBed => '睡前刷手机';

  @override
  String get insightsTagNap => '午睡';

  @override
  String get insightsTagUnwell => '身体不适';

  @override
  String get insightsTagInSentenceCaffeineLate => '晚间咖啡因';

  @override
  String get insightsTagInSentenceAlcohol => '饮酒';

  @override
  String get insightsTagInSentenceLateMeal => '吃夜宵';

  @override
  String get insightsTagInSentenceExercise => '运动';

  @override
  String get insightsTagInSentenceStress => '压力';

  @override
  String get insightsTagInSentenceScreenInBed => '睡前刷手机';

  @override
  String get insightsTagInSentenceNap => '午睡';

  @override
  String get insightsTagInSentenceUnwell => '身体不适';

  @override
  String get insightsNightsWithCaffeineLate => '晚间摄入咖啡因';

  @override
  String get insightsNightsWithAlcohol => '饮酒';

  @override
  String get insightsNightsWithLateMeal => '吃了夜宵';

  @override
  String get insightsNightsWithExercise => '有运动';

  @override
  String get insightsNightsWithStress => '有压力';

  @override
  String get insightsNightsWithScreenInBed => '睡前刷手机';

  @override
  String get insightsNightsAfterNap => '午睡过后';

  @override
  String get insightsNightsWhenUnwell => '身体不适';

  @override
  String get insightsNightsAfterActiveDay => '活跃一天后';

  @override
  String get insightsNightsAfterWorkout => '体能训练后';

  @override
  String get insightsNightsAfterLateWorkout => '晚间运动后';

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
      other: ' $count 晚',
    );
    String _temp1 = intl.Intl.selectLogic(score, {
      'lower': '你的分数低了 $points 分',
      'higher': '你的分数高了 $points 分',
      'other': '你的分数相同',
    });
    String _temp2 = intl.Intl.selectLogic(slept, {
      'less': '睡眠少了 $duration',
      'more': '睡眠多了 $duration',
      'other': '睡眠时长相同',
    });
    return '在$nights的$_temp0，$_temp1，$_temp2。';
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
      other: ' $count 晚',
    );
    String _temp1 = intl.Intl.selectLogic(score, {
      'lower': '你的分数低了 $points 分',
      'higher': '你的分数高了 $points 分',
      'other': '你的分数相同',
    });
    String _temp2 = intl.Intl.selectLogic(slept, {
      'less': '睡眠少了 $duration',
      'more': '睡眠多了 $duration',
      'other': '睡眠时长相同',
    });
    return '来自 $source。在$nights的$_temp0，$_temp1，$_temp2。';
  }

  @override
  String insightsFactorProgressWith(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total 晚',
    );
    return '有：$count/$_temp0';
  }

  @override
  String insightsFactorProgressWithout(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total 晚',
    );
    return '没有：$count/$_temp0';
  }

  @override
  String insightsGatheringOne(String first) {
    return '$first仍在积累夜晚。';
  }

  @override
  String insightsGatheringTwo(String first, String second) {
    return '$first和$second仍在积累夜晚。';
  }

  @override
  String insightsGatheringMore(String first, String second, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: ' $count 个标签',
    );
    return '$first、$second和其他$_temp0仍在积累夜晚。';
  }

  @override
  String get journalTitle => '日志';

  @override
  String get journalAddNight => '添加夜晚';

  @override
  String get journalDeleteFailed => '无法删除这一晚，请再试一次。';

  @override
  String get journalLoadFailedTitle => '无法打开你的夜晚';

  @override
  String get journalLoadFailedMessage => '这部手机上出了点问题。';

  @override
  String get journalTryAgain => '再试一次';

  @override
  String get journalEmptyTitle => '还没有夜晚';

  @override
  String get journalEmptyMessage => '你的夜晚会在这里积累，每天早上一晚。';

  @override
  String journalMonthAverages(int score, String duration) {
    return '平均 $score · $duration';
  }

  @override
  String get journalDelete => '删除';

  @override
  String get journalManual => '手动';

  @override
  String get journalEditNight => '编辑夜晚';

  @override
  String get journalAddNightMessage => '就寝和起床时间可算出部分分数。';

  @override
  String get journalEditNightMessage => '由你添加 · 部分分数';

  @override
  String get journalSave => '保存';

  @override
  String get journalDeleteNight => '删除夜晚';

  @override
  String get journalWakeNotAfterBed => '起床时间必须晚于就寝时间';

  @override
  String journalTooLong(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '一晚最长 $hours 小时',
    );
    return '$_temp0';
  }

  @override
  String get journalInFuture => '这一晚还没结束';

  @override
  String get journalWokeUpOn => '起床日期';

  @override
  String journalDayTaken(String day) {
    return '$day 已经有一晚了';
  }

  @override
  String get journalOpenIt => '打开';

  @override
  String get journalBedTime => '就寝时间';

  @override
  String get journalWakeTime => '起床时间';

  @override
  String journalInBed(String duration) {
    return '在床上 $duration';
  }

  @override
  String get journalSaveFailed => '无法保存这一晚，请再试一次。';

  @override
  String get journalWokeUpOnMessage => '每一晚都归在你起床的那一天。';

  @override
  String get journalDone => '完成';

  @override
  String get journalToday => '今天';

  @override
  String get journalYesterday => '昨天';

  @override
  String get languageTitle => '语言';

  @override
  String get languagePhone => '手机语言';

  @override
  String languagePhoneNow(String language) {
    return '手机语言（$language）';
  }

  @override
  String get languageSaveFailed => '无法保存语言设置。';

  @override
  String get nightTagCaffeineLate => '晚间咖啡因';

  @override
  String get nightTagAlcohol => '饮酒';

  @override
  String get nightTagLateMeal => '吃夜宵';

  @override
  String get nightTagExercise => '运动';

  @override
  String get nightTagStress => '压力';

  @override
  String get nightTagScreenInBed => '睡前刷手机';

  @override
  String get nightTagNap => '午睡';

  @override
  String get nightTagUnwell => '身体不适';

  @override
  String get nightTargetsReadFailed => '无法读取你的睡眠目标。';

  @override
  String get nightTargetsSaveFailed => '无法保存你的睡眠目标。';

  @override
  String get nightSettingsSection => '睡眠';

  @override
  String get nightSleepGoal => '睡眠目标';

  @override
  String get nightWakeUpBy => '起床时间';

  @override
  String nightWakeOutOfRange(String earliest, String latest) {
    return '起床时间必须在 $earliest 到 $latest 之间。';
  }

  @override
  String nightGoalTooLong(String longest) {
    return '睡眠目标最长为 $longest。';
  }

  @override
  String get nightBed => '就寝';

  @override
  String get nightBedSubtitle => '根据你的目标和智能时段计算';

  @override
  String get nightSave => '保存';

  @override
  String nightActivityWakeUpBy(String time) {
    return '$time 前起床';
  }

  @override
  String nightActivitySmartFrom(String time) {
    return '$time 起智能唤醒';
  }

  @override
  String get nightActivitySnoozed => '稍后提醒中';

  @override
  String nightActivityRingsAgainAt(String time) {
    return '$time 再次响起';
  }

  @override
  String get nightActivityGoodMorning => '早上好';

  @override
  String nightActivityWakeUpByRangAt(String wake, String rang) {
    return '$wake 前起床 · $rang 已响';
  }

  @override
  String get nightActivityTapToEnd => '轻点以结束你的夜晚';

  @override
  String nightActivitySnooze(String duration) {
    return '稍后提醒 $duration';
  }

  @override
  String get nightActivityStop => '停止';

  @override
  String get onboardingContinue => '继续';

  @override
  String get onboardingNotNow => '以后再说';

  @override
  String get onboardingTryAgain => '再试一次';

  @override
  String get onboardingSave => '保存';

  @override
  String get onboardingBack => '返回';

  @override
  String get onboardingHaveAccount => '我已经有账户了';

  @override
  String onboardingSystemAsksNext(String system) {
    return '接下来 $system 会询问你。';
  }

  @override
  String get onboardingStoreAppleHealth => '“健康”App';

  @override
  String get onboardingStoreHealthApp => '健康';

  @override
  String get onboardingStoreHealthConnect => 'Health Connect';

  @override
  String get onboardingFinishSignInFailed => '无法完成登录。';

  @override
  String get onboardingWelcomeTitle => '睡眠，温柔地测量';

  @override
  String get onboardingWelcomeBody => 'Puff 会陪你一起认识你的夜晚。回答几个问题，今晚就能开始。';

  @override
  String get onboardingWelcomeStart => '开始';

  @override
  String get onboardingReasonsTitle => '你为什么来这里？';

  @override
  String get onboardingReasonsSubtitle => '选出所有符合的项目，你的计划会据此量身定制。';

  @override
  String get onboardingReasonFallingAsleep => '入睡';

  @override
  String get onboardingReasonSleepingThrough => '一觉睡到天亮';

  @override
  String get onboardingReasonWakingRested => '醒来神清气爽';

  @override
  String get onboardingReasonUnderstandingSleep => '了解我的睡眠';

  @override
  String get onboardingReasonSnoring => '打鼾';

  @override
  String get onboardingFactorsTitle => '什么会影响你的睡眠？';

  @override
  String get onboardingFactorsSubtitle => '选出符合的项目。你的小贴士和 Puff 留意的声音都从这里开始。';

  @override
  String get onboardingFactorStress => '压力';

  @override
  String get onboardingFactorSnoring => '打鼾';

  @override
  String get onboardingFactorLateScreens => '睡前看屏幕';

  @override
  String get onboardingFactorIrregularSchedule => '作息不规律';

  @override
  String get onboardingFactorRacingThoughts => '思绪停不下来';

  @override
  String get onboardingFactorTemperature => '温度';

  @override
  String get onboardingFactorPartner => '伴侣';

  @override
  String get onboardingFactorChildren => '孩子';

  @override
  String get onboardingFactorPet => '宠物';

  @override
  String get onboardingFactorNoise => '噪音';

  @override
  String get onboardingFactorBathroomBreaks => '起夜上厕所';

  @override
  String get onboardingFactorCaffeine => '咖啡因';

  @override
  String get onboardingFactorAlcohol => '酒精';

  @override
  String get onboardingSexTitle => '你的生理性别是？';

  @override
  String get onboardingSexSubtitle => '睡眠在一生中会以不同方式变化。这只用来调整你的洞察。';

  @override
  String get onboardingSexFemale => '女性';

  @override
  String get onboardingSexMale => '男性';

  @override
  String get onboardingSexNotSaid => '不愿透露';

  @override
  String get onboardingAgeTitle => '你多大了？';

  @override
  String get onboardingAgeSubtitle => '你需要的睡眠量会随年龄变化。';

  @override
  String onboardingAgeUnit(int age) {
    String _temp0 = intl.Intl.pluralLogic(age, locale: localeName, other: '岁');
    return '$_temp0';
  }

  @override
  String get onboardingAgeNotSaid => '不愿透露';

  @override
  String get onboardingConsentTitle => '你的睡眠数据';

  @override
  String get onboardingConsentProcessTitle => '我们处理的内容';

  @override
  String onboardingConsentProcessBody(String store) {
    return '你夜里的动作和房间里的声音、你的回答，以及在你允许时来自 $store 的数据。';
  }

  @override
  String get onboardingConsentWhereTitle => '数据去向';

  @override
  String get onboardingConsentWhereBody =>
      '每一晚都会备份到你的账户，并帮助训练 GoodNight 的睡眠模型。即使关闭“保存片段”，夜间声响的简短录音仍会发送用于训练。训练还会用到技术记录，例如 App 何时开着或播放声音、来电等中断，以及手机音量。';

  @override
  String get onboardingConsentAnalyticsTitle => '使用情况和崩溃报告已开启';

  @override
  String onboardingConsentAnalyticsBody(String store) {
    return '关联的是随机 ID，而不是你的名字。同意后也会加入手机测量的夜晚结果及每晚的来源，但绝不包含来自 $store 的数值或录音。你可以在“设置”中关闭。';
  }

  @override
  String get onboardingConsentAgree => '同意并继续';

  @override
  String get onboardingConsentPolicy => '阅读隐私政策';

  @override
  String get onboardingConsentReadOn => '继续阅读';

  @override
  String get onboardingConsentNotReady => '还没准备好？在你同意之前，你的回答只会留在这部手机上。';

  @override
  String get onboardingConsentFailed => '无法保存你的同意，请再试一次。';

  @override
  String get onboardingHealthPastTitle => '你过去的夜晚';

  @override
  String onboardingHealthPastBody(String store) {
    return 'GoodNight 会读取“$store”中已有的夜晚，让你的计划从这里开始。';
  }

  @override
  String get onboardingHealthStagesTitle => '来自手表的睡眠阶段';

  @override
  String get onboardingHealthStagesBodyApple =>
      '戴着 Apple Watch 睡觉，它的睡眠阶段和心率也会一起加入。';

  @override
  String get onboardingHealthStagesBodyAndroid => '戴着手表或手环睡觉，它的睡眠阶段和心率也会一起加入。';

  @override
  String get onboardingHealthReadOnlyTitle => '仅读取';

  @override
  String get onboardingHealthReadOnlyBody => '没有手表？GoodNight 一样能用。';

  @override
  String onboardingHealthAllow(String store) {
    return '允许访问 $store';
  }

  @override
  String get onboardingSleepSoFarTitle => '你目前的睡眠';

  @override
  String onboardingSleepSoFarSubtitle(String store) {
    return '来自 $store。轻点时间即可更改。';
  }

  @override
  String get onboardingSleepSoFarConfirm => '看起来没错';

  @override
  String get onboardingUsualSleepTitle => '你通常几点睡？';

  @override
  String get onboardingUsualSleepSubtitle => '你随时都可以更改。';

  @override
  String onboardingNoHistory(String store) {
    return '$store 中还没有睡眠记录，先从你平常的时间开始吧。';
  }

  @override
  String get onboardingBedTime => '就寝时间';

  @override
  String get onboardingWakeTime => '起床时间';

  @override
  String onboardingGoalLine(String goal) {
    return '睡眠 $goal · 你的目标';
  }

  @override
  String get onboardingGoalNote => '你可以在“设置”中更改。';

  @override
  String onboardingHealthNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '你最近 $count 晚',
      one: '你的昨晚',
    );
    return '$_temp0';
  }

  @override
  String onboardingHealthSource(String store, String source) {
    return '$store · $source';
  }

  @override
  String get onboardingInBedOnAverage => '平均在床上';

  @override
  String get onboardingUsualBedTime => '平常就寝时间';

  @override
  String get onboardingUsualWakeTime => '平常起床时间';

  @override
  String onboardingChartNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '最近 $count 晚',
      one: '昨晚',
    );
    return '$_temp0';
  }

  @override
  String onboardingChartSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '最近 $count 晚的就寝与起床时间',
      one: '昨晚的就寝与起床时间',
    );
    return '$_temp0';
  }

  @override
  String onboardingHealthSays(String time) {
    return '“健康”显示 $time。选择你觉得准确的时间。';
  }

  @override
  String onboardingTimeSemantics(String label, String time) {
    return '$label，$time';
  }

  @override
  String get onboardingWatchTitle => '你睡觉时会戴手表吗？';

  @override
  String onboardingWatchSubtitle(String store) {
    return 'GoodNight 会从 $store 读取。';
  }

  @override
  String get onboardingWatchPhoneOnly => '不会，只用手机';

  @override
  String get onboardingWatchApple => 'Apple Watch';

  @override
  String get onboardingWatchOther => '其他手表或手环';

  @override
  String get onboardingWatchAny => '手表或手环';

  @override
  String get onboardingWatchNote => '有手表时，睡眠阶段来自手表，声音来自手机。';

  @override
  String get onboardingTourMorningTitle => '每天早上，快速回放';

  @override
  String get onboardingTourMorningBody => '你的夜晚会在几秒内回放一遍，然后显示报告。';

  @override
  String get onboardingListeningFailed => '无法聆听你的房间。';

  @override
  String get onboardingListeningTitle => '来听听你的房间';

  @override
  String get onboardingListeningTryIt => '现在试试：说点什么或拍拍手，看音量升起来。';

  @override
  String get onboardingListeningAllow => '允许使用麦克风';

  @override
  String get onboardingListeningRefusedTitle => 'Puff 听不到你的房间';

  @override
  String get onboardingListeningRefusedBody =>
      '没有麦克风，手机就听不到你的夜晚。你之后可以在“设置”中允许。';

  @override
  String get onboardingListeningPrompt => '咳一声、说说话，或发出一点声音。';

  @override
  String get onboardingRoomLevelUnknown => '室内音量未知';

  @override
  String onboardingRoomLevel(int level) {
    String _temp0 = intl.Intl.pluralLogic(
      level,
      locale: localeName,
      other: '室内音量 $level 分贝',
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
  String get onboardingOpenSettings => '打开设置';

  @override
  String onboardingRoomRests(int level) {
    return '你的房间平时为 $level dB';
  }

  @override
  String get onboardingRoomRestsNote => '夜里，Puff 会记下高于这个音量的声音。';

  @override
  String get onboardingAlarmSaveFailed => '无法保存你的闹钟。';

  @override
  String get onboardingWakeUpBy => '起床时间';

  @override
  String onboardingWakeUpBySemantics(String time) {
    return '$time 前起床';
  }

  @override
  String get onboardingWindowOff => '关闭';

  @override
  String onboardingAlarmAtWake(String wake) {
    return '在 $wake 响起，即使你正处于深睡。';
  }

  @override
  String onboardingAlarmBetween(String from, String wake) {
    return '在 $from 到 $wake 之间，于你睡得最浅的时刻响起。';
  }

  @override
  String onboardingBedStays(String bed, String goal) {
    return '就寝时间保持在 $bed，让你睡满 $goal。';
  }

  @override
  String onboardingBedMoves(String bed, String goal) {
    return '就寝时间改为 $bed，让你仍能睡满 $goal。';
  }

  @override
  String onboardingNeverAfter(String wake) {
    return '绝不晚于 $wake。';
  }

  @override
  String get onboardingSetAlarm => '设置闹钟';

  @override
  String get onboardingWakeSheetMessage => '智能唤醒可能会提早响起，但绝不会推迟。';

  @override
  String onboardingWakeOutOfRange(String earliest, String latest) {
    return '起床时间必须在 $earliest 到 $latest 之间。';
  }

  @override
  String onboardingBedOutOfRange(String earliest, String latest) {
    return '就寝时间必须在 $earliest 到 $latest 之间。';
  }

  @override
  String get onboardingFirstMixTitle => '这就是刚才播放的声音。';

  @override
  String get onboardingFirstMixBody =>
      '打造你的专属混音：把声音拖进或拖出，轻点调节音量。你会立刻听到，并保存为你的第一个混音。';

  @override
  String get onboardingNudgeOff => '睡前提醒已关闭';

  @override
  String get onboardingNudgeTitle => '睡前轻声提醒';

  @override
  String onboardingNudgeNoteTitle(String time) {
    return '在 $time 轻声提醒你';
  }

  @override
  String onboardingNudgeLeadHalfHour(String bed) {
    return '在 $bed 就寝前半小时。';
  }

  @override
  String onboardingNudgeLeadHour(String bed) {
    return '在 $bed 就寝前一小时。';
  }

  @override
  String onboardingNudgeLeadMinutes(int minutes, String bed) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '在 $bed 就寝前 $minutes 分钟。',
    );
    return '$_temp0';
  }

  @override
  String get onboardingNudgeOnlyTitle => '只有这一条';

  @override
  String get onboardingNudgeOnlyBody => '没有新闻，没有优惠，只有你设置的提醒。';

  @override
  String get onboardingNudgeChangeTitle => '由你决定';

  @override
  String get onboardingNudgeChangeBody => '随时可在“设置”中调整或关闭。';

  @override
  String get onboardingNudgeAllow => '允许通知';

  @override
  String get onboardingNudgeDeclined => '暂时不提醒。随时可在“设置 › 通知”中打开。';

  @override
  String get onboardingNudgeOffTitle => '通知已关闭';

  @override
  String onboardingNudgeOffBody(String system, String time) {
    return '你在设置闹钟时关闭了通知。到 $system 的“设置”中打开，提醒就会在 $time 出现。';
  }

  @override
  String get onboardingNudgeTurnOn => '打开';

  @override
  String get onboardingLocationRealTitle => '真实的天空';

  @override
  String get onboardingLocationRealBody => '今晚的景色随你那里的日落而暗下，随日出而醒来。';

  @override
  String get onboardingLocationMorningTitle => '晨光';

  @override
  String get onboardingLocationMorningBody => '每天早上告诉你太阳何时升起，让你早点晒到阳光。';

  @override
  String get onboardingLocationSeasonsTitle => '你的季节';

  @override
  String get onboardingLocationSeasonsBody => '“洞察”会把白天的长度放在你的睡眠旁边。';

  @override
  String get onboardingLocationFromZone => '根据你的时区';

  @override
  String get onboardingLocationTitle => '属于你的天空';

  @override
  String get onboardingLocationAllow => '允许访问位置';

  @override
  String onboardingLocationPrivacy(String system) {
    return '只用大致位置，而且只保留在这部手机上。接下来 $system 会询问你。';
  }

  @override
  String get onboardingLocationRefused => '这样也可以。之后可在“设置 › 日出日落”中使用你的位置。';

  @override
  String onboardingLocationRefusedCity(String city) {
    return '这样也可以。日出和日落会根据你的时区（$city）推算。之后可在“设置 › 日出日落”中使用你的位置。';
  }

  @override
  String onboardingLocationSkyLabel(String month, String dayLength) {
    return '$month · $dayLength';
  }

  @override
  String get onboardingBuildingTitle => '正在制定你的计划';

  @override
  String get onboardingBuildingBody => '根据你的回答，一步一步来。';

  @override
  String get onboardingSeeMyPlan => '查看我的计划';

  @override
  String onboardingPlanTargets(String wake, String goal) {
    return '$wake 起床，睡眠 $goal';
  }

  @override
  String onboardingPlanTargetsResult(String bed, String lightsOut) {
    return '$bed 上床，$lightsOut 前熄灯';
  }

  @override
  String onboardingPlanConcernsTwo(String first, String second) {
    return '$first、$second';
  }

  @override
  String onboardingPlanConcernsThree(
    String first,
    String second,
    String third,
  ) {
    return '$first、$second、$third';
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
      other: ' $count 项',
    );
    return '$first、$second、$third和其他$_temp0';
  }

  @override
  String onboardingPlanConcernsResult(int count, String countWord) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '你的报告会留意全部$countWord项',
      two: '你的报告会留意这两项',
      one: '你的报告会留意它',
    );
    return '$_temp0';
  }

  @override
  String onboardingPlanCountWord(String count) {
    String _temp0 = intl.Intl.selectLogic(count, {
      '3': '三',
      '4': '四',
      '5': '五',
      '6': '六',
      '7': '七',
      '8': '八',
      '9': '九',
      '10': '十',
      'other': ' $count ',
    });
    return '$_temp0';
  }

  @override
  String onboardingPlanRoomResult(int level) {
    return 'Puff 会记下高于 $level dB 的声音';
  }

  @override
  String onboardingPlanWatch(int count, String source) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$source，最近 $count 晚',
      one: '$source，昨晚',
    );
    return '$_temp0';
  }

  @override
  String onboardingPlanWatchAverage(String asleep) {
    return '平均 $asleep';
  }

  @override
  String onboardingPlanWatchAverageGain(String asleep, String gain) {
    return '平均 $asleep · 还差 $gain';
  }

  @override
  String onboardingPlanSunrise(String time) {
    return '你所在地的日出 $time';
  }

  @override
  String onboardingPlanSmartWindow(String from, String wake) {
    return '智能时段 $from – $wake';
  }

  @override
  String onboardingPlanWakeAt(String wake) {
    return '$wake 起床';
  }

  @override
  String get onboardingConcernFallingAsleep => '入睡';

  @override
  String get onboardingConcernWakingAtNight => '半夜醒来';

  @override
  String get onboardingConcernWakingTired => '醒来仍疲倦';

  @override
  String get onboardingConcernSnoring => '打鼾';

  @override
  String get onboardingConcernUnderstandingSleep => '了解你的睡眠';

  @override
  String get onboardingConcernStress => '压力';

  @override
  String get onboardingConcernLateScreens => '睡前看屏幕';

  @override
  String get onboardingConcernIrregularSchedule => '作息不规律';

  @override
  String get onboardingConcernRacingThoughts => '思绪停不下来';

  @override
  String get onboardingConcernTemperature => '房间温度';

  @override
  String get onboardingConcernPartner => '伴侣';

  @override
  String get onboardingConcernChildren => '孩子';

  @override
  String get onboardingConcernPet => '宠物';

  @override
  String get onboardingConcernNoise => '噪音';

  @override
  String get onboardingConcernBathroomBreaks => '起夜上厕所';

  @override
  String get onboardingConcernCaffeine => '晚间咖啡因';

  @override
  String get onboardingConcernAlcohol => '酒精';

  @override
  String get onboardingSummaryChapter => '第 3 章 · 你的计划';

  @override
  String get onboardingSummaryTitle => '你的计划';

  @override
  String onboardingSummaryReminder(String time) {
    return '$time 就寝提醒';
  }

  @override
  String get onboardingStagesApple => '睡眠阶段来自你的 Apple Watch';

  @override
  String get onboardingStagesWatch => '睡眠阶段来自你的手表';

  @override
  String get onboardingSoundsPhone => '声音来自手机';

  @override
  String get onboardingMovementPhone => '动作来自床垫上的手机';

  @override
  String get onboardingJournalNights => '你在日志中添加的夜晚';

  @override
  String get onboardingJournalMicOff => '麦克风已关闭，所以手机不会测量';

  @override
  String get onboardingEveryNight => '每晚';

  @override
  String onboardingGoalPerNight(String goal) {
    return '每晚 $goal';
  }

  @override
  String onboardingSmartFrom(String time) {
    return '$time 起智能唤醒';
  }

  @override
  String get onboardingSignInFailed => '无法登录。';

  @override
  String get onboardingSignInTitle => '保留你的夜晚';

  @override
  String get onboardingSignInBody => '你的夜晚和订阅都会跟着账户走，无论是这部手机还是下一部。';

  @override
  String get onboardingSignInApple => '通过 Apple 登录';

  @override
  String get onboardingSignInGoogle => '通过 Google 继续';

  @override
  String get onboardingSignInEmail => '使用邮箱继续';

  @override
  String get onboardingSoundsGathering => '正在准备夜晚的声音';

  @override
  String get onboardingSoundsOfflineTitle => '声音需要网络连接';

  @override
  String get onboardingSoundsFailedTitle => '无法加载声音';

  @override
  String get onboardingSoundsOfflineBody => 'GoodNight 只需下载一次夜晚的声音，之后就能离线播放。';

  @override
  String get onboardingSoundsFailedBody => 'GoodNight 稍后会自动再试一次。';

  @override
  String onboardingTrialTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '前 $count 晚免费',
      one: '第一晚免费',
    );
    return '$_temp0';
  }

  @override
  String get onboardingTrialTonight => '今晚';

  @override
  String onboardingTrialNight(int night) {
    return '第 $night 晚';
  }

  @override
  String get onboardingTrialOpensTitle => '今晚：全部功能开放';

  @override
  String get onboardingTrialOpensLine => '今天无需支付任何费用。';

  @override
  String onboardingTrialReminderTitle(int night) {
    return '第 $night 晚：我们会提醒你';
  }

  @override
  String get onboardingTrialReminderLine => '结束前两天通知你。';

  @override
  String get onboardingTrialCheckDate => '请在“设置”中查看日期。';

  @override
  String onboardingTrialPlanTitle(int night) {
    return '第 $night 晚之后：方案开始';
  }

  @override
  String get onboardingTrialPlanLine => '在那之前随时取消，就不会收费。';

  @override
  String onboardingTrialTryFor(String price) {
    return '以 $price 试用';
  }

  @override
  String onboardingTrialNightsLabel(int count, int reminder) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '从今晚起免费 $count 晚，第 $reminder 晚提醒你。',
    );
    return '$_temp0';
  }

  @override
  String onboardingTrialNightsLabelNoReminder(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '从今晚起免费 $count 晚。',
    );
    return '$_temp0';
  }

  @override
  String get reminderChannelName => '就寝提醒';

  @override
  String get reminderChannelDescription => '在目标就寝时间前提醒你。';

  @override
  String get reminderNotificationTitle => '该放松准备睡觉了';

  @override
  String reminderNotificationBody(String time, String goal) {
    return '$time 上床，就能达成 $goal 的目标。';
  }

  @override
  String get reminderUnreadable => '无法读取就寝提醒，正在显示默认值。';

  @override
  String get reminderNotSaved => '无法保存就寝提醒。';

  @override
  String get reminderSection => '通知';

  @override
  String get reminderTitle => '就寝提醒';

  @override
  String get reminderOff => '关闭';

  @override
  String get reminderNotificationsOff => '通知已关闭：无法显示提醒。';

  @override
  String reminderSheetMessage(String time) {
    return '在 $time 就寝前提醒，根据你的起床时间和睡眠目标计算。';
  }

  @override
  String reminderAt(String time) {
    return '$time';
  }

  @override
  String get reminderRemindMe => '提醒时间';

  @override
  String reminderLeadBefore(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '提前 $minutes 分钟',
    );
    return '$_temp0';
  }

  @override
  String get reminderRefusedTitle => '通知已关闭';

  @override
  String reminderRefusedMessage(String system) {
    return '提醒已打开，但在允许通知之前，$system 不会显示提醒。';
  }

  @override
  String get reminderTurnOn => '打开';

  @override
  String get reminderNotNow => '以后再说';

  @override
  String get reviewTitle => '喜欢 GoodNight 吗？';

  @override
  String get reviewMessage => '你的回答能帮助我们改进。';

  @override
  String get reviewYes => '喜欢！';

  @override
  String get reviewNo => '不太喜欢';

  @override
  String get reviewClose => '关闭';

  @override
  String get reviewThanksTitle => '谢谢你告诉我们';

  @override
  String get reviewThanksMessage => '告诉我们哪里需要改进，我们会认真研究。';

  @override
  String get reviewWriteToUs => '给我们写信';

  @override
  String get soundsSettingsUnreadable => '无法读取“保存片段”，正在显示默认值。';

  @override
  String get soundsSettingsNotSaved => '无法保存“保存片段”。';

  @override
  String get soundsSettingsSection => '夜间声响';

  @override
  String get soundsSaveClips => '保存片段';

  @override
  String get soundsSaveClipsSubtitle => '无论如何都会记下声响，并发送录音来训练 GoodNight';

  @override
  String get soundsQuestionsTitle => '帮 Puff 学习';

  @override
  String soundsQuestionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '有 $count 个声响我们不太确定。',
    );
    return '$_temp0';
  }

  @override
  String get soundsStopClip => '停止片段';

  @override
  String get soundsPlayClip => '播放片段';

  @override
  String get soundsQuestionsThanks => '谢谢！这能帮 Puff 学习。';

  @override
  String get soundsYes => '是';

  @override
  String get soundsNo => '不是';

  @override
  String get soundsWhatWasIt => '那是什么？';

  @override
  String get soundsSomethingElse => '其他';

  @override
  String get soundsAskSnoring => '这是打鼾吗？';

  @override
  String get soundsAskCough => '这是咳嗽吗？';

  @override
  String get soundsAskSpeech => '这是说梦话吗？';

  @override
  String get soundsAskNoise => '这是很大的声响吗？';

  @override
  String get soundsKindSnoring => '打鼾';

  @override
  String get soundsKindCough => '咳嗽';

  @override
  String get soundsKindSpeech => '梦话';

  @override
  String get soundsKindNoise => '大声响';

  @override
  String soundsSeconds(int seconds) {
    return '$seconds 秒';
  }

  @override
  String soundsGroupLine(String kind, String amount) {
    return '$kind · $amount';
  }

  @override
  String soundsGroupLineUnknown(String kind, String amount) {
    return '$kind · $amount · 类型不明';
  }

  @override
  String get soundsChipAll => '全部';

  @override
  String get soundsChipNoise => '声响';

  @override
  String get soundsNoClipsSnoring => '没有剩下的打鼾片段。';

  @override
  String get soundsNoClipsCough => '没有剩下的咳嗽片段。';

  @override
  String get soundsNoClipsSpeech => '没有剩下的梦话片段。';

  @override
  String get soundsNoClipsNoise => '没有剩下的大声响片段。';

  @override
  String get soundsNoneSnoring => '没有听到打鼾。';

  @override
  String get soundsNoneCough => '没有听到咳嗽。';

  @override
  String get soundsNoneSpeech => '没有听到梦话。';

  @override
  String get soundsNoneNoise => '没有听到大声响。';

  @override
  String soundsSpan(String from, String to) {
    return '$from–$to';
  }

  @override
  String get soundsPageTitle => '夜间声响';

  @override
  String get soundsDeleteFailed => '无法删除片段，请再试一次。';

  @override
  String get soundsNightGoneTitle => '这一晚不见了';

  @override
  String get soundsNightGoneMessage => '它可能已被删除。';

  @override
  String get soundsBack => '返回';

  @override
  String get soundsNightFailedTitle => '无法打开这一晚';

  @override
  String get soundsNightFailedMessage => '请返回后再试一次。';

  @override
  String soundsHeaderClips(String night, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$night · $count 段片段',
    );
    return '$_temp0';
  }

  @override
  String soundsHeaderSounds(String night, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$night · $count 个声响',
    );
    return '$_temp0';
  }

  @override
  String get soundsClipsOff => '片段已关闭，所以无法播放这些声响。';

  @override
  String get soundsSettingsLink => '设置';

  @override
  String soundsMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '还有 $count 个声响。',
    );
    return '$_temp0';
  }

  @override
  String get soundsPlay => '播放';

  @override
  String get soundsDelete => '删除';

  @override
  String soundsDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已删除 $count 个声响',
      one: '片段已删除',
    );
    return '$_temp0';
  }

  @override
  String get soundsUndo => '撤销';

  @override
  String soundsClipPlace(String time, int index, int total) {
    return '$time · 第 $index 段，共 $total 段';
  }

  @override
  String get soundsClipNotPlayed => '无法播放这段片段。';

  @override
  String soundsDeleteSounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '删除 $count 个声响',
      one: '删除',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardTitle => '声响';

  @override
  String soundsCardShaded(String spans) {
    return '阴影处：你的声音正在播放，$spans。';
  }

  @override
  String soundsCardPlayedSpan(String from, String to) {
    return '$from – $to';
  }

  @override
  String get soundsCardAllNight => '你的声音整晚都在播放，所以没有聆听夜里的声响。';

  @override
  String get soundsCardListen => '聆听这一晚';

  @override
  String get soundsCardSee => '查看这一晚的声响';

  @override
  String soundsCardClips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 段片段',
    );
    return '$_temp0';
  }

  @override
  String soundsCardSounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个声响',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardNone => '无';

  @override
  String get soundsCardWearable => '要听到打鼾和梦话，请把手机放在床上，从“今晚”开始这一晚。';

  @override
  String get soundsCardQuiet => '安静的一晚。没有听到打鼾、咳嗽或梦话。';

  @override
  String get soundsCardSnoring => '打鼾';

  @override
  String soundsCardCoughs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '咳嗽',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardTalking => '梦话';

  @override
  String soundsCardNoises(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '大声响',
    );
    return '$_temp0';
  }

  @override
  String soundsCardCount(String value, String label) {
    return '$label $value';
  }

  @override
  String get soundsActivityPause => '暂停';

  @override
  String get soundsActivityPlay => '播放';

  @override
  String get soundsActivityStop => '停止';

  @override
  String get soundscapeMixSaved => '混音已保存。';

  @override
  String get soundscapeMixNotSaved => '无法保存混音。';

  @override
  String get soundscapeTryAgain => '再试一次';

  @override
  String get soundscapeNotPlayed => '无法播放声音。';

  @override
  String soundscapeNotDownloadedNamed(String name) {
    return '无法下载“$name”。';
  }

  @override
  String get soundscapeNotDownloaded => '无法下载声音。';

  @override
  String get soundscapeGettingSounds => '正在获取声音';

  @override
  String get soundscapeStopSounds => '停止声音';

  @override
  String get soundscapePlaySounds => '播放声音';

  @override
  String get soundscapeSaveMix => '保存混音';

  @override
  String get soundscapeAllNight => '整晚';

  @override
  String get soundscapeTimerTitle => '多久后停止';

  @override
  String get soundscapeAllSoundsTitle => '所有声音';

  @override
  String get soundscapeAllSoundsMessage => '轻点声音，即可加入你的混音。';

  @override
  String get soundscapeMixFullLead => '你的混音已满。';

  @override
  String soundscapeMixFullMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '最多可放 $count 种声音：从圆环中移除一种，才能加入新的。',
    );
    return '$_temp0';
  }

  @override
  String soundscapeMinutesLeft(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '剩 $minutes 分钟',
    );
    return '$_temp0';
  }

  @override
  String soundscapeControlLine(String title, String left) {
    return '$title · $left';
  }

  @override
  String soundscapeGetting(String title) {
    return '正在获取“$title”';
  }

  @override
  String soundscapePause(String title) {
    return '暂停“$title”';
  }

  @override
  String soundscapePlay(String title) {
    return '播放“$title”';
  }

  @override
  String get soundscapeCardTitle => '声音';

  @override
  String soundscapeCardOn(String title, String timer) {
    return '声音：$title，$timer';
  }

  @override
  String soundscapeCardOffLabel(String title) {
    return '声音：$title，关闭';
  }

  @override
  String get soundscapeCardOff => '关闭';

  @override
  String get soundscapeCardAllNight => '你的声音会整晚播放，所以今晚不会聆听夜里的声响。';

  @override
  String get soundscapePageFailedTitle => '无法打开声音';

  @override
  String get soundscapePageFailedMessage => '请关闭 App 后重新打开。';

  @override
  String get soundscapePageLabel => '声音';

  @override
  String get soundscapePlaybackChannel => '声音';

  @override
  String get soundscapePlaybackTitle => '你的声音正在播放';

  @override
  String get soundscapeSaveMixTitle => '保存混音';

  @override
  String get soundscapeSaveMixMessage => '给你的混音取个名字。';

  @override
  String get soundscapeRenameMixTitle => '重命名混音';

  @override
  String get soundscapeRenameMixMessage => '给这个混音取个新名字。';

  @override
  String get soundscapeMixNameLabel => '名称';

  @override
  String get soundscapeMixNameSave => '保存';

  @override
  String get soundscapeMixRename => '重命名';

  @override
  String get soundscapeMixDelete => '删除';

  @override
  String get soundscapeMixDeleted => '已删除混音。';

  @override
  String get soundscapeUndo => '撤销';

  @override
  String get soundscapeMixNotDeleted => '无法删除混音。';

  @override
  String soundscapeMixesFull(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '你已保存 $count 个混音。删除一个才能再保存。',
    );
    return '$_temp0';
  }

  @override
  String get soundscapeMixOptionsHint => '重命名或删除';

  @override
  String get subscriptionPlanMonthly => '月度';

  @override
  String get subscriptionPlanYearly => '年度';

  @override
  String get subscriptionPlanLifetime => '终身';

  @override
  String subscriptionPerMonth(String price) {
    return '$price/月';
  }

  @override
  String subscriptionPerYear(String price) {
    return '$price/年';
  }

  @override
  String get subscriptionTitle => '开始使用 GoodNight';

  @override
  String get subscriptionTitleTrial => '免费使用 GoodNight';

  @override
  String get subscriptionSubscribe => '订阅';

  @override
  String subscriptionTryFor(String price) {
    return '以 $price 试用';
  }

  @override
  String subscriptionTermsMonthly(String price) {
    return '$price。每月自动续订，直到你取消为止。';
  }

  @override
  String subscriptionTermsYearly(String price) {
    return '$price。每年自动续订，直到你取消为止。';
  }

  @override
  String subscriptionTermsTrialMonthly(String trial, String price) {
    return '免费 $trial，之后 $price。每月自动续订，直到你取消为止。';
  }

  @override
  String subscriptionTermsTrialYearly(String trial, String price) {
    return '免费 $trial，之后 $price。每年自动续订，直到你取消为止。';
  }

  @override
  String subscriptionDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 天',
    );
    return '$_temp0';
  }

  @override
  String subscriptionWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 周',
    );
    return '$_temp0';
  }

  @override
  String subscriptionMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个月',
    );
    return '$_temp0';
  }

  @override
  String subscriptionYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 年',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTrialChip(String trial) {
    return '免费 $trial';
  }

  @override
  String get subscriptionNoTrial => '无试用期';

  @override
  String get subscriptionToday => '今天';

  @override
  String get subscriptionTodayFree => '完整功能，免费';

  @override
  String subscriptionDay(int day) {
    return '第 $day 天';
  }

  @override
  String get subscriptionReminderLine => '结束前两天我们会提醒你';

  @override
  String get subscriptionCheckDate => '请在“设置”中查看日期';

  @override
  String subscriptionChargeLine(String price) {
    return '除非你取消，否则开始收取 $price';
  }

  @override
  String subscriptionTodayPaid(String price) {
    return '$price，完整功能';
  }

  @override
  String get subscriptionEveryMonth => '每月';

  @override
  String get subscriptionEveryYear => '每年';

  @override
  String subscriptionRenewsLine(String price) {
    return '以 $price 续订，直到你取消';
  }

  @override
  String subscriptionNothingBefore(int day) {
    return '随时可取消。第 $day 天之前不会扣费。';
  }

  @override
  String get subscriptionCancelInSettings => '随时可在“设置”中取消。';

  @override
  String subscriptionFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 天免费试用',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 周免费试用',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个月免费试用',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 年免费试用',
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
    return '$trial仅限$trialPlan方案。$plan方案从今天起以 $price 开始。';
  }

  @override
  String subscriptionWinBackElsewhere(
    String trialPlan,
    String length,
    String plan,
    String price,
  ) {
    return '$trialPlan方案可免费使用 $length。$plan方案从今天起以 $price 开始。';
  }

  @override
  String get subscriptionShieldTitle => '不会扣费';

  @override
  String subscriptionShieldLine(int day) {
    return '第 $day 天之前';
  }

  @override
  String get subscriptionShieldCancelTitle => '取消';

  @override
  String get subscriptionShieldCancelLine => '随时都可以';

  @override
  String subscriptionShieldRemind(int day, String price, int reminder) {
    return '第 $day 天前免费，之后除非你取消，否则收取 $price。我们会在第 $reminder 天提醒你。';
  }

  @override
  String subscriptionShieldCheckDate(int day, String price) {
    return '第 $day 天前免费，之后除非你取消，否则收取 $price。请在“设置”中查看日期。';
  }

  @override
  String subscriptionShieldFree(int day, String price) {
    return '第 $day 天前免费，之后除非你取消，否则收取 $price。';
  }

  @override
  String subscriptionShieldMonthly(String price) {
    return '今天 $price，之后每月扣费，直到你取消。';
  }

  @override
  String subscriptionShieldYearly(String price) {
    return '今天 $price，之后每年扣费，直到你取消。';
  }

  @override
  String get subscriptionNothingToRestore => '没有找到可恢复的订阅。';

  @override
  String get subscriptionNotEntitled => '你已完成购买，但尚未生效。请试试“恢复购买”。';

  @override
  String get subscriptionPending => '正在等待批准。批准后 GoodNight 就会打开。';

  @override
  String get subscriptionOffline => '你目前处于离线状态。请连接网络后再试一次。';

  @override
  String get subscriptionStoreUnavailable => '这部设备无法购买。';

  @override
  String get subscriptionPlanUnavailable => '这个方案目前不可用。';

  @override
  String get subscriptionAlreadyOwned => '你已拥有这个方案。请试试“恢复购买”。';

  @override
  String get subscriptionFailed => '出了点问题，请再试一次。';

  @override
  String get subscriptionFinishFailed => '无法完成，请再试一次。';

  @override
  String get subscriptionTryAgain => '再试一次';

  @override
  String get subscriptionLastStep => '最后一步';

  @override
  String get subscriptionLoadFailedTitle => '无法加载方案';

  @override
  String get subscriptionLoadFailedMessage => '请检查网络连接后再试一次。';

  @override
  String get subscriptionRestore => '恢复购买';

  @override
  String get subscriptionRestoring => '正在恢复…';

  @override
  String get subscriptionTerms => '条款';

  @override
  String get subscriptionPrivacy => '隐私';

  @override
  String get subscriptionReminderChannel => '免费期提醒';

  @override
  String get subscriptionReminderChannelInfo => '在免费期结束前两天提醒你。';

  @override
  String get subscriptionReminderTitle => '你的免费期两天后结束';

  @override
  String get subscriptionReminderBody => '今天取消就不会扣费。';

  @override
  String subscriptionRowTitle(String plan) {
    return 'GoodNight $plan';
  }

  @override
  String subscriptionEnds(String date) {
    return '$date结束';
  }

  @override
  String subscriptionFreeUntil(String date) {
    return '免费至 $date';
  }

  @override
  String subscriptionFreeUntilThen(String date, String price) {
    return '免费至 $date，之后 $price';
  }

  @override
  String subscriptionRenews(String date) {
    return '$date续订';
  }

  @override
  String subscriptionRenewsAt(String date, String price) {
    return '$date以 $price 续订';
  }

  @override
  String get subscriptionBillingIssue => '商店无法收取上一笔款项。请在“管理订阅”中更新。';

  @override
  String get subscriptionManageFailed => '无法打开商店的订阅页面。';

  @override
  String get subscriptionSection => '订阅';

  @override
  String get subscriptionManage => '管理订阅';

  @override
  String get subscriptionDeleteTitle => '你有生效中的订阅';

  @override
  String get subscriptionDeleteMessage => '删除账户并不会取消订阅。在你到商店取消之前，商店会继续扣费。';

  @override
  String get subscriptionDeleteContinue => '继续删除';

  @override
  String subscriptionStartFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '开始 $count 天免费使用',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '开始 $count 周免费使用',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '开始 $count 个月免费使用',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '开始 $count 年免费使用',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '完整功能，免费 $count 天',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '完整功能，免费 $count 周',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '完整功能，免费 $count 个月',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '完整功能，免费 $count 年',
    );
    return '$_temp0';
  }

  @override
  String subscriptionWinBackChip(String length) {
    return '欢迎回来 · 免费 $length';
  }

  @override
  String subscriptionNothingBeforeDate(String date) {
    return '随时可取消。$date之前不会扣费。';
  }

  @override
  String subscriptionShieldLineDate(String date) {
    return '$date之前';
  }

  @override
  String subscriptionShieldRemindDate(
    String date,
    String price,
    String reminder,
  ) {
    return '$date前免费，之后除非你取消，否则收取 $price。我们会在$reminder提醒你。';
  }

  @override
  String subscriptionShieldCheckSettingsDate(String date, String price) {
    return '$date前免费，之后除非你取消，否则收取 $price。请在“设置”中查看日期。';
  }

  @override
  String subscriptionShieldFreeDate(String date, String price) {
    return '$date前免费，之后除非你取消，否则收取 $price。';
  }

  @override
  String sunUpSince(String time) {
    return '太阳从 $time 起就升起了。';
  }

  @override
  String sunUpSinceAbout(String time) {
    return '太阳大约从 $time 起就升起了。';
  }

  @override
  String sunSunriseAt(String time) {
    return '日出时间 $time。';
  }

  @override
  String sunSunriseAtAbout(String time) {
    return '日出时间约 $time。';
  }

  @override
  String get sunDaylightNow => '现在晒十分钟太阳，今晚会睡得更好。';

  @override
  String get sunDaylightSoon => '日出后不久晒十分钟太阳，今晚会睡得更好。';

  @override
  String get sunSection => '太阳与天空';

  @override
  String get sunEstimated => '日出日落时间为估计值。';

  @override
  String get sunAllowLocationMessage => '允许访问位置，获取你所在地的日出和日落时间。';

  @override
  String get sunAllowLocation => '允许访问位置';

  @override
  String get sunTimes => '日出日落';

  @override
  String get sunNotKnownYet => '暂不清楚';

  @override
  String get sunUpAllDay => '全天不落';

  @override
  String get sunDownAllDay => '全天不升';

  @override
  String sunAllDayFromTimeZone(String times) {
    return '$times，根据你的时区推算';
  }

  @override
  String sunTimesFromTimeZone(String sunrise, String sunset) {
    return '约 $sunrise 和 $sunset，根据你的时区推算';
  }

  @override
  String get sunFromLocation => '根据你的位置';

  @override
  String sunTimesValue(String sunrise, String sunset) {
    return '$sunrise · $sunset';
  }

  @override
  String get tonightGoodMorning => '早上好';

  @override
  String get tonightGoodAfternoon => '下午好';

  @override
  String get tonightGoodEvening => '晚上好';

  @override
  String get tonightCheckIn => '回顾昨晚';

  @override
  String get tonightSeeNight => '查看我的夜晚';

  @override
  String get tonightStartSleep => '开始睡眠';

  @override
  String tonightSourceAppleWatch(String source) {
    return 'Apple Watch · 通过 $source';
  }

  @override
  String tonightSourceWatch(String source) {
    return '你的手表 · 通过 $source';
  }

  @override
  String get tonightTitle => '今晚';

  @override
  String tonightLastNightScore(int score) {
    return '昨晚 $score';
  }

  @override
  String get tonightAllowMicrophone => '允许使用麦克风';

  @override
  String tonightNoPhoneWatch(String link) {
    return '你的夜晚来自手表。$link，也能用手机测量。';
  }

  @override
  String tonightNoPhoneJournal(String link) {
    return '你的夜晚来自日志。$link，就能用手机测量。';
  }

  @override
  String get tonightLastNight => '昨晚';

  @override
  String tonightTimeRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get tonightAsleep => '睡眠';

  @override
  String get tonightInBed => '在床上';

  @override
  String get tonightToFallAsleep => '入睡用时';

  @override
  String get tonightEstimated => '由手机估算';

  @override
  String get tonightTargetsSaveFailed => '无法保存你的睡眠目标。';

  @override
  String get tonightBedSheetTitle => '就寝时间';

  @override
  String tonightBedOutOfRange(String earliest, String latest) {
    return '就寝时间必须在 $earliest 到 $latest 之间。';
  }

  @override
  String get tonightSave => '保存';

  @override
  String get trackedNightWakeUpBy => '起床时间';

  @override
  String trackedNightWakeUpByTime(String time) {
    return '$time 前起床';
  }

  @override
  String get trackedNightAlarmOff => '关闭';

  @override
  String get trackedNightAlarmTonight => '今晚的闹钟';

  @override
  String get trackedNightWindowOff => '关闭';

  @override
  String trackedNightAlarmTooLate(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '最多只能在开始后 $hours 小时内响起。',
    );
    return '$_temp0';
  }

  @override
  String trackedNightSmartWindow(String from, String wake) {
    return '在 $from 到 $wake 之间，于你睡得最浅的时刻响起。';
  }

  @override
  String get trackedNightAlarmNotificationsOff => '通知已关闭：只能在 App 内稍后提醒或停止。';

  @override
  String get trackedNightNoAlarmTonight => '今晚没有闹钟。早上请自己结束这一晚。';

  @override
  String get trackedNightWakeSheetMessage => '智能唤醒可能会提早响起，但绝不会推迟。';

  @override
  String trackedNightWakeTooLate(int hours, String latest) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '最多只能在开始后 $hours 小时内响起。现在最晚可设为 $latest。',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightSave => '保存';

  @override
  String get trackedNightCheckInOpenFailedTitle => '无法打开这一晚';

  @override
  String get trackedNightCheckInOpenFailedMessage => '请返回后再试一次。';

  @override
  String get trackedNightBack => '返回';

  @override
  String get trackedNightFinishFailed => '无法结束这一晚，请再试一次。';

  @override
  String get trackedNightFinishFailedLater =>
      '无法结束这一晚。请再试一次，或先返回：下次打开 GoodNight 时就会完成。';

  @override
  String get trackedNightBackToTonight => '回到“今晚”';

  @override
  String get trackedNightGoodMorning => '早上好';

  @override
  String get trackedNightHowDoYouFeel => '你感觉如何？';

  @override
  String trackedNightCheckInNight(String night, String start, String end) {
    return '$night · $start – $end';
  }

  @override
  String get trackedNightNoteLabel => '备注';

  @override
  String get trackedNightNoteHint => '关于这一晚有什么想记下的吗？（选填）';

  @override
  String get trackedNightSeeMyNight => '查看我的夜晚';

  @override
  String get trackedNightTagsTonight => '今晚';

  @override
  String trackedNightTagsHealthSource(String store) {
    return '体能训练和步数来自 $store。';
  }

  @override
  String get trackedNightTagsTitle => '标签';

  @override
  String get trackedNightTagsEdit => '编辑';

  @override
  String get trackedNightTagsNone => '这一晚没有标签。';

  @override
  String trackedNightWorkoutAt(String time) {
    return '体能训练 $time';
  }

  @override
  String trackedNightWorkoutFrom(String time, String store) {
    return '$time 的体能训练来自 $store。';
  }

  @override
  String get trackedNightDone => '完成';

  @override
  String get trackedNightDeleteFailed => '无法删除这一晚，请再试一次。';

  @override
  String get trackedNightAnswerSaveFailed => '无法保存你的回答，请再试一次。';

  @override
  String get trackedNightTagsSaveFailed => '无法保存标签，请再试一次。';

  @override
  String get trackedNightGoneTitle => '这一晚不见了';

  @override
  String get trackedNightGoneMessage => '它可能已被删除。';

  @override
  String trackedNightStoppedPartial(String time) {
    return '于 $time 停止 · 部分夜晚';
  }

  @override
  String get trackedNightWhy => '原因';

  @override
  String get trackedNightSources => '数据来源';

  @override
  String get trackedNightHowWeMeasure => '我们如何测量';

  @override
  String trackedNightInterruptedBanner(String time) {
    return 'GoodNight 在 $time 停止了，所以之后的夜晚没有测量到。以下是它记录到的内容。';
  }

  @override
  String get trackedNightNoMovementTitle => '没有感应到动作';

  @override
  String get trackedNightNoMovementMessage => '今晚请把手机屏幕朝下，放在枕头旁的床垫上。';

  @override
  String get trackedNightStages => '睡眠阶段';

  @override
  String trackedNightMeasuredSpan(String start, String end) {
    return '已测量 $start – $end';
  }

  @override
  String trackedNightInBed(String duration) {
    return '在床上 $duration';
  }

  @override
  String get trackedNightFeltAwful => '你感觉很糟';

  @override
  String get trackedNightFeltPoor => '你感觉不太好';

  @override
  String get trackedNightFeltOkay => '你感觉还行';

  @override
  String get trackedNightFeltGood => '你感觉不错';

  @override
  String get trackedNightFeltGreat => '你感觉很棒';

  @override
  String get trackedNightDeleteNight => '删除夜晚';

  @override
  String trackedNightAsleepUntil(String time) {
    return '睡到 $time';
  }

  @override
  String get trackedNightTimeAsleep => '睡眠时长';

  @override
  String get trackedNightFellAsleepIn => '入睡用时';

  @override
  String get trackedNightNotRecorded => '未记录';

  @override
  String get trackedNightNeverSettled => '未能入睡';

  @override
  String get trackedNightEfficiency => '睡眠效率';

  @override
  String trackedNightEfficiencyValue(int percent) {
    return '$percent%';
  }

  @override
  String get trackedNightWokeUp => '醒来';

  @override
  String trackedNightAwakenings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 次',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightLowestHeartRate => '最低心率';

  @override
  String trackedNightHeartRateValue(int rate) {
    return '$rate 次/分';
  }

  @override
  String get trackedNightHeartRateVariability => '心率变异性';

  @override
  String trackedNightHrvValue(int milliseconds) {
    return '$milliseconds 毫秒';
  }

  @override
  String get trackedNightHowWeMeasureMessage => '手机测得的睡眠阶段是估计值。';

  @override
  String get trackedNightGotIt => '知道了';

  @override
  String get trackedNightMovementTitle => '动作';

  @override
  String get trackedNightMovementBody => '放在床垫上的手机能感知你翻身。长时间静止会算作浅睡或深睡。';

  @override
  String get trackedNightSoundTitle => '声音';

  @override
  String get trackedNightSoundBody => '麦克风会听房间里有多吵。';

  @override
  String get trackedNightEstimateTitle => '这是估计，不是诊断';

  @override
  String get trackedNightEstimateBody => '手机无法识别快速眼动睡眠。带心率传感器的手表能测得更精确。';

  @override
  String trackedNightSourcesMessage(String watch, String store) {
    return '这一晚由 $watch 测量。GoodNight 从 $store 读取。';
  }

  @override
  String trackedNightSourcesStages(String watch) {
    return '来自 $watch，通过你的心率测量。';
  }

  @override
  String trackedNightSourcesTimesOnly(String watch) {
    return '$watch 只提供了你的睡眠时间，没有睡眠阶段。';
  }

  @override
  String get trackedNightSourcesHeartRateTitle => '心率';

  @override
  String trackedNightSourcesHeartRate(String watch, String store) {
    return '来自 $watch，从 $store 读取。';
  }

  @override
  String get trackedNightSourcesSoundsTitle => '声响';

  @override
  String get trackedNightSourcesSoundsPhone => '来自你床上的手机。';

  @override
  String get trackedNightSourcesSoundsNone => '要听到打鼾和梦话，请把手机放在床上，从“今晚”开始这一晚。';

  @override
  String get trackedNightSourcePhoneLowSignal => '手机 · 仅时间，无睡眠阶段';

  @override
  String get trackedNightSourcePhoneTimes => '手机 · 仅时间';

  @override
  String get trackedNightSourcePhoneStages => '手机 · 阶段为估计值';

  @override
  String get trackedNightSourceManual => '手动 · 仅时间';

  @override
  String trackedNightSourceHealthTimes(String store) {
    return '$store · 仅时间';
  }

  @override
  String trackedNightSourceWatch(String watch, String store) {
    return '$watch · 通过 $store';
  }

  @override
  String trackedNightSourceWatchTimes(String watch, String store) {
    return '$watch · 通过 $store · 仅时间';
  }

  @override
  String trackedNightTitle(String weekday) {
    return '$weekday晚上';
  }

  @override
  String trackedNightOlderTitle(String weekday, String date) {
    return '$date $weekday';
  }

  @override
  String get trackedNightScorePartial => '部分';

  @override
  String get trackedNightScorePoor => '较差';

  @override
  String get trackedNightScoreFair => '一般';

  @override
  String get trackedNightScoreGood => '不错';

  @override
  String get trackedNightScoreGreat => '很棒';

  @override
  String get trackedNightScoreTooShort => '太短';

  @override
  String get trackedNightMicrophoneDenied => '请在“设置”中打开麦克风，才能测量夜晚。';

  @override
  String get trackedNightAlarmUnsupported => '这部手机无法设置闹钟。请关闭今晚的闹钟。';

  @override
  String get trackedNightStartFailed => '无法开始这一晚，请再试一次。';

  @override
  String get trackedNightNotificationsOffTitle => '通知已关闭';

  @override
  String get trackedNightNotificationsOffMessage =>
      '闹钟仍会响，但锁定的手机不会显示“稍后提醒”或“停止”。打开通知，就能在锁定屏幕上关掉闹钟。';

  @override
  String get trackedNightTurnOn => '打开';

  @override
  String get trackedNightStartAnyway => '仍要开始';

  @override
  String get trackedNightSetupTitle => '睡前准备';

  @override
  String get trackedNightPlacementTitle => '手机放在床垫上';

  @override
  String get trackedNightPlacementMessage => '放在枕头旁，屏幕朝下。它能感知你的动作，听见房间里的声音。';

  @override
  String get trackedNightCharging => '正在充电。今晚准备就绪。';

  @override
  String get trackedNightPlugInTitle => '接上充电器';

  @override
  String get trackedNightPlugInMessage => '整晚测量会消耗很多电量。';

  @override
  String get trackedNightStart => '开始';

  @override
  String get trackedNightShortTitle => '有点短';

  @override
  String trackedNightShortMessage(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes 分钟太短，无法测量一晚。要舍弃吗？',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightDiscard => '舍弃';

  @override
  String get trackedNightKeepIt => '保留';

  @override
  String get trackedNightDiscardFailed => '无法舍弃这一晚。';

  @override
  String trackedNightNotKept(String day) {
    return '未保留：$day 已经有一晚了';
  }

  @override
  String get trackedNightNoAlarm => '无闹钟';

  @override
  String trackedNightSmartFrom(String time) {
    return '$time 起智能唤醒';
  }

  @override
  String trackedNightRingsAgainAt(String time) {
    return '$time 再次响起';
  }

  @override
  String trackedNightWakeUpByRangAt(String wake, String rang) {
    return '$wake 前起床 · $rang 已响';
  }

  @override
  String trackedNightRangAt(String time) {
    return '$time 已响';
  }

  @override
  String get trackedNightSnoozed => '稍后提醒中';

  @override
  String trackedNightSnooze(String duration) {
    return '稍后提醒 $duration';
  }

  @override
  String get trackedNightNoSnoozesLeft => '没有剩余的稍后提醒次数';

  @override
  String get trackedNightHoldToStop => '按住以停止';
}

/// The translations for Chinese, as used in Taiwan (`zh_TW`).
class AppLocalizationsZhTw extends AppLocalizationsZh {
  AppLocalizationsZhTw() : super('zh_TW');
}
