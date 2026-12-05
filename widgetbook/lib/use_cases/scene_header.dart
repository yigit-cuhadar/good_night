import 'package:good_night/core/mascot/puff.dart';
import 'package:good_night/core/scene/night_scene.dart';
import 'package:good_night/core/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

Widget _phone(Widget child) => Padding(
  padding: const EdgeInsets.all(16),
  child: Align(
    alignment: Alignment.topLeft,
    child: ClipRRect(
      borderRadius: BorderRadius.circular(22),
      child: SizedBox(width: 390, child: child),
    ),
  ),
);

ScenePhase _phase(BuildContext context, ScenePhase initial) =>
    context.knobs.object.dropdown<ScenePhase>(
      label: 'Phase',
      options: ScenePhase.values,
      initialOption: initial,
      labelBuilder: (phase) => phase.name,
    );

@widgetbook.UseCase(name: 'Home', type: SceneHeader)
Widget sceneHeaderHome(BuildContext context) => _phone(
  SceneHeader.home(
    phase: _phase(context, ScenePhase.dusk),
    eyebrow: 'Tuesday',
    title: 'Good evening',
    onSettings: () {},
    puff: PuffState.sleepy,
  ),
);

@widgetbook.UseCase(name: 'Check-in', type: SceneHeader)
Widget sceneHeaderCheckIn(BuildContext context) => _phone(
  SceneHeader.home(
    phase: _phase(context, ScenePhase.dawn),
    eyebrow: 'Saturday',
    title: 'Good morning',
    onSkip: () {},
    puff: PuffState.happy,
    height: 300,
    puffSize: 132,
  ),
);

@widgetbook.UseCase(name: 'Report', type: SceneHeader)
Widget sceneHeaderPage(BuildContext context) => _phone(
  SceneHeader.page(
    phase: _phase(context, ScenePhase.dawn),
    title: 'Last night',
    onBack: () {},
    ring: const GnScoreRing(
      score: 82,
      word: 'Good',
      size: GnScoreRingSize.scene,
    ),
    puff: PuffState.happy,
  ),
);

@widgetbook.UseCase(name: 'Flow step', type: SceneHeader)
Widget sceneHeaderStep(BuildContext context) => _phone(
  SceneHeader.step(
    phase: _phase(context, ScenePhase.night),
    onBack: () {},
    progress: .4,
    onSkip: () {},
    puff: PuffState.idle,
  ),
);
