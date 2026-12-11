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
