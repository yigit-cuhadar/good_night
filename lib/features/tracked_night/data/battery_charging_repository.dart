import 'package:battery_plus/battery_plus.dart';

import '../domain/charging_repository.dart';

class BatteryChargingRepository implements ChargingRepository {
  const BatteryChargingRepository(this._battery);

  final Battery _battery;

  static bool _plugged(BatteryState state) => switch (state) {
    BatteryState.charging ||
    BatteryState.full ||
    BatteryState.connectedNotCharging => true,
    BatteryState.discharging || BatteryState.unknown => false,
  };

  @override
  Stream<bool> watch() async* {
    yield _plugged(await _battery.batteryState);
    yield* _battery.onBatteryStateChanged.map(_plugged);
  }
}
