import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/design/design.dart';
import '../../../../core/l10n/l10n.dart';
import '../../../../core/mascot/puff.dart';
import '../../../../core/scene/star_field.dart';
import '../../../../core/scene/top_bar_fade.dart';
import '../../../../core/widgets/gn_tappable.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../music_bed/presentation/music_bed_cubit.dart';
import '../../domain/onboarding_moments.dart';
import '../paywall_stage_cubit.dart';
import '../trial_story.dart';
import 'step_layout.dart';

/// The trial step before the paywall
/// (design/canvas/night_sounds_trial_picks.html › TR A): on the starry sky,
/// a moon for each of the [story]'s nights lights in turn with a light
/// haptic, the bell ringing at the reminder's night, and the rows rise in
/// with their moons; then the button, "Try for" the zero
/// [price], opens the paywall. It plays in full and has no Back.
class TrialNightsStep extends StatefulWidget {
  const TrialNightsStep({
    super.key,
    required this.story,
    required this.reminds,
    required this.price,
  });

  final TrialStory story;

  /// Whether the reminder can be promised ([trialRemindsWith]).
  final bool reminds;

  /// Zero in the store's currency, as the paywall's button shows it.
  final String price;

  @override
  State<TrialNightsStep> createState() => _TrialNightsStepState();
}

class _TrialNightsStepState extends State<TrialNightsStep>
    with SingleTickerProviderStateMixin {
  late final _timing = TrialStoryTiming(widget.story.nights);
  late final _ticks = TrialNightTicks(
    context.read<OnboardingMoments>(),
    _timing,
  );
  late final _clock = AnimationController(
    vsync: this,
    duration: Duration(milliseconds: (_timing.done * 1000).round()),
  );

  double get _seconds => _clock.value * _timing.done;

  @override
  void initState() {
    super.initState();
    context.read<PaywallStageCubit>().trialStepShown();
    _clock
      ..addListener(() => _ticks.at(_seconds))
      ..forward();
  }

  @override
  void dispose() {
    _clock.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    final top = MediaQuery.paddingOf(context).top;
    final text = TrialStoryText(
      l10n: context.l10n,
      nights: widget.story.nights,
      reminderNight: widget.story.reminderNight,
      reminds: widget.reminds,
    );
    return Stack(
      fit: StackFit.expand,
      children: [
        const StarField(),
        AnimatedBuilder(
          animation: _clock,
          builder: (context, _) {
            final seconds = _seconds;
            final action = _timing.actionShown(seconds);
            return StepLayout(
              content: [
                SizedBox(height: top + GnHitArea.size),
                const Center(child: Puff(state: PuffState.idle, size: 96)),
                const SizedBox(height: GnSpace.lg),
                Text(
                  text.title,
                  textAlign: TextAlign.center,
                  style: GnType.hero.copyWith(color: gn.ink),
                ),
                const SizedBox(height: GnSpace.xl),
                TrialNights(
                  nights: widget.story.nights,
                  lit: _timing.litAt(seconds),
                  first: text.first,
                  bell: switch ((widget.story.reminderNight, text.bell)) {
                    (final night?, final label?) => (
                      moon: night - 1,
                      label: label,
                    ),
                    _ => null,
                  },
                  last: text.last,
                  semanticLabel: text.nightsLabel,
                ),
                const SizedBox(height: GnSpace.xl),
                for (final (i, row) in text.rows.indexed) ...[
                  if (i > 0) const SizedBox(height: 14),
                  _Rising(
                    shown: _timing.rowShown(row.night, seconds),
                    child: _Row(row: row, first: i == 0),
                  ),
                ],
              ],
              actions: BottomActions(
                children: [
                  IgnorePointer(
                    ignoring: action == 0,
                    child: Opacity(
                      opacity: action,
                      child: GnButton(
                        label: context.l10n.onboardingTrialTryFor(widget.price),
                        fullWidth: true,
                        onPressed: context
                            .read<PaywallStageCubit>()
                            .trialStepPassed,
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
        const Positioned(left: 0, right: 0, top: 0, child: TopBarFade()),
        PositionedDirectional(
          top: top + 6,
          end: 18,
          child: BlocBuilder<MusicBedCubit, MusicBedState>(
            builder: (context, bed) => GnMusicButton(
              playing: bed.audible,
              muted: bed.muted,
              onPressed: () =>
                  context.read<MusicBedCubit>().setMuted(!bed.muted),
            ),
          ),
        ),
      ],
    );
  }
}

/// [child] fading in and rising into place as [shown] goes from 0 to 1.
class _Rising extends StatelessWidget {
  const _Rising({required this.shown, required this.child});

  final double shown;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final eased = Curves.easeOut.transform(shown);
    return Opacity(
      opacity: eased,
      child: Transform.translate(
        offset: Offset(0, GnSpace.md * (1 - eased)),
        child: child,
      ),
    );
  }
}

/// A row: its night in a dot, tonight's lit, then what happens and how.
class _Row extends StatelessWidget {
  const _Row({required this.row, required this.first});

  final TrialRow row;
  final bool first;

  static const _dot = 36.0;

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 14,
      children: [
        ExcludeSemantics(
          child: Container(
            width: _dot,
            height: _dot,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: first ? gn.accent : gn.accentSoft,
            ),
            child: Text(
              '${row.night}',
              style: GnType.title.copyWith(
                color: first ? gn.onAccent : gn.onAccentSoft,
              ),
            ),
          ),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(row.title, style: GnType.title.copyWith(color: gn.ink)),
              Text(row.line, style: GnType.bodySm.copyWith(color: gn.inkMuted)),
            ],
          ),
        ),
      ],
    );
  }
}
