import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import 'scene_moon.dart';
import 'scene_painters.dart';
import 'sky_bodies.dart';
import 'storm_flash.dart';

/// The Sounds tab's scenes, one per theme with a coded scene (GoodNight Studio ›
/// ThemeScene), in Night Garden's flat layered style and night-dark.
enum SceneTheme {
  nightGarden,
  rainyCabin,
  storm,
  forestNight,
  ocean,
  stillRoom,
  nightTrain,
}

/// The scenes are drawn on a phone 390 wide, scaled to the box's width.
const _width = 390.0;

/// Where the drawing's ground ends, the bottom of a 390 × 760 page: what
/// stands on the ground is drawn from the box's bottom up, the sky from
/// its top down.
const _bottom = 760.0;

/// One frame of a scene: the box's height in the drawing's units, how far
/// the ground is moved down to stand on the box's bottom, the seconds into
/// [sceneLoop], the Storm flash's brightness and the moon.
class SceneFrame {
  SceneFrame(this.moon);

  final SceneMoon moon;
  double height = _bottom;
  double seconds = 0;
  double flash = 0;

  double get ground => height - _bottom;
}

typedef SceneDraw = void Function(Canvas canvas, SceneFrame frame);

/// A layer of a scene: [draw]n once while still, or every frame while it
/// [moves]; [flashes] when the Storm flash lights it.
class SceneLayer {
  const SceneLayer(this.draw, {this.moves = false, this.flashes = false});

  final SceneDraw draw;
  final bool moves;
  final bool flashes;
}

/// [theme]'s layers, back to front.
List<SceneLayer> sceneLayers(SceneTheme theme) => _layers[theme]!;

/// [layer] at the box's size: still layers repaint only when the size or
/// the moon changes, moving ones on every tick of [clock] and [flash].
class SceneLayerPainter extends CustomPainter {
  SceneLayerPainter(
    this.layer, {
    required SceneMoon moon,
    required this.clock,
    required this.flash,
  }) : _frame = SceneFrame(moon),
       super(
         repaint: !layer.moves
             ? null
             : layer.flashes
             ? Listenable.merge([clock, flash])
             : clock,
       );

  final SceneLayer layer;
  final Animation<double> clock;

  /// The Storm flash, run over [stormFlashLength] for each flash.
  final Animation<double> flash;
  final SceneFrame _frame;

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / _width;
    _frame
      ..height = size.height / scale
      ..seconds = clock.value * sceneLoop.inSeconds
      ..flash = layer.flashes
          ? stormFlashAt(flash.value * stormFlashLength.inMilliseconds / 1000)
          : 0;
    canvas
      ..save()
      ..scale(scale);
    layer.draw(canvas, _frame);
    canvas.restore();
  }

  @override
  bool shouldRepaint(SceneLayerPainter old) =>
      old.layer != layer ||
      old._frame.moon != _frame.moon ||
      old.clock != clock ||
      old.flash != flash;
}

const _layers = {
  SceneTheme.nightGarden: [
    SceneLayer(_gardenBack),
    SceneLayer(_gardenLife, moves: true),
  ],
  SceneTheme.rainyCabin: [
    SceneLayer(_cabinOutside),
    SceneLayer(_cabinRain, moves: true),
    SceneLayer(_cabinRoom),
    SceneLayer(_cabinCandle, moves: true),
  ],
  SceneTheme.storm: [
    SceneLayer(_stormSky),
    SceneLayer(_stormBolt, moves: true, flashes: true),
    SceneLayer(_stormClouds),
    SceneLayer(_stormRain, moves: true, flashes: true),
    SceneLayer(_stormHills),
    SceneLayer(_stormFront, moves: true, flashes: true),
  ],
  SceneTheme.forestNight: [
    SceneLayer(_forestSky),
    SceneLayer(_forestMist, moves: true),
    SceneLayer(_forestTrees),
    SceneLayer(_forestLife, moves: true),
  ],
  SceneTheme.ocean: [
    SceneLayer(_oceanBack),
    SceneLayer(_oceanLife, moves: true),
    SceneLayer(_oceanDunes),
  ],
  SceneTheme.stillRoom: [
    SceneLayer(_roomBack),
    SceneLayer(_roomStars, moves: true),
    SceneLayer(_roomFront),
    SceneLayer(_roomFan, moves: true),
    SceneLayer(_roomCurtains, moves: true),
  ],
  SceneTheme.nightTrain: [
    SceneLayer(_trainOutside),
    SceneLayer(_trainRun, moves: true),
    SceneLayer(_trainCompartment),
  ],
};

// Paints reused frame to frame; each use sets what it needs.
final _fill = Paint();
final _line = Paint()
  ..style = PaintingStyle.stroke
  ..strokeCap = StrokeCap.round;
final _starPaint = Paint();
final _glowPaint = Paint();
final _corePaint = Paint();

/// 0 to 1 and back over [period] seconds, eased, [delay] seconds ahead.
double _swing(double seconds, double period, [double delay = 0]) =>
    (1 - math.cos(2 * math.pi * (seconds + delay) / period)) / 2;

/// How far [seconds] are through a loop of [period], 0 to 1.
double _through(double seconds, double period, [double delay = 0]) =>
    ((seconds + delay) / period) % 1;

void _sky(Canvas canvas, SceneFrame f, List<Color> colors, List<double> stops) {
  final rect = Rect.fromLTWH(0, 0, _width, f.height);
  canvas.drawRect(
    rect,
    Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: colors,
        stops: stops,
      ).createShader(rect),
  );
}

/// A hill standing on the ground, filled down past the box's bottom.
void _hill(
  Canvas canvas,
  double base,
  double amp,
  double phase,
  double freq,
  Color color,
) => paintHill(canvas, _width, _bottom + 40, base, amp, phase, freq, color);

void _moon(Canvas canvas, SceneFrame f) =>
    paintMoon(canvas, const Offset(346, 192), 20, f.moon);

void _stars(Canvas canvas, SceneFrame f) => paintSceneStars(
  canvas,
  Rect.fromLTRB(6, 6, _width - 6, f.height * .6),
  f.seconds,
  _starPaint,
);

void _fireflies(Canvas canvas, SceneFrame f, Rect area) =>
    paintSceneFireflies(canvas, area, f.seconds, _glowPaint, _corePaint);

void _oval(Canvas canvas, double x, double y, double rx, double ry, Color c) =>
    canvas.drawOval(
      Rect.fromCenter(center: Offset(x, y), width: rx * 2, height: ry * 2),
      _fill..color = c,
    );

// Night garden: the app's night, its hills and moon, stars and fireflies.

void _gardenBack(Canvas canvas, SceneFrame f) {
  _sky(canvas, f, nightSkyColors, nightSkyStops);
  _moon(canvas, f);
  final hills = nightHills;
  canvas.translate(0, f.ground);
  _hill(canvas, 600, 22, .4, 2.2, hills[0]);
  _hill(canvas, 655, 16, 2.1, 1.6, hills[1]);
  _hill(canvas, 712, 10, 4.0, 2.8, hills[2]);
}

void _gardenLife(Canvas canvas, SceneFrame f) {
  _stars(canvas, f);
  _fireflies(canvas, f, Rect.fromLTRB(20, 600 + f.ground, 370, 696 + f.ground));
}

// Rainy cabin: rain past a window, drops running down the glass, a candle
// on the sill.

const _cabinSky = [Color(0xFF0E1130), Color(0xFF1C2150), Color(0xFF2A2F60)];
const _cabinCloud = Color(0xD9191C44);
const _lampLight = Color(0xFFF4B56A);
const _flameLight = Color(0xFFFFD48A);
const _wall = Color(0xFF1E1430);
const _frameWood = Color(0xFF4A3044);

void _cabinOutside(Canvas canvas, SceneFrame f) {
  _sky(canvas, f, _cabinSky, const [0, .6, 1]);
  _oval(canvas, 80, 130, 160, 50, _cabinCloud);
  _oval(canvas, 300, 150, 170, 60, _cabinCloud);
  _oval(canvas, 190, 200, 200, 40, _cabinCloud);
  canvas.translate(0, f.ground);
  _hill(canvas, 560, 14, 1.0, 1.8, const Color(0xFF1B1E48));
  _hill(canvas, 610, 10, 3.0, 2.4, const Color(0xFF14173C));
  for (final (x, y, r, a) in const [
    (96.0, 566.0, 7.0, .25),
    (292.0, 592.0, 6.0, .2),
  ]) {
    canvas
      ..drawCircle(
        Offset(x, y),
        r,
        _fill..color = _lampLight.withValues(alpha: a),
      )
      ..drawCircle(Offset(x, y), r * .31, _fill..color = _flameLight);
  }
}

/// Rain streaks in one tile, as (x1, y1, x2, y2), repeated across and down.
const _lightRain = (
  width: 80.0,
  height: 160.0,
  streaks: [
    (41.8, 129.1, 38.2, 148.7),
    (61.3, 112.7, 58.3, 129.3),
    (2.2, 61.5, -1.0, 78.9),
    (40.1, 50.8, 36.8, 69.3),
    (32.1, 159.8, 30.2, 170.4),
    (70.0, 24.1, 67.0, 41.2),
    (76.4, 33.6, 73.6, 49.0),
  ],
);

const _heavyRain = (
  width: 60.0,
  height: 120.0,
  streaks: [
    (0.7, 13.5, -5.3, 35.0),
    (8.3, 13.5, 2.9, 32.7),
    (8.8, 88.9, 1.8, 114.1),
    (32.1, 53.7, 26.0, 75.5),
    (5.6, 2.4, -2.6, 31.6),
    (11.9, 39.6, 6.0, 60.7),
    (12.6, 26.0, 5.8, 50.2),
    (57.2, 100.6, 51.4, 121.6),
    (50.2, 118.7, 45.6, 135.1),
  ],
);

typedef _Rain = ({
  double width,
  double height,
  List<(double, double, double, double)> streaks,
});

/// One row of [rain]'s tiles across the drawing, built once.
Path _rainRow(_Rain rain) {
  final path = Path();
  for (var x = -rain.width; x < _width + rain.width; x += rain.width) {
    for (final (x1, y1, x2, y2) in rain.streaks) {
      path
        ..moveTo(x + x1, y1)
        ..lineTo(x + x2, y2);
    }
  }
  return path;
}

final _lightRainRow = _rainRow(_lightRain);
final _heavyRainRow = _rainRow(_heavyRain);

/// [row] falling down the box, one tile every [period] seconds.
void _rain(
  Canvas canvas,
  SceneFrame f,
  Path row,
  double tile,
  double period,
  Paint paint,
) {
  final fall = _through(f.seconds, period) * tile;
  for (var y = fall - tile; y < f.height; y += tile) {
    canvas
      ..save()
      ..translate(0, y)
      ..drawPath(row, paint)
      ..restore();
  }
}

/// Drops on the glass: x, y, the seconds one takes to run 60 down, and
/// how far through its run it starts.
const _drops = [
  (233.0, 445.0, 10.0, .6),
  (269.0, 528.0, 7.5, .03),
  (332.0, 403.0, 6.0, .1),
  (185.0, 217.0, 10.0, .44),
  (44.0, 204.0, 10.0, .21),
  (277.0, 177.0, 6.0, .07),
  (231.0, 162.0, 10.0, 0.0),
  (105.0, 203.0, 12.0, .66),
  (130.0, 546.0, 10.0, .43),
  (103.0, 537.0, 12.0, .46),
  (317.0, 241.0, 6.0, .48),
  (85.0, 134.0, 7.5, .32),
  (41.0, 416.0, 7.5, .36),
  (294.0, 325.0, 7.5, .33),
  (258.0, 130.0, 6.0, .3),
  (272.0, 493.0, 12.0, .01),
];

const _rainLight = Color(0x4DC9D2FF);
const _dropTrail = Color(0xFFDDE4FF);
const _dropBead = Color(0xFFE6EBFF);

void _cabinRain(Canvas canvas, SceneFrame f) {
  _rain(
    canvas,
    f,
    _lightRainRow,
    _lightRain.height,
    1.5,
    _line
      ..color = _rainLight
      ..strokeWidth = 1,
  );
  for (final (x, y, period, start) in _drops) {
    final t = _through(f.seconds, period, start * period);
    final shown = t < .1
        ? t / .1
        : t < .85
        ? 1.0
        : (1 - t) / .15;
    final top = y + 60 * t;
    canvas
      ..drawLine(
        Offset(x, top),
        Offset(x, top + 26),
        _line
          ..strokeWidth = 1
          ..color = _dropTrail.withValues(alpha: .18 * shown),
      )
      ..drawOval(
        Rect.fromCenter(center: Offset(x, top + 26), width: 4.4, height: 6),
        _fill..color = _dropBead.withValues(alpha: .45 * shown),
      );
  }
}

/// The window's opening, its foot on the ground [ground] below.
Path _window(double ground) {
  final foot = 654 + ground;
  return Path()
    ..moveTo(26, foot)
    ..lineTo(26, 148)
    ..quadraticBezierTo(26, 104, 70, 104)
    ..lineTo(320, 104)
    ..quadraticBezierTo(364, 104, 364, 148)
    ..lineTo(364, foot)
    ..close();
}

void _cabinRoom(Canvas canvas, SceneFrame f) {
  final page = Rect.fromLTWH(0, 0, _width, f.height);
  final window = _window(f.ground);
  final wall = Path()
    ..fillType = PathFillType.evenOdd
    ..addRect(page)
    ..addPath(window, Offset.zero);
  canvas
    ..drawPath(wall, Paint()..color = _wall)
    ..drawPath(
      wall,
      Paint()
        ..shader = RadialGradient(
          center: Alignment.bottomLeft,
          radius: 1.6,
          colors: [
            _lampLight.withValues(alpha: .32),
            _lampLight.withValues(alpha: .06),
            _lampLight.withValues(alpha: 0),
          ],
          stops: const [0, .6, 1],
        ).createShader(page),
    )
    ..drawPath(
      window,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 10
        ..color = _frameWood,
    )
    ..drawPath(
      Path()
        ..moveTo(26, 236)
        ..lineTo(364, 236)
        ..moveTo(195, 104)
        ..lineTo(195, 236),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 6
        ..color = _frameWood,
    )
    ..translate(0, f.ground)
    ..drawRRect(
      RRect.fromLTRBR(10, 652, 380, 668, const Radius.circular(3)),
      Paint()..color = const Color(0xFF5E3E4C),
    )
    ..drawRect(
      const Rect.fromLTWH(16, 668, 358, 12),
      Paint()..color = const Color(0xFF3E2938),
    )
    ..drawRRect(
      RRect.fromLTRBR(252, 630, 264, 652, const Radius.circular(2)),
      Paint()..color = const Color(0xFFE9DCC8),
    );
}

void _cabinCandle(Canvas canvas, SceneFrame f) {
  final flicker = _swing(f.seconds, 2);
  canvas
    ..translate(0, f.ground)
    ..drawCircle(
      const Offset(258, 622),
      26,
      _fill
        ..color = _lampLight.withValues(
          alpha: .22 - .12 * _swing(f.seconds, 2.4),
        ),
    )
    ..save()
    ..translate(258, 629)
    ..scale(1 + .05 * flicker, 1 - .1 * flicker);
  _oval(canvas, 0, -6, 3.2, 6, _flameLight);
  canvas.restore();
}

// Storm: heavy clouds and slanting rain over the hills; on a rumble the
// clouds' undersides light softly and a faint bolt shows, never a white
// flash.

const _stormSkyColors = [
  Color(0xFF0A0A20),
  Color(0xFF17163A),
  Color(0xFF25224A),
];
const _cloudLight = Color(0xFF6E66B8);
const _undersides = [
  (120.0, 184.0, 144.0, 22.0),
  (330.0, 192.0, 128.0, 20.0),
  (0.0, 214.0, 96.0, 18.0),
  (215.0, 245.0, 136.0, 15.0),
];
final _bolt = Path()
  ..moveTo(44, 236)
  ..lineTo(30, 300)
  ..lineTo(50, 304)
  ..lineTo(26, 392)
  ..lineTo(44, 396)
  ..lineTo(20, 520);

void _stormSky(Canvas canvas, SceneFrame f) =>
    _sky(canvas, f, _stormSkyColors, const [0, .5, 1]);

void _stormBolt(Canvas canvas, SceneFrame f) {
  if (f.flash == 0) return;
  canvas.drawPath(
    _bolt,
    _line
      ..strokeWidth = 2.4
      ..color = const Color(0xFFECE8FF).withValues(alpha: .9 * f.flash),
  );
}

void _stormClouds(Canvas canvas, SceneFrame f) {
  for (final (x, y, rx, ry, c) in const [
    (60.0, 30.0, 160.0, 80.0, Color(0xFF1E1C40)),
    (240.0, 20.0, 200.0, 85.0, Color(0xFF1E1C40)),
    (390.0, 60.0, 130.0, 80.0, Color(0xFF1E1C40)),
    (120.0, 150.0, 180.0, 62.0, Color(0xFF26244C)),
    (330.0, 160.0, 160.0, 58.0, Color(0xFF26244C)),
    (0.0, 185.0, 120.0, 52.0, Color(0xFF26244C)),
    (215.0, 222.0, 170.0, 42.0, Color(0xFF302D5A)),
  ]) {
    _oval(canvas, x, y, rx, ry, c);
  }
  for (final (x, y, rx, ry) in _undersides) {
    _oval(canvas, x, y, rx, ry, _cloudLight.withValues(alpha: .22));
  }
}

void _stormRain(Canvas canvas, SceneFrame f) {
  if (f.flash > 0) {
    for (final (x, y, rx, ry) in _undersides) {
      _oval(canvas, x, y, rx, ry, _cloudLight.withValues(alpha: .75 * f.flash));
    }
  }
  _rain(
    canvas,
    f,
    _heavyRainRow,
    _heavyRain.height,
    .8,
    _line
      ..color = const Color(0x54C9CCF4)
      ..strokeWidth = 1.3,
  );
}

const _treeShade = Color(0xFF0F0C26);

void _stormHills(Canvas canvas, SceneFrame f) {
  canvas.translate(0, f.ground);
  _hill(canvas, 600, 22, .4, 2.2, const Color(0xFF1A1638));
  final trunk = Paint()
    ..style = PaintingStyle.stroke
    ..strokeCap = StrokeCap.round
    ..color = _treeShade;
  canvas
    ..drawPath(
      Path()
        ..moveTo(384, 599)
        ..quadraticBezierTo(386, 565, 370, 537),
      trunk..strokeWidth = 5,
    )
    ..drawPath(
      Path()
        ..moveTo(378, 559)
        ..quadraticBezierTo(364, 553, 354, 557),
      trunk..strokeWidth = 3,
    );
  _hill(canvas, 655, 16, 2.1, 1.6, const Color(0xFF141130));
  _hill(canvas, 712, 10, 4.0, 2.8, const Color(0xFF0E0B26));
}

void _stormFront(Canvas canvas, SceneFrame f) {
  // The tree's crown bends in the wind about its lower right corner.
  canvas
    ..save()
    ..translate(386, 558 + f.ground)
    ..rotate(-4 * math.pi / 180 * _swing(f.seconds, 3))
    ..translate(-386, -558)
    ..save()
    ..translate(360, 531)
    ..rotate(-14 * math.pi / 180);
  _oval(canvas, 0, 0, 26, 14, _treeShade);
  canvas.restore();
  _oval(canvas, 344, 549, 16, 9, _treeShade);
  canvas.restore();
  if (f.flash > 0) {
    canvas.drawRect(
      Rect.fromLTWH(0, 0, _width, f.height),
      _fill..color = const Color(0xFFB9B2F2).withValues(alpha: .2 * f.flash),
    );
  }
}

// Forest night: pines and mist under the moon, a stream glinting, many
// fireflies.

const _forestSkyColors = [
  Color(0xFF0B1029),
  Color(0xFF18294F),
  Color(0xFF2A4268),
];

void _forestSky(Canvas canvas, SceneFrame f) {
  _sky(canvas, f, _forestSkyColors, const [0, .5, 1]);
  _moon(canvas, f);
}

void _forestMist(Canvas canvas, SceneFrame f) {
  _stars(canvas, f);
  canvas.drawRRect(
    RRect.fromLTRBR(
      -30 - 14 * _swing(f.seconds, 15),
      500 + f.ground,
      420 - 14 * _swing(f.seconds, 15),
      610 + f.ground,
      const Radius.circular(55),
    ),
    _fill..color = const Color(0x1F7C98C8),
  );
}

/// A pine of three tiers at [x], from its tip at [top] to its lowest
/// tier's foot at [foot], the top tier [half] wide each side.
void _pine(Path path, double x, double top, double foot, double half) {
  final h = foot - top;
  for (final (from, to, wide) in const [
    (0.0, .45, 1.0),
    (.275, .725, 1.45),
    (.56, 1.0, 1.9),
  ]) {
    path
      ..moveTo(x, top + from * h)
      ..lineTo(x + half * wide, top + to * h)
      ..lineTo(x - half * wide, top + to * h)
      ..close();
  }
  path.addRect(Rect.fromLTWH(x - 3, top + .855 * h, 6, .22 * h));
}

/// The far row of pines: x, tip and foot.
const _farPines = [
  (-10.0, 542.0, 611.0),
  (18.0, 542.0, 613.0),
  (46.0, 531.0, 610.0),
  (74.0, 524.0, 616.0),
  (102.0, 543.0, 615.0),
  (130.0, 539.0, 614.0),
  (158.0, 542.0, 611.0),
  (186.0, 514.0, 610.0),
  (214.0, 523.0, 615.0),
  (242.0, 544.0, 616.0),
  (270.0, 525.0, 611.0),
  (298.0, 521.0, 614.0),
  (326.0, 548.0, 617.0),
  (354.0, 526.0, 613.0),
  (382.0, 542.0, 613.0),
];

void _forestTrees(Canvas canvas, SceneFrame f) {
  canvas.translate(0, f.ground);
  final far = Path();
  for (final (x, top, foot) in _farPines) {
    _pine(far, x, top, foot, 11);
  }
  canvas.drawPath(far, Paint()..color = const Color(0xFF1C2C56));
  _hill(canvas, 622, 8, 1.2, 2.0, const Color(0xFF16244A));
  final near = Path();
  _pine(near, 330, 484, 653, 20);
  canvas.drawPath(near, Paint()..color = const Color(0xFF0E1838));
  final nearest = Path();
  _pine(nearest, 16, 330, 668, 36);
  _pine(nearest, 382, 380, 681, 32);
  canvas.drawPath(nearest, Paint()..color = const Color(0xFF070C22));
  _hill(canvas, 662, 10, 2.4, 1.4, const Color(0xFF0B1430));
  canvas.drawPath(
    Path()
      ..moveTo(0, 716)
      ..quadraticBezierTo(90, 698, 190, 712)
      ..quadraticBezierTo(290, 726, 390, 700)
      ..lineTo(390, 730)
      ..quadraticBezierTo(290, 722, 190, 738)
      ..quadraticBezierTo(90, 754, 0, 744)
      ..close(),
    Paint()..color = const Color(0xFF2B4677),
  );
}

final _glints = Path()
  ..moveTo(40, 712)
  ..relativeLineTo(18, 0)
  ..moveTo(120, 714)
  ..relativeLineTo(12, 0)
  ..moveTo(230, 716)
  ..relativeLineTo(16, 0)
  ..moveTo(310, 706)
  ..relativeLineTo(14, 0);

void _forestLife(Canvas canvas, SceneFrame f) {
  final g = f.ground;
  _fireflies(canvas, f, Rect.fromLTRB(20, 470 + g, 200, 640 + g));
  _fireflies(canvas, f, Rect.fromLTRB(170, 460 + g, 370, 645 + g));
  canvas
    ..translate(-14 * _swing(f.seconds, 6), g)
    ..drawPath(
      _glints,
      _line
        ..strokeWidth = 1.6
        ..color = const Color(0xB3A9C2EE),
    );
}

// Ocean: moonlit waves rolling in, the moon's path on the sea, dunes on
// the shore.

const _oceanSky = [Color(0xFF0C1233), Color(0xFF1C2A5C), Color(0xFF34467E)];

void _oceanBack(Canvas canvas, SceneFrame f) {
  _sky(canvas, f, _oceanSky, const [0, .55, 1]);
  _moon(canvas, f);
  final sea = Rect.fromLTRB(0, 560 + f.ground, _width, f.height);
  canvas
    ..drawRect(
      sea,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF22336A), Color(0xFF0D1436)],
        ).createShader(sea),
    )
    ..drawRect(
      Rect.fromLTWH(0, 559 + f.ground, _width, 1.5),
      Paint()..color = const Color(0x806A7FBE),
    );
}

/// The moon's path on the sea: short strokes widening towards the shore.
final _moonPath = () {
  final rnd = math.Random(3);
  return [
    for (var i = 0; i < 60; i++)
      (
        rect: Rect.fromLTWH(
          340 + (rnd.nextDouble() - .5) * (16 + i * 1.2),
          567 + i * 2.6,
          4 + rnd.nextDouble() * (6 + i * .3),
          1.6,
        ),
        alpha: .5 - i * .0065,
      ),
  ];
}();

final _wave = () {
  final path = Path()..moveTo(-30, 0);
  for (var i = 0; i < 16; i++) {
    path.relativeQuadraticBezierTo(15, -6, 30, 0);
  }
  return path;
}();

void _oceanLife(Canvas canvas, SceneFrame f) {
  _stars(canvas, f);
  canvas.translate(0, f.ground);
  final shine = 1 - .45 * _swing(f.seconds, 3);
  for (final (:rect, :alpha) in _moonPath) {
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, const Radius.circular(.8)),
      _fill..color = const Color(0xFFEFE4C2).withValues(alpha: alpha * shine),
    );
  }
  for (final (i, (y, alpha)) in const [
    (586.0, .35),
    (612.0, .45),
    (642.0, .55),
    (676.0, .6),
  ].indexed) {
    canvas
      ..save()
      ..translate(-14 * _swing(f.seconds, 6, 1.3 * i), y)
      ..drawPath(
        _wave,
        _line
          ..strokeWidth = 1.6
          ..color = const Color(0xFF6E85C8).withValues(alpha: alpha),
      )
      ..restore();
  }
}

void _oceanDunes(Canvas canvas, SceneFrame f) {
  canvas
    ..translate(0, f.ground)
    ..drawPath(
      Path()
        ..moveTo(0, 640)
        ..quadraticBezierTo(70, 620, 150, 640)
        ..quadraticBezierTo(210, 656, 250, 690)
        ..quadraticBezierTo(260, 720, 250, _bottom + 40)
        ..lineTo(0, _bottom + 40)
        ..close(),
      Paint()..color = const Color(0xFF2B2550),
    )
    ..drawPath(
      Path()
        ..moveTo(0, 668)
        ..quadraticBezierTo(80, 652, 160, 672)
        ..quadraticBezierTo(200, 690, 214, _bottom + 40)
        ..lineTo(0, _bottom + 40)
        ..close(),
      Paint()..color = const Color(0xFF221D44),
    );
}

// Still room: a moonlit room, the window on the right with roofs beyond,
// curtains swaying and a floor fan turning on the left.

const _roomWall = [Color(0xFF191433), Color(0xFF231C45)];
const _roomSky = [Color(0xFF0E0B2A), Color(0xFF262062)];
const _roomFrame = Color(0xFF3A3166);
const _roomCurtain = Color(0xFF2C2452);
const _roomFloor = Color(0xFF120E28);
const _roomTrim = Color(0xFF2A2350);
const _moonlight = Color(0xFFD9D2FF);

/// The window's glass: its sides, top and sill.
const _roomGlass = Rect.fromLTRB(214, 112, 354, 400);

final _roomWindow = Path()
  ..moveTo(214, 400)
  ..lineTo(214, 132)
  ..quadraticBezierTo(214, 112, 234, 112)
  ..lineTo(334, 112)
  ..quadraticBezierTo(354, 112, 354, 132)
  ..lineTo(354, 400)
  ..close();

void _roomBack(Canvas canvas, SceneFrame f) {
  final page = Rect.fromLTWH(0, 0, _width, f.height);
  _sky(canvas, f, _roomWall, const [0, 1]);
  canvas
    ..drawRect(
      page,
      Paint()
        ..shader = RadialGradient(
          center: const Alignment(.44, -.5),
          radius: .7,
          colors: [
            const Color(0xFF8E7CF0).withValues(alpha: .18),
            const Color(0xFF8E7CF0).withValues(alpha: 0),
          ],
        ).createShader(page),
    )
    ..drawPath(
      _roomWindow,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: _roomSky,
        ).createShader(_roomGlass),
    );
  paintMoon(canvas, const Offset(306, 170), 16, f.moon);
}

void _roomStars(Canvas canvas, SceneFrame f) => paintSceneStars(
  canvas,
  const Rect.fromLTRB(222, 120, 346, 320),
  f.seconds,
  _starPaint,
);

void _roomFront(Canvas canvas, SceneFrame f) {
  final g = f.ground;
  canvas
    ..drawPath(
      Path()
        ..moveTo(214, 400)
        ..lineTo(214, 362)
        ..relativeLineTo(18, -12)
        ..relativeLineTo(18, 12)
        ..relativeLineTo(0, -8)
        ..relativeLineTo(22, 0)
        ..relativeLineTo(0, -14)
        ..relativeLineTo(14, -10)
        ..relativeLineTo(14, 10)
        ..relativeLineTo(0, 20)
        ..relativeLineTo(16, 0)
        ..relativeLineTo(14, -9)
        ..lineTo(354, 361)
        ..lineTo(354, 400)
        ..close(),
      _fill..color = const Color(0xFF120E2C),
    )
    ..drawCircle(
      const Offset(262, 372),
      2.2,
      _fill..color = _lampLight.withValues(alpha: .7),
    )
    ..drawCircle(
      const Offset(300, 380),
      1.8,
      _fill..color = _lampLight.withValues(alpha: .5),
    )
    ..drawPath(
      _roomWindow,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 8
        ..color = _roomFrame,
    )
    ..drawPath(
      Path()
        ..moveTo(284, 112)
        ..lineTo(284, 400)
        ..moveTo(214, 250)
        ..lineTo(354, 250),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 5
        ..color = _roomFrame,
    )
    ..drawRRect(
      RRect.fromLTRBR(202, 400, 366, 410, const Radius.circular(3)),
      _fill..color = _roomFrame,
    )
    // The floor, its moonlight and the fan's stand, from the ground up.
    ..drawRect(
      Rect.fromLTRB(0, 600 + g, _width, f.height),
      _fill..color = _roomFloor,
    )
    ..drawRect(Rect.fromLTWH(0, 596 + g, _width, 6), _fill..color = _roomTrim);
  final beam = Path()
    ..moveTo(214, 410)
    ..lineTo(354, 410)
    ..lineTo(280, 720 + g)
    ..lineTo(110, 720 + g)
    ..close();
  canvas
    ..drawPath(
      beam,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            _moonlight.withValues(alpha: .07),
            _moonlight.withValues(alpha: 0),
          ],
        ).createShader(beam.getBounds()),
    )
    ..drawPath(
      Path()
        ..moveTo(140, 640 + g)
        ..lineTo(260, 640 + g)
        ..lineTo(278, 720 + g)
        ..lineTo(112, 720 + g)
        ..close(),
      _fill..color = _moonlight.withValues(alpha: .045),
    )
    ..drawOval(
      Rect.fromCenter(center: Offset(74, 728 + g), width: 60, height: 14),
      _fill..color = _roomTrim,
    )
    ..drawLine(
      Offset(74, 726 + g),
      Offset(74, 604 + g),
      _line
        ..strokeWidth = 6
        ..color = _roomTrim,
    )
    ..drawCircle(
      Offset(74, 566 + g),
      44,
      _fill..color = const Color(0xFF1A1538),
    )
    ..drawCircle(
      Offset(74, 566 + g),
      44,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3
        ..color = _roomFrame,
    );
}

/// The fan's blades turning once every 2.4 s, behind its guard's wires.
void _roomFan(Canvas canvas, SceneFrame f) {
  final hub = Offset(74, 566 + f.ground);
  canvas
    ..save()
    ..translate(hub.dx, hub.dy)
    ..rotate(2 * math.pi * _through(f.seconds, 2.4));
  for (var i = 0; i < 3; i++) {
    canvas
      ..drawOval(
        Rect.fromCenter(center: const Offset(0, -22), width: 22, height: 42),
        _fill..color = _roomFrame,
      )
      ..rotate(2 * math.pi / 3);
  }
  canvas
    ..restore()
    ..drawCircle(hub, 7, _fill..color = const Color(0xFF4A4080));
  final wires = Path();
  for (var i = 0; i < 4; i++) {
    final a = i * math.pi / 4;
    final d = Offset(math.cos(a), math.sin(a)) * 44;
    wires
      ..moveTo(hub.dx - d.dx, hub.dy - d.dy)
      ..lineTo(hub.dx + d.dx, hub.dy + d.dy);
  }
  canvas.drawPath(
    wires,
    _line
      ..strokeWidth = 1
      ..color = _roomFrame.withValues(alpha: .6),
  );
}

/// The curtains either side of the window, swaying over 15 s, and the
/// rod over them.
void _roomCurtains(Canvas canvas, SceneFrame f) {
  for (final (x, delay) in const [(188.0, 0.0), (350.0, 7.0)]) {
    canvas
      ..save()
      ..translate(x - 14 * _swing(f.seconds, 15, delay), 0)
      ..drawPath(
        Path()
          ..moveTo(0, 96)
          ..lineTo(30, 96)
          ..cubicTo(24, 186, 38, 296, 28, 414)
          ..lineTo(-2, 414)
          ..cubicTo(6, 304, -8, 194, 0, 96)
          ..close(),
        _fill..color = _roomCurtain,
      )
      ..restore();
  }
  canvas.drawRRect(
    RRect.fromLTRBR(180, 90, 388, 97, const Radius.circular(3.5)),
    _fill..color = _roomFrame,
  );
}

// Night train: the night seen from a compartment, poles and wires running
// past, hills and village lights slowly, rain slanting on the glass.

const _trainWall = Color(0xFF22172E);
const _trainSky = [Color(0xFF0B0F2E), Color(0xFF1A1F50), Color(0xFF272C5E)];
const _trainFar = Color(0xFF1B1E48);
const _trainNear = Color(0xFF0C0E26);

/// The window's glass, its corners rounded as a carriage's are.
final _trainGlass = RRect.fromLTRBR(
  34,
  128,
  356,
  528,
  const Radius.circular(34),
);

/// The far hills, one 390 wide stretch drawn twice as it runs past.
final _trainHills = Path()
  ..moveTo(0, 430)
  ..cubicTo(40, 404, 80, 400, 120, 412)
  ..cubicTo(160, 424, 200, 416, 240, 402)
  ..cubicTo(280, 388, 320, 396, 390, 416)
  ..lineTo(390, 528)
  ..lineTo(0, 528)
  ..close();

const _villageLights = [
  (70.0, 440.0),
  (84.0, 442.0),
  (232.0, 430.0),
  (246.0, 433.0),
  (330.0, 446.0),
];

/// Rain on the glass: where each streak starts and how far through its
/// 1.2 s run it is at the loop's start.
const _glassRain = [
  (150.0, 175.0, .24),
  (261.0, 141.0, .54),
  (222.0, 267.0, .37),
  (60.0, 328.0, .60),
  (53.0, 296.0, .63),
  (64.0, 149.0, .07),
  (184.0, 466.0, .01),
  (82.0, 206.0, .84),
  (253.0, 518.0, .26),
  (236.0, 281.0, .23),
  (332.0, 235.0, .99),
  (89.0, 161.0, .47),
  (145.0, 461.0, .84),
  (101.0, 360.0, .48),
  (257.0, 270.0, .64),
  (226.0, 137.0, .15),
  (60.0, 199.0, .63),
  (271.0, 294.0, .87),
  (147.0, 362.0, .52),
  (194.0, 239.0, .74),
  (310.0, 411.0, .67),
  (123.0, 357.0, .06),
  (219.0, 486.0, .76),
  (288.0, 234.0, .59),
];

void _trainOutside(Canvas canvas, SceneFrame f) {
  canvas
    ..save()
    ..clipRRect(_trainGlass)
    ..drawRect(
      _trainGlass.outerRect,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: _trainSky,
          stops: [0, .6, 1],
        ).createShader(_trainGlass.outerRect),
    );
  paintMoon(canvas, const Offset(300, 196), 16, f.moon);
  canvas.restore();
}

void _trainRun(Canvas canvas, SceneFrame f) {
  canvas
    ..save()
    ..clipRRect(_trainGlass);
  paintSceneStars(
    canvas,
    const Rect.fromLTRB(40, 134, 350, 330),
    f.seconds,
    _starPaint,
  );
  // The hills and their lights, crossing the window in 30 s.
  final hills = -_width * _through(f.seconds, 30);
  for (final dx in [hills, hills + _width]) {
    canvas.drawPath(_trainHills.shift(Offset(dx, 0)), _fill..color = _trainFar);
    for (final (x, y) in _villageLights) {
      canvas.drawCircle(
        Offset(x + dx, y),
        1.8,
        _fill..color = _lampLight.withValues(alpha: .75),
      );
    }
  }
  // A pole every 195, one passing every 1.2 s, wires sagging between.
  final poles = -195 * _through(f.seconds, 1.2);
  final wire = Path();
  for (var x = 60 + poles; x < 450; x += 195) {
    canvas
      ..drawLine(
        Offset(x, 360),
        Offset(x, 528),
        _line
          ..strokeWidth = 5
          ..color = _trainNear,
      )
      ..drawLine(Offset(x - 12, 372), Offset(x + 12, 372), _line);
    wire
      ..moveTo(x, 372)
      ..quadraticBezierTo(x + 97, 398, x + 195, 372);
  }
  canvas
    ..drawPath(
      wire,
      _line
        ..strokeWidth = 1.5
        ..color = _trainNear,
    )
    ..drawPath(
      Path()
        ..moveTo(34, 500)
        ..cubicTo(114, 490, 194, 494, 356, 506)
        ..lineTo(356, 528)
        ..lineTo(34, 528)
        ..close(),
      _fill..color = const Color(0xFF10132E),
    );
  // Streaks blown back along the glass, fading in and out.
  for (final (x, y, start) in _glassRain) {
    final t = _through(f.seconds, 1.2, start * 1.2);
    final shown = t < .15
        ? t / .15
        : t < .8
        ? 1.0
        : (1 - t) / .2;
    final from = Offset(x - 28 * t, y + 10 * t);
    canvas.drawLine(
      from,
      from + const Offset(-14, 5),
      _line
        ..strokeWidth = 1.2
        ..color = const Color(0xFFC9D2FF).withValues(alpha: .35 * shown),
    );
  }
  canvas.restore();
}

void _trainCompartment(Canvas canvas, SceneFrame f) {
  final page = Rect.fromLTWH(0, 0, _width, f.height);
  final wall = Path()
    ..fillType = PathFillType.evenOdd
    ..addRect(page)
    ..addRRect(_trainGlass);
  canvas
    ..drawPath(wall, Paint()..color = _trainWall)
    ..drawRect(
      page,
      Paint()
        ..shader = RadialGradient(
          center: const Alignment(-.8, -.9),
          radius: .9,
          colors: [
            _lampLight.withValues(alpha: .26),
            _lampLight.withValues(alpha: .05),
            _lampLight.withValues(alpha: 0),
          ],
          stops: const [0, .55, 1],
        ).createShader(page),
    )
    ..drawRRect(
      _trainGlass,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 10
        ..color = _frameWood,
    )
    ..drawRRect(
      RRect.fromLTRBR(44, 138, 346, 518, const Radius.circular(26)),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..color = const Color(0x995A3C52),
    )
    ..drawPath(
      Path()
        ..moveTo(0, 86)
        ..lineTo(_width, 86)
        ..moveTo(0, 600)
        ..lineTo(_width, 600),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..color = const Color(0xFF2C1F38),
    )
    // The reading lamp.
    ..drawPath(
      Path()
        ..moveTo(28, 60)
        ..lineTo(54, 60)
        ..lineTo(48, 78)
        ..lineTo(34, 78)
        ..close(),
      _fill..color = _frameWood,
    )
    ..drawCircle(
      const Offset(41, 82),
      16,
      _fill..color = _lampLight.withValues(alpha: .18),
    )
    ..drawCircle(const Offset(41, 82), 5, _fill..color = _flameLight)
    // The little table under the window, a cup on it.
    ..drawRRect(
      RRect.fromLTRBR(24, 536, 366, 550, const Radius.circular(5)),
      _fill..color = _frameWood,
    )
    ..drawRect(
      const Rect.fromLTRB(276, 522, 296, 536),
      _fill..color = const Color(0xFF5A3C52),
    )
    ..drawArc(
      const Rect.fromLTRB(288, 526, 304, 538),
      -math.pi / 2,
      math.pi / 2,
      false,
      _line
        ..strokeWidth = 3
        ..color = const Color(0xFF5A3C52),
    );
}
