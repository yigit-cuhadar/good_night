import 'package:good_night/core/scene/theme_scene.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

Widget _scene(SceneTheme theme, {bool thunder = false}) => ClipRRect(
  borderRadius: BorderRadius.circular(22),
  child: SizedBox(
    width: 300,
    height: 585,
    child: ThemeScene(theme: theme, thunder: thunder),
  ),
);

@widgetbook.UseCase(name: 'Night garden', type: ThemeScene)
Widget themeSceneGarden(BuildContext context) => _scene(SceneTheme.nightGarden);

@widgetbook.UseCase(name: 'Rainy cabin', type: ThemeScene)
Widget themeSceneCabin(BuildContext context) => _scene(SceneTheme.rainyCabin);

@widgetbook.UseCase(name: 'Storm', type: ThemeScene)
Widget themeSceneStorm(BuildContext context) => _scene(SceneTheme.storm);

@widgetbook.UseCase(name: 'Storm · thunder playing', type: ThemeScene)
Widget themeSceneThunder(BuildContext context) =>
    _scene(SceneTheme.storm, thunder: true);

@widgetbook.UseCase(name: 'Forest night', type: ThemeScene)
Widget themeSceneForest(BuildContext context) => _scene(SceneTheme.forestNight);

@widgetbook.UseCase(name: 'Ocean', type: ThemeScene)
Widget themeSceneOcean(BuildContext context) => _scene(SceneTheme.ocean);

@widgetbook.UseCase(name: 'Still room', type: ThemeScene)
Widget themeSceneStillRoom(BuildContext context) =>
    _scene(SceneTheme.stillRoom);

@widgetbook.UseCase(name: 'Night train', type: ThemeScene)
Widget themeSceneNightTrain(BuildContext context) =>
    _scene(SceneTheme.nightTrain);

@widgetbook.UseCase(name: 'Switch theme', type: ThemeScene)
Widget themeSceneSwitch(BuildContext context) => _scene(
  context.knobs.object.dropdown<SceneTheme>(
    label: 'Theme',
    options: SceneTheme.values,
    initialOption: SceneTheme.nightGarden,
    labelBuilder: (theme) => theme.name,
  ),
  thunder: context.knobs.boolean(label: 'Thunder playing'),
);
