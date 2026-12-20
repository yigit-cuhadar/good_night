import 'package:good_night/core/design/design.dart';
import 'package:good_night/core/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'frame.dart';

/// [build] again, playing from the start, each time Replay is tapped.
class _Replay extends StatefulWidget {
  const _Replay(this.build);

  final Widget Function() build;

  @override
  State<_Replay> createState() => _ReplayState();
}

class _ReplayState extends State<_Replay> {
  var _run = 0;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    spacing: 16,
    children: [
      KeyedSubtree(key: ValueKey(_run), child: widget.build()),
      GnButton(
        label: 'Replay',
        kind: GnButtonKind.secondary,
        small: true,
        onPressed: () => setState(() => _run++),
      ),
    ],
  );
}

@widgetbook.UseCase(name: 'Yearly with the trial', type: TrialTimeline)
Widget trialTimeline(BuildContext context) => frame(
  _Replay(
    () => TrialTimeline(
      steps: const [
        (icon: GnIcons.unlock, title: 'Today', line: 'Full access, free'),
        (
          icon: GnIcons.bell,
          title: 'Day 6',
          line: 'We remind you it ends tomorrow',
        ),
        (
          icon: GnIcons.star,
          title: 'Day 7',
          line: r'$39.99/year starts, unless you cancel',
        ),
      ],
      sentence: context.knobs.string(
        label: 'Sentence',
        initialValue: 'Cancel any time. Nothing is charged before day 7.',
      ),
    ),
  ),
);

@widgetbook.UseCase(name: 'Notifications off', type: TrialTimeline)
Widget notificationsOffTimeline(BuildContext context) => frame(
  _Replay(
    () => const TrialTimeline(
      steps: [
        (icon: GnIcons.unlock, title: 'Today', line: 'Full access, free'),
        (
          icon: GnIcons.bell,
          title: 'Day 6',
          line: 'Check the date in Settings',
        ),
        (
          icon: GnIcons.star,
          title: 'Day 7',
          line: r'$39.99/year starts, unless you cancel',
        ),
      ],
      sentence: 'Cancel any time. Nothing is charged before day 7.',
    ),
  ),
);

@widgetbook.UseCase(name: 'Monthly, no trial', type: TrialTimeline)
Widget monthlyTimeline(BuildContext context) => frame(
  _Replay(
    () => const TrialTimeline(
      steps: [
        (icon: GnIcons.unlock, title: 'Today', line: r'$7.99, full access'),
        (
          icon: GnIcons.star,
          title: 'Every month',
          line: r'$7.99 renews, until you cancel',
        ),
      ],
      sentence: 'Cancel any time in Settings.',
    ),
  ),
);

@widgetbook.UseCase(name: 'Yearly with the trial', type: TrialShield)
Widget trialShield(BuildContext context) => frame(
  _Replay(
    () => const TrialShield(
      title: 'Nothing charged',
      line: 'before day 7',
      below: Text.rich(
        TextSpan(
          children: [
            TextSpan(text: 'Free until day 7, then '),
            TextSpan(
              text: r'$39.99/year',
              style: TextStyle(fontWeight: FontWeight.w800),
            ),
            TextSpan(text: ' unless you cancel. We remind you on day 6.'),
          ],
        ),
      ),
    ),
  ),
);

@widgetbook.UseCase(name: 'Monthly, no trial', type: TrialShield)
Widget monthlyShield(BuildContext context) => frame(
  _Replay(
    () => const TrialShield(
      title: 'Cancel',
      line: 'any time',
      below: Text.rich(
        TextSpan(
          children: [
            TextSpan(
              text: r'$7.99',
              style: TextStyle(fontWeight: FontWeight.w800),
            ),
            TextSpan(text: ' today, then every month until you cancel.'),
          ],
        ),
      ),
    ),
  ),
);

@widgetbook.UseCase(name: 'A week, lighting', type: TrialNights)
Widget trialNightsLighting(BuildContext context) => frame(
  _Replay(
    () => TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 7),
      duration: const Duration(milliseconds: 2940),
      builder: (context, lit, _) => TrialNights(
        nights: 7,
        lit: lit,
        first: 'Tonight',
        bell: (moon: 5, label: 'Night 6'),
        last: 'Night 7',
        semanticLabel:
            '7 free nights, starting tonight, with a reminder '
            'on night 6.',
      ),
    ),
  ),
);

@widgetbook.UseCase(name: 'Any trial, any moment', type: TrialNights)
Widget trialNights(BuildContext context) {
  final nights = context.knobs.int.slider(
    label: 'Nights',
    initialValue: 7,
    min: 3,
    max: 31,
  );
  return frame(
    TrialNights(
      nights: nights,
      lit: context.knobs.double.slider(
        label: 'Lit',
        initialValue: 5,
        min: 0,
        max: 31,
      ),
      first: 'Tonight',
      bell: (moon: nights - 2, label: 'Night ${nights - 1}'),
      last: 'Night $nights',
      semanticLabel: '$nights free nights',
    ),
  );
}

@widgetbook.UseCase(name: 'Too short for a reminder', type: TrialNights)
Widget trialNightsNoReminder(BuildContext context) => frame(
  const TrialNights(
    nights: 2,
    lit: 2,
    first: 'Tonight',
    bell: null,
    last: 'Night 2',
    semanticLabel: '2 free nights, starting tonight.',
  ),
);
