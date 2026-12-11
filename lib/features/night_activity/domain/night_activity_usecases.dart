import 'package:forge_core/forge_core.dart';

import 'night_lock_screen.dart';

class ShowNightOnLockScreen implements UseCase<void, NightActivity> {
  const ShowNightOnLockScreen(this._lockScreen);
  final NightLockScreen _lockScreen;

  @override
  Future<Result<void>> call(NightActivity params) => _lockScreen.show(params);
}

class ClearNightLockScreen implements UseCase<void, NoParams> {
  const ClearNightLockScreen(this._lockScreen);
  final NightLockScreen _lockScreen;

  @override
  Future<Result<void>> call([NoParams params = const NoParams()]) =>
      _lockScreen.clear();
}

/// Snooze and Stop pressed on the lock screen; for one listener.
class WatchNightLockScreenPresses {
  const WatchNightLockScreenPresses(this._lockScreen);
  final NightLockScreen _lockScreen;

  Stream<NightActivityPress> call() => _lockScreen.presses();
}
