// The app with a store-screenshot driver, for debug simulator builds only:
// `flutter build ios --simulator --debug -t tool/store/store_main.dart`.
// Release builds use lib/main.dart and never see this file.
// Procedure and modes: workflow/store-screenshots.md.
import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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
import 'package:good_night/features/review/presentation/review_prompt.dart';
import 'package:good_night/features/sounds/domain/sound_repositories.dart';
import 'package:good_night/features/subscription/subscription_module.dart';
import 'package:good_night/features/night_activity/presentation/night_lock_screen_cubit.dart';
import 'package:good_night/features/tracked_night/domain/tracked_night_usecases.dart';
import 'package:good_night/features/tracked_night/presentation/alarm_card.dart';
import 'package:good_night/features/tracked_night/presentation/sleep_cubit.dart';
import 'package:good_night/features/tracked_night/presentation/sleep_page.dart';
import 'package:good_night/firebase_options_dev.dart' as dev;
import 'package:material_ui/material_ui.dart';
import 'package:path_provider/path_provider.dart';

import 'demo_nights.dart';

/// The run's orders are `<support>/store_shots/run.json`, written by
/// `capture.py` before each launch; without it the app runs as usual.
/// A night left running by an earlier launch is discarded first.
/// `mode` `run`: the guest gets Premium from the fake store, onboarding
/// done and the demo nights for this launch's clock (a reseed replaces
/// them), then the screens of `shots` (comma separated; all when empty)
/// are walked, each one's name said and the host's taking awaited.
/// `place` is `latitude,longitude` for the nights' sun.
/// `mode` `lock`: starts a night and says `lock`, for the host to take
/// the lock screen with its Live Activity, then discards the night.
/// Each `<name>.wait` holds the app's locale, the route the screen is
/// on beside the one its shot wants, the app's day and time and the boxes of the
/// screen's parts in capture pixels, for `compose.py`.
/// `<support>/store_shots/alive` is written every few seconds while the
/// driver works, so the host tells a slow step from a dead app.
/// `<support>/store_shots/app.log` takes the driver's lines and the
/// framework's errors, which reach neither stdout nor stderr on iOS.
Future<void> main() async {
  if (kReleaseMode) throw StateError('Store screenshots run in debug only');
  WidgetsApp.debugAllowBannerOverride = false;
  await bootstrap(AppEnv.dev, dev.DefaultFirebaseOptions.currentPlatform);
  // The host writes the run's orders here; Platform.environment carries
  // no launch variables on iOS (TZ reaches the C library all the same).
  final shots = await _shotsDir();
  final orders = File('$shots/run.json');
  if (!await orders.exists()) return;
  _logTo(File('$shots/app.log'));
  final env = (jsonDecode(await orders.readAsString()) as Map)
      .cast<String, String>();
  await orders.delete();
  debugPrint('store: ${env['mode']} at ${DateTime.now()}');
  final alive = File('$shots/alive');
  final beat = Timer.periodic(
    const Duration(seconds: 5),
    (_) => alive.writeAsStringSync('${DateTime.now()}'),
  );
  try {
    await _discardNight();
    switch (env['mode']) {
      case 'lock':
        await _premium();
        await _startNight();
        await _settle(most: const Duration(seconds: 4));
        await _showActivity();
        // The host waits up to ten minutes for iOS's question about Live
        // Activities to be answered.
        await _say('lock', wait: const Duration(minutes: 12));
        await _discardNight();
      default:
        await _seed(env['place']);
        final only = env['shots']?.split(',').where((s) => s.isNotEmpty);
        for (final shot in _shots) {
          if (only == null || only.isEmpty || only.contains(shot.name)) {
            await shot.run();
            await _settle(most: shot.settle);
            // The host takes the screen a moment after the minute is
            // written down: Sleep mode's clock must not turn between.
            if (shot.name == 'sleep' && DateTime.now().second > 54) {
              throw StateError('sleep: its minute is about to turn');
            }
            await _say(shot.name, parts: shot.parts, wanted: shot.at());
          }
        }
        await _discardNight();
    }
    await _say('done');
  } catch (error, stack) {
    Log.e('store', 'store driver failed', error, stack);
    final at = _router()?.routerDelegate.currentConfiguration.uri;
    debugPrint('store: failed at $at, $error, showing ${_texts()}');
    await _say('failed');
  } finally {
    beat.cancel();
  }
}

/// Sends `debugPrint` and the errors the app hands to Crashlytics to
/// [file] as well, one line each.
void _logTo(File file) {
  void write(String line) => file.writeAsStringSync(
    '${line.replaceAll('\n', ' | ')}\n',
    mode: FileMode.append,
  );
  final print = debugPrint;
  debugPrint = (message, {wrapWidth}) {
    if (message != null) write(message);
    print(message, wrapWidth: wrapWidth);
  };
  final onFlutterError = FlutterError.onError;
  FlutterError.onError = (details) {
    write(
      'EXCEPTION CAUGHT BY ${details.library}: '
      '${details.exceptionAsString()}',
    );
    onFlutterError?.call(details);
  };
  final onError = PlatformDispatcher.instance.onError;
  PlatformDispatcher.instance.onError = (error, stack) {
    write('Unhandled Exception: $error');
    return onError?.call(error, stack) ?? false;
  };
}

// ---------------------------------------------------------------- seed

/// Waits for the guest, gives it Premium and marks onboarding done: until
/// then the router keeps the app on its splash or sends it to onboarding.
Future<void> _premium() async {
  await _until(() async => sl<AuthCubit>().state is Authenticated);
  debugPrint('store: signed in');
  await _until(() async {
    final store = sl<FakePurchasesRepository>();
    // The fake store keeps its subscription over a relaunch, and refuses
    // to sell it twice.
    if ((await store.refresh()).valueOrNull?.isActive ?? false) return true;
    return await store.purchase(fakePlans.first) is Ok;
  });
  debugPrint('store: premium');
  (await sl<CompleteOnboarding>()()).valueOrNull;
}

Future<void> _seed(String? place) async {
  await _premium();
  (await sl<SleepTargetsRepository>().save(demoTargets)).valueOrNull;
  final at = (place ?? '40.7,-74.0').split(',').map(double.parse).toList();
  final now = DateTime.now();
  final nights = demoNights(
    today: now,
    offset: now.timeZoneOffset,
    place: (latitude: at[0], longitude: at[1]),
  );
  // The app recovers a night a killed launch left recording and keeps
  // it, without waiting, at launch: the driver's own pass waits behind
  // it, and only the demo's days stay. Once more after the seed, should
  // a night still land meanwhile.
  final days = {for (final demo in nights) demo.night.day};
  (await sl<RecordRecoveredNights>()()).valueOrNull;
  await _deleteStrays(days);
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
      if (!File('$folder/$clip').existsSync()) {
        await File('$base/$from.m4a').copy('$folder/$clip');
      }
    }
    final events = await sl<SoundEventRepository>().replaceNight(
      day,
      demo.events,
    );
    if (events case Err(:final failure)) throw StateError(failure.message);
  }
  await _deleteStrays(days);
  debugPrint('store: seeded ${nights.length} nights');
}

Future<void> _deleteStrays(Set<DateTime> days) async {
  final entries = (await sl<NightRepository>().entries()).valueOrNull ?? [];
  for (final entry in entries) {
    if (entry is LiveNight && !days.contains(entry.day)) {
      (await sl<NightRepository>().delete(entry.day)).valueOrNull;
      debugPrint('store: deleted the night of ${entry.day}');
    }
  }
}

// --------------------------------------------------------------- shots

typedef _Parts = Map<String, Element? Function()>;

typedef _Shot = ({
  String name,
  String Function() at,
  Future<void> Function() run,
  Duration settle,
  _Parts parts,
});

String get _today => Routes.dayKey(DateTime.now());

String get _report => '/report/$_today';

/// [at] is the route the screen is on, which the host checks, so that
/// onboarding or the paywall never passes for it; [settle] is the
/// longest wait for the screen to stop changing; [parts] find the boxes
/// `compose.py` shows of it.
_Shot _shot(
  String name,
  String Function() at,
  Future<void> Function() run, {
  Duration settle = const Duration(seconds: 3),
  _Parts parts = const {},
}) => (name: name, at: at, run: run, settle: settle, parts: parts);

/// The screens, in the order they are taken. Each starts from a route, so
/// any of them can be taken alone.
final _shots = <_Shot>[
  _shot('tonight', () => Routes.home, () => _go(Routes.home)),
  _shot('report', () => _report, () => _go(_report)),
  _shot('report_lower', () => _report, () async {
    await _go(_report);
    await _scrollTo((l) => l.soundsCardTitle);
  }),
  _shot('report_tags', () => _report, () async {
    await _go(_report);
    await _scrollBy(4000);
  }),
  _shot('night_sounds', () => '$_report/sounds', () => _go('$_report/sounds')),
  _shot(
    'clip',
    () => '$_report/sounds',
    () async {
      await _go('$_report/sounds');
      // The night's first snoring, over the whole list.
      await _tap(
        find: (w) =>
            w is GnListRow &&
            w.onTap != null &&
            w.leading is GnSoundGlyph &&
            (w.leading! as GnSoundGlyph).sound == GnSound.snoring,
      );
    },
    settle: const Duration(seconds: 4),
    parts: {
      'sheet': () => _find((w) => w is GnClipSheet),
      'delete': () =>
          _find((w) => w is GnButton && w.kind == GnButtonKind.danger),
    },
  ),
  // The theme picked last is kept over a relaunch and named on Night
  // setup: the main one is picked first.
  _shot('setup', () => Routes.nightSetup, () async {
    await _go(Routes.soundsTheme('night_garden'));
    await _go(Routes.nightSetup);
  }, parts: {'alarm': () => _find((w) => w is AlarmCard)}),
  // Before `sounds`, whose Rainy cabin chip then reads downloaded in
  // every language, the first one taken included.
  _shot(
    'sounds_rain',
    () => Routes.sounds,
    () => _go(Routes.soundsTheme('rainy_cabin')),
    settle: const Duration(seconds: 6),
  ),
  _shot(
    'sounds',
    () => Routes.sounds,
    () => _go(Routes.soundsTheme('night_garden')),
  ),
  _shot('insights_week', () => Routes.insights, () => _go(Routes.insights)),
  _shot('insights_month', () => Routes.insights, () async {
    await _go(Routes.insights);
    await _tapText((l) => l.insightsMonth);
  }, parts: {'score': () => _cardOf(_findText((l) => l.insightsScore))}),
  _shot('factors', () => Routes.insights, () async {
    await _go(Routes.insights);
    await _tapText((l) => l.insightsMonth);
    await _frameFactors();
  }, parts: {'factors': () => _cardOf(_findText((l) => l.insightsFactors))}),
  _shot('journal', () => Routes.journal, () => _go(Routes.journal)),
  // Last: starts a night, which the run discards when it ends.
  _shot('sleep', () => Routes.sleep, () async {
    // Sleep mode shows the time: the same minute in every language. The
    // host starts the launch's clock early enough to wait for it here.
    final now = DateTime.now();
    final at = DateTime(now.year, now.month, now.day, 23, 5);
    if (now.isBefore(at)) await Future<void>.delayed(at.difference(now));
    await _startNight();
  }, settle: const Duration(seconds: 6)),
];

/// Scrolls Insights so that the Factors card is whole, as high as the
/// list goes, and the list's top edge cuts no text above it: the cards
/// above differ in height with the language. A text is shown whole or
/// not at all; a card's own edge may be cut. Where the list ends before
/// such a place, the card goes as high as the list does.
Future<void> _frameFactors() async {
  for (var i = 0; i < 20 && _factorsCard() == null; i++) {
    await _scrollBy(500);
  }
  final card = await _wait(_factorsCard);
  final scrollable = Scrollable.of(card);
  final position = scrollable.position;
  final list = scrollable.context as Element;
  final view = list.renderObject! as RenderBox;
  final top = view.localToGlobal(Offset.zero).dy;
  // Where a box begins in the list, whatever the scroll.
  double at(RenderBox box) =>
      box.localToGlobal(Offset.zero).dy - top + position.pixels;
  final box = card.renderObject! as RenderBox;
  final texts = <(double, double)>[];
  void visit(Element e) {
    if (e == card) return;
    final text = e.renderObject;
    if (e.widget is RichText && text is RenderBox && text.hasSize) {
      texts.add((at(text), at(text) + text.size.height));
    }
    e.visitChildElements(visit);
  }

  list.visitChildElements(visit);
  final highest = (at(box) - 12).clamp(0.0, position.maxScrollExtent);
  final lowest = (at(box) + box.size.height + 12 - view.size.height).clamp(
    0.0,
    highest,
  );
  bool clean(double to) =>
      texts.every((t) => t.$2 <= to + 2 || t.$1 >= to + 10);
  var to = highest;
  while (to > lowest && !clean(to)) {
    to -= 1;
  }
  position.jumpTo(clean(to) ? to : highest);
  await _settle(least: const Duration(milliseconds: 300));
}

Element? _factorsCard() => _cardOf(_findTextAnywhere((l) => l.insightsFactors));

/// Starts a night from Night setup. iOS asks for notifications here
/// once per install (granted at setup, `workflow/store-screenshots.md`);
/// were it refused, the app's own Start anyway is tapped.
Future<void> _startNight() async {
  for (var attempt = 1; ; attempt++) {
    try {
      // Right after a reboot the router is on its splash for a while and
      // sends the app home when it leaves it. A try that failed after
      // Start left its own night running: it is discarded first. No
      // `_wait` here: it would give up on a discard that goes on running
      // and could discard the next try's night.
      final until = DateTime.now().add(const Duration(seconds: 90));
      while (true) {
        await _discardNight();
        await _go(Routes.nightSetup);
        if (_find((w) => w is AlarmCard) != null) break;
        if (DateTime.now().isAfter(until)) {
          throw TimeoutException('store driver: no Night setup');
        }
      }
      await _scrollTo((l) => l.trackedNightStart);
      await _tapText((l) => l.trackedNightStart);
      debugPrint('store: start tapped');
      await _wait(() async {
        if (_findText((l) => l.trackedNightStartAnyway) != null) {
          await _tapText((l) => l.trackedNightStartAnyway);
        }
        return _find((w) => w is SleepPage);
      }, timeout: const Duration(seconds: 45));
      return;
    } on TimeoutException {
      debugPrint('store: night start $attempt failed, showing ${_texts()}');
      if (attempt == 3) rethrow;
    }
  }
}

/// Shows the night's Live Activity again once Sleep mode has one, as the
/// app does when it comes to the front: the leftover of an earlier night
/// is cleared at launch without waiting, on a slow machine after this
/// night's was shown.
Future<void> _showActivity() async {
  final sleep = await _wait(
    () => _find((w) => w is BlocListener<SleepCubit, SleepState>),
  );
  final lock = sleep.read<NightLockScreenCubit>();
  await _wait(() => lock.state);
  await Future<void>.delayed(const Duration(seconds: 2));
  lock.shown();
  await Future<void>.delayed(const Duration(seconds: 2));
  debugPrint('store: Live Activity shown');
}

/// The texts on the screen, for the log of a failure.
String _texts() {
  final texts = <String>[];
  void visit(Element e) {
    final w = e.widget;
    final text = w is Text
        ? w.data ?? w.textSpan?.toPlainText()
        : w is RichText
        ? w.text.toPlainText()
        : null;
    if (text != null && text.isNotEmpty && !texts.contains(text)) {
      texts.add(text);
    }
    e.visitChildElements(visit);
  }

  WidgetsBinding.instance.rootElement?.visitChildElements(visit);
  return texts.take(40).join(' | ').replaceAll('\n', ' ');
}

/// Discards the running night as the app does, through Sleep mode when
/// it is open: its cubit leaves `asleep` first, so its check at the next
/// resume does not end and keep the night being discarded. With no Sleep
/// mode (a night left by a launch that was killed) nothing can.
/// Dart cannot cancel a discard that hangs, and one that answers late
/// could take a later night with it: the launch ends, not as a timeout
/// `_startNight` would try again after, and the host starts another.
Future<void> _discardNight() => _discard().timeout(
  const Duration(seconds: 60),
  onTimeout: () => throw StateError('the discard does not answer'),
);

Future<void> _discard() async {
  final start = await sl<GetNightStart>()();
  if (start case Err(:final failure)) throw StateError(failure.message);
  if (start.valueOrNull == null) return;
  final sleep = _find((w) => w is BlocListener<SleepCubit, SleepState>);
  if (sleep != null) {
    final cubit = sleep.read<SleepCubit>();
    await cubit.discard();
    if (cubit.state.phase != SleepPhase.discarded) {
      throw StateError('Sleep mode did not discard the night');
    }
  } else {
    final discarded = await sl<DiscardNight>()();
    if (discarded case Err(:final failure)) throw StateError(failure.message);
  }
  debugPrint('store: discarded the running night');
}

// ------------------------------------------------------------- driving

Future<void> _go(String location) async {
  final router = await _wait(_router);
  router.go(location);
  await _settle();
}

/// Waits until no frame has been asked for during 400 ms, at least
/// [least] and at most [most]: pages with endless animations take [most].
Future<void> _settle({
  Duration least = const Duration(milliseconds: 800),
  Duration most = const Duration(seconds: 3),
}) async {
  final start = DateTime.now();
  var quiet = Duration.zero;
  while (true) {
    await Future<void>.delayed(const Duration(milliseconds: 100));
    quiet = SchedulerBinding.instance.hasScheduledFrame
        ? Duration.zero
        : quiet + const Duration(milliseconds: 100);
    final spent = DateTime.now().difference(start);
    if (spent >= most) return;
    if (spent >= least && quiet >= const Duration(milliseconds: 400)) return;
  }
}

/// The card [inside] sits in.
Element? _cardOf(Element? inside) {
  Element? card;
  inside?.visitAncestorElements((e) {
    if (e.widget is GnCard) card = e;
    return card == null;
  });
  return card;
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
  await _settle();
}

/// Scrolls the page down until the text is built, then until it sits
/// near the top of the screen.
Future<void> _scrollTo(String Function(AppLocalizations) text) async {
  for (var i = 0; i < 20 && _findTextAnywhere(text) == null; i++) {
    await _scrollBy(500);
  }
  final target = await _wait(() => _findTextAnywhere(text));
  await Scrollable.ensureVisible(target, alignment: .08);
  await _settle(least: const Duration(milliseconds: 300));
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
  await _settle(least: const Duration(milliseconds: 300));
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
    // A read that never answers ends the wait when its time is up.
    final left = until.difference(DateTime.now());
    final value = await Future<T?>.sync(read)
        .timeout(left.isNegative ? Duration.zero : left);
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
/// has taken the screen and deleted it (at most [wait]). The file holds
/// the app's locale, the path the router is on and the one [wanted], the
/// app's day and the boxes of [parts] in capture pixels.
Future<void> _say(
  String name, {
  _Parts parts = const {},
  String? wanted,
  Duration wait = const Duration(minutes: 2),
}) async {
  final view = WidgetsBinding.instance.platformDispatcher.views.first;
  final ratio = view.devicePixelRatio;
  final boxes = <String, List<int>>{};
  for (final MapEntry(:key, :value) in parts.entries) {
    final box = value()?.renderObject;
    if (box is! RenderBox || !box.hasSize) continue;
    final rect = box.localToGlobal(Offset.zero) & box.size;
    boxes[key] = [
      rect.left,
      rect.top,
      rect.right,
      rect.bottom,
    ].map((v) => (v * ratio).round()).toList();
  }
  // The app's own dialog asking for a rating, over a screen whose route
  // does not change under it.
  if (wanted != null && _find((w) => w is ReviewPromptDialog) != null) {
    throw StateError('$name: the app asks for a rating over the screen');
  }
  final file = File('${await _shotsDir()}/$name.wait');
  await file.writeAsString(
    jsonEncode({
      'locale': _l10n()?.localeName,
      'route': _router()?.routerDelegate.currentConfiguration.uri.path,
      'wanted': wanted,
      'day': _today,
      'clock': DateTime.now().toIso8601String().substring(11, 16),
      'parts': boxes,
    }),
  );
  debugPrint('store: ready $name');
  final until = DateTime.now().add(wait);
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
