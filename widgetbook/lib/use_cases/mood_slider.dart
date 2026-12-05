import 'package:good_night/core/mascot/puff.dart';
import 'package:good_night/core/scene/night_scene.dart';
import 'package:good_night/core/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'frame.dart';

class _Mood extends StatefulWidget {
  const _Mood({this.start = MoodSlider.start, this.withPuff = false});

  final int start;
  final bool withPuff;

  @override
  State<_Mood> createState() => _MoodState();
}

class _MoodState extends State<_Mood> {
  late var _value = widget.start;

  @override
  Widget build(BuildContext context) => frame(
    Column(
      children: [
        if (widget.withPuff)
          ClipRRect(
            borderRadius: BorderRadius.circular(22),
            child: SizedBox(
              height: 200,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  const NightScene(phase: ScenePhase.dawn),
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Puff(
                      state: MoodSlider.puffs[_value - 1],
                      size: 132,
                      lively: true,
                    ),
                  ),
                ],
              ),
            ),
          ),
        MoodSlider(
          value: _value,
          onChanged: (value) => setState(() => _value = value),
        ),
      ],
    ),
  );
}

@widgetbook.UseCase(name: 'Awful', type: MoodSlider)
Widget moodSliderAwful(BuildContext context) => const _Mood(start: 1);

@widgetbook.UseCase(name: 'Poor', type: MoodSlider)
Widget moodSliderPoor(BuildContext context) => const _Mood(start: 2);

@widgetbook.UseCase(name: 'Start · Okay', type: MoodSlider)
Widget moodSlider(BuildContext context) => const _Mood();

@widgetbook.UseCase(name: 'Good', type: MoodSlider)
Widget moodSliderGood(BuildContext context) => const _Mood(start: 4);

@widgetbook.UseCase(name: 'Great', type: MoodSlider)
Widget moodSliderGreat(BuildContext context) => const _Mood(start: 5);

/// Drag the knob: it snaps to each stop, the bubble rides it and a
/// selection haptic ticks at each stop (on a device).
@widgetbook.UseCase(name: 'Dragging', type: MoodSlider)
Widget moodSliderDragging(BuildContext context) => const _Mood(start: 2);

@widgetbook.UseCase(name: 'Puff follows', type: MoodSlider)
Widget moodSliderPuff(BuildContext context) => const _Mood(withPuff: true);
