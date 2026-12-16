import 'dart:math' as math;

import 'package:good_night/core/design/design.dart';
import 'package:good_night/core/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'frame.dart';

@widgetbook.UseCase(name: 'Consent · the story', type: PermissionVignette)
Widget vignetteConsent(BuildContext context) =>
    frame(const PermissionVignette(PermissionPicture.consent), width: 354);

@widgetbook.UseCase(name: 'Consent · agreed', type: PermissionVignette)
Widget vignetteAgreed(BuildContext context) => frame(
  const PermissionVignette(PermissionPicture.consent, agreed: true),
  width: 354,
);

@widgetbook.UseCase(name: 'Apple Health', type: PermissionVignette)
Widget vignetteHealth(BuildContext context) =>
    frame(const PermissionVignette(PermissionPicture.health), width: 354);

@widgetbook.UseCase(name: 'Microphone', type: PermissionVignette)
Widget vignetteMicrophone(BuildContext context) =>
    frame(const PermissionVignette(PermissionPicture.microphone), width: 354);

@widgetbook.UseCase(name: 'Bedtime nudge', type: PermissionVignette)
Widget vignetteNudge(BuildContext context) => frame(
  const PermissionVignette(PermissionPicture.bedtimeNudge, time: '22:30'),
  width: 354,
);

@widgetbook.UseCase(name: 'Alarms · sunrise', type: PermissionVignette)
Widget vignetteAlarms(BuildContext context) => frame(
  const PermissionVignette(PermissionPicture.alarms, time: '06:30'),
  width: 354,
);

@widgetbook.UseCase(name: 'Refused', type: PermissionVignette)
Widget vignetteRefused(BuildContext context) => frame(
  const PermissionVignette(
    PermissionPicture.bedtimeNudge,
    time: '22:30',
    refused: 'Bedtime nudge off',
  ),
  width: 354,
);

/// A year like Lisbon's: 9 h 27 min at the winter solstice, 14 h 53 min
/// at the summer one.
final _lisbonYear = [
  for (var i = 0; i < 49; i++)
    12.17 - 2.72 * math.cos(2 * math.pi * (i / 48 + 10 / 365)),
];

@widgetbook.UseCase(
  name: 'Sun times · before location',
  type: PermissionVignette,
)
Widget vignetteSunTimes(BuildContext context) => frame(
  PermissionVignette(
    PermissionPicture.sunTimes,
    sky: VignetteSky(year: _lisbonYear, today: .93, label: 'Dec · 9 h 35 min'),
  ),
  width: 354,
);

@widgetbook.UseCase(
  name: 'Sun times · from your location',
  type: PermissionVignette,
)
Widget vignetteSunTimesAllowed(BuildContext context) => frame(
  PermissionVignette(
    PermissionPicture.sunTimes,
    sky: VignetteSky(
      year: _lisbonYear,
      today: .93,
      label: 'Dec · 9 h 35 min',
      sunset: '17:14',
      sunrise: '07:39',
    ),
  ),
  width: 354,
);

@widgetbook.UseCase(name: 'Sun times · refused', type: PermissionVignette)
Widget vignetteSunTimesRefused(BuildContext context) => frame(
  Column(
    mainAxisSize: MainAxisSize.min,
    spacing: 6,
    children: [
      PermissionVignette(
        PermissionPicture.sunTimes,
        sky: VignetteSky(
          year: _lisbonYear,
          today: .93,
          label: 'Dec · 9 h 35 min',
        ),
      ),
      const VignetteChip('From your time zone', icon: GnIcons.globe),
    ],
  ),
  width: 354,
);

/// The consent step's story, then its ask; Agree closes the lock, a tap
/// elsewhere tells it again.
class _Story extends StatefulWidget {
  const _Story();

  @override
  State<_Story> createState() => _StoryState();
}

class _StoryState extends State<_Story> {
  var _round = 0;
  var _told = false;
  var _agreed = false;

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => setState(() {
        _round++;
        _told = false;
        _agreed = false;
      }),
      child: ColoredBox(
        color: gn.ground,
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 16, 18, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 14,
                children: [
                  PermissionVignette(
                    PermissionPicture.consent,
                    agreed: _agreed,
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(4, 2, 4, 0),
                    child: Text(
                      'Your sleep data',
                      style: GnType.heading.copyWith(color: gn.ink),
                    ),
                  ),
                  StoryRows(
                    key: ValueKey(_round),
                    rows: const [
                      StoryRow(
                        icon: GnIcons.movement,
                        title: 'What we process',
                        body:
                            'How you move and what your room sounds like at '
                            'night, your answers and, if you allow it, Apple '
                            'Health.',
                      ),
                      StoryRow(
                        icon: GnIcons.lock,
                        title: 'Where it goes',
                        body:
                            "Each night is backed up to your account and "
                            "helps train GoodNight's sleep model.",
                      ),
                      StoryRow(
                        icon: GnIcons.insights,
                        title: 'Usage and crash reports are on',
                        body:
                            'Linked to a random ID, not your name. Agreeing '
                            'adds the results of nights your phone measures '
                            'and where each night came from, never values '
                            'from Apple Health, or recordings. Turn them off '
                            'in Settings.',
                      ),
                    ],
                    onTold: () => setState(() => _told = true),
                  ),
                ],
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: AskPanel(
                shown: _told,
                children: [
                  GnButton(
                    label: 'Agree and continue',
                    fullWidth: true,
                    onPressed: () => setState(() => _agreed = true),
                  ),
                  Text(
                    'Not ready? Your answers stay on this phone until you '
                    'agree.',
                    textAlign: TextAlign.center,
                    style: GnType.bodySm.copyWith(color: gn.inkMuted),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

@widgetbook.UseCase(
  name: 'Story, then the ask (tap outside to replay)',
  type: StoryRows,
)
Widget storyThenAsk(BuildContext context) => Padding(
  padding: const EdgeInsets.all(16),
  child: Align(
    alignment: Alignment.topLeft,
    child: ClipRRect(
      borderRadius: BorderRadius.circular(22),
      child: const SizedBox(width: 390, height: 700, child: _Story()),
    ),
  ),
);
