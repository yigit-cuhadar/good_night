import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_app_gate/forge_app_gate.dart';
import 'package:good_night/app/bootstrap.dart';
import 'package:good_night/features/gate/presentation/gate_hold.dart';

class _MockAppGateCubit extends MockCubit<AppGateState>
    implements AppGateCubit {}

void main() {
  group('holdsGate', () {
    test('holds through a night, its alarm and the check-in', () {
      expect(holdsGate(['/sleep']), isTrue);
      expect(holdsGate(['/check-in/2026-12-06']), isTrue);
      expect(holdsGate(['/', '/check-in/2026-12-06']), isTrue);
    });

    test('holds until the router leaves its splash', () {
      expect(holdsGate([]), isTrue);
      expect(holdsGate(['/splash']), isTrue);
    });

    test('lets it show anywhere else', () {
      expect(holdsGate(['/']), isFalse);
      expect(holdsGate(['/report/2026-12-06']), isFalse);
      expect(holdsGate(['/night-setup']), isFalse);
      expect(holdsGate(['/onboarding']), isFalse);
      expect(holdsGate(['/paywall']), isFalse);
    });
  });

  test('GateHold follows the pages as they change', () {
    final navigation = ChangeNotifier();
    var open = ['/splash'];
    final hold = GateHold(navigation, () => open);
    final seen = <bool>[];
    hold.addListener(() => seen.add(hold.value));
    expect(hold.value, isTrue);
    open = ['/sleep'];
    navigation.notifyListeners();
    open = ['/sleep', '/report/2026-12-06'];
    navigation.notifyListeners();
    open = ['/report/2026-12-06'];
    navigation.notifyListeners();
    expect(seen, [false]);
    hold.dispose();
    navigation.dispose();
  });

  test('GateClosed is true while an update is required or maintenance '
      'runs', () async {
    final gate = _MockAppGateCubit();
    whenListen(
      gate,
      Stream.fromIterable(const [
        AppGateState(status: Maintenance('')),
        AppGateState(status: UpdateRecommended(Version([2]))),
        AppGateState(status: UpdateRequired()),
        AppGateState(),
      ]),
      initialState: const AppGateState(),
    );
    final closed = GateClosed(gate);
    final seen = <bool>[closed.value];
    closed.addListener(() => seen.add(closed.value));
    await Future<void>.delayed(Duration.zero);
    expect(seen, [false, true, false, true, false]);
    closed.dispose();
  });

  test("the app's Remote Config defaults hold the gate's, asking nothing", () {
    expect(remoteConfigDefaults, containsPair('maintenance', false));
    for (final key in AppGateModule.remoteConfigDefaults.keys) {
      expect(
        remoteConfigDefaults[key],
        AppGateModule.remoteConfigDefaults[key],
      );
    }
  });
}
