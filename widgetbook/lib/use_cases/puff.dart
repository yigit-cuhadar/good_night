import 'package:good_night/core/mascot/puff.dart';
import 'package:good_night/core/scene/night_scene.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

/// Puff on the night scene, as it reads in the app.
Widget _stage(Widget child, {double width = 220, double height = 220}) =>
    ClipRRect(
      borderRadius: BorderRadius.circular(22),
      child: SizedBox(
        width: width,
        height: height,
        child: Stack(
          fit: StackFit.expand,
          children: [
            const NightScene(phase: ScenePhase.night),
            Center(child: child),
          ],
        ),
      ),
    );

Widget _state(PuffState state) => _stage(Puff(state: state, size: 150));

@widgetbook.UseCase(name: 'Idle', type: Puff)
Widget puffIdle(BuildContext context) => _state(PuffState.idle);

@widgetbook.UseCase(name: 'Sleepy', type: Puff)
Widget puffSleepy(BuildContext context) => _state(PuffState.sleepy);

@widgetbook.UseCase(name: 'Asleep', type: Puff)
Widget puffAsleep(BuildContext context) => _state(PuffState.asleep);

@widgetbook.UseCase(name: 'Waking', type: Puff)
Widget puffWaking(BuildContext context) => _state(PuffState.waking);

@widgetbook.UseCase(name: 'Happy', type: Puff)
Widget puffHappy(BuildContext context) => _state(PuffState.happy);

@widgetbook.UseCase(name: 'Concerned', type: Puff)
Widget puffConcerned(BuildContext context) => _state(PuffState.concerned);

@widgetbook.UseCase(name: 'Celebrating', type: Puff)
Widget puffCelebrating(BuildContext context) => _state(PuffState.celebrating);

@widgetbook.UseCase(name: 'Sizes', type: Puff)
Widget puffSizes(BuildContext context) => _stage(
  Row(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.end,
    children: [
      for (final size in const [150.0, 112.0, 72.0, 48.0])
        Puff(state: PuffState.idle, size: size),
    ],
  ),
  width: 420,
  height: 200,
);

@widgetbook.UseCase(name: 'Switch state', type: Puff)
Widget puffSwitch(BuildContext context) => _state(
  context.knobs.object.dropdown<PuffState>(
    label: 'State',
    options: PuffState.values,
    initialOption: PuffState.sleepy,
    labelBuilder: (state) => state.name,
  ),
);
