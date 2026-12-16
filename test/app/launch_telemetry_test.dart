import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_firebase/forge_firebase.dart';
import 'package:good_night/app/launch_telemetry.dart';
import 'package:mocktail/mocktail.dart';

class _MockTelemetry extends Mock implements FirebaseTelemetry {}

void main() {
  late _MockTelemetry telemetry;

  setUp(() {
    telemetry = _MockTelemetry();
    when(() => telemetry.restore(any())).thenAnswer((_) async {});
    when(() => telemetry.follow(any())).thenAnswer((_) async => const Ok(null));
  });

  test('restores no answer saved here, then follows the user kept from the '
      'last run, so launch events wait for their stored answer', () async {
    await startTelemetry(telemetry, 'u1');

    verifyInOrder([
      () => telemetry.restore(null),
      () => telemetry.follow('u1'),
    ]);
  });

  test('with nobody signed in, follows nobody', () async {
    await startTelemetry(telemetry, null);

    verifyInOrder([
      () => telemetry.restore(null),
      () => telemetry.follow(null),
    ]);
  });
}
