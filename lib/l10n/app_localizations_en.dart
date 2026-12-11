// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get accountDeleteRemovesData => 'Your data in the app';

  @override
  String accountDeleteRemovesSignIn(String email) {
    return 'Your sign-in ($email)';
  }

  @override
  String get accountDeleteSubscriptionNote =>
      'Your subscription isn\'t cancelled by this: billing continues through your app store until you cancel it there.';

  @override
  String get accountDeleteTitle => 'Delete account';

  @override
  String get accountDeleteGuestTitle => 'Delete my data';

  @override
  String get accountDeleteIntro =>
      'This permanently deletes from our servers, right away:';

  @override
  String get accountDeleteAfter =>
      'You\'ll be signed out. This can\'t be undone.';

  @override
  String get accountDeleteAlmostDone =>
      'Almost done: your data is deleted, but your sign-in is not yet. Try again to finish.';

  @override
  String get accountDeleteFinish => 'Try again';

  @override
  String get accountDeleteConfirmTitle => 'Delete everything?';

  @override
  String get accountDeleteConfirmBody => 'Your data will be gone for good.';

  @override
  String get accountDeleteConfirmAppleBody =>
      'Your data will be gone for good. Sign in with Apple to confirm.';

  @override
  String get accountDeleteConfirm => 'Delete';

  @override
  String get accountDeleteSignInTitle => 'Confirm it\'s you';

  @override
  String get accountDeletePasswordBody =>
      'Enter your password to delete your account.';

  @override
  String get accountDeleteSignInBody => 'Sign in again to delete your account.';

  @override
  String get accountDeleteSignInGoogleBody =>
      'Sign in with Google again to delete your account.';

  @override
  String get accountDeleteSignInAppleBody =>
      'Sign in with Apple again to delete your account.';

  @override
  String get accountDeleteSignInOr => 'or';

  @override
  String get accountDeleteUnavailable =>
      'Deleting accounts isn\'t available yet, so nothing was deleted.';

  @override
  String get accountDeleteOffline =>
      'You\'re offline, so nothing was deleted. Connect to the internet and try again.';

  @override
  String get accountDeletePasswordWrong => 'That password is incorrect';

  @override
  String get accountDeleteOtherAccount =>
      'That\'s a different account. Sign in with the one you use here.';

  @override
  String get accountDeleteTooManyRequests =>
      'Too many attempts. Try again later';

  @override
  String get accountDeleteFailed => 'Couldn\'t delete your data. Try again';

  @override
  String get accountPrivacyTitle => 'Privacy';

  @override
  String get accountPrivacyShareUsage => 'Share usage data';

  @override
  String get accountPrivacyShareUsageInfo =>
      'Usage statistics and crash reports';

  @override
  String get accountPrivacyPolicy => 'Privacy policy';

  @override
  String get accountPrivacySaveFailed =>
      'Couldn\'t save your choice. Try again';

  @override
  String get alarmNotificationTitle => 'Good morning';

  @override
  String get alarmNotificationSnooze => 'Snooze';

  @override
  String get alarmNotificationStop => 'Stop';

  @override
  String get alarmChannel => 'Alarm';

  @override
  String get alarmSettingsUnreadable =>
      'Could not read the alarm settings. Showing the defaults.';

  @override
  String get alarmSettingsNotSaved => 'Could not save the alarm settings.';

  @override
  String get alarmSection => 'Alarm';

  @override
  String get alarmNotificationsOffLead => 'Notifications are off:';

  @override
  String get alarmNotificationsOffMessage => 'Snooze and Stop only in the app.';

  @override
  String get alarmTurnOn => 'Turn on';

  @override
  String get alarmSmartWindow => 'Smart window';

  @override
  String get alarmSmartWindowOff => 'Rings at your wake time';

  @override
  String get alarmSmartWindowOn => 'Where Night setup starts';

  @override
  String get alarmSmartWindowMessage => 'Night setup starts here each night.';

  @override
  String get alarmSnooze => 'Snooze';

  @override
  String get alarmSnoozeMessage => 'How long until it rings again.';

  @override
  String get alarmSnoozeLimit => 'Snooze limit';

  @override
  String get alarmSnoozeLimitMessage =>
      'After the last snooze, the alarm offers only Stop.';

  @override
  String get alarmOff => 'Off';

  @override
  String get alarmNoLimit => 'No limit';

  @override
  String alarmSnoozes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count snoozes',
      one: '1 snooze',
    );
    return '$_temp0';
  }

  @override
  String get appTitle => 'GoodNight';

  @override
  String get authSignIn => 'Sign in';

  @override
  String get authSignUp => 'Create account';

  @override
  String get authSignInWithEmail => 'Sign in with email';

  @override
  String get authEmail => 'Email';

  @override
  String get authPassword => 'Password';

  @override
  String get authForgotPassword => 'Forgot password?';

  @override
  String get authSwitchToSignUp => 'Don\'t have an account? Create one';

  @override
  String get authSwitchToSignIn => 'Already have an account? Sign in';

  @override
  String get authContinueWithGoogle => 'Continue with Google';

  @override
  String get authContinueWithApple => 'Continue with Apple';

  @override
  String get authUseEmail => 'Use email instead';

  @override
  String get authOtherOptions => 'Other options';

  @override
  String get authContinueAsGuest => 'Continue as guest';

  @override
  String get authSigningIn => 'Signing in…';

  @override
  String authTerms(String terms, String privacy) {
    return 'By continuing you agree to the $terms and $privacy.';
  }

  @override
  String get authTermsLink => 'Terms';

  @override
  String get authPrivacyLink => 'Privacy Policy';

  @override
  String get authInvalidEmail => 'Enter a valid email';

  @override
  String get authShortPassword => 'Use at least 6 characters';

  @override
  String get authResetSent => 'Password reset email sent';

  @override
  String get authSignInFailed => 'Sign-in didn\'t finish. Try again.';

  @override
  String get authLinkFailed => 'Couldn\'t sign in. Try again.';

  @override
  String get authNotNow => 'Not now';

  @override
  String get authReplaceGuestTitle => 'Use your existing account?';

  @override
  String get authReplaceGuestBody =>
      'Your nights on this phone stay. The account\'s own settings are used from now on.';

  @override
  String get authReplaceGuestConfirm => 'Use existing account';

  @override
  String get authVerifyEmailTitle => 'Check your email';

  @override
  String get authVerifyEmailBody =>
      'Tap the link we sent to finish creating your account. We\'ll continue as soon as it\'s confirmed.';

  @override
  String get authSentTo => 'Sent to';

  @override
  String get authWaitingForVerification => 'Waiting for confirmation…';

  @override
  String get authResendEmail => 'Resend email';

  @override
  String authResendIn(String seconds) {
    return 'Resend in ${seconds}s';
  }

  @override
  String get authEmailSent => 'Email sent';

  @override
  String get authUseAnotherAccount => 'Use another email';

  @override
  String get authChangeEmailTitle => 'Change email';

  @override
  String get authChangeEmailBody =>
      'We will send a new link. Your data stays with this account.';

  @override
  String get authNewEmail => 'New email';

  @override
  String get authSendLink => 'Send link';

  @override
  String get authSignOutInstead => 'Sign out instead';

  @override
  String get authVerificationFailed => 'Something went wrong. Try again.';

  @override
  String get authTooManyEmails => 'Wait a minute before sending another email.';

  @override
  String get authErrorWrongCredentials => 'Email or password is incorrect';

  @override
  String get authErrorEmailInUse => 'This email is already registered';

  @override
  String get authErrorWeakPassword => 'Password is too weak';

  @override
  String get authErrorInvalidEmail => 'Email address is not valid';

  @override
  String get authErrorRecentLogin => 'Sign in again to continue';

  @override
  String get authErrorSignIn => 'Could not sign in. Try again';

  @override
  String get authErrorGeneric => 'Something went wrong. Try again';

  @override
  String get captureNotificationChannel => 'Night';

  @override
  String get captureNotificationTitle => 'Tracking your night';

  @override
  String get captureMicrophoneOff => 'Microphone is off.';

  @override
  String get captureMicrophoneOffMessage =>
      'Without it the night cannot be measured.';

  @override
  String get captureAllowMicrophone => 'Allow microphone';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonRetry => 'Retry';

  @override
  String get feedbackTitle => 'Help and feedback';

  @override
  String get feedbackMessage => 'Message';

  @override
  String get feedbackMessageHint =>
      'Tell us what happened or what you would like…';

  @override
  String get feedbackEmail => 'Email for our reply';

  @override
  String get feedbackNote =>
      'We add your app version, device and account ID so we can help faster.';

  @override
  String get feedbackSend => 'Send';

  @override
  String get feedbackSent => 'Thanks! Your message is on its way.';

  @override
  String get feedbackFailed => 'Couldn\'t send your message. Try again.';

  @override
  String get feedbackOffline => 'No internet connection';

  @override
  String get feedbackEmptyMessage => 'Write a message first';

  @override
  String get feedbackBadEmail => 'Enter a valid email, or leave it empty';

  @override
  String formatMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String formatHours(int hours) {
    return '$hours h';
  }

  @override
  String formatHoursMinutes(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String get hapticsNotSaved => 'Could not save Haptics.';

  @override
  String get hapticsTitle => 'Haptics';

  @override
  String get hapticsSubtitle => 'Small taps at key moments';

  @override
  String healthNotReached(String source) {
    return 'Could not reach $source.';
  }

  @override
  String get healthRowSubtitle => 'Nights from your watch';

  @override
  String get healthNotInstalled => 'Not installed';

  @override
  String get healthOff => 'Off';

  @override
  String get healthNoData => 'No data yet';

  @override
  String get healthReading => 'Reading';

  @override
  String get healthOpenHealthApp => 'Open the Health app';

  @override
  String get healthOpenHealthConnect => 'Open Health Connect';

  @override
  String get healthReadsSleep => 'Sleep and its stages';

  @override
  String get healthReadsHeart => 'Heart rate and HRV';

  @override
  String get healthReadsBreathing => 'Breathing rate and blood oxygen';

  @override
  String get healthReadsTemperature => 'Wrist temperature';

  @override
  String get healthReadsActivity => 'Steps and workouts';

  @override
  String get healthOnlyReadsHealth =>
      'GoodNight only reads. It never writes to Health.';

  @override
  String get healthOnlyReadsHealthConnect =>
      'GoodNight only reads. It never writes to Health Connect.';

  @override
  String get healthConnectNotInstalled =>
      'Health Connect is not on this phone yet.';

  @override
  String get healthGetHealthConnect => 'Get Health Connect';

  @override
  String get healthNothingFromHealth => 'Nothing has come from Health yet.';

  @override
  String get healthNothingFromHealthConnect =>
      'Nothing has come from Health Connect yet.';

  @override
  String get healthNoDataIos =>
      'iOS doesn\'t tell apps what you allowed. If you allowed sleep, your watch\'s next night shows up here in the morning. If nothing comes, turn GoodNight on in the Health app.';

  @override
  String get healthNoDataAndroid =>
      'If your watch\'s app writes sleep to Health Connect, its next night shows up here in the morning.';

  @override
  String get healthOffMessage =>
      'Nights from your watch come in each morning with their stages, and with them:';

  @override
  String healthConnect(String source) {
    return 'Connect $source';
  }

  @override
  String get healthIosAsksNext => 'iOS asks next.';

  @override
  String get healthHealthConnectAsksNext => 'Health Connect asks next.';

  @override
  String healthLastNight(String source) {
    return 'Last night from $source.';
  }

  @override
  String healthLastNightReadAt(String source, String time) {
    return 'Last night from $source, read at $time.';
  }

  @override
  String get insightsTitle => 'Insights';

  @override
  String get insightsFailedTitle => 'Could not open your nights';

  @override
  String get insightsFailedMessage => 'Something went wrong on this phone.';

  @override
  String get insightsTryAgain => 'Try again';

  @override
  String get insightsWeek => 'Week';

  @override
  String get insightsMonth => 'Month';

  @override
  String get insightsPreviousWeek => 'Previous week';

  @override
  String get insightsPreviousMonth => 'Previous month';

  @override
  String get insightsNextWeek => 'Next week';

  @override
  String get insightsNextMonth => 'Next month';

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
      other: '$count nights',
      one: '1 night',
    );
    return '$_temp0';
  }

  @override
  String insightsPeriodNightsAgainst(int count, String period) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nights',
      one: '1 night',
    );
    return '$_temp0 · against $period';
  }

  @override
  String insightsNightsToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Three more nights',
      two: 'Two more nights',
      one: 'One more night',
    );
    return '$_temp0';
  }

  @override
  String insightsFewNightsWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Only $count nights this week',
      one: 'Only 1 night this week',
      zero: 'No nights this week',
    );
    return '$_temp0';
  }

  @override
  String insightsFewNightsMonth(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Only $count nights this month',
      one: 'Only 1 night this month',
      zero: 'No nights this month',
    );
    return '$_temp0';
  }

  @override
  String get insightsFirstWeekMessage =>
      'Your first week shows here after three nights.';

  @override
  String get insightsFirstMonthMessage =>
      'Your first month shows here after three nights.';

  @override
  String get insightsWeekNeedsNights =>
      'A week needs three nights before it shows.';

  @override
  String get insightsMonthNeedsNights =>
      'A month needs three nights before it shows.';

  @override
  String get insightsScore => 'Score';

  @override
  String get insightsAverage => 'average';

  @override
  String get insightsTimeAsleep => 'Time asleep';

  @override
  String get insightsScoreSemantic => 'Score per night';

  @override
  String insightsScoreSemanticAverage(int average) {
    return 'Score per night, average $average';
  }

  @override
  String get insightsTimeAsleepSemantic =>
      'Time asleep per night against your goal';

  @override
  String get insightsScoreSameWeek => 'Same as the week before';

  @override
  String get insightsScoreSameMonth => 'Same as the month before';

  @override
  String insightsScoreChangeWeek(String change) {
    return '$change against the week before';
  }

  @override
  String insightsScoreChangeMonth(String change) {
    return '$change against the month before';
  }

  @override
  String get insightsGoalExact => 'exactly your goal';

  @override
  String insightsGoalUnder(String distance, String goal) {
    return '$distance under your $goal goal';
  }

  @override
  String insightsGoalOver(String distance, String goal) {
    return '$distance over your $goal goal';
  }

  @override
  String insightsGoalReached(int reached, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nights',
      one: '1 night',
    );
    return '$reached of $_temp0 reached your goal.';
  }

  @override
  String get insightsBedAndWake => 'Bed and wake';

  @override
  String insightsTargets(String bed, String wake) {
    return 'targets $bed – $wake';
  }

  @override
  String insightsClockRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get insightsOnAverage => 'on average';

  @override
  String insightsBedWakeSemantic(String bed, String wake) {
    return 'Bed and wake times per night, on average $bed to $wake';
  }

  @override
  String get insightsSunTitle => 'Bed, wake and the sun';

  @override
  String insightsDaylightLength(String length) {
    return 'Daylight $length';
  }

  @override
  String insightsSunSemantic(String sunset, String sunrise) {
    return 'Bed and wake times per night against daylight, sunset $sunset, sunrise $sunrise';
  }

  @override
  String get insightsAsleep => 'Asleep';

  @override
  String get insightsDaylight => 'Daylight';

  @override
  String get insightsWakeAroundSunrise => 'You wake around sunrise.';

  @override
  String insightsWakeBeforeSunrise(String duration) {
    return 'You wake about $duration before sunrise.';
  }

  @override
  String insightsWakeAfterSunrise(String duration) {
    return 'You wake about $duration after sunrise.';
  }

  @override
  String insightsDaysAsLong(String day) {
    return 'Days are as long as on $day.';
  }

  @override
  String insightsDaysShorter(String duration, String day) {
    return 'Days are $duration shorter than on $day.';
  }

  @override
  String insightsDaysLonger(String duration, String day) {
    return 'Days are $duration longer than on $day.';
  }

  @override
  String insightsDayInYear(String day, int year) {
    return '$day $year';
  }

  @override
  String get insightsRegularity => 'Regularity';

  @override
  String get insightsBedSpread => 'Bed time spread';

  @override
  String get insightsWakeSpread => 'Wake time spread';

  @override
  String insightsSpreadValue(String duration) {
    return '± $duration';
  }

  @override
  String get insightsSpreadSame => 'As steady as before';

  @override
  String insightsSpreadSteadier(String duration) {
    return '$duration steadier';
  }

  @override
  String insightsSpreadLessSteady(String duration) {
    return '$duration less steady';
  }

  @override
  String get insightsSpreadNote =>
      'How far a night strays from your average time, on a usual night.';

  @override
  String get insightsStages => 'Stages';

  @override
  String insightsStagesNote(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nights',
      one: '1 night',
    );
    return '$_temp0 · average night';
  }

  @override
  String get insightsSleepDebt => 'Sleep debt';

  @override
  String get insightsDebtLastDays => 'last 14 days';

  @override
  String get insightsDebtOverLastDays => 'over the last 14 days';

  @override
  String get insightsDebtOverTheseDays => 'over these 14 days';

  @override
  String insightsDebtSemanticLastDays(String debt) {
    return 'Sleep debt over the last 14 days: $debt';
  }

  @override
  String insightsDebtSemanticPeriod(String period, String debt) {
    return 'Sleep debt over $period: $debt';
  }

  @override
  String insightsDebtNote(String goal) {
    return 'Each night under $goal adds to it; each night over pays some back.';
  }

  @override
  String get insightsFactors => 'Factors';

  @override
  String get insightsLast90Days => 'last 90 days';

  @override
  String get insightsFactorsWaiting =>
      'A factor shows once it has 5 nights with it and 5 without, in the last 90 days.';

  @override
  String get insightsFactorsIntro =>
      'Your nights with each, against your nights without it. Not a cause, only what happened.';

  @override
  String get insightsFactorBarsScore =>
      'Bars: score on those nights, against nights without. Tap one to read it.';

  @override
  String get insightsFactorBarsTimeAsleep =>
      'Bars: minutes asleep on those nights, against nights without. Tap one to read it.';

  @override
  String get insightsFactorActiveDay => 'Active day';

  @override
  String get insightsFactorWorkout => 'Workout';

  @override
  String get insightsFactorLateWorkout => 'Late workout';

  @override
  String get insightsTagCaffeineLate => 'Late caffeine';

  @override
  String get insightsTagAlcohol => 'Alcohol';

  @override
  String get insightsTagLateMeal => 'Late meal';

  @override
  String get insightsTagExercise => 'Exercise';

  @override
  String get insightsTagStress => 'Stress';

  @override
  String get insightsTagScreenInBed => 'Screen in bed';

  @override
  String get insightsTagNap => 'Nap';

  @override
  String get insightsTagUnwell => 'Unwell';

  @override
  String get insightsTagInSentenceCaffeineLate => 'late caffeine';

  @override
  String get insightsTagInSentenceAlcohol => 'alcohol';

  @override
  String get insightsTagInSentenceLateMeal => 'late meal';

  @override
  String get insightsTagInSentenceExercise => 'exercise';

  @override
  String get insightsTagInSentenceStress => 'stress';

  @override
  String get insightsTagInSentenceScreenInBed => 'screen in bed';

  @override
  String get insightsTagInSentenceNap => 'nap';

  @override
  String get insightsTagInSentenceUnwell => 'unwell';

  @override
  String get insightsNightsWithCaffeineLate => 'with late caffeine';

  @override
  String get insightsNightsWithAlcohol => 'with alcohol';

  @override
  String get insightsNightsWithLateMeal => 'with a late meal';

  @override
  String get insightsNightsWithExercise => 'with exercise';

  @override
  String get insightsNightsWithStress => 'with stress';

  @override
  String get insightsNightsWithScreenInBed => 'with a screen in bed';

  @override
  String get insightsNightsAfterNap => 'after a nap';

  @override
  String get insightsNightsWhenUnwell => 'when you felt unwell';

  @override
  String get insightsNightsAfterActiveDay => 'after an active day';

  @override
  String get insightsNightsAfterWorkout => 'after a workout';

  @override
  String get insightsNightsAfterLateWorkout => 'after a late workout';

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
      other: '$count nights',
      one: '1 night',
    );
    String _temp1 = intl.Intl.selectLogic(score, {
      'lower': 'your score was $points lower',
      'higher': 'your score was $points higher',
      'other': 'your score was the same',
    });
    String _temp2 = intl.Intl.selectLogic(slept, {
      'less': 'you slept $duration less',
      'more': 'you slept $duration more',
      'other': 'you slept as long',
    });
    return 'On the $_temp0 $nights, $_temp1 and $_temp2.';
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
      other: '$count nights',
      one: '1 night',
    );
    String _temp1 = intl.Intl.selectLogic(score, {
      'lower': 'your score was $points lower',
      'higher': 'your score was $points higher',
      'other': 'your score was the same',
    });
    String _temp2 = intl.Intl.selectLogic(slept, {
      'less': 'you slept $duration less',
      'more': 'you slept $duration more',
      'other': 'you slept as long',
    });
    return 'From $source. On the $_temp0 $nights, $_temp1 and $_temp2.';
  }

  @override
  String insightsFactorProgressWith(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total nights',
      one: '1 night',
    );
    return '$count of $_temp0 with';
  }

  @override
  String insightsFactorProgressWithout(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total nights',
      one: '1 night',
    );
    return '$count of $_temp0 without';
  }

  @override
  String insightsGatheringOne(String first) {
    return '$first is still gathering nights.';
  }

  @override
  String insightsGatheringTwo(String first, String second) {
    return '$first and $second are still gathering nights.';
  }

  @override
  String insightsGatheringMore(String first, String second, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count more tags',
      one: '1 more tag',
    );
    return '$first, $second and $_temp0 are still gathering nights.';
  }

  @override
  String get journalTitle => 'Journal';

  @override
  String get journalAddNight => 'Add night';

  @override
  String get journalDeleteFailed => 'Could not delete the night. Try again.';

  @override
  String get journalLoadFailedTitle => 'Could not open your nights';

  @override
  String get journalLoadFailedMessage => 'Something went wrong on this phone.';

  @override
  String get journalTryAgain => 'Try again';

  @override
  String get journalEmptyTitle => 'No nights yet';

  @override
  String get journalEmptyMessage =>
      'Your nights will gather here, one a morning.';

  @override
  String journalMonthAverages(int score, String duration) {
    return 'Avg $score · $duration';
  }

  @override
  String get journalDelete => 'Delete';

  @override
  String get journalManual => 'Manual';

  @override
  String get journalEditNight => 'Edit night';

  @override
  String get journalAddNightMessage =>
      'Bed and wake times give a partial score.';

  @override
  String get journalEditNightMessage => 'Added by you · partial score';

  @override
  String get journalSave => 'Save';

  @override
  String get journalDeleteNight => 'Delete night';

  @override
  String get journalWakeNotAfterBed => 'Wake time must be after bed time';

  @override
  String journalTooLong(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'A night can be at most $hours hours',
      one: 'A night can be at most 1 hour',
    );
    return '$_temp0';
  }

  @override
  String get journalInFuture => 'This night has not ended yet';

  @override
  String get journalWokeUpOn => 'Woke up on';

  @override
  String journalDayTaken(String day) {
    return 'You already have a night on $day';
  }

  @override
  String get journalOpenIt => 'Open it';

  @override
  String get journalBedTime => 'Bed time';

  @override
  String get journalWakeTime => 'Wake time';

  @override
  String journalInBed(String duration) {
    return '$duration in bed';
  }

  @override
  String get journalSaveFailed => 'Could not save the night. Try again.';

  @override
  String get journalWokeUpOnMessage =>
      'The night belongs to the day you woke up.';

  @override
  String get journalDone => 'Done';

  @override
  String get journalToday => 'Today';

  @override
  String get journalYesterday => 'Yesterday';

  @override
  String get languageTitle => 'Language';

  @override
  String get languagePhone => 'Phone\'s language';

  @override
  String languagePhoneNow(String language) {
    return 'Phone\'s language ($language)';
  }

  @override
  String get languageSaveFailed => 'Could not save the language.';

  @override
  String get nightTagCaffeineLate => 'Late caffeine';

  @override
  String get nightTagAlcohol => 'Alcohol';

  @override
  String get nightTagLateMeal => 'Late meal';

  @override
  String get nightTagExercise => 'Exercise';

  @override
  String get nightTagStress => 'Stress';

  @override
  String get nightTagScreenInBed => 'Screen in bed';

  @override
  String get nightTagNap => 'Nap';

  @override
  String get nightTagUnwell => 'Unwell';

  @override
  String get nightTargetsReadFailed => 'Could not read your sleep targets.';

  @override
  String get nightTargetsSaveFailed => 'Could not save your sleep targets.';

  @override
  String get nightSettingsSection => 'Sleep';

  @override
  String get nightSleepGoal => 'Sleep goal';

  @override
  String get nightWakeUpBy => 'Wake up by';

  @override
  String get nightBed => 'Bed';

  @override
  String get nightBedSubtitle => 'From your goal and smart window';

  @override
  String get nightSave => 'Save';

  @override
  String get onboardingContinue => 'Continue';

  @override
  String get onboardingNotNow => 'Not now';

  @override
  String get onboardingTryAgain => 'Try again';

  @override
  String get onboardingSave => 'Save';

  @override
  String get onboardingBack => 'Back';

  @override
  String get onboardingHaveAccount => 'I already have an account';

  @override
  String onboardingSystemAsksNext(String system) {
    return '$system asks next.';
  }

  @override
  String get onboardingStoreAppleHealth => 'Apple Health';

  @override
  String get onboardingStoreHealthApp => 'Health';

  @override
  String get onboardingStoreHealthConnect => 'Health Connect';

  @override
  String get onboardingFinishSignInFailed => 'Could not finish signing in.';

  @override
  String get onboardingWelcomeTitle => 'Sleep, gently measured';

  @override
  String get onboardingWelcomeBody =>
      'Puff will learn your nights with you. A few questions, and you start tonight.';

  @override
  String get onboardingWelcomeStart => 'Get started';

  @override
  String get onboardingReasonsTitle => 'What brings you here?';

  @override
  String get onboardingReasonsSubtitle =>
      'Pick all that fit. Your plan is shaped around them.';

  @override
  String get onboardingReasonFallingAsleep => 'Falling asleep';

  @override
  String get onboardingReasonSleepingThrough => 'Sleeping through the night';

  @override
  String get onboardingReasonWakingRested => 'Waking up rested';

  @override
  String get onboardingReasonUnderstandingSleep => 'Understanding my sleep';

  @override
  String get onboardingReasonSnoring => 'Snoring';

  @override
  String get onboardingFactorsTitle => 'What affects your sleep?';

  @override
  String get onboardingFactorsSubtitle =>
      'Pick any that apply. Your tips and what Puff listens for start here.';

  @override
  String get onboardingFactorStress => 'Stress';

  @override
  String get onboardingFactorSnoring => 'Snoring';

  @override
  String get onboardingFactorLateScreens => 'Late screens';

  @override
  String get onboardingFactorIrregularSchedule => 'Irregular schedule';

  @override
  String get onboardingFactorRacingThoughts => 'Racing thoughts';

  @override
  String get onboardingFactorTemperature => 'Temperature';

  @override
  String get onboardingFactorPartner => 'Partner';

  @override
  String get onboardingFactorChildren => 'Children';

  @override
  String get onboardingFactorPet => 'Pet';

  @override
  String get onboardingFactorNoise => 'Noise';

  @override
  String get onboardingFactorBathroomBreaks => 'Bathroom breaks';

  @override
  String get onboardingFactorCaffeine => 'Caffeine';

  @override
  String get onboardingFactorAlcohol => 'Alcohol';

  @override
  String get onboardingSexTitle => 'What\'s your sex?';

  @override
  String get onboardingSexSubtitle =>
      'Sleep shifts in different ways across a life. This only tunes your insights.';

  @override
  String get onboardingSexFemale => 'Female';

  @override
  String get onboardingSexMale => 'Male';

  @override
  String get onboardingSexNotSaid => 'Prefer not to say';

  @override
  String get onboardingAgeTitle => 'How old are you?';

  @override
  String get onboardingAgeSubtitle =>
      'How much sleep you need changes with age.';

  @override
  String onboardingAgeUnit(int age) {
    String _temp0 = intl.Intl.pluralLogic(
      age,
      locale: localeName,
      other: 'years',
      one: 'year',
    );
    return '$_temp0';
  }

  @override
  String get onboardingAgeNotSaid => 'Prefer not to say';

  @override
  String get onboardingConsentTitle => 'Your sleep data';

  @override
  String get onboardingConsentProcessTitle => 'What we process';

  @override
  String onboardingConsentProcessBody(String store) {
    return 'How you move and what your room sounds like at night, your answers and, if you allow it, $store.';
  }

  @override
  String get onboardingConsentWhereTitle => 'Where it goes';

  @override
  String get onboardingConsentWhereBody =>
      'Each night is backed up to your account and helps train GoodNight\'s sleep model.';

  @override
  String get onboardingConsentAnalyticsTitle => 'Usage analytics, same button';

  @override
  String get onboardingConsentAnalyticsBody =>
      'Agreeing also shares app usage and crash reports, linked to a random ID, not your name. Never a sleep value.';

  @override
  String get onboardingConsentAgree => 'Agree and continue';

  @override
  String get onboardingConsentPolicy => 'Read the privacy policy';

  @override
  String get onboardingConsentNotReady =>
      'Not ready? Nothing is saved until you agree.';

  @override
  String get onboardingConsentFailed =>
      'Could not save your consent. Try again.';

  @override
  String get onboardingHealthPastTitle => 'Your past nights';

  @override
  String onboardingHealthPastBody(String store) {
    return 'GoodNight reads the nights $store already has, so your plan starts from them.';
  }

  @override
  String get onboardingHealthStagesTitle => 'Stages from your watch';

  @override
  String get onboardingHealthStagesBodyApple =>
      'Wear an Apple Watch to bed and its stages and heart rate join in.';

  @override
  String get onboardingHealthStagesBodyAndroid =>
      'Wear a watch or band to bed and its stages and heart rate join in.';

  @override
  String get onboardingHealthReadOnlyTitle => 'Read only';

  @override
  String get onboardingHealthReadOnlyBody =>
      'No watch? GoodNight works without one.';

  @override
  String onboardingHealthAllow(String store) {
    return 'Allow $store';
  }

  @override
  String get onboardingSleepSoFarTitle => 'Your sleep so far';

  @override
  String onboardingSleepSoFarSubtitle(String store) {
    return 'From $store. Tap a time to change it.';
  }

  @override
  String get onboardingSleepSoFarConfirm => 'Looks right';

  @override
  String get onboardingUsualSleepTitle => 'When do you usually sleep?';

  @override
  String get onboardingUsualSleepSubtitle => 'You can change these any time.';

  @override
  String onboardingNoHistory(String store) {
    return 'No sleep history from $store yet, so start from your usual times.';
  }

  @override
  String get onboardingBedTime => 'Bed time';

  @override
  String get onboardingWakeTime => 'Wake time';

  @override
  String onboardingGoalLine(String goal) {
    return '$goal of sleep · your goal';
  }

  @override
  String get onboardingGoalNote => 'You can change it in Settings.';

  @override
  String onboardingHealthNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Your last $count nights',
      one: 'Your last night',
    );
    return '$_temp0';
  }

  @override
  String onboardingHealthSource(String store, String source) {
    return '$store · $source';
  }

  @override
  String get onboardingInBedOnAverage => 'in bed on average';

  @override
  String get onboardingUsualBedTime => 'Usual bed time';

  @override
  String get onboardingUsualWakeTime => 'Usual wake time';

  @override
  String onboardingChartNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Last $count nights',
      one: 'Last night',
    );
    return '$_temp0';
  }

  @override
  String onboardingChartSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bed and wake times of the last $count nights',
      one: 'Bed and wake times of the last night',
    );
    return '$_temp0';
  }

  @override
  String onboardingHealthSays(String time) {
    return 'Health says $time. Pick what feels true.';
  }

  @override
  String onboardingTimeSemantics(String label, String time) {
    return '$label, $time';
  }

  @override
  String get onboardingWatchTitle => 'Do you wear a watch to bed?';

  @override
  String onboardingWatchSubtitle(String store) {
    return 'GoodNight reads it from $store.';
  }

  @override
  String get onboardingWatchPhoneOnly => 'No, just my phone';

  @override
  String get onboardingWatchApple => 'Apple Watch';

  @override
  String get onboardingWatchOther => 'Another watch or band';

  @override
  String get onboardingWatchAny => 'A watch or band';

  @override
  String get onboardingWatchNote =>
      'With a watch, stages come from it and sounds from the phone.';

  @override
  String get onboardingTourMorningTitle => 'Every morning, a quick replay';

  @override
  String get onboardingTourMorningBody =>
      'Your night plays back in a few seconds, then the report settles.';

  @override
  String get onboardingListeningFailed => 'Could not listen to your room.';

  @override
  String get onboardingListeningTitle => 'Let\'s listen to your room';

  @override
  String get onboardingListeningTryIt =>
      'Try it now: say something, or clap. Watch the level rise.';

  @override
  String get onboardingListeningAllow => 'Allow microphone';

  @override
  String get onboardingListeningRefusedTitle => 'Puff can\'t hear your room';

  @override
  String get onboardingListeningRefusedBody =>
      'Without the microphone the phone can\'t hear your nights. You can allow it later in Settings.';

  @override
  String get onboardingListeningPrompt => 'Cough, talk, or make a noise.';

  @override
  String get onboardingRoomLevelUnknown => 'Room level unknown';

  @override
  String onboardingRoomLevel(int level) {
    String _temp0 = intl.Intl.pluralLogic(
      level,
      locale: localeName,
      other: 'Room level $level decibels',
      one: 'Room level 1 decibel',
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
  String get onboardingOpenSettings => 'Open Settings';

  @override
  String onboardingRoomRests(int level) {
    return 'Your room rests at $level dB';
  }

  @override
  String get onboardingRoomRestsNote =>
      'At night Puff notes what rises above it.';

  @override
  String get onboardingAlarmSaveFailed => 'Could not save your alarm.';

  @override
  String get onboardingWakeUpBy => 'Wake up by';

  @override
  String onboardingWakeUpBySemantics(String time) {
    return 'Wake up by $time';
  }

  @override
  String get onboardingWindowOff => 'Off';

  @override
  String onboardingAlarmAtWake(String wake) {
    return 'At $wake, even in deep sleep.';
  }

  @override
  String onboardingAlarmBetween(String from, String wake) {
    return 'Between $from and $wake, at your lightest moment.';
  }

  @override
  String onboardingBedStays(String bed, String goal) {
    return 'Bed time stays at $bed for your $goal.';
  }

  @override
  String onboardingBedMoves(String bed, String goal) {
    return 'Bed time moves to $bed, so you still get $goal.';
  }

  @override
  String onboardingNeverAfter(String wake) {
    return 'Never after $wake.';
  }

  @override
  String get onboardingSetAlarm => 'Set alarm';

  @override
  String get onboardingWakeSheetMessage =>
      'Smart wake may ring earlier, never later.';

  @override
  String get onboardingFirstMixTitle => 'This is what\'s been playing.';

  @override
  String get onboardingFirstMixBody =>
      'Make it yours: drag a sound in or out, tap it to set its volume. You hear it at once, and it\'s saved as your first mix.';

  @override
  String get onboardingNudgeOff => 'Bedtime nudge off';

  @override
  String get onboardingNudgeTitle => 'A nudge before bed';

  @override
  String onboardingNudgeNoteTitle(String time) {
    return 'A quiet note at $time';
  }

  @override
  String onboardingNudgeLeadHalfHour(String bed) {
    return 'Half an hour before your $bed bed time.';
  }

  @override
  String onboardingNudgeLeadHour(String bed) {
    return 'An hour before your $bed bed time.';
  }

  @override
  String onboardingNudgeLeadMinutes(int minutes, String bed) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutes before your $bed bed time.',
      one: '1 minute before your $bed bed time.',
    );
    return '$_temp0';
  }

  @override
  String get onboardingNudgeOnlyTitle => 'Only this one';

  @override
  String get onboardingNudgeOnlyBody =>
      'No news and no offers. Just the nudge you set.';

  @override
  String get onboardingNudgeChangeTitle => 'Yours to change';

  @override
  String get onboardingNudgeChangeBody =>
      'Move it or turn it off any time in Settings.';

  @override
  String get onboardingNudgeAllow => 'Allow notifications';

  @override
  String get onboardingNudgeDeclined =>
      'No nudge for now. Turn it on any time in Settings › Notifications.';

  @override
  String get onboardingNudgeOffTitle => 'Notifications are off';

  @override
  String onboardingNudgeOffBody(String system, String time) {
    return 'You turned them off at the alarm. Turn them on in $system Settings and the nudge comes at $time.';
  }

  @override
  String get onboardingNudgeTurnOn => 'Turn on';

  @override
  String get onboardingLocationRealTitle => 'The real sky';

  @override
  String get onboardingLocationRealBody =>
      'Tonight\'s scene sets with your sunset and wakes with your sunrise.';

  @override
  String get onboardingLocationMorningTitle => 'Morning light';

  @override
  String get onboardingLocationMorningBody =>
      'Each morning says when the sun is up, so you can catch daylight early.';

  @override
  String get onboardingLocationSeasonsTitle => 'Your seasons';

  @override
  String get onboardingLocationSeasonsBody =>
      'Insights sets the length of your days beside your sleep.';

  @override
  String get onboardingLocationFromZone => 'From your time zone';

  @override
  String get onboardingLocationTitle => 'Your own sky';

  @override
  String get onboardingLocationAllow => 'Allow location';

  @override
  String onboardingLocationPrivacy(String system) {
    return 'Only roughly where you are, and it stays on this phone. $system asks next.';
  }

  @override
  String get onboardingLocationRefused =>
      'That works too. Settings › Sun times can use your location later.';

  @override
  String onboardingLocationRefusedCity(String city) {
    return 'That works too. Sunrise and sunset will come from your time zone, $city. Settings › Sun times can use your location later.';
  }

  @override
  String onboardingLocationSkyLabel(String month, String dayLength) {
    return '$month · $dayLength';
  }

  @override
  String get onboardingBuildingTitle => 'Building your plan';

  @override
  String get onboardingBuildingBody => 'From your answers, one step at a time.';

  @override
  String get onboardingSeeMyPlan => 'See my plan';

  @override
  String onboardingPlanTargets(String wake, String goal) {
    return 'Wake $wake, $goal of sleep';
  }

  @override
  String onboardingPlanTargetsResult(String bed, String lightsOut) {
    return 'bed at $bed, lights out by $lightsOut';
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
      other: '$count more',
      one: '1 more',
    );
    return '$first, $second, $third and $_temp0';
  }

  @override
  String onboardingPlanConcernsResult(int count, String countWord) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'your report watches all $countWord',
      two: 'your report watches both',
      one: 'your report watches it',
    );
    return '$_temp0';
  }

  @override
  String onboardingPlanCountWord(String count) {
    String _temp0 = intl.Intl.selectLogic(count, {
      '3': 'three',
      '4': 'four',
      '5': 'five',
      '6': 'six',
      '7': 'seven',
      '8': 'eight',
      '9': 'nine',
      '10': 'ten',
      'other': '$count',
    });
    return '$_temp0';
  }

  @override
  String onboardingPlanRoomResult(int level) {
    return 'Puff notes sounds above $level dB';
  }

  @override
  String onboardingPlanWatch(int count, String source) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$source, last $count nights',
      one: '$source, last night',
    );
    return '$_temp0';
  }

  @override
  String onboardingPlanWatchAverage(String asleep) {
    return '$asleep on average';
  }

  @override
  String onboardingPlanWatchAverageGain(String asleep, String gain) {
    return '$asleep on average · $gain to gain';
  }

  @override
  String onboardingPlanSunrise(String time) {
    return 'Sunrise $time where you are';
  }

  @override
  String onboardingPlanSmartWindow(String from, String wake) {
    return 'smart window $from – $wake';
  }

  @override
  String onboardingPlanWakeAt(String wake) {
    return 'wake at $wake';
  }

  @override
  String get onboardingConcernFallingAsleep => 'falling asleep';

  @override
  String get onboardingConcernWakingAtNight => 'waking at night';

  @override
  String get onboardingConcernWakingTired => 'waking tired';

  @override
  String get onboardingConcernSnoring => 'snoring';

  @override
  String get onboardingConcernUnderstandingSleep => 'understanding your sleep';

  @override
  String get onboardingConcernStress => 'stress';

  @override
  String get onboardingConcernLateScreens => 'late screens';

  @override
  String get onboardingConcernIrregularSchedule => 'an irregular schedule';

  @override
  String get onboardingConcernRacingThoughts => 'racing thoughts';

  @override
  String get onboardingConcernTemperature => 'your room\'s temperature';

  @override
  String get onboardingConcernPartner => 'a partner';

  @override
  String get onboardingConcernChildren => 'children';

  @override
  String get onboardingConcernPet => 'a pet';

  @override
  String get onboardingConcernNoise => 'noise';

  @override
  String get onboardingConcernBathroomBreaks => 'bathroom breaks';

  @override
  String get onboardingConcernCaffeine => 'late caffeine';

  @override
  String get onboardingConcernAlcohol => 'alcohol';

  @override
  String get onboardingSummaryChapter => 'CHAPTER 3 · YOUR PLAN';

  @override
  String get onboardingSummaryTitle => 'Your plan';

  @override
  String onboardingSummaryReminder(String time) {
    return 'Bedtime reminder at $time';
  }

  @override
  String get onboardingStagesApple => 'Stages from your Apple Watch';

  @override
  String get onboardingStagesWatch => 'Stages from your watch';

  @override
  String get onboardingSoundsPhone => 'Sounds from the phone';

  @override
  String get onboardingMovementPhone =>
      'Movement from the phone on the mattress';

  @override
  String get onboardingJournalNights => 'Nights you add in the Journal';

  @override
  String get onboardingJournalMicOff =>
      'The microphone is off, so the phone does not measure';

  @override
  String get onboardingEveryNight => 'Every night';

  @override
  String onboardingGoalPerNight(String goal) {
    return '$goal a night';
  }

  @override
  String onboardingSmartFrom(String time) {
    return 'Smart from $time';
  }

  @override
  String get onboardingSignInFailed => 'Could not sign in.';

  @override
  String get onboardingSignInTitle => 'Keep your nights';

  @override
  String get onboardingSignInBody =>
      'Your nights and your subscription stay with your account, on this phone and the next.';

  @override
  String get onboardingSignInApple => 'Sign in with Apple';

  @override
  String get onboardingSignInGoogle => 'Continue with Google';

  @override
  String get onboardingSignInEmail => 'Continue with email';

  @override
  String get onboardingSoundsGathering => 'Gathering the night\'s sounds';

  @override
  String get onboardingSoundsOfflineTitle => 'Sounds need a connection';

  @override
  String get onboardingSoundsFailedTitle => 'The sounds could not load';

  @override
  String get onboardingSoundsOfflineBody =>
      'GoodNight brings in its night sounds once. Then they play offline.';

  @override
  String get onboardingSoundsFailedBody =>
      'GoodNight tries again by itself in a moment.';

  @override
  String get reminderChannelName => 'Bedtime reminder';

  @override
  String get reminderChannelDescription =>
      'A note before your target bed time.';

  @override
  String get reminderNotificationTitle => 'Time to wind down';

  @override
  String reminderNotificationBody(String time, String goal) {
    return 'Bed at $time keeps your $goal goal.';
  }

  @override
  String get reminderUnreadable =>
      'Could not read the bedtime reminder. Showing the default.';

  @override
  String get reminderNotSaved => 'Could not save the bedtime reminder.';

  @override
  String get reminderSection => 'Notifications';

  @override
  String get reminderTitle => 'Bedtime reminder';

  @override
  String get reminderOff => 'Off';

  @override
  String get reminderNotificationsOff =>
      'Notifications are off: the reminder can\'t show.';

  @override
  String reminderSheetMessage(String time) {
    return 'Before bed at $time, from your wake time and sleep goal.';
  }

  @override
  String reminderAt(String time) {
    return 'At $time';
  }

  @override
  String get reminderRemindMe => 'Remind me';

  @override
  String reminderLeadBefore(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min before',
      one: '1 min before',
    );
    return '$_temp0';
  }

  @override
  String get reminderRefusedTitle => 'Notifications are off';

  @override
  String reminderRefusedMessage(String system) {
    return 'Your reminder is on, but $system won\'t show it until notifications are allowed.';
  }

  @override
  String get reminderTurnOn => 'Turn on';

  @override
  String get reminderNotNow => 'Not now';

  @override
  String get soundsSettingsUnreadable =>
      'Could not read Save clips. Showing the default.';

  @override
  String get soundsSettingsNotSaved => 'Could not save Save clips.';

  @override
  String get soundsSettingsSection => 'Night sounds';

  @override
  String get soundsSaveClips => 'Save clips';

  @override
  String get soundsSaveClipsSubtitle => 'Sounds are noted either way';

  @override
  String get soundsQuestionsTitle => 'Help Puff learn';

  @override
  String soundsQuestionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Three sounds we weren’t sure about.',
      two: 'Two sounds we weren’t sure about.',
      one: 'One sound we weren’t sure about.',
    );
    return '$_temp0';
  }

  @override
  String get soundsStopClip => 'Stop the clip';

  @override
  String get soundsPlayClip => 'Play the clip';

  @override
  String get soundsQuestionsThanks => 'Thanks! That helps Puff learn.';

  @override
  String get soundsYes => 'Yes';

  @override
  String get soundsNo => 'No';

  @override
  String get soundsWhatWasIt => 'What was it?';

  @override
  String get soundsSomethingElse => 'Something else';

  @override
  String get soundsAskSnoring => 'Was this snoring?';

  @override
  String get soundsAskCough => 'Was this a cough?';

  @override
  String get soundsAskSpeech => 'Was this talking?';

  @override
  String get soundsAskNoise => 'Was this a loud noise?';

  @override
  String get soundsKindSnoring => 'Snoring';

  @override
  String get soundsKindCough => 'Cough';

  @override
  String get soundsKindSpeech => 'Talking';

  @override
  String get soundsKindNoise => 'Loud noise';

  @override
  String soundsSeconds(int seconds) {
    return '$seconds s';
  }

  @override
  String soundsGroupLine(String kind, String amount) {
    return '$kind · $amount';
  }

  @override
  String soundsGroupLineUnknown(String kind, String amount) {
    return '$kind · $amount · kind unknown';
  }

  @override
  String get soundsChipAll => 'All';

  @override
  String get soundsChipNoise => 'Noise';

  @override
  String get soundsNoClipsSnoring => 'No snoring clips left.';

  @override
  String get soundsNoClipsCough => 'No cough clips left.';

  @override
  String get soundsNoClipsSpeech => 'No talking clips left.';

  @override
  String get soundsNoClipsNoise => 'No loud noise clips left.';

  @override
  String get soundsNoneSnoring => 'No snoring heard.';

  @override
  String get soundsNoneCough => 'No coughing heard.';

  @override
  String get soundsNoneSpeech => 'No talking heard.';

  @override
  String get soundsNoneNoise => 'No loud noises heard.';

  @override
  String soundsSpan(String from, String to) {
    return '$from–$to';
  }

  @override
  String get soundsPageTitle => 'Night sounds';

  @override
  String get soundsDeleteFailed => 'Could not delete the clip. Try again.';

  @override
  String get soundsNightGoneTitle => 'This night is gone';

  @override
  String get soundsNightGoneMessage => 'It may have been deleted.';

  @override
  String get soundsBack => 'Back';

  @override
  String get soundsNightFailedTitle => 'Could not open the night';

  @override
  String get soundsNightFailedMessage => 'Go back and try again.';

  @override
  String soundsHeaderClips(String night, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$night · $count clips',
      one: '$night · 1 clip',
    );
    return '$_temp0';
  }

  @override
  String soundsHeaderSounds(String night, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$night · $count sounds',
      one: '$night · 1 sound',
    );
    return '$_temp0';
  }

  @override
  String get soundsClipsOff =>
      'Clips are off, so these sounds have no recording.';

  @override
  String get soundsSettingsLink => 'Settings';

  @override
  String soundsMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count more sounds.',
      one: '1 more sound.',
    );
    return '$_temp0';
  }

  @override
  String get soundsPlay => 'Play';

  @override
  String get soundsDelete => 'Delete';

  @override
  String soundsDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sounds deleted',
      one: 'Clip deleted',
    );
    return '$_temp0';
  }

  @override
  String get soundsUndo => 'Undo';

  @override
  String soundsClipPlace(String time, int index, int total) {
    return '$time · $index of $total';
  }

  @override
  String get soundsClipNotPlayed => 'Could not play this clip.';

  @override
  String soundsDeleteSounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Delete $count sounds',
      one: 'Delete',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardTitle => 'Sounds';

  @override
  String soundsCardShaded(String spans) {
    return 'Shaded: your sounds were playing, $spans.';
  }

  @override
  String soundsCardPlayedSpan(String from, String to) {
    return '$from – $to';
  }

  @override
  String get soundsCardAllNight =>
      'Your sounds played all night, so the night\'s sounds were not listened for.';

  @override
  String get soundsCardListen => 'Listen to the night';

  @override
  String get soundsCardSee => 'See the night\'s sounds';

  @override
  String soundsCardClips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count clips',
      one: '1 clip',
    );
    return '$_temp0';
  }

  @override
  String soundsCardSounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sounds',
      one: '1 sound',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardNone => 'None';

  @override
  String get soundsCardWearable =>
      'To hear snoring and talking, start the night on Tonight with the phone on the bed.';

  @override
  String get soundsCardQuiet =>
      'A quiet night. No snoring, coughing or talking heard.';

  @override
  String get soundsCardSnoring => 'Snoring';

  @override
  String soundsCardCoughs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Coughs',
      one: 'Cough',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardTalking => 'Talking';

  @override
  String soundsCardNoises(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Loud noises',
      one: 'Loud noise',
    );
    return '$_temp0';
  }

  @override
  String soundsCardCount(String value, String label) {
    return '$value $label';
  }

  @override
  String get soundscapeMyMix => 'My mix';

  @override
  String get soundscapeMixSaved => 'Mix saved.';

  @override
  String get soundscapeMixNotSaved => 'Could not save the mix.';

  @override
  String get soundscapeTryAgain => 'Try again';

  @override
  String get soundscapeNotPlayed => 'Could not play the sounds.';

  @override
  String soundscapeNotDownloadedNamed(String name) {
    return 'Could not download $name.';
  }

  @override
  String get soundscapeNotDownloaded => 'Could not download the sounds.';

  @override
  String get soundscapeGettingSounds => 'Getting the sounds';

  @override
  String get soundscapeStopSounds => 'Stop the sounds';

  @override
  String get soundscapePlaySounds => 'Play the sounds';

  @override
  String get soundscapeSaveMix => 'Save mix';

  @override
  String get soundscapeAllNight => 'All night';

  @override
  String get soundscapeTimerTitle => 'Stop sounds after';

  @override
  String get soundscapeMixerTitle => 'Sounds';

  @override
  String get soundscapeAllSoundsTitle => 'All sounds';

  @override
  String get soundscapeAllSoundsMessage => 'Tap a sound to add it to your mix.';

  @override
  String get soundscapeMixFullLead => 'Your mix is full.';

  @override
  String soundscapeMixFullMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'It holds $count sounds: take one out of the ring to add another.',
    );
    return '$_temp0';
  }

  @override
  String soundscapeMinutesLeft(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min left',
      one: '1 min left',
    );
    return '$_temp0';
  }

  @override
  String soundscapeControlLine(String title, String left) {
    return '$title · $left';
  }

  @override
  String soundscapeGetting(String title) {
    return 'Getting $title';
  }

  @override
  String soundscapePause(String title) {
    return 'Pause $title';
  }

  @override
  String soundscapePlay(String title) {
    return 'Play $title';
  }

  @override
  String get soundscapeCardTitle => 'Sounds';

  @override
  String soundscapeCardOn(String title, String timer) {
    return 'Sounds: $title, $timer';
  }

  @override
  String soundscapeCardOffLabel(String title) {
    return 'Sounds: $title, off';
  }

  @override
  String get soundscapeCardOff => 'Off';

  @override
  String get soundscapeCardAllNight =>
      'Your sounds play all night, so tonight\'s sounds will not be listened for.';

  @override
  String get soundscapePageFailedTitle => 'Sounds could not open';

  @override
  String get soundscapePageFailedMessage => 'Close the app and open it again.';

  @override
  String get soundscapePageLabel => 'SOUNDS';

  @override
  String get soundscapePlaybackChannel => 'Sounds';

  @override
  String get soundscapePlaybackTitle => 'Your sounds are playing';

  @override
  String sunUpSince(String time) {
    return 'The sun has been up since $time.';
  }

  @override
  String sunUpSinceAbout(String time) {
    return 'The sun has been up since about $time.';
  }

  @override
  String sunSunriseAt(String time) {
    return 'Sunrise at $time.';
  }

  @override
  String sunSunriseAtAbout(String time) {
    return 'Sunrise at about $time.';
  }

  @override
  String get sunDaylightNow =>
      'Ten minutes of daylight now helps you sleep tonight.';

  @override
  String get sunDaylightSoon =>
      'Ten minutes of daylight soon after helps you sleep tonight.';

  @override
  String get sunSection => 'Sun and sky';

  @override
  String get sunEstimated => 'Sun times are estimated.';

  @override
  String get sunAllowLocationMessage =>
      'Allow location for your own sunrise and sunset.';

  @override
  String get sunAllowLocation => 'Allow location';

  @override
  String get sunTimes => 'Sun times';

  @override
  String get sunNotKnownYet => 'Not known yet';

  @override
  String get sunUpAllDay => 'Sun up all day';

  @override
  String get sunDownAllDay => 'Sun down all day';

  @override
  String sunAllDayFromTimeZone(String times) {
    return '$times, from your time zone';
  }

  @override
  String sunTimesFromTimeZone(String sunrise, String sunset) {
    return 'About $sunrise and $sunset, from your time zone';
  }

  @override
  String get sunFromLocation => 'From your location';

  @override
  String sunTimesValue(String sunrise, String sunset) {
    return '$sunrise · $sunset';
  }

  @override
  String get trackedNightWakeUpBy => 'Wake up by';

  @override
  String trackedNightWakeUpByTime(String time) {
    return 'Wake up by $time';
  }

  @override
  String get trackedNightAlarmOff => 'Off';

  @override
  String get trackedNightAlarmTonight => 'Alarm tonight';

  @override
  String get trackedNightWindowOff => 'Off';

  @override
  String trackedNightAlarmTooLate(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Can ring at most $hours hours after you start.',
      one: 'Can ring at most 1 hour after you start.',
    );
    return '$_temp0';
  }

  @override
  String trackedNightSmartWindow(String from, String wake) {
    return 'Between $from and $wake, at your lightest moment.';
  }

  @override
  String get trackedNightAlarmNotificationsOff =>
      'Notifications are off: Snooze and Stop only in the app.';

  @override
  String get trackedNightNoAlarmTonight =>
      'No alarm tonight. End the night yourself in the morning.';

  @override
  String get trackedNightWakeSheetMessage =>
      'Smart wake may ring earlier, never later.';

  @override
  String get trackedNightSave => 'Save';

  @override
  String get trackedNightCheckInOpenFailedTitle => 'Could not open the night';

  @override
  String get trackedNightCheckInOpenFailedMessage => 'Go back and try again.';

  @override
  String get trackedNightBack => 'Back';

  @override
  String get trackedNightFinishFailed =>
      'Could not finish the night. Try again.';

  @override
  String get trackedNightFinishFailedLater =>
      'Could not finish the night. Try again, or go back: it is finished the next time GoodNight opens.';

  @override
  String get trackedNightBackToTonight => 'Back to Tonight';

  @override
  String get trackedNightGoodMorning => 'Good morning';

  @override
  String get trackedNightHowDoYouFeel => 'How do you feel?';

  @override
  String trackedNightCheckInNight(String night, String start, String end) {
    return '$night · $start – $end';
  }

  @override
  String get trackedNightNoteLabel => 'Note';

  @override
  String get trackedNightNoteHint => 'Anything about the night? (optional)';

  @override
  String get trackedNightSeeMyNight => 'See my night';

  @override
  String get trackedNightTagsTonight => 'Tonight';

  @override
  String trackedNightTagsHealthSource(String store) {
    return 'Workouts and steps come from $store.';
  }

  @override
  String get trackedNightTagsTitle => 'Tags';

  @override
  String get trackedNightTagsEdit => 'Edit';

  @override
  String get trackedNightTagsNone => 'No tags for this night.';

  @override
  String trackedNightWorkoutAt(String time) {
    return 'Workout $time';
  }

  @override
  String trackedNightWorkoutFrom(String time, String store) {
    return 'Workout $time came from $store.';
  }

  @override
  String get trackedNightDone => 'Done';

  @override
  String get trackedNightDeleteFailed =>
      'Could not delete the night. Try again.';

  @override
  String get trackedNightAnswerSaveFailed =>
      'Could not save your answer. Try again.';

  @override
  String get trackedNightTagsSaveFailed =>
      'Could not save the tags. Try again.';

  @override
  String get trackedNightGoneTitle => 'This night is gone';

  @override
  String get trackedNightGoneMessage => 'It may have been deleted.';

  @override
  String trackedNightStoppedPartial(String time) {
    return 'Stopped at $time · partial night';
  }

  @override
  String get trackedNightWhy => 'Why';

  @override
  String get trackedNightSources => 'Sources';

  @override
  String get trackedNightHowWeMeasure => 'How we measure';

  @override
  String trackedNightInterruptedBanner(String time) {
    return 'GoodNight stopped at $time, so the rest of the night was not measured. This is what it caught.';
  }

  @override
  String get trackedNightNoMovementTitle => 'No movement felt';

  @override
  String get trackedNightNoMovementMessage =>
      'Tonight, put the phone on the mattress by your pillow, face down.';

  @override
  String get trackedNightStages => 'Stages';

  @override
  String trackedNightMeasuredSpan(String start, String end) {
    return '$start – $end measured';
  }

  @override
  String trackedNightInBed(String duration) {
    return '$duration in bed';
  }

  @override
  String get trackedNightFeltAwful => 'You felt awful';

  @override
  String get trackedNightFeltPoor => 'You felt poor';

  @override
  String get trackedNightFeltOkay => 'You felt okay';

  @override
  String get trackedNightFeltGood => 'You felt good';

  @override
  String get trackedNightFeltGreat => 'You felt great';

  @override
  String get trackedNightDeleteNight => 'Delete night';

  @override
  String trackedNightAsleepUntil(String time) {
    return 'Asleep until $time';
  }

  @override
  String get trackedNightTimeAsleep => 'Time asleep';

  @override
  String get trackedNightFellAsleepIn => 'Fell asleep in';

  @override
  String get trackedNightNotRecorded => 'Not recorded';

  @override
  String get trackedNightNeverSettled => 'Never settled';

  @override
  String get trackedNightEfficiency => 'Efficiency';

  @override
  String trackedNightEfficiencyValue(int percent) {
    return '$percent %';
  }

  @override
  String get trackedNightWokeUp => 'Woke up';

  @override
  String trackedNightAwakenings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count times',
      one: '1 time',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightLowestHeartRate => 'Lowest heart rate';

  @override
  String trackedNightHeartRateValue(int rate) {
    return '$rate bpm';
  }

  @override
  String get trackedNightHeartRateVariability => 'Heart rate variability';

  @override
  String trackedNightHrvValue(int milliseconds) {
    return '$milliseconds ms';
  }

  @override
  String get trackedNightHowWeMeasureMessage => 'Phone stages are estimates.';

  @override
  String get trackedNightGotIt => 'Got it';

  @override
  String get trackedNightMovementTitle => 'Movement';

  @override
  String get trackedNightMovementBody =>
      'On the mattress the phone feels you turn. Long still stretches count as light or deep sleep.';

  @override
  String get trackedNightSoundTitle => 'Sound';

  @override
  String get trackedNightSoundBody =>
      'The microphone hears how loud the room is.';

  @override
  String get trackedNightEstimateTitle => 'An estimate, not a diagnosis';

  @override
  String get trackedNightEstimateBody =>
      'A phone cannot see REM sleep. A watch with a heart rate sensor measures more closely.';

  @override
  String trackedNightSourcesMessage(String watch, String store) {
    return '$watch measured this night. GoodNight read it from $store.';
  }

  @override
  String trackedNightSourcesStages(String watch) {
    return 'From $watch, which measures with your heart rate.';
  }

  @override
  String trackedNightSourcesTimesOnly(String watch) {
    return '$watch gave the times of your sleep, no stages.';
  }

  @override
  String get trackedNightSourcesHeartRateTitle => 'Heart rate';

  @override
  String trackedNightSourcesHeartRate(String watch, String store) {
    return 'From $watch, read from $store.';
  }

  @override
  String get trackedNightSourcesSoundsTitle => 'Sounds';

  @override
  String get trackedNightSourcesSoundsPhone => 'From the phone on your bed.';

  @override
  String get trackedNightSourcesSoundsNone =>
      'Start the night on Tonight with the phone on the bed to hear snoring and talking.';

  @override
  String get trackedNightSourcePhoneLowSignal =>
      'Phone · times only, no stages';

  @override
  String get trackedNightSourcePhoneTimes => 'Phone · times only';

  @override
  String get trackedNightSourcePhoneStages => 'Phone · stages estimated';

  @override
  String get trackedNightSourceManual => 'Manual · times only';

  @override
  String trackedNightSourceHealthTimes(String store) {
    return '$store · times only';
  }

  @override
  String trackedNightSourceWatch(String watch, String store) {
    return '$watch · via $store';
  }

  @override
  String trackedNightSourceWatchTimes(String watch, String store) {
    return '$watch · via $store · times only';
  }

  @override
  String trackedNightTitle(String weekday) {
    return '$weekday night';
  }

  @override
  String trackedNightOlderTitle(String weekday, String date) {
    return '$weekday $date';
  }

  @override
  String get trackedNightScorePartial => 'Partial';

  @override
  String get trackedNightScorePoor => 'Poor';

  @override
  String get trackedNightScoreFair => 'Fair';

  @override
  String get trackedNightScoreGood => 'Good';

  @override
  String get trackedNightScoreGreat => 'Great';

  @override
  String get trackedNightScoreTooShort => 'Too short';

  @override
  String get trackedNightMicrophoneDenied =>
      'Turn on the microphone in Settings to measure the night.';

  @override
  String get trackedNightAlarmUnsupported =>
      'This phone cannot set the alarm. Turn it off tonight.';

  @override
  String get trackedNightStartFailed => 'Could not start the night. Try again.';

  @override
  String get trackedNightNotificationsOffTitle => 'Notifications are off';

  @override
  String get trackedNightNotificationsOffMessage =>
      'The alarm still rings, but your locked phone will show no Snooze or Stop. Turn them on to stop it from the lock screen.';

  @override
  String get trackedNightTurnOn => 'Turn on';

  @override
  String get trackedNightStartAnyway => 'Start anyway';

  @override
  String get trackedNightSetupTitle => 'Before you sleep';

  @override
  String get trackedNightPlacementTitle => 'Phone on the mattress';

  @override
  String get trackedNightPlacementMessage =>
      'By your pillow, face down. It feels you move and hears the room.';

  @override
  String get trackedNightCharging => 'Charging. You are set for the night.';

  @override
  String get trackedNightPlugInTitle => 'Plug in the charger';

  @override
  String get trackedNightPlugInMessage =>
      'Measuring all night uses a lot of battery.';

  @override
  String get trackedNightStart => 'Start';

  @override
  String get trackedNightShortTitle => 'A short one';

  @override
  String trackedNightShortMessage(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutes is too short to measure a night. Discard it?',
      one: '1 minute is too short to measure a night. Discard it?',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightDiscard => 'Discard';

  @override
  String get trackedNightKeepIt => 'Keep it';

  @override
  String get trackedNightDiscardFailed => 'Could not discard the night.';

  @override
  String get trackedNightNoAlarm => 'No alarm';

  @override
  String trackedNightSmartFrom(String time) {
    return 'Smart from $time';
  }

  @override
  String trackedNightRingsAgainAt(String time) {
    return 'Rings again at $time';
  }

  @override
  String trackedNightWakeUpByRangAt(String wake, String rang) {
    return 'Wake up by $wake · rang at $rang';
  }

  @override
  String trackedNightRangAt(String time) {
    return 'rang at $time';
  }

  @override
  String get trackedNightSnoozed => 'Snoozed';

  @override
  String trackedNightSnooze(String duration) {
    return 'Snooze $duration';
  }

  @override
  String get trackedNightNoSnoozesLeft => 'No snoozes left';

  @override
  String get trackedNightHoldToStop => 'Hold to stop';
}
