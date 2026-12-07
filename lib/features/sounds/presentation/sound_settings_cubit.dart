import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';

import '../domain/sound_event.dart';
import '../domain/sound_usecases.dart';

class SoundSettingsState extends Equatable {
  const SoundSettingsState({
    this.settings,
    this.failure,
    this.unreadable = false,
  });

  /// Null until loaded.
  final SoundSettings? settings;

  /// The last load or save that failed; a new one replaces it.
  final Failure? failure;

  /// The saved settings could not be read: [settings] are the defaults.
  final bool unreadable;

  @override
  List<Object?> get props => [settings, failure, unreadable];
}

/// Settings › Night sounds: Save clips, saved at once and taken back when
/// saving fails. Settings that cannot be read show the defaults.
class SoundSettingsCubit extends Cubit<SoundSettingsState> {
  SoundSettingsCubit(this._get, this._save) : super(const SoundSettingsState());

  final GetSoundSettings _get;
  final SaveSoundSettings _save;

  Future<void> load() async {
    final result = await _get();
    if (isClosed) return;
    emit(
      SoundSettingsState(
        settings: result.valueOrNull ?? const SoundSettings(),
        failure: result.failureOrNull,
        unreadable: !result.isOk,
      ),
    );
  }

  /// Turning clips off keeps the clips already saved.
  Future<void> setSaveClips(bool on) async {
    final before = state.settings;
    if (before == null || before.saveClips == on) return;
    final after = SoundSettings(saveClips: on);
    emit(SoundSettingsState(settings: after, failure: state.failure));
    final result = await _save(after);
    if (isClosed) return;
    if (result case Err(:final failure)) {
      emit(SoundSettingsState(settings: before, failure: failure));
    }
  }
}
