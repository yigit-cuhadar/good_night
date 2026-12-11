import 'package:good_night/core/design/design.dart';
import 'package:good_night/core/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'frame.dart';

@widgetbook.UseCase(name: 'Many · two picked', type: GnChoiceList)
Widget manyChoices(BuildContext context) {
  var values = <String>{'sleep', 'rested'};
  return frame(
    StatefulBuilder(
      builder: (context, setState) => GnChoiceList<String>.multi(
        values: values,
        onChanged: (v) => setState(() => values = v),
        options: const [
          GnChoiceOption(
            value: 'sleep',
            label: 'Falling asleep',
            icon: GnIcons.moon,
          ),
          GnChoiceOption(
            value: 'through',
            label: 'Sleeping through the night',
            icon: GnIcons.bed,
          ),
          GnChoiceOption(
            value: 'rested',
            label: 'Waking up rested',
            icon: GnIcons.sun,
          ),
        ],
      ),
    ),
  );
}

@widgetbook.UseCase(name: 'One · picked and disabled', type: GnChoiceList)
Widget oneChoice(BuildContext context) {
  var value = '6-8';
  return frame(
    StatefulBuilder(
      builder: (context, setState) => GnChoiceList<String>.single(
        value: value,
        onChanged: (v) => setState(() => value = v),
        options: const [
          GnChoiceOption(value: '<6', label: 'Under 6 hours'),
          GnChoiceOption(value: '6-8', label: '6 to 8 hours'),
          GnChoiceOption(value: '>8', label: 'Over 8 hours', enabled: false),
        ],
      ),
    ),
  );
}

@widgetbook.UseCase(name: 'Large (onboarding)', type: GnChoiceList)
Widget largeChoices(BuildContext context) {
  var values = <String>{'sleep'};
  return frame(
    StatefulBuilder(
      builder: (context, setState) => GnChoiceList<String>.multi(
        values: values,
        onChanged: (v) => setState(() => values = v),
        large: true,
        options: const [
          GnChoiceOption(
            value: 'sleep',
            label: 'Falling asleep',
            icon: GnIcons.moon,
          ),
          GnChoiceOption(
            value: 'through',
            label: 'Sleeping through the night',
            icon: GnIcons.bed,
          ),
          GnChoiceOption(
            value: 'rested',
            label: 'Waking up rested',
            icon: GnIcons.sun,
          ),
        ],
      ),
    ),
  );
}

@widgetbook.UseCase(name: 'With a line under (Language)', type: GnChoice)
Widget subtitledChoice(BuildContext context) {
  var phone = true;
  return frame(
    StatefulBuilder(
      builder: (context, setState) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 9,
        children: [
          GnChoice(
            label: "Phone's language",
            subtitle: 'English',
            picked: phone,
            onTap: () => setState(() => phone = true),
          ),
          GnChoice(
            label: 'English',
            picked: !phone,
            onTap: () => setState(() => phone = false),
          ),
        ],
      ),
    ),
  );
}
