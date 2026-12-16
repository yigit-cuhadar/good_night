import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_account/forge_account.dart';
import 'package:forge_auth/forge_auth.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_purchases/forge_purchases.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../analytics/domain/analytics.dart';
import '../../../app/router.dart';
import '../../../core/design/design.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/legal_page.dart';
import '../../../core/widgets/widgets.dart';
import '../../alarm/presentation/alarm_settings_section.dart';
import '../../backup/presentation/last_backup_cubit.dart';
import '../../backup/presentation/night_data_cubit.dart';
import '../../backup/presentation/night_data_rows.dart';
import '../../haptics/presentation/haptics_settings_section.dart';
import '../../health/presentation/health_settings_section.dart';
import '../../language/presentation/language_settings_section.dart';
import '../../night/presentation/sleep_settings_section.dart';
import '../../reminder/presentation/reminder_settings_section.dart';
import '../../sounds/presentation/sound_settings_section.dart';
import '../../subscription/presentation/subscription_settings_cubit.dart';
import '../../subscription/presentation/subscription_settings_section.dart';
import '../../sun/presentation/sun_settings_section.dart';
import 'delete_account.dart';
import 'keep_your_nights_sheet.dart';

/// Settings (GoodNight Studio › Settings): the alarm, haptics, the
/// language, the bedtime reminder, Health, Save clips with a refused microphone's banner, the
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
            GnTopBar(
              title: context.l10n.accountSettingsTitle,
              onLeading: context.pop,
            ),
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
                  const LanguageSettingsSection(),
                  const SizedBox(height: GnSpace.md),
                  const ReminderSettingsSection(),
                  const SizedBox(height: GnSpace.md),
                  // Its own gap below: it shows nothing without a store.
                  const HealthSettingsSection(),
                  const SoundSettingsSection(),
                  const SizedBox(height: GnSpace.md),
                  const SunSettingsSection(),
                  const SizedBox(height: GnSpace.md),
                  GnSectionLabel(context.l10n.accountSettingsAccount),
                  const SizedBox(height: GnSpace.sm),
                  const _AccountCard(),
                  // Its own gap above: it shows nothing without a subscription.
                  const SubscriptionSettingsSection(),
                  const SizedBox(height: GnSpace.md),
                  GnSectionLabel(context.l10n.accountSettingsHelp),
                  const SizedBox(height: GnSpace.sm),
                  GnListCard(
                    children: [
                      GnListRow(
                        icon: GnIcons.chat,
                        title: context.l10n.accountSettingsHelpFeedback,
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
                  GnSectionLabel(context.l10n.accountSettingsDataPrivacy),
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
          GnListRow(
            icon: GnIcons.lock,
            title: context.l10n.accountCreate,
            subtitle: context.l10n.accountCreateInfo,
            onTap: () => showKeepYourNightsSheet(
              context,
              onUseEmail: () => context.push(Routes.auth),
            ),
          ),
          GnListRow(
            icon: GnIcons.mail,
            title: context.l10n.accountSignIn,
            onTap: () => context.push(Routes.signIn),
          ),
        ],
      );
    }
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
        GnListRow(
          title: context.l10n.accountSignOut,
          onTap: () {
            // Logged before, under the account signing out.
            unawaited(context.read<Analytics>().signOut());
            unawaited(context.read<AuthCubit>().signOut());
          },
        ),
      ],
    );
  }

  static const _methods = [
    (SignInMethod.apple, GnIcons.apple),
    (SignInMethod.google, GnIcons.google),
    (SignInMethod.email, GnIcons.mail),
  ];
}

/// The analytics consent switch and the privacy policy. The switch waits for
/// the stored answer; an answer not saved shows a snackbar.
class _PrivacyCard extends StatelessWidget {
  const _PrivacyCard();

  @override
  Widget build(
    BuildContext context,
  ) => BlocConsumer<ConsentCubit, ConsentState>(
    listenWhen: (previous, current) =>
        current.failure != null && current.failure != previous.failure,
    listener: (context, _) =>
        showGnSnackbar(context, context.privacyStrings.saveFailed, error: true),
    builder: (context, state) {
      final answer = state.loaded ? context.read<ConsentCubit>().answer : null;
      return GnListCard(
        children: [
          GnListRow(
            icon: GnIcons.insights,
            title: context.l10n.accountShareAnalytics,
            subtitle: defaultTargetPlatform == TargetPlatform.android
                ? context.l10n.accountShareAnalyticsInfoHealthConnect
                : context.l10n.accountShareAnalyticsInfoAppleHealth,
            onTap: answer == null ? null : () => answer(!state.sharing),
            trailing: GnSwitch(
              value: state.sharing,
              onChanged: answer,
              semanticLabel: context.l10n.accountShareAnalytics,
            ),
          ),
          GnListRow(
            icon: GnIcons.info,
            title: context.privacyStrings.policy,
            onTap: LegalPage.privacy.open,
          ),
          const ExportNightsRow(),
        ],
      );
    },
  );
}
