import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/design/design.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/on_resume.dart';
import '../../../core/widgets/widgets.dart';
import 'microphone_cubit.dart';

/// Settings › Night sounds' banner of a refused microphone, above the
/// section's rows and read again when the app comes back; nothing at all
/// while the microphone is allowed or never asked for.
class MicrophoneBanner extends StatelessWidget {
  const MicrophoneBanner({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => sl<MicrophoneCubit>()..check(),
    child: Builder(
      builder: (context) => OnResume(
        onResume: context.read<MicrophoneCubit>().check,
        child: BlocBuilder<MicrophoneCubit, bool>(
          builder: (context, refused) => !refused
              ? const SizedBox.shrink()
              : Padding(
                  padding: const EdgeInsets.only(bottom: GnSpace.sm),
                  child: GnBanner.settings(
                    icon: GnIcons.mic,
                    lead: context.l10n.captureMicrophoneOff,
                    message: context.l10n.captureMicrophoneOffMessage,
                    actionLabel: context.l10n.captureAllowMicrophone,
                    onAction: context.read<MicrophoneCubit>().allow,
                  ),
                ),
        ),
      ),
    ),
  );
}
