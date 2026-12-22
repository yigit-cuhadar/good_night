import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/design/design.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/widgets/widgets.dart';
import '../../capture/presentation/microphone_banner.dart';
import 'sound_settings_cubit.dart';

/// Settings › Night sounds: the one Save clips switch, under the banner
/// of a refused microphone.
class SoundSettingsSection extends StatelessWidget {
  const SoundSettingsSection({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => sl<SoundSettingsCubit>()..load(),
    child: BlocConsumer<SoundSettingsCubit, SoundSettingsState>(
      listenWhen: (before, now) =>
          now.failure != null && now.failure != before.failure,
      listener: (context, state) => showGnSnackbar(
        context,
        state.unreadable
            ? context.l10n.soundsSettingsUnreadable
            : context.l10n.soundsSettingsNotSaved,
        kind: GnSnackbarKind.error,
      ),
      builder: (context, state) {
        final cubit = context.read<SoundSettingsCubit>();
        final on = state.settings?.saveClips;
        final l10n = context.l10n;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            GnSectionLabel(l10n.soundsSettingsSection),
            const SizedBox(height: GnSpace.sm),
            const MicrophoneBanner(),
            GnListCard(
              children: [
                GnListRow(
                  icon: GnIcons.mic,
                  title: l10n.soundsSaveClips,
                  subtitle: l10n.soundsSaveClipsSubtitle,
                  onTap: on == null ? null : () => cubit.setSaveClips(!on),
                  trailing: GnSwitch(
                    value: on ?? false,
                    onChanged: on == null ? null : cubit.setSaveClips,
                    semanticLabel: l10n.soundsSaveClips,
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
