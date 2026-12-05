import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/router.dart';
import '../../../core/design/design.dart';
import '../../../core/widgets/widgets.dart';
import '../../capture/domain/capture_entities.dart';
import 'night_setup_cubit.dart';

/// Before the night: where the phone goes, the charger (asked for, never
/// required) and Start.
class NightSetupPage extends StatelessWidget {
  const NightSetupPage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => NightSetupCubit(sl(), sl())..watchCharger(),
    child: BlocListener<NightSetupCubit, NightSetupState>(
      listenWhen: (before, now) => before.status != now.status,
      listener: (context, state) {
        switch (state.status) {
          case NightSetupStatus.started:
            context.go(Routes.sleep);
          case NightSetupStatus.failed:
            showGnSnackbar(context, switch (state.failure) {
              CaptureFailure(reason: CaptureFailureReason.microphoneDenied) =>
                'Turn on the microphone in Settings to measure the night.',
              _ => 'Could not start the night. Try again.',
            }, error: true);
          case NightSetupStatus.ready || NightSetupStatus.starting:
        }
      },
      child: const _NightSetup(),
    ),
  );
}

class _NightSetup extends StatelessWidget {
  const _NightSetup();

  @override
  Widget build(BuildContext context) {
    final c = context.gn;
    final state = context.watch<NightSetupCubit>().state;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            GnTopBar(
              title: 'Before you sleep',
              onLeading: context.pop,
              close: true,
            ),
            Expanded(
              child: LayoutBuilder(
                builder: (context, box) => SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(
                    GnSpace.gutter,
                    GnSpace.md,
                    GnSpace.gutter,
                    30,
                  ),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: box.maxHeight - GnSpace.md - 30,
                    ),
                    child: IntrinsicHeight(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        spacing: 12,
                        children: [
                          GnCard(
                            padding: const EdgeInsets.fromLTRB(16, 20, 16, 20),
                            child: Column(
                              spacing: 12,
                              children: [
                                const PlacementArt(),
                                Column(
                                  spacing: GnSpace.xs,
                                  children: [
                                    Text(
                                      'Phone on the mattress',
                                      textAlign: TextAlign.center,
                                      style: GnType.title.copyWith(
                                        color: c.ink,
                                      ),
                                    ),
                                    Text(
                                      'By your pillow, face down. It feels '
                                      'you move and hears the room.',
                                      textAlign: TextAlign.center,
                                      style: GnType.bodySm.copyWith(
                                        color: c.inkMuted,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          if (state.charging)
                            GnBanner.info(
                              icon: GnIcons.check,
                              iconColor: c.success,
                              message: 'Charging. You are set for the night.',
                            )
                          else
                            const GnBanner(
                              icon: GnIcons.plug,
                              title: 'Plug in the charger',
                              message:
                                  'Measuring all night uses a lot of battery.',
                            ),
                          const Spacer(),
                          GnButton(
                            label: 'Start',
                            fullWidth: true,
                            busy: state.status == NightSetupStatus.starting,
                            onPressed: context.read<NightSetupCubit>().start,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
