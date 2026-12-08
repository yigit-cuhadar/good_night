import 'package:forge_core/forge_core.dart';

/// Whether the phone was cleared after its account was deleted and the
/// user has not started again yet (Studio › AD4 A).
abstract interface class AccountDeletedRepository {
  /// Now, then on every change; unreadable is false.
  Stream<bool> watch();

  /// Forgets it: the app starts again at Welcome.
  Future<Result<void>> dismiss();
}

class WatchAccountDeleted {
  const WatchAccountDeleted(this._repository);
  final AccountDeletedRepository _repository;

  Stream<bool> call() => _repository.watch();
}

class StartAgain implements UseCase<void, NoParams> {
  const StartAgain(this._repository);
  final AccountDeletedRepository _repository;

  @override
  Future<Result<void>> call([NoParams params = const NoParams()]) =>
      _repository.dismiss();
}
