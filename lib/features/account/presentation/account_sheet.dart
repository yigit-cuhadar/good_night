import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_auth/forge_auth.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_purchases/forge_purchases.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/router.dart';
import '../../../core/design/design.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/widgets/widgets.dart';
import '../../analytics/domain/analytics.dart';
import '../../backup/presentation/last_backup_cubit.dart';
import '../../subscription/presentation/subscription_settings_cubit.dart';
import '../../subscription/presentation/subscription_settings_section.dart';
import 'delete_account.dart';

/// The small Account link of the paywall and of the consent an account
/// owes, which keep it out of Settings: opens [showAccountSheet].
class AccountLink extends StatelessWidget {
  const AccountLink({super.key});

  @override
  Widget build(BuildContext context) => GnSmallLink(
    label: context.l10n.accountSettingsAccount,
    onTap: () => showAccountSheet(context),
  );
}

/// The Account of the paywall or the consent owed, for a signed-in user
/// they keep out of Settings (App Review 5.1.1(v)): Settings' account card
/// and Delete account in a sheet. It closes when the user changes (signing out starts a new
/// guest); Delete account opens Settings' page over it.
Future<void> showAccountSheet(BuildContext context) {
  final router = GoRouter.of(context);
  return presentGnSheet<void>(
    context,
    builder: (_) => MultiBlocProvider(
      providers: [
        BlocProvider.value(value: sl<EntitlementCubit>()),
        BlocProvider(create: (_) => sl<SubscriptionSettingsCubit>()),
      ],
      child: _AccountSheet(router: router),
    ),
  );
}

class _AccountSheet extends StatelessWidget {
  const _AccountSheet({required this.router});

  final GoRouter router;

  static String? _uid(AuthState state) =>
      state is Authenticated ? state.user.id : null;

  @override
  Widget build(BuildContext context) => BlocListener<AuthCubit, AuthState>(
    listenWhen: (before, now) => _uid(before) != _uid(now),
    listener: (context, _) => Navigator.pop(context),
    child: GnBottomSheet(
      title: context.l10n.accountSettingsAccount,
      onClose: () => Navigator.pop(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SignedInAccountCard(),
          const SizedBox(height: GnSpace.md),
          GnListCard(
            children: [
              DeleteAccountRow(
                onTap: () async {
                  if (!await confirmDeleteWithSubscription(context) ||
                      !context.mounted) {
                    return;
                  }
                  Navigator.pop(context);
                  unawaited(router.push(Routes.accountDelete));
                },
              ),
            ],
          ),
        ],
      ),
    ),
  );
}

/// Settings' card of a signed-in account: its email, how it signed in and
/// when the last backup ran, and Sign out, which starts a new guest.
/// Nothing for a guest. Needs `AuthCubit` and `Analytics` above it.
class SignedInAccountCard extends StatelessWidget {
  const SignedInAccountCard({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.select((AuthCubit auth) => auth.user);
    if (user == null || user.isAnonymous) return const SizedBox.shrink();
    final method = _methods
        .where((m) => user.signInMethods.contains(m.$1))
        .firstOrNull;
    return GnListCard(
      children: [
        BlocProvider(
          create: (_) => sl<LastBackupCubit>(),
          child: BlocBuilder<LastBackupCubit, LastBackupState>(
            builder: (context, backup) => GnListRow(
              icon: method?.$2 ?? GnIcons.mail,
              title: user.email ?? context.l10n.accountSignedIn,
              singleLine: true,
              subtitle: backup.text(context.l10n),
              value: switch (method?.$1) {
                null => null,
                // Names, not translated.
                SignInMethod.apple => 'Apple',
                SignInMethod.google => 'Google',
                SignInMethod.email => context.l10n.accountMethodEmail,
              },
            ),
          ),
        ),
        const _SignOutRow(),
      ],
    );
  }

  static const _methods = [
    (SignInMethod.apple, GnIcons.apple),
    (SignInMethod.google, GnIcons.google),
    (SignInMethod.email, GnIcons.mail),
  ];
}

/// Signs out once: the page stays until the new guest is created (the
/// router's `isUserChanging`), the row disabled meanwhile, as a second
/// sign-out could end that guest's session. Failed, it can be tried again.
class _SignOutRow extends StatefulWidget {
  const _SignOutRow();

  @override
  State<_SignOutRow> createState() => _SignOutRowState();
}

class _SignOutRowState extends State<_SignOutRow> {
  bool _signingOut = false;

  Future<void> _signOut() async {
    setState(() => _signingOut = true);
    // Logged before, under the account signing out.
    unawaited(context.read<Analytics>().signOut());
    final result = await context.read<AuthCubit>().signOut();
    if (mounted && !result.isOk) setState(() => _signingOut = false);
  }

  @override
  Widget build(BuildContext context) => GnListRow(
    title: context.l10n.accountSignOut,
    enabled: !_signingOut,
    onTap: _signOut,
  );
}
