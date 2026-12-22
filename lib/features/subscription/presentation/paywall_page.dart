import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_auth/forge_auth.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_notifications/forge_notifications.dart';
import 'package:forge_purchases/forge_purchases.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/design/design.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/legal_page.dart';
import '../../../core/mascot/puff.dart';
import '../../../core/scene/panorama.dart';
import '../../../core/widgets/widgets.dart';
import '../../account/presentation/account_sheet.dart';
import '../../music_bed/presentation/music_bed_cubit.dart';
import '../../onboarding/domain/onboarding_moments.dart';
import '../../onboarding/presentation/paywall_stage_cubit.dart';
import '../../onboarding/presentation/steps/trial_step.dart';
import '../domain/paywall_variant.dart';
import '../domain/subscription_events.dart';
import 'app_paywall_cubit.dart';
import 'paywall_text.dart';

/// The paywall (GoodNight Studio › Paywall · timeline (A) and shield (C)),
/// the variant the Offering's metadata names. It cannot be closed and
/// offers no discount. In [onboarding] it is the flow's last step: "Last
/// step" over the title, the music bed with its button, and onboarding
/// done once the user is entitled; before the plans, onboarding's trial
/// step tells a trial's nights once ([trialStory]). After onboarding
/// it is what a user without the entitlement sees; the router leaves it
/// once they have it.
class PaywallPage extends StatelessWidget {
  const PaywallPage({super.key, required this.onboarding});

  final bool onboarding;

  @override
  Widget build(BuildContext context) => MultiBlocProvider(
    providers: [
      BlocProvider.value(value: sl<EntitlementCubit>()),
      BlocProvider(
        create: (_) => sl<AppPaywallCubit>(
          param1: onboarding ? PaywallContext.onboarding : PaywallContext.ended,
        )..load(),
      ),
      BlocProvider(create: (_) => sl<NotificationAccessCubit>()..check()),
      if (onboarding) ...[
        BlocProvider(lazy: false, create: (_) => sl<MusicBedCubit>()..start()),
        BlocProvider(create: (_) => sl<PaywallStageCubit>()..load()),
      ],
    ],
    child: RepositoryProvider<OnboardingMoments>(
      create: (_) => sl(),
      child: Scaffold(
        body: MultiBlocListener(
          listeners: [
            // First, before onboarding's stage finishes: a purchase left
            // pending here and approved meanwhile is logged as bought.
            BlocListener<EntitlementCubit, EntitlementState>(
              listenWhen: (_, now) => now is EntitlementActive,
              listener: (context, _) =>
                  context.read<AppPaywallCubit>().entitlementActivated(),
            ),
            BlocListener<AppPaywallCubit, PaywallState>(
              listenWhen: (before, now) =>
                  now.outcome != null && before.outcome != now.outcome,
              listener: (context, state) {
                final message = paywallOutcomeMessage(
                  state.outcome!,
                  state.failure,
                  context.l10n,
                );
                if (message == null) return;
                showGnSnackbar(
                  context,
                  message,
                  kind: state.outcome == PaywallOutcome.failed
                      ? GnSnackbarKind.error
                      : GnSnackbarKind.info,
                );
              },
            ),
            if (onboarding)
              BlocListener<PaywallStageCubit, PaywallStageState>(
                listenWhen: (before, now) =>
                    now.failure != null && before.failure != now.failure,
                listener: (context, _) => showGnSnackbar(
                  context,
                  context.l10n.subscriptionFinishFailed,
                  actionLabel: context.l10n.subscriptionTryAgain,
                  onAction: context.read<PaywallStageCubit>().finish,
                  kind: GnSnackbarKind.error,
                ),
              ),
          ],
          child: onboarding
              ? _FinishWhenEntitled(child: _Paywall(onboarding: onboarding))
              : _Paywall(onboarding: onboarding),
        ),
      ),
    ),
  );
}

/// Ends onboarding as soon as the user is entitled, also when they already
/// were on arrival (an account with the subscription, D8 A).
class _FinishWhenEntitled extends StatefulWidget {
  const _FinishWhenEntitled({required this.child});

  final Widget child;

  @override
  State<_FinishWhenEntitled> createState() => _FinishWhenEntitledState();
}

class _FinishWhenEntitledState extends State<_FinishWhenEntitled> {
  @override
  void initState() {
    super.initState();
    if (context.read<EntitlementCubit>().isActive) {
      context.read<PaywallStageCubit>().finish();
    }
  }

  @override
  Widget build(BuildContext context) =>
      BlocListener<EntitlementCubit, EntitlementState>(
        listenWhen: (_, now) => now is EntitlementActive,
        listener: (context, _) => context.read<PaywallStageCubit>().finish(),
        child: widget.child,
      );
}

class _Paywall extends StatelessWidget {
  const _Paywall({required this.onboarding});

  final bool onboarding;

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppPaywallCubit>().state;
    final selected = state.selected;
    final reminds = context.select(
      (NotificationAccessCubit access) => trialRemindsWith(access.state),
    );
    // In onboarding nothing shows until it is known whether the trial
    // step was passed.
    final seen = onboarding
        ? context.select((PaywallStageCubit stage) => stage.state.trialStepSeen)
        : true;
    final locale = View.of(context).platformDispatcher.locale.toString();
    final story = trialStory(
      onboarding: onboarding,
      seen: seen ?? true,
      selected: selected,
      today: DateTime.now(),
    );
    final Widget page;
    if (story != null) {
      page = TrialNightsStep(
        key: const ValueKey('trial'),
        story: story,
        reminds: reminds,
        price: trialZeroPrice(selected!, locale),
      );
    } else {
      page = KeyedSubtree(
        key: const ValueKey('paywall'),
        child: _page(
          context,
          state,
          selected: seen == null ? null : selected,
          reminds: reminds,
          locale: locale,
        ),
      );
    }
    return AnimatedSwitcher(duration: GnMotion.blend, child: page);
  }

  Widget _page(
    BuildContext context,
    PaywallState state, {
    required Plan? selected,
    required bool reminds,
    required String locale,
  }) {
    final text = selected == null
        ? null
        : PaywallText(
            l10n: context.l10n,
            plans: state.plans,
            selected: selected,
            locale: locale,
            today: DateTime.now(),
            reminds: reminds,
          );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Header(
          // Nothing until the plans say whether there is a trial.
          title:
              text?.title ??
              (state.loadFailure == null ? '' : context.l10n.subscriptionTitle),
          eyebrow: onboarding ? context.l10n.subscriptionLastStep : null,
          music: onboarding,
        ),
        Expanded(
          // A restore after a failed load keeps the failure.
          child: switch ((text, state.loadFailure)) {
            (final text?, _) => _Plans(
              state: state,
              text: text,
              variant: paywallVariantOf(state.metadata),
            ),
            (null, null) => const Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                BottomActions(children: [_Links()]),
              ],
            ),
            (null, _?) => const _LoadFailed(),
          },
        ),
      ],
    );
  }
}

/// The dawn panorama with the title, the music button in onboarding, and
/// Puff celebrating at the right.
class _Header extends StatelessWidget {
  const _Header({
    required this.title,
    required this.eyebrow,
    required this.music,
  });

  final String title;
  final String? eyebrow;
  final bool music;

  static const _white = Color(0xFFFFFFFF);

  /// Keeps the title readable over the dawn sky.
  static const _shadow = [
    Shadow(color: Color(0xE60C0920), offset: Offset(0, 1), blurRadius: 14),
    Shadow(color: Color(0x990C0920), blurRadius: 3),
  ];

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.paddingOf(context).top;
    return SizedBox(
      height: 190,
      child: Stack(
        fit: StackFit.expand,
        children: [
          const Panorama(position: 1),
          PositionedDirectional(
            start: 22,
            end: 18,
            top: top + 6,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (eyebrow case final eyebrow?)
                          Text(
                            eyebrow.toUpperCase(),
                            style: GnType.label.copyWith(
                              color: _white.withValues(alpha: .8),
                              letterSpacing: 1,
                            ),
                          ),
                        const SizedBox(height: 2),
                        Text(
                          title,
                          style: GnType.hero.copyWith(
                            fontSize: 28,
                            color: _white,
                            shadows: _shadow,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                if (music) const _MusicButton(),
              ],
            ),
          ),
          const PositionedDirectional(
            end: 24,
            bottom: 0,
            child: Puff(state: PuffState.celebrating, size: 96),
          ),
        ],
      ),
    );
  }
}

/// Onboarding's music button: mutes the bed or brings it back.
class _MusicButton extends StatelessWidget {
  const _MusicButton();

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<MusicBedCubit, MusicBedState>(
        builder: (context, bed) => GnMusicButton(
          playing: bed.audible,
          muted: bed.muted,
          onPressed: () => context.read<MusicBedCubit>().setMuted(!bed.muted),
        ),
      );
}

/// The story of the variant and the plans, which scroll when the screen
/// is too short, then the button with the billed amount under it and the
/// links, pinned at the bottom as onboarding's buttons are. Showing, it
/// tells the cubit, which logs the view.
class _Plans extends StatefulWidget {
  const _Plans({
    required this.state,
    required this.text,
    required this.variant,
  });

  final PaywallState state;
  final PaywallText text;
  final PaywallVariant variant;

  @override
  State<_Plans> createState() => _PlansState();
}

class _PlansState extends State<_Plans> {
  @override
  void initState() {
    super.initState();
    context.read<AppPaywallCubit>().plansShown();
  }

  @override
  Widget build(BuildContext context) => _PlansView(
    state: widget.state,
    text: widget.text,
    variant: widget.variant,
  );
}

class _PlansView extends StatelessWidget {
  const _PlansView({
    required this.state,
    required this.text,
    required this.variant,
  });

  final PaywallState state;
  final PaywallText text;
  final PaywallVariant variant;

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    final cubit = context.read<AppPaywallCubit>();
    final busy = state.isBusy;
    final elsewhere = text.trialElsewhere;
    final terms = text.terms;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(
              GnSpace.gutter,
              GnSpace.md,
              GnSpace.gutter,
              0,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ...switch (variant) {
                  PaywallVariant.timeline => [
                    if (elsewhere != null) ...[
                      GnBanner.info(message: elsewhere),
                      const SizedBox(height: 12),
                    ],
                    TrialTimeline(
                      steps: [
                        for (final node in text.timeline)
                          (
                            icon: switch (node.kind) {
                              TimelineKind.today => GnIcons.unlock,
                              TimelineKind.reminder => GnIcons.bell,
                              TimelineKind.charge => GnIcons.star,
                            },
                            title: node.title,
                            line: node.line,
                          ),
                      ],
                      sentence: text.timelineSentence,
                    ),
                  ],
                  PaywallVariant.shield => [
                    TrialShield(
                      title: text.shield.title,
                      line: text.shield.line,
                      below: _bold(text.shieldBelow, const TextStyle()),
                    ),
                  ],
                },
                const SizedBox(height: 12),
                for (final (i, plan) in state.plans.indexed) ...[
                  if (i > 0) const SizedBox(height: 8),
                  GnPlanOption(
                    name: planName(plan, context.l10n),
                    chip: text.planChip(plan),
                    price: text.planLine(plan),
                    picked: plan == state.selected,
                    onTap: busy ? null : () => cubit.select(plan),
                  ),
                ],
              ],
            ),
          ),
        ),
        BottomActions(
          children: [
            GnButton(
              label: text.action,
              fullWidth: true,
              busy: state.status == PaywallStatus.purchasing,
              onPressed: busy ? null : cubit.purchase,
            ),
            _bold(
              terms,
              GnType.bodySm.copyWith(
                color: gn.ink,
                fontWeight: FontWeight.w700,
              ),
              prominent: true,
            ),
            const _Links(),
          ],
        ),
      ],
    );
  }

  /// [text] in [style], its bold part heavier; [prominent] makes the bold
  /// part the page's largest price.
  static Widget _bold(
    BoldText text,
    TextStyle style, {
    bool prominent = false,
  }) => Text.rich(
    TextSpan(
      children: [
        TextSpan(text: text.before),
        TextSpan(
          text: text.bold,
          style: TextStyle(
            fontWeight: FontWeight.w800,
            fontSize: prominent ? 18 : null,
            height: prominent ? 24 / 18 : null,
          ),
        ),
        TextSpan(text: text.after),
      ],
    ),
    textAlign: TextAlign.center,
    style: style,
  );
}

/// Loading the plans failed: try again, or restore, which works without
/// them.
class _LoadFailed extends StatelessWidget {
  const _LoadFailed();

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Expanded(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: GnSpace.gutter),
            child: GnStatusView.error(
              title: context.l10n.subscriptionLoadFailedTitle,
              message: context.l10n.subscriptionLoadFailedMessage,
              actionLabel: context.l10n.subscriptionTryAgain,
              onAction: context.read<AppPaywallCubit>().load,
            ),
          ),
        ),
      ),
      const BottomActions(children: [_Links()]),
    ],
  );
}

/// Restore, Terms and Privacy, small under the button (App Review 3.1.2),
/// wrapping onto centred lines when they do not fit. A signed-in account
/// also gets Account, its way to sign out or delete it, as the paywall
/// keeps it out of Settings (App Review 5.1.1(v)).
class _Links extends StatelessWidget {
  const _Links();

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppPaywallCubit>().state;
    final inAccount = context.select(
      (AuthCubit auth) => auth.user?.isAnonymous == false,
    );
    final restorable =
        state.status == PaywallStatus.ready ||
        state.status == PaywallStatus.loadFailed;
    return Align(
      alignment: Alignment.bottomCenter,
      child: GnLinkRow(
        links: [
          GnSmallLink(
            label: state.status == PaywallStatus.restoring
                ? context.l10n.subscriptionRestoring
                : context.l10n.subscriptionRestore,
            onTap: restorable ? context.read<AppPaywallCubit>().restore : null,
          ),
          GnSmallLink(
            label: context.l10n.subscriptionTerms,
            onTap: LegalPage.terms.open,
          ),
          GnSmallLink(
            label: context.l10n.subscriptionPrivacy,
            onTap: LegalPage.privacy.open,
          ),
          if (inAccount) const AccountLink(),
        ],
      ),
    );
  }
}
