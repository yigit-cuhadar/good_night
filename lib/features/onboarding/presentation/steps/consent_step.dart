import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/design/design.dart';
import '../../../../core/l10n/l10n.dart';
import '../../../../core/legal_page.dart';
import '../../../../core/widgets/widgets.dart';
import '../../domain/onboarding_moments.dart';
import '../../../account/presentation/account_sheet.dart';
import '../onboarding_cubit.dart';
import 'read_first_layout.dart';

/// Your sleep data: the story of what is processed and where it goes,
/// then, once its end has been on screen (CP1 A), the ask slides up with
/// its one "Agree and continue" (O5′ A, O11 B). There is no way past
/// without agreeing; nothing is saved until then.
class ConsentStep extends StatefulWidget {
  const ConsentStep({super.key});

  @override
  State<ConsentStep> createState() => _ConsentStepState();
}

class _ConsentStepState extends State<ConsentStep> {
  var _told = false;
  var _agreed = false;

  static List<StoryRow> _story(AppLocalizations l10n, {required bool android}) {
    final store = android
        ? l10n.onboardingStoreHealthConnect
        : l10n.onboardingStoreAppleHealth;
    return [
      StoryRow(
        icon: GnIcons.movement,
        title: l10n.onboardingConsentProcessTitle,
        body: l10n.onboardingConsentProcessBody(store),
      ),
      StoryRow(
        icon: GnIcons.lock,
        title: l10n.onboardingConsentWhereTitle,
        body: l10n.onboardingConsentWhereBody,
      ),
      StoryRow(
        icon: GnIcons.insights,
        title: l10n.onboardingConsentAnalyticsTitle,
        body: l10n.onboardingConsentAnalyticsBody(store),
      ),
    ];
  }

  void _agree() {
    setState(() => _agreed = true);
    context.read<OnboardingCubit>().agree();
  }

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    return BlocConsumer<OnboardingCubit, OnboardingState>(
      listenWhen: (before, now) =>
          now.agreeFailure != null && before.agreeFailure != now.agreeFailure,
      listener: (context, _) {
        setState(() => _agreed = false);
        showGnSnackbar(
          context,
          context.l10n.onboardingConsentFailed,
          kind: GnSnackbarKind.error,
        );
      },
      buildWhen: (before, now) =>
          before.agreeing != now.agreeing ||
          before.consentOnly != now.consentOnly,
      builder: (context, state) => ReadFirstLayout(
        told: _told,
        onAsk: () =>
            context.read<OnboardingMoments>().play(OnboardingMoment.askPanel),
        content: (context, {required large}) => [
          Center(
            child: PermissionVignette(
              PermissionPicture.consent,
              agreed: _agreed,
            ),
          ),
          const SizedBox(height: 14),
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 2, 4, 0),
            child: GnWordFitText(
              context.l10n.onboardingConsentTitle,
              style: GnType.heading.copyWith(color: gn.ink),
            ),
          ),
          const SizedBox(height: 14),
          StoryRows(
            stacked: large,
            rows: _story(
              context.l10n,
              android: defaultTargetPlatform == TargetPlatform.android,
            ),
            onTold: () => setState(() => _told = true),
          ),
        ],
        ask: [
          GnButton(
            label: context.l10n.onboardingConsentAgree,
            fullWidth: true,
            wraps: true,
            busy: state.agreeing,
            onPressed: _agree,
          ),
          Center(
            child: GnButton(
              label: context.l10n.onboardingConsentPolicy,
              kind: GnButtonKind.text,
              small: true,
              wraps: true,
              onPressed: LegalPage.privacy.open,
            ),
          ),
          // Owed by an account signed in to: its way to sign out or
          // delete it instead (App Review 5.1.1(v)).
          if (state.consentOnly) const Center(child: AccountLink()),
          Text(
            context.l10n.onboardingConsentNotReady,
            textAlign: TextAlign.center,
            style: GnType.bodySm.copyWith(color: gn.inkMuted),
          ),
        ],
      ),
    );
  }
}
