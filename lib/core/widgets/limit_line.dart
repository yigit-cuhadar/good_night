import 'package:material_ui/material_ui.dart';

import '../design/design.dart';

/// The line under a wheel that says why the value on it cannot be used and
/// names the limit, read out as it appears. While not [shown] it keeps its
/// room, so nothing around it moves as it comes and goes.
class GnLimitLine extends StatelessWidget {
  const GnLimitLine(this.message, {super.key, required this.shown});

  final String message;
  final bool shown;

  @override
  Widget build(BuildContext context) => Visibility(
    visible: shown,
    maintainState: true,
    maintainAnimation: true,
    maintainSize: true,
    child: Semantics(
      container: true,
      liveRegion: true,
      child: Text(
        message,
        textAlign: TextAlign.center,
        style: GnType.bodySm.copyWith(color: context.gn.ink),
      ),
    ),
  );
}
