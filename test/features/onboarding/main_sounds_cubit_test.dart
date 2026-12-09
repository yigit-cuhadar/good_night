import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:good_night/features/onboarding/presentation/main_sounds_cubit.dart';
import 'package:good_night/features/soundscape/domain/soundscape.dart';
import 'package:good_night/features/soundscape/domain/soundscape_usecases.dart';
import 'package:good_night/features/training/domain/training_entities.dart';
import 'package:good_night/features/training/domain/training_repositories.dart';

import '../soundscape/fakes.dart';

class _FakeNetwork implements NetworkRepository {
  final kinds = StreamController<NetworkKind>.broadcast();

  @override
  Future<Result<NetworkKind>> kind() async => const Ok(NetworkKind.none);

  @override
  Stream<NetworkKind> changes() => kinds.stream;
}

void main() {
  late FakeLibrary sounds;
  late _FakeNetwork network;

  setUp(() {
    sounds = FakeLibrary();
    network = _FakeNetwork();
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
    // Told the current connection: no retry yet.
    network.kinds.add(NetworkKind.unmetered);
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

/// [FakeLibrary] whose catalog answers when [_catalog] does.
class _SlowLibrary extends FakeLibrary {
  _SlowLibrary(FakeLibrary _, this._catalog);

  final Future<Result<SoundLibrary>> _catalog;

  @override
  Future<Result<SoundLibrary>> library() => _catalog;
}
