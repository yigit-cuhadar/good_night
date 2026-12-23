import 'package:drift/drift.dart';

/// What this device and the cloud backup last agreed on, for one user:
/// the user's uid (kind `owner`), and each night (`night`, by its day),
/// synced setting (`setting`, by its group) and named mix (`mix`, by its
/// id) as it was last sent or received; and who made each deletion
/// (`deletedBy`, by its day) when the user changed. Device only.
@DataClassName('CloudCopyRow')
class CloudCopies extends Table {
  TextColumn get kind => text()();
  TextColumn get key => text()();
  TextColumn get copy => text()();

  @override
  Set<Column<Object>> get primaryKey => {kind, key};
}
