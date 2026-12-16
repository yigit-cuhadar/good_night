import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_sun/sun.dart';

import '../../analytics/domain/analytics.dart';
import '../../sun/domain/sky.dart';
import '../../sun/domain/sun_usecases.dart';

/// How the location ask was answered.
enum LocationAnswer { allowed, refused }

class LocationStepState extends Equatable {
  const LocationStepState({
    this.sky,
    this.asking = false,
    this.answer,
    this.city,
  });

  /// Null while the place is first looked for.
  final Sky? sky;

  /// The system's prompt, or its settings, are open.
  final bool asking;

  /// Null until the ask is answered.
  final LocationAnswer? answer;

  /// The city the time zone's estimate comes from, once refused; null for
  /// a zone without one.
  final String? city;

  LocationStepState copyWith({
    Sky? sky,
    bool? asking,
    LocationAnswer? answer,
    String? city,
  }) => LocationStepState(
    sky: sky ?? this.sky,
    asking: asking ?? this.asking,
    answer: answer ?? this.answer,
    city: city ?? this.city,
  );

  @override
  List<Object?> get props => [sky, asking, answer, city];
}

/// Onboarding's location ask (Studio › G1 A, G3 B): the place for the
/// sky, the time zone's estimate until location is allowed; asking goes
/// as Settings › Sun and sky does ([AllowLocation], then [LocateSky]).
class LocationStepCubit extends Cubit<LocationStepState> {
  LocationStepCubit(this._locate, this._allow, this._access, this._city)
    : super(const LocationStepState());

  final LocateSky _locate;
  final AllowLocation _allow;
  final GetLocationAccess _access;
  final TimeZoneCity _city;

  /// The sky before the ask; already refused, or location services off,
  /// the step opens on the refusal, as Allow location would only open the
  /// settings.
  Future<void> load() async {
    final sky = await _sky();
    if (sky == null || isClosed) return;
    if (sky.access case LocationAccess.refused || LocationAccess.off
        when !state.asking && state.answer == null) {
      return _refused(sky);
    }
    emit(state.copyWith(sky: sky));
  }

  /// Asks for location; refused, the time zone's city is named. Allowed,
  /// the step is answered at once: the fix can take many seconds, and the
  /// app's sky finds it on its own.
  Future<void> allow() async {
    if (state.asking || state.answer != null) return;
    emit(state.copyWith(asking: true));
    if ((await _allow(PermissionWhere.onboarding)).failureOrNull
        case final failure?) {
      Log.e('onboarding', 'Could not ask for location: ${failure.message}');
    }
    final access = await _access();
    if (access case Err(:final failure)) {
      Log.e('onboarding', 'Location access not read: ${failure.message}');
    }
    if (isClosed) return;
    if (access.valueOrNull == LocationAccess.allowed) {
      emit(state.copyWith(asking: false, answer: LocationAnswer.allowed));
      return;
    }
    await _refused(state.sky);
  }

  /// Refused: the time zone's city is named.
  Future<void> _refused(Sky? sky) async {
    final city = await _city();
    if (city case Err(:final failure)) {
      Log.e('onboarding', 'Time zone not read: ${failure.message}');
    }
    if (isClosed) return;
    emit(
      LocationStepState(
        sky: sky,
        answer: LocationAnswer.refused,
        city: city.valueOrNull,
      ),
    );
  }

  Future<Sky?> _sky() async {
    final sky = await _locate();
    if (sky case Err(:final failure)) {
      Log.e('onboarding', 'No place for the sky: ${failure.message}');
    }
    return sky.valueOrNull;
  }
}
