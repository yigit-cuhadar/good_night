// The app with a store-screenshot driver, for debug simulator builds only:
// `flutter build ios --simulator --debug -t tool/store/store_main.dart`.
// Release builds use lib/main.dart and never see this file.
// Procedure and modes: workflow/store-screenshots.md.
import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:forge_auth/forge_auth.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_purchases/forge_purchases.dart';
import 'package:go_router/go_router.dart';
import 'package:good_night/app/bootstrap.dart';
import 'package:good_night/app/router.dart';
import 'package:good_night/core/l10n/l10n.dart';
import 'package:good_night/core/widgets/widgets.dart';
import 'package:good_night/features/capture/capture_module.dart';
import 'package:good_night/features/night/domain/night_repository.dart';
import 'package:good_night/features/night/domain/sleep_targets_repository.dart';
import 'package:good_night/features/onboarding/domain/onboarding_usecases.dart';
import 'package:good_night/features/sounds/domain/sound_repositories.dart';
import 'package:good_night/features/subscription/subscription_module.dart';
import 'package:good_night/features/tracked_night/presentation/sleep_page.dart';
import 'package:good_night/firebase_options_dev.dart' as dev;
import 'package:material_ui/material_ui.dart';
import 'package:path_provider/path_provider.dart';

import 'demo_nights.dart';

/// The run's orders are `<support>/store_shots/run.json`, written by
/// `capture.py` before each launch; without it the app runs as usual.
/// `mode` `seed`: a fresh install's guest gets Premium from the fake
/// store, onboarding done and the demo nights, then says `seeded`.
/// `mode` `shots`: walks the screens of `shots` (comma separated; all
/// when empty), saying each one's name and waiting for the host to take
/// it. `place` is `latitude,longitude` for the nights' sun.
Future<void> main() async {
  if (kReleaseMode) throw StateError('Store screenshots run in debug only');
  WidgetsApp.debugAllowBannerOverride = false;
  await bootstrap(AppEnv.dev, dev.DefaultFirebaseOptions.currentPlatform);
  // The host writes the run's orders here; Platform.environment carries
  // no launch variables on iOS (TZ reaches the C library all the same).
  final orders = File('${await _shotsDir()}/run.json');
  if (!await orders.exists()) return;
  final env = (jsonDecode(await orders.readAsString()) as Map)
      .cast<String, String>();
  await orders.delete();
  debugPrint('store: ${env['mode']} at ${DateTime.now()}');
  try {
    switch (env['mode']) {
      case 'seed':
        await _seed(env['place']);
        await _say('seeded');
      case 'shots':
        final only = env['shots']?.split(',').where((s) => s.isNotEmpty);
        for (final shot in _shots) {
          if (only == null || only.isEmpty || only.contains(shot.name)) {
            await shot.run();
            await Future<void>.delayed(shot.settle);
            await _say(shot.name);
          }
        }
        await _say('done');
    }
  } catch (error, stack) {
    Log.e('store', 'store driver failed', error, stack);
    await _say('failed');
  }
}

// ---------------------------------------------------------------- seed

Future<void> _seed(String? place) async {
  await _until(() async => sl<AuthCubit>().state is Authenticated);
  debugPrint('store: signed in');
  await _until(() async {
    final bought = await sl<FakePurchasesRepository>().purchase(
      fakePlans.first,
    );
    return bought is Ok;
  });
  debugPrint('store: premium');
  (await sl<CompleteOnboarding>()()).valueOrNull;
  (await sl<SleepTargetsRepository>().save(demoTargets)).valueOrNull;
  final at = (place ?? '40.7,-74.0').split(',').map(double.parse).toList();
  final now = DateTime.now();
  final nights = demoNights(
    today: now,
    offset: now.timeZoneOffset,
    place: (latitude: at[0], longitude: at[1]),
  );
  final folder = await CaptureModule.folder();
  final base = '$folder/store_base';
  for (final demo in nights) {
    final day = demo.night.day;
    final saved = await sl<NightRepository>().upsert(
      day,
      (_, _) => demo.night,
      vitals: demo.vitals,
    );
    if (saved case Err(:final failure)) throw StateError(failure.message);
    for (final MapEntry(key: clip, value: from) in demo.clips.entries) {
      await File('$base/$from.m4a').copy('$folder/$clip');
    }
    final events = await sl<SoundEventRepository>().replaceNight(
      day,
      demo.events,
    );
    if (events case Err(:final failure)) throw StateError(failure.message);
  }
  debugPrint('store: seeded ${nights.length} nights');
}

// --------------------------------------------------------------- shots

typedef _Shot = ({String name, Future<void> Function() run, Duration settle});

String get _today => Routes.dayKey(DateTime.now());

_Shot _shot(
  String name,
  Future<void> Function() run, {
  Duration settle = const Duration(seconds: 3),
}) => (name: name, run: run, settle: settle);

/// The screens, in the order they are taken. Each starts from a route, so
/// any of them can be taken alone.
final _shots = <_Shot>[
  _shot('tonight', () => _go(Routes.home)),
  _shot('report', () => _go('/report/$_today')),
  _shot('report_lower', () async {
    await _go('/report/$_today');
    await _scrollTo((l) => l.soundsCardTitle);
  }),
  _shot('report_tags', () async {
    await _go('/report/$_today');
    await _scrollBy(4000);
  }),
  _shot('night_sounds', () => _go('/report/$_today/sounds')),
  _shot('clip', () async {
    await _go('/report/$_today/sounds');
    // The night's first snoring, over the whole list.
    await _tap(
      find: (w) =>
          w is GnListRow &&
          w.onTap != null &&
          w.leading is GnSoundGlyph &&
          (w.leading! as GnSoundGlyph).sound == GnSound.snoring,
    );
  }, settle: const Duration(seconds: 4)),
  _shot('setup', () => _go(Routes.nightSetup)),
  _shot('sounds', () => _go(Routes.soundsTheme('night_garden'))),
  _shot(
    'sounds_rain',
    () => _go(Routes.soundsTheme('rainy_cabin')),
    settle: const Duration(seconds: 6),
  ),
  _shot('insights_week', () => _go(Routes.insights)),
  _shot('insights_month', () async {
    await _go(Routes.insights);
    await _tapText((l) => l.insightsMonth);
  }),
  _shot('factors', () async {
    await _go(Routes.insights);
    await _tapText((l) => l.insightsMonth);
    await _scrollTo((l) => l.insightsFactors);
  }),
  _shot('journal', () => _go(Routes.journal)),
  // Last: starts a night, which stays running.
  _shot('sleep', () async {
    await _go(Routes.nightSetup);
    await _scrollTo((l) => l.trackedNightStart);
    await _tapText((l) => l.trackedNightStart);
    // iOS asks for notifications here once per install: the host taps
    // Allow (Don't allow brings the app's own Start anyway).
    await _wait(() async {
      if (_findText((l) => l.trackedNightStartAnyway) != null) {
        await _tapText((l) => l.trackedNightStartAnyway);
      }
      return _find((w) => w is SleepPage);
    }, timeout: const Duration(minutes: 2));
  }, settle: const Duration(seconds: 6)),
];

// ------------------------------------------------------------- driving

Future<void> _go(String location) async {
  final router = await _wait(_router);
  router.go(location);
  await Future<void>.delayed(const Duration(milliseconds: 2500));
}

GoRouter? _router() {
  GoRouter? found;
  void visit(Element e) {
    final w = e.widget;
    if (w is MaterialApp && w.routerConfig is GoRouter) {
      found = w.routerConfig! as GoRouter;
    }
    if (found == null) e.visitChildElements(visit);
  }

  WidgetsBinding.instance.rootElement?.visitChildElements(visit);
  return found;
}

AppLocalizations? _l10n() {
  AppLocalizations? found;
  void visit(Element e) {
    if (e.widget is Scaffold) {
      found = e.l10n;
      return;
    }
    if (found == null) e.visitChildElements(visit);
  }

  WidgetsBinding.instance.rootElement?.visitChildElements(visit);
  return found;
}

/// The first element on screen (nearest the top, then the left) whose
/// widget [test] passes.
Element? _find(bool Function(Widget) test) {
  final hits = <(Element, Offset)>[];
  void visit(Element e) {
    if (test(e.widget)) {
      final box = e.renderObject;
      if (box is RenderBox && box.hasSize && box.attached) {
        hits.add((e, box.localToGlobal(Offset.zero)));
      }
    }
    e.visitChildElements(visit);
  }

  WidgetsBinding.instance.rootElement?.visitChildElements(visit);
  final view = WidgetsBinding.instance.platformDispatcher.views.first;
  final size = view.physicalSize / view.devicePixelRatio;
  hits.removeWhere((h) => h.$2.dy < 0 || h.$2.dy > size.height);
  hits.sort(
    (a, b) => a.$2.dy != b.$2.dy
        ? a.$2.dy.compareTo(b.$2.dy)
        : a.$2.dx.compareTo(b.$2.dx),
  );
  return hits.firstOrNull?.$1;
}

Element? _findText(String Function(AppLocalizations) text) {
  final l10n = _l10n();
  if (l10n == null) return null;
  final wanted = text(l10n);
  return _find(
    (w) =>
        w is Text && (w.data ?? w.textSpan?.toPlainText()) == wanted ||
        w is RichText && w.text.toPlainText() == wanted,
  );
}

Future<void> _tapText(String Function(AppLocalizations) text) =>
    _tap(element: () => _findText(text));

Future<void> _tap({
  bool Function(Widget)? find,
  Element? Function()? element,
}) async {
  final target = await _wait(element ?? () => _find(find!));
  final box = target.renderObject! as RenderBox;
  final at = box.localToGlobal(box.size.center(Offset.zero));
  final binding = GestureBinding.instance;
  binding.handlePointerEvent(PointerDownEvent(position: at, pointer: 9000));
  await Future<void>.delayed(const Duration(milliseconds: 80));
  binding.handlePointerEvent(PointerUpEvent(position: at, pointer: 9000));
  await Future<void>.delayed(const Duration(milliseconds: 1500));
}

/// Scrolls the page down until the text is built, then until it sits
/// near the top of the screen.
Future<void> _scrollTo(String Function(AppLocalizations) text) async {
  for (var i = 0; i < 20 && _findTextAnywhere(text) == null; i++) {
    await _scrollBy(500);
  }
  final target = await _wait(() => _findTextAnywhere(text));
  await Scrollable.ensureVisible(target, alignment: .08);
  await Future<void>.delayed(const Duration(milliseconds: 1200));
}

/// Scrolls the page's main list down by [pixels], or to its end.
Future<void> _scrollBy(double pixels) async {
  final scrollable = await _wait(() {
    ScrollableState? found;
    void visit(Element e) {
      if (e is StatefulElement && e.state is ScrollableState) {
        final s = e.state as ScrollableState;
        if (s.widget.axis == Axis.vertical &&
            (found == null ||
                s.position.maxScrollExtent > found!.position.maxScrollExtent)) {
          found = s;
        }
      }
      e.visitChildElements(visit);
    }

    WidgetsBinding.instance.rootElement?.visitChildElements(visit);
    return found;
  });
  final p = scrollable.position;
  p.jumpTo((p.pixels + pixels).clamp(0, p.maxScrollExtent));
  await Future<void>.delayed(const Duration(milliseconds: 1200));
}

/// Like [_findText], but also below the screen's edge.
Element? _findTextAnywhere(String Function(AppLocalizations) text) {
  final l10n = _l10n();
  if (l10n == null) return null;
  final wanted = text(l10n);
  Element? found;
  void visit(Element e) {
    final w = e.widget;
    if (w is Text && (w.data ?? w.textSpan?.toPlainText()) == wanted ||
        w is RichText && w.text.toPlainText() == wanted) {
      found ??= e;
    }
    if (found == null) e.visitChildElements(visit);
  }

  WidgetsBinding.instance.rootElement?.visitChildElements(visit);
  return found;
}

Future<T> _wait<T extends Object>(
  FutureOr<T?> Function() read, {
  Duration timeout = const Duration(seconds: 30),
}) async {
  final until = DateTime.now().add(timeout);
  while (true) {
    final value = await read();
    if (value != null) return value;
    if (DateTime.now().isAfter(until)) {
      throw TimeoutException('store driver: nothing found');
    }
    await Future<void>.delayed(const Duration(milliseconds: 300));
  }
}

Future<void> _until(Future<bool> Function() done) => _wait<bool>(
  () async => await done() ? true : null,
  timeout: const Duration(seconds: 60),
);

// ----------------------------------------------------------- handshake

/// Writes `<support>/store_shots/<name>.wait` and waits until the host
/// has taken the screen and deleted it (at most two minutes).
Future<void> _say(String name) async {
  final file = File('${await _shotsDir()}/$name.wait');
  await file.writeAsString(name);
  debugPrint('store: ready $name');
  final until = DateTime.now().add(const Duration(minutes: 2));
  while (await file.exists() && DateTime.now().isBefore(until)) {
    await Future<void>.delayed(const Duration(milliseconds: 300));
  }
}

Future<String> _shotsDir() async {
  final dir = Directory(
    '${(await getApplicationSupportDirectory()).path}/store_shots',
  );
  await dir.create(recursive: true);
  return dir.path;
}
