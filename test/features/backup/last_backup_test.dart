import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/core/l10n/l10n.dart';
import 'package:good_night/features/backup/presentation/last_backup_cubit.dart';

void main() {
  final now = DateTime.utc(2026, 12, 9, 12);
  String text(Duration? ago) => LastBackupState(
    now: now,
    at: ago == null ? null : now.subtract(ago),
  ).text(currentLocalizations());

  test('the backup line counts from now', () {
    expect(text(null), 'Not backed up yet');
    expect(text(const Duration(seconds: 40)), 'Backed up · just now');
    expect(text(const Duration(minutes: 2)), 'Backed up · 2 min ago');
    expect(text(const Duration(hours: 5)), 'Backed up · 5 h ago');
    expect(text(const Duration(hours: 30)), 'Backed up · yesterday');
    expect(text(const Duration(days: 4)), 'Backed up · 4 days ago');
  });
}
