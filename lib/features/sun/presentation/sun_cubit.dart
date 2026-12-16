import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_sun/sun.dart';

import '../../analytics/domain/analytics.dart';
import '../domain/sky.dart';
import '../domain/sun_usecases.dart';

class SunState extends Equatable {
  const SunState({this.sky = const Sky()});

  /// Without a place or an access until the place is first looked for,
  /// and while it cannot be.
  final Sky sky;

  /// The sun on [date]'s local day; null without a place.
  SunDay? on(DateTime date) => sky.on(date);

  /// The moon at [instant].
  MoonPhase moonAt(DateTime instant) => sky.moonAt(instant);

  /// Whether the place is looked for already.
  bool get located => sky.access != null || sky.place != null;

  bool get estimated => sky.place?.estimated ?? false;

  /// Location is known not to be allowed, so Settings asks again.
  bool get asks => sky.access != null && sky.access != LocationAccess.allowed;

  @override
  List<Object?> get props => [sky];
}

/// The sun and the moon for the whole app: the place is looked for when the app opens
/// and each time it comes back ([refresh]); [allow] asks for location
/// again. A refresh asked for while one runs runs once after it.
class SunCubit extends Cubit<SunState> {
  SunCubit(this._locate, this._allow) : super(const SunState());

  final LocateSky _locate;
  final AllowLocation _allow;
  Future<void>? _running;
  bool _again = false;

  Future<void> refresh() async {
    if (_running case final running?) {
      _again = true;
      return running;
    }
    _running = _locateUntilSettled();
    await _running;
    _running = null;
  }

  Future<void> _locateUntilSettled() async {
    do {
      _again = false;
      final sky = await _locate();
      if (isClosed) return;
      switch (sky) {
        case Ok(:final value):
          emit(SunState(sky: value));
        case Err(:final failure):
          Log.e('sun', 'No place for the sun: ${failure.message}');
      }
    } while (_again);
  }

  /// The system's prompt, or its settings; a prompt answered here is
  /// read at once, settings when the app comes back.
  Future<void> allow() async {
    if ((await _allow(PermissionWhere.settings)).failureOrNull
        case final failure?) {
      Log.e('sun', 'Could not ask for location: ${failure.message}');
    }
    await refresh();
  }
}
