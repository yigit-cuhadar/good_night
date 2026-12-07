import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../domain/sound_event.dart';
import '../domain/sound_usecases.dart';

/// The events of the night of [day] as they change, for the report's
/// Sounds card; null until first read, none when they cannot be read.
class SoundsCardCubit extends Cubit<List<SoundEvent>?> {
  SoundsCardCubit(this.day, this._watchSounds) : super(null);

  final DateTime day;
  final WatchNightSounds _watchSounds;
  StreamSubscription<List<SoundEvent>>? _subscription;

  void start() {
    _subscription = _watchSounds(day).listen(
      emit,
      onError: (Object _) {
        if (state == null) emit(const []);
      },
    );
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
