import 'package:good_night/core/design/design.dart';
import 'package:good_night/core/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

/// The pill on the sleep ground; press and hold it.
class _Hold extends StatefulWidget {
  const _Hold({this.bright = false, this.label});

  final bool bright;
  final String? label;

  @override
  State<_Hold> createState() => _HoldState();
}

class _HoldState extends State<_Hold> with SingleTickerProviderStateMixin {
  late final _progress = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 2),
  );

  @override
  void dispose() {
    _progress.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ColoredBox(
    color: context.gn.sleepGround,
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: SizedBox(
        width: 342,
        child: GnHoldButton(
          progress: _progress,
          label:
              widget.label ??
              (widget.bright ? 'Hold to stop' : 'Hold to end night'),
          bright: widget.bright,
          // Starts again a moment after it completes.
          onComplete: () => Future.delayed(
            const Duration(seconds: 1),
            () => mounted ? _progress.value = 0 : null,
          ),
        ),
      ),
    ),
  );
}

@widgetbook.UseCase(name: 'Hold to end night', type: GnHoldButton)
Widget holdButton(BuildContext context) => const _Hold();

@widgetbook.UseCase(name: 'Hold to stop, bright', type: GnHoldButton)
Widget holdToStop(BuildContext context) => const _Hold(bright: true);

@widgetbook.UseCase(name: 'A long label', type: GnHoldButton)
Widget holdLongLabel(BuildContext context) =>
    const _Hold(label: 'Tartsd lenyomva az éjszaka befejezéséhez');
