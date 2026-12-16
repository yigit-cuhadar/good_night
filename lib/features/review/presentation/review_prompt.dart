import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_app_gate/forge_app_gate.dart';
import 'package:forge_review/forge_review.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/announcement_taps.dart';
import '../../../app/router.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/mascot/puff.dart';
import '../../../core/widgets/widgets.dart';
import '../../analytics/domain/analytics.dart';

/// Whether the page at [context] is what the user sees, so the review
/// prompt may ask over it: its route is on top (no dialog, sheet or other
/// page over it, the paywall included), the tab [tab] is in front when it
/// is a tab's page, and the app gate shows nothing.
bool reviewCanAsk(BuildContext context, {String? tab}) {
  if (!(ModalRoute.of(context)?.isCurrent ?? false)) return false;
  if (context.read<AppGateCubit>().state.status is! AppOpen) return false;
  if (tab == null) return true;
  final shell = ModalRoute.of(Navigator.of(context).context);
  return (shell?.isCurrent ?? true) &&
      openLocations(GoRouter.of(context).routerDelegate.currentConfiguration)
              .lastOrNull ==
          tab;
}

/// Shows the review prompt when the [ReviewPromptCubit] above asks and the
/// page is still in front ([reviewCanAsk] with [tab]); covered meanwhile,
/// this version's ask is spent unseen.
class ReviewPromptListener extends StatelessWidget {
  const ReviewPromptListener({super.key, this.tab, required this.child});

  final String? tab;
  final Widget child;

  @override
  Widget build(BuildContext context) =>
      BlocListener<ReviewPromptCubit, ReviewPromptState>(
        listenWhen: (_, now) => now == ReviewPromptState.ask,
        listener: (context, _) {
          if (reviewCanAsk(context, tab: tab)) unawaited(_ask(context));
        },
        child: child,
      );
}

/// Yes opens the store's review prompt; Not really, then Write to us,
/// opens Help and feedback with the source `rating`.
Future<void> _ask(BuildContext context) async {
  final cubit = context.read<ReviewPromptCubit>();
  final analytics = context.read<Analytics>();
  unawaited(analytics.reviewPrompt());
  final answer = await presentGnDialog<ReviewAnswer>(
    context,
    builder: (_) => const ReviewPromptDialog(),
  );
  unawaited(
    analytics.reviewAnswer(switch (answer) {
      ReviewAnswer.liked => ReviewReply.liked,
      ReviewAnswer.writeToUs => ReviewReply.writeToUs,
      null => ReviewReply.closed,
    }),
  );
  if (!context.mounted) return;
  switch (answer) {
    case ReviewAnswer.liked:
      await cubit.rate();
    case ReviewAnswer.writeToUs:
      await context.push(Routes.ratingFeedback);
    case null:
  }
}

/// The question with Puff happy and a close button; Not really turns it
/// into the thanks, with Puff calm (Studio › Night report · review
/// prompt). Pops with the answer, or null when closed.
class ReviewPromptDialog extends StatefulWidget {
  const ReviewPromptDialog({super.key});

  @override
  State<ReviewPromptDialog> createState() => _ReviewPromptDialogState();
}

class _ReviewPromptDialogState extends State<ReviewPromptDialog> {
  var _unhappy = false;

  void _answer([ReviewAnswer? answer]) => Navigator.pop(context, answer);

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    if (_unhappy) {
      return GnDialog(
        art: const Puff(state: PuffState.idle, size: 72),
        title: l10n.reviewThanksTitle,
        message: l10n.reviewThanksMessage,
        actions: [
          GnButton(
            label: l10n.reviewWriteToUs,
            fullWidth: true,
            onPressed: () => _answer(ReviewAnswer.writeToUs),
          ),
          GnButton(
            label: l10n.reviewClose,
            kind: GnButtonKind.text,
            onPressed: _answer,
          ),
        ],
      );
    }
    return GnDialog(
      art: const Puff(state: PuffState.happy, size: 72),
      title: l10n.reviewTitle,
      message: l10n.reviewMessage,
      onClose: _answer,
      actions: [
        GnButton(
          label: l10n.reviewYes,
          fullWidth: true,
          onPressed: () => _answer(ReviewAnswer.liked),
        ),
        GnButton(
          label: l10n.reviewNo,
          kind: GnButtonKind.text,
          onPressed: () => setState(() => _unhappy = true),
        ),
      ],
    );
  }
}
