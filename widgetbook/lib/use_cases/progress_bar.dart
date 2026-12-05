import 'package:material_ui/material_ui.dart';
import 'package:good_night/core/scene/night_scene.dart';
import 'package:good_night/core/design/design.dart';
import 'package:good_night/core/widgets/widgets.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

Widget _padded(Widget child) => Padding(
  padding: const EdgeInsets.all(GnSpace.md),
  child: SizedBox(width: 358, child: child),
);

@widgetbook.UseCase(name: 'Bar, onboarding', type: GnProgressBar)
Widget bar(BuildContext context) => _padded(
  GnProgressBar(
    value: context.knobs.double.slider(
      label: 'Value',
      initialValue: .22,
      min: 0,
      max: 1,
    ),
  ),
);

@widgetbook.UseCase(name: 'Steps', type: GnProgressBar)
Widget steps(BuildContext context) => _padded(
  GnProgressBar.steps(
    steps: 4,
    done: context.knobs.int.slider(
      label: 'Done',
      initialValue: 2,
      min: 0,
      max: 4,
    ),
  ),
);

@widgetbook.UseCase(name: 'Bar, on the scene', type: GnProgressBar)
Widget sceneBar(BuildContext context) => _padded(
  ClipRRect(
    borderRadius: BorderRadius.circular(16),
    child: const SizedBox(
      height: 72,
      child: Stack(
        fit: StackFit.expand,
        children: [
          NightScene(phase: ScenePhase.night),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: GnSpace.md),
            child: Center(child: GnProgressBar(value: .4, onScene: true)),
          ),
        ],
      ),
    ),
  ),
);
