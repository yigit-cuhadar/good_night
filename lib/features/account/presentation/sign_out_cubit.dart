import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_auth/forge_auth.dart';

import '../../analytics/domain/analytics.dart';

/// Settings' and the Account sheet's Sign out; true from the tap until the
/// next guest is there, as a second sign-out meanwhile could end that
/// guest's session. One for the app: Settings can be left and opened again
/// before then. Also true while nobody is signed in for another reason
/// ("Sign out instead" on the email page). Failed, it can be tried again.
class SignOutCubit extends Cubit<bool> {
  SignOutCubit(
    this._signOut,
    this._currentUser,
    WatchAuthUser watchAuthUser,
    this._analytics,
  ) : super(false) {
    _users = watchAuthUser().listen((user) {
      if (user == null) {
        _leaving = null;
        emit(true);
      } else if (user.id != _leaving) {
        emit(false);
      }
    });
  }

  final SignOut _signOut;
  final GetCurrentUser _currentUser;
  final Analytics _analytics;
  late final StreamSubscription<AuthUser?> _users;

  /// The account signing out, until it is gone.
  String? _leaving;

  Future<void> signOut() async {
    if (state) return;
    _leaving = _currentUser()?.id;
    emit(true);
    // Logged before, under the account signing out.
    unawaited(_analytics.signOut());
    final result = await _signOut();
    if (!result.isOk && !isClosed) emit(false);
  }

  @override
  Future<void> close() async {
    await _users.cancel();
    return super.close();
  }
}
