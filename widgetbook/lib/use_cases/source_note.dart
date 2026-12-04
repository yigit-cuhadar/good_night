import 'package:good_night/core/design/design.dart';
import 'package:good_night/core/widgets/widgets_b.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'frame.dart';

@widgetbook.UseCase(name: 'Phone', type: GnSourceNote)
Widget sourcePhone(BuildContext context) => frame(
  GnSourceNote(
    icon: GnIcons.info,
    text: 'Phone · stages estimated',
    link: 'How we measure',
    onLink: () {},
  ),
);

@widgetbook.UseCase(name: 'Wearable', type: GnSourceNote)
Widget sourceWearable(BuildContext context) => frame(
  GnSourceNote(
    icon: GnIcons.heart,
    text: 'Apple Watch · sounds from the phone',
    link: 'Sources',
    onLink: () {},
  ),
);

@widgetbook.UseCase(name: 'Interrupted', type: GnSourceNote)
Widget sourceInterrupted(BuildContext context) => frame(
  GnSourceNote(
    icon: GnIcons.info,
    text: 'Stopped at 03:12 · partial night',
    link: 'Why',
    onLink: () {},
    interrupted: true,
  ),
);
