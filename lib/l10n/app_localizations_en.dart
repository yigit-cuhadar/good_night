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
  String get languageTitle => 'Language';

  @override
  String get languagePhone => 'Phone\'s language';

  @override
  String languagePhoneNow(String language) {
    return 'Phone\'s language ($language)';
  }

  @override
  String get languageSaveFailed => 'Could not save the language.';
}
