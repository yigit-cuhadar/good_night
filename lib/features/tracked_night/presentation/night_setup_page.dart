import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/router.dart';
import '../../../core/design/design.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/widgets/widgets.dart';
import '../../alarm/domain/alarm_entities.dart';
import '../../capture/domain/capture_entities.dart';
import '../../soundscape/presentation/night_sounds_card.dart';
import 'alarm_card.dart';
import 'night_setup_cubit.dart';
import 'night_tags.dart';

/// Before the night: where the phone goes, the charger (asked for, never
/// required), tonight's alarm, sounds and tags, and Start.
class NightSetupPage extends StatelessWidget {
  const NightSetupPage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) =>
        NightSetupCubit(
            sl(),
            sl(),
            sl(),
            sl(),
            sl(),
            sl(),
            sl(),
            sl(),
            sl(),
            sl(),
            sl(),
          )
          ..watchCharger()
          ..loadTagOrder()
          ..loadAlarm()
          ..checkNotifications()
          ..checkMicrophone(),
    child: BlocListener<NightSetupCubit, NightSetupState>(
      listenWhen: (before, now) => before.status != now.status,
      listener: (context, state) {
        switch (state.status) {
          case NightSetupStatus.confirming:
            _confirmNotificationsOff(context);
          case NightSetupStatus.started:
            context.go(Routes.sleep);
          case NightSetupStatus.failed:
            showGnSnackbar(context, switch (state.failure) {
              CaptureFailure(reason: CaptureFailureReason.microphoneDenied) =>
                context.l10n.trackedNightMicrophoneDenied,
              AlarmFailure(reason: AlarmFailureReason.unsupported) =>
                context.l10n.trackedNightAlarmUnsupported,
              _ => context.l10n.trackedNightStartFailed,
            }, kind: GnSnackbarKind.error);
          case NightSetupStatus.ready || NightSetupStatus.starting:
        }
      },
      child: const _NightSetup(),
    ),
  );

  /// Start with the alarm's notifications refused (Studio › A9 C): Turn on
  /// opens Settings and does not start; closed, the night does not start.
  Future<void> _confirmNotificationsOff(BuildContext context) async {
    final cubit = context.read<NightSetupCubit>();
    final turnOn = await presentGnSheet<bool>(
      context,
      builder: (sheetContext) => GnBottomSheet(
        title: sheetContext.l10n.trackedNightNotificationsOffTitle,
        message: sheetContext.l10n.trackedNightNotificationsOffMessage,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 10,
          children: [
            GnButton(
              label: sheetContext.l10n.trackedNightTurnOn,
              fullWidth: true,
              onPressed: () => Navigator.pop(sheetContext, true),
            ),
            GnButton(
              label: sheetContext.l10n.trackedNightStartAnyway,
              kind: GnButtonKind.secondary,
              fullWidth: true,
              onPressed: () => Navigator.pop(sheetContext, false),
            ),
          ],
        ),
      ),
    );
    switch (turnOn) {
      case true:
        await cubit.turnOnNotifications();
      case false:
        await cubit.startAnyway();
      case null:
        cubit.stayInSetup();
    }
  }
}

/// Reads the notifications permission again on resume, as Turn on leaves
/// for Settings.
class _NightSetup extends StatefulWidget {
  const _NightSetup();

  @override
  State<_NightSetup> createState() => _NightSetupState();
}

class _NightSetupState extends State<_NightSetup> {
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(
      onResume: context.read<NightSetupCubit>().checkNotifications,
    );
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.gn;
    final l10n = context.l10n;
    final state = context.watch<NightSetupCubit>().state;
    final cubit = context.read<NightSetupCubit>();
    final alarm = state.alarm;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            GnTopBar(
              title: l10n.trackedNightSetupTitle,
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
                                      l10n.trackedNightPlacementTitle,
                                      textAlign: TextAlign.center,
                                      style: GnType.title.copyWith(
                                        color: c.ink,
                                      ),
                                    ),
                                    Text(
                                      l10n.trackedNightPlacementMessage,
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
                              message: l10n.trackedNightCharging,
                            )
                          else
                            GnBanner(
                              icon: GnIcons.plug,
                              title: l10n.trackedNightPlugInTitle,
                              message: l10n.trackedNightPlugInMessage,
                            ),
                          if (alarm != null)
                            AlarmCard(
                              alarm: alarm,
                              tooLate: state.alarmTooLate,
                              notificationsOff: state.showNotificationsOff,
                              onTurnOnNotifications:
                                  state.status == NightSetupStatus.starting
                                  ? null
                                  : cubit.turnOnNotifications,
                              onOn: cubit.setAlarmOn,
                              onWake: cubit.setWake,
                              rings: cubit.rings,
                              latestWake: cubit.latestWake,
                              onWindow: cubit.setWindow,
                            ),
                          const NightSoundsCard(),
                          TonightTagsCard(
                            order: state.tagOrder,
                            picked: state.tags,
                            onToggle:
                                state.status == NightSetupStatus.ready ||
                                    state.status == NightSetupStatus.failed
                                ? cubit.toggleTag
                                : null,
                          ),
                          const Spacer(),
                          GnBottomControls(
                            child: GnButton(
                              label: l10n.trackedNightStart,
                              fullWidth: true,
                              busy: state.status == NightSetupStatus.starting,
                              onPressed: alarm == null || state.alarmTooLate
                                  ? null
                                  : cubit.start,
                            ),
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
