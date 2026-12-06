import 'package:good_night/core/scene/night_scene.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

Widget _scene(ScenePhase phase) => ClipRRect(
  borderRadius: BorderRadius.circular(22),
  child: SizedBox(width: 300, height: 520, child: NightScene(phase: phase)),
);

@widgetbook.UseCase(name: 'Dusk', type: NightScene)
Widget sceneDusk(BuildContext context) => _scene(ScenePhase.dusk);

@widgetbook.UseCase(name: 'Night', type: NightScene)
Widget sceneNight(BuildContext context) => _scene(ScenePhase.night);

@widgetbook.UseCase(name: 'Dawn', type: NightScene)
Widget sceneDawn(BuildContext context) => _scene(ScenePhase.dawn);

@widgetbook.UseCase(name: 'Day', type: NightScene)
Widget sceneDay(BuildContext context) => _scene(ScenePhase.day);

@widgetbook.UseCase(name: 'Switch phase', type: NightScene)
Widget sceneSwitch(BuildContext context) => _scene(
  context.knobs.object.dropdown<ScenePhase>(
    label: 'Phase',
    options: ScenePhase.values,
    initialOption: ScenePhase.night,
    labelBuilder: (phase) => phase.name,
  ),
);

@widgetbook.UseCase(name: 'Sleep mode · held', type: NightScene)
Widget sceneRise(BuildContext context) => ClipRRect(
  borderRadius: BorderRadius.circular(22),
  child: SizedBox(
    width: 300,
    height: 520,
    child: NightScene.rise(
      rise: AlwaysStoppedAnimation(
        context.knobs.double.slider(
          label: 'Held',
          initialValue: .33,
          min: 0,
          max: 1,
        ),
      ),
    ),
  ),
);
