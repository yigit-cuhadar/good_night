import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/foundation.dart';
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
    final gate = EntitlementGate(cubit, ValueNotifier(true));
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
    final gate = EntitlementGate(cubit, ValueNotifier(true));
    expect(gate.value, isFalse);
    gate.dispose();
  });

  test("unknown while the store's user is not the signed-in one", () {
    final cubit = _MockEntitlementCubit();
    whenListen(
      cubit,
      const Stream<EntitlementState>.empty(),
      initialState: const EntitlementInactive(),
    );
    final identified = ValueNotifier(false);
    final gate = EntitlementGate(cubit, identified);
    expect(gate.value, isNull);
    identified.value = true;
    expect(gate.value, isFalse);
    identified.value = false;
    expect(gate.value, isNull);
    gate.dispose();
  });
}
