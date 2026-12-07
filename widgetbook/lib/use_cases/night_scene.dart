import 'package:good_night/core/scene/night_scene.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

/// The moon's lit fraction, lit side and place on its arc, as knobs.
SceneMoon _moon(BuildContext context) => SceneMoon(
  lit: context.knobs.double.slider(
    label: 'Moon lit',
    initialValue: .7,
    min: SceneMoon.thinnest,
    max: 1,
  ),
  litOnRight: context.knobs.boolean(
    label: 'Lit on the right',
    initialValue: true,
  ),
);

double _arc(BuildContext context) => context.knobs.double.slider(
  label: 'Moon along its arc',
  initialValue: .5,
  min: 0,
  max: 1,
);

Widget _scene(BuildContext context, ScenePhase phase) => ClipRRect(
  borderRadius: BorderRadius.circular(22),
  child: SizedBox(
    width: 300,
    height: 520,
    child: NightScene(phase: phase, moon: _moon(context), arc: _arc(context)),
  ),
);

@widgetbook.UseCase(name: 'Dusk', type: NightScene)
Widget sceneDusk(BuildContext context) => _scene(context, ScenePhase.dusk);

@widgetbook.UseCase(name: 'Night', type: NightScene)
Widget sceneNight(BuildContext context) => _scene(context, ScenePhase.night);

@widgetbook.UseCase(name: 'First light', type: NightScene)
Widget sceneFirstLight(BuildContext context) =>
    _scene(context, ScenePhase.firstLight);

@widgetbook.UseCase(name: 'Dawn', type: NightScene)
Widget sceneDawn(BuildContext context) => _scene(context, ScenePhase.dawn);

@widgetbook.UseCase(name: 'Day', type: NightScene)
Widget sceneDay(BuildContext context) => _scene(context, ScenePhase.day);

@widgetbook.UseCase(name: 'Switch phase', type: NightScene)
Widget sceneSwitch(BuildContext context) => _scene(
  context,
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
      phase: context.knobs.object.dropdown<ScenePhase>(
        label: 'At rest',
        options: const [
          ScenePhase.night,
          ScenePhase.firstLight,
          ScenePhase.dawn,
        ],
        labelBuilder: (phase) => phase.name,
      ),
      moon: _moon(context),
      arc: _arc(context),
    ),
  ),
);
