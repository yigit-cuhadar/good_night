import 'package:good_night/core/design/design.dart';
import 'package:good_night/core/scene/star_field.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

Widget _box(Widget child, double height) => Padding(
  padding: const EdgeInsets.all(16),
  child: Align(
    alignment: Alignment.topLeft,
    child: ClipRRect(
      borderRadius: BorderRadius.circular(22),
      child: SizedBox(width: 358, height: height, child: child),
    ),
  ),
);

@widgetbook.UseCase(name: 'The sky', type: StarField)
Widget starField(BuildContext context) => _box(const StarField(), 260);

/// Tap to gather it again.
class _Replay extends StatefulWidget {
  const _Replay();

  @override
  State<_Replay> createState() => _ReplayState();
}

class _ReplayState extends State<_Replay> {
  var _round = 0;

  @override
  Widget build(BuildContext context) => GestureDetector(
    behavior: HitTestBehavior.opaque,
    onTap: () => setState(() => _round++),
    child: Stack(
      fit: StackFit.expand,
      children: [
        const StarField(),
        Positioned(
          left: 2,
          right: 2,
          top: 80,
          child: StarGather(
            key: ValueKey(_round),
            seed: _round,
            child: Text(
              'Putting your plan together',
              textAlign: TextAlign.center,
              style: GnType.heading.copyWith(color: context.gn.ink),
            ),
          ),
        ),
      ],
    ),
  );
}

@widgetbook.UseCase(name: 'Content gathering (tap to replay)', type: StarGather)
Widget starGather(BuildContext context) => _box(const _Replay(), 200);
