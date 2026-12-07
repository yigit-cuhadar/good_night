import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/router.dart';
import '../../../core/design/design.dart';
import '../../../core/mascot/puff.dart';
import '../../../core/widgets/delete_night_dialog.dart';
import '../../../core/widgets/widgets.dart';
import '../../night/domain/night.dart';
import 'journal_cubit.dart';
import 'manual_night_sheet.dart';
import 'night_row.dart';

/// The Journal tab: every night, newest month first, and + to add one by
/// hand.
class JournalPage extends StatelessWidget {
  const JournalPage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => JournalCubit(sl(), sl(), sl())..start(),
    child: SafeArea(
      bottom: false,
      child: Column(
        children: [
          GnTopBar(
            title: 'Journal',
            actionLabel: 'Add night',
            actionIcon: GnIcons.add,
            onAction: () => showManualNightSheet(context),
          ),
          Expanded(
            child: BlocListener<JournalCubit, JournalState>(
              listenWhen: (before, now) =>
                  now.failedDeletes > before.failedDeletes,
              listener: (context, _) => showGnSnackbar(
                context,
                'Could not delete the night. Try again.',
                error: true,
              ),
              child: const _Body(),
            ),
          ),
        ],
      ),
    ),
  );
}

class _Body extends StatelessWidget {
  const _Body();

  @override
  Widget build(BuildContext context) {
    final state = context.watch<JournalCubit>().state;
    return switch (state.status) {
      JournalStatus.loading => const Padding(
        padding: EdgeInsets.all(GnSpace.gutter),
        child: Align(alignment: Alignment.topCenter, child: GnCard.loading()),
      ),
      JournalStatus.failed => _Centred(
        GnStatusView.error(
          art: const Puff(state: PuffState.concerned, size: 120),
          title: 'Could not open your nights',
          message: 'Something went wrong on this phone.',
          actionLabel: 'Try again',
          onAction: context.read<JournalCubit>().start,
        ),
      ),
      JournalStatus.ready when state.months.isEmpty => const _Centred(
        GnStatusView.empty(
          art: Puff(state: PuffState.idle, size: 120),
          title: 'No nights yet',
          message: 'Your nights will gather here, one a morning.',
        ),
      ),
      JournalStatus.ready => ListView(
        padding: const EdgeInsets.fromLTRB(
          GnSpace.gutter,
          GnSpace.md,
          GnSpace.gutter,
          GnSpace.lg,
        ),
        children: [
          for (final (i, month) in state.months.indexed) ...[
            if (i > 0) const SizedBox(height: 14),
            GnSectionLabel(
              gnFormatMonth(month.year, month.month),
              note: [
                if (month.averageScore case final score?) 'Avg $score',
                gnFormatDuration(month.averageLength),
              ].join(' · '),
            ),
            const SizedBox(height: 10),
            GnListCard(
              children: [
                for (final night in month.nights)
                  NightRow(
                    key: ValueKey(night.day),
                    night: night,
                    onEdit: () => showManualNightSheet(context, night: night),
                    onDelete: () => _delete(context, night),
                    onOpen: () => context.push(Routes.report(night.day)),
                  ),
              ],
            ),
          ],
        ],
      ),
    };
  }

  Future<void> _delete(BuildContext context, Night night) async {
    final cubit = context.read<JournalCubit>();
    if (await confirmDeleteNight(context, night)) await cubit.delete(night);
  }
}

class _Centred extends StatelessWidget {
  const _Centred(this.child);

  final Widget child;

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(padding: const EdgeInsets.all(GnSpace.md), child: child),
  );
}
