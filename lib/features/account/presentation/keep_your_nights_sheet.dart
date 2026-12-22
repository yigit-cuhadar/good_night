import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_auth/forge_auth.dart';
import 'package:forge_core/forge_core.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/router.dart';
import '../../../core/design/design.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/widgets/widgets.dart';
import 'auth_strings.dart';

/// Settings' Create an account (GoodNight Studio › Account): Apple and
/// Google link the guest in place and close the sheet; an ID that already
/// has an account asks before signing in to it ([confirmReplaceGuest]).
/// Use email instead closes it and calls [onUseEmail].
Future<void> showKeepYourNightsSheet(
  BuildContext context, {
  required VoidCallback onUseEmail,
}) => presentGnSheet<void>(
  context,
  builder: (_) => BlocProvider(
    create: (_) => sl<AuthFormCubit>(),
    child: _KeepYourNights(onUseEmail: onUseEmail),
  ),
);

/// "Use your existing account?" over a guest's sign-in to an account that
/// exists; true when the user goes on.
Future<bool> confirmReplaceGuest(BuildContext context) async =>
    await showGnDialog<bool>(
      context,
      title: context.authStrings.replaceGuestTitle,
      message: context.authStrings.replaceGuestBody,
      actionsBuilder: (dialogContext) => [
        GnButton(
          label: context.authStrings.replaceGuestConfirm,
          fullWidth: true,
          onPressed: () => Navigator.pop(dialogContext, true),
        ),
        GnButton(
          label: context.authStrings.cancel,
          kind: GnButtonKind.text,
          onPressed: () => Navigator.pop(dialogContext, false),
        ),
      ],
    ) ??
    false;

class _KeepYourNights extends StatefulWidget {
  const _KeepYourNights({required this.onUseEmail});

  final VoidCallback onUseEmail;

  @override
  State<_KeepYourNights> createState() => _KeepYourNightsState();
}

class _KeepYourNightsState extends State<_KeepYourNights> {
  SocialProvider? _provider;

  Future<void> _confirm() async {
    final cubit = context.read<AuthFormCubit>();
    await confirmReplaceGuest(context)
        ? await cubit.confirmReplaceGuest()
        : cubit.cancelReplaceGuest();
  }

  VoidCallback? _signIn(SocialProvider provider, bool busy) => busy
      ? null
      : () {
          setState(() => _provider = provider);
          context.read<AuthFormCubit>().signInWith(provider);
        };

  @override
  Widget build(BuildContext context) =>
      BlocConsumer<AuthFormCubit, AuthFormState>(
        listenWhen: (previous, state) =>
            state.status != AuthFormStatus.idle || previous.isLoading,
        listener: (context, state) => switch (state.status) {
          AuthFormStatus.failure => showGnSnackbar(
            context,
            context.authStrings.linkFailed,
            kind: GnSnackbarKind.error,
          ),
          AuthFormStatus.confirmReplaceGuest => _confirm(),
          // Back to idle after loading: the sign-in went through.
          AuthFormStatus.idle => Navigator.pop(context),
          _ => null,
        },
        builder: (context, state) {
          final busy = state.isLoading;
          return GnBottomSheet(
            title: context.l10n.accountKeepNightsTitle,
            message: context.l10n.accountKeepNightsMessage,
            onClose: () => Navigator.pop(context),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: GnSpace.sm,
              children: [
                if (socialProviders.contains(SocialProvider.apple))
                  GnButton(
                    label: context.authStrings.continueWithApple,
                    kind: GnButtonKind.ink,
                    icon: GnIcons.apple,
                    fullWidth: true,
                    busy: busy && _provider == SocialProvider.apple,
                    onPressed: _signIn(SocialProvider.apple, busy),
                  ),
                GnButton(
                  label: context.authStrings.continueWithGoogle,
                  kind: GnButtonKind.secondary,
                  icon: GnIcons.google,
                  fullWidth: true,
                  busy: busy && _provider == SocialProvider.google,
                  onPressed: _signIn(SocialProvider.google, busy),
                ),
                GnButton(
                  label: context.authStrings.useEmail,
                  kind: GnButtonKind.text,
                  onPressed: busy
                      ? null
                      : () {
                          Navigator.pop(context);
                          widget.onUseEmail();
                        },
                ),
              ],
            ),
          );
        },
      );
}
