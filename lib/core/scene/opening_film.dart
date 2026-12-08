import 'dart:ui' show ImageFilter, lerpDouble;

import 'package:forge_sun/sun.dart';
import 'package:flutter/foundation.dart' show ValueListenable;
import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
import '../mascot/puff.dart';
import '../widgets/bottom_actions.dart';
import 'film.dart';
import 'opening_wave.dart';
import 'panorama.dart';
import 'scene_moon.dart';
import 'star_field.dart';
import 'top_bar_fade.dart';

/// The dusk sky over the opening's garden, darkest at the top.
const openingDusk = LinearGradient(
  begin: Alignment.topCenter,
  end: Alignment.bottomCenter,
  colors: [Color(0xFF0B0822), Color(0xFF1A1242), Color(0xFF2A1C55)],
  stops: [0, .3, .46],
);

/// The dark the opening starts on.
const openingDark = Color(0xFF05040C);

const _wordmarkGlow = Color(0xFFFFD48A);

/// How much of the opening's dark is left [t] seconds in: all of it until
/// 1.2 s, none from 2.8 s.
double openingDarkAt(double t) =>
    1 - filmSpan(t, 1.2, 2.8, Curves.fastOutSlowIn);

/// Puff [t] seconds into the opening: it appears in its place at 3.0 s,
/// fading in and rising 6 px from 90% of its size in 0.7 s.
({double opacity, double rise, double scale}) openingPuffAt(double t) {
  final f = filmSpan(t, 3, 3.7, Curves.easeOutExpo);
  return (opacity: f, rise: 6 * (1 - f), scale: lerpDouble(.9, 1, f)!);
}

/// The wordmark [t] seconds into the opening: hidden, blurred 10 px and
/// spaced 0.2 em until 3.2 s, formed by 4.4 s.
({double opacity, double blur, double spacing}) wordmarkAt(double t) {
  final formed = filmSpan(t, 3.2, 4.4);
  return (
    opacity: formed,
    blur: 10 * (1 - formed),
    spacing: lerpDouble(.2, -.01, formed)!,
  );
}

/// How far the subtitle and the buttons have come in [t] seconds into the
/// opening (0 hidden, 1 in place).
({double subtitle, double actions}) openingTextAt(double t) =>
    (subtitle: filmSpan(t, 3.7, 4.4), actions: filmSpan(t, 4.2, 4.9));

/// [seconds] mapped through [from]..[to] onto 0..1 by [filmSpan].
class _Span extends Animatable<double> {
  const _Span(this.from, this.to);

  final double from;
  final double to;

  @override
  double transform(double t) => filmSpan(t, from, to);
}

/// The colour over the opening's hills [t] seconds in: the dusk ground
/// they stand on until 2.75 s, gone by 3.45 s.
Color hillsVeilAt(double t) =>
    openingDusk.colors.last.withValues(alpha: 1 - filmSpan(t, 2.75, 3.45));

/// How much of the scene the dark has let through ([openingDarkAt]).
class _Lit extends Animatable<double> {
  const _Lit();

  @override
  double transform(double t) => 1 - openingDarkAt(t);
}

/// [builder] given a notifier of [value] at [seconds], which notifies only
/// when that value changes, so what it drives repaints only then.
class _Following<T> extends StatefulWidget {
  const _Following({
    required this.seconds,
    required this.value,
    required this.builder,
  });

  final Animation<double> seconds;
  final T Function(double t) value;
  final Widget Function(ValueListenable<T> value) builder;

  @override
  State<_Following<T>> createState() => _FollowingState<T>();
}

class _FollowingState<T> extends State<_Following<T>> {
  late final _value = ValueNotifier<T>(widget.value(widget.seconds.value));

  void _tick() => _value.value = widget.value(widget.seconds.value);

  @override
  void initState() {
    super.initState();
    widget.seconds.addListener(_tick);
  }

  @override
  void didUpdateWidget(_Following<T> old) {
    super.didUpdateWidget(old);
    if (old.seconds == widget.seconds) return;
    old.seconds.removeListener(_tick);
    widget.seconds.addListener(_tick);
    _tick();
  }

  @override
  void dispose() {
    widget.seconds.removeListener(_tick);
    _value.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.builder(_value);
}

/// Onboarding's opening (GoodNight Studio › OpeningWave, O19 B): in the
/// dark a line comes alive as a sound wave, calms and settles on the
/// garden's back hill as the night opens around it, its sparks becoming
/// stars; then Puff, the wordmark, [subtitle] and [actions], 4.9 s in all.
/// A tap does nothing to it; [onDone] follows its end, and [actions] work
/// from then. Fills its box; [actions] sit above the bottom inset, where
/// every onboarding step's buttons are pinned ([BottomActions]).
class OpeningFilm extends StatelessWidget {
  const OpeningFilm({
    super.key,
    required this.subtitle,
    required this.actions,
    required this.onDone,
  });

  final Widget subtitle;
  final Widget actions;
  final VoidCallback onDone;

  static const length = Duration(milliseconds: 4900);

  @override
  Widget build(BuildContext context) => FilmPlayer(
    length: length,
    onDone: onDone,
    builder: (context, seconds) =>
        OpeningFrame(seconds: seconds, subtitle: subtitle, actions: actions),
  );
}

/// The opening [seconds] in, on its box, with [subtitle] and [actions]
/// ([OpeningFilm]).
class OpeningFrame extends StatelessWidget {
  const OpeningFrame({
    super.key,
    required this.seconds,
    required this.subtitle,
    required this.actions,
  });

  final Animation<double> seconds;
  final Widget subtitle;
  final Widget actions;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      final sx = box.maxWidth / filmFrame.width;
      final sy = box.maxHeight / filmFrame.height;
      final (top: hillsTop, :window) = openingWindow(box.biggest);
      final moon = SceneMoon.of(MoonPhase.at(DateTime.now(), latitude: 0));
      Widget fading(double from, double to, Widget child) =>
          FadeTransition(opacity: seconds.drive(_Span(from, to)), child: child);
      Widget panorama(PanoramaLayer layer, [ValueListenable<Color>? veil]) =>
          Positioned(
            left: 0,
            right: 0,
            top: hillsTop,
            bottom: 0,
            child: RepaintBoundary(
              child: ClipRect(
                child: CustomPaint(
                  painter: PanoramaPainter(
                    window: window,
                    moon: moon,
                    layer: layer,
                    hillsVeil: veil,
                  ),
                ),
              ),
            ),
          );
      Widget rising(
        double Function(double t) shown,
        double rise,
        Widget child,
      ) => AnimatedBuilder(
        animation: seconds,
        child: child,
        builder: (context, child) {
          final f = shown(seconds.value);
          return Opacity(
            opacity: f,
            child: Transform.translate(
              offset: Offset(0, rise * (1 - f)),
              child: child,
            ),
          );
        },
      );
      return Stack(
        fit: StackFit.expand,
        children: [
          const DecoratedBox(decoration: BoxDecoration(gradient: openingDusk)),
          fading(
            1.4,
            2.8,
            Stack(
              children: [
                Positioned(
                  left: 0,
                  right: 0,
                  top: 0,
                  height: 400 * sy,
                  child: const StarField(sky: false),
                ),
              ],
            ),
          ),
          // The horizon's glow: the panorama's sky, and the dusk sky
          // running down into it.
          fading(
            2.6,
            3.8,
            Stack(
              children: [
                panorama(PanoramaLayer.sky),
                Positioned(
                  left: 0,
                  right: 0,
                  top: hillsTop - 1,
                  height: 110,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          openingDusk.colors.last,
                          openingDusk.colors.last.withValues(alpha: 0),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          // The hills stay opaque, so nothing behind them shows through:
          // they come out of the dusk ground's colour instead.
          _Following(
            seconds: seconds,
            value: hillsVeilAt,
            builder: (veil) => panorama(PanoramaLayer.hills, veil),
          ),
          AnimatedBuilder(
            animation: seconds,
            builder: (context, _) {
              final dark = openingDarkAt(seconds.value);
              if (dark == 0) return const SizedBox.shrink();
              return ColoredBox(color: openingDark.withValues(alpha: dark));
            },
          ),
          OpeningWave(seconds: seconds),
          Positioned(
            left: 130 * sx,
            top: 372 * sy,
            child: AnimatedBuilder(
              animation: seconds,
              child: const Puff(state: PuffState.happy, size: 130),
              builder: (context, child) {
                final p = openingPuffAt(seconds.value);
                if (p.opacity == 0) return const SizedBox.shrink();
                return Opacity(
                  opacity: p.opacity,
                  child: Transform.translate(
                    offset: Offset(0, p.rise),
                    child: Transform.scale(scale: p.scale, child: child),
                  ),
                );
              },
            ),
          ),
          // The top bar's fade comes in with the scene, never over the
          // dark it starts on.
          Positioned(
            left: 0,
            right: 0,
            top: 0,
            child: FadeTransition(
              opacity: seconds.drive(const _Lit()),
              child: const TopBarFade(),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            top: 160 * sy,
            child: _Wordmark(seconds: seconds),
          ),
          Positioned(
            left: 30,
            right: 30,
            top: 244 * sy,
            child: rising((t) => openingTextAt(t).subtitle, 10, subtitle),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: rising(
              (t) => openingTextAt(t).actions,
              40,
              BottomActions(children: [actions]),
            ),
          ),
        ],
      );
    },
  );
}

/// GoodNight, coming into focus from a blur ([wordmarkAt]).
class _Wordmark extends StatelessWidget {
  const _Wordmark({required this.seconds});

  final Animation<double> seconds;

  static const text = 'GoodNight';

  @override
  Widget build(BuildContext context) {
    final ink = context.gn.ink;
    return AnimatedBuilder(
      animation: seconds,
      builder: (context, _) {
        final w = wordmarkAt(seconds.value);
        if (w.opacity == 0) return const SizedBox(height: 56);
        final mark = Text(
          text,
          textAlign: TextAlign.center,
          style: GnType.hero.copyWith(
            fontSize: 48,
            height: 56 / 48,
            letterSpacing: 48 * w.spacing,
            color: ink,
            shadows: [
              Shadow(
                color: _wordmarkGlow.withValues(alpha: .5),
                blurRadius: 24,
              ),
            ],
          ),
        );
        return Opacity(
          opacity: w.opacity,
          child: w.blur < .05
              ? mark
              : ImageFiltered(
                  imageFilter: ImageFilter.blur(
                    sigmaX: w.blur / 2,
                    sigmaY: w.blur / 2,
                  ),
                  child: mark,
                ),
        );
      },
    );
  }
}
