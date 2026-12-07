import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_sun/sun.dart';

import '../domain/sky.dart';
import '../domain/sun_usecases.dart';

class SunState extends Equatable {
  const SunState({this.sky = const Sky()});

  /// Without a place until it is found, and when it cannot be.
  final Sky sky;

  /// The sun on [date]'s local day; null without a place.
  SunDay? on(DateTime date) => sky.on(date);

  /// The moon at [instant].
  MoonPhase moonAt(DateTime instant) => sky.moonAt(instant);

  @override
  List<Object?> get props => [sky];
}

/// The sun and the moon for the whole app; the place is looked for when
/// the app opens ([refresh]).
class SunCubit extends Cubit<SunState> {
  SunCubit(this._locate) : super(const SunState());

  final LocateSky _locate;

  Future<void> refresh() async {
    final sky = await _locate();
    if (isClosed) return;
    switch (sky) {
      case Ok(:final value):
        emit(SunState(sky: value));
      case Err(:final failure):
        Log.e('sun', 'No place for the sun: ${failure.message}');
    }
  }
}
