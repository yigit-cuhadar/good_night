import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/design/design.dart';
import '../../../core/widgets/widgets.dart';
import '../domain/capture_entities.dart';
import 'capture_debug_cubit.dart';

/// A debug tool, not in the studio: checks night capture on a device
/// before Tonight drives it. Debug and profile builds only.
class CaptureDebugPage extends StatelessWidget {
  const CaptureDebugPage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => sl<CaptureDebugCubit>()..load(),
    child: const _CaptureDebugView(),
  );
}

class _CaptureDebugView extends StatelessWidget {
  const _CaptureDebugView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            GnTopBar(title: 'Night capture', onLeading: context.pop),
            Expanded(
              child: BlocConsumer<CaptureDebugCubit, CaptureDebugState>(
                listenWhen: (previous, current) =>
                    current.failure != null &&
                    current.failure != previous.failure,
                listener: (context, state) => showGnSnackbar(
                  context,
                  _message(state.failure!),
                  kind: GnSnackbarKind.error,
                ),
                builder: (context, state) {
                  final cubit = context.read<CaptureDebugCubit>();
                  return ListView(
                    padding: const EdgeInsets.fromLTRB(
                      GnSpace.gutter,
                      GnSpace.xs,
                      GnSpace.gutter,
                      GnSpace.lg,
                    ),
                    children: [
                      const GnSectionLabel('Microphone'),
                      const SizedBox(height: GnSpace.sm),
                      GnListCard(
                        children: [
                          GnListRow(
                            icon: GnIcons.mic,
                            title: 'Access',
                            value: switch (state.microphone) {
                              null => '…',
                              true => 'Granted',
                              false => 'Not granted',
                            },
                          ),
                        ],
                      ),
                      if (state.microphone == false) ...[
                        const SizedBox(height: GnSpace.sm),
                        GnButton(
                          label: 'Ask for the microphone',
                          kind: GnButtonKind.secondary,
                          fullWidth: true,
                          onPressed: cubit.askMicrophone,
                        ),
                      ],
                      const SizedBox(height: GnSpace.md),
                      const GnSectionLabel('Classifier'),
                      const SizedBox(height: GnSpace.sm),
                      _ClassifierCard(state.classifier),
                      const SizedBox(height: GnSpace.md),
                      const GnSectionLabel('Session'),
                      const SizedBox(height: GnSpace.sm),
                      _SessionCard(state.session),
                      const SizedBox(height: GnSpace.sm),
                      if (state.session.finishing)
                        // Classifying the night's sounds; Start waits.
                        const GnButton(
                          label: 'Finishing…',
                          kind: GnButtonKind.secondary,
                          fullWidth: true,
                          onPressed: null,
                        )
                      else
                        GnButton(
                          label: state.session.running ? 'Stop' : 'Start',
                          kind: state.session.running
                              ? GnButtonKind.secondary
                              : GnButtonKind.primary,
                          fullWidth: true,
                          busy: state.busy,
                          onPressed: state.busy
                              ? null
                              : state.session.running
                              ? cubit.stop
                              : cubit.start,
                        ),
                      if (state.lastSounds case final sounds?) ...[
                        const SizedBox(height: GnSpace.md),
                        const GnSectionLabel('Sound events, newest log'),
                        const SizedBox(height: GnSpace.sm),
                        GnListCard(
                          children: [
                            GnListRow(
                              title: 'Snoring',
                              value: '${sounds.snoring}',
                            ),
                            GnListRow(title: 'Cough', value: '${sounds.cough}'),
                            GnListRow(
                              title: 'Speech',
                              value: '${sounds.speech}',
                            ),
                            GnListRow(title: 'Noise', value: '${sounds.noise}'),
                          ],
                        ),
                      ],
                      const SizedBox(height: GnSpace.md),
                      const GnSectionLabel('Logs'),
                      const SizedBox(height: GnSpace.sm),
                      GnListCard(
                        children: [
                          if (state.logs.isEmpty)
                            const GnListRow(title: 'No logs yet'),
                          for (final log in state.logs)
                            GnListRow(
                              title: log.name,
                              subtitle:
                                  '${_size(log.bytes)} · ${_end(log, state.session)}',
                              onTap: () => cubit.export(log),
                            ),
                        ],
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
    CaptureFailure(reason: CaptureFailureReason.alreadyRunning) =>
      'A session is already running',
    CaptureFailure(reason: CaptureFailureReason.microphoneDenied) =>
      'Microphone access is not granted',
    CaptureFailure(reason: CaptureFailureReason.audioUnavailable) =>
      'Audio unavailable: ${failure.message}',
    _ => failure.message,
  };

  static String _size(int bytes) =>
      bytes < 1024 ? '$bytes B' : '${(bytes / 1024).toStringAsFixed(1)} KB';

  static String _end(NightLogFile log, CaptureSession session) =>
      switch (log.end) {
        NightLogEnd.open => session.running ? 'Running or open' : 'Open',
        NightLogEnd.stopped => 'Finished',
        NightLogEnd.limit => 'Finished at the limit',
        NightLogEnd.interrupted => 'Recovered',
      };
}

class _ClassifierCard extends StatelessWidget {
  const _ClassifierCard(this.labels);

  final ClassifierLabels? labels;

  @override
  Widget build(BuildContext context) {
    String yes(bool? known) => switch (known) {
      null => '…',
      true => 'Yes',
      false => 'No',
    };
    return GnListCard(
      children: [
        GnListRow(title: 'snoring', value: yes(labels?.snoring)),
        GnListRow(title: 'cough', value: yes(labels?.cough)),
        GnListRow(title: 'speech', value: yes(labels?.speech)),
        GnListRow(title: 'Labels', value: labels?.total.toString() ?? '…'),
      ],
    );
  }
}

class _SessionCard extends StatelessWidget {
  const _SessionCard(this.session);

  final CaptureSession session;

  @override
  Widget build(BuildContext context) => GnListCard(
    children: [
      GnListRow(
        title: 'State',
        value: session.finishing
            ? 'Finishing'
            : !session.running
            ? 'Not running'
            : session.paused
            ? 'Paused'
            : 'Running',
      ),
      if (session.startedAt != null) ...[
        GnListRow(title: 'Started at', value: _time(session.startedAt!)),
        GnListRow(title: 'Epochs written', value: '${session.epochs}'),
        GnListRow(
          title: 'Last write',
          value: session.lastWrite == null ? '—' : _time(session.lastWrite!),
        ),
        GnListRow(title: 'Sounds cut', value: '${session.sounds}'),
      ],
    ],
  );

  static String _time(DateTime time) {
    String two(int n) => n.toString().padLeft(2, '0');
    return '${two(time.hour)}:${two(time.minute)}:${two(time.second)}';
  }
}
