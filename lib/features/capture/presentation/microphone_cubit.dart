import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';

import '../../analytics/domain/analytics.dart';
import '../domain/capture_usecases.dart';

/// Whether Settings shows the microphone's banner: asked for and refused.
/// Unknown (a failed read) shows none.
class MicrophoneCubit extends Cubit<bool> {
  MicrophoneCubit(this._refused, this._allow) : super(false);

  final MicrophoneRefused _refused;
  final AllowMicrophone _allow;

  Future<void> check() async {
    final refused = await _refused();
    if (!isClosed) emit(refused.valueOrNull ?? false);
  }

  /// Asks again, or opens the system settings; their answer is read when
  /// the app comes back.
  Future<void> allow() async {
    if ((await _allow(PermissionWhere.settings)).failureOrNull
        case final failure?) {
      Log.e('capture', 'Could not ask for the microphone: ${failure.message}');
    }
    await check();
  }
}
