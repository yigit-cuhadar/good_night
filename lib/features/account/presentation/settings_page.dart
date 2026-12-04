import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_account/forge_account.dart';
import 'package:forge_auth/forge_auth.dart';
import 'package:forge_support/forge_support.dart';
import 'package:forge_ui/forge_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/router.dart';
import 'delete_account.dart';

/// Settings: the account (linking a guest, or signing out), Help &
/// feedback, the analytics consent switch and the privacy policy, then
/// deleting the account. Needs `ConsentCubit` and `AuthCubit` above it.
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const ForgeAppBar(title: 'Settings'),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(Gap.md, Gap.xs, Gap.md, Gap.md),
        children: [
          SettingsColumn(
            children: [
              const _AccountCard(),
              PrivacySection(
                strings: const PrivacyStrings(),
                leading: [
                  ListRow(
                    title: const FeedbackStrings().title,
                    end: ListRowEnd.chevron,
                    onTap: () => context.push(Routes.feedback),
                  ),
                ],
                // Placeholder until the app has its privacy policy.
                onPolicy: () {},
              ),
              ListRowCard(
                children: [
                  DeleteAccountRow(
                    onTap: () => context.push(Routes.accountDelete),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// A guest is offered to keep their nights in an account or to sign in to
/// one they have; a signed-in user sees their email and can sign out, which
/// starts a new guest.
class _AccountCard extends StatelessWidget {
  const _AccountCard();

  @override
  Widget build(BuildContext context) {
    final user = context.select((AuthCubit auth) => auth.user);
    if (user == null) return const SizedBox.shrink();
    if (user.isAnonymous) {
      return ListRowCard(
        children: [
          ListRow(
            title: 'Create an account',
            end: ListRowEnd.chevron,
            onTap: () => showLinkAccountSheet(
              context,
              title: 'Keep your nights',
              message: 'An account keeps your nights if you change phones.',
              onUseEmail: () => context.push(Routes.auth),
              providers: socialProviders,
            ),
          ),
          ListRow(
            title: 'Sign in',
            end: ListRowEnd.chevron,
            onTap: () => context.push(Routes.signIn),
          ),
        ],
      );
    }
    return ListRowCard(
      children: [
        ListRow(title: user.email ?? 'Signed in'),
        ListRow(title: 'Sign out', onTap: context.read<AuthCubit>().signOut),
      ],
    );
  }
}
