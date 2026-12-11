import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_notifications/forge_notifications.dart';
import 'package:good_night/core/l10n/l10n.dart';
import 'package:good_night/features/announcements/domain/announcements.dart';
import 'package:good_night/features/announcements/presentation/announcements_follower.dart';
import 'package:mocktail/mocktail.dart';

class _MockGetAccess extends Mock implements GetNotificationAccess {}

class _MockFollow extends Mock implements FollowAnnouncements {}

void main() {
  final binding = TestWidgetsFlutterBinding.ensureInitialized();
  late _MockGetAccess getAccess;
  late _MockFollow follow;
  late ValueNotifier<bool?> entitled;
  late AnnouncementsFollower follower;
  late Result<bool> access;
  late Result<bool> followed;
  late String language;
  late List<AnnouncementAudience> calls;

  setUpAll(() {
    registerFallbackValue(const NoParams());
    registerFallbackValue((language: 'en', entitled: null));
  });

  setUp(() {
    getAccess = _MockGetAccess();
    follow = _MockFollow();
    entitled = ValueNotifier(null);
    access = const Ok(true);
    followed = const Ok(true);
    language = 'en';
    calls = [];
    when(() => getAccess(any())).thenAnswer((_) async => access);
    when(() => follow(any())).thenAnswer((invocation) async {
      calls.add(invocation.positionalArguments.single as AnnouncementAudience);
      return followed;
    });
    follower = AnnouncementsFollower(
      getAccess,
      follow,
      entitled,
      language: () => language,
    );
  });

  tearDown(() async {
    await follower.stop();
    pickedLanguage.value = null;
  });

  Future<void> resume() async {
    binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await pumpEventQueue();
  }

  test("follows the app's language once notifications are allowed", () async {
    follower.start();
    await pumpEventQueue();
    expect(calls, [(language: 'en', entitled: null)]);
  });

  test(
    'never follows, nor asks, while notifications are not allowed',
    () async {
      access = const Ok(false);
      follower.start();
      await pumpEventQueue();
      entitled.value = true;
      pickedLanguage.value = 'en';
      await pumpEventQueue();
      expect(calls, isEmpty);
      verifyNever(() => follow(any()));
    },
  );

  test('follows on the resume after they were allowed', () async {
    access = const Ok(false);
    follower.start();
    await pumpEventQueue();
    access = const Ok(true);
    await resume();
    expect(calls, [(language: 'en', entitled: null)]);
  });

  test("follows again as the entitlement changes, and never twice the same "
      "audience", () async {
    follower.start();
    await pumpEventQueue();
    entitled.value = false;
    await pumpEventQueue();
    entitled.value = true;
    await pumpEventQueue();
    await resume();
    expect(calls, [
      (language: 'en', entitled: null),
      (language: 'en', entitled: false),
      (language: 'en', entitled: true),
    ]);
  });

  test(
    'follows again when a language is picked or the phone changed it',
    () async {
      follower.start();
      await pumpEventQueue();
      language = 'tr';
      pickedLanguage.value = 'tr';
      await pumpEventQueue();
      language = 'de';
      await resume();
      expect(calls, [
        (language: 'en', entitled: null),
        (language: 'tr', entitled: null),
        (language: 'de', entitled: null),
      ]);
    },
  );

  test('a follow without a push token yet is tried again on resume', () async {
    followed = const Ok(false);
    follower.start();
    await pumpEventQueue();
    followed = const Ok(true);
    await resume();
    await resume();
    expect(calls, [
      (language: 'en', entitled: null),
      (language: 'en', entitled: null),
    ]);
  });

  test('a failed follow is tried again on resume', () async {
    followed = const Err(NetworkFailure());
    follower.start();
    await pumpEventQueue();
    followed = const Ok(true);
    await resume();
    expect(calls, hasLength(2));
  });

  test('an unreadable access follows nothing', () async {
    access = const Err(UnknownFailure('logged only'));
    follower.start();
    await pumpEventQueue();
    expect(calls, isEmpty);
  });

  test('stops following changes once stopped', () async {
    follower.start();
    await pumpEventQueue();
    await follower.stop();
    entitled.value = true;
    await resume();
    expect(calls, hasLength(1));
  });
}
