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
