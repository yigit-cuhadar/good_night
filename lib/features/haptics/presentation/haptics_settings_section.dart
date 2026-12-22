import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/design/design.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/widgets/widgets.dart';
import 'haptics_settings_cubit.dart';

/// Settings › Haptics: the one switch for every haptic the app plays.
class HapticsSettingsSection extends StatelessWidget {
  const HapticsSettingsSection({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => sl<HapticsSettingsCubit>()..start(),
    child: BlocConsumer<HapticsSettingsCubit, HapticsSettingsState>(
      listenWhen: (before, now) =>
          now.failure != null && now.failure != before.failure,
      listener: (context, state) => showGnSnackbar(
        context,
        context.l10n.hapticsNotSaved,
        kind: GnSnackbarKind.error,
      ),
      builder: (context, state) {
        final l10n = context.l10n;
        final cubit = context.read<HapticsSettingsCubit>();
        final on = state.on;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            GnSectionLabel(l10n.hapticsTitle),
            const SizedBox(height: GnSpace.sm),
            GnListCard(
              children: [
                GnListRow(
                  icon: GnIcons.haptics,
                  title: l10n.hapticsTitle,
                  subtitle: l10n.hapticsSubtitle,
                  onTap: on == null ? null : () => cubit.setOn(!on),
                  trailing: GnSwitch(
                    value: on ?? true,
                    onChanged: on == null ? null : cubit.setOn,
                    semanticLabel: l10n.hapticsTitle,
                  ),
                ),
              ],
            ),
          ],
        );
      },
    ),
  );
}
