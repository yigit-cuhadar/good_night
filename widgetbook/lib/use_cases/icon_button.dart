import 'package:material_ui/material_ui.dart';
import 'package:good_night/core/design/design.dart';
import 'package:good_night/core/widgets/widgets_a.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

Widget _row(List<Widget> children) => Padding(
  padding: const EdgeInsets.all(GnSpace.md),
  child: Row(mainAxisSize: MainAxisSize.min, spacing: 10, children: children),
);

@widgetbook.UseCase(name: 'On a page', type: GnIconButton)
Widget pageIconButtons(BuildContext context) => _row([
  GnIconButton(icon: GnIcons.back, semanticLabel: 'Back', onPressed: () {}),
  GnIconButton(
    icon: GnIcons.settings,
    semanticLabel: 'Settings',
    onPressed: () {},
  ),
  GnIconButton(icon: GnIcons.close, semanticLabel: 'Close', onPressed: () {}),
]);

@widgetbook.UseCase(name: 'Bare', type: GnIconButton)
Widget bareIconButtons(BuildContext context) => _row([
  GnIconButton(
    icon: GnIcons.info,
    semanticLabel: 'Info',
    bare: true,
    onPressed: () {},
  ),
  GnIconButton(
    icon: GnIcons.chevron,
    semanticLabel: 'Next',
    bare: true,
    onPressed: () {},
  ),
]);

@widgetbook.UseCase(name: 'Toggled on', type: GnIconButton)
Widget toggledIconButtons(BuildContext context) => _row([
  GnIconButton(
    icon: GnIcons.play,
    semanticLabel: 'Play',
    toggled: true,
    onPressed: () {},
  ),
  GnIconButton(
    icon: GnIcons.bell,
    semanticLabel: 'Reminder',
    toggled: true,
    onPressed: () {},
  ),
]);

/// Stands in for the scene, which another component draws.
@widgetbook.UseCase(name: 'On the scene', type: GnIconButton)
Widget sceneIconButtons(BuildContext context) => Padding(
  padding: const EdgeInsets.all(GnSpace.md),
  child: DecoratedBox(
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(16),
      gradient: const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Color(0xFF2A2A72), Color(0xFF6A4C93)],
      ),
    ),
    child: SizedBox(
      width: 180,
      height: 72,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 10,
        children: [
          GnIconButton(
            icon: GnIcons.back,
            semanticLabel: 'Back',
            onScene: true,
            onPressed: () {},
          ),
          GnIconButton(
            icon: GnIcons.settings,
            semanticLabel: 'Settings',
            onScene: true,
            onPressed: () {},
          ),
        ],
      ),
    ),
  ),
);
