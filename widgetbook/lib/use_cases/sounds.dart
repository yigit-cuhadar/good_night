import 'package:good_night/core/design/design.dart';
import 'package:good_night/core/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'frame.dart';

@widgetbook.UseCase(name: 'Every sound', type: GnSoundGlyph)
Widget soundGlyphs(BuildContext context) => frame(
  Wrap(
    spacing: 16,
    runSpacing: 16,
    children: [
      for (final muted in [false, true])
        for (final sound in GnSound.values)
          GnSoundGlyph(sound, size: 40, muted: muted),
    ],
  ),
);

@widgetbook.UseCase(name: 'A night of sounds', type: GnSoundLane)
Widget soundLane(BuildContext context) => frame(
  const GnSoundLane(
    marks: [
      GnSoundMark(GnSound.snoring, .12),
      GnSoundMark(GnSound.snoring, .16),
      GnSoundMark(GnSound.cough, .31),
      GnSoundMark(GnSound.talking, .48),
      GnSoundMark(GnSound.snoring, .55),
      GnSoundMark(GnSound.noise, .72),
      GnSoundMark(GnSound.snoring, .86),
    ],
    start: TimeOfDay(hour: 23, minute: 10),
    length: Duration(hours: 7, minutes: 52),
  ),
);

@widgetbook.UseCase(name: 'Quiet night', type: GnSoundLane)
Widget quietSoundLane(BuildContext context) => frame(
  const GnSoundLane(
    marks: [],
    start: TimeOfDay(hour: 23, minute: 10),
    length: Duration(hours: 7, minutes: 52),
  ),
);

@widgetbook.UseCase(name: 'Sounds on a timer', type: GnSoundLane)
Widget timerSoundLane(BuildContext context) => frame(
  const GnSoundLane(
    marks: [
      GnSoundMark(GnSound.snoring, .2),
      GnSoundMark(GnSound.cough, .31),
      GnSoundMark(GnSound.snoring, .55),
    ],
    shaded: [(0, .1)],
    start: TimeOfDay(hour: 23, minute: 10),
    length: Duration(hours: 7, minutes: 52),
  ),
);

@widgetbook.UseCase(name: 'Playing', type: GnClipSheet)
Widget clipSheet(BuildContext context) => SizedBox(
  width: 390,
  height: 520,
  child: ColoredBox(
    color: context.gn.scrim,
    child: Align(
      alignment: Alignment.bottomCenter,
      child: GnClipSheet(
        sound: context.knobs.object.dropdown(
          label: 'Sound',
          options: GnSound.values,
          labelBuilder: (sound) => sound.name,
        ),
        title: 'Snoring',
        subtitle: '02:40 · 3 of 20',
        levels: [
          for (var i = 0; i < GnClipSheet.bars; i++)
            .2 + .8 * ((i * 37) % 11) / 10,
        ],
        position: const Duration(seconds: 4),
        length: const Duration(seconds: 12),
        playing: context.knobs.boolean(label: 'Playing', initialValue: true),
        onPlayPause: () {},
        onPrevious: () {},
        onNext: () {},
        onDelete: () {},
        onClose: () {},
      ),
    ),
  ),
);
