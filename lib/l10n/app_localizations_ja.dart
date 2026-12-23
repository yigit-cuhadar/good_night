// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get accountDeleteRemovesData => 'アプリ内のデータ';

  @override
  String accountDeleteRemovesSignIn(String email) {
    return 'サインイン情報（$email）';
  }

  @override
  String get accountDeleteSubscriptionNote =>
      'これによってサブスクリプションは解約されません。ストアで解約するまで請求は続きます。';

  @override
  String get accountDeleteTitle => 'アカウントを削除';

  @override
  String get accountDeleteGuestTitle => 'データを削除';

  @override
  String get accountDeleteIntro => '次のデータがサーバーからただちに完全に削除されます：';

  @override
  String get accountDeleteAfter => 'サインアウトされます。この操作は取り消せません。';

  @override
  String get accountDeleteAlmostDone =>
      'あと少しです。データは削除されましたが、サインイン情報はまだ残っています。もう一度お試しください。';

  @override
  String get accountDeleteFinish => 'もう一度試す';

  @override
  String get accountDeleteConfirmTitle => 'すべて削除しますか？';

  @override
  String get accountDeleteConfirmBody => 'データは完全に失われます。';

  @override
  String get accountDeleteConfirmAppleBody =>
      'データは完全に失われます。確認のため、Appleでサインインしてください。';

  @override
  String get accountDeleteConfirm => '削除';

  @override
  String get accountDeleteSignInTitle => '本人確認';

  @override
  String get accountDeletePasswordBody => 'アカウントを削除するには、パスワードを入力してください。';

  @override
  String get accountDeleteSignInBody => 'アカウントを削除するには、もう一度サインインしてください。';

  @override
  String get accountDeleteSignInGoogleBody =>
      'アカウントを削除するには、もう一度Googleでサインインしてください。';

  @override
  String get accountDeleteSignInAppleBody =>
      'アカウントを削除するには、もう一度Appleでサインインしてください。';

  @override
  String get accountDeleteSignInOr => 'または';

  @override
  String get accountDeleteUnavailable => 'アカウントの削除はまだご利用いただけません。何も削除されていません。';

  @override
  String get accountDeleteOffline =>
      'オフラインのため、何も削除されていません。インターネットに接続して、もう一度お試しください。';

  @override
  String get accountDeletePasswordWrong => 'パスワードが正しくありません';

  @override
  String get accountDeleteOtherAccount =>
      '別のアカウントです。このアプリで使っているアカウントでサインインしてください。';

  @override
  String get accountDeleteTooManyRequests => '試行回数が多すぎます。しばらくしてからお試しください';

  @override
  String get accountDeleteFailed => 'データを削除できませんでした。もう一度お試しください';

  @override
  String get accountPrivacyTitle => 'プライバシー';

  @override
  String get accountPrivacyShareUsage => '利用データを共有';

  @override
  String get accountPrivacyShareUsageInfo => '利用状況、クラッシュレポート、夜の結果';

  @override
  String get accountPrivacyPolicy => 'プライバシーポリシー';

  @override
  String get accountPrivacySaveFailed => '設定を保存できませんでした。もう一度お試しください';

  @override
  String get accountDeleteAlmostDoneTitle => 'あと少しです';

  @override
  String get accountDeleteAlmostDoneBody =>
      'データは削除されましたが、サインイン情報はまだ残っています。もう一度お試しください。';

  @override
  String get accountKeepNightsTitle => '夜の記録を残す';

  @override
  String get accountKeepNightsMessage => 'アカウントがあれば、機種変更しても夜の記録が残ります。';

  @override
  String get accountDeletedTitle => 'アカウントを削除しました';

  @override
  String get accountDeletedMessage => '夜の記録はこのスマートフォンとサーバーから削除されました。';

  @override
  String get accountDeletedStartAgain => '最初から始める';

  @override
  String get accountSettingsTitle => '設定';

  @override
  String get accountSettingsAccount => 'アカウント';

  @override
  String get accountSettingsHelp => 'ヘルプ';

  @override
  String get accountSettingsHelpFeedback => 'ヘルプとフィードバック';

  @override
  String get accountSettingsDataPrivacy => 'データとプライバシー';

  @override
  String get accountCreate => 'アカウントを作成';

  @override
  String get accountCreateInfo => '機種変更しても夜の記録を残せます';

  @override
  String get accountSignIn => 'サインイン';

  @override
  String get accountSignedIn => 'サインイン済み';

  @override
  String get accountSignOut => 'サインアウト';

  @override
  String get accountMethodEmail => 'メール';

  @override
  String get accountShareAnalytics => '利用状況の分析を共有';

  @override
  String get accountShareAnalyticsInfoAppleHealth =>
      'Apple Healthの値や録音は一切含みません';

  @override
  String get accountShareAnalyticsInfoHealthConnect =>
      'Health Connectの値や録音は一切含みません';

  @override
  String get alarmNotificationTitle => 'おはようございます';

  @override
  String get alarmNotificationSnooze => 'スヌーズ';

  @override
  String get alarmNotificationStop => '停止';

  @override
  String get alarmChannel => 'アラーム';

  @override
  String get alarmSettingsUnreadable => 'アラームの設定を読み込めませんでした。初期設定を表示しています。';

  @override
  String get alarmSettingsNotSaved => 'アラームの設定を保存できませんでした。';

  @override
  String get alarmSection => 'アラーム';

  @override
  String get alarmNotificationsOffLead => '通知がオフです：';

  @override
  String get alarmNotificationsOffMessage => 'スヌーズと停止はアプリ内でのみ使えます。';

  @override
  String get alarmTurnOn => 'オンにする';

  @override
  String get alarmSmartWindow => 'スマート起床';

  @override
  String get alarmSmartWindowOff => '起床時刻に鳴ります';

  @override
  String get alarmSmartWindowOn => 'ナイトセットアップの開始時刻';

  @override
  String get alarmSmartWindowMessage => '毎晩ナイトセットアップはここから始まります。';

  @override
  String get alarmSnooze => 'スヌーズ';

  @override
  String get alarmSnoozeMessage => 'もう一度鳴るまでの時間です。';

  @override
  String get alarmSnoozeLimit => 'スヌーズの上限';

  @override
  String get alarmSnoozeLimitMessage => '最後のスヌーズのあとは、停止だけが表示されます。';

  @override
  String get alarmOff => 'オフ';

  @override
  String get alarmNoLimit => '上限なし';

  @override
  String alarmSnoozes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count回',
    );
    return '$_temp0';
  }

  @override
  String get announcementsChannelName => 'GoodNightからのお知らせ';

  @override
  String get announcementsChannelDescription => '新しいサウンド、機能、ヒント。';

  @override
  String get appTitle => 'GoodNight';

  @override
  String get appStartFailedTitle => '起動できませんでした';

  @override
  String get appStartFailedMessage => '接続を確認して、もう一度お試しください。';

  @override
  String get appTryAgain => 'もう一度試す';

  @override
  String get authSignIn => 'サインイン';

  @override
  String get authSignUp => 'アカウントを作成';

  @override
  String get authSignInWithEmail => 'メールでサインイン';

  @override
  String get authEmail => 'メール';

  @override
  String get authPassword => 'パスワード';

  @override
  String get authForgotPassword => 'パスワードをお忘れですか？';

  @override
  String get authSwitchToSignUp => 'アカウントをお持ちでない方は作成';

  @override
  String get authSwitchToSignIn => 'アカウントをお持ちの方はサインイン';

  @override
  String get authContinueWithGoogle => 'Googleで続ける';

  @override
  String get authContinueWithApple => 'Appleで続ける';

  @override
  String get authUseEmail => 'メールを使う';

  @override
  String get authOtherOptions => 'その他の方法';

  @override
  String get authContinueAsGuest => 'ゲストとして続ける';

  @override
  String get authSigningIn => 'サインイン中…';

  @override
  String authTerms(String terms, String privacy) {
    return '続けることで、$termsと$privacyに同意したものとみなされます。';
  }

  @override
  String get authTermsLink => '利用規約';

  @override
  String get authPrivacyLink => 'プライバシーポリシー';

  @override
  String get authInvalidEmail => '有効なメールアドレスを入力してください';

  @override
  String get authShortPassword => '6文字以上にしてください';

  @override
  String get authResetSent => 'パスワード再設定メールを送信しました';

  @override
  String get authSignInFailed => 'サインインが完了しませんでした。もう一度お試しください。';

  @override
  String get authLinkFailed => 'サインインできませんでした。もう一度お試しください。';

  @override
  String get authNotNow => '今はしない';

  @override
  String get authReplaceGuestTitle => '既存のアカウントを使いますか？';

  @override
  String get authReplaceGuestBody =>
      'このスマートフォンの夜の記録はそのまま残ります。今後はそのアカウントの設定が使われます。';

  @override
  String get authReplaceGuestConfirm => '既存のアカウントを使う';

  @override
  String get authVerifyEmailTitle => 'メールを確認してください';

  @override
  String get authVerifyEmailBody =>
      'お送りしたリンクをタップして、アカウントの作成を完了してください。確認でき次第、先に進みます。';

  @override
  String get authSentTo => '送信先';

  @override
  String get authWaitingForVerification => '確認を待っています…';

  @override
  String get authResendEmail => 'メールを再送信';

  @override
  String authResendIn(String seconds) {
    return '$seconds秒後に再送信';
  }

  @override
  String get authEmailSent => 'メールを送信しました';

  @override
  String get authUseAnotherAccount => '別のメールを使う';

  @override
  String get authChangeEmailTitle => 'メールアドレスを変更';

  @override
  String get authChangeEmailBody => '新しいリンクをお送りします。データはこのアカウントに残ります。';

  @override
  String get authNewEmail => '新しいメールアドレス';

  @override
  String get authSendLink => 'リンクを送信';

  @override
  String get authSignOutInstead => 'サインアウトする';

  @override
  String get authVerificationFailed => '問題が発生しました。もう一度お試しください。';

  @override
  String get authTooManyEmails => '次のメールを送信するまで1分ほどお待ちください。';

  @override
  String get authErrorWrongCredentials => 'メールアドレスまたはパスワードが正しくありません';

  @override
  String get authErrorEmailInUse => 'このメールアドレスはすでに登録されています';

  @override
  String get authErrorWeakPassword => 'パスワードが弱すぎます';

  @override
  String get authErrorInvalidEmail => 'メールアドレスが無効です';

  @override
  String get authErrorRecentLogin => '続けるには、もう一度サインインしてください';

  @override
  String get authErrorSignIn => 'サインインできませんでした。もう一度お試しください';

  @override
  String get authErrorGeneric => '問題が発生しました。もう一度お試しください';

  @override
  String get authSignInWithApple => 'Appleでサインイン';

  @override
  String get authEmailHint => 'you@example.com';

  @override
  String get authPasswordHint => '6文字以上';

  @override
  String get authOrWithEmail => 'またはメールで';

  @override
  String get backupNotYet => 'まだバックアップされていません';

  @override
  String get backupJustNow => 'バックアップ済み・たった今';

  @override
  String backupMinutesAgo(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'バックアップ済み・$minutes分前',
    );
    return '$_temp0';
  }

  @override
  String backupHoursAgo(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'バックアップ済み・$hours時間前',
    );
    return '$_temp0';
  }

  @override
  String get backupYesterday => 'バックアップ済み・昨日';

  @override
  String backupDaysAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'バックアップ済み・$days日前',
    );
    return '$_temp0';
  }

  @override
  String get backupExport => '夜の記録を書き出す';

  @override
  String get backupExportInfo => 'すべての夜のまとめをCSVとJSONで';

  @override
  String get backupDeleteAll => 'すべての夜を削除';

  @override
  String get backupDeleteAllTitle => 'すべての夜を削除しますか？';

  @override
  String get backupDeleteAllMessage =>
      'すべての夜、クリップ、ログが、このスマートフォンとサーバーから削除されます。アカウントと設定は残ります。';

  @override
  String get backupDeleteAllFailed => 'すべての夜を削除できませんでした。もう一度お試しください。';

  @override
  String get backupExportFailed => '夜の記録を書き出せませんでした。もう一度お試しください。';

  @override
  String get backupDeletedAll => 'すべての夜を削除しました';

  @override
  String get captureNotificationChannel => '夜';

  @override
  String get captureNotificationTitle => '夜を記録しています';

  @override
  String get captureMicrophoneOff => 'マイクがオフです。';

  @override
  String get captureMicrophoneOffMessage => 'マイクがないと夜を計測できません。';

  @override
  String get captureAllowMicrophone => 'マイクを許可';

  @override
  String get commonCancel => 'キャンセル';

  @override
  String get commonRetry => '再試行';

  @override
  String get coreStageAwake => '覚醒';

  @override
  String get coreStageRem => 'レム';

  @override
  String get coreStageLight => '浅い';

  @override
  String get coreStageDeep => '深い';

  @override
  String coreStageDuration(String stage, String duration) {
    return '$stage $duration';
  }

  @override
  String coreStagesLabel(String summary) {
    return '睡眠ステージ：$summary';
  }

  @override
  String coreStageShare(String stage, String percent, String duration) {
    return '$stage $percent、$duration';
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
  String get coreSoundSnoring => 'いびき';

  @override
  String get coreSoundCough => '咳';

  @override
  String get coreSoundTalking => '寝言';

  @override
  String get coreSoundNoise => '物音';

  @override
  String coreSoundHeard(String sound) {
    return '$sound、検出あり';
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
    return '$name $time、$note';
  }

  @override
  String get coreHoldLabel => '長押しで夜を終える';

  @override
  String get coreHoldHint => '長押しで終了';

  @override
  String get coreHoldDone => 'おはようございます';

  @override
  String get coreHoldKeep => 'そのまま押し続けて…';

  @override
  String get coreClipDelete => '削除';

  @override
  String coreClipPlayed(String position, String length) {
    return '$length中$positionを再生';
  }

  @override
  String get coreClipPrevious => '前のクリップ';

  @override
  String get coreClipNext => '次のクリップ';

  @override
  String get corePause => '一時停止';

  @override
  String get corePlay => '再生';

  @override
  String get coreClose => '閉じる';

  @override
  String get coreBack => '戻る';

  @override
  String get coreSettings => '設定';

  @override
  String get coreTurnOn => 'オンにする';

  @override
  String get corePlacementLabel => '枕元のマットレスの上に、画面を下にして置いたスマートフォン';

  @override
  String get coreTabTonight => '今夜';

  @override
  String get coreTabJournal => '日誌';

  @override
  String get coreTabInsights => 'インサイト';

  @override
  String get coreTabSounds => 'サウンド';

  @override
  String get coreScoreNone => 'スコアなし。';

  @override
  String coreScoreNoneReason(String reason) {
    return 'スコアなし。$reason';
  }

  @override
  String coreScore(int score) {
    return 'スコア $score';
  }

  @override
  String coreScoreWord(int score, String word) {
    return 'スコア $score、$word';
  }

  @override
  String get coreSounds => 'サウンド';

  @override
  String get coreSoundsNone => '音：なし';

  @override
  String coreSoundsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '音：夜間に$count件',
    );
    return '$_temp0';
  }

  @override
  String get corePlayMusic => '音楽を再生';

  @override
  String get coreMuteMusic => '音楽をミュート';

  @override
  String coreProgressSteps(int done, int steps) {
    return '$stepsステップ中$done';
  }

  @override
  String get coreMetricNoValue => '値なし';

  @override
  String get coreMetricBetter => '改善';

  @override
  String get coreMetricWorse => '悪化';

  @override
  String get coreHours => '時間';

  @override
  String get coreMinutes => '分';

  @override
  String get coreHoursUnit => '時間';

  @override
  String get coreMinutesUnit => '分';

  @override
  String get coreAmPm => '午前または午後';

  @override
  String get coreMoodAwful => '最悪';

  @override
  String get coreMoodPoor => 'いまいち';

  @override
  String get coreMoodOkay => 'まあまあ';

  @override
  String get coreMoodGood => '良い';

  @override
  String get coreMoodGreat => '最高';

  @override
  String get coreMoodLabel => '気分はどうですか';

  @override
  String coreTimeRange(String start, String end) {
    return '$start～$end';
  }

  @override
  String get coreDeleteNightTitle => 'この夜を削除しますか？';

  @override
  String coreDeleteNightMessage(String day, String times) {
    return '$day、$times。元に戻すことはできません。';
  }

  @override
  String get coreDeleteNight => '夜を削除';

  @override
  String get coreKeepIt => '残す';

  @override
  String coreSunsetAt(String time) {
    return '日の入り $time';
  }

  @override
  String coreSunriseAt(String time) {
    return '日の出 $time';
  }

  @override
  String coreBpm(int bpm) {
    return '$bpm bpm';
  }

  @override
  String get coreSunset => '日の入り';

  @override
  String get coreSunrise => '日の出';

  @override
  String coreSunsetTime(String time) {
    return '日の入り $time';
  }

  @override
  String coreSunriseTime(String time) {
    return '日の出 $time';
  }

  @override
  String get corePuffIdle => 'Puff、ひと休み';

  @override
  String get corePuffSleepy => 'Puff、ねむそう';

  @override
  String get corePuffAsleep => 'Puff、ねむっている';

  @override
  String get corePuffWaking => 'Puff、目覚め中';

  @override
  String get corePuffHappy => 'Puff、うれしそう';

  @override
  String get corePuffConcerned => 'Puff、心配そう';

  @override
  String get corePuffCelebrating => 'Puff、お祝い中';

  @override
  String get coreSleepWaveWaves => '眠りは約90分ごとの波のように訪れます。';

  @override
  String get coreSleepWaveLightDeep => '浅く、深く、そしてまた浅く。';

  @override
  String get coreSleepWaveHeavy => '深い眠りから目覚めると、体が重く感じます。';

  @override
  String coreSleepWaveWakeUpBy(String time) {
    return '$timeまでに目覚めます。夜はそのまま流れていきます。';
  }

  @override
  String coreSleepWaveValley(String time) {
    return 'ふつうのアラームが$timeに鳴ると、深い谷にあたってしまいます。';
  }

  @override
  String coreSleepWaveWaits(String time) {
    return '$timeからは、いちばん眠りが浅い瞬間を待ちます。';
  }

  @override
  String get coreSleepWaveEarly => '少し早めでも浅い眠りのうちなら、睡眠を失うのではなく、より良い朝になります。';

  @override
  String get coreSleepWaveWhatIf => 'もしも';

  @override
  String coreSleepWavePlain(String time) {
    return 'ふつうの$timeのアラーム：ぼんやり';
  }

  @override
  String get coreSleepWavePlainAlarm => 'ふつうのアラーム';

  @override
  String coreSleepWaveWakeBy(String time) {
    return '$timeまでに起床';
  }

  @override
  String get coreSleepWaveLight => '浅い';

  @override
  String get coreSleepWaveDeep => '深い';

  @override
  String get coreSleepWaveCycle => '約90分';

  @override
  String get coreTourPhoneRests => 'スマートフォンは枕元のマットレスの上に置きます。';

  @override
  String get coreTourFeelsBreathing => '規則正しい呼吸や小さな動きを感じ取ります。';

  @override
  String get coreTourBecomeStages => 'それが睡眠ステージになります：浅い、深い、覚醒。';

  @override
  String get coreTourMicrophone => 'マイクは夜の音も聞いています。';

  @override
  String get coreTourSoundsKinds => 'いびき、咳、寝言のひとこと。';

  @override
  String get coreTourEachLands => 'それぞれがその時刻に、夜の記録に残ります。';

  @override
  String get coreTourBreathing => '呼吸、動き';

  @override
  String get coreTourStages => 'ステージ';

  @override
  String get coreTapToSkip => 'タップしてスキップ';

  @override
  String get coreTourNightTitle => '金曜日の夜';

  @override
  String get coreTourScoreWord => '良い';

  @override
  String get coreTourSource => 'スマートフォン・ステージは推定';

  @override
  String get coreTourHowWeMeasure => '計測のしくみ';

  @override
  String coreTourInBed(String duration) {
    return 'ベッドで$duration';
  }

  @override
  String coreClips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のクリップ',
    );
    return '$_temp0';
  }

  @override
  String get coreTourTimeAsleep => '睡眠時間';

  @override
  String get coreTourFellAsleepIn => '入眠までの時間';

  @override
  String get coreTourEfficiency => '睡眠効率';

  @override
  String get coreTourWokeUp => '目覚めた回数';

  @override
  String coreTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count回',
    );
    return '$_temp0';
  }

  @override
  String get coreSkip => 'スキップ';

  @override
  String get coreAllSounds => 'すべてのサウンド';

  @override
  String get coreOrbCloseLevel => '音量調整を閉じる';

  @override
  String get coreOrbSetLevel => '音量を調整';

  @override
  String coreOrbDownloading(String name) {
    return '$name、ダウンロード中';
  }

  @override
  String coreOrbInMix(String name) {
    return '$name、ミックスに追加済み';
  }

  @override
  String coreOrbNotInMix(String name) {
    return '$name、ミックスに未追加';
  }

  @override
  String coreOrbVolume(String name) {
    return '$nameの音量';
  }

  @override
  String get coreHowOften => '頻度';

  @override
  String coreHowOftenOf(int n, int count) {
    return '頻度、$count段階中$n';
  }

  @override
  String get feedbackTitle => 'ヘルプとフィードバック';

  @override
  String get feedbackMessage => 'メッセージ';

  @override
  String get feedbackMessageHint => '起きたことや、ご要望をお聞かせください…';

  @override
  String get feedbackEmail => '返信先のメールアドレス';

  @override
  String get feedbackNote => 'より早くお手伝いできるよう、アプリのバージョン、デバイス、アカウントIDを添えて送信します。';

  @override
  String get feedbackSend => '送信';

  @override
  String get feedbackSent => 'ありがとうございます！メッセージを送信しました。';

  @override
  String get feedbackFailed => 'メッセージを送信できませんでした。もう一度お試しください。';

  @override
  String get feedbackOffline => 'インターネットに接続されていません';

  @override
  String get feedbackEmptyMessage => 'まずメッセージを書いてください';

  @override
  String get feedbackBadEmail => '有効なメールアドレスを入力するか、空欄のままにしてください';

  @override
  String get feedbackEmailHint => 'you@example.com';

  @override
  String formatMinutes(int minutes) {
    return '$minutes分';
  }

  @override
  String formatHours(int hours) {
    return '$hours時間';
  }

  @override
  String formatHoursMinutes(int hours, int minutes) {
    return '$hours時間$minutes分';
  }

  @override
  String get gateUpdateRequiredTitle => 'アップデートが必要です';

  @override
  String get gateUpdateRequiredMessage =>
      'このバージョンのGoodNightはサポートが終了しました。引き続き夜を記録するには、アップデートしてください。';

  @override
  String get gateUpdate => 'アップデート';

  @override
  String get gateMaintenanceTitle => 'メンテナンス中';

  @override
  String get gateMaintenanceMessage => '改善作業を行っています。しばらくしてからもう一度お試しください。';

  @override
  String get gateTryAgain => 'もう一度試す';

  @override
  String get gateChecking => '確認中';

  @override
  String get gateUpdateAvailableTitle => '新しいバージョンがあります';

  @override
  String get gateUpdateAvailableMessage =>
      'GoodNightをアップデートして、最新の修正と改善をご利用ください。';

  @override
  String get gateLater => 'あとで';

  @override
  String get hapticsNotSaved => '触覚フィードバックの設定を保存できませんでした。';

  @override
  String get hapticsTitle => '触覚フィードバック';

  @override
  String get hapticsSubtitle => '大事な場面で小さく振動します';

  @override
  String healthNotReached(String source) {
    return '$sourceに接続できませんでした。';
  }

  @override
  String get healthRowSubtitle => 'ウォッチで記録した夜';

  @override
  String get healthNotInstalled => '未インストール';

  @override
  String get healthOff => 'オフ';

  @override
  String get healthNoData => 'まだデータなし';

  @override
  String get healthReading => '読み込み中';

  @override
  String get healthOpenHealthApp => 'ヘルスケアAppを開く';

  @override
  String get healthOpenHealthConnect => 'Health Connectを開く';

  @override
  String get healthReadsSleep => '睡眠とそのステージ';

  @override
  String get healthReadsHeart => '心拍数と心拍変動';

  @override
  String get healthReadsBreathing => '呼吸数と血中酸素';

  @override
  String get healthReadsTemperature => '手首皮膚温';

  @override
  String get healthReadsActivity => '歩数とワークアウト';

  @override
  String get healthOnlyReadsHealth => 'GoodNightは読み取るだけです。ヘルスケアに書き込むことはありません。';

  @override
  String get healthOnlyReadsHealthConnect =>
      'GoodNightは読み取るだけです。Health Connectに書き込むことはありません。';

  @override
  String get healthConnectNotInstalled => 'このスマートフォンにはまだHealth Connectがありません。';

  @override
  String get healthGetHealthConnect => 'Health Connectを入手';

  @override
  String get healthNothingFromHealth => 'ヘルスケアからはまだ何も届いていません。';

  @override
  String get healthNothingFromHealthConnect => 'Health Connectからはまだ何も届いていません。';

  @override
  String get healthNoDataIos =>
      'iOSは、何を許可したかをアプリに伝えません。睡眠を許可していれば、ウォッチで記録した次の夜が朝ここに表示されます。何も届かない場合は、ヘルスケアAppでGoodNightをオンにしてください。';

  @override
  String get healthNoDataAndroid =>
      'ウォッチのアプリが睡眠をHealth Connectに書き込んでいれば、次の夜が朝ここに表示されます。';

  @override
  String get healthOffMessage => 'ウォッチで記録した夜が、毎朝ステージとともに届きます。あわせて読み取るもの：';

  @override
  String healthConnect(String source) {
    return '$sourceに接続';
  }

  @override
  String get healthIosAsksNext => '次にiOSが許可を求めます。';

  @override
  String get healthHealthConnectAsksNext => '次にHealth Connectが許可を求めます。';

  @override
  String healthLastNight(String source) {
    return '昨夜のデータ：$source。';
  }

  @override
  String healthLastNightReadAt(String source, String time) {
    return '昨夜のデータ：$source、$timeに読み込み。';
  }

  @override
  String get insightsTitle => 'インサイト';

  @override
  String get insightsFailedTitle => '夜の記録を開けませんでした';

  @override
  String get insightsFailedMessage => 'このスマートフォンで問題が発生しました。';

  @override
  String get insightsTryAgain => 'もう一度試す';

  @override
  String get insightsWeek => '週';

  @override
  String get insightsMonth => '月';

  @override
  String get insightsPreviousWeek => '前の週';

  @override
  String get insightsPreviousMonth => '前の月';

  @override
  String get insightsNextWeek => '次の週';

  @override
  String get insightsNextMonth => '次の月';

  @override
  String insightsPeriodSameMonth(int firstDay, String last) {
    return '$firstDay日～$last';
  }

  @override
  String insightsPeriod(String first, String last) {
    return '$first～$last';
  }

  @override
  String insightsPeriodAcrossYears(
    String first,
    int firstYear,
    String last,
    int lastYear,
  ) {
    return '$firstYear年$first～$lastYear年$last';
  }

  @override
  String insightsNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count夜',
    );
    return '$_temp0';
  }

  @override
  String insightsPeriodNightsAgainst(int count, String period) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count夜',
    );
    return '$_temp0・$periodと比較';
  }

  @override
  String insightsNightsToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'あと$count夜',
    );
    return '$_temp0';
  }

  @override
  String insightsFewNightsWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '今週は$count夜だけです',
      zero: '今週は夜の記録がありません',
    );
    return '$_temp0';
  }

  @override
  String insightsFewNightsMonth(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '今月は$count夜だけです',
      zero: '今月は夜の記録がありません',
    );
    return '$_temp0';
  }

  @override
  String get insightsFirstWeekMessage => '3夜分の記録がたまると、最初の週がここに表示されます。';

  @override
  String get insightsFirstMonthMessage => '3夜分の記録がたまると、最初の月がここに表示されます。';

  @override
  String get insightsWeekNeedsNights => '週を表示するには3夜分の記録が必要です。';

  @override
  String get insightsMonthNeedsNights => '月を表示するには3夜分の記録が必要です。';

  @override
  String get insightsScore => 'スコア';

  @override
  String get insightsAverage => '平均';

  @override
  String get insightsTimeAsleep => '睡眠時間';

  @override
  String get insightsScoreSemantic => '夜ごとのスコア';

  @override
  String insightsScoreSemanticAverage(int average) {
    return '夜ごとのスコア、平均$average';
  }

  @override
  String get insightsTimeAsleepSemantic => '夜ごとの睡眠時間と目標の比較';

  @override
  String get insightsScoreSameWeek => '前の週と同じ';

  @override
  String get insightsScoreSameMonth => '前の月と同じ';

  @override
  String insightsScoreChangeWeek(String change) {
    return '前の週と比べて$change';
  }

  @override
  String insightsScoreChangeMonth(String change) {
    return '前の月と比べて$change';
  }

  @override
  String get insightsGoalExact => '目標どおり';

  @override
  String insightsGoalUnder(String distance, String goal) {
    return '目標の$goalより$distance短い';
  }

  @override
  String insightsGoalOver(String distance, String goal) {
    return '目標の$goalより$distance長い';
  }

  @override
  String insightsGoalReached(int reached, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count夜',
    );
    return '$_temp0中$reached夜で目標を達成しました。';
  }

  @override
  String get insightsBedAndWake => '就寝と起床';

  @override
  String insightsTargets(String bed, String wake) {
    return '目標 $bed～$wake';
  }

  @override
  String insightsClockRange(String start, String end) {
    return '$start～$end';
  }

  @override
  String get insightsOnAverage => '平均';

  @override
  String insightsBedWakeSemantic(String bed, String wake) {
    return '夜ごとの就寝・起床時刻、平均$bed～$wake';
  }

  @override
  String get insightsSunTitle => '就寝、起床と太陽';

  @override
  String insightsDaylightLength(String length) {
    return '日照 $length';
  }

  @override
  String insightsSunSemantic(String sunset, String sunrise) {
    return '夜ごとの就寝・起床時刻と日照の比較、日の入り$sunset、日の出$sunrise';
  }

  @override
  String get insightsAsleep => '睡眠';

  @override
  String get insightsDaylight => '日照';

  @override
  String get insightsWakeAroundSunrise => '日の出のころに目覚めています。';

  @override
  String insightsWakeBeforeSunrise(String duration) {
    return '日の出の約$duration前に目覚めています。';
  }

  @override
  String insightsWakeAfterSunrise(String duration) {
    return '日の出の約$duration後に目覚めています。';
  }

  @override
  String insightsDaysAsLong(String day) {
    return '日の長さは$dayと同じです。';
  }

  @override
  String insightsDaysShorter(String duration, String day) {
    return '日の長さは$dayより$duration短くなっています。';
  }

  @override
  String insightsDaysLonger(String duration, String day) {
    return '日の長さは$dayより$duration長くなっています。';
  }

  @override
  String insightsDayInYear(String day, int year) {
    return '$year年$day';
  }

  @override
  String get insightsRegularity => '規則性';

  @override
  String get insightsBedSpread => '就寝時刻のばらつき';

  @override
  String get insightsWakeSpread => '起床時刻のばらつき';

  @override
  String insightsSpreadValue(String duration) {
    return '± $duration';
  }

  @override
  String get insightsSpreadSame => '前と同じくらい安定';

  @override
  String insightsSpreadSteadier(String duration) {
    return '$duration安定';
  }

  @override
  String insightsSpreadLessSteady(String duration) {
    return '$duration不安定';
  }

  @override
  String get insightsSpreadNote => 'ふだんの夜に、平均の時刻からどれくらいずれるかを示します。';

  @override
  String get insightsStages => 'ステージ';

  @override
  String insightsStagesNote(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count夜',
    );
    return '$_temp0・平均的な夜';
  }

  @override
  String get insightsSleepDebt => '睡眠負債';

  @override
  String get insightsDebtLastDays => '過去14日間';

  @override
  String get insightsDebtOverLastDays => '過去14日間';

  @override
  String get insightsDebtOverTheseDays => 'この14日間';

  @override
  String insightsDebtSemanticLastDays(String debt) {
    return '過去14日間の睡眠負債：$debt';
  }

  @override
  String insightsDebtSemanticPeriod(String period, String debt) {
    return '$periodの睡眠負債：$debt';
  }

  @override
  String insightsDebtNote(String goal) {
    return '$goalに届かない夜は負債が増え、超えた夜は少し返済されます。';
  }

  @override
  String get insightsFactors => '要因';

  @override
  String get insightsLast90Days => '過去90日間';

  @override
  String get insightsFactorsWaiting => '過去90日間で、その要因がある夜とない夜がそれぞれ5夜そろうと表示されます。';

  @override
  String get insightsFactorsIntro =>
      'それぞれの要因がある夜とない夜の比較です。原因ではなく、起きたことだけを示します。';

  @override
  String get insightsFactorBarsScore => 'バー：その夜のスコアと、ない夜の比較。タップすると詳細が読めます。';

  @override
  String get insightsFactorBarsTimeAsleep =>
      'バー：その夜の睡眠時間（分）と、ない夜の比較。タップすると詳細が読めます。';

  @override
  String get insightsFactorActiveDay => '活動的な日';

  @override
  String get insightsFactorWorkout => 'ワークアウト';

  @override
  String get insightsFactorLateWorkout => '遅い時間のワークアウト';

  @override
  String get insightsTagCaffeineLate => '遅い時間のカフェイン';

  @override
  String get insightsTagAlcohol => 'お酒';

  @override
  String get insightsTagLateMeal => '遅い食事';

  @override
  String get insightsTagExercise => '運動';

  @override
  String get insightsTagStress => 'ストレス';

  @override
  String get insightsTagScreenInBed => 'ベッドで画面';

  @override
  String get insightsTagNap => '昼寝';

  @override
  String get insightsTagUnwell => '体調不良';

  @override
  String get insightsTagInSentenceCaffeineLate => '遅い時間のカフェイン';

  @override
  String get insightsTagInSentenceAlcohol => 'お酒';

  @override
  String get insightsTagInSentenceLateMeal => '遅い食事';

  @override
  String get insightsTagInSentenceExercise => '運動';

  @override
  String get insightsTagInSentenceStress => 'ストレス';

  @override
  String get insightsTagInSentenceScreenInBed => 'ベッドで画面';

  @override
  String get insightsTagInSentenceNap => '昼寝';

  @override
  String get insightsTagInSentenceUnwell => '体調不良';

  @override
  String get insightsNightsWithCaffeineLate => '遅い時間にカフェインをとった';

  @override
  String get insightsNightsWithAlcohol => 'お酒を飲んだ';

  @override
  String get insightsNightsWithLateMeal => '遅い時間に食事をした';

  @override
  String get insightsNightsWithExercise => '運動をした';

  @override
  String get insightsNightsWithStress => 'ストレスがあった';

  @override
  String get insightsNightsWithScreenInBed => 'ベッドで画面を見た';

  @override
  String get insightsNightsAfterNap => '昼寝をした';

  @override
  String get insightsNightsWhenUnwell => '体調が悪かった';

  @override
  String get insightsNightsAfterActiveDay => '活動的な日を過ごした';

  @override
  String get insightsNightsAfterWorkout => 'ワークアウトをした';

  @override
  String get insightsNightsAfterLateWorkout => '遅い時間にワークアウトをした';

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
      other: '$count夜',
    );
    String _temp1 = intl.Intl.selectLogic(score, {
      'lower': 'スコアが$points低く',
      'higher': 'スコアが$points高く',
      'other': 'スコアは同じで',
    });
    String _temp2 = intl.Intl.selectLogic(slept, {
      'less': '睡眠時間は$duration短くなりました',
      'more': '睡眠時間は$duration長くなりました',
      'other': '睡眠時間は同じでした',
    });
    return '$nights$_temp0は、$_temp1、$_temp2。';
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
      other: '$count夜',
    );
    String _temp1 = intl.Intl.selectLogic(score, {
      'lower': 'スコアが$points低く',
      'higher': 'スコアが$points高く',
      'other': 'スコアは同じで',
    });
    String _temp2 = intl.Intl.selectLogic(slept, {
      'less': '睡眠時間は$duration短くなりました',
      'more': '睡眠時間は$duration長くなりました',
      'other': '睡眠時間は同じでした',
    });
    return '$sourceより。$nights$_temp0は、$_temp1、$_temp2。';
  }

  @override
  String insightsFactorProgressWith(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total夜',
    );
    return 'ある夜：$_temp0中$count';
  }

  @override
  String insightsFactorProgressWithout(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total夜',
    );
    return 'ない夜：$_temp0中$count';
  }

  @override
  String insightsGatheringOne(String first) {
    return '$firstは、まだ夜の記録を集めています。';
  }

  @override
  String insightsGatheringTwo(String first, String second) {
    return '$firstと$secondは、まだ夜の記録を集めています。';
  }

  @override
  String insightsGatheringMore(String first, String second, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count個のタグ',
    );
    return '$first、$second、ほか$_temp0は、まだ夜の記録を集めています。';
  }

  @override
  String get journalTitle => '日誌';

  @override
  String get journalAddNight => '夜を追加';

  @override
  String get journalDeleteFailed => '夜を削除できませんでした。もう一度お試しください。';

  @override
  String get journalLoadFailedTitle => '夜の記録を開けませんでした';

  @override
  String get journalLoadFailedMessage => 'このスマートフォンで問題が発生しました。';

  @override
  String get journalTryAgain => 'もう一度試す';

  @override
  String get journalEmptyTitle => 'まだ夜の記録がありません';

  @override
  String get journalEmptyMessage => '毎朝ひとつずつ、夜の記録がここにたまっていきます。';

  @override
  String journalMonthAverages(int score, String duration) {
    return '平均 $score・$duration';
  }

  @override
  String get journalDelete => '削除';

  @override
  String get journalManual => '手動';

  @override
  String get journalEditNight => '夜を編集';

  @override
  String get journalAddNightMessage => '就寝・起床時刻から部分的なスコアを出します。';

  @override
  String get journalEditNightMessage => '手動で追加・部分スコア';

  @override
  String get journalSave => '保存';

  @override
  String get journalDeleteNight => '夜を削除';

  @override
  String get journalWakeNotAfterBed => '起床時刻は就寝時刻より後にしてください';

  @override
  String journalTooLong(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '1夜は最長$hours時間までです',
    );
    return '$_temp0';
  }

  @override
  String get journalInFuture => 'この夜はまだ終わっていません';

  @override
  String get journalWokeUpOn => '起床した日';

  @override
  String journalDayTaken(String day) {
    return '$dayの夜はすでにあります';
  }

  @override
  String get journalOpenIt => '開く';

  @override
  String get journalBedTime => '就寝時刻';

  @override
  String get journalWakeTime => '起床時刻';

  @override
  String journalInBed(String duration) {
    return 'ベッドで$duration';
  }

  @override
  String get journalSaveFailed => '夜を保存できませんでした。もう一度お試しください。';

  @override
  String get journalWokeUpOnMessage => '夜は起床した日に記録されます。';

  @override
  String get journalDone => '完了';

  @override
  String get journalToday => '今日';

  @override
  String get journalYesterday => '昨日';

  @override
  String get languageTitle => '言語';

  @override
  String get languagePhone => 'スマートフォンの言語';

  @override
  String languagePhoneNow(String language) {
    return 'スマートフォンの言語（$language）';
  }

  @override
  String get languageSaveFailed => '言語を保存できませんでした。';

  @override
  String get nightTagCaffeineLate => '遅いカフェイン';

  @override
  String get nightTagAlcohol => 'お酒';

  @override
  String get nightTagLateMeal => '遅い食事';

  @override
  String get nightTagExercise => '運動';

  @override
  String get nightTagStress => 'ストレス';

  @override
  String get nightTagScreenInBed => 'ベッドで画面';

  @override
  String get nightTagNap => '昼寝';

  @override
  String get nightTagUnwell => '体調不良';

  @override
  String get nightTargetsReadFailed => '睡眠の目標を読み込めませんでした。';

  @override
  String get nightTargetsSaveFailed => '睡眠の目標を保存できませんでした。';

  @override
  String get nightSettingsSection => '睡眠';

  @override
  String get nightSleepGoal => '睡眠時間の目標';

  @override
  String get nightWakeUpBy => '起床時刻';

  @override
  String nightWakeOutOfRange(String earliest, String latest) {
    return '起床時刻は$earliestから$latestのあいだで選べます。';
  }

  @override
  String nightGoalTooLong(String longest) {
    return '睡眠時間の目標は最長$longestです。';
  }

  @override
  String get nightBed => '就寝';

  @override
  String get nightBedSubtitle => '目標とスマート起床から算出';

  @override
  String get nightSave => '保存';

  @override
  String nightActivityWakeUpBy(String time) {
    return '$timeまでに起床';
  }

  @override
  String nightActivitySmartFrom(String time) {
    return '$timeからスマート起床';
  }

  @override
  String get nightActivitySnoozed => 'スヌーズ中';

  @override
  String nightActivityRingsAgainAt(String time) {
    return '$timeにもう一度鳴ります';
  }

  @override
  String get nightActivityGoodMorning => 'おはようございます';

  @override
  String nightActivityWakeUpByRangAt(String wake, String rang) {
    return '$wakeまでに起床・$rangに鳴りました';
  }

  @override
  String get nightActivityTapToEnd => 'タップして夜を終了';

  @override
  String nightActivitySnooze(String duration) {
    return 'スヌーズ $duration';
  }

  @override
  String get nightActivityStop => '停止';

  @override
  String get onboardingContinue => '続ける';

  @override
  String get onboardingNotNow => '今はしない';

  @override
  String get onboardingTryAgain => 'もう一度試す';

  @override
  String get onboardingSave => '保存';

  @override
  String get onboardingBack => '戻る';

  @override
  String get onboardingHaveAccount => 'アカウントをお持ちの方';

  @override
  String onboardingSystemAsksNext(String system) {
    return '次に$systemが許可を求めます。';
  }

  @override
  String get onboardingStoreAppleHealth => 'Apple Health';

  @override
  String get onboardingStoreHealthApp => 'ヘルスケア';

  @override
  String get onboardingStoreHealthConnect => 'Health Connect';

  @override
  String get onboardingFinishSignInFailed => 'サインインを完了できませんでした。';

  @override
  String get onboardingWelcomeTitle => '眠りを、やさしく計測';

  @override
  String get onboardingWelcomeBody =>
      'Puffがあなたと一緒に夜のことを学んでいきます。いくつかの質問に答えれば、今夜から始められます。';

  @override
  String get onboardingWelcomeStart => 'はじめる';

  @override
  String get onboardingReasonsTitle => 'GoodNightを使う理由は？';

  @override
  String get onboardingReasonsSubtitle => '当てはまるものをすべて選んでください。それに合わせてプランを作ります。';

  @override
  String get onboardingReasonFallingAsleep => '寝つき';

  @override
  String get onboardingReasonSleepingThrough => '朝までぐっすり眠る';

  @override
  String get onboardingReasonWakingRested => 'すっきり目覚める';

  @override
  String get onboardingReasonUnderstandingSleep => '自分の睡眠を知る';

  @override
  String get onboardingReasonSnoring => 'いびき';

  @override
  String get onboardingFactorsTitle => '睡眠に影響しているものは？';

  @override
  String get onboardingFactorsSubtitle =>
      '当てはまるものを選んでください。ヒントやPuffが聞き取る音は、ここから決まります。';

  @override
  String get onboardingFactorStress => 'ストレス';

  @override
  String get onboardingFactorSnoring => 'いびき';

  @override
  String get onboardingFactorLateScreens => '夜遅くの画面';

  @override
  String get onboardingFactorIrregularSchedule => '不規則な生活';

  @override
  String get onboardingFactorRacingThoughts => '考えごと';

  @override
  String get onboardingFactorTemperature => '温度';

  @override
  String get onboardingFactorPartner => 'パートナー';

  @override
  String get onboardingFactorChildren => '子ども';

  @override
  String get onboardingFactorPet => 'ペット';

  @override
  String get onboardingFactorNoise => '騒音';

  @override
  String get onboardingFactorBathroomBreaks => '夜中のトイレ';

  @override
  String get onboardingFactorCaffeine => 'カフェイン';

  @override
  String get onboardingFactorAlcohol => 'お酒';

  @override
  String get onboardingSexTitle => '性別を教えてください';

  @override
  String get onboardingSexSubtitle =>
      '睡眠は生涯を通じて、人によって異なる形で変化します。この情報はインサイトの調整にのみ使います。';

  @override
  String get onboardingSexFemale => '女性';

  @override
  String get onboardingSexMale => '男性';

  @override
  String get onboardingSexNotSaid => '回答しない';

  @override
  String get onboardingAgeTitle => '年齢を教えてください';

  @override
  String get onboardingAgeSubtitle => '必要な睡眠の量は年齢によって変わります。';

  @override
  String onboardingAgeUnit(int age) {
    String _temp0 = intl.Intl.pluralLogic(age, locale: localeName, other: '歳');
    return '$_temp0';
  }

  @override
  String get onboardingAgeNotSaid => '回答しない';

  @override
  String get onboardingConsentTitle => 'あなたの睡眠データ';

  @override
  String get onboardingConsentProcessTitle => '処理するデータ';

  @override
  String onboardingConsentProcessBody(String store) {
    return '夜間の体の動きと部屋の音、あなたの回答、そして許可した場合は$storeのデータ。';
  }

  @override
  String get onboardingConsentWhereTitle => 'データの行き先';

  @override
  String get onboardingConsentWhereBody =>
      '毎晩の記録はアカウントにバックアップされ、GoodNightの睡眠モデルの学習に役立てられます。「クリップを保存」をオフにしても、夜の音の短い録音が学習に送られます。技術的なメモも送られます。アプリが開いていた時間や音を鳴らした時間、通話などによる中断、スマートフォンの音量などです。';

  @override
  String get onboardingConsentAnalyticsTitle => '利用状況とクラッシュレポートはオンです';

  @override
  String onboardingConsentAnalyticsBody(String store) {
    return '名前ではなく、ランダムなIDにひも付けられます。同意すると、スマートフォンで計測した夜の結果と各夜の記録元も含まれますが、$storeの値や録音は一切含みません。設定でオフにできます。';
  }

  @override
  String get onboardingConsentAgree => '同意して続ける';

  @override
  String get onboardingConsentPolicy => 'プライバシーポリシーを読む';

  @override
  String get onboardingConsentReadOn => '続きを読む';

  @override
  String get onboardingConsentNotReady =>
      'まだ決められませんか？同意するまで、回答はこのスマートフォンにだけ保存されます。';

  @override
  String get onboardingConsentFailed => '同意を保存できませんでした。もう一度お試しください。';

  @override
  String get onboardingHealthPastTitle => 'これまでの夜';

  @override
  String onboardingHealthPastBody(String store) {
    return 'GoodNightは$storeにすでにある夜の記録を読み取り、そこからプランを作ります。';
  }

  @override
  String get onboardingHealthStagesTitle => 'ウォッチから睡眠ステージを';

  @override
  String get onboardingHealthStagesBodyApple =>
      'Apple Watchを着けて寝れば、睡眠ステージと心拍数も加わります。';

  @override
  String get onboardingHealthStagesBodyAndroid =>
      'ウォッチやバンドを着けて寝れば、睡眠ステージと心拍数も加わります。';

  @override
  String get onboardingHealthReadOnlyTitle => '読み取りのみ';

  @override
  String get onboardingHealthReadOnlyBody =>
      'ウォッチがなくても大丈夫。GoodNightはウォッチなしでも使えます。';

  @override
  String onboardingHealthAllow(String store) {
    return '$storeを許可';
  }

  @override
  String get onboardingSleepSoFarTitle => 'これまでの睡眠';

  @override
  String onboardingSleepSoFarSubtitle(String store) {
    return '$storeのデータです。時刻をタップすると変更できます。';
  }

  @override
  String get onboardingSleepSoFarConfirm => 'これで合っています';

  @override
  String get onboardingUsualSleepTitle => 'ふだんは何時に寝ますか？';

  @override
  String get onboardingUsualSleepSubtitle => 'あとでいつでも変更できます。';

  @override
  String onboardingNoHistory(String store) {
    return '$storeにはまだ睡眠の記録がないので、ふだんの時刻から始めましょう。';
  }

  @override
  String get onboardingBedTime => '就寝時刻';

  @override
  String get onboardingWakeTime => '起床時刻';

  @override
  String onboardingGoalLine(String goal) {
    return '睡眠$goal・あなたの目標';
  }

  @override
  String get onboardingGoalNote => '設定でいつでも変更できます。';

  @override
  String onboardingHealthNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '直近$count夜',
      one: '昨夜',
    );
    return '$_temp0';
  }

  @override
  String onboardingHealthSource(String store, String source) {
    return '$store・$source';
  }

  @override
  String get onboardingInBedOnAverage => 'ベッドにいた平均時間';

  @override
  String get onboardingUsualBedTime => 'ふだんの就寝時刻';

  @override
  String get onboardingUsualWakeTime => 'ふだんの起床時刻';

  @override
  String onboardingChartNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '直近$count夜',
      one: '昨夜',
    );
    return '$_temp0';
  }

  @override
  String onboardingChartSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '直近$count夜の就寝・起床時刻',
      one: '昨夜の就寝・起床時刻',
    );
    return '$_temp0';
  }

  @override
  String onboardingHealthSays(String time) {
    return 'ヘルスケアのデータでは$timeです。実感に近いものを選んでください。';
  }

  @override
  String onboardingTimeSemantics(String label, String time) {
    return '$label、$time';
  }

  @override
  String get onboardingWatchTitle => '寝るときにウォッチを着けていますか？';

  @override
  String onboardingWatchSubtitle(String store) {
    return 'GoodNightは$storeから読み取ります。';
  }

  @override
  String get onboardingWatchPhoneOnly => 'いいえ、スマートフォンだけ';

  @override
  String get onboardingWatchApple => 'Apple Watch';

  @override
  String get onboardingWatchOther => 'ほかのウォッチやバンド';

  @override
  String get onboardingWatchAny => 'ウォッチやバンド';

  @override
  String get onboardingWatchNote => 'ウォッチがある場合、睡眠ステージはウォッチから、音はスマートフォンから取得します。';

  @override
  String get onboardingTourMorningTitle => '毎朝、短いリプレイ';

  @override
  String get onboardingTourMorningBody => '夜が数秒で再生され、そのあとレポートが表示されます。';

  @override
  String get onboardingListeningFailed => '部屋の音を聞き取れませんでした。';

  @override
  String get onboardingListeningTitle => '部屋の音を聞いてみましょう';

  @override
  String get onboardingListeningTryIt =>
      '試しに何か話すか、手をたたいてみてください。レベルが上がるのがわかります。';

  @override
  String get onboardingListeningAllow => 'マイクを許可';

  @override
  String get onboardingListeningRefusedTitle => 'Puffに部屋の音が聞こえません';

  @override
  String get onboardingListeningRefusedBody =>
      'マイクがないと、スマートフォンは夜の音を聞き取れません。あとで設定から許可できます。';

  @override
  String get onboardingListeningPrompt => '咳をしたり、話したり、音を立ててみてください。';

  @override
  String get onboardingRoomLevelUnknown => '部屋の音量は不明';

  @override
  String onboardingRoomLevel(int level) {
    String _temp0 = intl.Intl.pluralLogic(
      level,
      locale: localeName,
      other: '部屋の音量 $levelデシベル',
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
  String get onboardingOpenSettings => '設定を開く';

  @override
  String onboardingRoomRests(int level) {
    return '部屋の静かなときの音量は$level dB';
  }

  @override
  String get onboardingRoomRestsNote => '夜間、Puffはそれを超える音を記録します。';

  @override
  String get onboardingAlarmSaveFailed => 'アラームを保存できませんでした。';

  @override
  String get onboardingWakeUpBy => '起床時刻';

  @override
  String onboardingWakeUpBySemantics(String time) {
    return '$timeまでに起床';
  }

  @override
  String get onboardingWindowOff => 'オフ';

  @override
  String onboardingAlarmAtWake(String wake) {
    return '深い眠りの最中でも$wakeに鳴ります。';
  }

  @override
  String onboardingAlarmBetween(String from, String wake) {
    return '$fromから$wakeのあいだ、いちばん眠りが浅いときに鳴ります。';
  }

  @override
  String onboardingBedStays(String bed, String goal) {
    return '$goal眠れるよう、就寝時刻は$bedのままです。';
  }

  @override
  String onboardingBedMoves(String bed, String goal) {
    return '$goal眠れるよう、就寝時刻を$bedに変更します。';
  }

  @override
  String onboardingNeverAfter(String wake) {
    return '$wakeより遅く鳴ることはありません。';
  }

  @override
  String get onboardingSetAlarm => 'アラームを設定';

  @override
  String get onboardingWakeSheetMessage => 'スマート起床は早めに鳴ることはあっても、遅れることはありません。';

  @override
  String onboardingWakeOutOfRange(String earliest, String latest) {
    return '起床時刻は$earliestから$latestのあいだで選べます。';
  }

  @override
  String onboardingBedOutOfRange(String earliest, String latest) {
    return '就寝時刻は$earliestから$latestのあいだで選べます。';
  }

  @override
  String get onboardingFirstMixTitle => '流れていたのはこの音です。';

  @override
  String get onboardingFirstMixBody =>
      '自分好みにしましょう。サウンドをドラッグして出し入れし、タップして音量を調整します。すぐに聞こえて、最初のミックスとして保存されます。';

  @override
  String get onboardingNudgeOff => '就寝前のお知らせはオフ';

  @override
  String get onboardingNudgeTitle => '寝る前のお知らせ';

  @override
  String onboardingNudgeNoteTitle(String time) {
    return '$timeにそっとお知らせ';
  }

  @override
  String onboardingNudgeLeadHalfHour(String bed) {
    return '就寝時刻$bedの30分前。';
  }

  @override
  String onboardingNudgeLeadHour(String bed) {
    return '就寝時刻$bedの1時間前。';
  }

  @override
  String onboardingNudgeLeadMinutes(int minutes, String bed) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '就寝時刻$bedの$minutes分前。',
    );
    return '$_temp0';
  }

  @override
  String get onboardingNudgeOnlyTitle => 'これだけ';

  @override
  String get onboardingNudgeOnlyBody => 'ニュースや広告は送りません。設定したお知らせだけです。';

  @override
  String get onboardingNudgeChangeTitle => 'いつでも変更可能';

  @override
  String get onboardingNudgeChangeBody => '設定からいつでも時刻を変えたり、オフにしたりできます。';

  @override
  String get onboardingNudgeAllow => '通知を許可';

  @override
  String get onboardingNudgeDeclined => '今はお知らせなし。設定 › 通知からいつでもオンにできます。';

  @override
  String get onboardingNudgeOffTitle => '通知がオフです';

  @override
  String onboardingNudgeOffBody(String system, String time) {
    return 'アラームのときに通知をオフにしました。$systemの設定でオンにすると、$timeにお知らせが届きます。';
  }

  @override
  String get onboardingNudgeTurnOn => 'オンにする';

  @override
  String get onboardingLocationRealTitle => '本物の空';

  @override
  String get onboardingLocationRealBody => '今夜の景色は、あなたの日の入りとともに暮れ、日の出とともに明けます。';

  @override
  String get onboardingLocationMorningTitle => '朝の光';

  @override
  String get onboardingLocationMorningBody =>
      '毎朝、日が昇る時刻をお知らせするので、早めに日の光を浴びられます。';

  @override
  String get onboardingLocationSeasonsTitle => 'あなたの季節';

  @override
  String get onboardingLocationSeasonsBody => 'インサイトで、日の長さを睡眠と並べて表示します。';

  @override
  String get onboardingLocationFromZone => 'タイムゾーンから';

  @override
  String get onboardingLocationTitle => 'あなただけの空';

  @override
  String get onboardingLocationAllow => '位置情報を許可';

  @override
  String onboardingLocationPrivacy(String system) {
    return 'おおよその場所だけを使い、このスマートフォンの外には出ません。次に$systemが許可を求めます。';
  }

  @override
  String get onboardingLocationRefused =>
      'それでも大丈夫です。あとで設定 › 日の出・日の入りから位置情報を使えます。';

  @override
  String onboardingLocationRefusedCity(String city) {
    return 'それでも大丈夫です。日の出と日の入りはタイムゾーン（$city）から求めます。あとで設定 › 日の出・日の入りから位置情報を使えます。';
  }

  @override
  String onboardingLocationSkyLabel(String month, String dayLength) {
    return '$month・$dayLength';
  }

  @override
  String get onboardingBuildingTitle => 'プランを作成中';

  @override
  String get onboardingBuildingBody => 'あなたの回答をもとに、一歩ずつ。';

  @override
  String get onboardingSeeMyPlan => 'プランを見る';

  @override
  String onboardingPlanTargets(String wake, String goal) {
    return '起床$wake、睡眠$goal';
  }

  @override
  String onboardingPlanTargetsResult(String bed, String lightsOut) {
    return '$bedに就寝、$lightsOutまでに消灯';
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
      other: '$count件',
    );
    return '$first、$second、$thirdほか$_temp0';
  }

  @override
  String onboardingPlanConcernsResult(int count, String countWord) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'レポートで全$countWord項目を見守ります',
      two: 'レポートで両方を見守ります',
      one: 'レポートで見守ります',
    );
    return '$_temp0';
  }

  @override
  String onboardingPlanCountWord(String count) {
    String _temp0 = intl.Intl.selectLogic(count, {'other': '$count'});
    return '$_temp0';
  }

  @override
  String onboardingPlanRoomResult(int level) {
    return 'Puffは$level dBを超える音を記録します';
  }

  @override
  String onboardingPlanWatch(int count, String source) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$source、直近$count夜',
      one: '$source、昨夜',
    );
    return '$_temp0';
  }

  @override
  String onboardingPlanWatchAverage(String asleep) {
    return '平均$asleep';
  }

  @override
  String onboardingPlanWatchAverageGain(String asleep, String gain) {
    return '平均$asleep・あと$gain';
  }

  @override
  String onboardingPlanSunrise(String time) {
    return '現在地の日の出 $time';
  }

  @override
  String onboardingPlanSmartWindow(String from, String wake) {
    return 'スマート起床 $from～$wake';
  }

  @override
  String onboardingPlanWakeAt(String wake) {
    return '$wakeに起床';
  }

  @override
  String get onboardingConcernFallingAsleep => '寝つき';

  @override
  String get onboardingConcernWakingAtNight => '夜中に目が覚める';

  @override
  String get onboardingConcernWakingTired => '疲れが残る目覚め';

  @override
  String get onboardingConcernSnoring => 'いびき';

  @override
  String get onboardingConcernUnderstandingSleep => '自分の睡眠を知ること';

  @override
  String get onboardingConcernStress => 'ストレス';

  @override
  String get onboardingConcernLateScreens => '夜遅くの画面';

  @override
  String get onboardingConcernIrregularSchedule => '不規則な生活';

  @override
  String get onboardingConcernRacingThoughts => '考えごと';

  @override
  String get onboardingConcernTemperature => '部屋の温度';

  @override
  String get onboardingConcernPartner => 'パートナー';

  @override
  String get onboardingConcernChildren => '子ども';

  @override
  String get onboardingConcernPet => 'ペット';

  @override
  String get onboardingConcernNoise => '騒音';

  @override
  String get onboardingConcernBathroomBreaks => '夜中のトイレ';

  @override
  String get onboardingConcernCaffeine => '遅い時間のカフェイン';

  @override
  String get onboardingConcernAlcohol => 'お酒';

  @override
  String get onboardingSummaryChapter => 'チャプター3・あなたのプラン';

  @override
  String get onboardingSummaryTitle => 'あなたのプラン';

  @override
  String onboardingSummaryReminder(String time) {
    return '$timeに就寝リマインダー';
  }

  @override
  String get onboardingStagesApple => 'Apple Watchから睡眠ステージ';

  @override
  String get onboardingStagesWatch => 'ウォッチから睡眠ステージ';

  @override
  String get onboardingSoundsPhone => 'スマートフォンから音';

  @override
  String get onboardingMovementPhone => 'マットレスの上のスマートフォンから動き';

  @override
  String get onboardingJournalNights => '日誌に追加した夜';

  @override
  String get onboardingJournalMicOff => 'マイクがオフのため、スマートフォンでは計測しません';

  @override
  String get onboardingEveryNight => '毎晩';

  @override
  String onboardingGoalPerNight(String goal) {
    return '1晩$goal';
  }

  @override
  String onboardingSmartFrom(String time) {
    return '$timeからスマート起床';
  }

  @override
  String get onboardingSignInFailed => 'サインインできませんでした。';

  @override
  String get onboardingSignInTitle => '夜の記録を残す';

  @override
  String get onboardingSignInBody =>
      '夜の記録とサブスクリプションはアカウントに残ります。このスマートフォンでも、次のスマートフォンでも。';

  @override
  String get onboardingSignInApple => 'Appleでサインイン';

  @override
  String get onboardingSignInGoogle => 'Googleで続ける';

  @override
  String get onboardingSignInEmail => 'メールで続ける';

  @override
  String get onboardingSoundsGathering => '夜のサウンドを準備中';

  @override
  String get onboardingSoundsOfflineTitle => 'サウンドには接続が必要です';

  @override
  String get onboardingSoundsFailedTitle => 'サウンドを読み込めませんでした';

  @override
  String get onboardingSoundsOfflineBody =>
      'GoodNightは夜のサウンドを一度だけダウンロードします。その後はオフラインで再生できます。';

  @override
  String get onboardingSoundsFailedBody => 'GoodNightがまもなく自動で再試行します。';

  @override
  String onboardingTrialTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '最初の$count晩は無料',
      one: '最初の1晩は無料',
    );
    return '$_temp0';
  }

  @override
  String get onboardingTrialTonight => '今夜';

  @override
  String onboardingTrialNight(int night) {
    return '$night晩目';
  }

  @override
  String get onboardingTrialOpensTitle => '今夜：すべてが使えます';

  @override
  String get onboardingTrialOpensLine => '今日のお支払いはありません。';

  @override
  String onboardingTrialReminderTitle(int night) {
    return '$night晩目：お知らせします';
  }

  @override
  String get onboardingTrialReminderLine => '終了の2日前に通知します。';

  @override
  String get onboardingTrialCheckDate => '日付は設定で確認できます。';

  @override
  String onboardingTrialPlanTitle(int night) {
    return '$night晩目のあと：プランが始まります';
  }

  @override
  String get onboardingTrialPlanLine => 'それまでにいつでも解約すれば、料金はかかりません。';

  @override
  String onboardingTrialTryFor(String price) {
    return '$priceで試す';
  }

  @override
  String onboardingTrialNightsLabel(int count, int reminder) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '今夜から$count晩無料、$reminder晩目にお知らせします。',
    );
    return '$_temp0';
  }

  @override
  String onboardingTrialNightsLabelNoReminder(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '今夜から$count晩無料。',
    );
    return '$_temp0';
  }

  @override
  String get reminderChannelName => '就寝リマインダー';

  @override
  String get reminderChannelDescription => '目標の就寝時刻の前にお知らせします。';

  @override
  String get reminderNotificationTitle => 'そろそろ休む準備を';

  @override
  String reminderNotificationBody(String time, String goal) {
    return '$timeに寝れば、目標の$goalを守れます。';
  }

  @override
  String get reminderUnreadable => '就寝リマインダーを読み込めませんでした。初期設定を表示しています。';

  @override
  String get reminderNotSaved => '就寝リマインダーを保存できませんでした。';

  @override
  String get reminderSection => '通知';

  @override
  String get reminderTitle => '就寝リマインダー';

  @override
  String get reminderOff => 'オフ';

  @override
  String get reminderNotificationsOff => '通知がオフです：リマインダーを表示できません。';

  @override
  String reminderSheetMessage(String time) {
    return '就寝時刻$timeの前に。起床時刻と睡眠の目標から算出します。';
  }

  @override
  String reminderAt(String time) {
    return '$time';
  }

  @override
  String get reminderRemindMe => 'お知らせのタイミング';

  @override
  String reminderLeadBefore(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes分前',
    );
    return '$_temp0';
  }

  @override
  String get reminderRefusedTitle => '通知がオフです';

  @override
  String reminderRefusedMessage(String system) {
    return 'リマインダーはオンですが、通知を許可するまで$systemは表示しません。';
  }

  @override
  String get reminderTurnOn => 'オンにする';

  @override
  String get reminderNotNow => '今はしない';

  @override
  String get reviewTitle => 'GoodNightを気に入っていますか？';

  @override
  String get reviewMessage => 'あなたの回答が改善に役立ちます。';

  @override
  String get reviewYes => 'はい！';

  @override
  String get reviewNo => 'あまり';

  @override
  String get reviewClose => '閉じる';

  @override
  String get reviewThanksTitle => '教えてくれてありがとうございます';

  @override
  String get reviewThanksMessage => '改善してほしい点をお聞かせください。検討させていただきます。';

  @override
  String get reviewWriteToUs => 'メッセージを送る';

  @override
  String get soundsSettingsUnreadable => 'クリップの保存設定を読み込めませんでした。初期設定を表示しています。';

  @override
  String get soundsSettingsNotSaved => 'クリップの保存設定を保存できませんでした。';

  @override
  String get soundsSettingsSection => '夜の音';

  @override
  String get soundsSaveClips => 'クリップを保存';

  @override
  String get soundsSaveClipsSubtitle =>
      'どちらの場合も音は記録され、録音はGoodNightの学習のために送信されます';

  @override
  String get soundsQuestionsTitle => 'Puffの学習を手伝う';

  @override
  String soundsQuestionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '判断に迷った音が$countつあります。',
    );
    return '$_temp0';
  }

  @override
  String get soundsStopClip => 'クリップを停止';

  @override
  String get soundsPlayClip => 'クリップを再生';

  @override
  String get soundsQuestionsThanks => 'ありがとうございます！Puffの学習に役立ちます。';

  @override
  String get soundsYes => 'はい';

  @override
  String get soundsNo => 'いいえ';

  @override
  String get soundsWhatWasIt => '何の音でしたか？';

  @override
  String get soundsSomethingElse => 'そのほか';

  @override
  String get soundsAskSnoring => 'これはいびきでしたか？';

  @override
  String get soundsAskCough => 'これは咳でしたか？';

  @override
  String get soundsAskSpeech => 'これは寝言でしたか？';

  @override
  String get soundsAskNoise => 'これは大きな物音でしたか？';

  @override
  String get soundsKindSnoring => 'いびき';

  @override
  String get soundsKindCough => '咳';

  @override
  String get soundsKindSpeech => '寝言';

  @override
  String get soundsKindNoise => '大きな物音';

  @override
  String soundsSeconds(int seconds) {
    return '$seconds秒';
  }

  @override
  String soundsGroupLine(String kind, String amount) {
    return '$kind・$amount';
  }

  @override
  String soundsGroupLineUnknown(String kind, String amount) {
    return '$kind・$amount・種類不明';
  }

  @override
  String get soundsChipAll => 'すべて';

  @override
  String get soundsChipNoise => '物音';

  @override
  String get soundsNoClipsSnoring => 'いびきのクリップは残っていません。';

  @override
  String get soundsNoClipsCough => '咳のクリップは残っていません。';

  @override
  String get soundsNoClipsSpeech => '寝言のクリップは残っていません。';

  @override
  String get soundsNoClipsNoise => '大きな物音のクリップは残っていません。';

  @override
  String get soundsNoneSnoring => 'いびきは検出されませんでした。';

  @override
  String get soundsNoneCough => '咳は検出されませんでした。';

  @override
  String get soundsNoneSpeech => '寝言は検出されませんでした。';

  @override
  String get soundsNoneNoise => '大きな物音は検出されませんでした。';

  @override
  String soundsSpan(String from, String to) {
    return '$from～$to';
  }

  @override
  String get soundsPageTitle => '夜の音';

  @override
  String get soundsDeleteFailed => 'クリップを削除できませんでした。もう一度お試しください。';

  @override
  String get soundsNightGoneTitle => 'この夜はありません';

  @override
  String get soundsNightGoneMessage => '削除された可能性があります。';

  @override
  String get soundsBack => '戻る';

  @override
  String get soundsNightFailedTitle => '夜を開けませんでした';

  @override
  String get soundsNightFailedMessage => '戻って、もう一度お試しください。';

  @override
  String soundsHeaderClips(String night, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$night・$count件のクリップ',
    );
    return '$_temp0';
  }

  @override
  String soundsHeaderSounds(String night, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$night・$count件の音',
    );
    return '$_temp0';
  }

  @override
  String get soundsClipsOff => 'クリップがオフのため、これらの音は再生できません。';

  @override
  String get soundsSettingsLink => '設定';

  @override
  String soundsMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ほかに$count件の音があります。',
    );
    return '$_temp0';
  }

  @override
  String get soundsPlay => '再生';

  @override
  String get soundsDelete => '削除';

  @override
  String soundsDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件の音を削除しました',
      one: 'クリップを削除しました',
    );
    return '$_temp0';
  }

  @override
  String get soundsUndo => '取り消す';

  @override
  String soundsClipPlace(String time, int index, int total) {
    return '$time・$total件中$index件目';
  }

  @override
  String get soundsClipNotPlayed => 'このクリップを再生できませんでした。';

  @override
  String soundsDeleteSounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件の音を削除',
      one: '削除',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardTitle => '音';

  @override
  String soundsCardShaded(String spans) {
    return '影の部分：サウンドが流れていた時間（$spans）。';
  }

  @override
  String soundsCardPlayedSpan(String from, String to) {
    return '$from～$to';
  }

  @override
  String get soundsCardAllNight => 'サウンドが一晩中流れていたため、夜の音は聞き取っていません。';

  @override
  String get soundsCardListen => '夜の音を聞く';

  @override
  String get soundsCardSee => '夜の音を見る';

  @override
  String soundsCardClips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のクリップ',
    );
    return '$_temp0';
  }

  @override
  String soundsCardSounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件の音',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardNone => 'なし';

  @override
  String get soundsCardWearable =>
      'いびきや寝言を聞き取るには、スマートフォンをベッドに置いて「今夜」から夜を始めてください。';

  @override
  String get soundsCardQuiet => '静かな夜でした。いびき、咳、寝言は検出されませんでした。';

  @override
  String get soundsCardSnoring => 'いびき';

  @override
  String soundsCardCoughs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '咳',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardTalking => '寝言';

  @override
  String soundsCardNoises(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '大きな物音',
    );
    return '$_temp0';
  }

  @override
  String soundsCardCount(String value, String label) {
    return '$label $value';
  }

  @override
  String get soundsActivityPause => '一時停止';

  @override
  String get soundsActivityPlay => '再生';

  @override
  String get soundsActivityStop => '停止';

  @override
  String get soundscapeMixSaved => 'ミックスを保存しました。';

  @override
  String get soundscapeMixNotSaved => 'ミックスを保存できませんでした。';

  @override
  String get soundscapeTryAgain => 'もう一度試す';

  @override
  String get soundscapeNotPlayed => 'サウンドを再生できませんでした。';

  @override
  String soundscapeNotDownloadedNamed(String name) {
    return '$nameをダウンロードできませんでした。';
  }

  @override
  String get soundscapeNotDownloaded => 'サウンドをダウンロードできませんでした。';

  @override
  String get soundscapeGettingSounds => 'サウンドを取得中';

  @override
  String get soundscapeStopSounds => 'サウンドを停止';

  @override
  String get soundscapePlaySounds => 'サウンドを再生';

  @override
  String get soundscapeSaveMix => 'ミックスを保存';

  @override
  String get soundscapeAllNight => '一晩中';

  @override
  String get soundscapeTimerTitle => 'サウンドを止めるまで';

  @override
  String get soundscapeAllSoundsTitle => 'すべてのサウンド';

  @override
  String get soundscapeAllSoundsMessage => 'サウンドをタップしてミックスに追加します。';

  @override
  String get soundscapeMixFullLead => 'ミックスがいっぱいです。';

  @override
  String soundscapeMixFullMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '入れられるのは$countつまでです。追加するには、リングからひとつ外してください。',
    );
    return '$_temp0';
  }

  @override
  String soundscapeMinutesLeft(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '残り$minutes分',
    );
    return '$_temp0';
  }

  @override
  String soundscapeControlLine(String title, String left) {
    return '$title・$left';
  }

  @override
  String soundscapeGetting(String title) {
    return '$titleを取得中';
  }

  @override
  String soundscapePause(String title) {
    return '$titleを一時停止';
  }

  @override
  String soundscapePlay(String title) {
    return '$titleを再生';
  }

  @override
  String get soundscapeCardTitle => 'サウンド';

  @override
  String soundscapeCardOn(String title, String timer) {
    return 'サウンド：$title、$timer';
  }

  @override
  String soundscapeCardOffLabel(String title) {
    return 'サウンド：$title、オフ';
  }

  @override
  String get soundscapeCardOff => 'オフ';

  @override
  String get soundscapeCardAllNight => 'サウンドが一晩中流れるため、今夜の音は聞き取りません。';

  @override
  String get soundscapePageFailedTitle => 'サウンドを開けませんでした';

  @override
  String get soundscapePageFailedMessage => 'アプリを閉じて、もう一度開いてください。';

  @override
  String get soundscapePageLabel => 'サウンド';

  @override
  String get soundscapePlaybackChannel => 'サウンド';

  @override
  String get soundscapePlaybackTitle => 'サウンドを再生中';

  @override
  String get soundscapeSaveMixTitle => 'ミックスを保存';

  @override
  String get soundscapeSaveMixMessage => 'ミックスに名前を付けてください。';

  @override
  String get soundscapeRenameMixTitle => 'ミックス名を変更';

  @override
  String get soundscapeRenameMixMessage => 'このミックスに新しい名前を付けてください。';

  @override
  String get soundscapeMixNameLabel => '名前';

  @override
  String get soundscapeMixNameSave => '保存';

  @override
  String get soundscapeMixRename => '名前を変更';

  @override
  String get soundscapeMixDelete => '削除';

  @override
  String get soundscapeMixDeleted => 'ミックスを削除しました。';

  @override
  String get soundscapeUndo => '取り消す';

  @override
  String get soundscapeMixNotDeleted => 'ミックスを削除できませんでした。';

  @override
  String soundscapeMixesFull(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '保存したミックスが$count個あります。新しく保存するには、ひとつ削除してください。',
    );
    return '$_temp0';
  }

  @override
  String get soundscapeMixOptionsHint => '名前を変更または削除';

  @override
  String get subscriptionPlanMonthly => '月額';

  @override
  String get subscriptionPlanYearly => '年額';

  @override
  String get subscriptionPlanLifetime => '買い切り';

  @override
  String subscriptionPerMonth(String price) {
    return '$price/月';
  }

  @override
  String subscriptionPerYear(String price) {
    return '$price/年';
  }

  @override
  String get subscriptionTitle => 'GoodNightを始めよう';

  @override
  String get subscriptionTitleTrial => 'GoodNightを無料で試そう';

  @override
  String get subscriptionSubscribe => '登録する';

  @override
  String subscriptionTryFor(String price) {
    return '$priceで試す';
  }

  @override
  String subscriptionTermsMonthly(String price) {
    return '$price。解約するまで毎月自動更新されます。';
  }

  @override
  String subscriptionTermsYearly(String price) {
    return '$price。解約するまで毎年自動更新されます。';
  }

  @override
  String subscriptionTermsTrialMonthly(String trial, String price) {
    return '$trial無料、その後$price。解約するまで毎月自動更新されます。';
  }

  @override
  String subscriptionTermsTrialYearly(String trial, String price) {
    return '$trial無料、その後$price。解約するまで毎年自動更新されます。';
  }

  @override
  String subscriptionDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count日間',
    );
    return '$_temp0';
  }

  @override
  String subscriptionWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count週間',
    );
    return '$_temp0';
  }

  @override
  String subscriptionMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countか月',
    );
    return '$_temp0';
  }

  @override
  String subscriptionYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count年間',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTrialChip(String trial) {
    return '$trial無料';
  }

  @override
  String get subscriptionNoTrial => '無料体験なし';

  @override
  String get subscriptionToday => '今日';

  @override
  String get subscriptionTodayFree => 'すべての機能を無料で';

  @override
  String subscriptionDay(int day) {
    return '$day日目';
  }

  @override
  String get subscriptionReminderLine => '終了の2日前にお知らせします';

  @override
  String get subscriptionCheckDate => '日付は設定で確認できます';

  @override
  String subscriptionChargeLine(String price) {
    return '解約しない限り$priceの請求が始まります';
  }

  @override
  String subscriptionTodayPaid(String price) {
    return '$price、すべての機能';
  }

  @override
  String get subscriptionEveryMonth => '毎月';

  @override
  String get subscriptionEveryYear => '毎年';

  @override
  String subscriptionRenewsLine(String price) {
    return '解約するまで$priceで自動更新';
  }

  @override
  String subscriptionNothingBefore(int day) {
    return 'いつでも解約できます。$day日目までは請求されません。';
  }

  @override
  String get subscriptionCancelInSettings => '設定からいつでも解約できます。';

  @override
  String subscriptionFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count日間の無料体験',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count週間の無料体験',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countか月の無料体験',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count年間の無料体験',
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
    return '$trialは$trialPlanプランに付いています。$planプランは今日から$priceで始まります。';
  }

  @override
  String subscriptionWinBackElsewhere(
    String trialPlan,
    String length,
    String plan,
    String price,
  ) {
    return '$trialPlanプランは$length無料です。$planプランは今日から$priceで始まります。';
  }

  @override
  String get subscriptionShieldTitle => '請求なし';

  @override
  String subscriptionShieldLine(int day) {
    return '$day日目まで';
  }

  @override
  String get subscriptionShieldCancelTitle => '解約';

  @override
  String get subscriptionShieldCancelLine => 'いつでも';

  @override
  String subscriptionShieldRemind(int day, String price, int reminder) {
    return '$day日目まで無料、その後は解約しない限り$price。$reminder日目にお知らせします。';
  }

  @override
  String subscriptionShieldCheckDate(int day, String price) {
    return '$day日目まで無料、その後は解約しない限り$price。日付は設定で確認できます。';
  }

  @override
  String subscriptionShieldFree(int day, String price) {
    return '$day日目まで無料、その後は解約しない限り$price。';
  }

  @override
  String subscriptionShieldMonthly(String price) {
    return '今日$price、その後は解約するまで毎月。';
  }

  @override
  String subscriptionShieldYearly(String price) {
    return '今日$price、その後は解約するまで毎年。';
  }

  @override
  String get subscriptionNothingToRestore => '復元できるサブスクリプションが見つかりません。';

  @override
  String get subscriptionNotEntitled => '購入は完了しましたが、まだ有効になっていません。「復元」をお試しください。';

  @override
  String get subscriptionPending => '承認を待っています。承認されるとGoodNightが開きます。';

  @override
  String get subscriptionOffline => 'オフラインです。接続して、もう一度お試しください。';

  @override
  String get subscriptionStoreUnavailable => 'このデバイスでは購入できません。';

  @override
  String get subscriptionPlanUnavailable => 'このプランは現在ご利用いただけません。';

  @override
  String get subscriptionAlreadyOwned => 'このプランはすでにお持ちです。「復元」をお試しください。';

  @override
  String get subscriptionFailed => '問題が発生しました。もう一度お試しください。';

  @override
  String get subscriptionFinishFailed => '完了できませんでした。もう一度お試しください。';

  @override
  String get subscriptionTryAgain => 'もう一度試す';

  @override
  String get subscriptionLastStep => '最後のステップ';

  @override
  String get subscriptionLoadFailedTitle => 'プランを読み込めませんでした';

  @override
  String get subscriptionLoadFailedMessage => '接続を確認して、もう一度お試しください。';

  @override
  String get subscriptionRestore => '復元';

  @override
  String get subscriptionRestoring => '復元中…';

  @override
  String get subscriptionTerms => '利用規約';

  @override
  String get subscriptionPrivacy => 'プライバシー';

  @override
  String get subscriptionReminderChannel => '無料期間のお知らせ';

  @override
  String get subscriptionReminderChannelInfo => '無料期間が終わる2日前にお知らせします。';

  @override
  String get subscriptionReminderTitle => '無料期間はあと2日で終わります';

  @override
  String get subscriptionReminderBody => '今日解約すれば、請求は発生しません。';

  @override
  String subscriptionRowTitle(String plan) {
    return 'GoodNight $plan';
  }

  @override
  String subscriptionEnds(String date) {
    return '$dateに終了';
  }

  @override
  String subscriptionFreeUntil(String date) {
    return '$dateまで無料';
  }

  @override
  String subscriptionFreeUntilThen(String date, String price) {
    return '$dateまで無料、その後$price';
  }

  @override
  String subscriptionRenews(String date) {
    return '$dateに更新';
  }

  @override
  String subscriptionRenewsAt(String date, String price) {
    return '$dateに$priceで更新';
  }

  @override
  String get subscriptionBillingIssue =>
      'ストアで前回の支払いを処理できませんでした。「サブスクリプションを管理」から更新してください。';

  @override
  String get subscriptionManageFailed => 'ストアのサブスクリプションを開けませんでした。';

  @override
  String get subscriptionSection => 'サブスクリプション';

  @override
  String get subscriptionManage => 'サブスクリプションを管理';

  @override
  String get subscriptionDeleteTitle => '有効なサブスクリプションがあります';

  @override
  String get subscriptionDeleteMessage =>
      'アカウントを削除しても、サブスクリプションは解約されません。ストアで解約するまで請求は続きます。';

  @override
  String get subscriptionDeleteContinue => '削除を続ける';

  @override
  String subscriptionStartFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count日間無料で始める',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count週間無料で始める',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countか月無料で始める',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count年間無料で始める',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'すべての機能を$count日間無料で',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'すべての機能を$count週間無料で',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'すべての機能を$countか月無料で',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'すべての機能を$count年間無料で',
    );
    return '$_temp0';
  }

  @override
  String subscriptionWinBackChip(String length) {
    return 'おかえりなさい・$length無料';
  }

  @override
  String subscriptionNothingBeforeDate(String date) {
    return 'いつでも解約できます。$dateまでは請求されません。';
  }

  @override
  String subscriptionShieldLineDate(String date) {
    return '$dateまで';
  }

  @override
  String subscriptionShieldRemindDate(
    String date,
    String price,
    String reminder,
  ) {
    return '$dateまで無料、その後は解約しない限り$price。$reminderにお知らせします。';
  }

  @override
  String subscriptionShieldCheckSettingsDate(String date, String price) {
    return '$dateまで無料、その後は解約しない限り$price。日付は設定で確認できます。';
  }

  @override
  String subscriptionShieldFreeDate(String date, String price) {
    return '$dateまで無料、その後は解約しない限り$price。';
  }

  @override
  String sunUpSince(String time) {
    return '$timeから日が昇っています。';
  }

  @override
  String sunUpSinceAbout(String time) {
    return '$timeごろから日が昇っています。';
  }

  @override
  String sunSunriseAt(String time) {
    return '日の出は$timeです。';
  }

  @override
  String sunSunriseAtAbout(String time) {
    return '日の出は$timeごろです。';
  }

  @override
  String get sunDaylightNow => '今10分ほど日の光を浴びると、今夜よく眠れます。';

  @override
  String get sunDaylightSoon => '日の出のあとすぐに10分ほど日の光を浴びると、今夜よく眠れます。';

  @override
  String get sunSection => '太陽と空';

  @override
  String get sunEstimated => '日の出・日の入りは推定です。';

  @override
  String get sunAllowLocationMessage => '位置情報を許可すると、あなたの場所の日の出と日の入りがわかります。';

  @override
  String get sunAllowLocation => '位置情報を許可';

  @override
  String get sunTimes => '日の出・日の入り';

  @override
  String get sunNotKnownYet => 'まだ不明';

  @override
  String get sunUpAllDay => '終日日が沈みません';

  @override
  String get sunDownAllDay => '終日日が昇りません';

  @override
  String sunAllDayFromTimeZone(String times) {
    return '$times（タイムゾーンから推定）';
  }

  @override
  String sunTimesFromTimeZone(String sunrise, String sunset) {
    return '約$sunriseと$sunset（タイムゾーンから推定）';
  }

  @override
  String get sunFromLocation => '現在地から';

  @override
  String sunTimesValue(String sunrise, String sunset) {
    return '$sunrise・$sunset';
  }

  @override
  String get tonightGoodMorning => 'おはようございます';

  @override
  String get tonightGoodAfternoon => 'こんにちは';

  @override
  String get tonightGoodEvening => 'こんばんは';

  @override
  String get tonightCheckIn => 'チェックイン';

  @override
  String get tonightSeeNight => '夜の記録を見る';

  @override
  String get tonightStartSleep => '睡眠を開始';

  @override
  String tonightSourceAppleWatch(String source) {
    return 'Apple Watch・$source経由';
  }

  @override
  String tonightSourceWatch(String source) {
    return 'ウォッチ・$source経由';
  }

  @override
  String get tonightTitle => '今夜';

  @override
  String tonightLastNightScore(int score) {
    return '昨夜 $score';
  }

  @override
  String get tonightAllowMicrophone => 'マイクを許可';

  @override
  String tonightNoPhoneWatch(String link) {
    return '夜の記録はウォッチから届きます。スマートフォンでも計測するには、$linkしてください。';
  }

  @override
  String tonightNoPhoneJournal(String link) {
    return '夜の記録は日誌から届きます。スマートフォンで計測するには、$linkしてください。';
  }

  @override
  String get tonightLastNight => '昨夜';

  @override
  String tonightTimeRange(String start, String end) {
    return '$start～$end';
  }

  @override
  String get tonightAsleep => '睡眠';

  @override
  String get tonightInBed => 'ベッドで';

  @override
  String get tonightToFallAsleep => '入眠まで';

  @override
  String get tonightEstimated => 'スマートフォンからの推定';

  @override
  String get tonightTargetsSaveFailed => '睡眠の目標を保存できませんでした。';

  @override
  String get tonightBedSheetTitle => '就寝時刻';

  @override
  String tonightBedOutOfRange(String earliest, String latest) {
    return '就寝時刻は$earliestから$latestのあいだで選べます。';
  }

  @override
  String get tonightSave => '保存';

  @override
  String get trackedNightWakeUpBy => '起床時刻';

  @override
  String trackedNightWakeUpByTime(String time) {
    return '$timeまでに起床';
  }

  @override
  String get trackedNightAlarmOff => 'オフ';

  @override
  String get trackedNightAlarmTonight => '今夜のアラーム';

  @override
  String get trackedNightWindowOff => 'オフ';

  @override
  String trackedNightAlarmTooLate(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '開始から最長$hours時間後までしか鳴らせません。',
    );
    return '$_temp0';
  }

  @override
  String trackedNightSmartWindow(String from, String wake) {
    return '$fromから$wakeのあいだ、いちばん眠りが浅いときに鳴ります。';
  }

  @override
  String get trackedNightAlarmNotificationsOff =>
      '通知がオフです：スヌーズと停止はアプリ内でのみ使えます。';

  @override
  String get trackedNightNoAlarmTonight => '今夜はアラームなし。朝、ご自身で夜を終えてください。';

  @override
  String get trackedNightWakeSheetMessage => 'スマート起床は早めに鳴ることはあっても、遅れることはありません。';

  @override
  String trackedNightWakeTooLate(int hours, String latest) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '開始から最長$hours時間後までしか鳴らせません。今なら$latestがいちばん遅い時刻です。',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightSave => '保存';

  @override
  String get trackedNightCheckInOpenFailedTitle => '夜を開けませんでした';

  @override
  String get trackedNightCheckInOpenFailedMessage => '戻って、もう一度お試しください。';

  @override
  String get trackedNightBack => '戻る';

  @override
  String get trackedNightFinishFailed => '夜を終えられませんでした。もう一度お試しください。';

  @override
  String get trackedNightFinishFailedLater =>
      '夜を終えられませんでした。もう一度試すか、戻ってください。次にGoodNightを開いたときに完了します。';

  @override
  String get trackedNightBackToTonight => '「今夜」に戻る';

  @override
  String get trackedNightGoodMorning => 'おはようございます';

  @override
  String get trackedNightHowDoYouFeel => '気分はどうですか？';

  @override
  String trackedNightCheckInNight(String night, String start, String end) {
    return '$night・$start～$end';
  }

  @override
  String get trackedNightNoteLabel => 'メモ';

  @override
  String get trackedNightNoteHint => '夜について何かあれば（任意）';

  @override
  String get trackedNightSeeMyNight => '夜の記録を見る';

  @override
  String get trackedNightTagsTonight => '今夜';

  @override
  String trackedNightTagsHealthSource(String store) {
    return 'ワークアウトと歩数は$storeから取得します。';
  }

  @override
  String get trackedNightTagsTitle => 'タグ';

  @override
  String get trackedNightTagsEdit => '編集';

  @override
  String get trackedNightTagsNone => 'この夜のタグはありません。';

  @override
  String trackedNightWorkoutAt(String time) {
    return 'ワークアウト $time';
  }

  @override
  String trackedNightWorkoutFrom(String time, String store) {
    return '$timeのワークアウトは$storeから取得しました。';
  }

  @override
  String get trackedNightDone => '完了';

  @override
  String get trackedNightDeleteFailed => '夜を削除できませんでした。もう一度お試しください。';

  @override
  String get trackedNightAnswerSaveFailed => '回答を保存できませんでした。もう一度お試しください。';

  @override
  String get trackedNightTagsSaveFailed => 'タグを保存できませんでした。もう一度お試しください。';

  @override
  String get trackedNightGoneTitle => 'この夜はありません';

  @override
  String get trackedNightGoneMessage => '削除された可能性があります。';

  @override
  String trackedNightStoppedPartial(String time) {
    return '$timeに停止・一部のみ';
  }

  @override
  String get trackedNightWhy => '理由';

  @override
  String get trackedNightSources => 'データの出どころ';

  @override
  String get trackedNightHowWeMeasure => '計測のしくみ';

  @override
  String trackedNightInterruptedBanner(String time) {
    return 'GoodNightは$timeに停止したため、それ以降の夜は計測されていません。以下はそれまでに記録できた内容です。';
  }

  @override
  String get trackedNightNoMovementTitle => '動きを感知できませんでした';

  @override
  String get trackedNightNoMovementMessage =>
      '今夜は、スマートフォンを枕元のマットレスの上に、画面を下にして置いてください。';

  @override
  String get trackedNightStages => 'ステージ';

  @override
  String trackedNightMeasuredSpan(String start, String end) {
    return '$start～$endを計測';
  }

  @override
  String trackedNightInBed(String duration) {
    return 'ベッドで$duration';
  }

  @override
  String get trackedNightFeltAwful => '気分は最悪';

  @override
  String get trackedNightFeltPoor => '気分はいまいち';

  @override
  String get trackedNightFeltOkay => '気分はまあまあ';

  @override
  String get trackedNightFeltGood => '気分は良い';

  @override
  String get trackedNightFeltGreat => '気分は最高';

  @override
  String get trackedNightDeleteNight => '夜を削除';

  @override
  String trackedNightAsleepUntil(String time) {
    return '$timeまで睡眠';
  }

  @override
  String get trackedNightTimeAsleep => '睡眠時間';

  @override
  String get trackedNightFellAsleepIn => '入眠までの時間';

  @override
  String get trackedNightNotRecorded => '記録なし';

  @override
  String get trackedNightNeverSettled => '眠れず';

  @override
  String get trackedNightEfficiency => '睡眠効率';

  @override
  String trackedNightEfficiencyValue(int percent) {
    return '$percent%';
  }

  @override
  String get trackedNightWokeUp => '目覚めた回数';

  @override
  String trackedNightAwakenings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count回',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightLowestHeartRate => '最低心拍数';

  @override
  String trackedNightHeartRateValue(int rate) {
    return '$rate bpm';
  }

  @override
  String get trackedNightHeartRateVariability => '心拍変動';

  @override
  String trackedNightHrvValue(int milliseconds) {
    return '$milliseconds ms';
  }

  @override
  String get trackedNightHowWeMeasureMessage => 'スマートフォンによるステージは推定です。';

  @override
  String get trackedNightGotIt => 'OK';

  @override
  String get trackedNightMovementTitle => '動き';

  @override
  String get trackedNightMovementBody =>
      'マットレスの上のスマートフォンが、寝返りを感じ取ります。長く静かな時間は、浅い眠りまたは深い眠りとして数えます。';

  @override
  String get trackedNightSoundTitle => '音';

  @override
  String get trackedNightSoundBody => 'マイクが部屋の音の大きさを聞き取ります。';

  @override
  String get trackedNightEstimateTitle => '診断ではなく推定です';

  @override
  String get trackedNightEstimateBody =>
      'スマートフォンではレム睡眠を見分けられません。心拍センサー付きのウォッチなら、より正確に計測できます。';

  @override
  String trackedNightSourcesMessage(String watch, String store) {
    return 'この夜は$watchで計測しました。GoodNightは$storeから読み取りました。';
  }

  @override
  String trackedNightSourcesStages(String watch) {
    return '心拍数で計測する$watchから。';
  }

  @override
  String trackedNightSourcesTimesOnly(String watch) {
    return '$watchからは睡眠の時刻のみで、ステージはありません。';
  }

  @override
  String get trackedNightSourcesHeartRateTitle => '心拍数';

  @override
  String trackedNightSourcesHeartRate(String watch, String store) {
    return '$watchから、$store経由で読み取り。';
  }

  @override
  String get trackedNightSourcesSoundsTitle => '音';

  @override
  String get trackedNightSourcesSoundsPhone => 'ベッドの上のスマートフォンから。';

  @override
  String get trackedNightSourcesSoundsNone =>
      'いびきや寝言を聞き取るには、スマートフォンをベッドに置いて「今夜」から夜を始めてください。';

  @override
  String get trackedNightSourcePhoneLowSignal => 'スマートフォン・時刻のみ、ステージなし';

  @override
  String get trackedNightSourcePhoneTimes => 'スマートフォン・時刻のみ';

  @override
  String get trackedNightSourcePhoneStages => 'スマートフォン・ステージは推定';

  @override
  String get trackedNightSourceManual => '手動・時刻のみ';

  @override
  String trackedNightSourceHealthTimes(String store) {
    return '$store・時刻のみ';
  }

  @override
  String trackedNightSourceWatch(String watch, String store) {
    return '$watch・$store経由';
  }

  @override
  String trackedNightSourceWatchTimes(String watch, String store) {
    return '$watch・$store経由・時刻のみ';
  }

  @override
  String trackedNightTitle(String weekday) {
    return '$weekdayの夜';
  }

  @override
  String trackedNightOlderTitle(String weekday, String date) {
    return '$date（$weekday）';
  }

  @override
  String get trackedNightScorePartial => '一部';

  @override
  String get trackedNightScorePoor => '不十分';

  @override
  String get trackedNightScoreFair => 'まずまず';

  @override
  String get trackedNightScoreGood => '良い';

  @override
  String get trackedNightScoreGreat => 'とても良い';

  @override
  String get trackedNightScoreTooShort => '短すぎ';

  @override
  String get trackedNightMicrophoneDenied => '夜を計測するには、設定でマイクをオンにしてください。';

  @override
  String get trackedNightAlarmUnsupported =>
      'このスマートフォンではアラームを設定できません。今夜はオフにしてください。';

  @override
  String get trackedNightStartFailed => '夜を開始できませんでした。もう一度お試しください。';

  @override
  String get trackedNightNotificationsOffTitle => '通知がオフです';

  @override
  String get trackedNightNotificationsOffMessage =>
      'アラームは鳴りますが、ロック中の画面にはスヌーズや停止が表示されません。ロック画面から止めるには、通知をオンにしてください。';

  @override
  String get trackedNightTurnOn => 'オンにする';

  @override
  String get trackedNightStartAnyway => 'このまま開始';

  @override
  String get trackedNightSetupTitle => '眠る前に';

  @override
  String get trackedNightPlacementTitle => 'スマートフォンをマットレスの上に';

  @override
  String get trackedNightPlacementMessage =>
      '枕元に、画面を下にして置きます。動きを感じ取り、部屋の音を聞き取ります。';

  @override
  String get trackedNightCharging => '充電中。今夜の準備は完了です。';

  @override
  String get trackedNightPlugInTitle => '充電器をつないでください';

  @override
  String get trackedNightPlugInMessage => '一晩中の計測はバッテリーを多く使います。';

  @override
  String get trackedNightStart => '開始';

  @override
  String get trackedNightShortTitle => '短い夜';

  @override
  String trackedNightShortMessage(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes分では短すぎて夜を計測できません。破棄しますか？',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightDiscard => '破棄';

  @override
  String get trackedNightKeepIt => '残す';

  @override
  String get trackedNightDiscardFailed => '夜を破棄できませんでした。';

  @override
  String trackedNightNotKept(String day) {
    return '残しませんでした：$dayの夜はすでにあります';
  }

  @override
  String get trackedNightNoAlarm => 'アラームなし';

  @override
  String trackedNightSmartFrom(String time) {
    return '$timeからスマート起床';
  }

  @override
  String trackedNightRingsAgainAt(String time) {
    return '$timeにもう一度鳴ります';
  }

  @override
  String trackedNightWakeUpByRangAt(String wake, String rang) {
    return '$wakeまでに起床・$rangに鳴りました';
  }

  @override
  String trackedNightRangAt(String time) {
    return '$timeに鳴りました';
  }

  @override
  String get trackedNightSnoozed => 'スヌーズ中';

  @override
  String trackedNightSnooze(String duration) {
    return 'スヌーズ $duration';
  }

  @override
  String get trackedNightNoSnoozesLeft => 'スヌーズの残りなし';

  @override
  String get trackedNightHoldToStop => '長押しで停止';
}
