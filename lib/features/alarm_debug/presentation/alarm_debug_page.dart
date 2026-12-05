import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/design/design.dart';
import '../../../core/widgets/widgets.dart';
import '../../alarm/domain/alarm_entities.dart';
import 'alarm_debug_cubit.dart';

/// A debug tool, not in the studio: checks the system alarm on a device
/// before the alarm feature drives it. Debug and profile builds only.
class AlarmDebugPage extends StatelessWidget {
  const AlarmDebugPage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => sl<AlarmDebugCubit>()..load(),
    child: const _AlarmDebugView(),
  );
}

class _AlarmDebugView extends StatelessWidget {
  const _AlarmDebugView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            GnTopBar(title: 'Alarm', onLeading: context.pop),
            Expanded(
              child: BlocConsumer<AlarmDebugCubit, AlarmDebugState>(
                listenWhen: (previous, current) =>
                    current.failure != null &&
                    current.failure != previous.failure,
                listener: (context, state) => showGnSnackbar(
                  context,
                  _message(state.failure!),
                  error: true,
                ),
                builder: (context, state) {
                  final cubit = context.read<AlarmDebugCubit>();
                  final idle = state.busy ? null : cubit;
                  return ListView(
                    padding: const EdgeInsets.fromLTRB(
                      GnSpace.gutter,
                      GnSpace.xs,
                      GnSpace.gutter,
                      GnSpace.lg,
                    ),
                    children: [
                      const GnSectionLabel('Authorization'),
                      const SizedBox(height: GnSpace.sm),
                      GnListCard(
                        children: [
                          GnListRow(
                            icon: GnIcons.alarm,
                            title: 'Alarms',
                            value: switch (state.access) {
                              null => '…',
                              AlarmAccess.unsupported => 'Unsupported',
                              AlarmAccess.notDetermined => 'Not asked',
                              AlarmAccess.denied => 'Denied',
                              AlarmAccess.authorized => 'Authorized',
                            },
                          ),
                        ],
                      ),
                      const SizedBox(height: GnSpace.sm),
                      GnButton(
                        label: 'Request',
                        kind: GnButtonKind.secondary,
                        fullWidth: true,
                        onPressed: cubit.requestAccess,
                      ),
                      const SizedBox(height: GnSpace.md),
                      const GnSectionLabel('Status'),
                      const SizedBox(height: GnSpace.sm),
                      _StatusCard(state),
                      const SizedBox(height: GnSpace.md),
                      const GnSectionLabel('Snooze length'),
                      const SizedBox(height: GnSpace.sm),
                      GnSegmented<int>(
                        options: const {5: '5 min', 10: '10 min', 15: '15 min'},
                        value: state.snooze.inMinutes,
                        onChanged: (minutes) =>
                            cubit.setSnooze(Duration(minutes: minutes)),
                      ),
                      const SizedBox(height: GnSpace.md),
                      const GnSectionLabel('Snooze limit'),
                      const SizedBox(height: GnSpace.sm),
                      GnSegmented<int?>(
                        options: const {null: 'None', 1: '1', 2: '2'},
                        value: state.snoozeLimit,
                        onChanged: cubit.setSnoozeLimit,
                      ),
                      const SizedBox(height: GnSpace.md),
                      const GnSectionLabel('Set'),
                      const SizedBox(height: GnSpace.sm),
                      GnButton(
                        label: 'Ring in 1 minute',
                        fullWidth: true,
                        busy: state.busy,
                        onPressed: idle == null
                            ? null
                            : () => idle.ringIn(const Duration(minutes: 1)),
                      ),
                      const SizedBox(height: GnSpace.sm),
                      GnButton(
                        label: 'Ring in 3 minutes',
                        kind: GnButtonKind.secondary,
                        fullWidth: true,
                        onPressed: idle == null
                            ? null
                            : () => idle.ringIn(const Duration(minutes: 3)),
                      ),
                      const SizedBox(height: GnSpace.sm),
                      GnButton(
                        label: 'Ring now',
                        kind: GnButtonKind.secondary,
                        fullWidth: true,
                        onPressed: idle?.ringNow,
                      ),
                      const SizedBox(height: GnSpace.sm),
                      GnButton(
                        label: 'Schedule in 2 min, ring now after 30 s',
                        kind: GnButtonKind.secondary,
                        fullWidth: true,
                        onPressed: idle?.scheduleThenRingNow,
                      ),
                      const SizedBox(height: GnSpace.sm),
                      GnButton(
                        label: 'Cancel',
                        kind: GnButtonKind.secondary,
                        fullWidth: true,
                        onPressed: idle?.cancel,
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  static String _message(Failure failure) => switch (failure) {
    AlarmFailure(reason: AlarmFailureReason.unsupported) =>
      'No system alarm on this device',
    AlarmFailure(reason: AlarmFailureReason.notAuthorized) =>
      'Alarms are not authorized',
    AlarmFailure(reason: AlarmFailureReason.noAlarm) => 'No alarm is set',
    _ => failure.message,
  };
}

class _StatusCard extends StatelessWidget {
  const _StatusCard(this.state);

  final AlarmDebugState state;

  @override
  Widget build(BuildContext context) {
    final alarm = state.alarm;
    return GnListCard(
      children: [
        GnListRow(title: 'State', value: alarm.phase.name),
        GnListRow(title: 'Set time', value: _time(alarm.at)),
        GnListRow(
          title: 'Window',
          value: alarm.window == null ? '—' : '${alarm.window!.inMinutes} min',
        ),
        GnListRow(title: 'Rang at', value: _time(alarm.rangAt)),
        GnListRow(title: 'Snoozes', value: '${alarm.snoozes}'),
        if (state.ringNowDue != null)
          GnListRow(title: 'Ring now due', value: _time(state.ringNowDue)),
        if (state.ringNowCalled != null)
          GnListRow(
            title: 'Ring now called',
            value: _time(state.ringNowCalled),
          ),
      ],
    );
  }

  static String _time(DateTime? time) {
    if (time == null) return '—';
    String two(int n) => n.toString().padLeft(2, '0');
    return '${two(time.hour)}:${two(time.minute)}:${two(time.second)}';
  }
}
