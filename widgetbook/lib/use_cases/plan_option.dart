import 'package:good_night/core/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'frame.dart';

@widgetbook.UseCase(name: 'Yearly and Monthly', type: GnPlanOption)
Widget planOptions(BuildContext context) {
  var yearly = true;
  return frame(
    StatefulBuilder(
      builder: (context, setState) => Column(
        spacing: 8,
        children: [
          GnPlanOption(
            name: 'Yearly',
            chip: '7 days free',
            price: r'$49.99/year · $4.17/month',
            picked: yearly,
            onTap: () => setState(() => yearly = true),
          ),
          GnPlanOption(
            name: 'Monthly',
            price: r'$9.99/month · no trial',
            picked: !yearly,
            onTap: () => setState(() => yearly = false),
          ),
        ],
      ),
    ),
  );
}

@widgetbook.UseCase(name: 'Disabled while buying', type: GnPlanOption)
Widget disabledPlanOption(BuildContext context) => frame(
  const GnPlanOption(
    name: 'Monthly',
    price: r'$9.99/month · no trial',
    picked: false,
    onTap: null,
  ),
);
