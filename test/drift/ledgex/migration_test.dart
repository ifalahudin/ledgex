// dart format width=80
// ignore_for_file: unused_local_variable, unused_import
import 'package:drift/drift.dart';
import 'package:drift_dev/api/migrations_native.dart';
import 'package:ledgex/core/database/app_database.dart';
import 'package:ledgex/core/domain/settings_enums.dart';
import 'package:flutter_test/flutter_test.dart';

import 'generated/schema.dart';

import 'generated/schema_v1.dart' as v1;
import 'generated/schema_v2.dart' as v2;

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late SchemaVerifier verifier;

  setUpAll(() {
    verifier = SchemaVerifier(GeneratedHelper());
  });

  group('simple database migrations', () {
    // These simple tests verify all possible schema updates with a simple (no
    // data) migration. This is a quick way to ensure that written database
    // migrations properly alter the schema.
    const versions = GeneratedHelper.versions;
    for (final (i, fromVersion) in versions.indexed) {
      group('from $fromVersion', () {
        for (final toVersion in versions.skip(i + 1)) {
          test('to $toVersion', () async {
            final schema = await verifier.schemaAt(fromVersion);
            final db = AppDatabase(schema.newConnection());
            await verifier.migrateAndValidate(db, toVersion);
            await db.close();
          });
        }
      });
    }
  });

  test('v1 -> latest keeps existing data and adds working tables', () async {
    final schema = await verifier.schemaAt(1);
    // Data v1 ditulis langsung lewat SQL (tanggal = unix detik).
    schema.rawDatabase.execute('''
      INSERT INTO accounts (id, created_at, updated_at, name, type, initial_balance)
        VALUES ('acc', 1, 1, 'Tunai', 'cash', 50000);
      INSERT INTO categories (id, created_at, updated_at, name, type, icon, sort_order, is_default)
        VALUES ('food', 1, 1, 'Makan', 'expense', 'restaurant', 0, 1);
      INSERT INTO transactions (id, created_at, updated_at, type, amount, date, account_id, category_id)
        VALUES ('tx', 1, 1, 'expense', 12000, 1796083200, 'acc', 'food');
    ''');

    final db = AppDatabase(schema.newConnection());
    await verifier.migrateAndValidate(db, db.schemaVersion);

    final account = await db.select(db.accounts).getSingle();
    expect((account.name, account.initialBalance), ('Tunai', 50000));
    final tx = await db.select(db.transactions).getSingle();
    expect((tx.amount, tx.categoryId), (12000, 'food'));

    // Tabel baru bisa dipakai; budget aktif ganda untuk periode yang sama
    // ditolak unique index.
    await db
        .into(db.budgets)
        .insert(
          BudgetsCompanion.insert(year: 2026, month: 12, amount: 1000000),
        );
    await expectLater(
      db
          .into(db.budgets)
          .insert(BudgetsCompanion.insert(year: 2026, month: 12, amount: 5)),
      throwsA(anything),
    );

    // Tabel pengaturan (v3) kosong; repository memakai nilai default.
    expect(await db.select(db.appSettings).get(), isEmpty);
    await db.close();
  });

  test(
    'v3 -> v4 keeps the saved theme; language & intro get defaults',
    () async {
      final schema = await verifier.schemaAt(3);
      schema.rawDatabase.execute('''
      INSERT INTO app_settings (id, created_at, updated_at, theme_preference)
        VALUES ('s', 1, 1, 'dark');
    ''');

      final db = AppDatabase(schema.newConnection());
      await verifier.migrateAndValidate(db, 4);

      final row = await db.select(db.appSettings).getSingle();
      expect(row.themePreference, ThemePreference.dark);
      expect(row.language, AppLanguage.id);
      expect(row.onboardingCompleted, isFalse);
      await db.close();
    },
  );
}
