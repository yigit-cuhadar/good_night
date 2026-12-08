import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/design/design.dart';
import '../../../core/widgets/widgets.dart';
import '../../night/domain/night.dart';
import '../domain/sound_event.dart';
import 'sound_figures.dart';
import 'sound_questions_cubit.dart';

/// Night report's Help Puff learn card (L1 A, L2 A), under Sounds: the
/// page's [SoundQuestionsCubit] rows, each played with its button and
/// answered in place. Nothing while there is nothing to ask.
class SoundQuestionsCard extends StatelessWidget {
  const SoundQuestionsCard({super.key, required this.night});

  final Night night;

  @override
  Widget build(BuildContext context) {
    final state = context.watch<SoundQuestionsCubit>().state;
    if (state.questions.isEmpty) return const SizedBox.shrink();
    final c = context.gn;
    return GnCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 4,
        children: [
          Text('Help Puff learn', style: GnType.title.copyWith(color: c.ink)),
          Text(
            '${_count(state.questions.length)} we weren’t sure about.',
            style: GnType.bodySm.copyWith(color: c.inkMuted),
          ),
          for (final (i, q) in state.questions.indexed)
            DecoratedBox(
              decoration: BoxDecoration(
                border: i == 0 ? null : Border(top: BorderSide(color: c.line)),
              ),
              child: _Row(
                question: q,
                at: soundClock(context, q.event, night),
                playing: state.playing == q.event.id,
              ),
            ),
        ],
      ),
    );
  }

  static String _count(int n) => switch (n) {
    1 => 'One sound',
    2 => 'Two sounds',
    _ => 'Three sounds',
  };
}

class _Row extends StatelessWidget {
  const _Row({required this.question, required this.at, required this.playing});

  final SoundQuestion question;
  final String at;
  final bool playing;

  @override
  Widget build(BuildContext context) {
    final c = context.gn;
    final cubit = context.read<SoundQuestionsCubit>();
    final thanked = question.step == SoundQuestionStep.thanked;
    final head = Row(
      spacing: 12,
      children: [
        if (thanked)
          SizedBox.square(
            dimension: 40,
            child: Center(
              child: GnIcon(GnIcons.check, size: 22, color: c.success),
            ),
          )
        else
          GnIconButton(
            icon: playing ? GnIcons.pause : GnIcons.play,
            semanticLabel: playing ? 'Stop the clip' : 'Play the clip',
            toggled: playing,
            onPressed: () => cubit.play(question),
          ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                thanked
                    ? 'Thanks! That helps Puff learn.'
                    : _ask(question.event.kind),
                style: GnType.body.copyWith(color: c.ink),
              ),
              Text(at, style: GnType.bodySm.copyWith(color: c.inkMuted)),
            ],
          ),
        ),
      ],
    );
    if (thanked) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: head,
      );
    }
    final no = question.step == SoundQuestionStep.whatWasIt;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 8,
        children: [
          head,
          Padding(
            // Under the question, past the play button.
            padding: const EdgeInsets.only(left: 52),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 8,
              children: [
                Wrap(
                  spacing: GnSpace.sm,
                  runSpacing: GnSpace.sm,
                  children: [
                    GnChip.tag(
                      'Yes',
                      selected: false,
                      onTap: () => cubit.yes(question),
                    ),
                    GnChip.tag(
                      'No',
                      selected: no,
                      onTap: () => cubit.no(question),
                    ),
                  ],
                ),
                if (no) ...[
                  Text(
                    'What was it?',
                    style: GnType.bodySm.copyWith(color: c.inkMuted),
                  ),
                  Wrap(
                    spacing: GnSpace.sm,
                    runSpacing: GnSpace.sm,
                    children: [
                      for (final kind in question.otherKinds)
                        GnChip.tag(
                          kind == SoundKind.noise
                              ? 'Something else'
                              : kindName(kind),
                          selected: false,
                          onTap: () => cubit.wasIt(question, kind),
                        ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  static String _ask(SoundKind kind) => switch (kind) {
    SoundKind.snoring => 'Was this snoring?',
    SoundKind.cough => 'Was this a cough?',
    SoundKind.speech => 'Was this talking?',
    // Noise is never asked about.
    SoundKind.noise => 'Was this a loud noise?',
  };
}
