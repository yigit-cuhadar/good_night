import 'package:good_night/core/mascot/puff.dart';
import 'package:good_night/core/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'frame.dart';

class _Mood extends StatefulWidget {
  const _Mood({required this.withPuff});

  final bool withPuff;

  @override
  State<_Mood> createState() => _MoodState();
}

class _MoodState extends State<_Mood> {
  var _value = MoodSlider.start;

  @override
  Widget build(BuildContext context) => frame(
    Column(
      children: [
        if (widget.withPuff)
          Puff(state: MoodSlider.puffs[_value - 1], size: 120),
        MoodSlider(
          value: _value,
          onChanged: (value) => setState(() => _value = value),
        ),
      ],
    ),
  );
}

@widgetbook.UseCase(name: 'Start · Okay', type: MoodSlider)
Widget moodSlider(BuildContext context) => const _Mood(withPuff: false);

@widgetbook.UseCase(name: 'Puff follows', type: MoodSlider)
Widget moodSliderPuff(BuildContext context) => const _Mood(withPuff: true);
