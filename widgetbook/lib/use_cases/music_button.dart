import 'package:good_night/core/design/design.dart';
import 'package:good_night/core/scene/night_scene.dart';
import 'package:good_night/core/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

/// The music button on the scene, playing until tapped, muted after.
class _Toggle extends StatefulWidget {
  const _Toggle();

  @override
  State<_Toggle> createState() => _ToggleState();
}

class _ToggleState extends State<_Toggle> {
  var _muted = false;

  @override
  Widget build(BuildContext context) => GnMusicButton(
    playing: !_muted,
    muted: _muted,
    onPressed: () => setState(() => _muted = !_muted),
  );
}

@widgetbook.UseCase(name: 'Playing, tap to mute', type: GnMusicButton)
Widget musicButton(BuildContext context) => Padding(
  padding: const EdgeInsets.all(GnSpace.md),
  child: ClipRRect(
    borderRadius: BorderRadius.circular(16),
    child: const SizedBox(
      width: 180,
      height: 72,
      child: Stack(
        fit: StackFit.expand,
        children: [
          NightScene(phase: ScenePhase.night),
          Center(child: _Toggle()),
        ],
      ),
    ),
  ),
);
