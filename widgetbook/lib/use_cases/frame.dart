import 'package:material_ui/material_ui.dart';

/// [child] at the studio's 358 px column, on the page.
Widget frame(Widget child, {double width = 358}) => Padding(
  padding: const EdgeInsets.all(16),
  child: Align(
    alignment: Alignment.topLeft,
    child: SizedBox(width: width, child: child),
  ),
);

/// [child] on the phone's 12-hour clock.
Widget twelveHour(BuildContext context, Widget child) => MediaQuery(
  data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: false),
  child: child,
);

/// [child] on the phone's 24-hour clock.
Widget twentyFourHour(BuildContext context, Widget child) => MediaQuery(
  data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: true),
  child: child,
);
