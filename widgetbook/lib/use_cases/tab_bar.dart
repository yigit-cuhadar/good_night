import 'package:material_ui/material_ui.dart';
import 'package:good_night/core/widgets/widgets_a.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

class _TabBarDemo extends StatefulWidget {
  const _TabBarDemo(this.initial);

  final int initial;

  @override
  State<_TabBarDemo> createState() => _TabBarDemoState();
}

class _TabBarDemoState extends State<_TabBarDemo> {
  late var _index = widget.initial;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: 390,
    child: GnTabBar(
      currentIndex: _index,
      onTap: (i) => setState(() => _index = i),
    ),
  );
}

@widgetbook.UseCase(name: 'Tonight selected', type: GnTabBar)
Widget tonightTabBar(BuildContext context) => const _TabBarDemo(0);

@widgetbook.UseCase(name: 'Sounds selected', type: GnTabBar)
Widget soundsTabBar(BuildContext context) => const _TabBarDemo(3);
