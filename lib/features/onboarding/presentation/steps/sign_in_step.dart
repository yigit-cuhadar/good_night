import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_auth/forge_auth.dart';
import 'package:forge_core/forge_core.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/router.dart';
import '../../../../core/design/design.dart';
import '../../../../core/l10n/l10n.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../account/presentation/auth_strings.dart';
import '../onboarding_cubit.dart';
import '../onboarding_sign_in.dart';
import '../provider_sign_in_cubit.dart';
import 'step_layout.dart';

/// "Keep your nights", the last step: it cannot be skipped. Sign in with
/// Apple (iOS) and Continue with Google link the guest (SI1 B: Google is
/// the only main button on Android); "Continue with email" opens the email
/// sign-in to create an account, which links it too; "I already have an
/// account" signs in to that one. Each ends the steps; the paywall
/// follows.
class SignInStep extends StatelessWidget {
  const SignInStep({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => sl<ProviderSignInCubit>(),
    child: const _SignInView(),
  );
}

class _SignInView extends StatelessWidget {
  const _SignInView();

  Future<void> _confirmReplace(BuildContext context) async {
    final cubit = context.read<ProviderSignInCubit>();
    final confirmed = await showGnDialog<bool>(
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
          fullWidth: true,
          onPressed: () => Navigator.pop(dialogContext, false),
        ),
      ],
    );
    confirmed == true ? await cubit.confirmReplace() : cubit.cancelReplace();
  }

  /// A provider's button stays enabled while it runs, to show busy.
  static VoidCallback? _link(
    BuildContext context,
    SocialProvider provider,
    SocialProvider? linking,
    bool completing,
  ) => completing || (linking != null && linking != provider)
      ? null
      : () => linkFromOnboarding(context, provider);

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    final l10n = context.l10n;
    final completing = context.select(
      (OnboardingCubit c) => c.state.completing,
    );
    final linking = context.select(
      (ProviderSignInCubit c) => c.state.busy ? c.provider : null,
    );
    final busy = completing || linking != null;
    return BlocListener<ProviderSignInCubit, ProviderSignInState>(
      listenWhen: (before, now) => before.status != now.status,
      listener: (context, state) => switch (state.status) {
        ProviderSignInStatus.signedIn =>
          context.read<OnboardingCubit>().signedIn(),
        ProviderSignInStatus.confirmReplace => _confirmReplace(context),
        ProviderSignInStatus.failure => showGnSnackbar(
          context,
          l10n.onboardingSignInFailed,
          actionLabel: l10n.onboardingTryAgain,
          onAction: context.read<ProviderSignInCubit>().retry,
          kind: GnSnackbarKind.error,
        ),
        _ => null,
      },
      child: StepLayout(
        content: [
          Text(
            l10n.onboardingSignInTitle,
            textAlign: TextAlign.center,
            style: GnType.heading.copyWith(color: gn.ink),
          ),
          const SizedBox(height: GnSpace.sm),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: Text(
              l10n.onboardingSignInBody,
              textAlign: TextAlign.center,
              style: GnType.body.copyWith(color: gn.inkMuted),
            ),
          ),
        ],
        actions: BottomActions(
          children: [
            if (socialProviders.contains(SocialProvider.apple))
              GnButton(
                label: l10n.onboardingSignInApple,
                kind: GnButtonKind.ink,
                icon: GnIcons.apple,
                fullWidth: true,
                busy: linking == SocialProvider.apple,
                onPressed: _link(
                  context,
                  SocialProvider.apple,
                  linking,
                  completing,
                ),
              ),
            GnButton(
              label: l10n.onboardingSignInGoogle,
              kind: GnButtonKind.secondary,
              icon: GnIcons.google,
              fullWidth: true,
              busy: linking == SocialProvider.google,
              onPressed: _link(
                context,
                SocialProvider.google,
                linking,
                completing,
              ),
            ),
            Wrap(
              alignment: WrapAlignment.center,
              spacing: 2,
              children: [
                GnButton(
                  label: l10n.onboardingSignInEmail,
                  kind: GnButtonKind.text,
                  small: true,
                  onPressed: busy
                      ? null
                      : () => signInFromOnboarding(context, existing: false),
                ),
                GnButton(
                  label: l10n.onboardingHaveAccount,
                  kind: GnButtonKind.text,
                  small: true,
                  onPressed: busy
                      ? null
                      : () => signInFromOnboarding(context, existing: true),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
