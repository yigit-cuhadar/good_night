import 'package:material_ui/material_ui.dart';
import 'package:good_night/core/design/design.dart';
import 'package:good_night/core/widgets/widgets_a.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

Widget _padded(Widget child) => Padding(
  padding: const EdgeInsets.all(GnSpace.md),
  child: SizedBox(width: 358, child: child),
);

@widgetbook.UseCase(name: 'Bar, onboarding', type: GnProgressBar)
Widget bar(BuildContext context) => _padded(
  GnProgressBar(
    value: context.knobs.double.slider(
      label: 'Value',
      initialValue: .22,
      min: 0,
      max: 1,
    ),
  ),
);

@widgetbook.UseCase(name: 'Steps', type: GnProgressBar)
Widget steps(BuildContext context) => _padded(
  GnProgressBar.steps(
    steps: 4,
    done: context.knobs.int.slider(
      label: 'Done',
      initialValue: 2,
      min: 0,
      max: 4,
    ),
  ),
);
