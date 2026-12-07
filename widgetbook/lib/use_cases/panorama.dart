import 'package:good_night/core/mascot/puff.dart';
import 'package:good_night/core/design/design.dart';
import 'package:good_night/core/scene/chapter_backdrop.dart';
import 'package:good_night/core/scene/panorama.dart';
import 'package:good_night/core/scene/scene_moon.dart';
import 'package:good_night/core/scene/top_bar_fade.dart';
import 'package:good_night/core/widgets/widgets.dart';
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

/// The top bar over a scene, with its fade on or off: step 8's sun sits
/// behind Back, step 9's moon near the music button (TB C).
@widgetbook.UseCase(name: 'Behind the top bar', type: TopBarFade)
Widget topBarFade(BuildContext context) {
  final step = context.knobs.object.dropdown<int>(
    label: 'Step',
    options: const [7, 8, 9],
    initialOption: 8,
    labelBuilder: (step) => '$step',
  );
  final fade = context.knobs.boolean(label: 'Fade', initialValue: true);
  final padding = MediaQuery.paddingOf(context).copyWith(top: 50);
  return _window(
    MediaQuery(
      data: MediaQuery.of(context).copyWith(padding: padding),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Panorama(position: panoramaPosition(step), moon: _moon),
          if (fade)
            const Positioned(left: 0, right: 0, top: 0, child: TopBarFade()),
          Positioned(
            left: 14,
            right: 14,
            top: 56,
            child: Row(
              children: [
                GnIconButton(
                  icon: GnIcons.back,
                  semanticLabel: 'Back',
                  onPressed: () {},
                  onScene: true,
                ),
                const SizedBox(width: 12),
                const Expanded(child: GnProgressBar(value: .4, onScene: true)),
                const SizedBox(width: 12),
                GnMusicButton(playing: true, muted: false, onPressed: () {}),
              ],
            ),
          ),
        ],
      ),
    ),
    height: step == 9 ? 260 : 170,
  );
}
