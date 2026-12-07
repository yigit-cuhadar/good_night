import 'package:good_night/core/mascot/puff.dart';
import 'package:good_night/core/scene/chapter_backdrop.dart';
import 'package:good_night/core/scene/panorama.dart';
import 'package:good_night/core/scene/scene_moon.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

/// The studio's waxing gibbous.
const _moon = SceneMoon(lit: .75, litOnRight: true);

/// The dusk and dawn steps, in the studio's numbering.
const _steps = [1, 2, 3, 4, 5, 6, 7, 8, 9, 17, 18, 19];

Widget _window(Widget child, {double height = 150}) => Padding(
  padding: const EdgeInsets.all(16),
  child: Align(
    alignment: Alignment.topLeft,
    child: ClipRRect(
      borderRadius: BorderRadius.circular(22),
      child: SizedBox(width: 358, height: height, child: child),
    ),
  ),
);

@widgetbook.UseCase(name: 'The whole panorama', type: Panorama)
Widget panoramaWhole(BuildContext context) => Padding(
  padding: const EdgeInsets.all(16),
  child: Align(
    alignment: Alignment.topLeft,
    child: ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: CustomPaint(
        size: const Size(358, 358 * 300 / 1185),
        painter: PanoramaPainter(
          window: Offset.zero & panoramaSize,
          moon: _moon,
        ),
      ),
    ),
  ),
);

@widgetbook.UseCase(name: 'Dusk · step 2', type: Panorama)
Widget panoramaDusk(BuildContext context) =>
    _window(Panorama(position: panoramaPosition(2), moon: _moon));

@widgetbook.UseCase(name: 'Late dusk · step 9', type: Panorama)
Widget panoramaLateDusk(BuildContext context) =>
    _window(Panorama(position: panoramaPosition(9), moon: _moon));

@widgetbook.UseCase(name: 'Dawn · step 19', type: Panorama)
Widget panoramaDawn(BuildContext context) =>
    _window(Panorama(position: panoramaPosition(19), moon: _moon));

@widgetbook.UseCase(name: 'Step change, Puff walking', type: Panorama)
Widget panoramaStep(BuildContext context) {
  final step = context.knobs.object.dropdown<int>(
    label: 'Step',
    options: _steps,
    initialOption: 5,
    labelBuilder: (step) => '$step',
  );
  final height = context.knobs.double.slider(
    label: 'Height',
    initialValue: 230,
    min: 150,
    max: 460,
  );
  return _window(
    Panorama(
      position: panoramaPosition(step),
      moon: _moon,
      puff: context.knobs.object.dropdown<PuffState>(
        label: 'Puff',
        options: const [PuffState.idle, PuffState.sleepy, PuffState.happy],
        labelBuilder: (state) => state.name,
      ),
      puffSize: context.knobs.double.slider(
        label: 'Puff size',
        initialValue: 96,
        min: 72,
        max: 140,
      ),
    ),
    height: height,
  );
}

@widgetbook.UseCase(name: 'Chapters: dusk, stars, dawn', type: ChapterBackdrop)
Widget chapterBackdrop(BuildContext context) {
  final chapter = context.knobs.object.dropdown<String>(
    label: 'Chapter',
    options: const ['Dusk · step 9', 'Night · steps 10-16', 'Dawn · step 17'],
    labelBuilder: (chapter) => chapter,
  );
  final night = chapter.startsWith('Night');
  return _window(
    ChapterBackdrop(
      night: night,
      position: panoramaPosition(chapter.startsWith('Dawn') ? 17 : 9),
      header: 260,
      moon: _moon,
      puff: night ? null : PuffState.idle,
      puffSize: 104,
    ),
    height: 520,
  );
}
