import 'package:material_ui/material_ui.dart';
import 'package:good_night/core/scene/night_scene.dart';
import 'package:good_night/core/design/design.dart';
import 'package:good_night/core/widgets/widgets.dart';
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

@widgetbook.UseCase(name: 'Bare · disabled', type: GnIconButton)
Widget disabledIconButtons(BuildContext context) => _row([
  GnIconButton(
    icon: GnIcons.back,
    semanticLabel: 'Previous week',
    bare: true,
    onPressed: () {},
  ),
  const GnIconButton(
    icon: GnIcons.chevron,
    semanticLabel: 'Next week',
    bare: true,
    onPressed: null,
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

@widgetbook.UseCase(name: 'On the scene', type: GnIconButton)
Widget sceneIconButtons(BuildContext context) => Padding(
  padding: const EdgeInsets.all(GnSpace.md),
  child: ClipRRect(
    borderRadius: BorderRadius.circular(16),
    child: SizedBox(
      width: 180,
      height: 72,
      child: Stack(
        fit: StackFit.expand,
        children: [
          const NightScene(phase: ScenePhase.night),
          Row(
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
        ],
      ),
    ),
  ),
);
