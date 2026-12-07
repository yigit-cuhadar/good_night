import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_auth/forge_auth.dart';
import 'package:forge_core/forge_core.dart';

enum ProviderSignInStatus {
  idle,
  busy,

  /// The provider's account exists already: ask before signing in to it
  /// in place of the guest ([ProviderSignInCubit.confirmReplace]).
  confirmReplace,
  failure,

  /// Linked, or signed in to the existing account; the flow moves on.
  signedIn,
}

class ProviderSignInState extends Equatable {
  const ProviderSignInState({
    this.status = ProviderSignInStatus.idle,
    this.failure,
  });

  final ProviderSignInStatus status;
  final Failure? failure;

  bool get busy => status == ProviderSignInStatus.busy;

  @override
  List<Object?> get props => [status, failure];
}

/// Onboarding's own provider button over forge_auth: links the guest to
/// the provider, so the uid and its data stay; when that account exists,
/// signs in to it instead once the user confirms. Closing the provider's
/// sheet changes nothing.
class ProviderSignInCubit extends Cubit<ProviderSignInState> {
  ProviderSignInCubit(this._signIn) : super(const ProviderSignInState());

  final SignInWithProvider _signIn;
  SocialProvider? _provider;

  /// The provider signed in with last.
  SocialProvider? get provider => _provider;
  bool _replaceGuest = false;

  Future<void> signInWith(SocialProvider provider) {
    _provider = provider;
    return _run(replaceGuest: false);
  }

  Future<void> confirmReplace() async {
    if (state.status != ProviderSignInStatus.confirmReplace) return;
    await _run(replaceGuest: true);
  }

  void cancelReplace() {
    if (state.status == ProviderSignInStatus.confirmReplace) {
      emit(const ProviderSignInState());
    }
  }

  /// Runs the sign-in that failed again.
  Future<void> retry() async {
    if (state.status != ProviderSignInStatus.failure) return;
    await _run(replaceGuest: _replaceGuest);
  }

  Future<void> _run({required bool replaceGuest}) async {
    final provider = _provider;
    if (provider == null || state.busy) return;
    _replaceGuest = replaceGuest;
    emit(const ProviderSignInState(status: ProviderSignInStatus.busy));
    final result = await _signIn((
      provider: provider,
      replaceGuest: replaceGuest,
    ));
    if (isClosed) return;
    emit(switch (result.failureOrNull) {
      null => const ProviderSignInState(status: ProviderSignInStatus.signedIn),
      AuthFailure(code: accountExistsCode) when !replaceGuest =>
        const ProviderSignInState(status: ProviderSignInStatus.confirmReplace),
      AuthFailure(code: cancelledCode) => const ProviderSignInState(),
      final failure => ProviderSignInState(
        status: ProviderSignInStatus.failure,
        failure: failure,
      ),
    });
  }
}
