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
  String get accountPrivacyShareUsageInfo => '使用統計與當機報告';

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
  String get accountShareAnalyticsInfo => '絕不包含任何睡眠數值';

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
  String get coreYourMix => '你的混音';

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
      '每一晚都會備份到你的帳號，並協助訓練 GoodNight 的睡眠模型。';

  @override
  String get onboardingConsentAnalyticsTitle => '使用分析，同一個按鈕';

  @override
  String get onboardingConsentAnalyticsBody =>
      '同意後也會分享 App 使用情形和當機報告，連結的是隨機 ID，而不是你的名字。絕不包含任何睡眠數值。';

  @override
  String get onboardingConsentAgree => '同意並繼續';

  @override
  String get onboardingConsentPolicy => '閱讀隱私權政策';

  @override
  String get onboardingConsentNotReady => '還沒準備好？在你同意之前，什麼都不會儲存。';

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
  String get soundsSaveClipsSubtitle => '無論如何都會記下聲響';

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
  String get soundsClipsOff => '片段已關閉，所以這些聲響沒有錄音。';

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
  String get soundscapeMyMix => '我的混音';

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
  String get soundscapeMixerTitle => '聲音';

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
  String get subscriptionTitleTrial => '免費試用 GoodNight';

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
  String get subscriptionReminderLine => '結束前一天我們會提醒你';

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
  String get subscriptionReminderChannel => '試用提醒';

  @override
  String get subscriptionReminderChannelInfo => '在免費試用結束前一天提醒你。';

  @override
  String get subscriptionReminderTitle => '你的免費試用明天結束';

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
  String subscriptionTrialUntil(String date) {
    return '試用至 $date';
  }

  @override
  String subscriptionTrialUntilThen(String date, String price) {
    return '試用至 $date，之後 $price';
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
      other: '開始 $count 天免費試用',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '開始 $count 週免費試用',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '開始 $count 個月免費試用',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '開始 $count 年免費試用',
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

/// The translations for Chinese, as used in Taiwan (`zh_TW`).
class AppLocalizationsZhTw extends AppLocalizationsZh {
  AppLocalizationsZhTw() : super('zh_TW');
}
