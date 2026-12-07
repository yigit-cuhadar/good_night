import 'package:forge_core/forge_core.dart';
import 'package:forge_sun/forge_sun.dart';

import '../domain/sun_repository.dart';

/// forge_sun's [Locator].
class DeviceSunRepository implements SunRepository {
  const DeviceSunRepository(this._locator);

  final Locator _locator;

  @override
  Future<Result<Place?>> timeZonePlace() => guard(_locator.timeZonePlace);
}
