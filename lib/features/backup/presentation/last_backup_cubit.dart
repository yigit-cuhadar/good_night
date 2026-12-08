import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';

import '../domain/backup_usecases.dart';

class LastBackupState extends Equatable {
  const LastBackupState({required this.now, this.at});

  /// When the last backup ended; null before the first.
  final DateTime? at;

  /// The time [text] counts from, moved on every minute.
  final DateTime now;

  /// "Backed up · 2 min ago", or "Not backed up yet".
  String get text {
    final at = this.at;
    if (at == null) return 'Not backed up yet';
    final ago = now.difference(at);
    final when = switch (ago) {
      _ when ago.inMinutes < 1 => 'just now',
      _ when ago.inHours < 1 => '${ago.inMinutes} min ago',
      _ when ago.inDays < 1 => '${ago.inHours} h ago',
      _ when ago.inDays < 2 => 'yesterday',
      _ => '${ago.inDays} days ago',
    };
    return 'Backed up · $when';
  }

  @override
  List<Object?> get props => [at, now];
}

/// The signed-in Account card's backup line (GoodNight Studio › Account).
class LastBackupCubit extends Cubit<LastBackupState> {
  LastBackupCubit(
    WatchLastBackup watch, {
    DateTime Function() now = DateTime.now,
  }) : _now = now,
       super(LastBackupState(now: now())) {
    _subscription = watch().listen(
      (at) => emit(LastBackupState(at: at, now: _now())),
    );
    _ticker = Timer.periodic(
      const Duration(minutes: 1),
      (_) => emit(LastBackupState(at: state.at, now: _now())),
    );
  }

  final DateTime Function() _now;
  late final StreamSubscription<DateTime?> _subscription;
  late final Timer _ticker;

  @override
  Future<void> close() async {
    _ticker.cancel();
    await _subscription.cancel();
    return super.close();
  }
}
