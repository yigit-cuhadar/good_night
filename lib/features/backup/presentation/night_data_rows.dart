import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/design/design.dart';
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
      title: 'Export my nights',
      subtitle: "Every night's summary, as CSV and JSON",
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
      title: 'Delete all nights',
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
        title: 'Delete all nights?',
        message:
            'Every night, clip and log goes, on this phone and on our '
            'server. Your account and settings stay.',
        actionsBuilder: (dialogContext) => [
          GnButton(
            label: 'Delete all nights',
            kind: GnButtonKind.danger,
            fullWidth: true,
            onPressed: () => Navigator.pop(dialogContext, true),
          ),
          GnButton(
            label: 'Cancel',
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
              ? "Couldn't delete all nights. Try again."
              : "Couldn't export your nights. Try again.",
          error: true,
        ),
      ),
      BlocListener<NightDataCubit, NightDataState>(
        listenWhen: (previous, current) =>
            current.deletions != previous.deletions,
        listener: (context, _) => showGnSnackbar(context, 'All nights deleted'),
      ),
    ],
    child: child,
  );
}
