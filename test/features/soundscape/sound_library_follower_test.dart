import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:forge_auth/forge_auth.dart';
import 'package:forge_core/forge_core.dart';
import 'package:good_night/features/soundscape/domain/soundscape_usecases.dart';
import 'package:good_night/features/soundscape/presentation/sound_library_follower.dart';
import 'package:good_night/features/training/domain/training_entities.dart';
import 'package:mocktail/mocktail.dart';

import 'fakes.dart';

class _MockWatchUser extends Mock implements WatchAuthUser {}

class _MockUser extends Mock implements AuthUser {}

/// [FakeLibrary] whose settle fails until [online].
class _Library extends FakeLibrary {
  var online = false;

  @override
  Future<Result<void>> settle(files) async {
    settled.add(files);
    return online ? const Ok(null) : const Err(NetworkFailure('offline'));
  }
}

void main() {
  test('settles once signed in, then again as the device connects, until '
      'it has', () async {
    final users = StreamController<AuthUser?>();
    final watchUser = _MockWatchUser();
    when(watchUser.call).thenAnswer((_) => users.stream);
    final sounds = _Library()..next = const Ok(testLibrary);
    final network = FakeNetwork();
    SoundLibraryFollower(
      watchUser,
      UpdateSoundLibrary(sounds, FakeSaved(), FakeNamed()),
      WatchConnectionBack(network),
    ).start();
    users.add(null);
    await pumpEventQueue();
    expect(sounds.settled, isEmpty);
    users.add(_MockUser());
    await pumpEventQueue();
    expect(sounds.settled, hasLength(1));
    sounds.online = true;
    network.kinds.add(NetworkKind.unmetered);
    await pumpEventQueue();
    expect(sounds.settled, hasLength(2));
    network.kinds
      ..add(NetworkKind.none)
      ..add(NetworkKind.unmetered);
    await pumpEventQueue();
    expect(sounds.settled, hasLength(2));
  });
}
