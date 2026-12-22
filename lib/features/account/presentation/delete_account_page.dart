import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_account/forge_account.dart';
import 'package:forge_auth/forge_auth.dart';
import 'package:forge_core/forge_core.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/design/design.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/mascot/puff.dart';
import '../../../core/widgets/widgets.dart';
import 'delete_account.dart';

/// Settings › Delete account (GoodNight Studio › Delete account), over
/// forge_account's [DeleteAccountCubit]: what goes, then one confirmation.
/// An account with Apple signs in with Apple again, whose sign-in is
/// revoked first (App Store rule); one whose sign-in is too old signs in
/// again with its password or provider. Only the sign-in left, the page
/// offers only to try again. Once deleted, the router shows Account
/// deleted. Needs `AuthCubit` above it.
class AccountDeletionPage extends StatelessWidget {
  const AccountDeletionPage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => sl<DeleteAccountCubit>(),
    child: const _DeleteAccountView(),
  );
}

class _DeleteAccountView extends StatelessWidget {
  const _DeleteAccountView();

  @override
  Widget build(BuildContext context) {
    final s = context.deleteAccountStrings;
    final gn = context.gn;
    final user = context.select((AuthCubit auth) => auth.user);
    final email = user == null || user.isAnonymous ? null : user.email;
    final title = user?.isAnonymous ?? true ? s.guestTitle : s.title;
    final muted = GnType.bodySm.copyWith(color: gn.inkMuted);
    return BlocConsumer<DeleteAccountCubit, DeleteAccountState>(
      listenWhen: (previous, current) => previous != current,
      listener: (context, state) {
        if (state.status == DeleteStatus.needsSignIn) {
          unawaited(_askSignIn(context, state.failure));
        } else if (state case DeleteAccountState(
          status: DeleteStatus.failed,
          :final failure?,
        )) {
          showGnSnackbar(
            context,
            _failureText(s, failure),
            kind: GnSnackbarKind.error,
          );
        }
      },
      builder: (context, state) {
        final partly = state.status == DeleteStatus.partlyDeleted;
        final deleting = state.status == DeleteStatus.deleting;
        final cubit = context.read<DeleteAccountCubit>();
        return PopScope(
          canPop: !partly && !deleting,
          child: Scaffold(
            body: SafeArea(
              child: Column(
                children: [
                  GnTopBar(
                    title: title,
                    onLeading: partly || deleting ? null : context.pop,
                  ),
                  Expanded(
                    child: ListView(
                      padding: const EdgeInsets.fromLTRB(
                        GnSpace.gutter,
                        GnSpace.md,
                        GnSpace.gutter,
                        GnSpace.lg,
                      ),
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          child: Text(
                            s.intro,
                            style: GnType.body.copyWith(color: gn.ink),
                          ),
                        ),
                        const SizedBox(height: GnSpace.md),
                        GnListCard(
                          children: [
                            for (final item in s.removes(email))
                              GnListRow(icon: GnIcons.check, title: item),
                          ],
                        ),
                        for (final note in [...s.notes, s.after]) ...[
                          const SizedBox(height: GnSpace.md),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 4),
                            child: Text(note, style: muted),
                          ),
                        ],
                        if (partly) ...[
                          const SizedBox(height: GnSpace.md),
                          GnBanner(
                            icon: GnIcons.info,
                            title: context.l10n.accountDeleteAlmostDoneTitle,
                            message: context.l10n.accountDeleteAlmostDoneBody,
                          ),
                        ],
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      GnSpace.gutter,
                      0,
                      GnSpace.gutter,
                      GnSpace.md,
                    ),
                    child: GnBottomControls(
                      child: GnButton(
                        label: partly ? s.finish : title,
                        kind: GnButtonKind.danger,
                        fullWidth: true,
                        busy: deleting,
                        onPressed: deleting
                            ? null
                            : partly
                            ? cubit.delete
                            : () => _confirm(context),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  /// "Delete everything?"; with Apple linked, then Apple's sign-in again.
  Future<void> _confirm(BuildContext context) async {
    final s = context.deleteAccountStrings;
    final cubit = context.read<DeleteAccountCubit>();
    final apple =
        context.read<AuthCubit>().user?.signInMethods.contains(
          SignInMethod.apple,
        ) ??
        false;
    final confirmed =
        await showGnDialog<bool>(
          context,
          art: const Puff(state: PuffState.concerned, size: 72),
          title: s.confirmTitle,
          message: s.confirmBody,
          actionsBuilder: (dialog) => [
            GnButton(
              label: s.confirm,
              kind: GnButtonKind.danger,
              fullWidth: true,
              onPressed: () => Navigator.pop(dialog, true),
            ),
            GnButton(
              label: s.cancel,
              kind: GnButtonKind.text,
              onPressed: () => Navigator.pop(dialog, false),
            ),
          ],
        ) ??
        false;
    if (!confirmed || !context.mounted) return;
    if (!apple) return cubit.delete();
    final answer = await presentGnSheet<Object>(
      context,
      builder: (_) => const _SignInAgain(
        password: false,
        providers: {SocialProvider.apple},
      ),
    );
    if (answer == SocialProvider.apple) await cubit.deleteWithApple();
  }

  /// The password, the linked providers, or both; a user with neither
  /// known is asked for the password.
  Future<void> _askSignIn(BuildContext context, Failure? failure) async {
    final s = context.deleteAccountStrings;
    final cubit = context.read<DeleteAccountCubit>();
    final methods =
        context.read<AuthCubit>().user?.signInMethods ?? const <SignInMethod>{};
    final providers = {
      if (methods.contains(SignInMethod.apple)) SocialProvider.apple,
      if (methods.contains(SignInMethod.google)) SocialProvider.google,
    };
    // A String is a password, a SocialProvider a provider to sign in with.
    final answer = await presentGnSheet<Object>(
      context,
      builder: (_) => _SignInAgain(
        password: methods.contains(SignInMethod.email) || providers.isEmpty,
        providers: providers,
        error: failure == null ? null : _failureText(s, failure),
      ),
    );
    switch (answer) {
      case final String password:
        await cubit.confirmPassword(password);
      case final SocialProvider provider:
        await cubit.confirmWithProvider(provider);
      default:
        cubit.cancel();
    }
  }

  static String _failureText(DeleteAccountStrings s, Failure failure) =>
      switch (failure) {
        DeletionUnavailableFailure() => s.unavailable,
        // Apple's codes are not a password's: only offline and another
        // account keep their own words.
        AppleRevokeFailure(cause: NetworkFailure()) => s.offline,
        AppleRevokeFailure(cause: AuthFailure(code: 'user-mismatch')) =>
          s.otherAccount,
        AppleRevokeFailure() => s.failed,
        NetworkFailure() => s.offline,
        AuthFailure(code: 'invalid-credential' || 'wrong-password') =>
          s.passwordWrong,
        AuthFailure(code: 'user-mismatch') => s.otherAccount,
        AuthFailure(code: 'too-many-requests') => s.tooManyRequests,
        _ => s.failed,
      };
}

/// "Confirm it's you": the password and Delete, and a button per linked
/// provider. Closes with the password or the provider picked.
class _SignInAgain extends StatefulWidget {
  const _SignInAgain({
    required this.password,
    required this.providers,
    this.error,
  });

  final bool password;
  final Set<SocialProvider> providers;

  /// Why the previous sign-in did not work.
  final String? error;

  @override
  State<_SignInAgain> createState() => _SignInAgainState();
}

class _SignInAgainState extends State<_SignInAgain> {
  final _password = TextEditingController();

  DeleteAccountStrings get _s => context.deleteAccountStrings;

  @override
  void dispose() {
    _password.dispose();
    super.dispose();
  }

  void _submit() {
    if (_password.text.isNotEmpty) Navigator.pop(context, _password.text);
  }

  @override
  Widget build(BuildContext context) {
    final providers = widget.providers;
    final message = widget.password
        ? _s.passwordBody
        : switch (providers.toList()) {
            [SocialProvider.google] => _s.signInGoogleBody,
            [SocialProvider.apple] => _s.signInAppleBody,
            _ => _s.signInBody,
          };
    return GnBottomSheet(
      title: _s.signInTitle,
      message: message,
      onClose: () => Navigator.pop(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: GnSpace.sm,
        children: [
          if (widget.password) ...[
            GnTextField(
              label: _s.password,
              controller: _password,
              obscureText: true,
              autofocus: true,
              autofillHints: const [AutofillHints.password],
              errorText: widget.error,
              onSubmitted: (_) => _submit(),
            ),
            GnButton(
              label: _s.confirm,
              kind: GnButtonKind.danger,
              fullWidth: true,
              onPressed: _submit,
            ),
          ] else if (widget.error case final error?)
            GnFieldError(error),
          if (providers.contains(SocialProvider.apple))
            GnButton(
              label: _s.continueWithApple,
              kind: GnButtonKind.ink,
              icon: GnIcons.apple,
              fullWidth: true,
              onPressed: () => Navigator.pop(context, SocialProvider.apple),
            ),
          if (providers.contains(SocialProvider.google))
            GnButton(
              label: _s.continueWithGoogle,
              kind: GnButtonKind.secondary,
              icon: GnIcons.google,
              fullWidth: true,
              onPressed: () => Navigator.pop(context, SocialProvider.google),
            ),
        ],
      ),
    );
  }
}
