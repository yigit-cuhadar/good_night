import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_ca.dart';
import 'app_localizations_cs.dart';
import 'app_localizations_da.dart';
import 'app_localizations_de.dart';
import 'app_localizations_el.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fi.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_he.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_hr.dart';
import 'app_localizations_hu.dart';
import 'app_localizations_id.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_ms.dart';
import 'app_localizations_nb.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ro.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_sk.dart';
import 'app_localizations_sv.dart';
import 'app_localizations_th.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_uk.dart';
import 'app_localizations_vi.dart';
import 'app_localizations_zh.dart';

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
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ar'),
    Locale('ca'),
    Locale('cs'),
    Locale('da'),
    Locale('de'),
    Locale('el'),
    Locale('es'),
    Locale('fi'),
    Locale('fr'),
    Locale('he'),
    Locale('hi'),
    Locale('hr'),
    Locale('hu'),
    Locale('id'),
    Locale('it'),
    Locale('ja'),
    Locale('ko'),
    Locale('ms'),
    Locale('nb'),
    Locale('nl'),
    Locale('pl'),
    Locale('pt'),
    Locale('ro'),
    Locale('ru'),
    Locale('sk'),
    Locale('sv'),
    Locale('th'),
    Locale('tr'),
    Locale('uk'),
    Locale('vi'),
    Locale('zh'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
    Locale('zh', 'TW'),
  ];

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
  /// **'Usage, crash reports and night results'**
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

  /// No description provided for @accountDeleteAlmostDoneTitle.
  ///
  /// In en, this message translates to:
  /// **'Almost done'**
  String get accountDeleteAlmostDoneTitle;

  /// Under the banner's title Almost done; it starts in lower case as the end of that sentence.
  ///
  /// In en, this message translates to:
  /// **'your data is deleted, but your sign-in is not yet. Try again to finish.'**
  String get accountDeleteAlmostDoneBody;

  /// No description provided for @accountKeepNightsTitle.
  ///
  /// In en, this message translates to:
  /// **'Keep your nights'**
  String get accountKeepNightsTitle;

  /// No description provided for @accountKeepNightsMessage.
  ///
  /// In en, this message translates to:
  /// **'An account keeps your nights if you change phones.'**
  String get accountKeepNightsMessage;

  /// No description provided for @accountDeletedTitle.
  ///
  /// In en, this message translates to:
  /// **'Account deleted'**
  String get accountDeletedTitle;

  /// No description provided for @accountDeletedMessage.
  ///
  /// In en, this message translates to:
  /// **'Your nights are gone from this phone and from our server.'**
  String get accountDeletedMessage;

  /// No description provided for @accountDeletedStartAgain.
  ///
  /// In en, this message translates to:
  /// **'Start again'**
  String get accountDeletedStartAgain;

  /// No description provided for @accountSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get accountSettingsTitle;

  /// No description provided for @accountSettingsAccount.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get accountSettingsAccount;

  /// No description provided for @accountSettingsHelp.
  ///
  /// In en, this message translates to:
  /// **'Help'**
  String get accountSettingsHelp;

  /// No description provided for @accountSettingsHelpFeedback.
  ///
  /// In en, this message translates to:
  /// **'Help and feedback'**
  String get accountSettingsHelpFeedback;

  /// No description provided for @accountSettingsDataPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Data and privacy'**
  String get accountSettingsDataPrivacy;

  /// No description provided for @accountCreate.
  ///
  /// In en, this message translates to:
  /// **'Create an account'**
  String get accountCreate;

  /// No description provided for @accountCreateInfo.
  ///
  /// In en, this message translates to:
  /// **'Keep your nights if you change phones'**
  String get accountCreateInfo;

  /// No description provided for @accountSignIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get accountSignIn;

  /// In place of the email of an account that has none.
  ///
  /// In en, this message translates to:
  /// **'Signed in'**
  String get accountSignedIn;

  /// No description provided for @accountSignOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get accountSignOut;

  /// How the user signed in, beside Apple and Google.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get accountMethodEmail;

  /// No description provided for @accountShareAnalytics.
  ///
  /// In en, this message translates to:
  /// **'Share usage analytics'**
  String get accountShareAnalytics;

  /// Under Share usage analytics in Settings, on iPhone. Values: times, stages, scores, heart rate; where a night came from may be sent.
  ///
  /// In en, this message translates to:
  /// **'Never values from Apple Health, or recordings'**
  String get accountShareAnalyticsInfoAppleHealth;

  /// Under Share usage analytics in Settings, on Android. Values: times, stages, scores, heart rate; where a night came from may be sent.
  ///
  /// In en, this message translates to:
  /// **'Never values from Health Connect, or recordings'**
  String get accountShareAnalyticsInfoHealthConnect;

  /// The ringing alarm's notification.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get alarmNotificationTitle;

  /// No description provided for @alarmNotificationSnooze.
  ///
  /// In en, this message translates to:
  /// **'Snooze'**
  String get alarmNotificationSnooze;

  /// No description provided for @alarmNotificationStop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get alarmNotificationStop;

  /// Android's notification channel of the alarm.
  ///
  /// In en, this message translates to:
  /// **'Alarm'**
  String get alarmChannel;

  /// No description provided for @alarmSettingsUnreadable.
  ///
  /// In en, this message translates to:
  /// **'Could not read the alarm settings. Showing the defaults.'**
  String get alarmSettingsUnreadable;

  /// No description provided for @alarmSettingsNotSaved.
  ///
  /// In en, this message translates to:
  /// **'Could not save the alarm settings.'**
  String get alarmSettingsNotSaved;

  /// No description provided for @alarmSection.
  ///
  /// In en, this message translates to:
  /// **'Alarm'**
  String get alarmSection;

  /// No description provided for @alarmNotificationsOffLead.
  ///
  /// In en, this message translates to:
  /// **'Notifications are off:'**
  String get alarmNotificationsOffLead;

  /// Snooze and Stop are the alarm's buttons.
  ///
  /// In en, this message translates to:
  /// **'Snooze and Stop only in the app.'**
  String get alarmNotificationsOffMessage;

  /// No description provided for @alarmTurnOn.
  ///
  /// In en, this message translates to:
  /// **'Turn on'**
  String get alarmTurnOn;

  /// How long before the wake time the alarm may ring, in light sleep.
  ///
  /// In en, this message translates to:
  /// **'Smart window'**
  String get alarmSmartWindow;

  /// No description provided for @alarmSmartWindowOff.
  ///
  /// In en, this message translates to:
  /// **'Rings at your wake time'**
  String get alarmSmartWindowOff;

  /// Night setup is the screen before a night.
  ///
  /// In en, this message translates to:
  /// **'Where Night setup starts'**
  String get alarmSmartWindowOn;

  /// No description provided for @alarmSmartWindowMessage.
  ///
  /// In en, this message translates to:
  /// **'Night setup starts here each night.'**
  String get alarmSmartWindowMessage;

  /// No description provided for @alarmSnooze.
  ///
  /// In en, this message translates to:
  /// **'Snooze'**
  String get alarmSnooze;

  /// No description provided for @alarmSnoozeMessage.
  ///
  /// In en, this message translates to:
  /// **'How long until it rings again.'**
  String get alarmSnoozeMessage;

  /// No description provided for @alarmSnoozeLimit.
  ///
  /// In en, this message translates to:
  /// **'Snooze limit'**
  String get alarmSnoozeLimit;

  /// No description provided for @alarmSnoozeLimitMessage.
  ///
  /// In en, this message translates to:
  /// **'After the last snooze, the alarm offers only Stop.'**
  String get alarmSnoozeLimitMessage;

  /// No smart window.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get alarmOff;

  /// No description provided for @alarmNoLimit.
  ///
  /// In en, this message translates to:
  /// **'No limit'**
  String get alarmNoLimit;

  /// No description provided for @alarmSnoozes.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 snooze} other{{count} snoozes}}'**
  String alarmSnoozes(int count);

  /// Android's notification channel of the announcements sent from GoodNight.
  ///
  /// In en, this message translates to:
  /// **'News from GoodNight'**
  String get announcementsChannelName;

  /// No description provided for @announcementsChannelDescription.
  ///
  /// In en, this message translates to:
  /// **'New sounds, features and tips.'**
  String get announcementsChannelDescription;

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'GoodNight'**
  String get appTitle;

  /// No description provided for @appStartFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'Could not start'**
  String get appStartFailedTitle;

  /// No description provided for @appStartFailedMessage.
  ///
  /// In en, this message translates to:
  /// **'Check your connection and try again.'**
  String get appStartFailedMessage;

  /// No description provided for @appTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get appTryAgain;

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

  /// No description provided for @authSignInWithApple.
  ///
  /// In en, this message translates to:
  /// **'Sign in with Apple'**
  String get authSignInWithApple;

  /// An example email address in the empty field.
  ///
  /// In en, this message translates to:
  /// **'you@example.com'**
  String get authEmailHint;

  /// No description provided for @authPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'At least 6 characters'**
  String get authPasswordHint;

  /// Between the sign-in buttons and the email form.
  ///
  /// In en, this message translates to:
  /// **'or with email'**
  String get authOrWithEmail;

  /// No description provided for @backupNotYet.
  ///
  /// In en, this message translates to:
  /// **'Not backed up yet'**
  String get backupNotYet;

  /// No description provided for @backupJustNow.
  ///
  /// In en, this message translates to:
  /// **'Backed up · just now'**
  String get backupJustNow;

  /// When the last backup ran.
  ///
  /// In en, this message translates to:
  /// **'{minutes, plural, =1{Backed up · 1 min ago} other{Backed up · {minutes} min ago}}'**
  String backupMinutesAgo(int minutes);

  /// When the last backup ran.
  ///
  /// In en, this message translates to:
  /// **'{hours, plural, =1{Backed up · 1 h ago} other{Backed up · {hours} h ago}}'**
  String backupHoursAgo(int hours);

  /// No description provided for @backupYesterday.
  ///
  /// In en, this message translates to:
  /// **'Backed up · yesterday'**
  String get backupYesterday;

  /// When the last backup ran.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{Backed up · 1 day ago} other{Backed up · {days} days ago}}'**
  String backupDaysAgo(int days);

  /// No description provided for @backupExport.
  ///
  /// In en, this message translates to:
  /// **'Export my nights'**
  String get backupExport;

  /// No description provided for @backupExportInfo.
  ///
  /// In en, this message translates to:
  /// **'Every night\'s summary, as CSV and JSON'**
  String get backupExportInfo;

  /// No description provided for @backupDeleteAll.
  ///
  /// In en, this message translates to:
  /// **'Delete all nights'**
  String get backupDeleteAll;

  /// No description provided for @backupDeleteAllTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete all nights?'**
  String get backupDeleteAllTitle;

  /// No description provided for @backupDeleteAllMessage.
  ///
  /// In en, this message translates to:
  /// **'Every night, clip and log goes, on this phone and on our server. Your account and settings stay.'**
  String get backupDeleteAllMessage;

  /// No description provided for @backupDeleteAllFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t delete all nights. Try again.'**
  String get backupDeleteAllFailed;

  /// No description provided for @backupExportFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t export your nights. Try again.'**
  String get backupExportFailed;

  /// No description provided for @backupDeletedAll.
  ///
  /// In en, this message translates to:
  /// **'All nights deleted'**
  String get backupDeletedAll;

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

  /// No description provided for @coreStageAwake.
  ///
  /// In en, this message translates to:
  /// **'Awake'**
  String get coreStageAwake;

  /// No description provided for @coreStageRem.
  ///
  /// In en, this message translates to:
  /// **'REM'**
  String get coreStageRem;

  /// No description provided for @coreStageLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get coreStageLight;

  /// No description provided for @coreStageDeep.
  ///
  /// In en, this message translates to:
  /// **'Deep'**
  String get coreStageDeep;

  /// A sleep stage and its time: Deep 1 h 20 min.
  ///
  /// In en, this message translates to:
  /// **'{stage} {duration}'**
  String coreStageDuration(String stage, String duration);

  /// Read aloud for the stage chart; summary lists each stage and its time.
  ///
  /// In en, this message translates to:
  /// **'Sleep stages: {summary}'**
  String coreStagesLabel(String summary);

  /// Read aloud: a stage, its share and its time on an average night: Deep 18 %, 1 h 20 min.
  ///
  /// In en, this message translates to:
  /// **'{stage} {percent}, {duration}'**
  String coreStageShare(String stage, String percent, String duration);

  /// A share: 18 %.
  ///
  /// In en, this message translates to:
  /// **'{percent} %'**
  String coreSharePercent(int percent);

  /// A level or progress: 60%.
  ///
  /// In en, this message translates to:
  /// **'{percent}%'**
  String corePercent(int percent);

  /// No description provided for @coreSoundSnoring.
  ///
  /// In en, this message translates to:
  /// **'Snoring'**
  String get coreSoundSnoring;

  /// No description provided for @coreSoundCough.
  ///
  /// In en, this message translates to:
  /// **'Cough'**
  String get coreSoundCough;

  /// No description provided for @coreSoundTalking.
  ///
  /// In en, this message translates to:
  /// **'Talking'**
  String get coreSoundTalking;

  /// No description provided for @coreSoundNoise.
  ///
  /// In en, this message translates to:
  /// **'Noise'**
  String get coreSoundNoise;

  /// Read aloud for a sound kind heard tonight.
  ///
  /// In en, this message translates to:
  /// **'{sound}, heard'**
  String coreSoundHeard(String sound);

  /// Over the bedtime.
  ///
  /// In en, this message translates to:
  /// **'Bed'**
  String get coreBed;

  /// Over the wake time.
  ///
  /// In en, this message translates to:
  /// **'Wake'**
  String get coreWake;

  /// Read aloud: Bed 23:30.
  ///
  /// In en, this message translates to:
  /// **'{name} {time}'**
  String coreNightTime(String name, String time);

  /// Read aloud: Wake 07:00, Smart, from 06:30.
  ///
  /// In en, this message translates to:
  /// **'{name} {time}, {note}'**
  String coreNightTimeNote(String name, String time, String note);

  /// No description provided for @coreHoldLabel.
  ///
  /// In en, this message translates to:
  /// **'Hold to end night'**
  String get coreHoldLabel;

  /// No description provided for @coreHoldHint.
  ///
  /// In en, this message translates to:
  /// **'Hold to end'**
  String get coreHoldHint;

  /// No description provided for @coreHoldDone.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get coreHoldDone;

  /// No description provided for @coreHoldKeep.
  ///
  /// In en, this message translates to:
  /// **'Keep holding…'**
  String get coreHoldKeep;

  /// No description provided for @coreClipDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get coreClipDelete;

  /// Read aloud: Played 0:12 of 0:40.
  ///
  /// In en, this message translates to:
  /// **'Played {position} of {length}'**
  String coreClipPlayed(String position, String length);

  /// No description provided for @coreClipPrevious.
  ///
  /// In en, this message translates to:
  /// **'Previous clip'**
  String get coreClipPrevious;

  /// No description provided for @coreClipNext.
  ///
  /// In en, this message translates to:
  /// **'Next clip'**
  String get coreClipNext;

  /// No description provided for @corePause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get corePause;

  /// No description provided for @corePlay.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get corePlay;

  /// No description provided for @coreClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get coreClose;

  /// No description provided for @coreBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get coreBack;

  /// No description provided for @coreSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get coreSettings;

  /// No description provided for @coreTurnOn.
  ///
  /// In en, this message translates to:
  /// **'Turn on'**
  String get coreTurnOn;

  /// No description provided for @corePlacementLabel.
  ///
  /// In en, this message translates to:
  /// **'The phone on the mattress by the pillow, face down'**
  String get corePlacementLabel;

  /// No description provided for @coreTabTonight.
  ///
  /// In en, this message translates to:
  /// **'Tonight'**
  String get coreTabTonight;

  /// No description provided for @coreTabJournal.
  ///
  /// In en, this message translates to:
  /// **'Journal'**
  String get coreTabJournal;

  /// No description provided for @coreTabInsights.
  ///
  /// In en, this message translates to:
  /// **'Insights'**
  String get coreTabInsights;

  /// No description provided for @coreTabSounds.
  ///
  /// In en, this message translates to:
  /// **'Sounds'**
  String get coreTabSounds;

  /// No description provided for @coreScoreNone.
  ///
  /// In en, this message translates to:
  /// **'No score.'**
  String get coreScoreNone;

  /// Read aloud; reason says why the night has no score.
  ///
  /// In en, this message translates to:
  /// **'No score. {reason}'**
  String coreScoreNoneReason(String reason);

  /// Read aloud: Score 82.
  ///
  /// In en, this message translates to:
  /// **'Score {score}'**
  String coreScore(int score);

  /// Read aloud: Score 82, Good.
  ///
  /// In en, this message translates to:
  /// **'Score {score}, {word}'**
  String coreScoreWord(int score, String word);

  /// No description provided for @coreSounds.
  ///
  /// In en, this message translates to:
  /// **'Sounds'**
  String get coreSounds;

  /// No description provided for @coreSoundsNone.
  ///
  /// In en, this message translates to:
  /// **'Sounds: none'**
  String get coreSoundsNone;

  /// Read aloud for the sounds lane.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Sounds: 1 through the night} other{Sounds: {count} through the night}}'**
  String coreSoundsCount(int count);

  /// No description provided for @corePlayMusic.
  ///
  /// In en, this message translates to:
  /// **'Play music'**
  String get corePlayMusic;

  /// No description provided for @coreMuteMusic.
  ///
  /// In en, this message translates to:
  /// **'Mute music'**
  String get coreMuteMusic;

  /// Read aloud: steps done of all steps.
  ///
  /// In en, this message translates to:
  /// **'{done} of {steps}'**
  String coreProgressSteps(int done, int steps);

  /// No description provided for @coreMetricNoValue.
  ///
  /// In en, this message translates to:
  /// **'no value'**
  String get coreMetricNoValue;

  /// No description provided for @coreMetricBetter.
  ///
  /// In en, this message translates to:
  /// **'better'**
  String get coreMetricBetter;

  /// No description provided for @coreMetricWorse.
  ///
  /// In en, this message translates to:
  /// **'worse'**
  String get coreMetricWorse;

  /// No description provided for @coreHours.
  ///
  /// In en, this message translates to:
  /// **'Hours'**
  String get coreHours;

  /// No description provided for @coreMinutes.
  ///
  /// In en, this message translates to:
  /// **'Minutes'**
  String get coreMinutes;

  /// Beside the hours wheel.
  ///
  /// In en, this message translates to:
  /// **'h'**
  String get coreHoursUnit;

  /// Beside the minutes wheel.
  ///
  /// In en, this message translates to:
  /// **'min'**
  String get coreMinutesUnit;

  /// No description provided for @coreAmPm.
  ///
  /// In en, this message translates to:
  /// **'AM or PM'**
  String get coreAmPm;

  /// No description provided for @coreMoodAwful.
  ///
  /// In en, this message translates to:
  /// **'Awful'**
  String get coreMoodAwful;

  /// No description provided for @coreMoodPoor.
  ///
  /// In en, this message translates to:
  /// **'Poor'**
  String get coreMoodPoor;

  /// No description provided for @coreMoodOkay.
  ///
  /// In en, this message translates to:
  /// **'Okay'**
  String get coreMoodOkay;

  /// No description provided for @coreMoodGood.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get coreMoodGood;

  /// No description provided for @coreMoodGreat.
  ///
  /// In en, this message translates to:
  /// **'Great'**
  String get coreMoodGreat;

  /// No description provided for @coreMoodLabel.
  ///
  /// In en, this message translates to:
  /// **'How do you feel'**
  String get coreMoodLabel;

  /// When a night began and ended: 23:30 – 06:40.
  ///
  /// In en, this message translates to:
  /// **'{start} – {end}'**
  String coreTimeRange(String start, String end);

  /// No description provided for @coreDeleteNightTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this night?'**
  String get coreDeleteNightTitle;

  /// day is the night's date (Sat 12 Dec), times when it began and ended.
  ///
  /// In en, this message translates to:
  /// **'{day}, {times}. It cannot be brought back.'**
  String coreDeleteNightMessage(String day, String times);

  /// No description provided for @coreDeleteNight.
  ///
  /// In en, this message translates to:
  /// **'Delete night'**
  String get coreDeleteNight;

  /// No description provided for @coreKeepIt.
  ///
  /// In en, this message translates to:
  /// **'Keep it'**
  String get coreKeepIt;

  /// A label on the chart.
  ///
  /// In en, this message translates to:
  /// **'sunset {time}'**
  String coreSunsetAt(String time);

  /// A label on the chart.
  ///
  /// In en, this message translates to:
  /// **'sunrise {time}'**
  String coreSunriseAt(String time);

  /// A heart rate.
  ///
  /// In en, this message translates to:
  /// **'{bpm} bpm'**
  String coreBpm(int bpm);

  /// No description provided for @coreSunset.
  ///
  /// In en, this message translates to:
  /// **'Sunset'**
  String get coreSunset;

  /// No description provided for @coreSunrise.
  ///
  /// In en, this message translates to:
  /// **'Sunrise'**
  String get coreSunrise;

  /// No description provided for @coreSunsetTime.
  ///
  /// In en, this message translates to:
  /// **'Sunset {time}'**
  String coreSunsetTime(String time);

  /// No description provided for @coreSunriseTime.
  ///
  /// In en, this message translates to:
  /// **'Sunrise {time}'**
  String coreSunriseTime(String time);

  /// Read aloud for the mascot Puff and its mood.
  ///
  /// In en, this message translates to:
  /// **'Puff, idle'**
  String get corePuffIdle;

  /// No description provided for @corePuffSleepy.
  ///
  /// In en, this message translates to:
  /// **'Puff, sleepy'**
  String get corePuffSleepy;

  /// No description provided for @corePuffAsleep.
  ///
  /// In en, this message translates to:
  /// **'Puff, asleep'**
  String get corePuffAsleep;

  /// No description provided for @corePuffWaking.
  ///
  /// In en, this message translates to:
  /// **'Puff, waking'**
  String get corePuffWaking;

  /// No description provided for @corePuffHappy.
  ///
  /// In en, this message translates to:
  /// **'Puff, happy'**
  String get corePuffHappy;

  /// No description provided for @corePuffConcerned.
  ///
  /// In en, this message translates to:
  /// **'Puff, concerned'**
  String get corePuffConcerned;

  /// No description provided for @corePuffCelebrating.
  ///
  /// In en, this message translates to:
  /// **'Puff, celebrating'**
  String get corePuffCelebrating;

  /// No description provided for @coreSleepWaveWaves.
  ///
  /// In en, this message translates to:
  /// **'Sleep comes in waves, about every 90 minutes.'**
  String get coreSleepWaveWaves;

  /// No description provided for @coreSleepWaveLightDeep.
  ///
  /// In en, this message translates to:
  /// **'Light, then deep, then light again.'**
  String get coreSleepWaveLightDeep;

  /// No description provided for @coreSleepWaveHeavy.
  ///
  /// In en, this message translates to:
  /// **'Waking from deep sleep is what feels heavy.'**
  String get coreSleepWaveHeavy;

  /// No description provided for @coreSleepWaveWakeUpBy.
  ///
  /// In en, this message translates to:
  /// **'You wake up by {time}. The night flows on.'**
  String coreSleepWaveWakeUpBy(String time);

  /// No description provided for @coreSleepWaveValley.
  ///
  /// In en, this message translates to:
  /// **'A plain alarm at {time} would land in a deep valley.'**
  String coreSleepWaveValley(String time);

  /// time is when the smart wake window opens.
  ///
  /// In en, this message translates to:
  /// **'From {time} on, it waits for your lightest moment.'**
  String coreSleepWaveWaits(String time);

  /// No description provided for @coreSleepWaveEarly.
  ///
  /// In en, this message translates to:
  /// **'A little early, in light sleep: a better morning, not lost sleep.'**
  String get coreSleepWaveEarly;

  /// No description provided for @coreSleepWaveWhatIf.
  ///
  /// In en, this message translates to:
  /// **'WHAT IF'**
  String get coreSleepWaveWhatIf;

  /// No description provided for @coreSleepWavePlain.
  ///
  /// In en, this message translates to:
  /// **'A plain {time} alarm: groggy'**
  String coreSleepWavePlain(String time);

  /// No description provided for @coreSleepWavePlainAlarm.
  ///
  /// In en, this message translates to:
  /// **'a plain alarm'**
  String get coreSleepWavePlainAlarm;

  /// No description provided for @coreSleepWaveWakeBy.
  ///
  /// In en, this message translates to:
  /// **'Wake up by {time}'**
  String coreSleepWaveWakeBy(String time);

  /// The top of the sleep wave: light sleep.
  ///
  /// In en, this message translates to:
  /// **'light'**
  String get coreSleepWaveLight;

  /// The bottom of the sleep wave: deep sleep.
  ///
  /// In en, this message translates to:
  /// **'deep'**
  String get coreSleepWaveDeep;

  /// The length of one sleep cycle.
  ///
  /// In en, this message translates to:
  /// **'about 90 min'**
  String get coreSleepWaveCycle;

  /// No description provided for @coreTourPhoneRests.
  ///
  /// In en, this message translates to:
  /// **'Your phone rests on the mattress, by your pillow.'**
  String get coreTourPhoneRests;

  /// No description provided for @coreTourFeelsBreathing.
  ///
  /// In en, this message translates to:
  /// **'It feels your even breathing and small movements.'**
  String get coreTourFeelsBreathing;

  /// No description provided for @coreTourBecomeStages.
  ///
  /// In en, this message translates to:
  /// **'They become your sleep stages: light, deep, awake.'**
  String get coreTourBecomeStages;

  /// No description provided for @coreTourMicrophone.
  ///
  /// In en, this message translates to:
  /// **'The microphone hears the night, too.'**
  String get coreTourMicrophone;

  /// No description provided for @coreTourSoundsKinds.
  ///
  /// In en, this message translates to:
  /// **'Snoring, a cough, a few words in your sleep.'**
  String get coreTourSoundsKinds;

  /// No description provided for @coreTourEachLands.
  ///
  /// In en, this message translates to:
  /// **'Each lands on your night, at its time.'**
  String get coreTourEachLands;

  /// No description provided for @coreTourBreathing.
  ///
  /// In en, this message translates to:
  /// **'Breathing, movement'**
  String get coreTourBreathing;

  /// No description provided for @coreTourStages.
  ///
  /// In en, this message translates to:
  /// **'Stages'**
  String get coreTourStages;

  /// No description provided for @coreTapToSkip.
  ///
  /// In en, this message translates to:
  /// **'Tap to skip'**
  String get coreTapToSkip;

  /// The title of the example night the tour shows.
  ///
  /// In en, this message translates to:
  /// **'Friday night'**
  String get coreTourNightTitle;

  /// The example night's score word.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get coreTourScoreWord;

  /// No description provided for @coreTourSource.
  ///
  /// In en, this message translates to:
  /// **'Phone · stages estimated'**
  String get coreTourSource;

  /// No description provided for @coreTourHowWeMeasure.
  ///
  /// In en, this message translates to:
  /// **'How we measure'**
  String get coreTourHowWeMeasure;

  /// No description provided for @coreTourInBed.
  ///
  /// In en, this message translates to:
  /// **'{duration} in bed'**
  String coreTourInBed(String duration);

  /// No description provided for @coreClips.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 clip} other{{count} clips}}'**
  String coreClips(int count);

  /// No description provided for @coreTourTimeAsleep.
  ///
  /// In en, this message translates to:
  /// **'Time asleep'**
  String get coreTourTimeAsleep;

  /// No description provided for @coreTourFellAsleepIn.
  ///
  /// In en, this message translates to:
  /// **'Fell asleep in'**
  String get coreTourFellAsleepIn;

  /// No description provided for @coreTourEfficiency.
  ///
  /// In en, this message translates to:
  /// **'Efficiency'**
  String get coreTourEfficiency;

  /// No description provided for @coreTourWokeUp.
  ///
  /// In en, this message translates to:
  /// **'Woke up'**
  String get coreTourWokeUp;

  /// How many times: woke up 2 times.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 time} other{{count} times}}'**
  String coreTimes(int count);

  /// No description provided for @coreSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get coreSkip;

  /// No description provided for @coreAllSounds.
  ///
  /// In en, this message translates to:
  /// **'All sounds'**
  String get coreAllSounds;

  /// What tapping a sound in the mix does.
  ///
  /// In en, this message translates to:
  /// **'Close its level'**
  String get coreOrbCloseLevel;

  /// What tapping a sound in the mix does.
  ///
  /// In en, this message translates to:
  /// **'Set its level'**
  String get coreOrbSetLevel;

  /// Read aloud for a sound.
  ///
  /// In en, this message translates to:
  /// **'{name}, downloading'**
  String coreOrbDownloading(String name);

  /// Read aloud for a sound.
  ///
  /// In en, this message translates to:
  /// **'{name}, in your mix'**
  String coreOrbInMix(String name);

  /// Read aloud for a sound.
  ///
  /// In en, this message translates to:
  /// **'{name}, not in your mix'**
  String coreOrbNotInMix(String name);

  /// Read aloud for a sound's volume slider.
  ///
  /// In en, this message translates to:
  /// **'{name} volume'**
  String coreOrbVolume(String name);

  /// How often a sound plays.
  ///
  /// In en, this message translates to:
  /// **'How often'**
  String get coreHowOften;

  /// Read aloud for a choice of how often a sound plays.
  ///
  /// In en, this message translates to:
  /// **'How often, {n} of {count}'**
  String coreHowOftenOf(int n, int count);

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

  /// An example email address in the empty field.
  ///
  /// In en, this message translates to:
  /// **'you@example.com'**
  String get feedbackEmailHint;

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

  /// No description provided for @gateUpdateRequiredTitle.
  ///
  /// In en, this message translates to:
  /// **'Time to update'**
  String get gateUpdateRequiredTitle;

  /// No description provided for @gateUpdateRequiredMessage.
  ///
  /// In en, this message translates to:
  /// **'This version of GoodNight is no longer supported. Update to keep tracking your nights.'**
  String get gateUpdateRequiredMessage;

  /// Opens the app's page in the store.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get gateUpdate;

  /// No description provided for @gateMaintenanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Down for maintenance'**
  String get gateMaintenanceTitle;

  /// Shown when the server sends no maintenance message of its own.
  ///
  /// In en, this message translates to:
  /// **'We\'re making some improvements. Try again in a little while.'**
  String get gateMaintenanceMessage;

  /// No description provided for @gateTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get gateTryAgain;

  /// The Try again button while it checks whether maintenance is over.
  ///
  /// In en, this message translates to:
  /// **'Checking'**
  String get gateChecking;

  /// No description provided for @gateUpdateAvailableTitle.
  ///
  /// In en, this message translates to:
  /// **'A new version is ready'**
  String get gateUpdateAvailableTitle;

  /// No description provided for @gateUpdateAvailableMessage.
  ///
  /// In en, this message translates to:
  /// **'Update GoodNight for the latest fixes and improvements.'**
  String get gateUpdateAvailableMessage;

  /// Dismisses the offer of an update.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get gateLater;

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

  /// A period within one month: 1 – 7 Dec. firstDay is the first day's number, last the last day as a short date. Used only where a short date writes the day before the month; elsewhere insightsPeriod is.
  ///
  /// In en, this message translates to:
  /// **'{firstDay} – {last}'**
  String insightsPeriodSameMonth(int firstDay, String last);

  /// A period across months: 8 Nov – 7 Dec, each a short date. Where a short date writes the month before the day, also a period within one month, last then the day alone: dec. 14. – 20.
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

  /// Under the wheel while its time is not offered: two clock times.
  ///
  /// In en, this message translates to:
  /// **'The wake time must be between {earliest} and {latest}.'**
  String nightWakeOutOfRange(String earliest, String latest);

  /// Under the wheel while its goal is too long. longest: a duration, 12 h.
  ///
  /// In en, this message translates to:
  /// **'The sleep goal can be at most {longest}.'**
  String nightGoalTooLong(String longest);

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

  /// The night's Live Activity: the alarm's set time.
  ///
  /// In en, this message translates to:
  /// **'Wake up by {time}'**
  String nightActivityWakeUpBy(String time);

  /// The night's Live Activity: when smart wake may start ringing.
  ///
  /// In en, this message translates to:
  /// **'Smart from {time}'**
  String nightActivitySmartFrom(String time);

  /// The night's Live Activity while the alarm is snoozed.
  ///
  /// In en, this message translates to:
  /// **'Snoozed'**
  String get nightActivitySnoozed;

  /// The night's Live Activity: when the snoozed alarm rings again.
  ///
  /// In en, this message translates to:
  /// **'Rings again at {time}'**
  String nightActivityRingsAgainAt(String time);

  /// The night's Live Activity while the alarm rings, and after the alarm time.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get nightActivityGoodMorning;

  /// The night's Live Activity while the alarm rings: its set time and when it rang.
  ///
  /// In en, this message translates to:
  /// **'Wake up by {wake} · rang at {rang}'**
  String nightActivityWakeUpByRangAt(String wake, String rang);

  /// The night's Live Activity after the alarm time: a tap opens the app.
  ///
  /// In en, this message translates to:
  /// **'Tap to end your night'**
  String get nightActivityTapToEnd;

  /// The night's Live Activity: a button that snoozes the ringing alarm for a duration, such as Snooze 5 min.
  ///
  /// In en, this message translates to:
  /// **'Snooze {duration}'**
  String nightActivitySnooze(String duration);

  /// The night's Live Activity: a button that stops the ringing alarm.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get nightActivityStop;

  /// No description provided for @onboardingContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get onboardingContinue;

  /// No description provided for @onboardingNotNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get onboardingNotNow;

  /// No description provided for @onboardingTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get onboardingTryAgain;

  /// No description provided for @onboardingSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get onboardingSave;

  /// No description provided for @onboardingBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get onboardingBack;

  /// No description provided for @onboardingHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'I already have an account'**
  String get onboardingHaveAccount;

  /// Under a permission button: the phone's system (iOS, Android) shows its own ask next.
  ///
  /// In en, this message translates to:
  /// **'{system} asks next.'**
  String onboardingSystemAsksNext(String system);

  /// The name of Apple Health, the iPhone app the nights are read from.
  ///
  /// In en, this message translates to:
  /// **'Apple Health'**
  String get onboardingStoreAppleHealth;

  /// The iPhone's Health app, as its name reads on the phone.
  ///
  /// In en, this message translates to:
  /// **'Health'**
  String get onboardingStoreHealthApp;

  /// Android's Health Connect, as its name reads on the phone.
  ///
  /// In en, this message translates to:
  /// **'Health Connect'**
  String get onboardingStoreHealthConnect;

  /// No description provided for @onboardingFinishSignInFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not finish signing in.'**
  String get onboardingFinishSignInFailed;

  /// No description provided for @onboardingWelcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Sleep, gently measured'**
  String get onboardingWelcomeTitle;

  /// Puff is the app's mascot.
  ///
  /// In en, this message translates to:
  /// **'Puff will learn your nights with you. A few questions, and you start tonight.'**
  String get onboardingWelcomeBody;

  /// No description provided for @onboardingWelcomeStart.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get onboardingWelcomeStart;

  /// No description provided for @onboardingReasonsTitle.
  ///
  /// In en, this message translates to:
  /// **'What brings you here?'**
  String get onboardingReasonsTitle;

  /// No description provided for @onboardingReasonsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pick all that fit. Your plan is shaped around them.'**
  String get onboardingReasonsSubtitle;

  /// No description provided for @onboardingReasonFallingAsleep.
  ///
  /// In en, this message translates to:
  /// **'Falling asleep'**
  String get onboardingReasonFallingAsleep;

  /// No description provided for @onboardingReasonSleepingThrough.
  ///
  /// In en, this message translates to:
  /// **'Sleeping through the night'**
  String get onboardingReasonSleepingThrough;

  /// No description provided for @onboardingReasonWakingRested.
  ///
  /// In en, this message translates to:
  /// **'Waking up rested'**
  String get onboardingReasonWakingRested;

  /// No description provided for @onboardingReasonUnderstandingSleep.
  ///
  /// In en, this message translates to:
  /// **'Understanding my sleep'**
  String get onboardingReasonUnderstandingSleep;

  /// No description provided for @onboardingReasonSnoring.
  ///
  /// In en, this message translates to:
  /// **'Snoring'**
  String get onboardingReasonSnoring;

  /// No description provided for @onboardingFactorsTitle.
  ///
  /// In en, this message translates to:
  /// **'What affects your sleep?'**
  String get onboardingFactorsTitle;

  /// No description provided for @onboardingFactorsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pick any that apply. Your tips and what Puff listens for start here.'**
  String get onboardingFactorsSubtitle;

  /// No description provided for @onboardingFactorStress.
  ///
  /// In en, this message translates to:
  /// **'Stress'**
  String get onboardingFactorStress;

  /// No description provided for @onboardingFactorSnoring.
  ///
  /// In en, this message translates to:
  /// **'Snoring'**
  String get onboardingFactorSnoring;

  /// No description provided for @onboardingFactorLateScreens.
  ///
  /// In en, this message translates to:
  /// **'Late screens'**
  String get onboardingFactorLateScreens;

  /// No description provided for @onboardingFactorIrregularSchedule.
  ///
  /// In en, this message translates to:
  /// **'Irregular schedule'**
  String get onboardingFactorIrregularSchedule;

  /// No description provided for @onboardingFactorRacingThoughts.
  ///
  /// In en, this message translates to:
  /// **'Racing thoughts'**
  String get onboardingFactorRacingThoughts;

  /// No description provided for @onboardingFactorTemperature.
  ///
  /// In en, this message translates to:
  /// **'Temperature'**
  String get onboardingFactorTemperature;

  /// No description provided for @onboardingFactorPartner.
  ///
  /// In en, this message translates to:
  /// **'Partner'**
  String get onboardingFactorPartner;

  /// No description provided for @onboardingFactorChildren.
  ///
  /// In en, this message translates to:
  /// **'Children'**
  String get onboardingFactorChildren;

  /// No description provided for @onboardingFactorPet.
  ///
  /// In en, this message translates to:
  /// **'Pet'**
  String get onboardingFactorPet;

  /// No description provided for @onboardingFactorNoise.
  ///
  /// In en, this message translates to:
  /// **'Noise'**
  String get onboardingFactorNoise;

  /// No description provided for @onboardingFactorBathroomBreaks.
  ///
  /// In en, this message translates to:
  /// **'Bathroom breaks'**
  String get onboardingFactorBathroomBreaks;

  /// No description provided for @onboardingFactorCaffeine.
  ///
  /// In en, this message translates to:
  /// **'Caffeine'**
  String get onboardingFactorCaffeine;

  /// No description provided for @onboardingFactorAlcohol.
  ///
  /// In en, this message translates to:
  /// **'Alcohol'**
  String get onboardingFactorAlcohol;

  /// No description provided for @onboardingSexTitle.
  ///
  /// In en, this message translates to:
  /// **'What\'s your sex?'**
  String get onboardingSexTitle;

  /// No description provided for @onboardingSexSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sleep shifts in different ways across a life. This only tunes your insights.'**
  String get onboardingSexSubtitle;

  /// No description provided for @onboardingSexFemale.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get onboardingSexFemale;

  /// No description provided for @onboardingSexMale.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get onboardingSexMale;

  /// No description provided for @onboardingSexNotSaid.
  ///
  /// In en, this message translates to:
  /// **'Prefer not to say'**
  String get onboardingSexNotSaid;

  /// No description provided for @onboardingAgeTitle.
  ///
  /// In en, this message translates to:
  /// **'How old are you?'**
  String get onboardingAgeTitle;

  /// No description provided for @onboardingAgeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'How much sleep you need changes with age.'**
  String get onboardingAgeSubtitle;

  /// The unit beside the age wheel, for the age picked.
  ///
  /// In en, this message translates to:
  /// **'{age, plural, =1{year} other{years}}'**
  String onboardingAgeUnit(int age);

  /// No description provided for @onboardingAgeNotSaid.
  ///
  /// In en, this message translates to:
  /// **'Prefer not to say'**
  String get onboardingAgeNotSaid;

  /// No description provided for @onboardingConsentTitle.
  ///
  /// In en, this message translates to:
  /// **'Your sleep data'**
  String get onboardingConsentTitle;

  /// No description provided for @onboardingConsentProcessTitle.
  ///
  /// In en, this message translates to:
  /// **'What we process'**
  String get onboardingConsentProcessTitle;

  /// store: Apple Health or Health Connect.
  ///
  /// In en, this message translates to:
  /// **'How you move and what your room sounds like at night, your answers and, if you allow it, {store}.'**
  String onboardingConsentProcessBody(String store);

  /// No description provided for @onboardingConsentWhereTitle.
  ///
  /// In en, this message translates to:
  /// **'Where it goes'**
  String get onboardingConsentWhereTitle;

  /// No description provided for @onboardingConsentWhereBody.
  ///
  /// In en, this message translates to:
  /// **'Each night is backed up to your account and helps train GoodNight\'s sleep model. Training also gets short recordings of the night\'s sounds, even if you turn off Save clips, and technical notes, such as when the app was open or played a sound, interruptions like calls, and your phone\'s volume.'**
  String get onboardingConsentWhereBody;

  /// No description provided for @onboardingConsentAnalyticsTitle.
  ///
  /// In en, this message translates to:
  /// **'Usage and crash reports are on'**
  String get onboardingConsentAnalyticsTitle;

  /// store: Apple Health or Health Connect. The results are the phone's own nights: score, time asleep, snores and the like. Where each night came from: the phone, the store, both, or entered by hand. Values from the store are never sent.
  ///
  /// In en, this message translates to:
  /// **'Linked to a random ID, not your name. Agreeing adds the results of nights your phone measures and where each night came from, never values from {store}, or recordings. Turn them off in Settings.'**
  String onboardingConsentAnalyticsBody(String store);

  /// No description provided for @onboardingConsentAgree.
  ///
  /// In en, this message translates to:
  /// **'Agree and continue'**
  String get onboardingConsentAgree;

  /// No description provided for @onboardingConsentPolicy.
  ///
  /// In en, this message translates to:
  /// **'Read the privacy policy'**
  String get onboardingConsentPolicy;

  /// Read aloud by a screen reader: the round down arrow that scrolls to the rest of the consent text.
  ///
  /// In en, this message translates to:
  /// **'Read on'**
  String get onboardingConsentReadOn;

  /// No description provided for @onboardingConsentNotReady.
  ///
  /// In en, this message translates to:
  /// **'Not ready? Your answers stay on this phone until you agree.'**
  String get onboardingConsentNotReady;

  /// No description provided for @onboardingConsentFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save your consent. Try again.'**
  String get onboardingConsentFailed;

  /// No description provided for @onboardingHealthPastTitle.
  ///
  /// In en, this message translates to:
  /// **'Your past nights'**
  String get onboardingHealthPastTitle;

  /// store: Health (the iPhone app) or Health Connect.
  ///
  /// In en, this message translates to:
  /// **'GoodNight reads the nights {store} already has, so your plan starts from them.'**
  String onboardingHealthPastBody(String store);

  /// No description provided for @onboardingHealthStagesTitle.
  ///
  /// In en, this message translates to:
  /// **'Stages from your watch'**
  String get onboardingHealthStagesTitle;

  /// No description provided for @onboardingHealthStagesBodyApple.
  ///
  /// In en, this message translates to:
  /// **'Wear an Apple Watch to bed and its stages and heart rate join in.'**
  String get onboardingHealthStagesBodyApple;

  /// No description provided for @onboardingHealthStagesBodyAndroid.
  ///
  /// In en, this message translates to:
  /// **'Wear a watch or band to bed and its stages and heart rate join in.'**
  String get onboardingHealthStagesBodyAndroid;

  /// No description provided for @onboardingHealthReadOnlyTitle.
  ///
  /// In en, this message translates to:
  /// **'Read only'**
  String get onboardingHealthReadOnlyTitle;

  /// No description provided for @onboardingHealthReadOnlyBody.
  ///
  /// In en, this message translates to:
  /// **'No watch? GoodNight works without one.'**
  String get onboardingHealthReadOnlyBody;

  /// store: Apple Health or Health Connect.
  ///
  /// In en, this message translates to:
  /// **'Allow {store}'**
  String onboardingHealthAllow(String store);

  /// No description provided for @onboardingSleepSoFarTitle.
  ///
  /// In en, this message translates to:
  /// **'Your sleep so far'**
  String get onboardingSleepSoFarTitle;

  /// store: Apple Health or Health Connect.
  ///
  /// In en, this message translates to:
  /// **'From {store}. Tap a time to change it.'**
  String onboardingSleepSoFarSubtitle(String store);

  /// No description provided for @onboardingSleepSoFarConfirm.
  ///
  /// In en, this message translates to:
  /// **'Looks right'**
  String get onboardingSleepSoFarConfirm;

  /// No description provided for @onboardingUsualSleepTitle.
  ///
  /// In en, this message translates to:
  /// **'When do you usually sleep?'**
  String get onboardingUsualSleepTitle;

  /// No description provided for @onboardingUsualSleepSubtitle.
  ///
  /// In en, this message translates to:
  /// **'You can change these any time.'**
  String get onboardingUsualSleepSubtitle;

  /// store: Apple Health or Health Connect.
  ///
  /// In en, this message translates to:
  /// **'No sleep history from {store} yet, so start from your usual times.'**
  String onboardingNoHistory(String store);

  /// No description provided for @onboardingBedTime.
  ///
  /// In en, this message translates to:
  /// **'Bed time'**
  String get onboardingBedTime;

  /// No description provided for @onboardingWakeTime.
  ///
  /// In en, this message translates to:
  /// **'Wake time'**
  String get onboardingWakeTime;

  /// goal: a duration, 8 h.
  ///
  /// In en, this message translates to:
  /// **'{goal} of sleep · your goal'**
  String onboardingGoalLine(String goal);

  /// No description provided for @onboardingGoalNote.
  ///
  /// In en, this message translates to:
  /// **'You can change it in Settings.'**
  String get onboardingGoalNote;

  /// The title of the nights read from Health.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Your last night} other{Your last {count} nights}}'**
  String onboardingHealthNights(int count);

  /// Where the nights come from: the health store, then the app or watch that measured them.
  ///
  /// In en, this message translates to:
  /// **'{store} · {source}'**
  String onboardingHealthSource(String store, String source);

  /// No description provided for @onboardingInBedOnAverage.
  ///
  /// In en, this message translates to:
  /// **'in bed on average'**
  String get onboardingInBedOnAverage;

  /// No description provided for @onboardingUsualBedTime.
  ///
  /// In en, this message translates to:
  /// **'Usual bed time'**
  String get onboardingUsualBedTime;

  /// No description provided for @onboardingUsualWakeTime.
  ///
  /// In en, this message translates to:
  /// **'Usual wake time'**
  String get onboardingUsualWakeTime;

  /// Above the chart of the most recent nights.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Last night} other{Last {count} nights}}'**
  String onboardingChartNights(int count);

  /// Read aloud for the chart of the most recent nights.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Bed and wake times of the last night} other{Bed and wake times of the last {count} nights}}'**
  String onboardingChartSemantics(int count);

  /// Under a time wheel: the time the health store gave.
  ///
  /// In en, this message translates to:
  /// **'Health says {time}. Pick what feels true.'**
  String onboardingHealthSays(String time);

  /// Read aloud for a time field: its name, then the time.
  ///
  /// In en, this message translates to:
  /// **'{label}, {time}'**
  String onboardingTimeSemantics(String label, String time);

  /// No description provided for @onboardingWatchTitle.
  ///
  /// In en, this message translates to:
  /// **'Do you wear a watch to bed?'**
  String get onboardingWatchTitle;

  /// store: Apple Health or Health Connect.
  ///
  /// In en, this message translates to:
  /// **'GoodNight reads it from {store}.'**
  String onboardingWatchSubtitle(String store);

  /// No description provided for @onboardingWatchPhoneOnly.
  ///
  /// In en, this message translates to:
  /// **'No, just my phone'**
  String get onboardingWatchPhoneOnly;

  /// No description provided for @onboardingWatchApple.
  ///
  /// In en, this message translates to:
  /// **'Apple Watch'**
  String get onboardingWatchApple;

  /// No description provided for @onboardingWatchOther.
  ///
  /// In en, this message translates to:
  /// **'Another watch or band'**
  String get onboardingWatchOther;

  /// No description provided for @onboardingWatchAny.
  ///
  /// In en, this message translates to:
  /// **'A watch or band'**
  String get onboardingWatchAny;

  /// No description provided for @onboardingWatchNote.
  ///
  /// In en, this message translates to:
  /// **'With a watch, stages come from it and sounds from the phone.'**
  String get onboardingWatchNote;

  /// No description provided for @onboardingTourMorningTitle.
  ///
  /// In en, this message translates to:
  /// **'Every morning, a quick replay'**
  String get onboardingTourMorningTitle;

  /// No description provided for @onboardingTourMorningBody.
  ///
  /// In en, this message translates to:
  /// **'Your night plays back in a few seconds, then the report settles.'**
  String get onboardingTourMorningBody;

  /// No description provided for @onboardingListeningFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not listen to your room.'**
  String get onboardingListeningFailed;

  /// No description provided for @onboardingListeningTitle.
  ///
  /// In en, this message translates to:
  /// **'Let\'s listen to your room'**
  String get onboardingListeningTitle;

  /// No description provided for @onboardingListeningTryIt.
  ///
  /// In en, this message translates to:
  /// **'Try it now: say something, or clap. Watch the level rise.'**
  String get onboardingListeningTryIt;

  /// No description provided for @onboardingListeningAllow.
  ///
  /// In en, this message translates to:
  /// **'Allow microphone'**
  String get onboardingListeningAllow;

  /// No description provided for @onboardingListeningRefusedTitle.
  ///
  /// In en, this message translates to:
  /// **'Puff can\'t hear your room'**
  String get onboardingListeningRefusedTitle;

  /// No description provided for @onboardingListeningRefusedBody.
  ///
  /// In en, this message translates to:
  /// **'Without the microphone the phone can\'t hear your nights. You can allow it later in Settings.'**
  String get onboardingListeningRefusedBody;

  /// No description provided for @onboardingListeningPrompt.
  ///
  /// In en, this message translates to:
  /// **'Cough, talk, or make a noise.'**
  String get onboardingListeningPrompt;

  /// No description provided for @onboardingRoomLevelUnknown.
  ///
  /// In en, this message translates to:
  /// **'Room level unknown'**
  String get onboardingRoomLevelUnknown;

  /// Read aloud for the room's live sound level.
  ///
  /// In en, this message translates to:
  /// **'{level, plural, =1{Room level 1 decibel} other{Room level {level} decibels}}'**
  String onboardingRoomLevel(int level);

  /// The live sound level before one is measured.
  ///
  /// In en, this message translates to:
  /// **'– dB'**
  String get onboardingLevelUnknown;

  /// A sound level in decibels.
  ///
  /// In en, this message translates to:
  /// **'{level} dB'**
  String onboardingLevel(int level);

  /// No description provided for @onboardingOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'Open Settings'**
  String get onboardingOpenSettings;

  /// The room's resting sound level in decibels.
  ///
  /// In en, this message translates to:
  /// **'Your room rests at {level} dB'**
  String onboardingRoomRests(int level);

  /// No description provided for @onboardingRoomRestsNote.
  ///
  /// In en, this message translates to:
  /// **'At night Puff notes what rises above it.'**
  String get onboardingRoomRestsNote;

  /// No description provided for @onboardingAlarmSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save your alarm.'**
  String get onboardingAlarmSaveFailed;

  /// No description provided for @onboardingWakeUpBy.
  ///
  /// In en, this message translates to:
  /// **'Wake up by'**
  String get onboardingWakeUpBy;

  /// No description provided for @onboardingWakeUpBySemantics.
  ///
  /// In en, this message translates to:
  /// **'Wake up by {time}'**
  String onboardingWakeUpBySemantics(String time);

  /// The smart wake window turned off.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get onboardingWindowOff;

  /// With no smart window, the alarm rings at the wake time.
  ///
  /// In en, this message translates to:
  /// **'At {wake}, even in deep sleep.'**
  String onboardingAlarmAtWake(String wake);

  /// No description provided for @onboardingAlarmBetween.
  ///
  /// In en, this message translates to:
  /// **'Between {from} and {wake}, at your lightest moment.'**
  String onboardingAlarmBetween(String from, String wake);

  /// goal: a duration of sleep, 8 h.
  ///
  /// In en, this message translates to:
  /// **'Bed time stays at {bed} for your {goal}.'**
  String onboardingBedStays(String bed, String goal);

  /// goal: a duration of sleep, 8 h.
  ///
  /// In en, this message translates to:
  /// **'Bed time moves to {bed}, so you still get {goal}.'**
  String onboardingBedMoves(String bed, String goal);

  /// The alarm never rings after the wake time.
  ///
  /// In en, this message translates to:
  /// **'Never after {wake}.'**
  String onboardingNeverAfter(String wake);

  /// No description provided for @onboardingSetAlarm.
  ///
  /// In en, this message translates to:
  /// **'Set alarm'**
  String get onboardingSetAlarm;

  /// No description provided for @onboardingWakeSheetMessage.
  ///
  /// In en, this message translates to:
  /// **'Smart wake may ring earlier, never later.'**
  String get onboardingWakeSheetMessage;

  /// Under the wheel while its time is not offered: two clock times.
  ///
  /// In en, this message translates to:
  /// **'The wake time must be between {earliest} and {latest}.'**
  String onboardingWakeOutOfRange(String earliest, String latest);

  /// Under the wheel while its time is not offered: two clock times.
  ///
  /// In en, this message translates to:
  /// **'The bed time must be between {earliest} and {latest}.'**
  String onboardingBedOutOfRange(String earliest, String latest);

  /// No description provided for @onboardingFirstMixTitle.
  ///
  /// In en, this message translates to:
  /// **'This is what\'s been playing.'**
  String get onboardingFirstMixTitle;

  /// No description provided for @onboardingFirstMixBody.
  ///
  /// In en, this message translates to:
  /// **'Make it yours: drag a sound in or out, tap it to set its volume. You hear it at once, and it\'s saved as your first mix.'**
  String get onboardingFirstMixBody;

  /// No description provided for @onboardingNudgeOff.
  ///
  /// In en, this message translates to:
  /// **'Bedtime nudge off'**
  String get onboardingNudgeOff;

  /// No description provided for @onboardingNudgeTitle.
  ///
  /// In en, this message translates to:
  /// **'A nudge before bed'**
  String get onboardingNudgeTitle;

  /// The bedtime reminder comes at this time.
  ///
  /// In en, this message translates to:
  /// **'A quiet note at {time}'**
  String onboardingNudgeNoteTitle(String time);

  /// No description provided for @onboardingNudgeLeadHalfHour.
  ///
  /// In en, this message translates to:
  /// **'Half an hour before your {bed} bed time.'**
  String onboardingNudgeLeadHalfHour(String bed);

  /// No description provided for @onboardingNudgeLeadHour.
  ///
  /// In en, this message translates to:
  /// **'An hour before your {bed} bed time.'**
  String onboardingNudgeLeadHour(String bed);

  /// No description provided for @onboardingNudgeLeadMinutes.
  ///
  /// In en, this message translates to:
  /// **'{minutes, plural, =1{1 minute before your {bed} bed time.} other{{minutes} minutes before your {bed} bed time.}}'**
  String onboardingNudgeLeadMinutes(int minutes, String bed);

  /// No description provided for @onboardingNudgeOnlyTitle.
  ///
  /// In en, this message translates to:
  /// **'Only this one'**
  String get onboardingNudgeOnlyTitle;

  /// No description provided for @onboardingNudgeOnlyBody.
  ///
  /// In en, this message translates to:
  /// **'No news and no offers. Just the nudge you set.'**
  String get onboardingNudgeOnlyBody;

  /// No description provided for @onboardingNudgeChangeTitle.
  ///
  /// In en, this message translates to:
  /// **'Yours to change'**
  String get onboardingNudgeChangeTitle;

  /// No description provided for @onboardingNudgeChangeBody.
  ///
  /// In en, this message translates to:
  /// **'Move it or turn it off any time in Settings.'**
  String get onboardingNudgeChangeBody;

  /// No description provided for @onboardingNudgeAllow.
  ///
  /// In en, this message translates to:
  /// **'Allow notifications'**
  String get onboardingNudgeAllow;

  /// No description provided for @onboardingNudgeDeclined.
  ///
  /// In en, this message translates to:
  /// **'No nudge for now. Turn it on any time in Settings › Notifications.'**
  String get onboardingNudgeDeclined;

  /// No description provided for @onboardingNudgeOffTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications are off'**
  String get onboardingNudgeOffTitle;

  /// system: iOS or Android.
  ///
  /// In en, this message translates to:
  /// **'You turned them off at the alarm. Turn them on in {system} Settings and the nudge comes at {time}.'**
  String onboardingNudgeOffBody(String system, String time);

  /// No description provided for @onboardingNudgeTurnOn.
  ///
  /// In en, this message translates to:
  /// **'Turn on'**
  String get onboardingNudgeTurnOn;

  /// No description provided for @onboardingLocationRealTitle.
  ///
  /// In en, this message translates to:
  /// **'The real sky'**
  String get onboardingLocationRealTitle;

  /// No description provided for @onboardingLocationRealBody.
  ///
  /// In en, this message translates to:
  /// **'Tonight\'s scene sets with your sunset and wakes with your sunrise.'**
  String get onboardingLocationRealBody;

  /// No description provided for @onboardingLocationMorningTitle.
  ///
  /// In en, this message translates to:
  /// **'Morning light'**
  String get onboardingLocationMorningTitle;

  /// No description provided for @onboardingLocationMorningBody.
  ///
  /// In en, this message translates to:
  /// **'Each morning says when the sun is up, so you can catch daylight early.'**
  String get onboardingLocationMorningBody;

  /// No description provided for @onboardingLocationSeasonsTitle.
  ///
  /// In en, this message translates to:
  /// **'Your seasons'**
  String get onboardingLocationSeasonsTitle;

  /// No description provided for @onboardingLocationSeasonsBody.
  ///
  /// In en, this message translates to:
  /// **'Insights sets the length of your days beside your sleep.'**
  String get onboardingLocationSeasonsBody;

  /// No description provided for @onboardingLocationFromZone.
  ///
  /// In en, this message translates to:
  /// **'From your time zone'**
  String get onboardingLocationFromZone;

  /// No description provided for @onboardingLocationTitle.
  ///
  /// In en, this message translates to:
  /// **'Your own sky'**
  String get onboardingLocationTitle;

  /// No description provided for @onboardingLocationAllow.
  ///
  /// In en, this message translates to:
  /// **'Allow location'**
  String get onboardingLocationAllow;

  /// system: iOS, macOS or Android.
  ///
  /// In en, this message translates to:
  /// **'Only roughly where you are, and it stays on this phone. {system} asks next.'**
  String onboardingLocationPrivacy(String system);

  /// No description provided for @onboardingLocationRefused.
  ///
  /// In en, this message translates to:
  /// **'That works too. Settings › Sun times can use your location later.'**
  String get onboardingLocationRefused;

  /// The time zone's city.
  ///
  /// In en, this message translates to:
  /// **'That works too. Sunrise and sunset will come from your time zone, {city}. Settings › Sun times can use your location later.'**
  String onboardingLocationRefusedCity(String city);

  /// On the year's day lengths: this month, short, and today's length of day.
  ///
  /// In en, this message translates to:
  /// **'{month} · {dayLength}'**
  String onboardingLocationSkyLabel(String month, String dayLength);

  /// No description provided for @onboardingBuildingTitle.
  ///
  /// In en, this message translates to:
  /// **'Building your plan'**
  String get onboardingBuildingTitle;

  /// No description provided for @onboardingBuildingBody.
  ///
  /// In en, this message translates to:
  /// **'From your answers, one step at a time.'**
  String get onboardingBuildingBody;

  /// No description provided for @onboardingSeeMyPlan.
  ///
  /// In en, this message translates to:
  /// **'See my plan'**
  String get onboardingSeeMyPlan;

  /// An answer: the usual wake time and the sleep goal.
  ///
  /// In en, this message translates to:
  /// **'Wake {wake}, {goal} of sleep'**
  String onboardingPlanTargets(String wake, String goal);

  /// What the plan makes of it, after an arrow; starts lowercase in English.
  ///
  /// In en, this message translates to:
  /// **'bed at {bed}, lights out by {lightsOut}'**
  String onboardingPlanTargetsResult(String bed, String lightsOut);

  /// Two concerns the person named; the line starts with a capital.
  ///
  /// In en, this message translates to:
  /// **'{first}, {second}'**
  String onboardingPlanConcernsTwo(String first, String second);

  /// Three concerns the person named; the line starts with a capital.
  ///
  /// In en, this message translates to:
  /// **'{first}, {second}, {third}'**
  String onboardingPlanConcernsThree(String first, String second, String third);

  /// Three concerns the person named and how many more; the line starts with a capital.
  ///
  /// In en, this message translates to:
  /// **'{first}, {second}, {third} and {count, plural, =1{1 more} other{{count} more}}'**
  String onboardingPlanConcernsMore(
    String first,
    String second,
    String third,
    int count,
  );

  /// After an arrow, starts lowercase. countWord: the count in words up to ten (onboardingPlanCountWord).
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{your report watches it} =2{your report watches both} other{your report watches all {countWord}}}'**
  String onboardingPlanConcernsResult(int count, String countWord);

  /// A count from 3 up, in words up to ten, else in digits.
  ///
  /// In en, this message translates to:
  /// **'{count, select, 3{three} 4{four} 5{five} 6{six} 7{seven} 8{eight} 9{nine} 10{ten} other{{count}}}'**
  String onboardingPlanCountWord(String count);

  /// No description provided for @onboardingPlanRoomResult.
  ///
  /// In en, this message translates to:
  /// **'Puff notes sounds above {level} dB'**
  String onboardingPlanRoomResult(int level);

  /// source: Apple Watch or Health Connect.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{{source}, last night} other{{source}, last {count} nights}}'**
  String onboardingPlanWatch(int count, String source);

  /// asleep: a duration, the mean time asleep.
  ///
  /// In en, this message translates to:
  /// **'{asleep} on average'**
  String onboardingPlanWatchAverage(String asleep);

  /// Durations: the mean time asleep, and what is left to the goal.
  ///
  /// In en, this message translates to:
  /// **'{asleep} on average · {gain} to gain'**
  String onboardingPlanWatchAverageGain(String asleep, String gain);

  /// No description provided for @onboardingPlanSunrise.
  ///
  /// In en, this message translates to:
  /// **'Sunrise {time} where you are'**
  String onboardingPlanSunrise(String time);

  /// After an arrow, starts lowercase.
  ///
  /// In en, this message translates to:
  /// **'smart window {from} – {wake}'**
  String onboardingPlanSmartWindow(String from, String wake);

  /// After an arrow, starts lowercase.
  ///
  /// In en, this message translates to:
  /// **'wake at {wake}'**
  String onboardingPlanWakeAt(String wake);

  /// A concern inside a list; lowercase unless first.
  ///
  /// In en, this message translates to:
  /// **'falling asleep'**
  String get onboardingConcernFallingAsleep;

  /// A concern inside a list.
  ///
  /// In en, this message translates to:
  /// **'waking at night'**
  String get onboardingConcernWakingAtNight;

  /// A concern inside a list.
  ///
  /// In en, this message translates to:
  /// **'waking tired'**
  String get onboardingConcernWakingTired;

  /// A concern inside a list.
  ///
  /// In en, this message translates to:
  /// **'snoring'**
  String get onboardingConcernSnoring;

  /// A concern inside a list.
  ///
  /// In en, this message translates to:
  /// **'understanding your sleep'**
  String get onboardingConcernUnderstandingSleep;

  /// A concern inside a list.
  ///
  /// In en, this message translates to:
  /// **'stress'**
  String get onboardingConcernStress;

  /// A concern inside a list.
  ///
  /// In en, this message translates to:
  /// **'late screens'**
  String get onboardingConcernLateScreens;

  /// A concern inside a list.
  ///
  /// In en, this message translates to:
  /// **'an irregular schedule'**
  String get onboardingConcernIrregularSchedule;

  /// A concern inside a list.
  ///
  /// In en, this message translates to:
  /// **'racing thoughts'**
  String get onboardingConcernRacingThoughts;

  /// A concern inside a list.
  ///
  /// In en, this message translates to:
  /// **'your room\'s temperature'**
  String get onboardingConcernTemperature;

  /// A concern inside a list.
  ///
  /// In en, this message translates to:
  /// **'a partner'**
  String get onboardingConcernPartner;

  /// A concern inside a list.
  ///
  /// In en, this message translates to:
  /// **'children'**
  String get onboardingConcernChildren;

  /// A concern inside a list.
  ///
  /// In en, this message translates to:
  /// **'a pet'**
  String get onboardingConcernPet;

  /// A concern inside a list.
  ///
  /// In en, this message translates to:
  /// **'noise'**
  String get onboardingConcernNoise;

  /// A concern inside a list.
  ///
  /// In en, this message translates to:
  /// **'bathroom breaks'**
  String get onboardingConcernBathroomBreaks;

  /// A concern inside a list.
  ///
  /// In en, this message translates to:
  /// **'late caffeine'**
  String get onboardingConcernCaffeine;

  /// A concern inside a list.
  ///
  /// In en, this message translates to:
  /// **'alcohol'**
  String get onboardingConcernAlcohol;

  /// No description provided for @onboardingSummaryChapter.
  ///
  /// In en, this message translates to:
  /// **'CHAPTER 3 · YOUR PLAN'**
  String get onboardingSummaryChapter;

  /// No description provided for @onboardingSummaryTitle.
  ///
  /// In en, this message translates to:
  /// **'Your plan'**
  String get onboardingSummaryTitle;

  /// No description provided for @onboardingSummaryReminder.
  ///
  /// In en, this message translates to:
  /// **'Bedtime reminder at {time}'**
  String onboardingSummaryReminder(String time);

  /// No description provided for @onboardingStagesApple.
  ///
  /// In en, this message translates to:
  /// **'Stages from your Apple Watch'**
  String get onboardingStagesApple;

  /// No description provided for @onboardingStagesWatch.
  ///
  /// In en, this message translates to:
  /// **'Stages from your watch'**
  String get onboardingStagesWatch;

  /// No description provided for @onboardingSoundsPhone.
  ///
  /// In en, this message translates to:
  /// **'Sounds from the phone'**
  String get onboardingSoundsPhone;

  /// No description provided for @onboardingMovementPhone.
  ///
  /// In en, this message translates to:
  /// **'Movement from the phone on the mattress'**
  String get onboardingMovementPhone;

  /// No description provided for @onboardingJournalNights.
  ///
  /// In en, this message translates to:
  /// **'Nights you add in the Journal'**
  String get onboardingJournalNights;

  /// No description provided for @onboardingJournalMicOff.
  ///
  /// In en, this message translates to:
  /// **'The microphone is off, so the phone does not measure'**
  String get onboardingJournalMicOff;

  /// No description provided for @onboardingEveryNight.
  ///
  /// In en, this message translates to:
  /// **'Every night'**
  String get onboardingEveryNight;

  /// goal: a duration, 8 h.
  ///
  /// In en, this message translates to:
  /// **'{goal} a night'**
  String onboardingGoalPerNight(String goal);

  /// When the smart wake window opens.
  ///
  /// In en, this message translates to:
  /// **'Smart from {time}'**
  String onboardingSmartFrom(String time);

  /// No description provided for @onboardingSignInFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not sign in.'**
  String get onboardingSignInFailed;

  /// No description provided for @onboardingSignInTitle.
  ///
  /// In en, this message translates to:
  /// **'Keep your nights'**
  String get onboardingSignInTitle;

  /// No description provided for @onboardingSignInBody.
  ///
  /// In en, this message translates to:
  /// **'Your nights and your subscription stay with your account, on this phone and the next.'**
  String get onboardingSignInBody;

  /// No description provided for @onboardingSignInApple.
  ///
  /// In en, this message translates to:
  /// **'Sign in with Apple'**
  String get onboardingSignInApple;

  /// No description provided for @onboardingSignInGoogle.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get onboardingSignInGoogle;

  /// No description provided for @onboardingSignInEmail.
  ///
  /// In en, this message translates to:
  /// **'Continue with email'**
  String get onboardingSignInEmail;

  /// No description provided for @onboardingSoundsGathering.
  ///
  /// In en, this message translates to:
  /// **'Gathering the night\'s sounds'**
  String get onboardingSoundsGathering;

  /// No description provided for @onboardingSoundsOfflineTitle.
  ///
  /// In en, this message translates to:
  /// **'Sounds need a connection'**
  String get onboardingSoundsOfflineTitle;

  /// No description provided for @onboardingSoundsFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'The sounds could not load'**
  String get onboardingSoundsFailedTitle;

  /// No description provided for @onboardingSoundsOfflineBody.
  ///
  /// In en, this message translates to:
  /// **'GoodNight brings in its night sounds once. Then they play offline.'**
  String get onboardingSoundsOfflineBody;

  /// No description provided for @onboardingSoundsFailedBody.
  ///
  /// In en, this message translates to:
  /// **'GoodNight tries again by itself in a moment.'**
  String get onboardingSoundsFailedBody;

  /// The trial step's headline before the paywall: the trial's nights, counted from tonight, are free.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Your first night is free} other{Your first {count} nights are free}}'**
  String onboardingTrialTitle(int count);

  /// Under the first moon of the trial step: tonight is the trial's first night.
  ///
  /// In en, this message translates to:
  /// **'Tonight'**
  String get onboardingTrialTonight;

  /// Under a moon of the trial step: the trial's night counted from tonight as night 1.
  ///
  /// In en, this message translates to:
  /// **'Night {night}'**
  String onboardingTrialNight(int night);

  /// No description provided for @onboardingTrialOpensTitle.
  ///
  /// In en, this message translates to:
  /// **'Tonight: everything opens'**
  String get onboardingTrialOpensTitle;

  /// No description provided for @onboardingTrialOpensLine.
  ///
  /// In en, this message translates to:
  /// **'You pay nothing today.'**
  String get onboardingTrialOpensLine;

  /// The trial step's row for the night before the trial ends, when a reminder is sent.
  ///
  /// In en, this message translates to:
  /// **'Night {night}: we remind you'**
  String onboardingTrialReminderTitle(int night);

  /// No description provided for @onboardingTrialReminderLine.
  ///
  /// In en, this message translates to:
  /// **'A note two days before it ends.'**
  String get onboardingTrialReminderLine;

  /// The trial step's reminder row when notifications are refused: no reminder can be sent.
  ///
  /// In en, this message translates to:
  /// **'Check the date in Settings.'**
  String get onboardingTrialCheckDate;

  /// The trial step's row for the end of the trial: the paid plan starts after its last night.
  ///
  /// In en, this message translates to:
  /// **'After night {night}: your plan starts'**
  String onboardingTrialPlanTitle(int night);

  /// No description provided for @onboardingTrialPlanLine.
  ///
  /// In en, this message translates to:
  /// **'Cancel any time before and nothing is charged.'**
  String get onboardingTrialPlanLine;

  /// The trial step's button, which opens the paywall; price is zero in the plan's currency, as on the paywall's button: Try for $0.
  ///
  /// In en, this message translates to:
  /// **'Try for {price}'**
  String onboardingTrialTryFor(String price);

  /// What the trial step's row of moons says to a screen reader: count free nights from tonight, the reminder on night reminder (tonight being night 1).
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 free night, starting tonight, with a reminder on night {reminder}.} other{{count} free nights, starting tonight, with a reminder on night {reminder}.}}'**
  String onboardingTrialNightsLabel(int count, int reminder);

  /// What the trial step's row of moons says to a screen reader for a trial too short for a reminder.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 free night, starting tonight.} other{{count} free nights, starting tonight.}}'**
  String onboardingTrialNightsLabelNoReminder(int count);

  /// Android's notification channel.
  ///
  /// In en, this message translates to:
  /// **'Bedtime reminder'**
  String get reminderChannelName;

  /// No description provided for @reminderChannelDescription.
  ///
  /// In en, this message translates to:
  /// **'A note before your target bed time.'**
  String get reminderChannelDescription;

  /// No description provided for @reminderNotificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Time to wind down'**
  String get reminderNotificationTitle;

  /// time: the bed time, 22:45; goal: the sleep goal, 8 h.
  ///
  /// In en, this message translates to:
  /// **'Bed at {time} keeps your {goal} goal.'**
  String reminderNotificationBody(String time, String goal);

  /// No description provided for @reminderUnreadable.
  ///
  /// In en, this message translates to:
  /// **'Could not read the bedtime reminder. Showing the default.'**
  String get reminderUnreadable;

  /// No description provided for @reminderNotSaved.
  ///
  /// In en, this message translates to:
  /// **'Could not save the bedtime reminder.'**
  String get reminderNotSaved;

  /// No description provided for @reminderSection.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get reminderSection;

  /// No description provided for @reminderTitle.
  ///
  /// In en, this message translates to:
  /// **'Bedtime reminder'**
  String get reminderTitle;

  /// No description provided for @reminderOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get reminderOff;

  /// No description provided for @reminderNotificationsOff.
  ///
  /// In en, this message translates to:
  /// **'Notifications are off: the reminder can\'t show.'**
  String get reminderNotificationsOff;

  /// No description provided for @reminderSheetMessage.
  ///
  /// In en, this message translates to:
  /// **'Before bed at {time}, from your wake time and sleep goal.'**
  String reminderSheetMessage(String time);

  /// When the reminder shows: At 22:15.
  ///
  /// In en, this message translates to:
  /// **'At {time}'**
  String reminderAt(String time);

  /// No description provided for @reminderRemindMe.
  ///
  /// In en, this message translates to:
  /// **'Remind me'**
  String get reminderRemindMe;

  /// How long before bed the reminder shows.
  ///
  /// In en, this message translates to:
  /// **'{minutes, plural, =1{1 min before} other{{minutes} min before}}'**
  String reminderLeadBefore(int minutes);

  /// No description provided for @reminderRefusedTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications are off'**
  String get reminderRefusedTitle;

  /// system: iOS or Android.
  ///
  /// In en, this message translates to:
  /// **'Your reminder is on, but {system} won\'t show it until notifications are allowed.'**
  String reminderRefusedMessage(String system);

  /// No description provided for @reminderTurnOn.
  ///
  /// In en, this message translates to:
  /// **'Turn on'**
  String get reminderTurnOn;

  /// No description provided for @reminderNotNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get reminderNotNow;

  /// No description provided for @reviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Enjoying GoodNight?'**
  String get reviewTitle;

  /// No description provided for @reviewMessage.
  ///
  /// In en, this message translates to:
  /// **'Your answer helps us improve.'**
  String get reviewMessage;

  /// No description provided for @reviewYes.
  ///
  /// In en, this message translates to:
  /// **'Yes!'**
  String get reviewYes;

  /// No description provided for @reviewNo.
  ///
  /// In en, this message translates to:
  /// **'Not really'**
  String get reviewNo;

  /// No description provided for @reviewClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get reviewClose;

  /// After the user answered that they do not enjoy the app.
  ///
  /// In en, this message translates to:
  /// **'Thanks for telling us'**
  String get reviewThanksTitle;

  /// No description provided for @reviewThanksMessage.
  ///
  /// In en, this message translates to:
  /// **'Tell us what to improve and we will look into it.'**
  String get reviewThanksMessage;

  /// Opens the feedback form.
  ///
  /// In en, this message translates to:
  /// **'Write to us'**
  String get reviewWriteToUs;

  /// No description provided for @soundsSettingsUnreadable.
  ///
  /// In en, this message translates to:
  /// **'Could not read Save clips. Showing the default.'**
  String get soundsSettingsUnreadable;

  /// No description provided for @soundsSettingsNotSaved.
  ///
  /// In en, this message translates to:
  /// **'Could not save Save clips.'**
  String get soundsSettingsNotSaved;

  /// Settings section of the sounds heard in the night.
  ///
  /// In en, this message translates to:
  /// **'Night sounds'**
  String get soundsSettingsSection;

  /// Switch: keep short recordings of the sounds heard in the night.
  ///
  /// In en, this message translates to:
  /// **'Save clips'**
  String get soundsSaveClips;

  /// No description provided for @soundsSaveClipsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Either way, sounds are noted and recordings are sent to train GoodNight'**
  String get soundsSaveClipsSubtitle;

  /// Puff is the app's mascot.
  ///
  /// In en, this message translates to:
  /// **'Help Puff learn'**
  String get soundsQuestionsTitle;

  /// Under Help Puff learn: how many sounds of the night it asks about, one to three.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{One sound we weren’t sure about.} =2{Two sounds we weren’t sure about.} other{Three sounds we weren’t sure about.}}'**
  String soundsQuestionsCount(int count);

  /// No description provided for @soundsStopClip.
  ///
  /// In en, this message translates to:
  /// **'Stop the clip'**
  String get soundsStopClip;

  /// No description provided for @soundsPlayClip.
  ///
  /// In en, this message translates to:
  /// **'Play the clip'**
  String get soundsPlayClip;

  /// No description provided for @soundsQuestionsThanks.
  ///
  /// In en, this message translates to:
  /// **'Thanks! That helps Puff learn.'**
  String get soundsQuestionsThanks;

  /// No description provided for @soundsYes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get soundsYes;

  /// No description provided for @soundsNo.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get soundsNo;

  /// No description provided for @soundsWhatWasIt.
  ///
  /// In en, this message translates to:
  /// **'What was it?'**
  String get soundsWhatWasIt;

  /// No description provided for @soundsSomethingElse.
  ///
  /// In en, this message translates to:
  /// **'Something else'**
  String get soundsSomethingElse;

  /// No description provided for @soundsAskSnoring.
  ///
  /// In en, this message translates to:
  /// **'Was this snoring?'**
  String get soundsAskSnoring;

  /// No description provided for @soundsAskCough.
  ///
  /// In en, this message translates to:
  /// **'Was this a cough?'**
  String get soundsAskCough;

  /// No description provided for @soundsAskSpeech.
  ///
  /// In en, this message translates to:
  /// **'Was this talking?'**
  String get soundsAskSpeech;

  /// No description provided for @soundsAskNoise.
  ///
  /// In en, this message translates to:
  /// **'Was this a loud noise?'**
  String get soundsAskNoise;

  /// No description provided for @soundsKindSnoring.
  ///
  /// In en, this message translates to:
  /// **'Snoring'**
  String get soundsKindSnoring;

  /// No description provided for @soundsKindCough.
  ///
  /// In en, this message translates to:
  /// **'Cough'**
  String get soundsKindCough;

  /// No description provided for @soundsKindSpeech.
  ///
  /// In en, this message translates to:
  /// **'Talking'**
  String get soundsKindSpeech;

  /// No description provided for @soundsKindNoise.
  ///
  /// In en, this message translates to:
  /// **'Loud noise'**
  String get soundsKindNoise;

  /// A sound's length in seconds: 2 s.
  ///
  /// In en, this message translates to:
  /// **'{seconds} s'**
  String soundsSeconds(int seconds);

  /// A row of the night's sounds: Cough · 2 s.
  ///
  /// In en, this message translates to:
  /// **'{kind} · {amount}'**
  String soundsGroupLine(String kind, String amount);

  /// A row of a loud noise of unknown kind: Loud noise · 3 s · kind unknown.
  ///
  /// In en, this message translates to:
  /// **'{kind} · {amount} · kind unknown'**
  String soundsGroupLineUnknown(String kind, String amount);

  /// Filter chip: every sound.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get soundsChipAll;

  /// Filter chip: loud noises.
  ///
  /// In en, this message translates to:
  /// **'Noise'**
  String get soundsChipNoise;

  /// No description provided for @soundsNoClipsSnoring.
  ///
  /// In en, this message translates to:
  /// **'No snoring clips left.'**
  String get soundsNoClipsSnoring;

  /// No description provided for @soundsNoClipsCough.
  ///
  /// In en, this message translates to:
  /// **'No cough clips left.'**
  String get soundsNoClipsCough;

  /// No description provided for @soundsNoClipsSpeech.
  ///
  /// In en, this message translates to:
  /// **'No talking clips left.'**
  String get soundsNoClipsSpeech;

  /// No description provided for @soundsNoClipsNoise.
  ///
  /// In en, this message translates to:
  /// **'No loud noise clips left.'**
  String get soundsNoClipsNoise;

  /// No description provided for @soundsNoneSnoring.
  ///
  /// In en, this message translates to:
  /// **'No snoring heard.'**
  String get soundsNoneSnoring;

  /// No description provided for @soundsNoneCough.
  ///
  /// In en, this message translates to:
  /// **'No coughing heard.'**
  String get soundsNoneCough;

  /// No description provided for @soundsNoneSpeech.
  ///
  /// In en, this message translates to:
  /// **'No talking heard.'**
  String get soundsNoneSpeech;

  /// No description provided for @soundsNoneNoise.
  ///
  /// In en, this message translates to:
  /// **'No loud noises heard.'**
  String get soundsNoneNoise;

  /// From one time to another: 02:40–02:52.
  ///
  /// In en, this message translates to:
  /// **'{from}–{to}'**
  String soundsSpan(String from, String to);

  /// No description provided for @soundsPageTitle.
  ///
  /// In en, this message translates to:
  /// **'Night sounds'**
  String get soundsPageTitle;

  /// No description provided for @soundsDeleteFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not delete the clip. Try again.'**
  String get soundsDeleteFailed;

  /// No description provided for @soundsNightGoneTitle.
  ///
  /// In en, this message translates to:
  /// **'This night is gone'**
  String get soundsNightGoneTitle;

  /// No description provided for @soundsNightGoneMessage.
  ///
  /// In en, this message translates to:
  /// **'It may have been deleted.'**
  String get soundsNightGoneMessage;

  /// No description provided for @soundsBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get soundsBack;

  /// No description provided for @soundsNightFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'Could not open the night'**
  String get soundsNightFailedTitle;

  /// No description provided for @soundsNightFailedMessage.
  ///
  /// In en, this message translates to:
  /// **'Go back and try again.'**
  String get soundsNightFailedMessage;

  /// The night, as its title reads, and its clips left.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{{night} · 1 clip} other{{night} · {count} clips}}'**
  String soundsHeaderClips(String night, int count);

  /// The night, as its title reads, and the sounds heard.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{{night} · 1 sound} other{{night} · {count} sounds}}'**
  String soundsHeaderSounds(String night, int count);

  /// No description provided for @soundsClipsOff.
  ///
  /// In en, this message translates to:
  /// **'Clips are off, so these sounds can\'t be played.'**
  String get soundsClipsOff;

  /// No description provided for @soundsSettingsLink.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get soundsSettingsLink;

  /// Under the list: sounds not listed.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 more sound.} other{{count} more sounds.}}'**
  String soundsMore(int count);

  /// No description provided for @soundsPlay.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get soundsPlay;

  /// No description provided for @soundsDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get soundsDelete;

  /// No description provided for @soundsDeleted.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Clip deleted} other{{count} sounds deleted}}'**
  String soundsDeleted(int count);

  /// No description provided for @soundsUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get soundsUndo;

  /// A clip's time, and its place among the clips played: 02:40 · 2 of 5.
  ///
  /// In en, this message translates to:
  /// **'{time} · {index} of {total}'**
  String soundsClipPlace(String time, int index, int total);

  /// No description provided for @soundsClipNotPlayed.
  ///
  /// In en, this message translates to:
  /// **'Could not play this clip.'**
  String get soundsClipNotPlayed;

  /// No description provided for @soundsDeleteSounds.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Delete} other{Delete {count} sounds}}'**
  String soundsDeleteSounds(int count);

  /// No description provided for @soundsCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Sounds'**
  String get soundsCardTitle;

  /// spans: the times the sounds played, 23:10 – 23:55, comma-separated.
  ///
  /// In en, this message translates to:
  /// **'Shaded: your sounds were playing, {spans}.'**
  String soundsCardShaded(String spans);

  /// No description provided for @soundsCardPlayedSpan.
  ///
  /// In en, this message translates to:
  /// **'{from} – {to}'**
  String soundsCardPlayedSpan(String from, String to);

  /// No description provided for @soundsCardAllNight.
  ///
  /// In en, this message translates to:
  /// **'Your sounds played all night, so the night\'s sounds were not listened for.'**
  String get soundsCardAllNight;

  /// No description provided for @soundsCardListen.
  ///
  /// In en, this message translates to:
  /// **'Listen to the night'**
  String get soundsCardListen;

  /// No description provided for @soundsCardSee.
  ///
  /// In en, this message translates to:
  /// **'See the night\'s sounds'**
  String get soundsCardSee;

  /// No description provided for @soundsCardClips.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 clip} other{{count} clips}}'**
  String soundsCardClips(int count);

  /// No description provided for @soundsCardSounds.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 sound} other{{count} sounds}}'**
  String soundsCardSounds(int count);

  /// No sounds were heard.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get soundsCardNone;

  /// Tonight is the name of the app's tab.
  ///
  /// In en, this message translates to:
  /// **'To hear snoring and talking, start the night on Tonight with the phone on the bed.'**
  String get soundsCardWearable;

  /// No description provided for @soundsCardQuiet.
  ///
  /// In en, this message translates to:
  /// **'A quiet night. No snoring, coughing or talking heard.'**
  String get soundsCardQuiet;

  /// No description provided for @soundsCardSnoring.
  ///
  /// In en, this message translates to:
  /// **'Snoring'**
  String get soundsCardSnoring;

  /// Under the number of coughs.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Cough} other{Coughs}}'**
  String soundsCardCoughs(int count);

  /// No description provided for @soundsCardTalking.
  ///
  /// In en, this message translates to:
  /// **'Talking'**
  String get soundsCardTalking;

  /// Under the number of loud noises.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Loud noise} other{Loud noises}}'**
  String soundsCardNoises(int count);

  /// Read aloud for a count: 3 Coughs, 12 min Snoring.
  ///
  /// In en, this message translates to:
  /// **'{value} {label}'**
  String soundsCardCount(String value, String label);

  /// The sounds' Live Activity: the button that pauses the sounds playing.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get soundsActivityPause;

  /// The sounds' Live Activity: the button that plays the paused sounds again.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get soundsActivityPlay;

  /// The sounds' Live Activity: the button that stops the sounds and removes the activity.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get soundsActivityStop;

  /// No description provided for @soundscapeMixSaved.
  ///
  /// In en, this message translates to:
  /// **'Mix saved.'**
  String get soundscapeMixSaved;

  /// No description provided for @soundscapeMixNotSaved.
  ///
  /// In en, this message translates to:
  /// **'Could not save the mix.'**
  String get soundscapeMixNotSaved;

  /// No description provided for @soundscapeTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get soundscapeTryAgain;

  /// No description provided for @soundscapeNotPlayed.
  ///
  /// In en, this message translates to:
  /// **'Could not play the sounds.'**
  String get soundscapeNotPlayed;

  /// name: a sound's, a theme's or a saved mix's name.
  ///
  /// In en, this message translates to:
  /// **'Could not download {name}.'**
  String soundscapeNotDownloadedNamed(String name);

  /// No description provided for @soundscapeNotDownloaded.
  ///
  /// In en, this message translates to:
  /// **'Could not download the sounds.'**
  String get soundscapeNotDownloaded;

  /// No description provided for @soundscapeGettingSounds.
  ///
  /// In en, this message translates to:
  /// **'Getting the sounds'**
  String get soundscapeGettingSounds;

  /// No description provided for @soundscapeStopSounds.
  ///
  /// In en, this message translates to:
  /// **'Stop the sounds'**
  String get soundscapeStopSounds;

  /// No description provided for @soundscapePlaySounds.
  ///
  /// In en, this message translates to:
  /// **'Play the sounds'**
  String get soundscapePlaySounds;

  /// No description provided for @soundscapeSaveMix.
  ///
  /// In en, this message translates to:
  /// **'Save mix'**
  String get soundscapeSaveMix;

  /// The sleep timer: the sounds play until stopped.
  ///
  /// In en, this message translates to:
  /// **'All night'**
  String get soundscapeAllNight;

  /// No description provided for @soundscapeTimerTitle.
  ///
  /// In en, this message translates to:
  /// **'Stop sounds after'**
  String get soundscapeTimerTitle;

  /// No description provided for @soundscapeAllSoundsTitle.
  ///
  /// In en, this message translates to:
  /// **'All sounds'**
  String get soundscapeAllSoundsTitle;

  /// No description provided for @soundscapeAllSoundsMessage.
  ///
  /// In en, this message translates to:
  /// **'Tap a sound to add it to your mix.'**
  String get soundscapeAllSoundsMessage;

  /// No description provided for @soundscapeMixFullLead.
  ///
  /// In en, this message translates to:
  /// **'Your mix is full.'**
  String get soundscapeMixFullLead;

  /// No description provided for @soundscapeMixFullMessage.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, other{It holds {count} sounds: take one out of the ring to add another.}}'**
  String soundscapeMixFullMessage(int count);

  /// The sleep timer's whole minutes left.
  ///
  /// In en, this message translates to:
  /// **'{minutes, plural, =1{1 min left} other{{minutes} min left}}'**
  String soundscapeMinutesLeft(int minutes);

  /// The mix playing and its time left: Night garden · 12 min left.
  ///
  /// In en, this message translates to:
  /// **'{title} · {left}'**
  String soundscapeControlLine(String title, String left);

  /// title: the mix's name.
  ///
  /// In en, this message translates to:
  /// **'Getting {title}'**
  String soundscapeGetting(String title);

  /// No description provided for @soundscapePause.
  ///
  /// In en, this message translates to:
  /// **'Pause {title}'**
  String soundscapePause(String title);

  /// No description provided for @soundscapePlay.
  ///
  /// In en, this message translates to:
  /// **'Play {title}'**
  String soundscapePlay(String title);

  /// No description provided for @soundscapeCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Sounds'**
  String get soundscapeCardTitle;

  /// Read aloud: the mix and its sleep timer, 45 min or All night.
  ///
  /// In en, this message translates to:
  /// **'Sounds: {title}, {timer}'**
  String soundscapeCardOn(String title, String timer);

  /// Read aloud: the mix, not playing.
  ///
  /// In en, this message translates to:
  /// **'Sounds: {title}, off'**
  String soundscapeCardOffLabel(String title);

  /// No description provided for @soundscapeCardOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get soundscapeCardOff;

  /// No description provided for @soundscapeCardAllNight.
  ///
  /// In en, this message translates to:
  /// **'Your sounds play all night, so tonight\'s sounds will not be listened for.'**
  String get soundscapeCardAllNight;

  /// No description provided for @soundscapePageFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'Sounds could not open'**
  String get soundscapePageFailedTitle;

  /// No description provided for @soundscapePageFailedMessage.
  ///
  /// In en, this message translates to:
  /// **'Close the app and open it again.'**
  String get soundscapePageFailedMessage;

  /// The small heading over the Sounds tab's title and Night setup's sounds sheet's, in capitals where the language has them.
  ///
  /// In en, this message translates to:
  /// **'SOUNDS'**
  String get soundscapePageLabel;

  /// Android's notification channel of the sounds playing.
  ///
  /// In en, this message translates to:
  /// **'Sounds'**
  String get soundscapePlaybackChannel;

  /// The notification while the sounds play.
  ///
  /// In en, this message translates to:
  /// **'Your sounds are playing'**
  String get soundscapePlaybackTitle;

  /// No description provided for @soundscapeSaveMixTitle.
  ///
  /// In en, this message translates to:
  /// **'Save mix'**
  String get soundscapeSaveMixTitle;

  /// No description provided for @soundscapeSaveMixMessage.
  ///
  /// In en, this message translates to:
  /// **'Give your mix a name.'**
  String get soundscapeSaveMixMessage;

  /// No description provided for @soundscapeRenameMixTitle.
  ///
  /// In en, this message translates to:
  /// **'Rename mix'**
  String get soundscapeRenameMixTitle;

  /// No description provided for @soundscapeRenameMixMessage.
  ///
  /// In en, this message translates to:
  /// **'Give this mix a new name.'**
  String get soundscapeRenameMixMessage;

  /// The field for a saved mix's name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get soundscapeMixNameLabel;

  /// Saves the mix under the name typed.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get soundscapeMixNameSave;

  /// No description provided for @soundscapeMixRename.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get soundscapeMixRename;

  /// No description provided for @soundscapeMixDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get soundscapeMixDelete;

  /// No description provided for @soundscapeMixDeleted.
  ///
  /// In en, this message translates to:
  /// **'Mix deleted.'**
  String get soundscapeMixDeleted;

  /// Takes the deleted mix back.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get soundscapeUndo;

  /// No description provided for @soundscapeMixNotDeleted.
  ///
  /// In en, this message translates to:
  /// **'Could not delete the mix.'**
  String get soundscapeMixNotDeleted;

  /// Save mix when the most saved mixes are kept.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, other{You have {count} saved mixes. Delete one to save another.}}'**
  String soundscapeMixesFull(int count);

  /// What a long press on a saved mix's chip offers, for screen readers.
  ///
  /// In en, this message translates to:
  /// **'Rename or delete'**
  String get soundscapeMixOptionsHint;

  /// No description provided for @subscriptionPlanMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get subscriptionPlanMonthly;

  /// No description provided for @subscriptionPlanYearly.
  ///
  /// In en, this message translates to:
  /// **'Yearly'**
  String get subscriptionPlanYearly;

  /// No description provided for @subscriptionPlanLifetime.
  ///
  /// In en, this message translates to:
  /// **'Lifetime'**
  String get subscriptionPlanLifetime;

  /// A price billed each month: $7.99/month.
  ///
  /// In en, this message translates to:
  /// **'{price}/month'**
  String subscriptionPerMonth(String price);

  /// A price billed each year: $39.99/year.
  ///
  /// In en, this message translates to:
  /// **'{price}/year'**
  String subscriptionPerYear(String price);

  /// No description provided for @subscriptionTitle.
  ///
  /// In en, this message translates to:
  /// **'Get GoodNight'**
  String get subscriptionTitle;

  /// No description provided for @subscriptionTitleTrial.
  ///
  /// In en, this message translates to:
  /// **'Try GoodNight free'**
  String get subscriptionTitleTrial;

  /// No description provided for @subscriptionSubscribe.
  ///
  /// In en, this message translates to:
  /// **'Subscribe'**
  String get subscriptionSubscribe;

  /// The paywall's button for a plan with a free trial; price is zero in the plan's currency: Try for $0.
  ///
  /// In en, this message translates to:
  /// **'Try for {price}'**
  String subscriptionTryFor(String price);

  /// Under the paywall's button; price is shown bold: $7.99/month.
  ///
  /// In en, this message translates to:
  /// **'{price}. Renews monthly until cancelled.'**
  String subscriptionTermsMonthly(String price);

  /// Under the paywall's button; price is shown bold: $39.99/year.
  ///
  /// In en, this message translates to:
  /// **'{price}. Renews yearly until cancelled.'**
  String subscriptionTermsYearly(String price);

  /// Under the paywall's button; trial is the trial's length (7 days), price is shown bold: $7.99/month.
  ///
  /// In en, this message translates to:
  /// **'{trial} free, then {price}. Renews monthly until cancelled.'**
  String subscriptionTermsTrialMonthly(String trial, String price);

  /// Under the paywall's button; trial is the trial's length (7 days), price is shown bold: $39.99/year.
  ///
  /// In en, this message translates to:
  /// **'{trial} free, then {price}. Renews yearly until cancelled.'**
  String subscriptionTermsTrialYearly(String trial, String price);

  /// A free trial's length.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day} other{{count} days}}'**
  String subscriptionDays(int count);

  /// A free trial's length.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 week} other{{count} weeks}}'**
  String subscriptionWeeks(int count);

  /// A free trial's length.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 month} other{{count} months}}'**
  String subscriptionMonths(int count);

  /// A free trial's length.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 year} other{{count} years}}'**
  String subscriptionYears(int count);

  /// A plan's chip; trial is the trial's length: 7 days free.
  ///
  /// In en, this message translates to:
  /// **'{trial} free'**
  String subscriptionTrialChip(String trial);

  /// Beside a plan's price when another plan has a free trial.
  ///
  /// In en, this message translates to:
  /// **'no trial'**
  String get subscriptionNoTrial;

  /// No description provided for @subscriptionToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get subscriptionToday;

  /// No description provided for @subscriptionTodayFree.
  ///
  /// In en, this message translates to:
  /// **'Full access, free'**
  String get subscriptionTodayFree;

  /// A day of the free trial, counted from today as day 1.
  ///
  /// In en, this message translates to:
  /// **'Day {day}'**
  String subscriptionDay(int day);

  /// No description provided for @subscriptionReminderLine.
  ///
  /// In en, this message translates to:
  /// **'We remind you two days before it ends'**
  String get subscriptionReminderLine;

  /// No description provided for @subscriptionCheckDate.
  ///
  /// In en, this message translates to:
  /// **'Check the date in Settings'**
  String get subscriptionCheckDate;

  /// No description provided for @subscriptionChargeLine.
  ///
  /// In en, this message translates to:
  /// **'{price} starts, unless you cancel'**
  String subscriptionChargeLine(String price);

  /// No description provided for @subscriptionTodayPaid.
  ///
  /// In en, this message translates to:
  /// **'{price}, full access'**
  String subscriptionTodayPaid(String price);

  /// No description provided for @subscriptionEveryMonth.
  ///
  /// In en, this message translates to:
  /// **'Every month'**
  String get subscriptionEveryMonth;

  /// No description provided for @subscriptionEveryYear.
  ///
  /// In en, this message translates to:
  /// **'Every year'**
  String get subscriptionEveryYear;

  /// No description provided for @subscriptionRenewsLine.
  ///
  /// In en, this message translates to:
  /// **'{price} renews, until you cancel'**
  String subscriptionRenewsLine(String price);

  /// No description provided for @subscriptionNothingBefore.
  ///
  /// In en, this message translates to:
  /// **'Cancel any time. Nothing is charged before day {day}.'**
  String subscriptionNothingBefore(int day);

  /// No description provided for @subscriptionCancelInSettings.
  ///
  /// In en, this message translates to:
  /// **'Cancel any time in Settings.'**
  String get subscriptionCancelInSettings;

  /// A free trial named by its length, put in subscriptionTrialElsewhere.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{free day} other{{count}-day free trial}}'**
  String subscriptionFreeDays(int count);

  /// A free trial named by its length, put in subscriptionTrialElsewhere.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{free week} other{{count}-week free trial}}'**
  String subscriptionFreeWeeks(int count);

  /// A free trial named by its length, put in subscriptionTrialElsewhere.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{free month} other{{count}-month free trial}}'**
  String subscriptionFreeMonths(int count);

  /// A free trial named by its length, put in subscriptionTrialElsewhere.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{free year} other{{count}-year free trial}}'**
  String subscriptionFreeYears(int count);

  /// The picked plan has no free trial and another has. trial is the trial's name (free week), trialPlan that plan's name (Yearly), plan the picked plan's name (Monthly).
  ///
  /// In en, this message translates to:
  /// **'The {trial} comes with {trialPlan}. {plan} starts today at {price}.'**
  String subscriptionTrialElsewhere(
    String trial,
    String trialPlan,
    String plan,
    String price,
  );

  /// The picked plan has no free time and another has a lapsed subscriber's win-back offer. trialPlan is that plan's name (Yearly), length its free time (1 month), plan the picked plan's name (Monthly).
  ///
  /// In en, this message translates to:
  /// **'{trialPlan} comes with {length} free. {plan} starts today at {price}.'**
  String subscriptionWinBackElsewhere(
    String trialPlan,
    String length,
    String plan,
    String price,
  );

  /// No description provided for @subscriptionShieldTitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing charged'**
  String get subscriptionShieldTitle;

  /// Under subscriptionShieldTitle.
  ///
  /// In en, this message translates to:
  /// **'before day {day}'**
  String subscriptionShieldLine(int day);

  /// No description provided for @subscriptionShieldCancelTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get subscriptionShieldCancelTitle;

  /// Under subscriptionShieldCancelTitle: Cancel any time.
  ///
  /// In en, this message translates to:
  /// **'any time'**
  String get subscriptionShieldCancelLine;

  /// price is shown bold: $39.99/year.
  ///
  /// In en, this message translates to:
  /// **'Free until day {day}, then {price} unless you cancel. We remind you on day {reminder}.'**
  String subscriptionShieldRemind(int day, String price, int reminder);

  /// price is shown bold: $39.99/year.
  ///
  /// In en, this message translates to:
  /// **'Free until day {day}, then {price} unless you cancel. Check the date in Settings.'**
  String subscriptionShieldCheckDate(int day, String price);

  /// price is shown bold: $39.99/year.
  ///
  /// In en, this message translates to:
  /// **'Free until day {day}, then {price} unless you cancel.'**
  String subscriptionShieldFree(int day, String price);

  /// price is shown bold: $7.99.
  ///
  /// In en, this message translates to:
  /// **'{price} today, then every month until you cancel.'**
  String subscriptionShieldMonthly(String price);

  /// price is shown bold: $39.99.
  ///
  /// In en, this message translates to:
  /// **'{price} today, then every year until you cancel.'**
  String subscriptionShieldYearly(String price);

  /// No description provided for @subscriptionNothingToRestore.
  ///
  /// In en, this message translates to:
  /// **'No subscription found to restore.'**
  String get subscriptionNothingToRestore;

  /// No description provided for @subscriptionNotEntitled.
  ///
  /// In en, this message translates to:
  /// **'Your purchase went through but is not active yet. Try Restore.'**
  String get subscriptionNotEntitled;

  /// No description provided for @subscriptionPending.
  ///
  /// In en, this message translates to:
  /// **'Waiting for approval. GoodNight opens once it is approved.'**
  String get subscriptionPending;

  /// No description provided for @subscriptionOffline.
  ///
  /// In en, this message translates to:
  /// **'You\'re offline. Connect and try again.'**
  String get subscriptionOffline;

  /// No description provided for @subscriptionStoreUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Purchases aren\'t available on this device.'**
  String get subscriptionStoreUnavailable;

  /// No description provided for @subscriptionPlanUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This plan isn\'t available right now.'**
  String get subscriptionPlanUnavailable;

  /// No description provided for @subscriptionAlreadyOwned.
  ///
  /// In en, this message translates to:
  /// **'You already have this plan. Try Restore.'**
  String get subscriptionAlreadyOwned;

  /// No description provided for @subscriptionFailed.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Try again.'**
  String get subscriptionFailed;

  /// No description provided for @subscriptionFinishFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not finish. Try again.'**
  String get subscriptionFinishFailed;

  /// No description provided for @subscriptionTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get subscriptionTryAgain;

  /// Over the paywall's title when it ends onboarding.
  ///
  /// In en, this message translates to:
  /// **'Last step'**
  String get subscriptionLastStep;

  /// No description provided for @subscriptionLoadFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load the plans'**
  String get subscriptionLoadFailedTitle;

  /// No description provided for @subscriptionLoadFailedMessage.
  ///
  /// In en, this message translates to:
  /// **'Check your connection and try again.'**
  String get subscriptionLoadFailedMessage;

  /// No description provided for @subscriptionRestore.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get subscriptionRestore;

  /// No description provided for @subscriptionRestoring.
  ///
  /// In en, this message translates to:
  /// **'Restoring…'**
  String get subscriptionRestoring;

  /// No description provided for @subscriptionTerms.
  ///
  /// In en, this message translates to:
  /// **'Terms'**
  String get subscriptionTerms;

  /// No description provided for @subscriptionPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get subscriptionPrivacy;

  /// The notification channel's name in the phone's settings.
  ///
  /// In en, this message translates to:
  /// **'Free period reminder'**
  String get subscriptionReminderChannel;

  /// No description provided for @subscriptionReminderChannelInfo.
  ///
  /// In en, this message translates to:
  /// **'A note two days before your free period ends.'**
  String get subscriptionReminderChannelInfo;

  /// No description provided for @subscriptionReminderTitle.
  ///
  /// In en, this message translates to:
  /// **'Your free period ends in two days'**
  String get subscriptionReminderTitle;

  /// No description provided for @subscriptionReminderBody.
  ///
  /// In en, this message translates to:
  /// **'Nothing is charged if you cancel today.'**
  String get subscriptionReminderBody;

  /// Settings' subscription row; plan is the plan's name: GoodNight Yearly.
  ///
  /// In en, this message translates to:
  /// **'GoodNight {plan}'**
  String subscriptionRowTitle(String plan);

  /// No description provided for @subscriptionEnds.
  ///
  /// In en, this message translates to:
  /// **'Ends {date}'**
  String subscriptionEnds(String date);

  /// No description provided for @subscriptionFreeUntil.
  ///
  /// In en, this message translates to:
  /// **'Free until {date}'**
  String subscriptionFreeUntil(String date);

  /// No description provided for @subscriptionFreeUntilThen.
  ///
  /// In en, this message translates to:
  /// **'Free until {date}, then {price}'**
  String subscriptionFreeUntilThen(String date, String price);

  /// No description provided for @subscriptionRenews.
  ///
  /// In en, this message translates to:
  /// **'Renews {date}'**
  String subscriptionRenews(String date);

  /// No description provided for @subscriptionRenewsAt.
  ///
  /// In en, this message translates to:
  /// **'Renews {date} at {price}'**
  String subscriptionRenewsAt(String date, String price);

  /// No description provided for @subscriptionBillingIssue.
  ///
  /// In en, this message translates to:
  /// **'Your store couldn\'t take the last payment. Update it in Manage subscription.'**
  String get subscriptionBillingIssue;

  /// No description provided for @subscriptionManageFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open your store\'s subscriptions.'**
  String get subscriptionManageFailed;

  /// No description provided for @subscriptionSection.
  ///
  /// In en, this message translates to:
  /// **'Subscription'**
  String get subscriptionSection;

  /// No description provided for @subscriptionManage.
  ///
  /// In en, this message translates to:
  /// **'Manage subscription'**
  String get subscriptionManage;

  /// No description provided for @subscriptionDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'You have an active subscription'**
  String get subscriptionDeleteTitle;

  /// No description provided for @subscriptionDeleteMessage.
  ///
  /// In en, this message translates to:
  /// **'Deleting your account doesn\'t cancel it. Your store keeps billing until you cancel it there.'**
  String get subscriptionDeleteMessage;

  /// No description provided for @subscriptionDeleteContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue to delete'**
  String get subscriptionDeleteContinue;

  /// The paywall's button for a win-back offer of count free days.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Start free day} other{Start {count} free days}}'**
  String subscriptionStartFreeDays(int count);

  /// The paywall's button for a win-back offer of count free weeks.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Start free week} other{Start {count} free weeks}}'**
  String subscriptionStartFreeWeeks(int count);

  /// The paywall's button for a win-back offer of count free months.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Start free month} other{Start {count} free months}}'**
  String subscriptionStartFreeMonths(int count);

  /// The paywall's button for a win-back offer of count free years.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Start free year} other{Start {count} free years}}'**
  String subscriptionStartFreeYears(int count);

  /// Today's line on the paywall's timeline for a win-back offer of count free days.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Full access, free for a day} other{Full access, free for {count} days}}'**
  String subscriptionTodayFreeDays(int count);

  /// Today's line on the paywall's timeline for a win-back offer of count free weeks.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Full access, free for a week} other{Full access, free for {count} weeks}}'**
  String subscriptionTodayFreeWeeks(int count);

  /// Today's line on the paywall's timeline for a win-back offer of count free months.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Full access, free for a month} other{Full access, free for {count} months}}'**
  String subscriptionTodayFreeMonths(int count);

  /// Today's line on the paywall's timeline for a win-back offer of count free years.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Full access, free for a year} other{Full access, free for {count} years}}'**
  String subscriptionTodayFreeYears(int count);

  /// The yearly plan's chip for a lapsed subscriber's win-back offer; length is the free time: 1 month.
  ///
  /// In en, this message translates to:
  /// **'Welcome back · {length} free'**
  String subscriptionWinBackChip(String length);

  /// Under the timeline of a win-back offer; date is the charge's date: 12 Jan. A short date may end in a period (de 12. Jan., fr 12 janv.): keep it from ending the sentence.
  ///
  /// In en, this message translates to:
  /// **'Cancel any time. Nothing is charged before {date}.'**
  String subscriptionNothingBeforeDate(String date);

  /// Under Nothing charged on the shield of a win-back offer; date: 12 Jan.
  ///
  /// In en, this message translates to:
  /// **'before {date}'**
  String subscriptionShieldLineDate(String date);

  /// Under the shield of a win-back offer; price is shown bold: $39.99/year; date and reminder are dates: 12 Jan, 11 Jan. A short date may end in a period (de 11. Jan., fr 11 janv.): keep it from ending the sentence.
  ///
  /// In en, this message translates to:
  /// **'Free until {date}, then {price} unless you cancel. We remind you on {reminder}.'**
  String subscriptionShieldRemindDate(
    String date,
    String price,
    String reminder,
  );

  /// Under the shield of a win-back offer with notifications off; price is shown bold: $39.99/year; date: 12 Jan.
  ///
  /// In en, this message translates to:
  /// **'Free until {date}, then {price} unless you cancel. Check the date in Settings.'**
  String subscriptionShieldCheckSettingsDate(String date, String price);

  /// Under the shield of a win-back offer too short for a reminder; price is shown bold: $39.99/year; date: 12 Jan.
  ///
  /// In en, this message translates to:
  /// **'Free until {date}, then {price} unless you cancel.'**
  String subscriptionShieldFreeDate(String date, String price);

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

  /// No description provided for @tonightGoodMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get tonightGoodMorning;

  /// No description provided for @tonightGoodAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon'**
  String get tonightGoodAfternoon;

  /// No description provided for @tonightGoodEvening.
  ///
  /// In en, this message translates to:
  /// **'Good evening'**
  String get tonightGoodEvening;

  /// No description provided for @tonightCheckIn.
  ///
  /// In en, this message translates to:
  /// **'Check in'**
  String get tonightCheckIn;

  /// No description provided for @tonightSeeNight.
  ///
  /// In en, this message translates to:
  /// **'See my night'**
  String get tonightSeeNight;

  /// No description provided for @tonightStartSleep.
  ///
  /// In en, this message translates to:
  /// **'Start sleep'**
  String get tonightStartSleep;

  /// Where the nights come from; source is the health store: Apple Health.
  ///
  /// In en, this message translates to:
  /// **'Apple Watch · via {source}'**
  String tonightSourceAppleWatch(String source);

  /// Where the nights come from; source is the health store: Health Connect.
  ///
  /// In en, this message translates to:
  /// **'Your watch · via {source}'**
  String tonightSourceWatch(String source);

  /// No description provided for @tonightTitle.
  ///
  /// In en, this message translates to:
  /// **'Tonight'**
  String get tonightTitle;

  /// Last night's sleep score, 0 to 100.
  ///
  /// In en, this message translates to:
  /// **'Last night {score}'**
  String tonightLastNightScore(int score);

  /// A link inside tonightNoPhoneWatch and tonightNoPhoneJournal.
  ///
  /// In en, this message translates to:
  /// **'Allow the microphone'**
  String get tonightAllowMicrophone;

  /// link is tonightAllowMicrophone, shown as a link.
  ///
  /// In en, this message translates to:
  /// **'Your nights come from your watch. {link} to measure with the phone too.'**
  String tonightNoPhoneWatch(String link);

  /// link is tonightAllowMicrophone, shown as a link.
  ///
  /// In en, this message translates to:
  /// **'Your nights come from the Journal. {link} to measure with the phone.'**
  String tonightNoPhoneJournal(String link);

  /// No description provided for @tonightLastNight.
  ///
  /// In en, this message translates to:
  /// **'Last night'**
  String get tonightLastNight;

  /// When last night began and ended: 23:10 – 07:02.
  ///
  /// In en, this message translates to:
  /// **'{start} – {end}'**
  String tonightTimeRange(String start, String end);

  /// Under a duration: 7 h 5 min asleep.
  ///
  /// In en, this message translates to:
  /// **'asleep'**
  String get tonightAsleep;

  /// Under a duration: 7 h 5 min in bed.
  ///
  /// In en, this message translates to:
  /// **'in bed'**
  String get tonightInBed;

  /// Under a duration: 12 min to fall asleep.
  ///
  /// In en, this message translates to:
  /// **'to fall asleep'**
  String get tonightToFallAsleep;

  /// No description provided for @tonightEstimated.
  ///
  /// In en, this message translates to:
  /// **'Estimated from the phone'**
  String get tonightEstimated;

  /// Shown when the wake or bed time picked on the Tonight card could not be saved.
  ///
  /// In en, this message translates to:
  /// **'Could not save your sleep targets.'**
  String get tonightTargetsSaveFailed;

  /// Title of the sheet with the time wheel opened from the Tonight card's bed time.
  ///
  /// In en, this message translates to:
  /// **'Bed time'**
  String get tonightBedSheetTitle;

  /// Under the wheel while its bed gives a sleep goal that is not offered: the earliest and the latest bed for the wake time.
  ///
  /// In en, this message translates to:
  /// **'The bed time must be between {earliest} and {latest}.'**
  String tonightBedOutOfRange(String earliest, String latest);

  /// No description provided for @tonightSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get tonightSave;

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

  /// Under the wheel while the alarm's time cannot ring: it is too long after the night starts. latest: a clock time, the latest that rings in a night started now.
  ///
  /// In en, this message translates to:
  /// **'{hours, plural, =1{Can ring at most 1 hour after you start. The latest time now is {latest}.} other{Can ring at most {hours} hours after you start. The latest time now is {latest}.}}'**
  String trackedNightWakeTooLate(int hours, String latest);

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

  /// Told when the report of a night closes that was not kept: its day (Mon 21 Dec) holds another one, which stays. Kept as in Keep it.
  ///
  /// In en, this message translates to:
  /// **'Not kept: {day} already has a night'**
  String trackedNightNotKept(String day);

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
  bool isSupported(Locale locale) => <String>[
    'ar',
    'ca',
    'cs',
    'da',
    'de',
    'el',
    'en',
    'es',
    'fi',
    'fr',
    'he',
    'hi',
    'hr',
    'hu',
    'id',
    'it',
    'ja',
    'ko',
    'ms',
    'nb',
    'nl',
    'pl',
    'pt',
    'ro',
    'ru',
    'sk',
    'sv',
    'th',
    'tr',
    'uk',
    'vi',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+script codes are specified.
  switch (locale.languageCode) {
    case 'zh':
      {
        switch (locale.scriptCode) {
          case 'Hans':
            return AppLocalizationsZhHans();
        }
        break;
      }
  }

  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'zh':
      {
        switch (locale.countryCode) {
          case 'TW':
            return AppLocalizationsZhTw();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'ca':
      return AppLocalizationsCa();
    case 'cs':
      return AppLocalizationsCs();
    case 'da':
      return AppLocalizationsDa();
    case 'de':
      return AppLocalizationsDe();
    case 'el':
      return AppLocalizationsEl();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fi':
      return AppLocalizationsFi();
    case 'fr':
      return AppLocalizationsFr();
    case 'he':
      return AppLocalizationsHe();
    case 'hi':
      return AppLocalizationsHi();
    case 'hr':
      return AppLocalizationsHr();
    case 'hu':
      return AppLocalizationsHu();
    case 'id':
      return AppLocalizationsId();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'ms':
      return AppLocalizationsMs();
    case 'nb':
      return AppLocalizationsNb();
    case 'nl':
      return AppLocalizationsNl();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'ro':
      return AppLocalizationsRo();
    case 'ru':
      return AppLocalizationsRu();
    case 'sk':
      return AppLocalizationsSk();
    case 'sv':
      return AppLocalizationsSv();
    case 'th':
      return AppLocalizationsTh();
    case 'tr':
      return AppLocalizationsTr();
    case 'uk':
      return AppLocalizationsUk();
    case 'vi':
      return AppLocalizationsVi();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
