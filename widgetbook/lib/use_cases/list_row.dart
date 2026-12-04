import 'package:material_ui/material_ui.dart';
import 'package:good_night/core/design/design.dart';
import 'package:good_night/core/widgets/widgets_a.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

Widget _padded(Widget child) => Padding(
  padding: const EdgeInsets.all(GnSpace.md),
  child: SizedBox(width: 358, child: child),
);

@widgetbook.UseCase(name: 'Value and chevron', type: GnListRow)
Widget valueRows(BuildContext context) => _padded(
  GnListCard(
    children: [
      GnListRow(
        icon: GnIcons.bell,
        title: 'Bedtime reminder',
        value: '22:30',
        onTap: () {},
      ),
      GnListRow(
        icon: GnIcons.heart,
        title: 'Apple Health',
        value: 'Connected',
        onTap: () {},
      ),
      GnListRow(
        icon: GnIcons.mic,
        title: 'Sound clips',
        subtitle: 'Snoring, coughing, talking',
        value: 'Keep 7 days',
        onTap: () {},
      ),
      GnListRow(icon: GnIcons.lock, title: 'Data and privacy', onTap: () {}),
    ],
  ),
);

@widgetbook.UseCase(name: 'Destructive and disabled', type: GnListRow)
Widget destructiveRows(BuildContext context) => _padded(
  GnListCard(
    children: [
      GnListRow(icon: GnIcons.chat, title: 'Help and feedback', onTap: () {}),
      GnListRow(
        icon: GnIcons.trash,
        title: 'Delete account',
        destructive: true,
        onTap: () {},
      ),
      GnListRow(
        icon: GnIcons.mail,
        title: 'Email',
        value: 'Linked',
        enabled: false,
        onTap: () {},
      ),
    ],
  ),
);

/// Stands in for the Switch component, which another build provides.
@widgetbook.UseCase(name: 'With a switch', type: GnListRow)
Widget switchRow(BuildContext context) => _padded(
  GnListCard(
    children: [
      GnListRow(
        icon: GnIcons.bell,
        title: 'Bedtime reminder',
        subtitle: '30 min before bed',
        trailing: Switch(
          value: context.knobs.boolean(label: 'On', initialValue: true),
          onChanged: (_) {},
        ),
      ),
    ],
  ),
);
