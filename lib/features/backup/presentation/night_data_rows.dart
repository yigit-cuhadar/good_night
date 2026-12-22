import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/design/design.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/mascot/puff.dart';
import '../../../core/widgets/widgets.dart';
import 'night_data_cubit.dart';

/// Settings' Data and privacy rows over the nights (GoodNight Studio ›
/// Settings): Export my nights and the red Delete all nights, which asks
/// once. A failure, and the deletion, show a snackbar
/// ([NightDataListener]). Need
/// [NightDataCubit] above them.
class ExportNightsRow extends StatelessWidget {
  const ExportNightsRow({super.key});

  @override
  Widget build(BuildContext context) {
    final idle = context.select(
      (NightDataCubit cubit) => cubit.state.running == null,
    );
    return GnListRow(
      icon: GnIcons.export,
      title: context.l10n.backupExport,
      subtitle: context.l10n.backupExportInfo,
      onTap: idle ? context.read<NightDataCubit>().export : null,
    );
  }
}

class DeleteAllNightsRow extends StatelessWidget {
  const DeleteAllNightsRow({super.key});

  @override
  Widget build(BuildContext context) {
    final idle = context.select(
      (NightDataCubit cubit) => cubit.state.running == null,
    );
    return GnListRow(
      icon: GnIcons.journal,
      title: context.l10n.backupDeleteAll,
      destructive: true,
      onTap: idle
          ? () async {
              final cubit = context.read<NightDataCubit>();
              if (await _confirm(context)) await cubit.deleteAll();
            }
          : null,
    );
  }

  static Future<bool> _confirm(BuildContext context) async =>
      await showGnDialog<bool>(
        context,
        art: const Puff(state: PuffState.concerned, size: 72),
        title: context.l10n.backupDeleteAllTitle,
        message: context.l10n.backupDeleteAllMessage,
        actionsBuilder: (dialogContext) => [
          GnButton(
            label: context.l10n.backupDeleteAll,
            kind: GnButtonKind.danger,
            fullWidth: true,
            onPressed: () => Navigator.pop(dialogContext, true),
          ),
          GnButton(
            label: context.l10n.commonCancel,
            kind: GnButtonKind.text,
            onPressed: () => Navigator.pop(dialogContext, false),
          ),
        ],
      ) ??
      false;
}

/// Says once when an export or the deletion failed, and when every night
/// was deleted.
class NightDataListener extends StatelessWidget {
  const NightDataListener({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => MultiBlocListener(
    listeners: [
      BlocListener<NightDataCubit, NightDataState>(
        listenWhen: (previous, current) =>
            current.failures != previous.failures,
        listener: (context, state) => showGnSnackbar(
          context,
          state.failed == NightDataAction.deleteAll
              ? context.l10n.backupDeleteAllFailed
              : context.l10n.backupExportFailed,
          kind: GnSnackbarKind.error,
        ),
      ),
      BlocListener<NightDataCubit, NightDataState>(
        listenWhen: (previous, current) =>
            current.deletions != previous.deletions,
        listener: (context, _) => showGnSnackbar(
          context,
          context.l10n.backupDeletedAll,
          kind: GnSnackbarKind.removal,
        ),
      ),
    ],
    child: child,
  );
}
