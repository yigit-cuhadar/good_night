import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_account/forge_account.dart';
import 'package:forge_auth/forge_auth.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_purchases/forge_purchases.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/forge_theme.dart';
import '../../../app/router.dart';
import '../../../core/design/design.dart';
import '../../../core/widgets/widgets.dart';
import '../../alarm/presentation/alarm_settings_section.dart';
import '../../backup/presentation/last_backup_cubit.dart';
import '../../backup/presentation/night_data_cubit.dart';
import '../../backup/presentation/night_data_rows.dart';
import '../../haptics/presentation/haptics_settings_section.dart';
import '../../health/presentation/health_settings_section.dart';
import '../../night/presentation/sleep_settings_section.dart';
import '../../reminder/presentation/reminder_settings_section.dart';
import '../../sounds/presentation/sound_settings_section.dart';
import '../../subscription/presentation/subscription_settings_cubit.dart';
import '../../subscription/presentation/subscription_settings_section.dart';
import '../../sun/presentation/sun_settings_section.dart';
import 'delete_account.dart';

/// Settings (GoodNight Studio › Settings): the alarm, haptics, the bedtime
/// reminder, Health, Save clips with a refused microphone's banner, the
/// sun's times, the account (linking a guest, or signing out), the
/// subscription, Help and feedback, the analytics consent switch and the
/// privacy policy, exporting the nights, then deleting every night or the
/// account, which a renewing subscriber
/// is first told does not cancel the subscription. Needs `ConsentCubit`, `AuthCubit` and `SunCubit`
/// above it.
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) => MultiBlocProvider(
    providers: [
      BlocProvider.value(value: sl<EntitlementCubit>()),
      BlocProvider(create: (_) => sl<SubscriptionSettingsCubit>()..load()),
      BlocProvider(create: (_) => sl<NightDataCubit>()),
    ],
    child: const NightDataListener(child: _Settings()),
  );
}

class _Settings extends StatelessWidget {
  const _Settings();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            GnTopBar(title: 'Settings', onLeading: context.pop),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(
                  GnSpace.gutter,
                  GnSpace.xs,
                  GnSpace.gutter,
                  GnSpace.lg,
                ),
                children: [
                  const SleepSettingsSection(),
                  const SizedBox(height: GnSpace.md),
                  const AlarmSettingsSection(),
                  const SizedBox(height: GnSpace.md),
                  const HapticsSettingsSection(),
                  const SizedBox(height: GnSpace.md),
                  const ReminderSettingsSection(),
                  const SizedBox(height: GnSpace.md),
                  // Its own gap below: it shows nothing without a store.
                  const HealthSettingsSection(),
                  const SoundSettingsSection(),
                  const SizedBox(height: GnSpace.md),
                  const SunSettingsSection(),
                  const SizedBox(height: GnSpace.md),
                  const GnSectionLabel('Account'),
                  const SizedBox(height: GnSpace.sm),
                  const _AccountCard(),
                  // Its own gap above: it shows nothing without a subscription.
                  const SubscriptionSettingsSection(),
                  const SizedBox(height: GnSpace.md),
                  const GnSectionLabel('Help'),
                  const SizedBox(height: GnSpace.sm),
                  GnListCard(
                    children: [
                      GnListRow(
                        icon: GnIcons.chat,
                        title: 'Help and feedback',
                        onTap: () => context.push(Routes.feedback),
                      ),
                    ],
                  ),
                  if (!kReleaseMode) ...[
                    const SizedBox(height: GnSpace.md),
                    GnListCard(
                      children: [
                        GnListRow(
                          icon: GnIcons.mic,
                          title: 'Night capture (debug)',
                          onTap: () => context.push(Routes.captureDebug),
                        ),
                        GnListRow(
                          icon: GnIcons.alarm,
                          title: 'Alarm (debug)',
                          onTap: () => context.push(Routes.alarmDebug),
                        ),
                        GnListRow(
                          icon: GnIcons.star,
                          title: 'Fake store (debug)',
                          onTap: () => context.push(Routes.fakeStore),
                        ),
                      ],
                    ),
                  ],
                  const SizedBox(height: GnSpace.md),
                  const GnSectionLabel('Data and privacy'),
                  const SizedBox(height: GnSpace.sm),
                  const _PrivacyCard(),
                  const SizedBox(height: GnSpace.md),
                  GnListCard(
                    children: [
                      const DeleteAllNightsRow(),
                      DeleteAccountRow(
                        onTap: () async {
                          if (await confirmDeleteWithSubscription(context) &&
                              context.mounted) {
                            await context.push(Routes.accountDelete);
                          }
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// A guest is offered to keep their nights in an account or to sign in to
/// one they have; a signed-in user sees their email, how they signed in and
/// when the last backup ran, and can sign out, which starts a new guest.
class _AccountCard extends StatelessWidget {
  const _AccountCard();

  @override
  Widget build(BuildContext context) {
    final user = context.select((AuthCubit auth) => auth.user);
    if (user == null) return const SizedBox.shrink();
    if (user.isAnonymous) {
      return GnListCard(
        children: [
          // The link sheet is the package's, in Forge's theme (feature 16).
          ForgeThemed(
            child: Builder(
              builder: (forgeContext) => GnListRow(
                icon: GnIcons.lock,
                title: 'Create an account',
                subtitle: 'Keep your nights if you change phones',
                onTap: () => showLinkAccountSheet(
                  forgeContext,
                  title: 'Keep your nights',
                  message: 'An account keeps your nights if you change phones.',
                  onUseEmail: () => context.push(Routes.auth),
                  providers: socialProviders,
                ),
              ),
            ),
          ),
          GnListRow(
            icon: GnIcons.mail,
            title: 'Sign in',
            onTap: () => context.push(Routes.signIn),
          ),
        ],
      );
    }
    final method = [
      for (final (method, name) in _methods)
        if (user.signInMethods.contains(method)) name,
    ].firstOrNull;
    return GnListCard(
      children: [
        BlocProvider(
          create: (_) => sl<LastBackupCubit>(),
          child: BlocBuilder<LastBackupCubit, LastBackupState>(
            builder: (context, backup) => GnListRow(
              icon: GnIcons.mail,
              title: user.email ?? 'Signed in',
              subtitle: backup.text,
              value: method,
            ),
          ),
        ),
        GnListRow(title: 'Sign out', onTap: context.read<AuthCubit>().signOut),
      ],
    );
  }

  static const _methods = [
    (SignInMethod.apple, 'Apple'),
    (SignInMethod.google, 'Google'),
    (SignInMethod.email, 'Email'),
  ];
}

/// The analytics consent switch and the privacy policy. The switch waits for
/// the stored answer; an answer not saved shows a snackbar.
class _PrivacyCard extends StatelessWidget {
  const _PrivacyCard();

  static const _strings = PrivacyStrings();

  @override
  Widget build(
    BuildContext context,
  ) => BlocConsumer<ConsentCubit, ConsentState>(
    listenWhen: (previous, current) =>
        current.failure != null && current.failure != previous.failure,
    listener: (context, _) =>
        showGnSnackbar(context, _strings.saveFailed, error: true),
    builder: (context, state) {
      final answer = state.loaded ? context.read<ConsentCubit>().answer : null;
      return GnListCard(
        children: [
          GnListRow(
            icon: GnIcons.insights,
            title: 'Share usage analytics',
            subtitle: 'Never a sleep value',
            onTap: answer == null ? null : () => answer(!state.sharing),
            trailing: GnSwitch(
              value: state.sharing,
              onChanged: answer,
              semanticLabel: 'Share usage analytics',
            ),
          ),
          // Placeholder until the app has its privacy policy.
          GnListRow(icon: GnIcons.info, title: _strings.policy, onTap: () {}),
          const ExportNightsRow(),
        ],
      );
    },
  );
}
