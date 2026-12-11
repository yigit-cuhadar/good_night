import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';

import '../../../core/l10n/l10n.dart';
import '../domain/backup_usecases.dart';

class LastBackupState extends Equatable {
  const LastBackupState({required this.now, this.at});

  /// When the last backup ended; null before the first.
  final DateTime? at;

  /// The time [text] counts from, moved on every minute.
  final DateTime now;

  /// "Backed up · 2 min ago", or "Not backed up yet", in [l10n]'s words.
  String text(AppLocalizations l10n) {
    final at = this.at;
    if (at == null) return l10n.backupNotYet;
    final ago = now.difference(at);
    return switch (ago) {
      _ when ago.inMinutes < 1 => l10n.backupJustNow,
      _ when ago.inHours < 1 => l10n.backupMinutesAgo(ago.inMinutes),
      _ when ago.inDays < 1 => l10n.backupHoursAgo(ago.inHours),
      _ when ago.inDays < 2 => l10n.backupYesterday,
      _ => l10n.backupDaysAgo(ago.inDays),
    };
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
