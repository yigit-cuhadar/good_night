import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift_dev/api/migrations_native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/core/database/app_database.dart';

import 'generated/schema.dart';

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  // Fails when a table changes without a new schema version and its step.
  test('the tables are those of the released schema', () async {
    final verifier = SchemaVerifier(GeneratedHelper());
    final schema = await verifier.schemaAt(14);
    final db = AppDatabase(schema.newConnection());
    await verifier.migrateAndValidate(db, 14);
    await db.close();
  });
}
