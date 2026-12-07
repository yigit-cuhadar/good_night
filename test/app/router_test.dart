import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/app/router.dart';

void main() {
  group('launchLocation', () {
    test('opens Morning check-in for the night to check in on', () async {
      expect(
        await launchLocation(Future.value(DateTime.utc(2026, 12, 6))),
        '/check-in/2026-12-06',
      );
    });

    test('opens home when there is none', () async {
      expect(await launchLocation(Future.value()), Routes.home);
    });
  });
}
