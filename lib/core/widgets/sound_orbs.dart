import 'dart:async';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/gestures.dart' show kTouchSlop;
import 'package:material_ui/material_ui.dart';

import '../../features/haptics/domain/haptic_moments.dart';
import '../../features/haptics/presentation/haptics.dart';
import '../design/design.dart';
import '../l10n/l10n.dart';
import '../scene/sky_bodies.dart';
import 'gn_tappable.dart';
import 'text_fit.dart';

/// One sound of [SoundOrbs]: its [volume] (above 0 to 1) sizes it while
/// in the ring. A ring orb whose sound is still downloading is [waiting],
/// with the share of it landed (DL5 C). A scatter sound has its
/// [frequency], 1 to [SoundLevelBar.frequencies]; a loop has none.
class SoundOrb {
  const SoundOrb({
    required this.id,
    required this.label,
    required this.icon,
    this.volume = 0,
    this.waiting,
    this.frequency,
  });

  final String id;
  final String label;
  final GnIconData icon;
  final double volume;
  final double? waiting;
  final int? frequency;
}

/// [SoundOrbs]' measures (GoodNight Studio › SoundOrbs), in logical pixels.
abstract final class SoundOrbsGeometry {
  static const size = Size(390, 580);
  static const ringCenter = Offset(195, 350);
  static const ringRadius = 120.0;

  /// Where the ring's orbs stand around its centre, two or more of them.
  static const ringSpread = 60.0;

  /// The floating orbs' centres around the ring, and their sizes.
  static const slots = [
    (at: Offset(93, 178), size: 56.0),
    (at: Offset(295, 170), size: 52.0),
    (at: Offset(76, 458), size: 50.0),
    (at: Offset(307, 464), size: 48.0),
    (at: Offset(186, 112), size: 44.0),
    (at: Offset(203, 530), size: 46.0),
  ];

  /// The order floating orbs take [slots] in beside All sounds, which
  /// stands in the fourth (Studio › SoundOrbs, AS1 A).
  static const floatingOrder = [0, 1, 4, 2, 5];
  static const allSoundsSlot = 3;
  static const allSoundsSize = 50.0;

  /// How far below the canvas's top its highest floating orb reaches at
  /// the top of its float.
  static final headroom =
      slots.map((s) => s.at.dy - s.size / 2).reduce(math.min) +
      floatAt(0, .5).dy;

  /// An orb in the ring: 40 at the quietest a layer plays, 76 at full.
  static double orbSize(double volume) => 36 + 40 * volume;

  /// A waiting orb in the ring, while its sound downloads.
  static const waitingSize = 50.0;

  /// An orb's name: the room between a ring orb's neighbours at the
  /// themes' volumes, its size and the least it shrinks to.
  static const labelWidth = 70.0;
  static const labelSize = 11.0;
  static const labelMinSize = 9.5;

  /// The size [name] is drawn at in [style] under [scaler]: the scaled
  /// [labelSize], or smaller where that takes more than two lines of
  /// [labelWidth], breaks a word or stands taller than two lines at
  /// [labelSize] (large text), down to [labelMinSize].
  static double labelSizeOf(String name, TextStyle style, TextScaler scaler) {
    final start = math.max(scaler.scale(labelSize), labelMinSize);
    final key = (name, style, start);
    if (_labelSizes[key] case final size?) return size;
    if (_labelSizes.length >= 256) _labelSizes.clear();
    bool fits(double size) {
      final painter = TextPainter(
        text: TextSpan(
          text: name,
          style: style.copyWith(fontSize: size),
        ),
        textDirection: textDirectionOf(name),
        textAlign: TextAlign.center,
      )..layout(maxWidth: labelWidth);
      final lines = gnWholeWordLines(painter, name);
      painter.dispose();
      return lines != null && lines <= 2 && lines * size <= 2 * labelSize;
    }

    if (fits(start)) return _labelSizes[key] = start;
    // The largest quarter point below start that fits, by bisection; the
    // least size is taken whether it fits or not.
    var low = 0;
    var high = ((start - labelMinSize) / .25).ceil() - 1;
    while (low < high) {
      final mid = (low + high + 1) ~/ 2;
      if (fits(labelMinSize + mid * .25)) {
        low = mid;
      } else {
        high = mid - 1;
      }
    }
    return _labelSizes[key] = labelMinSize + low * .25;
  }

  static final _labelSizes = <(String, TextStyle, double), double>{};

  /// The centre of the ring's orb [i] of [count], [spread] from the
  /// ring's centre: [baseSpread] unless a name needs more
  /// ([ringSpreadFor]).
  static Offset ringAt(int i, int count, {double? spread}) {
    if (count == 1) return ringCenter;
    final angle = -math.pi / 2 + 2 * math.pi * i / count;
    return ringCenter +
        Offset(math.cos(angle), math.sin(angle)) *
            (spread ?? baseSpread(count));
  }

  /// How far from the ring's centre [count] orbs stand when no name needs
  /// more room.
  static double baseSpread(int count) =>
      count > 4 ? ringSpread + 12 : ringSpread;

  /// The air kept between a ring orb's name and the orbs beside it.
  static const nameClearance = 2.0;

  /// The box [name] draws in under its orb: its widest line, and its
  /// lines' height at [labelSizeOf].
  static Size nameSize(String name, TextStyle style, TextScaler scaler) {
    final size = labelSizeOf(name, style, scaler);
    final key = (name, style, size);
    if (_nameSizes[key] case final box?) return box;
    if (_nameSizes.length >= 256) _nameSizes.clear();
    final painter = TextPainter(
      text: TextSpan(
        text: name,
        style: style.copyWith(fontSize: size),
      ),
      textDirection: textDirectionOf(name),
      textAlign: TextAlign.center,
      maxLines: 2,
    )..layout(maxWidth: labelWidth);
    final box = Size(
      painter.computeLineMetrics().fold(0, (w, l) => math.max(w, l.width)),
      painter.height,
    );
    painter.dispose();
    return _nameSizes[key] = box;
  }

  static final _nameSizes = <(String, TextStyle, double), Size>{};

  /// The moments of a float loop at which names are checked against orbs.
  static final _floatMoments = [for (var i = 0; i < 50; i++) i / 50];

  /// Whether the name box [name] under an orb [size] wide at [at] comes
  /// within [clearance] of the orb [other] at any moment of their floats
  /// ([n] and the other's beat; null holds still).
  static bool _nameMeets(
    Offset at,
    double size,
    Size name,
    int? n,
    ({Offset at, double size, int? n}) other,
    double clearance,
  ) {
    final box = Rect.fromLTWH(
      at.dx - name.width / 2,
      at.dy + size / 2 + GnSpace.xs,
      name.width,
      name.height,
    );
    final reach = other.size / 2 + clearance;
    for (final t
        in n == null && other.n == null ? const [0.0] : _floatMoments) {
      final centre =
          other.at +
          (other.n == null ? Offset.zero : floatAt(other.n!, t)) -
          (n == null ? Offset.zero : floatAt(n, t));
      final dx = math.max(0, (centre.dx - box.center.dx).abs() - box.width / 2);
      final dy = math.max(
        0,
        (centre.dy - box.center.dy).abs() - box.height / 2,
      );
      if (dx * dx + dy * dy < reach * reach) return true;
    }
    return false;
  }

  /// How far from the ring's centre the [ring]'s orbs stand. [baseSpread]
  /// while no name touches another ring orb as they float: the studio's
  /// ring, to the pixel. Where one does, the least spread above it (in
  /// whole pixels) at which every name stays [nameClearance] off the
  /// ring's other orbs. The orbs stay inside the dashed ring, and their
  /// names as clear as they were of the orbs [around] it (the floating
  /// ones and All sounds); when no spread within the ring does that, the
  /// orbs stay where they were.
  static double ringSpreadFor(
    List<({double size, Size name, bool floats})> ring, {
    List<({Offset at, double size, int? n})> around = const [],
  }) {
    final count = ring.length;
    final base = baseSpread(count);
    if (count < 2) return base;

    // Whether a name meets another ring orb, and the names that meet an
    // orb around the ring.
    (bool, Set<(int, int)>) meetings(double spread, double clearance) {
      var inRing = false;
      final outside = <(int, int)>{};
      for (var i = 0; i < count; i++) {
        final at = ringAt(i, count, spread: spread);
        final n = ring[i].floats ? i : null;
        bool meets(({Offset at, double size, int? n}) other) =>
            _nameMeets(at, ring[i].size, ring[i].name, n, other, clearance);
        for (var j = 0; j < count && !inRing; j++) {
          inRing =
              j != i &&
              meets((
                at: ringAt(j, count, spread: spread),
                size: ring[j].size,
                n: ring[j].floats ? j : null,
              ));
        }
        outside.addAll([
          for (final (j, other) in around.indexed)
            if (meets(other)) (i, j),
        ]);
      }
      return (inRing, outside);
    }

    if (!meetings(base, 0).$1) return base;
    final outside = meetings(base, nameClearance).$2;
    final widest = ring.fold(0.0, (w, orb) => math.max(w, orb.size));
    for (var spread = base + 1; spread + widest / 2 <= ringRadius; spread++) {
      final (meet, further) = meetings(spread, nameClearance);
      if (!meet && outside.containsAll(further)) return spread;
    }
    return base;
  }

  static bool inRing(Offset point) =>
      (point - ringCenter).distance <= ringRadius;

  /// One float: 4 px right and 10 px up at half of [floatLoop], back at
  /// its end, orb n [floatDelay] × n into its loop.
  static const floatLoop = Duration(seconds: 5);
  static const floatDelay = Duration(milliseconds: 700);

  static Offset floatAt(int n, double t) {
    final phase = (t + n * floatDelay.inMilliseconds / 5000) % 1;
    final eased = Curves.easeInOut.transform(
      phase < .5 ? phase * 2 : 2 - phase * 2,
    );
    return const Offset(4, -10) * eased;
  }
}

/// A mix as glowing orbs in a ring (GoodNight Studio › SoundOrbs): the
/// [ring]'s orbs play, amber and sized by volume; the [floating] ones
/// around it are violet and can be added. Dragging a floating orb into
/// the ring adds it ([onAdd]), a ring orb out of it removes it
/// ([onRemove]). A tap on a ring orb selects it, on the [selected] one or
/// on empty space clears it ([onSelect], SL1 A); the caller shows the
/// selected orb's [SoundLevelBar]. Pinching with two fingers anywhere sets
/// the volume of the selected orb, else of the ring's orb nearest them
/// ([onVolume], at every step, SL2 A). Every orb floats slowly but a
/// [SoundOrb.waiting] one, which holds still in the ring with its
/// download's arc and takes no tap or pinch.
/// Landing, leaving and pinching are felt (H5 C); a landing feels as
/// strong as [addedVolume], the volume an added layer starts at.
class SoundOrbs extends StatefulWidget {
  const SoundOrbs({
    super.key,
    required this.ring,
    required this.floating,
    required this.addedVolume,
    required this.onAdd,
    required this.onRemove,
    required this.onVolume,
    required this.selected,
    required this.onSelect,
    required this.onAllSounds,
  });

  final List<SoundOrb> ring;

  /// At most as many as [SoundOrbsGeometry.slots]; the rest are not shown.
  final List<SoundOrb> floating;
  final double addedVolume;
  final ValueChanged<String> onAdd;
  final ValueChanged<String> onRemove;
  final void Function(String id, double volume) onVolume;

  /// The ring orb whose level is being set, drawn with a white ring.
  final String? selected;
  final ValueChanged<String?> onSelect;

  /// All sounds, the orb that opens the whole library (AS1 A).
  final VoidCallback onAllSounds;

  /// How far a pinch step moves the volume before it is felt again.
  static const pinchStep = .05;

  /// How far the volume moves each time a pinch doubles (or halves) the
  /// fingers' spread: a little over the whole range, so one comfortable
  /// pinch goes from 10 % to full.
  static const pinchGain = .95;

  /// The volume a pinch that began at [from] gives at [scale], the
  /// fingers' spread over their spread at the start: [pinchGain] per
  /// doubling, the same apart as together, held to .1–1.
  static double pinchVolume(double from, double scale) =>
      (from + pinchGain * math.log(scale) / math.ln2).clamp(.1, 1).toDouble();

  /// An orb settling into its place after a drop.
  static const settle = Duration(milliseconds: 300);

  @override
  State<SoundOrbs> createState() => _SoundOrbsState();
}

typedef _Placed = ({SoundOrb orb, Offset at, double size, bool inRing, int n});

class _SoundOrbsState extends State<SoundOrbs>
    with SingleTickerProviderStateMixin {
  late final _float = AnimationController(
    vsync: this,
    duration: SoundOrbsGeometry.floatLoop,
  )..repeat();

  /// The fingers down, and whether a second has joined since the first
  /// came down: a tap is one finger that hardly moved. Taps are told from
  /// the scale gesture's end, so no tap recogniser holds back the drag
  /// and the pinch, which start the moment a finger lands.
  var _fingers = 0;
  var _several = false;

  /// How far the finger has travelled, an orb held or not.
  var _travel = Offset.zero;

  /// The canvas's scale in the box and its top left there, from the last
  /// layout: touches anywhere in the box are turned into canvas points.
  var _scale = 1.0;
  var _origin = Offset.zero;

  Offset _toCanvas(Offset point) => (point - _origin) / _scale;

  /// The orb a finger holds, how far it was dragged, and the volume a
  /// pinch started from.
  String? _held;
  var _drag = Offset.zero;
  var _pinching = false;
  var _pinchFrom = 0.0;
  var _felt = 0.0;

  @override
  void dispose() {
    _float.dispose();
    super.dispose();
  }

  /// How far apart the ring's orbs stand, from the last build
  /// ([SoundOrbsGeometry.ringSpreadFor]).
  double? _spread;

  static double _sizeOf(SoundOrb orb) => orb.waiting == null
      ? SoundOrbsGeometry.orbSize(orb.volume)
      : SoundOrbsGeometry.waitingSize;

  /// The floating orbs shown, each with its slot.
  Iterable<(SoundOrb, ({Offset at, double size}))> get _floating => [
    for (final (i, orb)
        in widget.floating.take(SoundOrbsGeometry.floatingOrder.length).indexed)
      (orb, SoundOrbsGeometry.slots[SoundOrbsGeometry.floatingOrder[i]]),
  ];

  double _spreadFor(BuildContext context) {
    final ring = widget.ring;
    final style = DefaultTextStyle.of(context).style
        .merge(orbLabelStyle(context, context.gn.ink));
    final scaler = MediaQuery.textScalerOf(context);
    return SoundOrbsGeometry.ringSpreadFor(
      [
        for (final orb in ring)
          (
            size: _sizeOf(orb),
            name: SoundOrbsGeometry.nameSize(orb.label, style, scaler),
            floats: orb.waiting == null,
          ),
      ],
      around: [
        for (final (i, (_, slot)) in _floating.indexed)
          (at: slot.at, size: slot.size, n: ring.length + i),
        (
          at: SoundOrbsGeometry.slots[SoundOrbsGeometry.allSoundsSlot].at,
          size: SoundOrbsGeometry.allSoundsSize,
          n: null,
        ),
      ],
    );
  }

  List<_Placed> get _placed {
    final ring = widget.ring;
    return [
      for (final (i, orb) in ring.indexed)
        (
          orb: orb,
          at: SoundOrbsGeometry.ringAt(i, ring.length, spread: _spread),
          size: _sizeOf(orb),
          inRing: true,
          n: i,
        ),
      for (final (i, (orb, slot)) in _floating.indexed)
        (
          orb: orb,
          at: slot.at,
          size: slot.size,
          inRing: false,
          n: ring.length + i,
        ),
    ];
  }

  _Placed? _hit(Offset point) {
    for (final placed in _placed.reversed) {
      if ((point - placed.at).distance <= placed.size / 2 + 10) return placed;
    }
    return null;
  }

  _Placed? _nearestInRing(Offset point) {
    final ring =
        _placed.where((p) => p.inRing && p.orb.waiting == null).toList()..sort(
          (a, b) => (a.at - point).distance.compareTo((b.at - point).distance),
        );
    return ring.firstOrNull;
  }

  /// The ring orb [id] if it takes a pinch or a tap.
  _Placed? _playing(String? id) => _placed
      .where((p) => p.orb.id == id && p.inRing && p.orb.waiting == null)
      .firstOrNull;

  /// A tap on [placed], or on empty space when null.
  void _tap(_Placed? placed) {
    if (placed == null) {
      if (widget.selected != null) widget.onSelect(null);
      return;
    }
    if (_playing(placed.orb.id) == null) return;
    widget.onSelect(placed.orb.id == widget.selected ? null : placed.orb.id);
  }

  void _start(ScaleStartDetails details) {
    if (details.pointerCount >= 2) {
      final placed =
          _playing(widget.selected) ??
          _playing(_held) ??
          _nearestInRing(_toCanvas(details.localFocalPoint));
      setState(() {
        _held = placed?.orb.id;
        _drag = Offset.zero;
        _pinching = placed != null;
        _pinchFrom = placed?.orb.volume ?? 0;
        _felt = _pinchFrom;
      });
      return;
    }
    setState(() {
      _held = _hit(_toCanvas(details.localFocalPoint))?.orb.id;
      _drag = Offset.zero;
      _travel = Offset.zero;
      _pinching = false;
    });
  }

  void _update(ScaleUpdateDetails details) {
    if (details.pointerCount == 1) _travel += details.focalPointDelta;
    final held = _held;
    if (held == null) return;
    if (_pinching) {
      final volume = SoundOrbs.pinchVolume(_pinchFrom, details.scale);
      widget.onVolume(held, volume);
      if ((volume - _felt).abs() >= SoundOrbs.pinchStep) {
        _felt = volume;
        _play(PinchStep(volume));
      }
      return;
    }
    if (details.pointerCount == 1) {
      setState(() => _drag += details.focalPointDelta / _scale);
    }
  }

  void _end(ScaleEndDetails details) {
    final held = _held;
    final placed = _placed.where((p) => p.orb.id == held).firstOrNull;
    if (!_pinching && !_several && _travel.distance < kTouchSlop) {
      _tap(placed);
    } else if (placed != null && !_pinching) {
      final inside = SoundOrbsGeometry.inRing(placed.at + _drag);
      if (!placed.inRing && inside) {
        _play(OrbLands(widget.addedVolume));
        widget.onAdd(placed.orb.id);
      } else if (placed.inRing && !inside) {
        _play(const OrbLeaves());
        widget.onRemove(placed.orb.id);
      }
    }
    setState(() {
      _held = null;
      _drag = Offset.zero;
      _travel = Offset.zero;
      _pinching = false;
    });
  }

  void _play(HapticMoment moment) =>
      unawaited(HapticsScope.of(context).play(moment));

  @override
  Widget build(BuildContext context) {
    final c = context.gn;
    _spread = _spreadFor(context);
    return Listener(
      onPointerDown: (_) {
        if (_fingers == 0) _several = false;
        if (++_fingers > 1) _several = true;
      },
      onPointerUp: (_) => _fingers--,
      onPointerCancel: (_) => _fingers--,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onScaleStart: _start,
        onScaleUpdate: _update,
        onScaleEnd: _end,
        child: LayoutBuilder(builder: (context, box) => _fit(box, _canvas(c))),
      ),
    );
  }

  /// The canvas at the top centre of [box], scaled down to fit it; the
  /// whole box takes the gestures.
  Widget _fit(BoxConstraints box, Widget canvas) {
    const size = SoundOrbsGeometry.size;
    final width = box.hasBoundedWidth ? box.maxWidth : size.width;
    final height = box.hasBoundedHeight ? box.maxHeight : size.height;
    _scale = [1.0, width / size.width, height / size.height].reduce(math.min);
    _origin = Offset((width - size.width * _scale) / 2, 0);
    return SizedBox(
      width: width,
      height: height,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            left: _origin.dx,
            top: 0,
            width: size.width * _scale,
            height: size.height * _scale,
            child: FittedBox(child: canvas),
          ),
        ],
      ),
    );
  }

  Widget _canvas(GnColors c) => SizedBox.fromSize(
    size: SoundOrbsGeometry.size,
    child: Stack(
      clipBehavior: Clip.none,
      children: [
        Positioned.fromRect(
          rect: Rect.fromCircle(
            center: SoundOrbsGeometry.ringCenter,
            radius: SoundOrbsGeometry.ringRadius,
          ),
          child: CustomPaint(painter: _RingPainter(c.accent)),
        ),
        _allSounds(),
        for (final placed in _placed) _orb(placed),
      ],
    ),
  );

  /// All sounds: a dashed white orb with a plus that holds still.
  Widget _allSounds() {
    const labelWidth = 110.0;
    const size = SoundOrbsGeometry.allSoundsSize;
    final at = SoundOrbsGeometry.slots[SoundOrbsGeometry.allSoundsSlot].at;
    final c = context.gn;
    return Positioned(
      left: at.dx - labelWidth / 2,
      top: at.dy - size / 2,
      width: labelWidth,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: widget.onAllSounds,
        child: Semantics(
          button: true,
          label: context.l10n.coreAllSounds,
          excludeSemantics: true,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox.square(
                dimension: size,
                child: CustomPaint(
                  painter: _DashedCircle(
                    color: Colors.white.withValues(alpha: .55),
                    fill: Colors.white.withValues(alpha: .06),
                  ),
                  child: const Center(
                    child: GnIcon(GnIcons.add, size: 22, color: Colors.white),
                  ),
                ),
              ),
              const SizedBox(height: GnSpace.xs),
              Text(
                context.l10n.coreAllSounds,
                style: orbLabelStyle(context, c.ink),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _orb(_Placed placed) {
    final held = placed.orb.id == _held;
    final at = placed.at + (held ? _drag : Offset.zero);
    const labelWidth = 110.0;
    return AnimatedPositioned(
      key: ValueKey(placed.orb.id),
      duration: held ? Duration.zero : SoundOrbs.settle,
      curve: Curves.easeOut,
      left: at.dx - labelWidth / 2,
      top: at.dy - placed.size / 2,
      width: labelWidth,
      child: AnimatedBuilder(
        animation: _float,
        builder: (context, orb) => Transform.translate(
          offset: held || placed.orb.waiting != null
              ? Offset.zero
              : SoundOrbsGeometry.floatAt(placed.n, _float.value),
          child: orb,
        ),
        child: _Orb(
          placed: placed,
          selected: placed.inRing && placed.orb.id == widget.selected,
          onTap: _playing(placed.orb.id) == null ? null : () => _tap(placed),
        ),
      ),
    );
  }
}

class _Orb extends StatelessWidget {
  const _Orb({required this.placed, required this.selected, this.onTap});

  final _Placed placed;

  /// Ringed in white, a dark gap between (SL1 A).
  final bool selected;

  /// A screen reader's tap, which selects a playing ring orb.
  final VoidCallback? onTap;

  static const _amber = [Color(0xFFFFE2A8), Color(0xFFB9783A)];
  static const _violet = [
    Color(0xFFB9B1F0),
    Color(0xFF6658A2),
    Color(0xFF3A2F78),
  ];

  @override
  Widget build(BuildContext context) {
    final c = context.gn;
    final ring = placed.inRing;
    final size = placed.size;
    final waiting = placed.orb.waiting;
    return Semantics(
      selected: onTap == null ? null : selected,
      onTap: onTap,
      onTapHint: onTap == null
          ? null
          : selected
          ? context.l10n.coreOrbCloseLevel
          : context.l10n.coreOrbSetLevel,
      label: _orbLabel(
        context.l10n,
        placed.orb.label,
        waiting: waiting != null,
        inMix: ring,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (waiting != null)
            _WaitingOrb(icon: placed.orb.icon, size: size, landed: waiting)
          else
            AnimatedContainer(
              duration: GnMotion.quick,
              width: size,
              height: size,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  center: const Alignment(-.3, -.4),
                  colors: ring ? [_amber[0], c.accent, _amber[1]] : _violet,
                  stops: ring ? const [0, .55, 1] : const [0, .6, 1],
                ),
                boxShadow: [
                  BoxShadow(
                    color: ring
                        ? c.accent.withValues(alpha: selected ? .5 : .45)
                        : _violet[1].withValues(alpha: .55),
                    blurRadius: size / 2,
                  ),
                  if (selected) ...[
                    BoxShadow(color: c.ink, spreadRadius: 6),
                    BoxShadow(
                      color: c.groundDeep.withValues(alpha: .7),
                      spreadRadius: 4,
                    ),
                  ],
                ],
              ),
              alignment: Alignment.center,
              child: GnIcon(
                placed.orb.icon,
                size: size * .4,
                color: ring ? c.onAccent : Colors.white,
              ),
            ),
          const SizedBox(height: GnSpace.xs),
          _OrbName(
            placed.orb.label,
            style: orbLabelStyle(
              context,
              waiting != null
                  ? c.inkSubtle
                  : ring
                  ? c.ink
                  : c.inkMuted,
            ),
          ),
        ],
      ),
    );
  }
}

/// An orb's [name] on up to two centred lines of
/// [SoundOrbsGeometry.labelWidth], shrunk where it needs
/// ([SoundOrbsGeometry.labelSizeOf]), so it stays clear of the orbs beside.
class _OrbName extends StatelessWidget {
  const _OrbName(this.name, {required this.style});

  final String name;
  final TextStyle style;

  @override
  Widget build(BuildContext context) {
    final drawn = DefaultTextStyle.of(context).style.merge(style);
    return SizedBox(
      width: SoundOrbsGeometry.labelWidth,
      child: Text(
        name,
        maxLines: 2,
        textAlign: TextAlign.center,
        textScaler: TextScaler.noScaling,
        style: drawn.copyWith(
          fontSize: SoundOrbsGeometry.labelSizeOf(
            name,
            drawn,
            MediaQuery.textScalerOf(context),
          ),
        ),
      ),
    );
  }
}

/// An orb read aloud: its [name] and whether it is downloading or in the
/// mix.
String _orbLabel(
  AppLocalizations l10n,
  String name, {
  required bool waiting,
  required bool inMix,
}) => waiting
    ? l10n.coreOrbDownloading(name)
    : inMix
    ? l10n.coreOrbInMix(name)
    : l10n.coreOrbNotInMix(name);

/// An orb's label in [color], with a soft dark shadow that reads over the
/// brightest part of any theme's scene.
TextStyle orbLabelStyle(BuildContext context, Color color) =>
    GnType.label.copyWith(
      fontSize: SoundOrbsGeometry.labelSize,
      fontWeight: FontWeight.w800,
      color: color,
      shadows: [
        Shadow(
          color: context.gn.groundDeep.withValues(alpha: .8),
          offset: const Offset(0, 1),
          blurRadius: 6,
        ),
      ],
    );

/// The selected ring orb's level (Studio › SoundOrbs, SL1 A, SL3 B): a
/// glass pill with the [orb]'s small amber face and name, a slider from
/// 10 % to full, and its percentage. A tap or drag along the slider sets
/// the volume at once ([onChanged]). A scatter sound's pill grows a
/// second row, "How often", with its [SoundOrb.frequency] as numbered
/// buttons; a tap sets it at once ([onFrequency], FQ1 A, FQ2 C).
class SoundLevelBar extends StatelessWidget {
  const SoundLevelBar({
    super.key,
    required this.orb,
    required this.onChanged,
    required this.onFrequency,
  });

  static const height = 52.0;

  /// With the frequency row.
  static const tallHeight = 100.0;

  /// The frequency buttons, 1 to this.
  static const frequencies = 5;

  static const _row = 48.0;
  static const _face = 36.0;
  static const _name = 72.0;
  static const _gap = 12.0;
  static const _track = 6.0;
  static const _knob = 22.0;
  static const _number = 34.0;

  final SoundOrb orb;
  final ValueChanged<double> onChanged;
  final ValueChanged<int> onFrequency;

  void _pick(double dx, double width) => onChanged(
    ((dx - _knob / 2) / (width - _knob) * 100).round().clamp(10, 100) / 100,
  );

  @override
  Widget build(BuildContext context) {
    final c = context.gn;
    final volume = orb.volume.clamp(.1, 1).toDouble();
    final l10n = context.l10n;
    String percentOf(num volume) => l10n.corePercent((volume * 100).round());
    final percent = percentOf(volume);
    final text = GnType.title.copyWith(fontSize: 14, color: c.ink);
    final figures = text.copyWith(fontFeatures: GnType.data.fontFeatures);
    // As wide as the widest value, so the slider keeps its length.
    final widest = TextPainter(
      text: TextSpan(text: percentOf(1), style: figures),
      textDirection: TextDirection.ltr,
      textScaler: MediaQuery.textScalerOf(context),
      maxLines: 1,
    )..layout();
    final percentWidth = widest.width.ceilToDouble();
    widest.dispose();
    final radius = BorderRadius.circular(height / 2);
    final frequency = orb.frequency;
    final level = Semantics(
      slider: true,
      label: l10n.coreOrbVolume(orb.label),
      value: percent,
      increasedValue: percentOf(math.min(1, volume + .1)),
      decreasedValue: percentOf(math.max(.1, volume - .1)),
      onIncrease: volume < 1 ? () => onChanged(math.min(1, volume + .1)) : null,
      onDecrease: volume > .1
          ? () => onChanged(math.max(.1, volume - .1))
          : null,
      excludeSemantics: true,
      child: Row(
        spacing: _gap,
        children: [
          DecoratedBox(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                center: const Alignment(-.3, -.4),
                colors: [_Orb._amber[0], c.accent, _Orb._amber[1]],
                stops: const [0, .55, 1],
              ),
              boxShadow: [
                BoxShadow(
                  color: c.accent.withValues(alpha: .4),
                  blurRadius: 18,
                ),
              ],
            ),
            child: SizedBox.square(
              dimension: _face,
              child: Center(
                child: GnIcon(orb.icon, size: _face * .45, color: c.onAccent),
              ),
            ),
          ),
          SizedBox(
            width: _name,
            child: Text(
              orb.label,
              textDirection: textDirectionOf(orb.label),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: text,
            ),
          ),
          Expanded(
            child: LayoutBuilder(
              builder: (context, box) {
                final width = box.maxWidth;
                final x = _knob / 2 + (width - _knob) * volume;
                return GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTapUp: (d) => _pick(d.localPosition.dx, width),
                  onHorizontalDragStart: (d) =>
                      _pick(d.localPosition.dx, width),
                  onHorizontalDragUpdate: (d) =>
                      _pick(d.localPosition.dx, width),
                  child: SizedBox(
                    height: height,
                    child: Stack(
                      alignment: Alignment.centerLeft,
                      children: [
                        _bar(c.ink.withValues(alpha: .2), width),
                        _bar(c.accent, x),
                        Positioned(
                          left: x - _knob / 2,
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: sceneSun,
                              boxShadow: [
                                const BoxShadow(
                                  color: Color(0x73080418),
                                  blurRadius: 8,
                                  offset: Offset(0, 2),
                                ),
                                BoxShadow(
                                  color: c.accent.withValues(alpha: .6),
                                  blurRadius: 14,
                                ),
                                BoxShadow(
                                  color: sceneSun.withValues(alpha: .18),
                                  spreadRadius: 8,
                                ),
                              ],
                            ),
                            child: const SizedBox.square(dimension: _knob),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          SizedBox(
            width: percentWidth,
            child: Text(
              percent,
              maxLines: 1,
              softWrap: false,
              textAlign: TextAlign.right,
              style: figures,
            ),
          ),
        ],
      ),
    );
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: radius,
        boxShadow: const [
          BoxShadow(
            color: Color(0x59080418),
            blurRadius: 24,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: radius,
        child: BackdropFilter(
          filter: ui.ImageFilter.blur(sigmaX: 14, sigmaY: 14),
          // Low to high left to right in every language, as the sliders
          // are drawn.
          child: Directionality(
            textDirection: TextDirection.ltr,
            child: Container(
              height: frequency == null ? height : tallHeight,
              padding: const EdgeInsets.fromLTRB(GnSpace.sm, 0, GnSpace.md, 0),
              decoration: BoxDecoration(
                color: c.glass,
                borderRadius: radius,
                border: Border.all(color: Colors.white.withValues(alpha: .14)),
              ),
              child: frequency == null
                  ? level
                  : Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(height: _row, child: level),
                        Container(
                          height: 1,
                          margin: const EdgeInsets.only(left: _face + _gap),
                          color: Colors.white.withValues(alpha: .1),
                        ),
                        SizedBox(
                          height: _row,
                          child: _frequencyRow(context, frequency),
                        ),
                      ],
                    ),
            ),
          ),
        ),
      ),
    );
  }

  /// "How often" and the numbered buttons, [frequency] filled.
  Widget _frequencyRow(BuildContext context, int frequency) {
    final c = context.gn;
    return Row(
      spacing: _gap,
      children: [
        ExcludeSemantics(
          child: SizedBox(
            width: _face,
            child: Center(
              child: GnIcon(GnIcons.frequency, size: 18, color: c.inkMuted),
            ),
          ),
        ),
        ExcludeSemantics(
          child: SizedBox(
            width: _name,
            child: Text(
              context.l10n.coreHowOften,
              textDirection: textDirectionOf(context.l10n.coreHowOften),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: GnType.title.copyWith(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: c.inkMuted,
              ),
            ),
          ),
        ),
        Expanded(
          child: Row(
            children: [
              for (var n = 1; n <= frequencies; n++)
                Expanded(
                  child: _numberButton(context, n, picked: n == frequency),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _numberButton(BuildContext context, int n, {required bool picked}) {
    final c = context.gn;
    return GnTappable(
      onTap: () => onFrequency(n),
      semanticLabel: context.l10n.coreHowOftenOf(n, frequencies),
      selected: picked,
      child: SizedBox(
        height: _row,
        child: Center(
          child: AnimatedContainer(
            duration: GnMotion.quick,
            width: _number,
            height: _number,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: picked ? c.accent : c.ink.withValues(alpha: .1),
              border: Border.all(
                color: picked ? c.accent : Colors.white.withValues(alpha: .14),
              ),
              boxShadow: [
                if (picked)
                  BoxShadow(
                    color: c.accent.withValues(alpha: .5),
                    blurRadius: 14,
                  ),
              ],
            ),
            child: Text(
              '$n',
              style: GnType.title.copyWith(
                fontSize: 14,
                color: picked ? c.onAccent : c.ink,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _bar(Color color, double width) => Container(
    width: width,
    height: _track,
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(_track / 2),
    ),
  );
}

/// One layer of the All sounds sheet (Studio › SoundOrbs, AS2 A-AS4 A): a
/// 46 px orb in a 78 px cell, amber with a check badge while [inMix],
/// violet otherwise, the waiting orb while it downloads ([waiting]), at
/// 40 % when [dimmed] (the mix is full).
class LibraryOrb extends StatelessWidget {
  const LibraryOrb({
    super.key,
    required this.label,
    required this.icon,
    required this.inMix,
    this.waiting,
    this.dimmed = false,
    required this.onTap,
  });

  static const size = 46.0;
  static const cell = 78.0;

  final String label;
  final GnIconData icon;
  final bool inMix;
  final double? waiting;
  final bool dimmed;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.gn;
    final waiting = this.waiting;
    final face = waiting != null
        ? _WaitingOrb(icon: icon, size: size, landed: waiting)
        : DecoratedBox(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                center: const Alignment(-.3, -.4),
                colors: inMix
                    ? [_Orb._amber[0], c.accent, _Orb._amber[1]]
                    : _Orb._violet,
                stops: inMix ? const [0, .55, 1] : const [0, .6, 1],
              ),
              boxShadow: [
                BoxShadow(
                  color: inMix
                      ? c.accent.withValues(alpha: .45)
                      : _Orb._violet[1].withValues(alpha: .35),
                  blurRadius: size / 2,
                ),
              ],
            ),
            child: SizedBox.square(
              dimension: size,
              child: Center(
                child: GnIcon(
                  icon,
                  size: size * .4,
                  color: inMix ? c.onAccent : Colors.white,
                ),
              ),
            ),
          );
    return Opacity(
      opacity: dimmed ? .4 : 1,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Semantics(
          button: true,
          selected: inMix,
          label: _orbLabel(
            context.l10n,
            label,
            waiting: waiting != null,
            inMix: inMix,
          ),
          excludeSemantics: true,
          child: SizedBox(
            width: cell,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    face,
                    if (inMix && waiting == null)
                      Positioned(
                        right: -3,
                        top: -3,
                        child: Container(
                          width: 18,
                          height: 18,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: c.accent,
                            border: Border.all(color: c.groundDeep, width: 1.5),
                          ),
                          alignment: Alignment.center,
                          child: GnIcon(
                            GnIcons.check,
                            size: 11,
                            color: c.onAccent,
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: GnSpace.xs),
                Text(
                  label,
                  maxLines: 2,
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis,
                  style: GnType.label.copyWith(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    color: waiting != null ? c.inkSubtle : c.inkMuted,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// An orb whose sound is downloading (Studio › SoundOrbs, DL5 C): no
/// fill, a dashed accent edge, its icon dimmed, and an accent arc around
/// it filling as the sound lands.
class _WaitingOrb extends StatelessWidget {
  const _WaitingOrb({
    required this.icon,
    required this.size,
    required this.landed,
  });

  final GnIconData icon;
  final double size;
  final double landed;

  @override
  Widget build(BuildContext context) {
    final accent = context.gn.accent;
    return SizedBox.square(
      dimension: size,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: [
          Positioned.fill(
            child: CustomPaint(
              painter: _DashedCircle(
                color: accent.withValues(alpha: .55),
                fill: Colors.white.withValues(alpha: .05),
              ),
            ),
          ),
          GnIcon(
            icon,
            size: size * .4,
            color: Colors.white.withValues(alpha: .55),
          ),
          Positioned(
            left: -4,
            top: -4,
            right: -4,
            bottom: -4,
            child: TweenAnimationBuilder<double>(
              tween: Tween(end: landed.clamp(0, 1).toDouble()),
              duration: const Duration(milliseconds: 300),
              builder: (context, share, _) => CustomPaint(
                painter: _Arc(color: accent, share: share),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// A circle filled with [fill] inside a 1.5 px dashed edge.
class _DashedCircle extends CustomPainter {
  const _DashedCircle({required this.color, required this.fill});

  final Color color;
  final Color fill;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.width / 2 - .75;
    canvas.drawCircle(center, radius, Paint()..color = fill);
    _dashed(canvas, Rect.fromCircle(center: center, radius: radius), color);
  }

  @override
  bool shouldRepaint(_DashedCircle old) =>
      old.color != color || old.fill != fill;
}

/// A 2.5 px arc from the top, clockwise, over [share] of the circle.
class _Arc extends CustomPainter {
  const _Arc({required this.color, required this.share});

  final Color color;
  final double share;

  @override
  void paint(Canvas canvas, Size size) {
    if (share <= 0) return;
    const stroke = 2.5;
    canvas.drawArc(
      (Offset.zero & size).deflate(1),
      -math.pi / 2,
      2 * math.pi * share,
      false,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(_Arc old) => old.color != color || old.share != share;
}

/// Dashes of 5 with gaps of 5 around the circle in [rect], 1.5 px wide.
void _dashed(Canvas canvas, Rect rect, Color color) {
  const dash = 5.0;
  const gap = 5.0;
  final radius = rect.width / 2;
  final paint = Paint()
    ..color = color
    ..style = PaintingStyle.stroke
    ..strokeWidth = 1.5;
  final step = (dash + gap) / radius;
  for (var a = -math.pi / 2; a < 3 * math.pi / 2; a += step) {
    canvas.drawArc(rect, a, dash / radius, false, paint);
  }
}

/// The ring: an amber glow fading out from its centre inside a dashed
/// circle.
class _RingPainter extends CustomPainter {
  const _RingPainter(this.accent);

  final Color accent;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.width / 2 - .75;
    final rect = Rect.fromCircle(center: center, radius: radius);
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..shader = RadialGradient(
          colors: [accent.withValues(alpha: .12), accent.withValues(alpha: 0)],
          stops: const [0, .7],
        ).createShader(rect),
    );
    _dashed(canvas, rect, accent.withValues(alpha: .5));
  }

  @override
  bool shouldRepaint(_RingPainter old) => old.accent != accent;
}
