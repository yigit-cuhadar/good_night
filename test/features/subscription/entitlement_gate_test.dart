import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_purchases/forge_purchases.dart';
import 'package:good_night/features/subscription/presentation/entitlement_gate.dart';

class _MockEntitlementCubit extends MockCubit<EntitlementState>
    implements EntitlementCubit {}

void main() {
  test('follows the entitlement: unknown, inactive, active', () async {
    final cubit = _MockEntitlementCubit();
    whenListen(
      cubit,
      Stream.fromIterable(const [
        EntitlementInactive(),
        EntitlementActive(Entitlement(isActive: true)),
        EntitlementUnknown(),
      ]),
      initialState: const EntitlementUnknown(),
    );
    final gate = EntitlementGate(cubit);
    final seen = <bool?>[gate.value];
    gate.addListener(() => seen.add(gate.value));
    await pumpEventQueue();

    expect(seen, [null, false, true, null]);
    gate.dispose();
  });

  test('starts from the state it finds', () {
    final cubit = _MockEntitlementCubit();
    whenListen(
      cubit,
      const Stream<EntitlementState>.empty(),
      initialState: const EntitlementInactive(),
    );
    final gate = EntitlementGate(cubit);
    expect(gate.value, isFalse);
    gate.dispose();
  });
}
