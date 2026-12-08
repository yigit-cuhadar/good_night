import 'package:drift/drift.dart';

/// What this device and the cloud backup last agreed on, for one user:
/// the user's uid (kind `owner`), and each night (`night`, by its day) and
/// synced setting (`setting`, by its group) as it was last sent or
/// received. Device only.
@DataClassName('CloudCopyRow')
class CloudCopies extends Table {
  TextColumn get kind => text()();
  TextColumn get key => text()();
  TextColumn get copy => text()();

  @override
  Set<Column<Object>> get primaryKey => {kind, key};
}
