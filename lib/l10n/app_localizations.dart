import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('en')];

  /// No description provided for @accountDeleteRemovesData.
  ///
  /// In en, this message translates to:
  /// **'Your data in the app'**
  String get accountDeleteRemovesData;

  /// No description provided for @accountDeleteRemovesSignIn.
  ///
  /// In en, this message translates to:
  /// **'Your sign-in ({email})'**
  String accountDeleteRemovesSignIn(String email);

  /// No description provided for @accountDeleteSubscriptionNote.
  ///
  /// In en, this message translates to:
  /// **'Your subscription isn\'t cancelled by this: billing continues through your app store until you cancel it there.'**
  String get accountDeleteSubscriptionNote;

  /// No description provided for @accountDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get accountDeleteTitle;

  /// No description provided for @accountDeleteGuestTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete my data'**
  String get accountDeleteGuestTitle;

  /// No description provided for @accountDeleteIntro.
  ///
  /// In en, this message translates to:
  /// **'This permanently deletes from our servers, right away:'**
  String get accountDeleteIntro;

  /// No description provided for @accountDeleteAfter.
  ///
  /// In en, this message translates to:
  /// **'You\'ll be signed out. This can\'t be undone.'**
  String get accountDeleteAfter;

  /// No description provided for @accountDeleteAlmostDone.
  ///
  /// In en, this message translates to:
  /// **'Almost done: your data is deleted, but your sign-in is not yet. Try again to finish.'**
  String get accountDeleteAlmostDone;

  /// No description provided for @accountDeleteFinish.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get accountDeleteFinish;

  /// No description provided for @accountDeleteConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete everything?'**
  String get accountDeleteConfirmTitle;

  /// No description provided for @accountDeleteConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Your data will be gone for good.'**
  String get accountDeleteConfirmBody;

  /// No description provided for @accountDeleteConfirmAppleBody.
  ///
  /// In en, this message translates to:
  /// **'Your data will be gone for good. Sign in with Apple to confirm.'**
  String get accountDeleteConfirmAppleBody;

  /// No description provided for @accountDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get accountDeleteConfirm;

  /// No description provided for @accountDeleteSignInTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm it\'s you'**
  String get accountDeleteSignInTitle;

  /// No description provided for @accountDeletePasswordBody.
  ///
  /// In en, this message translates to:
  /// **'Enter your password to delete your account.'**
  String get accountDeletePasswordBody;

  /// No description provided for @accountDeleteSignInBody.
  ///
  /// In en, this message translates to:
  /// **'Sign in again to delete your account.'**
  String get accountDeleteSignInBody;

  /// No description provided for @accountDeleteSignInGoogleBody.
  ///
  /// In en, this message translates to:
  /// **'Sign in with Google again to delete your account.'**
  String get accountDeleteSignInGoogleBody;

  /// No description provided for @accountDeleteSignInAppleBody.
  ///
  /// In en, this message translates to:
  /// **'Sign in with Apple again to delete your account.'**
  String get accountDeleteSignInAppleBody;

  /// No description provided for @accountDeleteSignInOr.
  ///
  /// In en, this message translates to:
  /// **'or'**
  String get accountDeleteSignInOr;

  /// No description provided for @accountDeleteUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Deleting accounts isn\'t available yet, so nothing was deleted.'**
  String get accountDeleteUnavailable;

  /// No description provided for @accountDeleteOffline.
  ///
  /// In en, this message translates to:
  /// **'You\'re offline, so nothing was deleted. Connect to the internet and try again.'**
  String get accountDeleteOffline;

  /// No description provided for @accountDeletePasswordWrong.
  ///
  /// In en, this message translates to:
  /// **'That password is incorrect'**
  String get accountDeletePasswordWrong;

  /// No description provided for @accountDeleteOtherAccount.
  ///
  /// In en, this message translates to:
  /// **'That\'s a different account. Sign in with the one you use here.'**
  String get accountDeleteOtherAccount;

  /// No description provided for @accountDeleteTooManyRequests.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Try again later'**
  String get accountDeleteTooManyRequests;

  /// No description provided for @accountDeleteFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t delete your data. Try again'**
  String get accountDeleteFailed;

  /// No description provided for @accountPrivacyTitle.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get accountPrivacyTitle;

  /// No description provided for @accountPrivacyShareUsage.
  ///
  /// In en, this message translates to:
  /// **'Share usage data'**
  String get accountPrivacyShareUsage;

  /// No description provided for @accountPrivacyShareUsageInfo.
  ///
  /// In en, this message translates to:
  /// **'Usage statistics and crash reports'**
  String get accountPrivacyShareUsageInfo;

  /// No description provided for @accountPrivacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get accountPrivacyPolicy;

  /// No description provided for @accountPrivacySaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save your choice. Try again'**
  String get accountPrivacySaveFailed;

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'GoodNight'**
  String get appTitle;

  /// No description provided for @authSignIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get authSignIn;

  /// No description provided for @authSignUp.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get authSignUp;

  /// No description provided for @authSignInWithEmail.
  ///
  /// In en, this message translates to:
  /// **'Sign in with email'**
  String get authSignInWithEmail;

  /// No description provided for @authEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get authEmail;

  /// No description provided for @authPassword.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get authPassword;

  /// No description provided for @authForgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get authForgotPassword;

  /// No description provided for @authSwitchToSignUp.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account? Create one'**
  String get authSwitchToSignUp;

  /// No description provided for @authSwitchToSignIn.
  ///
  /// In en, this message translates to:
  /// **'Already have an account? Sign in'**
  String get authSwitchToSignIn;

  /// No description provided for @authContinueWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get authContinueWithGoogle;

  /// No description provided for @authContinueWithApple.
  ///
  /// In en, this message translates to:
  /// **'Continue with Apple'**
  String get authContinueWithApple;

  /// No description provided for @authUseEmail.
  ///
  /// In en, this message translates to:
  /// **'Use email instead'**
  String get authUseEmail;

  /// No description provided for @authOtherOptions.
  ///
  /// In en, this message translates to:
  /// **'Other options'**
  String get authOtherOptions;

  /// No description provided for @authContinueAsGuest.
  ///
  /// In en, this message translates to:
  /// **'Continue as guest'**
  String get authContinueAsGuest;

  /// No description provided for @authSigningIn.
  ///
  /// In en, this message translates to:
  /// **'Signing in…'**
  String get authSigningIn;

  /// terms and privacy are the two links' words.
  ///
  /// In en, this message translates to:
  /// **'By continuing you agree to the {terms} and {privacy}.'**
  String authTerms(String terms, String privacy);

  /// No description provided for @authTermsLink.
  ///
  /// In en, this message translates to:
  /// **'Terms'**
  String get authTermsLink;

  /// No description provided for @authPrivacyLink.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get authPrivacyLink;

  /// No description provided for @authInvalidEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email'**
  String get authInvalidEmail;

  /// No description provided for @authShortPassword.
  ///
  /// In en, this message translates to:
  /// **'Use at least 6 characters'**
  String get authShortPassword;

  /// No description provided for @authResetSent.
  ///
  /// In en, this message translates to:
  /// **'Password reset email sent'**
  String get authResetSent;

  /// No description provided for @authSignInFailed.
  ///
  /// In en, this message translates to:
  /// **'Sign-in didn\'t finish. Try again.'**
  String get authSignInFailed;

  /// No description provided for @authLinkFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t sign in. Try again.'**
  String get authLinkFailed;

  /// No description provided for @authNotNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get authNotNow;

  /// No description provided for @authReplaceGuestTitle.
  ///
  /// In en, this message translates to:
  /// **'Use your existing account?'**
  String get authReplaceGuestTitle;

  /// No description provided for @authReplaceGuestBody.
  ///
  /// In en, this message translates to:
  /// **'Your nights on this phone stay. The account\'s own settings are used from now on.'**
  String get authReplaceGuestBody;

  /// No description provided for @authReplaceGuestConfirm.
  ///
  /// In en, this message translates to:
  /// **'Use existing account'**
  String get authReplaceGuestConfirm;

  /// No description provided for @authVerifyEmailTitle.
  ///
  /// In en, this message translates to:
  /// **'Check your email'**
  String get authVerifyEmailTitle;

  /// No description provided for @authVerifyEmailBody.
  ///
  /// In en, this message translates to:
  /// **'Tap the link we sent to finish creating your account. We\'ll continue as soon as it\'s confirmed.'**
  String get authVerifyEmailBody;

  /// No description provided for @authSentTo.
  ///
  /// In en, this message translates to:
  /// **'Sent to'**
  String get authSentTo;

  /// No description provided for @authWaitingForVerification.
  ///
  /// In en, this message translates to:
  /// **'Waiting for confirmation…'**
  String get authWaitingForVerification;

  /// No description provided for @authResendEmail.
  ///
  /// In en, this message translates to:
  /// **'Resend email'**
  String get authResendEmail;

  /// No description provided for @authResendIn.
  ///
  /// In en, this message translates to:
  /// **'Resend in {seconds}s'**
  String authResendIn(String seconds);

  /// No description provided for @authEmailSent.
  ///
  /// In en, this message translates to:
  /// **'Email sent'**
  String get authEmailSent;

  /// No description provided for @authUseAnotherAccount.
  ///
  /// In en, this message translates to:
  /// **'Use another email'**
  String get authUseAnotherAccount;

  /// No description provided for @authChangeEmailTitle.
  ///
  /// In en, this message translates to:
  /// **'Change email'**
  String get authChangeEmailTitle;

  /// No description provided for @authChangeEmailBody.
  ///
  /// In en, this message translates to:
  /// **'We will send a new link. Your data stays with this account.'**
  String get authChangeEmailBody;

  /// No description provided for @authNewEmail.
  ///
  /// In en, this message translates to:
  /// **'New email'**
  String get authNewEmail;

  /// No description provided for @authSendLink.
  ///
  /// In en, this message translates to:
  /// **'Send link'**
  String get authSendLink;

  /// No description provided for @authSignOutInstead.
  ///
  /// In en, this message translates to:
  /// **'Sign out instead'**
  String get authSignOutInstead;

  /// No description provided for @authVerificationFailed.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Try again.'**
  String get authVerificationFailed;

  /// No description provided for @authTooManyEmails.
  ///
  /// In en, this message translates to:
  /// **'Wait a minute before sending another email.'**
  String get authTooManyEmails;

  /// No description provided for @authErrorWrongCredentials.
  ///
  /// In en, this message translates to:
  /// **'Email or password is incorrect'**
  String get authErrorWrongCredentials;

  /// No description provided for @authErrorEmailInUse.
  ///
  /// In en, this message translates to:
  /// **'This email is already registered'**
  String get authErrorEmailInUse;

  /// No description provided for @authErrorWeakPassword.
  ///
  /// In en, this message translates to:
  /// **'Password is too weak'**
  String get authErrorWeakPassword;

  /// No description provided for @authErrorInvalidEmail.
  ///
  /// In en, this message translates to:
  /// **'Email address is not valid'**
  String get authErrorInvalidEmail;

  /// No description provided for @authErrorRecentLogin.
  ///
  /// In en, this message translates to:
  /// **'Sign in again to continue'**
  String get authErrorRecentLogin;

  /// No description provided for @authErrorSignIn.
  ///
  /// In en, this message translates to:
  /// **'Could not sign in. Try again'**
  String get authErrorSignIn;

  /// No description provided for @authErrorGeneric.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Try again'**
  String get authErrorGeneric;

  /// Android's notification channel of the night being tracked, as Settings › Notifications lists it.
  ///
  /// In en, this message translates to:
  /// **'Night'**
  String get captureNotificationChannel;

  /// Android's notification while a night is tracked.
  ///
  /// In en, this message translates to:
  /// **'Tracking your night'**
  String get captureNotificationTitle;

  /// Settings banner when the microphone was refused.
  ///
  /// In en, this message translates to:
  /// **'Microphone is off.'**
  String get captureMicrophoneOff;

  /// No description provided for @captureMicrophoneOffMessage.
  ///
  /// In en, this message translates to:
  /// **'Without it the night cannot be measured.'**
  String get captureMicrophoneOffMessage;

  /// No description provided for @captureAllowMicrophone.
  ///
  /// In en, this message translates to:
  /// **'Allow microphone'**
  String get captureAllowMicrophone;

  /// No description provided for @commonCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get commonCancel;

  /// No description provided for @commonRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get commonRetry;

  /// No description provided for @feedbackTitle.
  ///
  /// In en, this message translates to:
  /// **'Help and feedback'**
  String get feedbackTitle;

  /// No description provided for @feedbackMessage.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get feedbackMessage;

  /// No description provided for @feedbackMessageHint.
  ///
  /// In en, this message translates to:
  /// **'Tell us what happened or what you would like…'**
  String get feedbackMessageHint;

  /// No description provided for @feedbackEmail.
  ///
  /// In en, this message translates to:
  /// **'Email for our reply'**
  String get feedbackEmail;

  /// No description provided for @feedbackNote.
  ///
  /// In en, this message translates to:
  /// **'We add your app version, device and account ID so we can help faster.'**
  String get feedbackNote;

  /// No description provided for @feedbackSend.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get feedbackSend;

  /// No description provided for @feedbackSent.
  ///
  /// In en, this message translates to:
  /// **'Thanks! Your message is on its way.'**
  String get feedbackSent;

  /// No description provided for @feedbackFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t send your message. Try again.'**
  String get feedbackFailed;

  /// No description provided for @feedbackOffline.
  ///
  /// In en, this message translates to:
  /// **'No internet connection'**
  String get feedbackOffline;

  /// No description provided for @feedbackEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Write a message first'**
  String get feedbackEmptyMessage;

  /// No description provided for @feedbackBadEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email, or leave it empty'**
  String get feedbackBadEmail;

  /// A duration under an hour: 49 min.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String formatMinutes(int minutes);

  /// A duration of whole hours: 7 h.
  ///
  /// In en, this message translates to:
  /// **'{hours} h'**
  String formatHours(int hours);

  /// A duration: 5 h 5 min.
  ///
  /// In en, this message translates to:
  /// **'{hours} h {minutes} min'**
  String formatHoursMinutes(int hours, int minutes);

  /// No description provided for @hapticsNotSaved.
  ///
  /// In en, this message translates to:
  /// **'Could not save Haptics.'**
  String get hapticsNotSaved;

  /// Settings section, row and switch: the phone's small vibrations.
  ///
  /// In en, this message translates to:
  /// **'Haptics'**
  String get hapticsTitle;

  /// No description provided for @hapticsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Small taps at key moments'**
  String get hapticsSubtitle;

  /// source is the health store: Apple Health, Health Connect.
  ///
  /// In en, this message translates to:
  /// **'Could not reach {source}.'**
  String healthNotReached(String source);

  /// Settings › Health row, under the health store's name.
  ///
  /// In en, this message translates to:
  /// **'Nights from your watch'**
  String get healthRowSubtitle;

  /// Settings › Health row: Health Connect is not on the phone.
  ///
  /// In en, this message translates to:
  /// **'Not installed'**
  String get healthNotInstalled;

  /// Settings › Health row: the import is not connected.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get healthOff;

  /// Settings › Health row: connected, nothing came yet.
  ///
  /// In en, this message translates to:
  /// **'No data yet'**
  String get healthNoData;

  /// Settings › Health row: nights are being read.
  ///
  /// In en, this message translates to:
  /// **'Reading'**
  String get healthReading;

  /// Opens Apple's Health app.
  ///
  /// In en, this message translates to:
  /// **'Open the Health app'**
  String get healthOpenHealthApp;

  /// No description provided for @healthOpenHealthConnect.
  ///
  /// In en, this message translates to:
  /// **'Open Health Connect'**
  String get healthOpenHealthConnect;

  /// One of the things read from the health store.
  ///
  /// In en, this message translates to:
  /// **'Sleep and its stages'**
  String get healthReadsSleep;

  /// One of the things read from the health store.
  ///
  /// In en, this message translates to:
  /// **'Heart rate and HRV'**
  String get healthReadsHeart;

  /// One of the things read from the health store.
  ///
  /// In en, this message translates to:
  /// **'Breathing rate and blood oxygen'**
  String get healthReadsBreathing;

  /// One of the things read from the health store.
  ///
  /// In en, this message translates to:
  /// **'Wrist temperature'**
  String get healthReadsTemperature;

  /// One of the things read from the health store.
  ///
  /// In en, this message translates to:
  /// **'Steps and workouts'**
  String get healthReadsActivity;

  /// Health is Apple's Health app.
  ///
  /// In en, this message translates to:
  /// **'GoodNight only reads. It never writes to Health.'**
  String get healthOnlyReadsHealth;

  /// No description provided for @healthOnlyReadsHealthConnect.
  ///
  /// In en, this message translates to:
  /// **'GoodNight only reads. It never writes to Health Connect.'**
  String get healthOnlyReadsHealthConnect;

  /// No description provided for @healthConnectNotInstalled.
  ///
  /// In en, this message translates to:
  /// **'Health Connect is not on this phone yet.'**
  String get healthConnectNotInstalled;

  /// No description provided for @healthGetHealthConnect.
  ///
  /// In en, this message translates to:
  /// **'Get Health Connect'**
  String get healthGetHealthConnect;

  /// Health is Apple's Health app.
  ///
  /// In en, this message translates to:
  /// **'Nothing has come from Health yet.'**
  String get healthNothingFromHealth;

  /// No description provided for @healthNothingFromHealthConnect.
  ///
  /// In en, this message translates to:
  /// **'Nothing has come from Health Connect yet.'**
  String get healthNothingFromHealthConnect;

  /// No description provided for @healthNoDataIos.
  ///
  /// In en, this message translates to:
  /// **'iOS doesn\'t tell apps what you allowed. If you allowed sleep, your watch\'s next night shows up here in the morning. If nothing comes, turn GoodNight on in the Health app.'**
  String get healthNoDataIos;

  /// No description provided for @healthNoDataAndroid.
  ///
  /// In en, this message translates to:
  /// **'If your watch\'s app writes sleep to Health Connect, its next night shows up here in the morning.'**
  String get healthNoDataAndroid;

  /// Followed by the list of what is read.
  ///
  /// In en, this message translates to:
  /// **'Nights from your watch come in each morning with their stages, and with them:'**
  String get healthOffMessage;

  /// source is the health store: Apple Health, Health Connect.
  ///
  /// In en, this message translates to:
  /// **'Connect {source}'**
  String healthConnect(String source);

  /// No description provided for @healthIosAsksNext.
  ///
  /// In en, this message translates to:
  /// **'iOS asks next.'**
  String get healthIosAsksNext;

  /// No description provided for @healthHealthConnectAsksNext.
  ///
  /// In en, this message translates to:
  /// **'Health Connect asks next.'**
  String get healthHealthConnectAsksNext;

  /// source is where the last night came from: Apple Watch, Apple Health.
  ///
  /// In en, this message translates to:
  /// **'Last night from {source}.'**
  String healthLastNight(String source);

  /// source is where the last night came from: Apple Watch, Apple Health; time is when it was read: 07:02.
  ///
  /// In en, this message translates to:
  /// **'Last night from {source}, read at {time}.'**
  String healthLastNightReadAt(String source, String time);

  /// The Insights tab's title.
  ///
  /// In en, this message translates to:
  /// **'Insights'**
  String get insightsTitle;

  /// No description provided for @insightsFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'Could not open your nights'**
  String get insightsFailedTitle;

  /// No description provided for @insightsFailedMessage.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong on this phone.'**
  String get insightsFailedMessage;

  /// No description provided for @insightsTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get insightsTryAgain;

  /// The switch between a week's and a month's insights.
  ///
  /// In en, this message translates to:
  /// **'Week'**
  String get insightsWeek;

  /// The switch between a week's and a month's insights.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get insightsMonth;

  /// Screen reader label of the button stepping back a week.
  ///
  /// In en, this message translates to:
  /// **'Previous week'**
  String get insightsPreviousWeek;

  /// Screen reader label of the button stepping back a month.
  ///
  /// In en, this message translates to:
  /// **'Previous month'**
  String get insightsPreviousMonth;

  /// Screen reader label of the button stepping forward a week.
  ///
  /// In en, this message translates to:
  /// **'Next week'**
  String get insightsNextWeek;

  /// Screen reader label of the button stepping forward a month.
  ///
  /// In en, this message translates to:
  /// **'Next month'**
  String get insightsNextMonth;

  /// A period within one month: 1 – 7 Dec. firstDay is the first day's number, last the last day as a short date.
  ///
  /// In en, this message translates to:
  /// **'{firstDay} – {last}'**
  String insightsPeriodSameMonth(int firstDay, String last);

  /// A period across months: 8 Nov – 7 Dec, each a short date.
  ///
  /// In en, this message translates to:
  /// **'{first} – {last}'**
  String insightsPeriod(String first, String last);

  /// A period across years: 29 Dec 2026 – 4 Jan 2027. first and last are short dates without a year.
  ///
  /// In en, this message translates to:
  /// **'{first} {firstYear} – {last} {lastYear}'**
  String insightsPeriodAcrossYears(
    String first,
    int firstYear,
    String last,
    int lastYear,
  );

  /// No description provided for @insightsNights.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 night} other{{count} nights}}'**
  String insightsNights(int count);

  /// Under the period: the nights it has and the period it is compared with (8 Nov – 7 Dec).
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 night} other{{count} nights}} · against {period}'**
  String insightsPeriodNightsAgainst(int count, String period);

  /// The nights the first period still needs before it shows: 1, 2 or 3, so other is always three.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{One more night} =2{Two more nights} other{Three more nights}}'**
  String insightsNightsToGo(int count);

  /// No description provided for @insightsFewNightsWeek.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No nights this week} =1{Only 1 night this week} other{Only {count} nights this week}}'**
  String insightsFewNightsWeek(int count);

  /// No description provided for @insightsFewNightsMonth.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No nights this month} =1{Only 1 night this month} other{Only {count} nights this month}}'**
  String insightsFewNightsMonth(int count);

  /// No description provided for @insightsFirstWeekMessage.
  ///
  /// In en, this message translates to:
  /// **'Your first week shows here after three nights.'**
  String get insightsFirstWeekMessage;

  /// No description provided for @insightsFirstMonthMessage.
  ///
  /// In en, this message translates to:
  /// **'Your first month shows here after three nights.'**
  String get insightsFirstMonthMessage;

  /// No description provided for @insightsWeekNeedsNights.
  ///
  /// In en, this message translates to:
  /// **'A week needs three nights before it shows.'**
  String get insightsWeekNeedsNights;

  /// No description provided for @insightsMonthNeedsNights.
  ///
  /// In en, this message translates to:
  /// **'A month needs three nights before it shows.'**
  String get insightsMonthNeedsNights;

  /// No description provided for @insightsScore.
  ///
  /// In en, this message translates to:
  /// **'Score'**
  String get insightsScore;

  /// Note beside a card's title: its figure is the period's average.
  ///
  /// In en, this message translates to:
  /// **'average'**
  String get insightsAverage;

  /// No description provided for @insightsTimeAsleep.
  ///
  /// In en, this message translates to:
  /// **'Time asleep'**
  String get insightsTimeAsleep;

  /// Screen reader label of the score bars.
  ///
  /// In en, this message translates to:
  /// **'Score per night'**
  String get insightsScoreSemantic;

  /// Screen reader label of the score bars.
  ///
  /// In en, this message translates to:
  /// **'Score per night, average {average}'**
  String insightsScoreSemanticAverage(int average);

  /// Screen reader label of the time asleep bars.
  ///
  /// In en, this message translates to:
  /// **'Time asleep per night against your goal'**
  String get insightsTimeAsleepSemantic;

  /// No description provided for @insightsScoreSameWeek.
  ///
  /// In en, this message translates to:
  /// **'Same as the week before'**
  String get insightsScoreSameWeek;

  /// No description provided for @insightsScoreSameMonth.
  ///
  /// In en, this message translates to:
  /// **'Same as the month before'**
  String get insightsScoreSameMonth;

  /// The score's change with its sign: +4, −3.
  ///
  /// In en, this message translates to:
  /// **'{change} against the week before'**
  String insightsScoreChangeWeek(String change);

  /// The score's change with its sign: +4, −3.
  ///
  /// In en, this message translates to:
  /// **'{change} against the month before'**
  String insightsScoreChangeMonth(String change);

  /// Beside the average time asleep.
  ///
  /// In en, this message translates to:
  /// **'exactly your goal'**
  String get insightsGoalExact;

  /// Beside the average time asleep: 47 min under your 8 h goal.
  ///
  /// In en, this message translates to:
  /// **'{distance} under your {goal} goal'**
  String insightsGoalUnder(String distance, String goal);

  /// Beside the average time asleep: 12 min over your 8 h goal.
  ///
  /// In en, this message translates to:
  /// **'{distance} over your {goal} goal'**
  String insightsGoalOver(String distance, String goal);

  /// How many of the period's nights reached the sleep goal: 4 of 7 nights reached your goal.
  ///
  /// In en, this message translates to:
  /// **'{reached} of {count, plural, =1{1 night} other{{count} nights}} reached your goal.'**
  String insightsGoalReached(int reached, int count);

  /// No description provided for @insightsBedAndWake.
  ///
  /// In en, this message translates to:
  /// **'Bed and wake'**
  String get insightsBedAndWake;

  /// The bed and wake time targets: targets 23:00 – 07:00.
  ///
  /// In en, this message translates to:
  /// **'targets {bed} – {wake}'**
  String insightsTargets(String bed, String wake);

  /// The typical bed and wake times: 23:10 – 06:55.
  ///
  /// In en, this message translates to:
  /// **'{start} – {end}'**
  String insightsClockRange(String start, String end);

  /// No description provided for @insightsOnAverage.
  ///
  /// In en, this message translates to:
  /// **'on average'**
  String get insightsOnAverage;

  /// Screen reader label of the bed and wake chart.
  ///
  /// In en, this message translates to:
  /// **'Bed and wake times per night, on average {bed} to {wake}'**
  String insightsBedWakeSemantic(String bed, String wake);

  /// No description provided for @insightsSunTitle.
  ///
  /// In en, this message translates to:
  /// **'Bed, wake and the sun'**
  String get insightsSunTitle;

  /// The newest day's length of daylight: Daylight 9 h 35 min.
  ///
  /// In en, this message translates to:
  /// **'Daylight {length}'**
  String insightsDaylightLength(String length);

  /// Screen reader label of the bed, wake and daylight chart.
  ///
  /// In en, this message translates to:
  /// **'Bed and wake times per night against daylight, sunset {sunset}, sunrise {sunrise}'**
  String insightsSunSemantic(String sunset, String sunrise);

  /// Legend of the daylight chart.
  ///
  /// In en, this message translates to:
  /// **'Asleep'**
  String get insightsAsleep;

  /// Legend of the daylight chart.
  ///
  /// In en, this message translates to:
  /// **'Daylight'**
  String get insightsDaylight;

  /// No description provided for @insightsWakeAroundSunrise.
  ///
  /// In en, this message translates to:
  /// **'You wake around sunrise.'**
  String get insightsWakeAroundSunrise;

  /// No description provided for @insightsWakeBeforeSunrise.
  ///
  /// In en, this message translates to:
  /// **'You wake about {duration} before sunrise.'**
  String insightsWakeBeforeSunrise(String duration);

  /// No description provided for @insightsWakeAfterSunrise.
  ///
  /// In en, this message translates to:
  /// **'You wake about {duration} after sunrise.'**
  String insightsWakeAfterSunrise(String duration);

  /// day is a date: 6 November, or 20 December 2025.
  ///
  /// In en, this message translates to:
  /// **'Days are as long as on {day}.'**
  String insightsDaysAsLong(String day);

  /// day is a date: 6 November, or 20 December 2025.
  ///
  /// In en, this message translates to:
  /// **'Days are {duration} shorter than on {day}.'**
  String insightsDaysShorter(String duration, String day);

  /// day is a date: 6 November, or 20 December 2025.
  ///
  /// In en, this message translates to:
  /// **'Days are {duration} longer than on {day}.'**
  String insightsDaysLonger(String duration, String day);

  /// A date in another year: 20 December 2025. day is the date without its year.
  ///
  /// In en, this message translates to:
  /// **'{day} {year}'**
  String insightsDayInYear(String day, int year);

  /// No description provided for @insightsRegularity.
  ///
  /// In en, this message translates to:
  /// **'Regularity'**
  String get insightsRegularity;

  /// No description provided for @insightsBedSpread.
  ///
  /// In en, this message translates to:
  /// **'Bed time spread'**
  String get insightsBedSpread;

  /// No description provided for @insightsWakeSpread.
  ///
  /// In en, this message translates to:
  /// **'Wake time spread'**
  String get insightsWakeSpread;

  /// How far a night strays from the average time: ± 25 min.
  ///
  /// In en, this message translates to:
  /// **'± {duration}'**
  String insightsSpreadValue(String duration);

  /// No description provided for @insightsSpreadSame.
  ///
  /// In en, this message translates to:
  /// **'As steady as before'**
  String get insightsSpreadSame;

  /// The spread shrank by this much against the period before.
  ///
  /// In en, this message translates to:
  /// **'{duration} steadier'**
  String insightsSpreadSteadier(String duration);

  /// The spread grew by this much against the period before.
  ///
  /// In en, this message translates to:
  /// **'{duration} less steady'**
  String insightsSpreadLessSteady(String duration);

  /// No description provided for @insightsSpreadNote.
  ///
  /// In en, this message translates to:
  /// **'How far a night strays from your average time, on a usual night.'**
  String get insightsSpreadNote;

  /// No description provided for @insightsStages.
  ///
  /// In en, this message translates to:
  /// **'Stages'**
  String get insightsStages;

  /// The nights with stages, and that the shares are an average night's.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 night} other{{count} nights}} · average night'**
  String insightsStagesNote(int count);

  /// No description provided for @insightsSleepDebt.
  ///
  /// In en, this message translates to:
  /// **'Sleep debt'**
  String get insightsSleepDebt;

  /// Note beside Sleep debt for the current period.
  ///
  /// In en, this message translates to:
  /// **'last 14 days'**
  String get insightsDebtLastDays;

  /// Beside the sleep debt figure for the current period.
  ///
  /// In en, this message translates to:
  /// **'over the last 14 days'**
  String get insightsDebtOverLastDays;

  /// Beside the sleep debt figure for an earlier period.
  ///
  /// In en, this message translates to:
  /// **'over these 14 days'**
  String get insightsDebtOverTheseDays;

  /// Screen reader label of the sleep debt strip.
  ///
  /// In en, this message translates to:
  /// **'Sleep debt over the last 14 days: {debt}'**
  String insightsDebtSemanticLastDays(String debt);

  /// Screen reader label of the sleep debt strip; period is 8 Nov – 21 Nov.
  ///
  /// In en, this message translates to:
  /// **'Sleep debt over {period}: {debt}'**
  String insightsDebtSemanticPeriod(String period, String debt);

  /// goal is the sleep goal: 8 h.
  ///
  /// In en, this message translates to:
  /// **'Each night under {goal} adds to it; each night over pays some back.'**
  String insightsDebtNote(String goal);

  /// No description provided for @insightsFactors.
  ///
  /// In en, this message translates to:
  /// **'Factors'**
  String get insightsFactors;

  /// Note beside Factors.
  ///
  /// In en, this message translates to:
  /// **'last 90 days'**
  String get insightsLast90Days;

  /// No description provided for @insightsFactorsWaiting.
  ///
  /// In en, this message translates to:
  /// **'A factor shows once it has 5 nights with it and 5 without, in the last 90 days.'**
  String get insightsFactorsWaiting;

  /// No description provided for @insightsFactorsIntro.
  ///
  /// In en, this message translates to:
  /// **'Your nights with each, against your nights without it. Not a cause, only what happened.'**
  String get insightsFactorsIntro;

  /// No description provided for @insightsFactorBarsScore.
  ///
  /// In en, this message translates to:
  /// **'Bars: score on those nights, against nights without. Tap one to read it.'**
  String get insightsFactorBarsScore;

  /// No description provided for @insightsFactorBarsTimeAsleep.
  ///
  /// In en, this message translates to:
  /// **'Bars: minutes asleep on those nights, against nights without. Tap one to read it.'**
  String get insightsFactorBarsTimeAsleep;

  /// No description provided for @insightsFactorActiveDay.
  ///
  /// In en, this message translates to:
  /// **'Active day'**
  String get insightsFactorActiveDay;

  /// No description provided for @insightsFactorWorkout.
  ///
  /// In en, this message translates to:
  /// **'Workout'**
  String get insightsFactorWorkout;

  /// No description provided for @insightsFactorLateWorkout.
  ///
  /// In en, this message translates to:
  /// **'Late workout'**
  String get insightsFactorLateWorkout;

  /// A night tag's name as a factor's row reads.
  ///
  /// In en, this message translates to:
  /// **'Late caffeine'**
  String get insightsTagCaffeineLate;

  /// A night tag's name as a factor's row reads.
  ///
  /// In en, this message translates to:
  /// **'Alcohol'**
  String get insightsTagAlcohol;

  /// A night tag's name as a factor's row reads.
  ///
  /// In en, this message translates to:
  /// **'Late meal'**
  String get insightsTagLateMeal;

  /// A night tag's name as a factor's row reads.
  ///
  /// In en, this message translates to:
  /// **'Exercise'**
  String get insightsTagExercise;

  /// A night tag's name as a factor's row reads.
  ///
  /// In en, this message translates to:
  /// **'Stress'**
  String get insightsTagStress;

  /// A night tag's name as a factor's row reads.
  ///
  /// In en, this message translates to:
  /// **'Screen in bed'**
  String get insightsTagScreenInBed;

  /// A night tag's name as a factor's row reads.
  ///
  /// In en, this message translates to:
  /// **'Nap'**
  String get insightsTagNap;

  /// A night tag's name as a factor's row reads.
  ///
  /// In en, this message translates to:
  /// **'Unwell'**
  String get insightsTagUnwell;

  /// A night tag's name inside a sentence, after another: Alcohol and late caffeine are still gathering nights.
  ///
  /// In en, this message translates to:
  /// **'late caffeine'**
  String get insightsTagInSentenceCaffeineLate;

  /// A night tag's name inside a sentence, after another.
  ///
  /// In en, this message translates to:
  /// **'alcohol'**
  String get insightsTagInSentenceAlcohol;

  /// A night tag's name inside a sentence, after another.
  ///
  /// In en, this message translates to:
  /// **'late meal'**
  String get insightsTagInSentenceLateMeal;

  /// A night tag's name inside a sentence, after another.
  ///
  /// In en, this message translates to:
  /// **'exercise'**
  String get insightsTagInSentenceExercise;

  /// A night tag's name inside a sentence, after another.
  ///
  /// In en, this message translates to:
  /// **'stress'**
  String get insightsTagInSentenceStress;

  /// A night tag's name inside a sentence, after another.
  ///
  /// In en, this message translates to:
  /// **'screen in bed'**
  String get insightsTagInSentenceScreenInBed;

  /// A night tag's name inside a sentence, after another.
  ///
  /// In en, this message translates to:
  /// **'nap'**
  String get insightsTagInSentenceNap;

  /// A night tag's name inside a sentence, after another.
  ///
  /// In en, this message translates to:
  /// **'unwell'**
  String get insightsTagInSentenceUnwell;

  /// Which nights a factor went with, completing: On the 9 nights with late caffeine, …
  ///
  /// In en, this message translates to:
  /// **'with late caffeine'**
  String get insightsNightsWithCaffeineLate;

  /// Which nights a factor went with, completing: On the 9 nights with alcohol, …
  ///
  /// In en, this message translates to:
  /// **'with alcohol'**
  String get insightsNightsWithAlcohol;

  /// Which nights a factor went with, completing: On the 9 nights with a late meal, …
  ///
  /// In en, this message translates to:
  /// **'with a late meal'**
  String get insightsNightsWithLateMeal;

  /// Which nights a factor went with, completing: On the 9 nights with exercise, …
  ///
  /// In en, this message translates to:
  /// **'with exercise'**
  String get insightsNightsWithExercise;

  /// Which nights a factor went with, completing: On the 9 nights with stress, …
  ///
  /// In en, this message translates to:
  /// **'with stress'**
  String get insightsNightsWithStress;

  /// Which nights a factor went with, completing: On the 9 nights with a screen in bed, …
  ///
  /// In en, this message translates to:
  /// **'with a screen in bed'**
  String get insightsNightsWithScreenInBed;

  /// Which nights a factor went with, completing: On the 9 nights after a nap, …
  ///
  /// In en, this message translates to:
  /// **'after a nap'**
  String get insightsNightsAfterNap;

  /// Which nights a factor went with, completing: On the 9 nights when you felt unwell, …
  ///
  /// In en, this message translates to:
  /// **'when you felt unwell'**
  String get insightsNightsWhenUnwell;

  /// Which nights a factor went with, completing: On the 9 nights after an active day, …
  ///
  /// In en, this message translates to:
  /// **'after an active day'**
  String get insightsNightsAfterActiveDay;

  /// Which nights a factor went with, completing: On the 9 nights after a workout, …
  ///
  /// In en, this message translates to:
  /// **'after a workout'**
  String get insightsNightsAfterWorkout;

  /// Which nights a factor went with, completing: On the 9 nights after a late workout, …
  ///
  /// In en, this message translates to:
  /// **'after a late workout'**
  String get insightsNightsAfterLateWorkout;

  /// What happened on a factor's nights, never a cause. nights says which nights (with alcohol, after a nap); score is lower, higher or same, points the score's difference; slept is less, more or same, duration the time asleep's difference.
  ///
  /// In en, this message translates to:
  /// **'On the {count, plural, =1{1 night} other{{count} nights}} {nights}, {score, select, lower{your score was {points} lower} higher{your score was {points} higher} other{your score was the same}} and {slept, select, less{you slept {duration} less} more{you slept {duration} more} other{you slept as long}}.'**
  String insightsFactorSentence(
    int count,
    String nights,
    String score,
    int points,
    String slept,
    String duration,
  );

  /// What happened on a factor's nights, never a cause. nights says which nights (with alcohol, after a nap); score is lower, higher or same, points the score's difference; slept is less, more or same, duration the time asleep's difference. source is the health store: Apple Health, Health Connect.
  ///
  /// In en, this message translates to:
  /// **'From {source}. On the {count, plural, =1{1 night} other{{count} nights}} {nights}, {score, select, lower{your score was {points} lower} higher{your score was {points} higher} other{your score was the same}} and {slept, select, less{you slept {duration} less} more{you slept {duration} more} other{you slept as long}}.'**
  String insightsFactorSentenceFromSource(
    int count,
    String nights,
    String score,
    int points,
    String slept,
    String duration,
    String source,
  );

  /// A factor still short on nights with it: 4 of 5 nights with.
  ///
  /// In en, this message translates to:
  /// **'{count} of {total, plural, =1{1 night} other{{total} nights}} with'**
  String insightsFactorProgressWith(int count, int total);

  /// A factor still short on nights without it: 1 of 5 nights without.
  ///
  /// In en, this message translates to:
  /// **'{count} of {total, plural, =1{1 night} other{{total} nights}} without'**
  String insightsFactorProgressWithout(int count, int total);

  /// A night tag not ready as a factor yet; first is its name.
  ///
  /// In en, this message translates to:
  /// **'{first} is still gathering nights.'**
  String insightsGatheringOne(String first);

  /// Two night tags not ready as factors yet; second is its name inside a sentence.
  ///
  /// In en, this message translates to:
  /// **'{first} and {second} are still gathering nights.'**
  String insightsGatheringTwo(String first, String second);

  /// Night tags not ready as factors yet: two named, then the count of the rest.
  ///
  /// In en, this message translates to:
  /// **'{first}, {second} and {count, plural, =1{1 more tag} other{{count} more tags}} are still gathering nights.'**
  String insightsGatheringMore(String first, String second, int count);

  /// The tab listing every night.
  ///
  /// In en, this message translates to:
  /// **'Journal'**
  String get journalTitle;

  /// Adds a night by hand: a button and its sheet's title.
  ///
  /// In en, this message translates to:
  /// **'Add night'**
  String get journalAddNight;

  /// No description provided for @journalDeleteFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not delete the night. Try again.'**
  String get journalDeleteFailed;

  /// No description provided for @journalLoadFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'Could not open your nights'**
  String get journalLoadFailedTitle;

  /// No description provided for @journalLoadFailedMessage.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong on this phone.'**
  String get journalLoadFailedMessage;

  /// No description provided for @journalTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get journalTryAgain;

  /// No description provided for @journalEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No nights yet'**
  String get journalEmptyTitle;

  /// No description provided for @journalEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Your nights will gather here, one a morning.'**
  String get journalEmptyMessage;

  /// A month's average sleep score and average night length.
  ///
  /// In en, this message translates to:
  /// **'Avg {score} · {duration}'**
  String journalMonthAverages(int score, String duration);

  /// No description provided for @journalDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get journalDelete;

  /// Chip on a night added by hand.
  ///
  /// In en, this message translates to:
  /// **'Manual'**
  String get journalManual;

  /// No description provided for @journalEditNight.
  ///
  /// In en, this message translates to:
  /// **'Edit night'**
  String get journalEditNight;

  /// No description provided for @journalAddNightMessage.
  ///
  /// In en, this message translates to:
  /// **'Bed and wake times give a partial score.'**
  String get journalAddNightMessage;

  /// No description provided for @journalEditNightMessage.
  ///
  /// In en, this message translates to:
  /// **'Added by you · partial score'**
  String get journalEditNightMessage;

  /// No description provided for @journalSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get journalSave;

  /// No description provided for @journalDeleteNight.
  ///
  /// In en, this message translates to:
  /// **'Delete night'**
  String get journalDeleteNight;

  /// No description provided for @journalWakeNotAfterBed.
  ///
  /// In en, this message translates to:
  /// **'Wake time must be after bed time'**
  String get journalWakeNotAfterBed;

  /// No description provided for @journalTooLong.
  ///
  /// In en, this message translates to:
  /// **'{hours, plural, =1{A night can be at most 1 hour} other{A night can be at most {hours} hours}}'**
  String journalTooLong(int hours);

  /// No description provided for @journalInFuture.
  ///
  /// In en, this message translates to:
  /// **'This night has not ended yet'**
  String get journalInFuture;

  /// The day the night ended, when the sleeper woke up.
  ///
  /// In en, this message translates to:
  /// **'Woke up on'**
  String get journalWokeUpOn;

  /// No description provided for @journalDayTaken.
  ///
  /// In en, this message translates to:
  /// **'You already have a night on {day}'**
  String journalDayTaken(String day);

  /// No description provided for @journalOpenIt.
  ///
  /// In en, this message translates to:
  /// **'Open it'**
  String get journalOpenIt;

  /// No description provided for @journalBedTime.
  ///
  /// In en, this message translates to:
  /// **'Bed time'**
  String get journalBedTime;

  /// No description provided for @journalWakeTime.
  ///
  /// In en, this message translates to:
  /// **'Wake time'**
  String get journalWakeTime;

  /// No description provided for @journalInBed.
  ///
  /// In en, this message translates to:
  /// **'{duration} in bed'**
  String journalInBed(String duration);

  /// No description provided for @journalSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save the night. Try again.'**
  String get journalSaveFailed;

  /// No description provided for @journalWokeUpOnMessage.
  ///
  /// In en, this message translates to:
  /// **'The night belongs to the day you woke up.'**
  String get journalWokeUpOnMessage;

  /// No description provided for @journalDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get journalDone;

  /// No description provided for @journalToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get journalToday;

  /// No description provided for @journalYesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get journalYesterday;

  /// No description provided for @languageTitle.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageTitle;

  /// The choice that follows the phone's language.
  ///
  /// In en, this message translates to:
  /// **'Phone\'s language'**
  String get languagePhone;

  /// The automatic choice with the language it gives now.
  ///
  /// In en, this message translates to:
  /// **'Phone\'s language ({language})'**
  String languagePhoneNow(String language);

  /// No description provided for @languageSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save the language.'**
  String get languageSaveFailed;

  /// A tag of what may have affected the night: caffeine late in the day.
  ///
  /// In en, this message translates to:
  /// **'Late caffeine'**
  String get nightTagCaffeineLate;

  /// No description provided for @nightTagAlcohol.
  ///
  /// In en, this message translates to:
  /// **'Alcohol'**
  String get nightTagAlcohol;

  /// No description provided for @nightTagLateMeal.
  ///
  /// In en, this message translates to:
  /// **'Late meal'**
  String get nightTagLateMeal;

  /// No description provided for @nightTagExercise.
  ///
  /// In en, this message translates to:
  /// **'Exercise'**
  String get nightTagExercise;

  /// No description provided for @nightTagStress.
  ///
  /// In en, this message translates to:
  /// **'Stress'**
  String get nightTagStress;

  /// No description provided for @nightTagScreenInBed.
  ///
  /// In en, this message translates to:
  /// **'Screen in bed'**
  String get nightTagScreenInBed;

  /// No description provided for @nightTagNap.
  ///
  /// In en, this message translates to:
  /// **'Nap'**
  String get nightTagNap;

  /// No description provided for @nightTagUnwell.
  ///
  /// In en, this message translates to:
  /// **'Unwell'**
  String get nightTagUnwell;

  /// No description provided for @nightTargetsReadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not read your sleep targets.'**
  String get nightTargetsReadFailed;

  /// No description provided for @nightTargetsSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save your sleep targets.'**
  String get nightTargetsSaveFailed;

  /// Settings' section of the sleep goal and wake time.
  ///
  /// In en, this message translates to:
  /// **'Sleep'**
  String get nightSettingsSection;

  /// How long the sleeper aims to sleep.
  ///
  /// In en, this message translates to:
  /// **'Sleep goal'**
  String get nightSleepGoal;

  /// No description provided for @nightWakeUpBy.
  ///
  /// In en, this message translates to:
  /// **'Wake up by'**
  String get nightWakeUpBy;

  /// The target bed time.
  ///
  /// In en, this message translates to:
  /// **'Bed'**
  String get nightBed;

  /// No description provided for @nightBedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'From your goal and smart window'**
  String get nightBedSubtitle;

  /// No description provided for @nightSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get nightSave;

  /// time is a clock time: 07:12.
  ///
  /// In en, this message translates to:
  /// **'The sun has been up since {time}.'**
  String sunUpSince(String time);

  /// time is a clock time estimated from the time zone: 07:12.
  ///
  /// In en, this message translates to:
  /// **'The sun has been up since about {time}.'**
  String sunUpSinceAbout(String time);

  /// time is a clock time: 07:12.
  ///
  /// In en, this message translates to:
  /// **'Sunrise at {time}.'**
  String sunSunriseAt(String time);

  /// time is a clock time estimated from the time zone: 07:12.
  ///
  /// In en, this message translates to:
  /// **'Sunrise at about {time}.'**
  String sunSunriseAtAbout(String time);

  /// No description provided for @sunDaylightNow.
  ///
  /// In en, this message translates to:
  /// **'Ten minutes of daylight now helps you sleep tonight.'**
  String get sunDaylightNow;

  /// Soon after sunrise.
  ///
  /// In en, this message translates to:
  /// **'Ten minutes of daylight soon after helps you sleep tonight.'**
  String get sunDaylightSoon;

  /// Settings section title.
  ///
  /// In en, this message translates to:
  /// **'Sun and sky'**
  String get sunSection;

  /// Settings banner when location is not allowed.
  ///
  /// In en, this message translates to:
  /// **'Sun times are estimated.'**
  String get sunEstimated;

  /// No description provided for @sunAllowLocationMessage.
  ///
  /// In en, this message translates to:
  /// **'Allow location for your own sunrise and sunset.'**
  String get sunAllowLocationMessage;

  /// No description provided for @sunAllowLocation.
  ///
  /// In en, this message translates to:
  /// **'Allow location'**
  String get sunAllowLocation;

  /// Settings row of today's sunrise and sunset.
  ///
  /// In en, this message translates to:
  /// **'Sun times'**
  String get sunTimes;

  /// No description provided for @sunNotKnownYet.
  ///
  /// In en, this message translates to:
  /// **'Not known yet'**
  String get sunNotKnownYet;

  /// Polar day: the sun does not set today.
  ///
  /// In en, this message translates to:
  /// **'Sun up all day'**
  String get sunUpAllDay;

  /// Polar night: the sun does not rise today.
  ///
  /// In en, this message translates to:
  /// **'Sun down all day'**
  String get sunDownAllDay;

  /// times is Sun up all day or Sun down all day, estimated from the phone's time zone.
  ///
  /// In en, this message translates to:
  /// **'{times}, from your time zone'**
  String sunAllDayFromTimeZone(String times);

  /// Today's sunrise and sunset, estimated from the phone's time zone.
  ///
  /// In en, this message translates to:
  /// **'About {sunrise} and {sunset}, from your time zone'**
  String sunTimesFromTimeZone(String sunrise, String sunset);

  /// No description provided for @sunFromLocation.
  ///
  /// In en, this message translates to:
  /// **'From your location'**
  String get sunFromLocation;

  /// Today's sunrise and sunset times.
  ///
  /// In en, this message translates to:
  /// **'{sunrise} · {sunset}'**
  String sunTimesValue(String sunrise, String sunset);

  /// The alarm's label above its time, and its sheet's title.
  ///
  /// In en, this message translates to:
  /// **'Wake up by'**
  String get trackedNightWakeUpBy;

  /// The alarm's wake time.
  ///
  /// In en, this message translates to:
  /// **'Wake up by {time}'**
  String trackedNightWakeUpByTime(String time);

  /// In place of the alarm's time when the alarm is off tonight.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get trackedNightAlarmOff;

  /// The switch that turns tonight's alarm on or off, for screen readers.
  ///
  /// In en, this message translates to:
  /// **'Alarm tonight'**
  String get trackedNightAlarmTonight;

  /// The smart wake window chip for no window.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get trackedNightWindowOff;

  /// Why the alarm's time cannot ring: it is too long after the night starts.
  ///
  /// In en, this message translates to:
  /// **'{hours, plural, =1{Can ring at most 1 hour after you start.} other{Can ring at most {hours} hours after you start.}}'**
  String trackedNightAlarmTooLate(int hours);

  /// When smart wake may ring: two clock times.
  ///
  /// In en, this message translates to:
  /// **'Between {from} and {wake}, at your lightest moment.'**
  String trackedNightSmartWindow(String from, String wake);

  /// No description provided for @trackedNightAlarmNotificationsOff.
  ///
  /// In en, this message translates to:
  /// **'Notifications are off: Snooze and Stop only in the app.'**
  String get trackedNightAlarmNotificationsOff;

  /// No description provided for @trackedNightNoAlarmTonight.
  ///
  /// In en, this message translates to:
  /// **'No alarm tonight. End the night yourself in the morning.'**
  String get trackedNightNoAlarmTonight;

  /// No description provided for @trackedNightWakeSheetMessage.
  ///
  /// In en, this message translates to:
  /// **'Smart wake may ring earlier, never later.'**
  String get trackedNightWakeSheetMessage;

  /// No description provided for @trackedNightSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get trackedNightSave;

  /// No description provided for @trackedNightCheckInOpenFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'Could not open the night'**
  String get trackedNightCheckInOpenFailedTitle;

  /// No description provided for @trackedNightCheckInOpenFailedMessage.
  ///
  /// In en, this message translates to:
  /// **'Go back and try again.'**
  String get trackedNightCheckInOpenFailedMessage;

  /// No description provided for @trackedNightBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get trackedNightBack;

  /// No description provided for @trackedNightFinishFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not finish the night. Try again.'**
  String get trackedNightFinishFailed;

  /// No description provided for @trackedNightFinishFailedLater.
  ///
  /// In en, this message translates to:
  /// **'Could not finish the night. Try again, or go back: it is finished the next time GoodNight opens.'**
  String get trackedNightFinishFailedLater;

  /// Leaves check-in for the Tonight tab.
  ///
  /// In en, this message translates to:
  /// **'Back to Tonight'**
  String get trackedNightBackToTonight;

  /// No description provided for @trackedNightGoodMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get trackedNightGoodMorning;

  /// No description provided for @trackedNightHowDoYouFeel.
  ///
  /// In en, this message translates to:
  /// **'How do you feel?'**
  String get trackedNightHowDoYouFeel;

  /// Check-in's night: its name (Friday night) and its bed and wake times.
  ///
  /// In en, this message translates to:
  /// **'{night} · {start} – {end}'**
  String trackedNightCheckInNight(String night, String start, String end);

  /// No description provided for @trackedNightNoteLabel.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get trackedNightNoteLabel;

  /// No description provided for @trackedNightNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Anything about the night? (optional)'**
  String get trackedNightNoteHint;

  /// No description provided for @trackedNightSeeMyNight.
  ///
  /// In en, this message translates to:
  /// **'See my night'**
  String get trackedNightSeeMyNight;

  /// Night setup's card of tonight's tags.
  ///
  /// In en, this message translates to:
  /// **'Tonight'**
  String get trackedNightTagsTonight;

  /// store is the phone's health app: Apple Health or Health Connect.
  ///
  /// In en, this message translates to:
  /// **'Workouts and steps come from {store}.'**
  String trackedNightTagsHealthSource(String store);

  /// The night's tags (caffeine, stress, a nap) as a card and a sheet title.
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get trackedNightTagsTitle;

  /// No description provided for @trackedNightTagsEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get trackedNightTagsEdit;

  /// No description provided for @trackedNightTagsNone.
  ///
  /// In en, this message translates to:
  /// **'No tags for this night.'**
  String get trackedNightTagsNone;

  /// A workout the evening before the night, with when it started.
  ///
  /// In en, this message translates to:
  /// **'Workout {time}'**
  String trackedNightWorkoutAt(String time);

  /// store is the phone's health app: Apple Health or Health Connect.
  ///
  /// In en, this message translates to:
  /// **'Workout {time} came from {store}.'**
  String trackedNightWorkoutFrom(String time, String store);

  /// No description provided for @trackedNightDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get trackedNightDone;

  /// No description provided for @trackedNightDeleteFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not delete the night. Try again.'**
  String get trackedNightDeleteFailed;

  /// No description provided for @trackedNightAnswerSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save your answer. Try again.'**
  String get trackedNightAnswerSaveFailed;

  /// No description provided for @trackedNightTagsSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save the tags. Try again.'**
  String get trackedNightTagsSaveFailed;

  /// No description provided for @trackedNightGoneTitle.
  ///
  /// In en, this message translates to:
  /// **'This night is gone'**
  String get trackedNightGoneTitle;

  /// No description provided for @trackedNightGoneMessage.
  ///
  /// In en, this message translates to:
  /// **'It may have been deleted.'**
  String get trackedNightGoneMessage;

  /// A night that ended before morning: when GoodNight stopped.
  ///
  /// In en, this message translates to:
  /// **'Stopped at {time} · partial night'**
  String trackedNightStoppedPartial(String time);

  /// Link explaining why a night is partial.
  ///
  /// In en, this message translates to:
  /// **'Why'**
  String get trackedNightWhy;

  /// Where a watch's night came from: a link and its sheet's title.
  ///
  /// In en, this message translates to:
  /// **'Sources'**
  String get trackedNightSources;

  /// No description provided for @trackedNightHowWeMeasure.
  ///
  /// In en, this message translates to:
  /// **'How we measure'**
  String get trackedNightHowWeMeasure;

  /// No description provided for @trackedNightInterruptedBanner.
  ///
  /// In en, this message translates to:
  /// **'GoodNight stopped at {time}, so the rest of the night was not measured. This is what it caught.'**
  String trackedNightInterruptedBanner(String time);

  /// No description provided for @trackedNightNoMovementTitle.
  ///
  /// In en, this message translates to:
  /// **'No movement felt'**
  String get trackedNightNoMovementTitle;

  /// No description provided for @trackedNightNoMovementMessage.
  ///
  /// In en, this message translates to:
  /// **'Tonight, put the phone on the mattress by your pillow, face down.'**
  String get trackedNightNoMovementMessage;

  /// Sleep stages: awake, light, deep, REM.
  ///
  /// In en, this message translates to:
  /// **'Stages'**
  String get trackedNightStages;

  /// The part of a partial night that was measured: two clock times.
  ///
  /// In en, this message translates to:
  /// **'{start} – {end} measured'**
  String trackedNightMeasuredSpan(String start, String end);

  /// How long the night lasted from bed to wake.
  ///
  /// In en, this message translates to:
  /// **'{duration} in bed'**
  String trackedNightInBed(String duration);

  /// No description provided for @trackedNightFeltAwful.
  ///
  /// In en, this message translates to:
  /// **'You felt awful'**
  String get trackedNightFeltAwful;

  /// No description provided for @trackedNightFeltPoor.
  ///
  /// In en, this message translates to:
  /// **'You felt poor'**
  String get trackedNightFeltPoor;

  /// No description provided for @trackedNightFeltOkay.
  ///
  /// In en, this message translates to:
  /// **'You felt okay'**
  String get trackedNightFeltOkay;

  /// No description provided for @trackedNightFeltGood.
  ///
  /// In en, this message translates to:
  /// **'You felt good'**
  String get trackedNightFeltGood;

  /// No description provided for @trackedNightFeltGreat.
  ///
  /// In en, this message translates to:
  /// **'You felt great'**
  String get trackedNightFeltGreat;

  /// No description provided for @trackedNightDeleteNight.
  ///
  /// In en, this message translates to:
  /// **'Delete night'**
  String get trackedNightDeleteNight;

  /// Time asleep in a partial night, with when it stopped.
  ///
  /// In en, this message translates to:
  /// **'Asleep until {time}'**
  String trackedNightAsleepUntil(String time);

  /// No description provided for @trackedNightTimeAsleep.
  ///
  /// In en, this message translates to:
  /// **'Time asleep'**
  String get trackedNightTimeAsleep;

  /// No description provided for @trackedNightFellAsleepIn.
  ///
  /// In en, this message translates to:
  /// **'Fell asleep in'**
  String get trackedNightFellAsleepIn;

  /// In place of how long falling asleep took, when the watch did not record bed time.
  ///
  /// In en, this message translates to:
  /// **'Not recorded'**
  String get trackedNightNotRecorded;

  /// In place of how long falling asleep took, when the sleeper never fell asleep.
  ///
  /// In en, this message translates to:
  /// **'Never settled'**
  String get trackedNightNeverSettled;

  /// Sleep efficiency: the share of the time in bed spent asleep.
  ///
  /// In en, this message translates to:
  /// **'Efficiency'**
  String get trackedNightEfficiency;

  /// No description provided for @trackedNightEfficiencyValue.
  ///
  /// In en, this message translates to:
  /// **'{percent} %'**
  String trackedNightEfficiencyValue(int percent);

  /// How many times the sleeper woke up in the night.
  ///
  /// In en, this message translates to:
  /// **'Woke up'**
  String get trackedNightWokeUp;

  /// How many times the sleeper woke up.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 time} other{{count} times}}'**
  String trackedNightAwakenings(int count);

  /// No description provided for @trackedNightLowestHeartRate.
  ///
  /// In en, this message translates to:
  /// **'Lowest heart rate'**
  String get trackedNightLowestHeartRate;

  /// Beats per minute.
  ///
  /// In en, this message translates to:
  /// **'{rate} bpm'**
  String trackedNightHeartRateValue(int rate);

  /// No description provided for @trackedNightHeartRateVariability.
  ///
  /// In en, this message translates to:
  /// **'Heart rate variability'**
  String get trackedNightHeartRateVariability;

  /// No description provided for @trackedNightHrvValue.
  ///
  /// In en, this message translates to:
  /// **'{milliseconds} ms'**
  String trackedNightHrvValue(int milliseconds);

  /// No description provided for @trackedNightHowWeMeasureMessage.
  ///
  /// In en, this message translates to:
  /// **'Phone stages are estimates.'**
  String get trackedNightHowWeMeasureMessage;

  /// No description provided for @trackedNightGotIt.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get trackedNightGotIt;

  /// No description provided for @trackedNightMovementTitle.
  ///
  /// In en, this message translates to:
  /// **'Movement'**
  String get trackedNightMovementTitle;

  /// No description provided for @trackedNightMovementBody.
  ///
  /// In en, this message translates to:
  /// **'On the mattress the phone feels you turn. Long still stretches count as light or deep sleep.'**
  String get trackedNightMovementBody;

  /// No description provided for @trackedNightSoundTitle.
  ///
  /// In en, this message translates to:
  /// **'Sound'**
  String get trackedNightSoundTitle;

  /// No description provided for @trackedNightSoundBody.
  ///
  /// In en, this message translates to:
  /// **'The microphone hears how loud the room is.'**
  String get trackedNightSoundBody;

  /// No description provided for @trackedNightEstimateTitle.
  ///
  /// In en, this message translates to:
  /// **'An estimate, not a diagnosis'**
  String get trackedNightEstimateTitle;

  /// No description provided for @trackedNightEstimateBody.
  ///
  /// In en, this message translates to:
  /// **'A phone cannot see REM sleep. A watch with a heart rate sensor measures more closely.'**
  String get trackedNightEstimateBody;

  /// watch is the device that measured the night (Apple Watch); store is the phone's health app.
  ///
  /// In en, this message translates to:
  /// **'{watch} measured this night. GoodNight read it from {store}.'**
  String trackedNightSourcesMessage(String watch, String store);

  /// No description provided for @trackedNightSourcesStages.
  ///
  /// In en, this message translates to:
  /// **'From {watch}, which measures with your heart rate.'**
  String trackedNightSourcesStages(String watch);

  /// No description provided for @trackedNightSourcesTimesOnly.
  ///
  /// In en, this message translates to:
  /// **'{watch} gave the times of your sleep, no stages.'**
  String trackedNightSourcesTimesOnly(String watch);

  /// No description provided for @trackedNightSourcesHeartRateTitle.
  ///
  /// In en, this message translates to:
  /// **'Heart rate'**
  String get trackedNightSourcesHeartRateTitle;

  /// No description provided for @trackedNightSourcesHeartRate.
  ///
  /// In en, this message translates to:
  /// **'From {watch}, read from {store}.'**
  String trackedNightSourcesHeartRate(String watch, String store);

  /// No description provided for @trackedNightSourcesSoundsTitle.
  ///
  /// In en, this message translates to:
  /// **'Sounds'**
  String get trackedNightSourcesSoundsTitle;

  /// No description provided for @trackedNightSourcesSoundsPhone.
  ///
  /// In en, this message translates to:
  /// **'From the phone on your bed.'**
  String get trackedNightSourcesSoundsPhone;

  /// No description provided for @trackedNightSourcesSoundsNone.
  ///
  /// In en, this message translates to:
  /// **'Start the night on Tonight with the phone on the bed to hear snoring and talking.'**
  String get trackedNightSourcesSoundsNone;

  /// Where a night came from and what it holds: the phone, which felt too little for stages.
  ///
  /// In en, this message translates to:
  /// **'Phone · times only, no stages'**
  String get trackedNightSourcePhoneLowSignal;

  /// No description provided for @trackedNightSourcePhoneTimes.
  ///
  /// In en, this message translates to:
  /// **'Phone · times only'**
  String get trackedNightSourcePhoneTimes;

  /// No description provided for @trackedNightSourcePhoneStages.
  ///
  /// In en, this message translates to:
  /// **'Phone · stages estimated'**
  String get trackedNightSourcePhoneStages;

  /// A night the sleeper added by hand.
  ///
  /// In en, this message translates to:
  /// **'Manual · times only'**
  String get trackedNightSourceManual;

  /// A night from the phone's health app (Apple Health, Health Connect) without stages.
  ///
  /// In en, this message translates to:
  /// **'{store} · times only'**
  String trackedNightSourceHealthTimes(String store);

  /// A night a watch measured, read from the phone's health app: Apple Watch · via Apple Health.
  ///
  /// In en, this message translates to:
  /// **'{watch} · via {store}'**
  String trackedNightSourceWatch(String watch, String store);

  /// No description provided for @trackedNightSourceWatchTimes.
  ///
  /// In en, this message translates to:
  /// **'{watch} · via {store} · times only'**
  String trackedNightSourceWatchTimes(String watch, String store);

  /// A night named for the evening it began: Friday night.
  ///
  /// In en, this message translates to:
  /// **'{weekday} night'**
  String trackedNightTitle(String weekday);

  /// A night older than a week, named for the evening it began: Tuesday 24 Nov.
  ///
  /// In en, this message translates to:
  /// **'{weekday} {date}'**
  String trackedNightOlderTitle(String weekday, String date);

  /// In the score ring: the night's score is partial.
  ///
  /// In en, this message translates to:
  /// **'Partial'**
  String get trackedNightScorePartial;

  /// The word for a sleep score under 60.
  ///
  /// In en, this message translates to:
  /// **'Poor'**
  String get trackedNightScorePoor;

  /// No description provided for @trackedNightScoreFair.
  ///
  /// In en, this message translates to:
  /// **'Fair'**
  String get trackedNightScoreFair;

  /// No description provided for @trackedNightScoreGood.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get trackedNightScoreGood;

  /// No description provided for @trackedNightScoreGreat.
  ///
  /// In en, this message translates to:
  /// **'Great'**
  String get trackedNightScoreGreat;

  /// In place of the score: the night was too short to score.
  ///
  /// In en, this message translates to:
  /// **'Too short'**
  String get trackedNightScoreTooShort;

  /// No description provided for @trackedNightMicrophoneDenied.
  ///
  /// In en, this message translates to:
  /// **'Turn on the microphone in Settings to measure the night.'**
  String get trackedNightMicrophoneDenied;

  /// No description provided for @trackedNightAlarmUnsupported.
  ///
  /// In en, this message translates to:
  /// **'This phone cannot set the alarm. Turn it off tonight.'**
  String get trackedNightAlarmUnsupported;

  /// No description provided for @trackedNightStartFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not start the night. Try again.'**
  String get trackedNightStartFailed;

  /// No description provided for @trackedNightNotificationsOffTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications are off'**
  String get trackedNightNotificationsOffTitle;

  /// No description provided for @trackedNightNotificationsOffMessage.
  ///
  /// In en, this message translates to:
  /// **'The alarm still rings, but your locked phone will show no Snooze or Stop. Turn them on to stop it from the lock screen.'**
  String get trackedNightNotificationsOffMessage;

  /// Turns notifications on.
  ///
  /// In en, this message translates to:
  /// **'Turn on'**
  String get trackedNightTurnOn;

  /// Starts the night with notifications off.
  ///
  /// In en, this message translates to:
  /// **'Start anyway'**
  String get trackedNightStartAnyway;

  /// No description provided for @trackedNightSetupTitle.
  ///
  /// In en, this message translates to:
  /// **'Before you sleep'**
  String get trackedNightSetupTitle;

  /// No description provided for @trackedNightPlacementTitle.
  ///
  /// In en, this message translates to:
  /// **'Phone on the mattress'**
  String get trackedNightPlacementTitle;

  /// No description provided for @trackedNightPlacementMessage.
  ///
  /// In en, this message translates to:
  /// **'By your pillow, face down. It feels you move and hears the room.'**
  String get trackedNightPlacementMessage;

  /// No description provided for @trackedNightCharging.
  ///
  /// In en, this message translates to:
  /// **'Charging. You are set for the night.'**
  String get trackedNightCharging;

  /// No description provided for @trackedNightPlugInTitle.
  ///
  /// In en, this message translates to:
  /// **'Plug in the charger'**
  String get trackedNightPlugInTitle;

  /// No description provided for @trackedNightPlugInMessage.
  ///
  /// In en, this message translates to:
  /// **'Measuring all night uses a lot of battery.'**
  String get trackedNightPlugInMessage;

  /// Starts measuring the night.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get trackedNightStart;

  /// Title of the question asked when a night is ended after only a few minutes.
  ///
  /// In en, this message translates to:
  /// **'A short one'**
  String get trackedNightShortTitle;

  /// No description provided for @trackedNightShortMessage.
  ///
  /// In en, this message translates to:
  /// **'{minutes, plural, =1{1 minute is too short to measure a night. Discard it?} other{{minutes} minutes is too short to measure a night. Discard it?}}'**
  String trackedNightShortMessage(int minutes);

  /// No description provided for @trackedNightDiscard.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get trackedNightDiscard;

  /// No description provided for @trackedNightKeepIt.
  ///
  /// In en, this message translates to:
  /// **'Keep it'**
  String get trackedNightKeepIt;

  /// No description provided for @trackedNightDiscardFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not discard the night.'**
  String get trackedNightDiscardFailed;

  /// No description provided for @trackedNightNoAlarm.
  ///
  /// In en, this message translates to:
  /// **'No alarm'**
  String get trackedNightNoAlarm;

  /// When smart wake may start ringing.
  ///
  /// In en, this message translates to:
  /// **'Smart from {time}'**
  String trackedNightSmartFrom(String time);

  /// When a snoozed alarm rings again.
  ///
  /// In en, this message translates to:
  /// **'Rings again at {time}'**
  String trackedNightRingsAgainAt(String time);

  /// The alarm's set time and when it rang.
  ///
  /// In en, this message translates to:
  /// **'Wake up by {wake} · rang at {rang}'**
  String trackedNightWakeUpByRangAt(String wake, String rang);

  /// When the alarm rang, alone on a line.
  ///
  /// In en, this message translates to:
  /// **'rang at {time}'**
  String trackedNightRangAt(String time);

  /// No description provided for @trackedNightSnoozed.
  ///
  /// In en, this message translates to:
  /// **'Snoozed'**
  String get trackedNightSnoozed;

  /// Snoozes the ringing alarm for a duration: Snooze 9 min.
  ///
  /// In en, this message translates to:
  /// **'Snooze {duration}'**
  String trackedNightSnooze(String duration);

  /// No description provided for @trackedNightNoSnoozesLeft.
  ///
  /// In en, this message translates to:
  /// **'No snoozes left'**
  String get trackedNightNoSnoozesLeft;

  /// A button held down to stop the ringing alarm.
  ///
  /// In en, this message translates to:
  /// **'Hold to stop'**
  String get trackedNightHoldToStop;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
