import 'dart:async';

import 'package:good_night/core/design/design.dart';
import 'package:good_night/core/scene/film.dart';
import 'package:good_night/core/scene/firefly_wordmark.dart';
import 'package:good_night/core/scene/mattress_cut.dart';
import 'package:good_night/core/scene/night_tour_film.dart';
import 'package:good_night/core/scene/opening_film.dart';
import 'package:good_night/core/scene/scene_moon.dart';
import 'package:good_night/core/scene/tour_vignette.dart';
import 'package:good_night/core/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

/// The studio's moon in the night tour's window.
const _moon = SceneMoon(lit: .5, litOnRight: true);

/// [child] in the studio's phone.
Widget _phone(Widget child) => Padding(
  padding: const EdgeInsets.all(16),
  child: Align(
    alignment: Alignment.topLeft,
    child: ClipRRect(
      borderRadius: BorderRadius.circular(46),
      child: SizedBox.fromSize(size: filmFrame, child: child),
    ),
  ),
);

/// A film played again 2 s after it ends; the last moment it marked
/// shows under it.
class _Again extends StatefulWidget {
  const _Again(this.film);

  final Widget Function(VoidCallback onDone, ValueChanged<FilmMoment> onMoment)
  film;

  @override
  State<_Again> createState() => _AgainState();
}

class _AgainState extends State<_Again> {
  var _run = 0;
  var _moments = 0;
  FilmMoment? _last;
  Timer? _wait;

  @override
  void dispose() {
    _wait?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      _phone(
        KeyedSubtree(
          key: ValueKey(_run),
          child: widget.film(
            () => _wait = Timer(const Duration(seconds: 2), () {
              if (mounted) setState(() => _run++);
            }),
            (moment) => setState(() {
              _moments++;
              _last = moment;
            }),
          ),
        ),
      ),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Text(
          _last == null ? 'No moment yet' : 'Moment $_moments: ${_last!.name}',
          style: GnType.bodySm.copyWith(color: context.gn.inkMuted),
        ),
      ),
    ],
  );
}

@widgetbook.UseCase(name: 'Plays (tap to skip)', type: OpeningFilm)
Widget openingFilm(BuildContext context) => _Again(
  (onDone, _) => OpeningFilm(
    subtitle: Column(
      spacing: 6,
      children: [
        Text(
          'Sleep, gently measured',
          textAlign: TextAlign.center,
          style: GnType.dataLg.copyWith(color: context.gn.ink),
        ),
        Text(
          'Puff will learn your nights with you. A few questions, and you '
          'start tonight.',
          textAlign: TextAlign.center,
          style: GnType.body.copyWith(color: context.gn.inkMuted),
        ),
      ],
    ),
    actions: Column(
      spacing: 6,
      children: [
        GnButton(label: 'Get started', onPressed: () {}),
        GnButton(
          label: 'I already have an account',
          kind: GnButtonKind.text,
          onPressed: () {},
        ),
      ],
    ),
    onSkip: () {},
    onDone: onDone,
  ),
);

@widgetbook.UseCase(name: 'At a moment', type: FireflyWordmark)
Widget fireflyWordmark(BuildContext context) {
  final t = context.knobs.double.slider(
    label: 'Seconds',
    initialValue: 3.6,
    max: OpeningFilm.length.inMilliseconds / 1000,
  );
  return _phone(
    DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF0B0822), Color(0xFF1A1242), Color(0xFF2A1C55)],
          stops: [0, .3, .46],
        ),
      ),
      child: FireflyWordmark(seconds: AlwaysStoppedAnimation(t)),
    ),
  );
}

@widgetbook.UseCase(name: 'Plays (tap for the next act)', type: NightTourFilm)
Widget nightTourFilm(BuildContext context) => _Again(
  (onDone, onMoment) => NightTourFilm(
    moon: _moon,
    onMoment: onMoment,
    onSkip: () {},
    onDone: onDone,
  ),
);

@widgetbook.UseCase(name: 'The measuring, at a moment', type: MattressCut)
Widget mattressCut(BuildContext context) {
  final t = context.knobs.double.slider(
    label: 'Seconds',
    initialValue: 5.5,
    max: measuringLength,
  );
  return _phone(
    MattressCut(
      view: measuringViewAt(t),
      open: measuringOpenAt(t),
      moon: _moon,
      rings: [for (final at in phoneRings) ?phoneRingAt(t - at)],
    ),
  );
}

@widgetbook.UseCase(name: 'The morning report', type: TourVignette)
Widget tourVignette(BuildContext context) => const Padding(
  padding: EdgeInsets.all(16),
  child: Align(alignment: Alignment.topLeft, child: TourVignette()),
);
