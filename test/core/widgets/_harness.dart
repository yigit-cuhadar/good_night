import 'package:good_night/core/design/design.dart';
import 'package:material_ui/material_ui.dart';

/// [child] under the Night Garden theme, 24-hour clock unless [use24h] is
/// false.
Widget gnHarness(Widget child, {bool use24h = true, double width = 358}) =>
    MaterialApp(
      theme: gnTheme(),
      builder: (context, app) => MediaQuery(
        data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: use24h),
        child: app!,
      ),
      home: Scaffold(
        body: Align(
          alignment: Alignment.topCenter,
          child: SizedBox(width: width, child: child),
        ),
      ),
    );
