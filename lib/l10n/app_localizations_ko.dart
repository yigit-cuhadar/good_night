// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get accountDeleteRemovesData => '앱 안의 내 데이터';

  @override
  String accountDeleteRemovesSignIn(String email) {
    return '내 로그인 정보($email)';
  }

  @override
  String get accountDeleteSubscriptionNote =>
      '이 작업으로 구독이 취소되지는 않아요. 앱 스토어에서 직접 취소할 때까지 결제가 계속돼요.';

  @override
  String get accountDeleteTitle => '계정 삭제';

  @override
  String get accountDeleteGuestTitle => '내 데이터 삭제';

  @override
  String get accountDeleteIntro => '아래 항목이 서버에서 즉시, 영구적으로 삭제돼요:';

  @override
  String get accountDeleteAfter => '로그아웃돼요. 되돌릴 수 없어요.';

  @override
  String get accountDeleteAlmostDone =>
      '거의 다 됐어요. 데이터는 삭제됐지만 로그인 정보는 아직 남아 있어요. 다시 시도해서 마무리하세요.';

  @override
  String get accountDeleteFinish => '다시 시도';

  @override
  String get accountDeleteConfirmTitle => '모두 삭제할까요?';

  @override
  String get accountDeleteConfirmBody => '데이터가 영구적으로 사라져요.';

  @override
  String get accountDeleteConfirmAppleBody =>
      '데이터가 영구적으로 사라져요. 확인하려면 Apple로 로그인하세요.';

  @override
  String get accountDeleteConfirm => '삭제';

  @override
  String get accountDeleteSignInTitle => '본인 확인';

  @override
  String get accountDeletePasswordBody => '계정을 삭제하려면 비밀번호를 입력하세요.';

  @override
  String get accountDeleteSignInBody => '계정을 삭제하려면 다시 로그인하세요.';

  @override
  String get accountDeleteSignInGoogleBody => '계정을 삭제하려면 Google로 다시 로그인하세요.';

  @override
  String get accountDeleteSignInAppleBody => '계정을 삭제하려면 Apple로 다시 로그인하세요.';

  @override
  String get accountDeleteSignInOr => '또는';

  @override
  String get accountDeleteUnavailable => '아직 계정 삭제를 사용할 수 없어서 아무것도 삭제되지 않았어요.';

  @override
  String get accountDeleteOffline =>
      '오프라인 상태라 아무것도 삭제되지 않았어요. 인터넷에 연결한 뒤 다시 시도하세요.';

  @override
  String get accountDeletePasswordWrong => '비밀번호가 올바르지 않아요';

  @override
  String get accountDeleteOtherAccount => '다른 계정이에요. 여기서 사용하는 계정으로 로그인하세요.';

  @override
  String get accountDeleteTooManyRequests => '시도 횟수가 너무 많아요. 나중에 다시 시도하세요';

  @override
  String get accountDeleteFailed => '데이터를 삭제하지 못했어요. 다시 시도하세요';

  @override
  String get accountPrivacyTitle => '개인정보 보호';

  @override
  String get accountPrivacyShareUsage => '사용 데이터 공유';

  @override
  String get accountPrivacyShareUsageInfo => '사용 정보, 충돌 보고서, 밤의 결과';

  @override
  String get accountPrivacyPolicy => '개인정보 처리방침';

  @override
  String get accountPrivacySaveFailed => '선택을 저장하지 못했어요. 다시 시도하세요';

  @override
  String get accountDeleteAlmostDoneTitle => '거의 다 됐어요';

  @override
  String get accountDeleteAlmostDoneBody =>
      '데이터는 삭제됐지만 로그인 정보는 아직 남아 있어요. 다시 시도해서 마무리하세요.';

  @override
  String get accountKeepNightsTitle => '밤 기록 지키기';

  @override
  String get accountKeepNightsMessage => '계정이 있으면 휴대폰을 바꿔도 밤 기록이 남아요.';

  @override
  String get accountDeletedTitle => '계정이 삭제됐어요';

  @override
  String get accountDeletedMessage => '밤 기록이 이 휴대폰과 서버에서 모두 삭제됐어요.';

  @override
  String get accountDeletedStartAgain => '새로 시작';

  @override
  String get accountSettingsTitle => '설정';

  @override
  String get accountSettingsAccount => '계정';

  @override
  String get accountSettingsHelp => '도움말';

  @override
  String get accountSettingsHelpFeedback => '도움말 및 피드백';

  @override
  String get accountSettingsDataPrivacy => '데이터 및 개인정보';

  @override
  String get accountCreate => '계정 만들기';

  @override
  String get accountCreateInfo => '휴대폰을 바꿔도 밤 기록을 지켜요';

  @override
  String get accountSignIn => '로그인';

  @override
  String get accountSignedIn => '로그인됨';

  @override
  String get accountSignOut => '로그아웃';

  @override
  String get accountMethodEmail => '이메일';

  @override
  String get accountShareAnalytics => '사용 분석 공유';

  @override
  String get accountShareAnalyticsInfoAppleHealth =>
      'Apple Health의 값이나 녹음은 절대 공유하지 않아요';

  @override
  String get accountShareAnalyticsInfoHealthConnect =>
      'Health Connect의 값이나 녹음은 절대 공유하지 않아요';

  @override
  String get alarmNotificationTitle => '좋은 아침이에요';

  @override
  String get alarmNotificationSnooze => '다시 알림';

  @override
  String get alarmNotificationStop => '중단';

  @override
  String get alarmChannel => '알람';

  @override
  String get alarmSettingsUnreadable => '알람 설정을 읽지 못했어요. 기본값을 보여 드려요.';

  @override
  String get alarmSettingsNotSaved => '알람 설정을 저장하지 못했어요.';

  @override
  String get alarmSection => '알람';

  @override
  String get alarmNotificationsOffLead => '알림이 꺼져 있어요:';

  @override
  String get alarmNotificationsOffMessage => '다시 알림과 중단은 앱 안에서만 할 수 있어요.';

  @override
  String get alarmTurnOn => '켜기';

  @override
  String get alarmSmartWindow => '스마트 알람 구간';

  @override
  String get alarmSmartWindowOff => '기상 시간에 울려요';

  @override
  String get alarmSmartWindowOn => '밤 준비의 기본값';

  @override
  String get alarmSmartWindowMessage => '매일 밤 밤 준비 화면이 이 값으로 시작해요.';

  @override
  String get alarmSnooze => '다시 알림';

  @override
  String get alarmSnoozeMessage => '다시 울리기까지의 시간이에요.';

  @override
  String get alarmSnoozeLimit => '다시 알림 횟수 제한';

  @override
  String get alarmSnoozeLimitMessage => '마지막 다시 알림 뒤에는 중단만 할 수 있어요.';

  @override
  String get alarmOff => '끔';

  @override
  String get alarmNoLimit => '제한 없음';

  @override
  String alarmSnoozes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count회',
    );
    return '$_temp0';
  }

  @override
  String get announcementsChannelName => 'GoodNight 소식';

  @override
  String get announcementsChannelDescription => '새로운 사운드, 기능, 팁을 알려 드려요.';

  @override
  String get appTitle => 'GoodNight';

  @override
  String get appStartFailedTitle => '시작하지 못했어요';

  @override
  String get appStartFailedMessage => '연결 상태를 확인하고 다시 시도하세요.';

  @override
  String get appTryAgain => '다시 시도';

  @override
  String get authSignIn => '로그인';

  @override
  String get authSignUp => '계정 만들기';

  @override
  String get authSignInWithEmail => '이메일로 로그인';

  @override
  String get authEmail => '이메일';

  @override
  String get authPassword => '비밀번호';

  @override
  String get authForgotPassword => '비밀번호를 잊으셨나요?';

  @override
  String get authSwitchToSignUp => '계정이 없나요? 계정 만들기';

  @override
  String get authSwitchToSignIn => '이미 계정이 있나요? 로그인';

  @override
  String get authContinueWithGoogle => 'Google로 계속하기';

  @override
  String get authContinueWithApple => 'Apple로 계속하기';

  @override
  String get authUseEmail => '이메일로 하기';

  @override
  String get authOtherOptions => '다른 방법';

  @override
  String get authContinueAsGuest => '게스트로 계속하기';

  @override
  String get authSigningIn => '로그인 중…';

  @override
  String authTerms(String terms, String privacy) {
    return '계속하면 $terms 및 $privacy에 동의하게 돼요.';
  }

  @override
  String get authTermsLink => '이용약관';

  @override
  String get authPrivacyLink => '개인정보 처리방침';

  @override
  String get authInvalidEmail => '올바른 이메일을 입력하세요';

  @override
  String get authShortPassword => '6자 이상 입력하세요';

  @override
  String get authResetSent => '비밀번호 재설정 이메일을 보냈어요';

  @override
  String get authSignInFailed => '로그인이 완료되지 않았어요. 다시 시도하세요.';

  @override
  String get authLinkFailed => '로그인하지 못했어요. 다시 시도하세요.';

  @override
  String get authNotNow => '나중에';

  @override
  String get authReplaceGuestTitle => '기존 계정을 사용할까요?';

  @override
  String get authReplaceGuestBody =>
      '이 휴대폰의 밤 기록은 그대로 남아요. 앞으로는 그 계정의 설정이 적용돼요.';

  @override
  String get authReplaceGuestConfirm => '기존 계정 사용';

  @override
  String get authVerifyEmailTitle => '이메일을 확인하세요';

  @override
  String get authVerifyEmailBody =>
      '보내 드린 링크를 탭하면 계정 만들기가 끝나요. 확인되는 대로 바로 이어서 진행할게요.';

  @override
  String get authSentTo => '받는 주소';

  @override
  String get authWaitingForVerification => '확인을 기다리는 중…';

  @override
  String get authResendEmail => '이메일 다시 보내기';

  @override
  String authResendIn(String seconds) {
    return '$seconds초 후 다시 보내기';
  }

  @override
  String get authEmailSent => '이메일을 보냈어요';

  @override
  String get authUseAnotherAccount => '다른 이메일 사용';

  @override
  String get authChangeEmailTitle => '이메일 변경';

  @override
  String get authChangeEmailBody => '새 링크를 보내 드릴게요. 데이터는 이 계정에 그대로 남아요.';

  @override
  String get authNewEmail => '새 이메일';

  @override
  String get authSendLink => '링크 보내기';

  @override
  String get authSignOutInstead => '대신 로그아웃';

  @override
  String get authVerificationFailed => '문제가 발생했어요. 다시 시도하세요.';

  @override
  String get authTooManyEmails => '잠시 후에 이메일을 다시 보내세요.';

  @override
  String get authErrorWrongCredentials => '이메일 또는 비밀번호가 올바르지 않아요';

  @override
  String get authErrorEmailInUse => '이미 가입된 이메일이에요';

  @override
  String get authErrorWeakPassword => '비밀번호가 너무 약해요';

  @override
  String get authErrorInvalidEmail => '올바르지 않은 이메일 주소예요';

  @override
  String get authErrorRecentLogin => '계속하려면 다시 로그인하세요';

  @override
  String get authErrorSignIn => '로그인하지 못했어요. 다시 시도하세요';

  @override
  String get authErrorGeneric => '문제가 발생했어요. 다시 시도하세요';

  @override
  String get authSignInWithApple => 'Apple로 로그인';

  @override
  String get authEmailHint => 'you@example.com';

  @override
  String get authPasswordHint => '6자 이상';

  @override
  String get authOrWithEmail => '또는 이메일로';

  @override
  String get backupNotYet => '아직 백업되지 않았어요';

  @override
  String get backupJustNow => '백업됨 · 방금';

  @override
  String backupMinutesAgo(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '백업됨 · $minutes분 전',
    );
    return '$_temp0';
  }

  @override
  String backupHoursAgo(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '백업됨 · $hours시간 전',
    );
    return '$_temp0';
  }

  @override
  String get backupYesterday => '백업됨 · 어제';

  @override
  String backupDaysAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '백업됨 · $days일 전',
    );
    return '$_temp0';
  }

  @override
  String get backupExport => '내 밤 기록 내보내기';

  @override
  String get backupExportInfo => '모든 밤의 요약을 CSV와 JSON으로';

  @override
  String get backupDeleteAll => '모든 밤 기록 삭제';

  @override
  String get backupDeleteAllTitle => '모든 밤 기록을 삭제할까요?';

  @override
  String get backupDeleteAllMessage =>
      '모든 밤 기록, 녹음 클립, 기록이 이 휴대폰과 서버에서 삭제돼요. 계정과 설정은 그대로 남아요.';

  @override
  String get backupDeleteAllFailed => '모든 밤 기록을 삭제하지 못했어요. 다시 시도하세요.';

  @override
  String get backupExportFailed => '밤 기록을 내보내지 못했어요. 다시 시도하세요.';

  @override
  String get backupDeletedAll => '모든 밤 기록이 삭제됐어요';

  @override
  String get captureNotificationChannel => '밤';

  @override
  String get captureNotificationTitle => '밤을 기록하고 있어요';

  @override
  String get captureMicrophoneOff => '마이크가 꺼져 있어요.';

  @override
  String get captureMicrophoneOffMessage => '마이크 없이는 밤을 측정할 수 없어요.';

  @override
  String get captureAllowMicrophone => '마이크 허용';

  @override
  String get commonCancel => '취소';

  @override
  String get commonRetry => '재시도';

  @override
  String get coreStageAwake => '깨어 있음';

  @override
  String get coreStageRem => 'REM';

  @override
  String get coreStageLight => '얕은 수면';

  @override
  String get coreStageDeep => '깊은 수면';

  @override
  String coreStageDuration(String stage, String duration) {
    return '$stage $duration';
  }

  @override
  String coreStagesLabel(String summary) {
    return '수면 단계: $summary';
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
  String get coreSoundSnoring => '코골이';

  @override
  String get coreSoundCough => '기침';

  @override
  String get coreSoundTalking => '잠꼬대';

  @override
  String get coreSoundNoise => '소음';

  @override
  String coreSoundHeard(String sound) {
    return '$sound, 감지됨';
  }

  @override
  String get coreBed => '취침';

  @override
  String get coreWake => '기상';

  @override
  String coreNightTime(String name, String time) {
    return '$name $time';
  }

  @override
  String coreNightTimeNote(String name, String time, String note) {
    return '$name $time, $note';
  }

  @override
  String get coreHoldLabel => '길게 눌러 밤 끝내기';

  @override
  String get coreHoldHint => '길게 눌러 끝내기';

  @override
  String get coreHoldDone => '좋은 아침이에요';

  @override
  String get coreHoldKeep => '계속 누르세요…';

  @override
  String get coreClipDelete => '삭제';

  @override
  String coreClipPlayed(String position, String length) {
    return '$length 중 $position 재생됨';
  }

  @override
  String get coreClipPrevious => '이전 클립';

  @override
  String get coreClipNext => '다음 클립';

  @override
  String get corePause => '일시정지';

  @override
  String get corePlay => '재생';

  @override
  String get coreClose => '닫기';

  @override
  String get coreBack => '뒤로';

  @override
  String get coreSettings => '설정';

  @override
  String get coreTurnOn => '켜기';

  @override
  String get corePlacementLabel => '베개 옆 매트리스 위에 화면이 아래로 향하게 놓인 휴대폰';

  @override
  String get coreTabTonight => '오늘 밤';

  @override
  String get coreTabJournal => '일지';

  @override
  String get coreTabInsights => '인사이트';

  @override
  String get coreTabSounds => '사운드';

  @override
  String get coreScoreNone => '점수 없음.';

  @override
  String coreScoreNoneReason(String reason) {
    return '점수 없음. $reason';
  }

  @override
  String coreScore(int score) {
    return '점수 $score';
  }

  @override
  String coreScoreWord(int score, String word) {
    return '점수 $score, $word';
  }

  @override
  String get coreSounds => '소리';

  @override
  String get coreSoundsNone => '소리: 없음';

  @override
  String coreSoundsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '소리: 밤사이 $count회',
    );
    return '$_temp0';
  }

  @override
  String get corePlayMusic => '음악 재생';

  @override
  String get coreMuteMusic => '음악 끄기';

  @override
  String coreProgressSteps(int done, int steps) {
    return '$steps단계 중 $done단계';
  }

  @override
  String get coreMetricNoValue => '값 없음';

  @override
  String get coreMetricBetter => '좋아짐';

  @override
  String get coreMetricWorse => '나빠짐';

  @override
  String get coreHours => '시간';

  @override
  String get coreMinutes => '분';

  @override
  String get coreHoursUnit => '시간';

  @override
  String get coreMinutesUnit => '분';

  @override
  String get coreAmPm => '오전 또는 오후';

  @override
  String get coreMoodAwful => '최악';

  @override
  String get coreMoodPoor => '별로';

  @override
  String get coreMoodOkay => '보통';

  @override
  String get coreMoodGood => '좋음';

  @override
  String get coreMoodGreat => '최고';

  @override
  String get coreMoodLabel => '기분이 어때요';

  @override
  String coreTimeRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get coreDeleteNightTitle => '이 밤 기록을 삭제할까요?';

  @override
  String coreDeleteNightMessage(String day, String times) {
    return '$day, $times. 삭제하면 되돌릴 수 없어요.';
  }

  @override
  String get coreDeleteNight => '밤 기록 삭제';

  @override
  String get coreKeepIt => '그대로 두기';

  @override
  String coreSunsetAt(String time) {
    return '일몰 $time';
  }

  @override
  String coreSunriseAt(String time) {
    return '일출 $time';
  }

  @override
  String coreBpm(int bpm) {
    return '${bpm}bpm';
  }

  @override
  String get coreSunset => '일몰';

  @override
  String get coreSunrise => '일출';

  @override
  String coreSunsetTime(String time) {
    return '일몰 $time';
  }

  @override
  String coreSunriseTime(String time) {
    return '일출 $time';
  }

  @override
  String get corePuffIdle => 'Puff, 쉬는 중';

  @override
  String get corePuffSleepy => 'Puff, 졸림';

  @override
  String get corePuffAsleep => 'Puff, 잠듦';

  @override
  String get corePuffWaking => 'Puff, 깨어나는 중';

  @override
  String get corePuffHappy => 'Puff, 행복함';

  @override
  String get corePuffConcerned => 'Puff, 걱정함';

  @override
  String get corePuffCelebrating => 'Puff, 축하하는 중';

  @override
  String get coreSleepWaveWaves => '잠은 약 90분마다 파도처럼 찾아와요.';

  @override
  String get coreSleepWaveLightDeep => '얕게, 깊게, 그리고 다시 얕게.';

  @override
  String get coreSleepWaveHeavy => '깊은 잠에서 깨면 몸이 무겁게 느껴져요.';

  @override
  String coreSleepWaveWakeUpBy(String time) {
    return '$time까지 일어나요. 밤은 계속 흘러가요.';
  }

  @override
  String coreSleepWaveValley(String time) {
    return '$time에 울리는 일반 알람은 깊은 골짜기에 닿을 수 있어요.';
  }

  @override
  String coreSleepWaveWaits(String time) {
    return '$time부터 가장 얕게 잠든 순간을 기다려요.';
  }

  @override
  String get coreSleepWaveEarly => '얕은 잠일 때 조금 일찍: 잠을 잃는 게 아니라 더 좋은 아침이에요.';

  @override
  String get coreSleepWaveWhatIf => '만약에';

  @override
  String coreSleepWavePlain(String time) {
    return '$time 일반 알람: 몽롱함';
  }

  @override
  String get coreSleepWavePlainAlarm => '일반 알람';

  @override
  String coreSleepWaveWakeBy(String time) {
    return '$time까지 기상';
  }

  @override
  String get coreSleepWaveLight => '얕은 잠';

  @override
  String get coreSleepWaveDeep => '깊은 잠';

  @override
  String get coreSleepWaveCycle => '약 90분';

  @override
  String get coreTourPhoneRests => '휴대폰을 베개 옆 매트리스 위에 두세요.';

  @override
  String get coreTourFeelsBreathing => '고른 숨결과 작은 움직임을 느껴요.';

  @override
  String get coreTourBecomeStages => '그것이 수면 단계가 돼요: 얕은 수면, 깊은 수면, 깨어 있음.';

  @override
  String get coreTourMicrophone => '마이크는 밤의 소리도 들어요.';

  @override
  String get coreTourSoundsKinds => '코골이, 기침, 잠결에 한 몇 마디.';

  @override
  String get coreTourEachLands => '각 소리는 들린 시간에 맞춰 밤 기록에 표시돼요.';

  @override
  String get coreTourBreathing => '호흡, 움직임';

  @override
  String get coreTourStages => '단계';

  @override
  String get coreTapToSkip => '탭하여 건너뛰기';

  @override
  String get coreTourNightTitle => '금요일 밤';

  @override
  String get coreTourScoreWord => '좋음';

  @override
  String get coreTourSource => '휴대폰 · 추정 단계';

  @override
  String get coreTourHowWeMeasure => '측정 방법';

  @override
  String coreTourInBed(String duration) {
    return '침대에서 $duration';
  }

  @override
  String coreClips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '클립 $count개',
    );
    return '$_temp0';
  }

  @override
  String get coreTourTimeAsleep => '수면 시간';

  @override
  String get coreTourFellAsleepIn => '잠들기까지';

  @override
  String get coreTourEfficiency => '수면 효율';

  @override
  String get coreTourWokeUp => '깬 횟수';

  @override
  String coreTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count회',
    );
    return '$_temp0';
  }

  @override
  String get coreSkip => '건너뛰기';

  @override
  String get coreAllSounds => '모든 사운드';

  @override
  String get coreOrbCloseLevel => '볼륨 닫기';

  @override
  String get coreOrbSetLevel => '볼륨 조절';

  @override
  String coreOrbDownloading(String name) {
    return '$name, 다운로드 중';
  }

  @override
  String coreOrbInMix(String name) {
    return '$name, 믹스에 있음';
  }

  @override
  String coreOrbNotInMix(String name) {
    return '$name, 믹스에 없음';
  }

  @override
  String coreOrbVolume(String name) {
    return '$name 볼륨';
  }

  @override
  String get coreHowOften => '재생 빈도';

  @override
  String coreHowOftenOf(int n, int count) {
    return '재생 빈도, $count단계 중 $n';
  }

  @override
  String get feedbackTitle => '도움말 및 피드백';

  @override
  String get feedbackMessage => '메시지';

  @override
  String get feedbackMessageHint => '무슨 일이 있었는지, 무엇을 원하는지 알려 주세요…';

  @override
  String get feedbackEmail => '답장 받을 이메일';

  @override
  String get feedbackNote => '더 빨리 도와드릴 수 있도록 앱 버전, 기기, 계정 ID를 함께 보내요.';

  @override
  String get feedbackSend => '보내기';

  @override
  String get feedbackSent => '고마워요! 메시지를 보냈어요.';

  @override
  String get feedbackFailed => '메시지를 보내지 못했어요. 다시 시도하세요.';

  @override
  String get feedbackOffline => '인터넷에 연결되어 있지 않아요';

  @override
  String get feedbackEmptyMessage => '먼저 메시지를 작성하세요';

  @override
  String get feedbackBadEmail => '올바른 이메일을 입력하거나 비워 두세요';

  @override
  String get feedbackEmailHint => 'you@example.com';

  @override
  String formatMinutes(int minutes) {
    return '$minutes분';
  }

  @override
  String formatHours(int hours) {
    return '$hours시간';
  }

  @override
  String formatHoursMinutes(int hours, int minutes) {
    return '$hours시간 $minutes분';
  }

  @override
  String get gateUpdateRequiredTitle => '업데이트할 시간이에요';

  @override
  String get gateUpdateRequiredMessage =>
      '이 버전의 GoodNight는 더 이상 지원되지 않아요. 계속 밤을 기록하려면 업데이트하세요.';

  @override
  String get gateUpdate => '업데이트';

  @override
  String get gateMaintenanceTitle => '점검 중이에요';

  @override
  String get gateMaintenanceMessage => '더 나아지도록 손보는 중이에요. 잠시 후에 다시 시도하세요.';

  @override
  String get gateTryAgain => '다시 시도';

  @override
  String get gateChecking => '확인 중';

  @override
  String get gateUpdateAvailableTitle => '새 버전이 나왔어요';

  @override
  String get gateUpdateAvailableMessage =>
      '최신 수정 사항과 개선 사항을 받으려면 GoodNight를 업데이트하세요.';

  @override
  String get gateLater => '나중에';

  @override
  String get hapticsNotSaved => '햅틱 설정을 저장하지 못했어요.';

  @override
  String get hapticsTitle => '햅틱';

  @override
  String get hapticsSubtitle => '중요한 순간에 살짝 진동해요';

  @override
  String healthNotReached(String source) {
    return '$source에 연결하지 못했어요.';
  }

  @override
  String get healthRowSubtitle => '워치에서 가져온 밤 기록';

  @override
  String get healthNotInstalled => '설치되지 않음';

  @override
  String get healthOff => '꺼짐';

  @override
  String get healthNoData => '아직 데이터 없음';

  @override
  String get healthReading => '읽는 중';

  @override
  String get healthOpenHealthApp => '건강 앱 열기';

  @override
  String get healthOpenHealthConnect => 'Health Connect 열기';

  @override
  String get healthReadsSleep => '수면 및 수면 단계';

  @override
  String get healthReadsHeart => '심박수 및 HRV';

  @override
  String get healthReadsBreathing => '호흡수 및 혈중 산소';

  @override
  String get healthReadsTemperature => '손목 온도';

  @override
  String get healthReadsActivity => '걸음 수 및 운동';

  @override
  String get healthOnlyReadsHealth => 'GoodNight는 읽기만 해요. 건강 앱에 기록하지 않아요.';

  @override
  String get healthOnlyReadsHealthConnect =>
      'GoodNight는 읽기만 해요. Health Connect에 기록하지 않아요.';

  @override
  String get healthConnectNotInstalled => '이 휴대폰에는 아직 Health Connect가 없어요.';

  @override
  String get healthGetHealthConnect => 'Health Connect 받기';

  @override
  String get healthNothingFromHealth => '아직 건강 앱에서 들어온 데이터가 없어요.';

  @override
  String get healthNothingFromHealthConnect =>
      '아직 Health Connect에서 들어온 데이터가 없어요.';

  @override
  String get healthNoDataIos =>
      'iOS는 사용자가 무엇을 허용했는지 앱에 알려 주지 않아요. 수면을 허용했다면 다음 날 아침 워치의 밤 기록이 여기에 나타나요. 아무것도 오지 않으면 건강 앱에서 GoodNight를 켜세요.';

  @override
  String get healthNoDataAndroid =>
      '워치 앱이 Health Connect에 수면을 기록한다면, 다음 날 아침 그 밤 기록이 여기에 나타나요.';

  @override
  String get healthOffMessage =>
      '워치의 밤 기록이 매일 아침 수면 단계와 함께 들어오고, 다음 항목도 함께 들어와요:';

  @override
  String healthConnect(String source) {
    return '$source 연결';
  }

  @override
  String get healthIosAsksNext => '다음으로 iOS가 권한을 물어봐요.';

  @override
  String get healthHealthConnectAsksNext => '다음으로 Health Connect가 권한을 물어봐요.';

  @override
  String healthLastNight(String source) {
    return '지난밤 기록 출처: $source';
  }

  @override
  String healthLastNightReadAt(String source, String time) {
    return '지난밤 기록 출처: $source, $time에 읽음';
  }

  @override
  String get insightsTitle => '인사이트';

  @override
  String get insightsFailedTitle => '밤 기록을 열지 못했어요';

  @override
  String get insightsFailedMessage => '이 휴대폰에서 문제가 발생했어요.';

  @override
  String get insightsTryAgain => '다시 시도';

  @override
  String get insightsWeek => '주';

  @override
  String get insightsMonth => '월';

  @override
  String get insightsPreviousWeek => '이전 주';

  @override
  String get insightsPreviousMonth => '이전 달';

  @override
  String get insightsNextWeek => '다음 주';

  @override
  String get insightsNextMonth => '다음 달';

  @override
  String insightsPeriodSameMonth(int firstDay, String last) {
    return '$firstDay일 – $last';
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
    return '$firstYear년 $first – $lastYear년 $last';
  }

  @override
  String insightsNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count일',
    );
    return '$_temp0';
  }

  @override
  String insightsPeriodNightsAgainst(int count, String period) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count일',
    );
    return '$_temp0 · 비교 기간 $period';
  }

  @override
  String insightsNightsToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '사흘 밤만 더',
      two: '이틀 밤만 더',
      one: '하룻밤만 더',
    );
    return '$_temp0';
  }

  @override
  String insightsFewNightsWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '이번 주에는 밤 기록이 $count일뿐이에요',
      zero: '이번 주에는 밤 기록이 없어요',
    );
    return '$_temp0';
  }

  @override
  String insightsFewNightsMonth(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '이번 달에는 밤 기록이 $count일뿐이에요',
      zero: '이번 달에는 밤 기록이 없어요',
    );
    return '$_temp0';
  }

  @override
  String get insightsFirstWeekMessage => '사흘 밤을 기록하면 첫 주가 여기에 나타나요.';

  @override
  String get insightsFirstMonthMessage => '사흘 밤을 기록하면 첫 달이 여기에 나타나요.';

  @override
  String get insightsWeekNeedsNights => '한 주를 보려면 사흘 밤의 기록이 필요해요.';

  @override
  String get insightsMonthNeedsNights => '한 달을 보려면 사흘 밤의 기록이 필요해요.';

  @override
  String get insightsScore => '점수';

  @override
  String get insightsAverage => '평균';

  @override
  String get insightsTimeAsleep => '수면 시간';

  @override
  String get insightsScoreSemantic => '밤별 점수';

  @override
  String insightsScoreSemanticAverage(int average) {
    return '밤별 점수, 평균 $average';
  }

  @override
  String get insightsTimeAsleepSemantic => '목표 대비 밤별 수면 시간';

  @override
  String get insightsScoreSameWeek => '지난주와 같아요';

  @override
  String get insightsScoreSameMonth => '지난달과 같아요';

  @override
  String insightsScoreChangeWeek(String change) {
    return '지난주 대비 $change';
  }

  @override
  String insightsScoreChangeMonth(String change) {
    return '지난달 대비 $change';
  }

  @override
  String get insightsGoalExact => '목표와 딱 맞아요';

  @override
  String insightsGoalUnder(String distance, String goal) {
    return '목표 $goal보다 $distance 부족';
  }

  @override
  String insightsGoalOver(String distance, String goal) {
    return '목표 $goal보다 $distance 초과';
  }

  @override
  String insightsGoalReached(int reached, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count일',
    );
    return '$_temp0 중 $reached일 목표를 달성했어요.';
  }

  @override
  String get insightsBedAndWake => '취침과 기상';

  @override
  String insightsTargets(String bed, String wake) {
    return '목표 $bed – $wake';
  }

  @override
  String insightsClockRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get insightsOnAverage => '평균';

  @override
  String insightsBedWakeSemantic(String bed, String wake) {
    return '밤별 취침 및 기상 시간, 평균 $bed부터 $wake까지';
  }

  @override
  String get insightsSunTitle => '취침, 기상 그리고 해';

  @override
  String insightsDaylightLength(String length) {
    return '낮 길이 $length';
  }

  @override
  String insightsSunSemantic(String sunset, String sunrise) {
    return '낮 시간 대비 밤별 취침 및 기상 시간, 일몰 $sunset, 일출 $sunrise';
  }

  @override
  String get insightsAsleep => '수면';

  @override
  String get insightsDaylight => '낮';

  @override
  String get insightsWakeAroundSunrise => '해 뜰 무렵에 일어나요.';

  @override
  String insightsWakeBeforeSunrise(String duration) {
    return '해 뜨기 약 $duration 전에 일어나요.';
  }

  @override
  String insightsWakeAfterSunrise(String duration) {
    return '해 뜨고 약 $duration 후에 일어나요.';
  }

  @override
  String insightsDaysAsLong(String day) {
    return '$day과 낮 길이가 같아요.';
  }

  @override
  String insightsDaysShorter(String duration, String day) {
    return '낮이 $day보다 $duration 짧아요.';
  }

  @override
  String insightsDaysLonger(String duration, String day) {
    return '낮이 $day보다 $duration 길어요.';
  }

  @override
  String insightsDayInYear(String day, int year) {
    return '$year년 $day';
  }

  @override
  String get insightsRegularity => '규칙성';

  @override
  String get insightsBedSpread => '취침 시간 편차';

  @override
  String get insightsWakeSpread => '기상 시간 편차';

  @override
  String insightsSpreadValue(String duration) {
    return '± $duration';
  }

  @override
  String get insightsSpreadSame => '이전과 같이 꾸준해요';

  @override
  String insightsSpreadSteadier(String duration) {
    return '$duration 더 꾸준해짐';
  }

  @override
  String insightsSpreadLessSteady(String duration) {
    return '$duration 덜 꾸준해짐';
  }

  @override
  String get insightsSpreadNote => '보통의 밤에 평균 시간에서 얼마나 벗어나는지 보여 줘요.';

  @override
  String get insightsStages => '단계';

  @override
  String insightsStagesNote(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count일',
    );
    return '$_temp0 · 평균적인 밤';
  }

  @override
  String get insightsSleepDebt => '수면 부채';

  @override
  String get insightsDebtLastDays => '최근 14일';

  @override
  String get insightsDebtOverLastDays => '최근 14일 동안';

  @override
  String get insightsDebtOverTheseDays => '이 14일 동안';

  @override
  String insightsDebtSemanticLastDays(String debt) {
    return '최근 14일 동안의 수면 부채: $debt';
  }

  @override
  String insightsDebtSemanticPeriod(String period, String debt) {
    return '$period 동안의 수면 부채: $debt';
  }

  @override
  String insightsDebtNote(String goal) {
    return '$goal보다 적게 잔 밤마다 쌓이고, 더 잔 밤마다 조금씩 갚아요.';
  }

  @override
  String get insightsFactors => '요인';

  @override
  String get insightsLast90Days => '최근 90일';

  @override
  String get insightsFactorsWaiting =>
      '최근 90일 중 해당 요인이 있는 밤 5일과 없는 밤 5일이 모이면 요인이 나타나요.';

  @override
  String get insightsFactorsIntro =>
      '각 요인이 있는 밤과 없는 밤을 비교해요. 원인이 아니라 일어난 일일 뿐이에요.';

  @override
  String get insightsFactorBarsScore => '막대: 해당 밤의 점수를 없는 밤과 비교해요. 탭하면 읽어 드려요.';

  @override
  String get insightsFactorBarsTimeAsleep =>
      '막대: 해당 밤의 수면 시간(분)을 없는 밤과 비교해요. 탭하면 읽어 드려요.';

  @override
  String get insightsFactorActiveDay => '활동적인 하루';

  @override
  String get insightsFactorWorkout => '워크아웃';

  @override
  String get insightsFactorLateWorkout => '늦은 워크아웃';

  @override
  String get insightsTagCaffeineLate => '늦은 카페인';

  @override
  String get insightsTagAlcohol => '음주';

  @override
  String get insightsTagLateMeal => '늦은 식사';

  @override
  String get insightsTagExercise => '운동';

  @override
  String get insightsTagStress => '스트레스';

  @override
  String get insightsTagScreenInBed => '침대에서 화면';

  @override
  String get insightsTagNap => '낮잠';

  @override
  String get insightsTagUnwell => '몸이 안 좋음';

  @override
  String get insightsTagInSentenceCaffeineLate => '늦은 카페인';

  @override
  String get insightsTagInSentenceAlcohol => '음주';

  @override
  String get insightsTagInSentenceLateMeal => '늦은 식사';

  @override
  String get insightsTagInSentenceExercise => '운동';

  @override
  String get insightsTagInSentenceStress => '스트레스';

  @override
  String get insightsTagInSentenceScreenInBed => '침대에서 화면';

  @override
  String get insightsTagInSentenceNap => '낮잠';

  @override
  String get insightsTagInSentenceUnwell => '몸이 안 좋음';

  @override
  String get insightsNightsWithCaffeineLate => '늦게 카페인을 섭취한';

  @override
  String get insightsNightsWithAlcohol => '술을 마신';

  @override
  String get insightsNightsWithLateMeal => '늦게 식사한';

  @override
  String get insightsNightsWithExercise => '운동한';

  @override
  String get insightsNightsWithStress => '스트레스를 받은';

  @override
  String get insightsNightsWithScreenInBed => '침대에서 화면을 본';

  @override
  String get insightsNightsAfterNap => '낮잠을 잔';

  @override
  String get insightsNightsWhenUnwell => '몸이 안 좋았던';

  @override
  String get insightsNightsAfterActiveDay => '활동적인 하루를 보낸';

  @override
  String get insightsNightsAfterWorkout => '워크아웃을 한';

  @override
  String get insightsNightsAfterLateWorkout => '늦게 워크아웃을 한';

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
      other: '$count일',
    );
    String _temp1 = intl.Intl.selectLogic(score, {
      'lower': '점수는 $points점 낮았고',
      'higher': '점수는 $points점 높았고',
      'other': '점수는 같았고',
    });
    String _temp2 = intl.Intl.selectLogic(slept, {
      'less': '$duration 덜 잤어요',
      'more': '$duration 더 잤어요',
      'other': '잠잔 시간은 같았어요',
    });
    return '$nights 밤 $_temp0 동안 $_temp1 $_temp2.';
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
      other: '$count일',
    );
    String _temp1 = intl.Intl.selectLogic(score, {
      'lower': '점수는 $points점 낮았고',
      'higher': '점수는 $points점 높았고',
      'other': '점수는 같았고',
    });
    String _temp2 = intl.Intl.selectLogic(slept, {
      'less': '$duration 덜 잤어요',
      'more': '$duration 더 잤어요',
      'other': '잠잔 시간은 같았어요',
    });
    return '출처: $source. $nights 밤 $_temp0 동안 $_temp1 $_temp2.';
  }

  @override
  String insightsFactorProgressWith(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total일',
    );
    return '있는 밤 $_temp0 중 $count일';
  }

  @override
  String insightsFactorProgressWithout(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total일',
    );
    return '없는 밤 $_temp0 중 $count일';
  }

  @override
  String insightsGatheringOne(String first) {
    return '$first 항목은 아직 밤 기록을 모으는 중이에요.';
  }

  @override
  String insightsGatheringTwo(String first, String second) {
    return '$first, $second 항목은 아직 밤 기록을 모으는 중이에요.';
  }

  @override
  String insightsGatheringMore(String first, String second, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '태그 $count개',
    );
    return '$first, $second 외 $_temp0는 아직 밤 기록을 모으는 중이에요.';
  }

  @override
  String get journalTitle => '일지';

  @override
  String get journalAddNight => '밤 추가';

  @override
  String get journalDeleteFailed => '밤 기록을 삭제하지 못했어요. 다시 시도하세요.';

  @override
  String get journalLoadFailedTitle => '밤 기록을 열지 못했어요';

  @override
  String get journalLoadFailedMessage => '이 휴대폰에서 문제가 발생했어요.';

  @override
  String get journalTryAgain => '다시 시도';

  @override
  String get journalEmptyTitle => '아직 밤 기록이 없어요';

  @override
  String get journalEmptyMessage => '아침마다 하나씩 밤 기록이 여기에 쌓여요.';

  @override
  String journalMonthAverages(int score, String duration) {
    return '평균 $score · $duration';
  }

  @override
  String get journalDelete => '삭제';

  @override
  String get journalManual => '직접 입력';

  @override
  String get journalEditNight => '밤 편집';

  @override
  String get journalAddNightMessage => '취침 시간과 기상 시간으로 부분 점수를 매겨요.';

  @override
  String get journalEditNightMessage => '직접 추가함 · 부분 점수';

  @override
  String get journalSave => '저장';

  @override
  String get journalDeleteNight => '밤 기록 삭제';

  @override
  String get journalWakeNotAfterBed => '기상 시간은 취침 시간 이후여야 해요';

  @override
  String journalTooLong(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '밤은 최대 $hours시간까지 가능해요',
    );
    return '$_temp0';
  }

  @override
  String get journalInFuture => '아직 끝나지 않은 밤이에요';

  @override
  String get journalWokeUpOn => '일어난 날';

  @override
  String journalDayTaken(String day) {
    return '$day에 이미 밤 기록이 있어요';
  }

  @override
  String get journalOpenIt => '열기';

  @override
  String get journalBedTime => '취침 시간';

  @override
  String get journalWakeTime => '기상 시간';

  @override
  String journalInBed(String duration) {
    return '침대에서 $duration';
  }

  @override
  String get journalSaveFailed => '밤 기록을 저장하지 못했어요. 다시 시도하세요.';

  @override
  String get journalWokeUpOnMessage => '밤은 일어난 날에 기록돼요.';

  @override
  String get journalDone => '완료';

  @override
  String get journalToday => '오늘';

  @override
  String get journalYesterday => '어제';

  @override
  String get languageTitle => '언어';

  @override
  String get languagePhone => '휴대폰 언어';

  @override
  String languagePhoneNow(String language) {
    return '휴대폰 언어($language)';
  }

  @override
  String get languageSaveFailed => '언어를 저장하지 못했어요.';

  @override
  String get nightTagCaffeineLate => '늦은 카페인';

  @override
  String get nightTagAlcohol => '음주';

  @override
  String get nightTagLateMeal => '늦은 식사';

  @override
  String get nightTagExercise => '운동';

  @override
  String get nightTagStress => '스트레스';

  @override
  String get nightTagScreenInBed => '침대에서 화면';

  @override
  String get nightTagNap => '낮잠';

  @override
  String get nightTagUnwell => '몸이 안 좋음';

  @override
  String get nightTargetsReadFailed => '수면 목표를 읽지 못했어요.';

  @override
  String get nightTargetsSaveFailed => '수면 목표를 저장하지 못했어요.';

  @override
  String get nightSettingsSection => '수면';

  @override
  String get nightSleepGoal => '수면 목표';

  @override
  String get nightWakeUpBy => '기상 시간';

  @override
  String nightWakeOutOfRange(String earliest, String latest) {
    return '기상 시간은 $earliest에서 $latest 사이여야 해요.';
  }

  @override
  String nightGoalTooLong(String longest) {
    return '수면 목표는 최대 $longest까지예요.';
  }

  @override
  String get nightBed => '취침';

  @override
  String get nightBedSubtitle => '수면 목표와 스마트 알람 구간으로 계산해요';

  @override
  String get nightSave => '저장';

  @override
  String nightActivityWakeUpBy(String time) {
    return '$time까지 기상';
  }

  @override
  String nightActivitySmartFrom(String time) {
    return '$time부터 스마트 알람';
  }

  @override
  String get nightActivitySnoozed => '다시 알림 중';

  @override
  String nightActivityRingsAgainAt(String time) {
    return '$time에 다시 울려요';
  }

  @override
  String get nightActivityGoodMorning => '좋은 아침이에요';

  @override
  String nightActivityWakeUpByRangAt(String wake, String rang) {
    return '$wake까지 기상 · $rang에 울림';
  }

  @override
  String get nightActivityTapToEnd => '탭해서 밤을 마무리하세요';

  @override
  String nightActivitySnooze(String duration) {
    return '$duration 후 다시 알림';
  }

  @override
  String get nightActivityStop => '중단';

  @override
  String get onboardingContinue => '계속';

  @override
  String get onboardingNotNow => '나중에';

  @override
  String get onboardingTryAgain => '다시 시도';

  @override
  String get onboardingSave => '저장';

  @override
  String get onboardingBack => '뒤로';

  @override
  String get onboardingHaveAccount => '이미 계정이 있어요';

  @override
  String onboardingSystemAsksNext(String system) {
    return '다음으로 $system에서 물어봐요.';
  }

  @override
  String get onboardingStoreAppleHealth => 'Apple Health';

  @override
  String get onboardingStoreHealthApp => '건강';

  @override
  String get onboardingStoreHealthConnect => 'Health Connect';

  @override
  String get onboardingFinishSignInFailed => '로그인을 마치지 못했어요.';

  @override
  String get onboardingWelcomeTitle => '잠을, 부드럽게 측정해요';

  @override
  String get onboardingWelcomeBody =>
      'Puff가 함께 당신의 밤을 알아 갈 거예요. 몇 가지 질문에 답하면 오늘 밤부터 시작할 수 있어요.';

  @override
  String get onboardingWelcomeStart => '시작하기';

  @override
  String get onboardingReasonsTitle => '어떤 이유로 오셨나요?';

  @override
  String get onboardingReasonsSubtitle => '해당하는 것을 모두 고르세요. 그에 맞춰 플랜을 만들어요.';

  @override
  String get onboardingReasonFallingAsleep => '잠들기';

  @override
  String get onboardingReasonSleepingThrough => '밤새 깨지 않고 자기';

  @override
  String get onboardingReasonWakingRested => '개운하게 일어나기';

  @override
  String get onboardingReasonUnderstandingSleep => '내 수면 이해하기';

  @override
  String get onboardingReasonSnoring => '코골이';

  @override
  String get onboardingFactorsTitle => '무엇이 잠에 영향을 주나요?';

  @override
  String get onboardingFactorsSubtitle =>
      '해당하는 것을 고르세요. 팁과 Puff가 귀 기울일 소리가 여기서 정해져요.';

  @override
  String get onboardingFactorStress => '스트레스';

  @override
  String get onboardingFactorSnoring => '코골이';

  @override
  String get onboardingFactorLateScreens => '늦은 화면 사용';

  @override
  String get onboardingFactorIrregularSchedule => '불규칙한 일정';

  @override
  String get onboardingFactorRacingThoughts => '꼬리를 무는 생각';

  @override
  String get onboardingFactorTemperature => '온도';

  @override
  String get onboardingFactorPartner => '파트너';

  @override
  String get onboardingFactorChildren => '아이';

  @override
  String get onboardingFactorPet => '반려동물';

  @override
  String get onboardingFactorNoise => '소음';

  @override
  String get onboardingFactorBathroomBreaks => '화장실';

  @override
  String get onboardingFactorCaffeine => '카페인';

  @override
  String get onboardingFactorAlcohol => '음주';

  @override
  String get onboardingSexTitle => '성별이 어떻게 되나요?';

  @override
  String get onboardingSexSubtitle =>
      '수면은 살아가면서 저마다 다르게 변해요. 인사이트를 맞추는 데만 사용해요.';

  @override
  String get onboardingSexFemale => '여성';

  @override
  String get onboardingSexMale => '남성';

  @override
  String get onboardingSexNotSaid => '밝히고 싶지 않음';

  @override
  String get onboardingAgeTitle => '나이가 어떻게 되나요?';

  @override
  String get onboardingAgeSubtitle => '필요한 수면 시간은 나이에 따라 달라져요.';

  @override
  String onboardingAgeUnit(int age) {
    String _temp0 = intl.Intl.pluralLogic(age, locale: localeName, other: '세');
    return '$_temp0';
  }

  @override
  String get onboardingAgeNotSaid => '밝히고 싶지 않음';

  @override
  String get onboardingConsentTitle => '내 수면 데이터';

  @override
  String get onboardingConsentProcessTitle => '처리하는 정보';

  @override
  String onboardingConsentProcessBody(String store) {
    return '밤사이 움직임과 방의 소리, 답변, 그리고 허용한 경우 $store 데이터.';
  }

  @override
  String get onboardingConsentWhereTitle => '데이터가 가는 곳';

  @override
  String get onboardingConsentWhereBody =>
      '매일 밤 기록은 계정에 백업되고 GoodNight 수면 모델의 학습에 쓰여요. ‘클립 저장’을 꺼도 밤에 난 소리의 짧은 녹음이 학습용으로 전송돼요. 기술 메모도 함께 전송돼요. 앱이 열려 있거나 소리를 재생한 때, 통화 같은 중단, 휴대폰 볼륨 등이에요.';

  @override
  String get onboardingConsentAnalyticsTitle => '사용 및 충돌 보고서가 켜져 있어요';

  @override
  String onboardingConsentAnalyticsBody(String store) {
    return '이름이 아닌 무작위 ID와 연결돼요. 동의하면 휴대폰이 측정한 밤의 결과와 각 밤의 출처도 포함되지만, $store의 값이나 녹음은 절대 포함되지 않아요. 설정에서 끌 수 있어요.';
  }

  @override
  String get onboardingConsentAgree => '동의하고 계속';

  @override
  String get onboardingConsentPolicy => '개인정보 처리방침 읽기';

  @override
  String get onboardingConsentReadOn => '계속 읽기';

  @override
  String get onboardingConsentNotReady =>
      '아직 준비가 안 됐나요? 동의하기 전까지 답변은 이 휴대폰에만 있어요.';

  @override
  String get onboardingConsentFailed => '동의를 저장하지 못했어요. 다시 시도하세요.';

  @override
  String get onboardingHealthPastTitle => '지난 밤 기록';

  @override
  String onboardingHealthPastBody(String store) {
    return 'GoodNight가 $store에 이미 있는 밤 기록을 읽어서 그 기록에서 플랜을 시작해요.';
  }

  @override
  String get onboardingHealthStagesTitle => '워치의 수면 단계';

  @override
  String get onboardingHealthStagesBodyApple =>
      'Apple Watch를 차고 자면 수면 단계와 심박수가 함께 들어와요.';

  @override
  String get onboardingHealthStagesBodyAndroid =>
      '워치나 밴드를 차고 자면 수면 단계와 심박수가 함께 들어와요.';

  @override
  String get onboardingHealthReadOnlyTitle => '읽기 전용';

  @override
  String get onboardingHealthReadOnlyBody => '워치가 없나요? GoodNight는 워치 없이도 작동해요.';

  @override
  String onboardingHealthAllow(String store) {
    return '$store 허용';
  }

  @override
  String get onboardingSleepSoFarTitle => '지금까지의 수면';

  @override
  String onboardingSleepSoFarSubtitle(String store) {
    return '$store에서 가져왔어요. 시간을 탭하면 바꿀 수 있어요.';
  }

  @override
  String get onboardingSleepSoFarConfirm => '맞아요';

  @override
  String get onboardingUsualSleepTitle => '보통 언제 자나요?';

  @override
  String get onboardingUsualSleepSubtitle => '언제든 바꿀 수 있어요.';

  @override
  String onboardingNoHistory(String store) {
    return '아직 $store에 수면 기록이 없으니 평소 시간으로 시작하세요.';
  }

  @override
  String get onboardingBedTime => '취침 시간';

  @override
  String get onboardingWakeTime => '기상 시간';

  @override
  String onboardingGoalLine(String goal) {
    return '수면 $goal · 내 목표';
  }

  @override
  String get onboardingGoalNote => '설정에서 바꿀 수 있어요.';

  @override
  String onboardingHealthNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '지난 $count일 밤',
      one: '지난밤',
    );
    return '$_temp0';
  }

  @override
  String onboardingHealthSource(String store, String source) {
    return '$store · $source';
  }

  @override
  String get onboardingInBedOnAverage => '평균 침대에 있는 시간';

  @override
  String get onboardingUsualBedTime => '평소 취침 시간';

  @override
  String get onboardingUsualWakeTime => '평소 기상 시간';

  @override
  String onboardingChartNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '지난 $count일 밤',
      one: '지난밤',
    );
    return '$_temp0';
  }

  @override
  String onboardingChartSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '지난 $count일 밤의 취침 및 기상 시간',
      one: '지난밤의 취침 및 기상 시간',
    );
    return '$_temp0';
  }

  @override
  String onboardingHealthSays(String time) {
    return '건강 데이터: $time. 맞다고 느끼는 시간을 고르세요.';
  }

  @override
  String onboardingTimeSemantics(String label, String time) {
    return '$label, $time';
  }

  @override
  String get onboardingWatchTitle => '잘 때 워치를 차나요?';

  @override
  String onboardingWatchSubtitle(String store) {
    return 'GoodNight가 $store에서 읽어 와요.';
  }

  @override
  String get onboardingWatchPhoneOnly => '아니요, 휴대폰만';

  @override
  String get onboardingWatchApple => 'Apple Watch';

  @override
  String get onboardingWatchOther => '다른 워치나 밴드';

  @override
  String get onboardingWatchAny => '워치나 밴드';

  @override
  String get onboardingWatchNote => '워치가 있으면 수면 단계는 워치에서, 소리는 휴대폰에서 가져와요.';

  @override
  String get onboardingTourMorningTitle => '매일 아침, 짧은 다시 보기';

  @override
  String get onboardingTourMorningBody => '몇 초 동안 밤이 재생된 뒤 리포트가 자리를 잡아요.';

  @override
  String get onboardingListeningFailed => '방의 소리를 듣지 못했어요.';

  @override
  String get onboardingListeningTitle => '방의 소리를 들어 볼게요';

  @override
  String get onboardingListeningTryIt =>
      '지금 해 보세요: 말을 하거나 손뼉을 쳐 보세요. 레벨이 올라가는 게 보여요.';

  @override
  String get onboardingListeningAllow => '마이크 허용';

  @override
  String get onboardingListeningRefusedTitle => 'Puff가 방의 소리를 들을 수 없어요';

  @override
  String get onboardingListeningRefusedBody =>
      '마이크가 없으면 휴대폰이 밤의 소리를 들을 수 없어요. 나중에 설정에서 허용할 수 있어요.';

  @override
  String get onboardingListeningPrompt => '기침하거나, 말하거나, 소리를 내 보세요.';

  @override
  String get onboardingRoomLevelUnknown => '방 소음 레벨 알 수 없음';

  @override
  String onboardingRoomLevel(int level) {
    String _temp0 = intl.Intl.pluralLogic(
      level,
      locale: localeName,
      other: '방 소음 레벨 $level데시벨',
    );
    return '$_temp0';
  }

  @override
  String get onboardingLevelUnknown => '– dB';

  @override
  String onboardingLevel(int level) {
    return '${level}dB';
  }

  @override
  String get onboardingOpenSettings => '설정 열기';

  @override
  String onboardingRoomRests(int level) {
    return '방의 평소 소음은 ${level}dB예요';
  }

  @override
  String get onboardingRoomRestsNote => '밤에는 Puff가 이보다 큰 소리를 기록해요.';

  @override
  String get onboardingAlarmSaveFailed => '알람을 저장하지 못했어요.';

  @override
  String get onboardingWakeUpBy => '기상 시간';

  @override
  String onboardingWakeUpBySemantics(String time) {
    return '$time까지 기상';
  }

  @override
  String get onboardingWindowOff => '끔';

  @override
  String onboardingAlarmAtWake(String wake) {
    return '깊은 수면 중이어도 $wake에 울려요.';
  }

  @override
  String onboardingAlarmBetween(String from, String wake) {
    return '$from에서 $wake 사이, 가장 얕게 잠든 순간에 울려요.';
  }

  @override
  String onboardingBedStays(String bed, String goal) {
    return '$goal 수면을 위해 취침 시간은 $bed 그대로예요.';
  }

  @override
  String onboardingBedMoves(String bed, String goal) {
    return '$goal을 자도록 취침 시간이 $bed로 바뀌어요.';
  }

  @override
  String onboardingNeverAfter(String wake) {
    return '$wake 이후에는 절대 울리지 않아요.';
  }

  @override
  String get onboardingSetAlarm => '알람 설정';

  @override
  String get onboardingWakeSheetMessage =>
      '스마트 알람은 더 일찍 울릴 수는 있지만, 더 늦게 울리지는 않아요.';

  @override
  String onboardingWakeOutOfRange(String earliest, String latest) {
    return '기상 시간은 $earliest에서 $latest 사이여야 해요.';
  }

  @override
  String onboardingBedOutOfRange(String earliest, String latest) {
    return '취침 시간은 $earliest에서 $latest 사이여야 해요.';
  }

  @override
  String get onboardingFirstMixTitle => '지금까지 재생되던 사운드예요.';

  @override
  String get onboardingFirstMixBody =>
      '나만의 믹스로 만들어 보세요. 사운드를 끌어 넣거나 빼고, 탭해서 볼륨을 맞추세요. 바로 들리고, 첫 번째 믹스로 저장돼요.';

  @override
  String get onboardingNudgeOff => '취침 알림 꺼짐';

  @override
  String get onboardingNudgeTitle => '잠들기 전 알림';

  @override
  String onboardingNudgeNoteTitle(String time) {
    return '$time에 조용한 알림';
  }

  @override
  String onboardingNudgeLeadHalfHour(String bed) {
    return '취침 시간 $bed의 30분 전이에요.';
  }

  @override
  String onboardingNudgeLeadHour(String bed) {
    return '취침 시간 $bed의 1시간 전이에요.';
  }

  @override
  String onboardingNudgeLeadMinutes(int minutes, String bed) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '취침 시간 $bed의 $minutes분 전이에요.',
    );
    return '$_temp0';
  }

  @override
  String get onboardingNudgeOnlyTitle => '이 알림만';

  @override
  String get onboardingNudgeOnlyBody => '소식도, 광고도 없어요. 직접 정한 알림만 보내요.';

  @override
  String get onboardingNudgeChangeTitle => '언제든 바꿀 수 있어요';

  @override
  String get onboardingNudgeChangeBody => '설정에서 언제든 시간을 옮기거나 끌 수 있어요.';

  @override
  String get onboardingNudgeAllow => '알림 허용';

  @override
  String get onboardingNudgeDeclined =>
      '지금은 알림 없이 진행해요. 설정 › 알림에서 언제든 켤 수 있어요.';

  @override
  String get onboardingNudgeOffTitle => '알림이 꺼져 있어요';

  @override
  String onboardingNudgeOffBody(String system, String time) {
    return '알람 단계에서 알림을 껐어요. $system 설정에서 켜면 $time에 알려 드려요.';
  }

  @override
  String get onboardingNudgeTurnOn => '켜기';

  @override
  String get onboardingLocationRealTitle => '진짜 하늘';

  @override
  String get onboardingLocationRealBody =>
      '오늘 밤 화면이 내 지역의 일몰과 함께 저물고 일출과 함께 깨어나요.';

  @override
  String get onboardingLocationMorningTitle => '아침 햇살';

  @override
  String get onboardingLocationMorningBody =>
      '매일 아침 해가 뜨는 시간을 알려 줘서 일찍 햇빛을 쬘 수 있어요.';

  @override
  String get onboardingLocationSeasonsTitle => '나의 계절';

  @override
  String get onboardingLocationSeasonsBody => '인사이트에서 낮의 길이를 수면과 나란히 보여 줘요.';

  @override
  String get onboardingLocationFromZone => '시간대 기준';

  @override
  String get onboardingLocationTitle => '나만의 하늘';

  @override
  String get onboardingLocationAllow => '위치 허용';

  @override
  String onboardingLocationPrivacy(String system) {
    return '대략적인 위치만 사용하고, 이 휴대폰에만 저장돼요. 다음으로 $system에서 물어봐요.';
  }

  @override
  String get onboardingLocationRefused =>
      '그래도 괜찮아요. 나중에 설정 › 일출·일몰 시간에서 위치를 사용할 수 있어요.';

  @override
  String onboardingLocationRefusedCity(String city) {
    return '그래도 괜찮아요. 일출과 일몰은 시간대($city) 기준으로 계산돼요. 나중에 설정 › 일출·일몰 시간에서 위치를 사용할 수 있어요.';
  }

  @override
  String onboardingLocationSkyLabel(String month, String dayLength) {
    return '$month · $dayLength';
  }

  @override
  String get onboardingBuildingTitle => '플랜을 만드는 중';

  @override
  String get onboardingBuildingBody => '답변을 바탕으로 한 단계씩.';

  @override
  String get onboardingSeeMyPlan => '내 플랜 보기';

  @override
  String onboardingPlanTargets(String wake, String goal) {
    return '기상 $wake, 수면 $goal';
  }

  @override
  String onboardingPlanTargetsResult(String bed, String lightsOut) {
    return '$bed에 취침, $lightsOut까지 불 끄기';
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
      other: '$count개',
    );
    return '$first, $second, $third 외 $_temp0';
  }

  @override
  String onboardingPlanConcernsResult(int count, String countWord) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '리포트에서 $countWord 모두 살펴봐요',
      two: '리포트에서 둘 다 살펴봐요',
      one: '리포트에서 살펴봐요',
    );
    return '$_temp0';
  }

  @override
  String onboardingPlanCountWord(String count) {
    String _temp0 = intl.Intl.selectLogic(count, {
      '3': '세 가지',
      '4': '네 가지',
      '5': '다섯 가지',
      '6': '여섯 가지',
      '7': '일곱 가지',
      '8': '여덟 가지',
      '9': '아홉 가지',
      '10': '열 가지',
      'other': '$count가지',
    });
    return '$_temp0';
  }

  @override
  String onboardingPlanRoomResult(int level) {
    return 'Puff가 ${level}dB 이상의 소리를 기록해요';
  }

  @override
  String onboardingPlanWatch(int count, String source) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$source, 지난 $count일 밤',
      one: '$source, 지난밤',
    );
    return '$_temp0';
  }

  @override
  String onboardingPlanWatchAverage(String asleep) {
    return '평균 $asleep';
  }

  @override
  String onboardingPlanWatchAverageGain(String asleep, String gain) {
    return '평균 $asleep · $gain 더 잘 수 있어요';
  }

  @override
  String onboardingPlanSunrise(String time) {
    return '내 위치의 일출 $time';
  }

  @override
  String onboardingPlanSmartWindow(String from, String wake) {
    return '스마트 알람 구간 $from – $wake';
  }

  @override
  String onboardingPlanWakeAt(String wake) {
    return '$wake에 기상';
  }

  @override
  String get onboardingConcernFallingAsleep => '잠들기';

  @override
  String get onboardingConcernWakingAtNight => '밤중에 깨기';

  @override
  String get onboardingConcernWakingTired => '피곤하게 일어나기';

  @override
  String get onboardingConcernSnoring => '코골이';

  @override
  String get onboardingConcernUnderstandingSleep => '내 수면 이해하기';

  @override
  String get onboardingConcernStress => '스트레스';

  @override
  String get onboardingConcernLateScreens => '늦은 화면 사용';

  @override
  String get onboardingConcernIrregularSchedule => '불규칙한 일정';

  @override
  String get onboardingConcernRacingThoughts => '꼬리를 무는 생각';

  @override
  String get onboardingConcernTemperature => '방 온도';

  @override
  String get onboardingConcernPartner => '파트너';

  @override
  String get onboardingConcernChildren => '아이';

  @override
  String get onboardingConcernPet => '반려동물';

  @override
  String get onboardingConcernNoise => '소음';

  @override
  String get onboardingConcernBathroomBreaks => '화장실';

  @override
  String get onboardingConcernCaffeine => '늦은 카페인';

  @override
  String get onboardingConcernAlcohol => '음주';

  @override
  String get onboardingSummaryChapter => '3장 · 나의 플랜';

  @override
  String get onboardingSummaryTitle => '나의 플랜';

  @override
  String onboardingSummaryReminder(String time) {
    return '$time에 취침 알림';
  }

  @override
  String get onboardingStagesApple => 'Apple Watch의 수면 단계';

  @override
  String get onboardingStagesWatch => '워치의 수면 단계';

  @override
  String get onboardingSoundsPhone => '휴대폰으로 듣는 소리';

  @override
  String get onboardingMovementPhone => '매트리스 위 휴대폰으로 느끼는 움직임';

  @override
  String get onboardingJournalNights => '일지에 직접 추가하는 밤';

  @override
  String get onboardingJournalMicOff => '마이크가 꺼져 있어서 휴대폰으로 측정하지 않아요';

  @override
  String get onboardingEveryNight => '매일 밤';

  @override
  String onboardingGoalPerNight(String goal) {
    return '하룻밤 $goal';
  }

  @override
  String onboardingSmartFrom(String time) {
    return '$time부터 스마트 알람';
  }

  @override
  String get onboardingSignInFailed => '로그인하지 못했어요.';

  @override
  String get onboardingSignInTitle => '밤 기록 지키기';

  @override
  String get onboardingSignInBody =>
      '밤 기록과 구독이 계정에 남아서, 이 휴대폰에서도 다음 휴대폰에서도 그대로예요.';

  @override
  String get onboardingSignInApple => 'Apple로 로그인';

  @override
  String get onboardingSignInGoogle => 'Google로 계속하기';

  @override
  String get onboardingSignInEmail => '이메일로 계속하기';

  @override
  String get onboardingSoundsGathering => '밤의 사운드를 모으는 중';

  @override
  String get onboardingSoundsOfflineTitle => '사운드를 받으려면 연결이 필요해요';

  @override
  String get onboardingSoundsFailedTitle => '사운드를 불러오지 못했어요';

  @override
  String get onboardingSoundsOfflineBody =>
      'GoodNight는 밤의 사운드를 한 번만 내려받아요. 그다음에는 오프라인으로 재생돼요.';

  @override
  String get onboardingSoundsFailedBody => 'GoodNight가 잠시 후 스스로 다시 시도해요.';

  @override
  String onboardingTrialTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '처음 $count일 밤은 무료예요',
      one: '첫날 밤은 무료예요',
    );
    return '$_temp0';
  }

  @override
  String get onboardingTrialTonight => '오늘 밤';

  @override
  String onboardingTrialNight(int night) {
    return '$night일째 밤';
  }

  @override
  String get onboardingTrialOpensTitle => '오늘 밤: 모든 기능이 열려요';

  @override
  String get onboardingTrialOpensLine => '오늘은 결제하지 않아요.';

  @override
  String onboardingTrialReminderTitle(int night) {
    return '$night일째 밤: 알려 드려요';
  }

  @override
  String get onboardingTrialReminderLine => '끝나기 이틀 전에 알림을 보내요.';

  @override
  String get onboardingTrialCheckDate => '설정에서 날짜를 확인하세요.';

  @override
  String onboardingTrialPlanTitle(int night) {
    return '$night일째 밤 이후: 플랜이 시작돼요';
  }

  @override
  String get onboardingTrialPlanLine => '그 전에 언제든 취소하면 요금이 청구되지 않아요.';

  @override
  String onboardingTrialTryFor(String price) {
    return '$price에 체험하기';
  }

  @override
  String onboardingTrialNightsLabel(int count, int reminder) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '오늘 밤부터 $count일 밤 무료, $reminder일째 밤에 알려 드려요.',
    );
    return '$_temp0';
  }

  @override
  String onboardingTrialNightsLabelNoReminder(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '오늘 밤부터 $count일 밤 무료.',
    );
    return '$_temp0';
  }

  @override
  String get reminderChannelName => '취침 알림';

  @override
  String get reminderChannelDescription => '목표 취침 시간 전에 알려 드려요.';

  @override
  String get reminderNotificationTitle => '이제 하루를 마무리할 시간이에요';

  @override
  String reminderNotificationBody(String time, String goal) {
    return '$time에 잠자리에 들면 $goal 목표를 지킬 수 있어요.';
  }

  @override
  String get reminderUnreadable => '취침 알림 설정을 읽지 못했어요. 기본값을 보여 드려요.';

  @override
  String get reminderNotSaved => '취침 알림 설정을 저장하지 못했어요.';

  @override
  String get reminderSection => '알림';

  @override
  String get reminderTitle => '취침 알림';

  @override
  String get reminderOff => '끔';

  @override
  String get reminderNotificationsOff => '알림이 꺼져 있어서 취침 알림을 보여 줄 수 없어요.';

  @override
  String reminderSheetMessage(String time) {
    return '기상 시간과 수면 목표로 정한 취침 시간 $time 전에 알려 드려요.';
  }

  @override
  String reminderAt(String time) {
    return '$time에';
  }

  @override
  String get reminderRemindMe => '알림 시점';

  @override
  String reminderLeadBefore(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes분 전',
    );
    return '$_temp0';
  }

  @override
  String get reminderRefusedTitle => '알림이 꺼져 있어요';

  @override
  String reminderRefusedMessage(String system) {
    return '취침 알림은 켜져 있지만, 알림을 허용하기 전까지 $system에서 보여 주지 않아요.';
  }

  @override
  String get reminderTurnOn => '켜기';

  @override
  String get reminderNotNow => '나중에';

  @override
  String get reviewTitle => 'GoodNight가 마음에 드세요?';

  @override
  String get reviewMessage => '답변해 주시면 앱을 개선하는 데 도움이 돼요.';

  @override
  String get reviewYes => '네!';

  @override
  String get reviewNo => '별로예요';

  @override
  String get reviewClose => '닫기';

  @override
  String get reviewThanksTitle => '알려 줘서 고마워요';

  @override
  String get reviewThanksMessage => '개선할 점을 알려 주면 살펴볼게요.';

  @override
  String get reviewWriteToUs => '의견 보내기';

  @override
  String get soundsSettingsUnreadable => '클립 저장 설정을 읽지 못했어요. 기본값을 보여 드려요.';

  @override
  String get soundsSettingsNotSaved => '클립 저장 설정을 저장하지 못했어요.';

  @override
  String get soundsSettingsSection => '밤의 소리';

  @override
  String get soundsSaveClips => '클립 저장';

  @override
  String get soundsSaveClipsSubtitle =>
      '어느 쪽이든 소리는 기록되고 녹음은 GoodNight 학습을 위해 전송돼요';

  @override
  String get soundsQuestionsTitle => 'Puff의 학습 돕기';

  @override
  String soundsQuestionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '확실하지 않은 소리가 세 개 있어요.',
      two: '확실하지 않은 소리가 두 개 있어요.',
      one: '확실하지 않은 소리가 하나 있어요.',
    );
    return '$_temp0';
  }

  @override
  String get soundsStopClip => '클립 정지';

  @override
  String get soundsPlayClip => '클립 재생';

  @override
  String get soundsQuestionsThanks => '고마워요! Puff가 배우는 데 도움이 돼요.';

  @override
  String get soundsYes => '네';

  @override
  String get soundsNo => '아니요';

  @override
  String get soundsWhatWasIt => '무슨 소리였나요?';

  @override
  String get soundsSomethingElse => '다른 소리';

  @override
  String get soundsAskSnoring => '코골이였나요?';

  @override
  String get soundsAskCough => '기침이었나요?';

  @override
  String get soundsAskSpeech => '잠꼬대였나요?';

  @override
  String get soundsAskNoise => '큰 소음이었나요?';

  @override
  String get soundsKindSnoring => '코골이';

  @override
  String get soundsKindCough => '기침';

  @override
  String get soundsKindSpeech => '잠꼬대';

  @override
  String get soundsKindNoise => '큰 소음';

  @override
  String soundsSeconds(int seconds) {
    return '$seconds초';
  }

  @override
  String soundsGroupLine(String kind, String amount) {
    return '$kind · $amount';
  }

  @override
  String soundsGroupLineUnknown(String kind, String amount) {
    return '$kind · $amount · 종류 모름';
  }

  @override
  String get soundsChipAll => '전체';

  @override
  String get soundsChipNoise => '소음';

  @override
  String get soundsNoClipsSnoring => '남은 코골이 클립이 없어요.';

  @override
  String get soundsNoClipsCough => '남은 기침 클립이 없어요.';

  @override
  String get soundsNoClipsSpeech => '남은 잠꼬대 클립이 없어요.';

  @override
  String get soundsNoClipsNoise => '남은 큰 소음 클립이 없어요.';

  @override
  String get soundsNoneSnoring => '코골이가 들리지 않았어요.';

  @override
  String get soundsNoneCough => '기침이 들리지 않았어요.';

  @override
  String get soundsNoneSpeech => '잠꼬대가 들리지 않았어요.';

  @override
  String get soundsNoneNoise => '큰 소음이 들리지 않았어요.';

  @override
  String soundsSpan(String from, String to) {
    return '$from–$to';
  }

  @override
  String get soundsPageTitle => '밤의 소리';

  @override
  String get soundsDeleteFailed => '클립을 삭제하지 못했어요. 다시 시도하세요.';

  @override
  String get soundsNightGoneTitle => '이 밤 기록이 없어요';

  @override
  String get soundsNightGoneMessage => '삭제되었을 수 있어요.';

  @override
  String get soundsBack => '뒤로';

  @override
  String get soundsNightFailedTitle => '밤 기록을 열지 못했어요';

  @override
  String get soundsNightFailedMessage => '뒤로 돌아가서 다시 시도하세요.';

  @override
  String soundsHeaderClips(String night, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$night · 클립 $count개',
    );
    return '$_temp0';
  }

  @override
  String soundsHeaderSounds(String night, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$night · 소리 $count개',
    );
    return '$_temp0';
  }

  @override
  String get soundsClipsOff => '클립 저장이 꺼져 있어서 이 소리들은 재생할 수 없어요.';

  @override
  String get soundsSettingsLink => '설정';

  @override
  String soundsMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '소리 $count개 더 있어요.',
    );
    return '$_temp0';
  }

  @override
  String get soundsPlay => '재생';

  @override
  String get soundsDelete => '삭제';

  @override
  String soundsDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '소리 $count개가 삭제됐어요',
      one: '클립이 삭제됐어요',
    );
    return '$_temp0';
  }

  @override
  String get soundsUndo => '실행 취소';

  @override
  String soundsClipPlace(String time, int index, int total) {
    return '$time · $total개 중 $index번째';
  }

  @override
  String get soundsClipNotPlayed => '이 클립을 재생하지 못했어요.';

  @override
  String soundsDeleteSounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '소리 $count개 삭제',
      one: '삭제',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardTitle => '소리';

  @override
  String soundsCardShaded(String spans) {
    return '음영: 사운드가 재생되던 시간이에요. $spans.';
  }

  @override
  String soundsCardPlayedSpan(String from, String to) {
    return '$from – $to';
  }

  @override
  String get soundsCardAllNight => '밤새 사운드가 재생되어서 밤의 소리는 듣지 않았어요.';

  @override
  String get soundsCardListen => '밤의 소리 듣기';

  @override
  String get soundsCardSee => '밤의 소리 보기';

  @override
  String soundsCardClips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '클립 $count개',
    );
    return '$_temp0';
  }

  @override
  String soundsCardSounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '소리 $count개',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardNone => '없음';

  @override
  String get soundsCardWearable =>
      '코골이와 잠꼬대를 들으려면 오늘 밤 탭에서 휴대폰을 침대에 두고 밤을 시작하세요.';

  @override
  String get soundsCardQuiet => '조용한 밤이었어요. 코골이, 기침, 잠꼬대가 들리지 않았어요.';

  @override
  String get soundsCardSnoring => '코골이';

  @override
  String soundsCardCoughs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '기침',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardTalking => '잠꼬대';

  @override
  String soundsCardNoises(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '큰 소음',
    );
    return '$_temp0';
  }

  @override
  String soundsCardCount(String value, String label) {
    return '$label $value';
  }

  @override
  String get soundsActivityPause => '일시정지';

  @override
  String get soundsActivityPlay => '재생';

  @override
  String get soundsActivityStop => '정지';

  @override
  String get soundscapeMixSaved => '믹스를 저장했어요.';

  @override
  String get soundscapeMixNotSaved => '믹스를 저장하지 못했어요.';

  @override
  String get soundscapeTryAgain => '다시 시도';

  @override
  String get soundscapeNotPlayed => '사운드를 재생하지 못했어요.';

  @override
  String soundscapeNotDownloadedNamed(String name) {
    return '$name: 다운로드하지 못했어요.';
  }

  @override
  String get soundscapeNotDownloaded => '사운드를 다운로드하지 못했어요.';

  @override
  String get soundscapeGettingSounds => '사운드 받는 중';

  @override
  String get soundscapeStopSounds => '사운드 정지';

  @override
  String get soundscapePlaySounds => '사운드 재생';

  @override
  String get soundscapeSaveMix => '믹스 저장';

  @override
  String get soundscapeAllNight => '밤새';

  @override
  String get soundscapeTimerTitle => '사운드 끄기 타이머';

  @override
  String get soundscapeAllSoundsTitle => '모든 사운드';

  @override
  String get soundscapeAllSoundsMessage => '사운드를 탭하면 믹스에 추가돼요.';

  @override
  String get soundscapeMixFullLead => '믹스가 가득 찼어요.';

  @override
  String soundscapeMixFullMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '사운드는 $count개까지 담을 수 있어요. 새로 추가하려면 링에서 하나를 빼세요.',
    );
    return '$_temp0';
  }

  @override
  String soundscapeMinutesLeft(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes분 남음',
    );
    return '$_temp0';
  }

  @override
  String soundscapeControlLine(String title, String left) {
    return '$title · $left';
  }

  @override
  String soundscapeGetting(String title) {
    return '$title 받는 중';
  }

  @override
  String soundscapePause(String title) {
    return '$title 일시정지';
  }

  @override
  String soundscapePlay(String title) {
    return '$title 재생';
  }

  @override
  String get soundscapeCardTitle => '사운드';

  @override
  String soundscapeCardOn(String title, String timer) {
    return '사운드: $title, $timer';
  }

  @override
  String soundscapeCardOffLabel(String title) {
    return '사운드: $title, 꺼짐';
  }

  @override
  String get soundscapeCardOff => '꺼짐';

  @override
  String get soundscapeCardAllNight => '밤새 사운드가 재생되므로 오늘 밤의 소리는 듣지 않아요.';

  @override
  String get soundscapePageFailedTitle => '사운드를 열지 못했어요';

  @override
  String get soundscapePageFailedMessage => '앱을 닫고 다시 여세요.';

  @override
  String get soundscapePageLabel => '사운드';

  @override
  String get soundscapePlaybackChannel => '사운드';

  @override
  String get soundscapePlaybackTitle => '사운드가 재생 중이에요';

  @override
  String get soundscapeSaveMixTitle => '믹스 저장';

  @override
  String get soundscapeSaveMixMessage => '믹스에 이름을 붙여 주세요.';

  @override
  String get soundscapeRenameMixTitle => '믹스 이름 변경';

  @override
  String get soundscapeRenameMixMessage => '이 믹스의 새 이름을 정해 주세요.';

  @override
  String get soundscapeMixNameLabel => '이름';

  @override
  String get soundscapeMixNameSave => '저장';

  @override
  String get soundscapeMixRename => '이름 변경';

  @override
  String get soundscapeMixDelete => '삭제';

  @override
  String get soundscapeMixDeleted => '믹스를 삭제했어요.';

  @override
  String get soundscapeUndo => '실행 취소';

  @override
  String get soundscapeMixNotDeleted => '믹스를 삭제하지 못했어요.';

  @override
  String soundscapeMixesFull(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '저장한 믹스가 $count개 있어요. 새로 저장하려면 하나를 삭제하세요.',
    );
    return '$_temp0';
  }

  @override
  String get soundscapeMixOptionsHint => '이름 변경 또는 삭제';

  @override
  String get subscriptionPlanMonthly => '월간';

  @override
  String get subscriptionPlanYearly => '연간';

  @override
  String get subscriptionPlanLifetime => '평생';

  @override
  String subscriptionPerMonth(String price) {
    return '$price/월';
  }

  @override
  String subscriptionPerYear(String price) {
    return '$price/년';
  }

  @override
  String get subscriptionTitle => 'GoodNight 시작하기';

  @override
  String get subscriptionTitleTrial => 'GoodNight 무료로 시작하기';

  @override
  String get subscriptionSubscribe => '구독하기';

  @override
  String subscriptionTryFor(String price) {
    return '$price에 체험하기';
  }

  @override
  String subscriptionTermsMonthly(String price) {
    return '$price. 취소할 때까지 매월 갱신돼요.';
  }

  @override
  String subscriptionTermsYearly(String price) {
    return '$price. 취소할 때까지 매년 갱신돼요.';
  }

  @override
  String subscriptionTermsTrialMonthly(String trial, String price) {
    return '$trial 무료, 이후 $price. 취소할 때까지 매월 갱신돼요.';
  }

  @override
  String subscriptionTermsTrialYearly(String trial, String price) {
    return '$trial 무료, 이후 $price. 취소할 때까지 매년 갱신돼요.';
  }

  @override
  String subscriptionDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count일',
    );
    return '$_temp0';
  }

  @override
  String subscriptionWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count주',
    );
    return '$_temp0';
  }

  @override
  String subscriptionMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개월',
    );
    return '$_temp0';
  }

  @override
  String subscriptionYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count년',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTrialChip(String trial) {
    return '$trial 무료';
  }

  @override
  String get subscriptionNoTrial => '체험 없음';

  @override
  String get subscriptionToday => '오늘';

  @override
  String get subscriptionTodayFree => '모든 기능, 무료';

  @override
  String subscriptionDay(int day) {
    return '$day일째';
  }

  @override
  String get subscriptionReminderLine => '종료 이틀 전에 알려 드려요';

  @override
  String get subscriptionCheckDate => '설정에서 날짜를 확인하세요';

  @override
  String subscriptionChargeLine(String price) {
    return '취소하지 않으면 $price 결제 시작';
  }

  @override
  String subscriptionTodayPaid(String price) {
    return '$price, 모든 기능';
  }

  @override
  String get subscriptionEveryMonth => '매월';

  @override
  String get subscriptionEveryYear => '매년';

  @override
  String subscriptionRenewsLine(String price) {
    return '취소할 때까지 $price로 갱신';
  }

  @override
  String subscriptionNothingBefore(int day) {
    return '언제든 취소할 수 있어요. $day일째 전에는 결제되지 않아요.';
  }

  @override
  String get subscriptionCancelInSettings => '설정에서 언제든 취소할 수 있어요.';

  @override
  String subscriptionFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count일 무료 체험',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count주 무료 체험',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개월 무료 체험',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count년 무료 체험',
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
    return '$trial은 $trialPlan 요금제에 포함돼요. $plan 요금제는 오늘부터 $price에 시작돼요.';
  }

  @override
  String subscriptionWinBackElsewhere(
    String trialPlan,
    String length,
    String plan,
    String price,
  ) {
    return '$trialPlan 요금제는 $length 무료예요. $plan 요금제는 오늘부터 $price에 시작돼요.';
  }

  @override
  String get subscriptionShieldTitle => '결제 없음';

  @override
  String subscriptionShieldLine(int day) {
    return '$day일째 전까지';
  }

  @override
  String get subscriptionShieldCancelTitle => '취소';

  @override
  String get subscriptionShieldCancelLine => '언제든지';

  @override
  String subscriptionShieldRemind(int day, String price, int reminder) {
    return '$day일째까지 무료, 취소하지 않으면 이후 $price. $reminder일째에 알려 드려요.';
  }

  @override
  String subscriptionShieldCheckDate(int day, String price) {
    return '$day일째까지 무료, 취소하지 않으면 이후 $price. 설정에서 날짜를 확인하세요.';
  }

  @override
  String subscriptionShieldFree(int day, String price) {
    return '$day일째까지 무료, 취소하지 않으면 이후 $price.';
  }

  @override
  String subscriptionShieldMonthly(String price) {
    return '오늘 $price, 이후 취소할 때까지 매월 결제돼요.';
  }

  @override
  String subscriptionShieldYearly(String price) {
    return '오늘 $price, 이후 취소할 때까지 매년 결제돼요.';
  }

  @override
  String get subscriptionNothingToRestore => '복원할 구독을 찾지 못했어요.';

  @override
  String get subscriptionNotEntitled => '구매는 완료됐지만 아직 활성화되지 않았어요. 복원을 시도해 보세요.';

  @override
  String get subscriptionPending => '승인을 기다리는 중이에요. 승인되면 GoodNight가 열려요.';

  @override
  String get subscriptionOffline => '오프라인 상태예요. 연결한 뒤 다시 시도하세요.';

  @override
  String get subscriptionStoreUnavailable => '이 기기에서는 구매를 할 수 없어요.';

  @override
  String get subscriptionPlanUnavailable => '지금은 이 요금제를 이용할 수 없어요.';

  @override
  String get subscriptionAlreadyOwned => '이미 이 요금제를 이용 중이에요. 복원을 시도해 보세요.';

  @override
  String get subscriptionFailed => '문제가 발생했어요. 다시 시도하세요.';

  @override
  String get subscriptionFinishFailed => '완료하지 못했어요. 다시 시도하세요.';

  @override
  String get subscriptionTryAgain => '다시 시도';

  @override
  String get subscriptionLastStep => '마지막 단계';

  @override
  String get subscriptionLoadFailedTitle => '요금제를 불러오지 못했어요';

  @override
  String get subscriptionLoadFailedMessage => '연결 상태를 확인하고 다시 시도하세요.';

  @override
  String get subscriptionRestore => '복원';

  @override
  String get subscriptionRestoring => '복원 중…';

  @override
  String get subscriptionTerms => '이용약관';

  @override
  String get subscriptionPrivacy => '개인정보';

  @override
  String get subscriptionReminderChannel => '무료 기간 알림';

  @override
  String get subscriptionReminderChannelInfo => '무료 기간이 끝나기 이틀 전에 알려 드려요.';

  @override
  String get subscriptionReminderTitle => '무료 기간이 이틀 후에 끝나요';

  @override
  String get subscriptionReminderBody => '오늘 취소하면 결제되지 않아요.';

  @override
  String subscriptionRowTitle(String plan) {
    return 'GoodNight $plan';
  }

  @override
  String subscriptionEnds(String date) {
    return '$date에 종료';
  }

  @override
  String subscriptionFreeUntil(String date) {
    return '$date까지 무료';
  }

  @override
  String subscriptionFreeUntilThen(String date, String price) {
    return '$date까지 무료, 이후 $price';
  }

  @override
  String subscriptionRenews(String date) {
    return '$date에 갱신';
  }

  @override
  String subscriptionRenewsAt(String date, String price) {
    return '$date에 $price로 갱신';
  }

  @override
  String get subscriptionBillingIssue =>
      '스토어에서 지난 결제를 처리하지 못했어요. 구독 관리에서 결제 정보를 업데이트하세요.';

  @override
  String get subscriptionManageFailed => '스토어의 구독 화면을 열지 못했어요.';

  @override
  String get subscriptionSection => '구독';

  @override
  String get subscriptionManage => '구독 관리';

  @override
  String get subscriptionDeleteTitle => '활성 구독이 있어요';

  @override
  String get subscriptionDeleteMessage =>
      '계정을 삭제해도 구독은 취소되지 않아요. 스토어에서 직접 취소할 때까지 결제가 계속돼요.';

  @override
  String get subscriptionDeleteContinue => '계속 삭제하기';

  @override
  String subscriptionStartFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count일 무료로 시작',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count주 무료로 시작',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개월 무료로 시작',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count년 무료로 시작',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '모든 기능, $count일 무료',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '모든 기능, $count주 무료',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '모든 기능, $count개월 무료',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '모든 기능, $count년 무료',
    );
    return '$_temp0';
  }

  @override
  String subscriptionWinBackChip(String length) {
    return '다시 오신 걸 환영해요 · $length 무료';
  }

  @override
  String subscriptionNothingBeforeDate(String date) {
    return '언제든 취소할 수 있어요. $date 전에는 결제되지 않아요.';
  }

  @override
  String subscriptionShieldLineDate(String date) {
    return '$date 전까지';
  }

  @override
  String subscriptionShieldRemindDate(
    String date,
    String price,
    String reminder,
  ) {
    return '$date까지 무료, 취소하지 않으면 이후 $price. $reminder에 알려 드려요.';
  }

  @override
  String subscriptionShieldCheckSettingsDate(String date, String price) {
    return '$date까지 무료, 취소하지 않으면 이후 $price. 설정에서 날짜를 확인하세요.';
  }

  @override
  String subscriptionShieldFreeDate(String date, String price) {
    return '$date까지 무료, 취소하지 않으면 이후 $price.';
  }

  @override
  String sunUpSince(String time) {
    return '$time부터 해가 떠 있어요.';
  }

  @override
  String sunUpSinceAbout(String time) {
    return '$time쯤부터 해가 떠 있어요.';
  }

  @override
  String sunSunriseAt(String time) {
    return '$time에 해가 떠요.';
  }

  @override
  String sunSunriseAtAbout(String time) {
    return '$time쯤 해가 떠요.';
  }

  @override
  String get sunDaylightNow => '지금 10분 동안 햇빛을 쬐면 오늘 밤 잠드는 데 도움이 돼요.';

  @override
  String get sunDaylightSoon => '해 뜬 뒤 곧 10분 동안 햇빛을 쬐면 오늘 밤 잠드는 데 도움이 돼요.';

  @override
  String get sunSection => '해와 하늘';

  @override
  String get sunEstimated => '일출·일몰 시간은 추정값이에요.';

  @override
  String get sunAllowLocationMessage => '내 위치의 일출과 일몰을 보려면 위치를 허용하세요.';

  @override
  String get sunAllowLocation => '위치 허용';

  @override
  String get sunTimes => '일출·일몰 시간';

  @override
  String get sunNotKnownYet => '아직 알 수 없음';

  @override
  String get sunUpAllDay => '하루 종일 해가 떠 있음';

  @override
  String get sunDownAllDay => '하루 종일 해가 뜨지 않음';

  @override
  String sunAllDayFromTimeZone(String times) {
    return '$times, 시간대 기준';
  }

  @override
  String sunTimesFromTimeZone(String sunrise, String sunset) {
    return '약 $sunrise 및 $sunset, 시간대 기준';
  }

  @override
  String get sunFromLocation => '내 위치 기준';

  @override
  String sunTimesValue(String sunrise, String sunset) {
    return '$sunrise · $sunset';
  }

  @override
  String get tonightGoodMorning => '좋은 아침이에요';

  @override
  String get tonightGoodAfternoon => '좋은 오후예요';

  @override
  String get tonightGoodEvening => '좋은 저녁이에요';

  @override
  String get tonightCheckIn => '체크인';

  @override
  String get tonightSeeNight => '내 밤 보기';

  @override
  String get tonightStartSleep => '수면 시작';

  @override
  String tonightSourceAppleWatch(String source) {
    return 'Apple Watch · $source 경유';
  }

  @override
  String tonightSourceWatch(String source) {
    return '내 워치 · $source 경유';
  }

  @override
  String get tonightTitle => '오늘 밤';

  @override
  String tonightLastNightScore(int score) {
    return '지난밤 $score';
  }

  @override
  String get tonightAllowMicrophone => '마이크를 허용';

  @override
  String tonightNoPhoneWatch(String link) {
    return '밤 기록을 워치에서 가져와요. 휴대폰으로도 측정하려면 $link하세요.';
  }

  @override
  String tonightNoPhoneJournal(String link) {
    return '밤 기록을 일지에서 가져와요. 휴대폰으로 측정하려면 $link하세요.';
  }

  @override
  String get tonightLastNight => '지난밤';

  @override
  String tonightTimeRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get tonightAsleep => '수면';

  @override
  String get tonightInBed => '침대에서';

  @override
  String get tonightToFallAsleep => '잠들기까지';

  @override
  String get tonightEstimated => '휴대폰으로 추정';

  @override
  String get tonightTargetsSaveFailed => '수면 목표를 저장하지 못했어요.';

  @override
  String get tonightBedSheetTitle => '취침 시간';

  @override
  String tonightBedOutOfRange(String earliest, String latest) {
    return '취침 시간은 $earliest에서 $latest 사이여야 해요.';
  }

  @override
  String get tonightSave => '저장';

  @override
  String get trackedNightWakeUpBy => '기상 시간';

  @override
  String trackedNightWakeUpByTime(String time) {
    return '$time까지 기상';
  }

  @override
  String get trackedNightAlarmOff => '끔';

  @override
  String get trackedNightAlarmTonight => '오늘 밤 알람';

  @override
  String get trackedNightWindowOff => '끔';

  @override
  String trackedNightAlarmTooLate(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '시작 후 최대 $hours시간 안에만 울릴 수 있어요.',
    );
    return '$_temp0';
  }

  @override
  String trackedNightSmartWindow(String from, String wake) {
    return '$from에서 $wake 사이, 가장 얕게 잠든 순간에 울려요.';
  }

  @override
  String get trackedNightAlarmNotificationsOff =>
      '알림이 꺼져 있어요: 다시 알림과 중단은 앱 안에서만 할 수 있어요.';

  @override
  String get trackedNightNoAlarmTonight => '오늘 밤은 알람이 없어요. 아침에 직접 밤을 끝내세요.';

  @override
  String get trackedNightWakeSheetMessage =>
      '스마트 알람은 더 일찍 울릴 수는 있지만, 더 늦게 울리지는 않아요.';

  @override
  String trackedNightWakeTooLate(int hours, String latest) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '시작 후 최대 $hours시간 안에만 울릴 수 있어요. 지금 가장 늦은 시간: $latest.',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightSave => '저장';

  @override
  String get trackedNightCheckInOpenFailedTitle => '밤 기록을 열지 못했어요';

  @override
  String get trackedNightCheckInOpenFailedMessage => '뒤로 돌아가서 다시 시도하세요.';

  @override
  String get trackedNightBack => '뒤로';

  @override
  String get trackedNightFinishFailed => '밤을 끝내지 못했어요. 다시 시도하세요.';

  @override
  String get trackedNightFinishFailedLater =>
      '밤을 끝내지 못했어요. 다시 시도하거나 뒤로 가세요. 다음에 GoodNight를 열 때 마무리돼요.';

  @override
  String get trackedNightBackToTonight => '오늘 밤으로 돌아가기';

  @override
  String get trackedNightGoodMorning => '좋은 아침이에요';

  @override
  String get trackedNightHowDoYouFeel => '기분이 어때요?';

  @override
  String trackedNightCheckInNight(String night, String start, String end) {
    return '$night · $start – $end';
  }

  @override
  String get trackedNightNoteLabel => '메모';

  @override
  String get trackedNightNoteHint => '밤에 대해 남길 말이 있나요? (선택)';

  @override
  String get trackedNightSeeMyNight => '내 밤 보기';

  @override
  String get trackedNightTagsTonight => '오늘 밤';

  @override
  String trackedNightTagsHealthSource(String store) {
    return '운동과 걸음 수는 $store에서 가져와요.';
  }

  @override
  String get trackedNightTagsTitle => '태그';

  @override
  String get trackedNightTagsEdit => '편집';

  @override
  String get trackedNightTagsNone => '이 밤에는 태그가 없어요.';

  @override
  String trackedNightWorkoutAt(String time) {
    return '워크아웃 $time';
  }

  @override
  String trackedNightWorkoutFrom(String time, String store) {
    return '$time 워크아웃은 $store에서 가져왔어요.';
  }

  @override
  String get trackedNightDone => '완료';

  @override
  String get trackedNightDeleteFailed => '밤 기록을 삭제하지 못했어요. 다시 시도하세요.';

  @override
  String get trackedNightAnswerSaveFailed => '답변을 저장하지 못했어요. 다시 시도하세요.';

  @override
  String get trackedNightTagsSaveFailed => '태그를 저장하지 못했어요. 다시 시도하세요.';

  @override
  String get trackedNightGoneTitle => '이 밤 기록이 없어요';

  @override
  String get trackedNightGoneMessage => '삭제되었을 수 있어요.';

  @override
  String trackedNightStoppedPartial(String time) {
    return '$time에 멈춤 · 일부만 기록된 밤';
  }

  @override
  String get trackedNightWhy => '이유';

  @override
  String get trackedNightSources => '출처';

  @override
  String get trackedNightHowWeMeasure => '측정 방법';

  @override
  String trackedNightInterruptedBanner(String time) {
    return 'GoodNight가 $time에 멈춰서 나머지 밤은 측정되지 않았어요. 기록된 부분만 보여 드려요.';
  }

  @override
  String get trackedNightNoMovementTitle => '움직임이 감지되지 않았어요';

  @override
  String get trackedNightNoMovementMessage =>
      '오늘 밤에는 휴대폰을 베개 옆 매트리스 위에 화면이 아래로 향하게 두세요.';

  @override
  String get trackedNightStages => '단계';

  @override
  String trackedNightMeasuredSpan(String start, String end) {
    return '$start – $end 측정됨';
  }

  @override
  String trackedNightInBed(String duration) {
    return '침대에서 $duration';
  }

  @override
  String get trackedNightFeltAwful => '기분이 최악이었어요';

  @override
  String get trackedNightFeltPoor => '기분이 별로였어요';

  @override
  String get trackedNightFeltOkay => '기분이 보통이었어요';

  @override
  String get trackedNightFeltGood => '기분이 좋았어요';

  @override
  String get trackedNightFeltGreat => '기분이 최고였어요';

  @override
  String get trackedNightDeleteNight => '밤 기록 삭제';

  @override
  String trackedNightAsleepUntil(String time) {
    return '$time까지 수면';
  }

  @override
  String get trackedNightTimeAsleep => '수면 시간';

  @override
  String get trackedNightFellAsleepIn => '잠들기까지';

  @override
  String get trackedNightNotRecorded => '기록 안 됨';

  @override
  String get trackedNightNeverSettled => '잠들지 못함';

  @override
  String get trackedNightEfficiency => '수면 효율';

  @override
  String trackedNightEfficiencyValue(int percent) {
    return '$percent%';
  }

  @override
  String get trackedNightWokeUp => '깬 횟수';

  @override
  String trackedNightAwakenings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count회',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightLowestHeartRate => '최저 심박수';

  @override
  String trackedNightHeartRateValue(int rate) {
    return '${rate}bpm';
  }

  @override
  String get trackedNightHeartRateVariability => '심박 변이';

  @override
  String trackedNightHrvValue(int milliseconds) {
    return '${milliseconds}ms';
  }

  @override
  String get trackedNightHowWeMeasureMessage => '휴대폰으로 측정한 단계는 추정값이에요.';

  @override
  String get trackedNightGotIt => '확인';

  @override
  String get trackedNightMovementTitle => '움직임';

  @override
  String get trackedNightMovementBody =>
      '매트리스 위의 휴대폰이 뒤척임을 느껴요. 오래 가만히 있는 구간은 얕은 수면이나 깊은 수면으로 계산돼요.';

  @override
  String get trackedNightSoundTitle => '소리';

  @override
  String get trackedNightSoundBody => '마이크가 방이 얼마나 시끄러운지 들어요.';

  @override
  String get trackedNightEstimateTitle => '진단이 아닌 추정값';

  @override
  String get trackedNightEstimateBody =>
      '휴대폰은 REM 수면을 알아낼 수 없어요. 심박 센서가 있는 워치가 더 정밀하게 측정해요.';

  @override
  String trackedNightSourcesMessage(String watch, String store) {
    return '$watch에서 이 밤을 측정했어요. GoodNight는 $store에서 읽어 왔어요.';
  }

  @override
  String trackedNightSourcesStages(String watch) {
    return '심박수로 측정하는 $watch에서 가져왔어요.';
  }

  @override
  String trackedNightSourcesTimesOnly(String watch) {
    return '$watch에서 수면 시간만 받았고 단계는 없어요.';
  }

  @override
  String get trackedNightSourcesHeartRateTitle => '심박수';

  @override
  String trackedNightSourcesHeartRate(String watch, String store) {
    return '$watch에서 측정해 $store에서 읽어 왔어요.';
  }

  @override
  String get trackedNightSourcesSoundsTitle => '소리';

  @override
  String get trackedNightSourcesSoundsPhone => '침대 위 휴대폰에서 가져왔어요.';

  @override
  String get trackedNightSourcesSoundsNone =>
      '코골이와 잠꼬대를 들으려면 오늘 밤 탭에서 휴대폰을 침대에 두고 밤을 시작하세요.';

  @override
  String get trackedNightSourcePhoneLowSignal => '휴대폰 · 시간만, 단계 없음';

  @override
  String get trackedNightSourcePhoneTimes => '휴대폰 · 시간만';

  @override
  String get trackedNightSourcePhoneStages => '휴대폰 · 추정 단계';

  @override
  String get trackedNightSourceManual => '직접 입력 · 시간만';

  @override
  String trackedNightSourceHealthTimes(String store) {
    return '$store · 시간만';
  }

  @override
  String trackedNightSourceWatch(String watch, String store) {
    return '$watch · $store 경유';
  }

  @override
  String trackedNightSourceWatchTimes(String watch, String store) {
    return '$watch · $store 경유 · 시간만';
  }

  @override
  String trackedNightTitle(String weekday) {
    return '$weekday 밤';
  }

  @override
  String trackedNightOlderTitle(String weekday, String date) {
    return '$date $weekday';
  }

  @override
  String get trackedNightScorePartial => '부분';

  @override
  String get trackedNightScorePoor => '나쁨';

  @override
  String get trackedNightScoreFair => '보통';

  @override
  String get trackedNightScoreGood => '좋음';

  @override
  String get trackedNightScoreGreat => '아주 좋음';

  @override
  String get trackedNightScoreTooShort => '너무 짧음';

  @override
  String get trackedNightMicrophoneDenied => '밤을 측정하려면 설정에서 마이크를 켜세요.';

  @override
  String get trackedNightAlarmUnsupported =>
      '이 휴대폰은 알람을 설정할 수 없어요. 오늘 밤은 알람을 끄세요.';

  @override
  String get trackedNightStartFailed => '밤을 시작하지 못했어요. 다시 시도하세요.';

  @override
  String get trackedNightNotificationsOffTitle => '알림이 꺼져 있어요';

  @override
  String get trackedNightNotificationsOffMessage =>
      '알람은 울리지만, 잠긴 휴대폰에 다시 알림과 중단이 표시되지 않아요. 잠금 화면에서 끄려면 알림을 켜세요.';

  @override
  String get trackedNightTurnOn => '켜기';

  @override
  String get trackedNightStartAnyway => '그래도 시작';

  @override
  String get trackedNightSetupTitle => '잠들기 전에';

  @override
  String get trackedNightPlacementTitle => '매트리스 위에 휴대폰';

  @override
  String get trackedNightPlacementMessage =>
      '베개 옆에 화면이 아래로 향하게 두세요. 움직임을 느끼고 방의 소리를 들어요.';

  @override
  String get trackedNightCharging => '충전 중이에요. 밤 준비가 끝났어요.';

  @override
  String get trackedNightPlugInTitle => '충전기를 연결하세요';

  @override
  String get trackedNightPlugInMessage => '밤새 측정하면 배터리를 많이 사용해요.';

  @override
  String get trackedNightStart => '시작';

  @override
  String get trackedNightShortTitle => '짧은 밤';

  @override
  String trackedNightShortMessage(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes분은 밤을 측정하기에 너무 짧아요. 버릴까요?',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightDiscard => '버리기';

  @override
  String get trackedNightKeepIt => '그대로 두기';

  @override
  String get trackedNightDiscardFailed => '밤 기록을 버리지 못했어요.';

  @override
  String trackedNightNotKept(String day) {
    return '저장하지 않았어요: $day에 이미 밤 기록이 있어요';
  }

  @override
  String get trackedNightNoAlarm => '알람 없음';

  @override
  String trackedNightSmartFrom(String time) {
    return '$time부터 스마트 알람';
  }

  @override
  String trackedNightRingsAgainAt(String time) {
    return '$time에 다시 울려요';
  }

  @override
  String trackedNightWakeUpByRangAt(String wake, String rang) {
    return '$wake까지 기상 · $rang에 울림';
  }

  @override
  String trackedNightRangAt(String time) {
    return '$time에 울림';
  }

  @override
  String get trackedNightSnoozed => '다시 알림 중';

  @override
  String trackedNightSnooze(String duration) {
    return '$duration 후 다시 알림';
  }

  @override
  String get trackedNightNoSnoozesLeft => '남은 다시 알림 없음';

  @override
  String get trackedNightHoldToStop => '길게 눌러 중단';
}
