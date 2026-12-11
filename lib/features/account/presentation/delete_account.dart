import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_account/forge_account.dart';
import 'package:forge_auth/forge_auth.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/design/design.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/widgets/widgets.dart';

/// The delete-account page's text from the app's strings, with what this
/// app's server deletes and that the store keeps billing (SPEC › Feature
/// notes › Paywall).
DeleteAccountStrings localizedDeleteAccountStrings(AppLocalizations l10n) =>
    DeleteAccountStrings(
      removes: (email) => [
        l10n.accountDeleteRemovesData,
        if (email != null) l10n.accountDeleteRemovesSignIn(email),
      ],
      notes: [l10n.accountDeleteSubscriptionNote],
      title: l10n.accountDeleteTitle,
      guestTitle: l10n.accountDeleteGuestTitle,
      intro: l10n.accountDeleteIntro,
      after: l10n.accountDeleteAfter,
      almostDone: l10n.accountDeleteAlmostDone,
      finish: l10n.accountDeleteFinish,
      confirmTitle: l10n.accountDeleteConfirmTitle,
      confirmBody: l10n.accountDeleteConfirmBody,
      confirmAppleBody: l10n.accountDeleteConfirmAppleBody,
      confirm: l10n.accountDeleteConfirm,
      cancel: l10n.commonCancel,
      signInTitle: l10n.accountDeleteSignInTitle,
      passwordBody: l10n.accountDeletePasswordBody,
      signInBody: l10n.accountDeleteSignInBody,
      signInGoogleBody: l10n.accountDeleteSignInGoogleBody,
      signInAppleBody: l10n.accountDeleteSignInAppleBody,
      signInOr: l10n.accountDeleteSignInOr,
      password: l10n.authPassword,
      continueWithGoogle: l10n.authContinueWithGoogle,
      continueWithApple: l10n.authContinueWithApple,
      signingIn: l10n.authSigningIn,
      unavailable: l10n.accountDeleteUnavailable,
      offline: l10n.accountDeleteOffline,
      passwordWrong: l10n.accountDeletePasswordWrong,
      otherAccount: l10n.accountDeleteOtherAccount,
      tooManyRequests: l10n.accountDeleteTooManyRequests,
      failed: l10n.accountDeleteFailed,
    );

/// forge_account's privacy text from the app's strings.
PrivacyStrings localizedPrivacyStrings(AppLocalizations l10n) => PrivacyStrings(
  title: l10n.accountPrivacyTitle,
  shareUsage: l10n.accountPrivacyShareUsage,
  shareUsageInfo: l10n.accountPrivacyShareUsageInfo,
  policy: l10n.accountPrivacyPolicy,
  saveFailed: l10n.accountPrivacySaveFailed,
);

extension AccountStringsContext on BuildContext {
  /// The delete-account page's text in the app's language.
  DeleteAccountStrings get deleteAccountStrings =>
      localizedDeleteAccountStrings(l10n);

  /// The privacy text in the app's language.
  PrivacyStrings get privacyStrings => localizedPrivacyStrings(l10n);
}

/// The settings row opening the delete-account page, worded for a guest
/// ("Delete my data") or an account. Needs `AuthCubit` above it.
class DeleteAccountRow extends StatelessWidget {
  const DeleteAccountRow({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final guest = context.select(
      (AuthCubit auth) => auth.user?.isAnonymous ?? false,
    );
    return GnListRow(
      icon: GnIcons.trash,
      title: guest
          ? context.deleteAccountStrings.guestTitle
          : context.deleteAccountStrings.title,
      destructive: true,
      onTap: onTap,
    );
  }
}
