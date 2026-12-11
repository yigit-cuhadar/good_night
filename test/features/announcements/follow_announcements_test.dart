import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_messaging/forge_messaging.dart';
import 'package:good_night/features/announcements/domain/announcements.dart';
import 'package:mocktail/mocktail.dart';

class _MockTopics extends Mock implements TopicRepository {}

void main() {
  late _MockTopics topics;

  setUp(() {
    topics = _MockTopics();
    when(() => topics.follow(any(), segment: any(named: 'segment')))
        .thenAnswer((_) async => const Ok(true));
  });

  test("the language's topic, and the segment of the entitlement once "
      'known', () async {
    final follow = FollowAnnouncements(topics);
    await follow((language: 'en', entitled: null));
    await follow((language: 'en', entitled: false));
    await follow((language: 'tr', entitled: true));
    verifyInOrder([
      () => topics.follow('en'),
      () => topics.follow('en', segment: 'free'),
      () => topics.follow('tr', segment: 'premium'),
    ]);
  });

  test('passes on whether anything was followed', () async {
    when(() => topics.follow(any(), segment: any(named: 'segment')))
        .thenAnswer((_) async => const Ok(false));
    expect(
      await FollowAnnouncements(topics)((language: 'en', entitled: null)),
      const Ok(false),
    );
  });
}
