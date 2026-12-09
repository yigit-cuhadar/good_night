import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:good_night/features/onboarding/presentation/main_sounds_cubit.dart';
import 'package:good_night/features/soundscape/domain/soundscape.dart';
import 'package:good_night/features/soundscape/domain/soundscape_usecases.dart';
import 'package:good_night/features/training/domain/training_entities.dart';

import '../soundscape/fakes.dart';

void main() {
  late FakeLibrary sounds;
  late FakeNetwork network;

  setUp(() {
    sounds = FakeLibrary();
    network = FakeNetwork();
  });

  MainSoundsCubit create() =>
      MainSoundsCubit(PrepareMainTheme(sounds), WatchConnectionBack(network));

  test('the main theme on the device: ready at once, nothing shown', () {
    fakeAsync((async) {
      final cubit = create()..start();
      async.flushMicrotasks();
      expect(cubit.state.status, MainSoundsStatus.ready);
      async.elapse(MainSoundsCubit.lateAfter);
      expect(cubit.state.late, isFalse);
      cubit.close();
    });
  });

  test('waits on the download, says why after 2 s, then is ready', () {
    fakeAsync((async) {
      sounds.onDeviceFiles = const SoundFiles();
      final cubit = create()..start();
      async.flushMicrotasks();
      expect(cubit.state.status, MainSoundsStatus.waiting);
      expect(cubit.state.late, isFalse);
      sounds.downloads.single.progress.add(.4);
      async.flushMicrotasks();
      expect(cubit.state.landed, .4);
      async.elapse(MainSoundsCubit.lateAfter);
      expect(cubit.state.late, isTrue);
      sounds.land();
      async.flushMicrotasks();
      expect(cubit.state.status, MainSoundsStatus.ready);
      expect(cubit.state.landed, 1);
      cubit.close();
    });
  });

  test('a catalog slow to read waits after 2 s', () {
    fakeAsync((async) {
      final catalog = Completer<Result<SoundLibrary>>();
      final cubit = MainSoundsCubit(
        PrepareMainTheme(_SlowLibrary(sounds, catalog.future)),
        WatchConnectionBack(network),
      )..start();
      async.flushMicrotasks();
      expect(cubit.state.status, MainSoundsStatus.checking);
      async.elapse(MainSoundsCubit.lateAfter);
      expect(cubit.state.status, MainSoundsStatus.waiting);
      expect(cubit.state.late, isTrue);
      catalog.complete(const Ok(testLibrary));
      async.flushMicrotasks();
      expect(cubit.state.status, MainSoundsStatus.ready);
      cubit.close();
    });
  });

  test('no connection and a refusal are told apart', () async {
    for (final (failure, offline) in [
      (const NetworkFailure('offline'), true),
      (const NotFoundFailure('no catalog'), false),
      (const PermissionFailure('refused'), false),
    ]) {
      final library = _RefusingLibrary(failure)
        ..onDeviceFiles = const SoundFiles();
      final cubit = MainSoundsCubit(
        PrepareMainTheme(library),
        WatchConnectionBack(network),
      )..start();
      await pumpEventQueue();
      expect(cubit.state.status, MainSoundsStatus.failed);
      expect(cubit.state.offline, offline, reason: '$failure');
      await cubit.close();
    }
  });

  test('a failure is tried again every retryEvery while it shows', () async {
    final library = _RefusingLibrary(const NotFoundFailure('no catalog'))
      ..onDeviceFiles = const SoundFiles();
    final cubit = MainSoundsCubit(
      PrepareMainTheme(library),
      WatchConnectionBack(network),
      retryEvery: const Duration(milliseconds: 10),
    );
    // The first try and two more, however slow the machine: no margin.
    final retried = cubit.stream
        .where((s) => s.status == MainSoundsStatus.waiting)
        .take(3)
        .toList();
    cubit.start();
    await retried.timeout(const Duration(seconds: 10));
    await cubit.close();
  });

  test('a failure landing while it closes tries nothing again', () async {
    sounds.onDeviceFiles = const SoundFiles();
    final cubit = MainSoundsCubit(
      PrepareMainTheme(sounds),
      WatchConnectionBack(network),
      retryEvery: Duration.zero,
    )..start();
    await pumpEventQueue();
    final closing = cubit.close();
    await sounds.fail();
    await closing;
    await Future<void>.delayed(const Duration(milliseconds: 20));
    network.kinds
      ..add(NetworkKind.none)
      ..add(NetworkKind.unmetered);
    await pumpEventQueue();
    expect(sounds.downloads, hasLength(1));
  });

  test('closes while failed and watching the connection; a retry after '
      'closing does nothing', () async {
    sounds.onDeviceFiles = const SoundFiles();
    final cubit = create()..start();
    await pumpEventQueue();
    await sounds.fail();
    await pumpEventQueue();
    await cubit.close();
    cubit.retry();
    network.kinds.add(NetworkKind.unmetered);
    await pumpEventQueue();
    expect(sounds.downloads, hasLength(1));
  });

  // Real time: a stream's error does not reach its listener in fakeAsync.
  test('a failure waits for Try again', () async {
    sounds.onDeviceFiles = const SoundFiles();
    final cubit = create()..start();
    await pumpEventQueue();
    await sounds.fail();
    await pumpEventQueue();
    expect(cubit.state.status, MainSoundsStatus.failed);
    cubit.retry();
    await pumpEventQueue();
    expect(cubit.state.status, MainSoundsStatus.waiting);
    expect(sounds.downloads, hasLength(2));
    await sounds.land(1);
    await pumpEventQueue();
    expect(cubit.state.status, MainSoundsStatus.ready);
    await cubit.close();
  });

  test('tries again by itself once the device connects again', () async {
    sounds.onDeviceFiles = const SoundFiles();
    final cubit = create()..start();
    await pumpEventQueue();
    await sounds.fail();
    await pumpEventQueue();
    // Offline at the start, told the current connection: no retry yet.
    network.kinds.add(NetworkKind.none);
    await pumpEventQueue();
    expect(sounds.downloads, hasLength(1));
    network.kinds
      ..add(NetworkKind.none)
      ..add(NetworkKind.cellular);
    await pumpEventQueue();
    expect(cubit.state.status, MainSoundsStatus.waiting);
    expect(sounds.downloads, hasLength(2));
    await cubit.close();
  });
}

/// [FakeLibrary] whose download of the main theme fails with [failure].
class _RefusingLibrary extends FakeLibrary {
  _RefusingLibrary(this.failure);

  final Failure failure;

  @override
  Stream<double> download(SoundFiles files) => Stream.error(failure);
}

/// [FakeLibrary] whose catalog answers when [_catalog] does.
class _SlowLibrary extends FakeLibrary {
  _SlowLibrary(FakeLibrary _, this._catalog);

  final Future<Result<SoundLibrary>> _catalog;

  @override
  Future<Result<SoundLibrary>> library() => _catalog;
}
