import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/design/design.dart';
import '../../../core/l10n/l10n.dart';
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
    final l10n = context.l10n;
    return GnCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 4,
        children: [
          Text(
            l10n.soundsQuestionsTitle,
            style: GnType.title.copyWith(color: c.ink),
          ),
          Text(
            l10n.soundsQuestionsCount(state.questions.length),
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
}

class _Row extends StatelessWidget {
  const _Row({required this.question, required this.at, required this.playing});

  final SoundQuestion question;
  final String at;
  final bool playing;

  @override
  Widget build(BuildContext context) {
    final c = context.gn;
    final l10n = context.l10n;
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
            semanticLabel: playing ? l10n.soundsStopClip : l10n.soundsPlayClip,
            toggled: playing,
            onPressed: () => cubit.play(question),
          ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                thanked
                    ? l10n.soundsQuestionsThanks
                    : _ask(l10n, question.event.kind),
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
                      l10n.soundsYes,
                      selected: false,
                      onTap: () => cubit.yes(question),
                    ),
                    GnChip.tag(
                      l10n.soundsNo,
                      selected: no,
                      onTap: () => cubit.no(question),
                    ),
                  ],
                ),
                if (no) ...[
                  Text(
                    l10n.soundsWhatWasIt,
                    style: GnType.bodySm.copyWith(color: c.inkMuted),
                  ),
                  Wrap(
                    spacing: GnSpace.sm,
                    runSpacing: GnSpace.sm,
                    children: [
                      for (final kind in question.otherKinds)
                        GnChip.tag(
                          kind == SoundKind.noise
                              ? l10n.soundsSomethingElse
                              : kindName(l10n, kind),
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

  static String _ask(AppLocalizations l10n, SoundKind kind) => switch (kind) {
    SoundKind.snoring => l10n.soundsAskSnoring,
    SoundKind.cough => l10n.soundsAskCough,
    SoundKind.speech => l10n.soundsAskSpeech,
    // Noise is never asked about.
    SoundKind.noise => l10n.soundsAskNoise,
  };
}
