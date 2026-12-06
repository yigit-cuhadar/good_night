import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/design/design.dart';
import '../../../core/scene/night_scene.dart';
import '../../../core/widgets/widgets.dart';
import '../../tonight/presentation/tonight_moment.dart';
import '../domain/ended_night.dart';
import 'check_in_cubit.dart';
import 'night_figures.dart';

/// Morning check-in on the dawn scene: how the night felt, with Puff
/// following the slider, and an optional note. Skip and See my night both
/// end in [onDone] with the night to report. Needs a [CheckInCubit].
class CheckInView extends StatefulWidget {
  const CheckInView({
    super.key,
    required this.title,
    required this.start,
    required this.end,
    required this.onDone,
    this.onLeave,
  });

  /// The dawn header's height; Sleep mode's dawn draws up into it.
  static const headerHeight = 300.0;

  /// "Friday night".
  final String title;

  /// The night's bed and wake on the local clock.
  final DateTime start;
  final DateTime end;
  final ValueChanged<EndedNight> onDone;

  /// Offered when the night cannot be finished: back to Tonight, leaving
  /// the night to be finished later.
  final VoidCallback? onLeave;

  @override
  State<CheckInView> createState() => _CheckInViewState();
}

class _CheckInViewState extends State<CheckInView> {
  late final _note = TextEditingController(
    text: context.read<CheckInCubit>().state.note,
  );

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.gn;
    final cubit = context.read<CheckInCubit>();
    final state = context.watch<CheckInCubit>().state;
    final moment = TonightMoment.at(DateTime.now());
    return BlocListener<CheckInCubit, CheckInState>(
      listenWhen: (before, now) => before.status != now.status,
      listener: (context, state) {
        switch (state.status) {
          case CheckInStatus.done:
            widget.onDone(state.ended!);
          case CheckInStatus.failed:
            final leave = widget.onLeave;
            showGnSnackbar(
              context,
              leave == null
                  ? 'Could not finish the night. Try again.'
                  : 'Could not finish the night. Try again, or go back: '
                        'it is finished the next time GoodNight opens.',
              error: true,
              actionLabel: leave == null ? null : 'Back to Tonight',
              onAction: leave,
            );
          case CheckInStatus.editing:
            // Answers loaded from the night.
            if (_note.text != state.note) _note.text = state.note;
          case CheckInStatus.loading || CheckInStatus.saving:
        }
      },
      child: Column(
        children: [
          SceneHeader.home(
            phase: ScenePhase.dawn,
            eyebrow: moment.weekday,
            // Morning check-in follows the ring, which says good morning at
            // any hour.
            title: 'Good morning',
            puff: MoodSlider.puffs[state.mood - 1],
            onSkip: cubit.skip,
            height: CheckInView.headerHeight,
            puffSize: 132,
            livelyPuff: true,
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
                      spacing: GnSpace.md,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            spacing: 2,
                            children: [
                              Text(
                                'How do you feel?',
                                style: GnType.title.copyWith(
                                  fontSize: 20,
                                  height: 26 / 20,
                                  color: c.ink,
                                ),
                              ),
                              Text(
                                '${widget.title} · '
                                '${formatClock(context, widget.start)} – '
                                '${formatClock(context, widget.end)}',
                                style: GnType.bodySm.copyWith(
                                  color: c.inkMuted,
                                ),
                              ),
                            ],
                          ),
                        ),
                        MoodSlider(value: state.mood, onChanged: cubit.setMood),
                        GnTextField(
                          label: 'Note',
                          hint: 'Anything about the night? (optional)',
                          controller: _note,
                          textInputAction: TextInputAction.done,
                          onChanged: cubit.setNote,
                        ),
                        const Spacer(),
                        GnButton(
                          label: 'See my night',
                          fullWidth: true,
                          busy: state.status == CheckInStatus.saving,
                          onPressed: state.status == CheckInStatus.loading
                              ? null
                              : cubit.submit,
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
    );
  }
}
