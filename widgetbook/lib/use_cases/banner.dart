import 'package:material_ui/material_ui.dart';
import 'package:good_night/core/design/design.dart';
import 'package:good_night/core/widgets/widgets_a.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

Widget _padded(Widget child) => Padding(
  padding: const EdgeInsets.all(GnSpace.md),
  child: SizedBox(width: 358, child: child),
);

@widgetbook.UseCase(name: 'Permission off', type: GnBanner)
Widget permissionBanner(BuildContext context) => _padded(
  GnBanner(
    icon: GnIcons.mic,
    title: context.knobs.string(
      label: 'Title',
      initialValue: 'Microphone is off',
    ),
    message: 'Without it the night cannot be measured.',
    actionLabel: 'Turn on',
    onAction: () {},
  ),
);

@widgetbook.UseCase(name: 'Info', type: GnBanner)
Widget infoBanner(BuildContext context) => _padded(
  GnBanner.info(
    message: context.knobs.string(
      label: 'Message',
      initialValue: 'Three more nights and Insights opens.',
    ),
  ),
);
