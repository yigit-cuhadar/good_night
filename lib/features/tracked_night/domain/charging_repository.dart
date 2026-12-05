/// Whether the phone is on its charger.
abstract interface class ChargingRepository {
  /// The current state first, then every change.
  Stream<bool> watch();
}
