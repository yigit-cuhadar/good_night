import 'package:drift/drift.dart';

/// The user's named mixes (`NamedMixRepository`): `layers` as
/// `[{"frequency", "id", "volume"}]` JSON. Backed up as
/// `users/{uid}/mixes/{id}`.
@DataClassName('NamedMixRow')
class NamedMixes extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get theme => text()();
  TextColumn get layers => text()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
