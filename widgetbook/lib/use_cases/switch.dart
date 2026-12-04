import 'package:good_night/core/widgets/widgets_b.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'frame.dart';

Widget _switch(bool initial, {bool enabled = true}) {
  var value = initial;
  return StatefulBuilder(
    builder: (context, setState) => GnSwitch(
      value: value,
      semanticLabel: 'Reminder',
      onChanged: enabled ? (v) => setState(() => value = v) : null,
    ),
  );
}

@widgetbook.UseCase(name: 'Off', type: GnSwitch)
Widget switchOff(BuildContext context) => frame(_switch(false));

@widgetbook.UseCase(name: 'On', type: GnSwitch)
Widget switchOn(BuildContext context) => frame(_switch(true));

@widgetbook.UseCase(name: 'Disabled', type: GnSwitch)
Widget switchDisabled(BuildContext context) =>
    frame(_switch(true, enabled: false));
