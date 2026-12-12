import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import '../domain/finance_enums.dart';
import '../domain/settings_enums.dart';
import 'app_database.steps.dart';
import 'seed_data.dart';
import 'tables.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [Accounts, Categories, Transactions, Budgets, AppSettings],
)
class AppDatabase extends _$AppDatabase {
  /// [executor] diisi saat test (misal `NativeDatabase.memory()`).
  AppDatabase([QueryExecutor? executor])
    : super(executor ?? driftDatabase(name: 'ledgex'));

  /// Naikkan setiap ada perubahan skema, jalankan
  /// `dart run drift_dev make-migrations`, lalu tambahkan langkahnya di
  /// [MigrationStrategy.onUpgrade].
  ///
  /// - v1: akun, kategori, transaksi.
  /// - v2: tabel `budgets`.
  /// - v3: tabel `app_settings` (tema).
  /// - v4: kolom `language` & `onboarding_completed` di `app_settings`.
  @override
  int get schemaVersion => 4;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
      await batch((b) {
        b.insertAll(categories, SeedData.categories);
        b.insert(accounts, SeedData.cashAccount);
      });
    },
    onUpgrade: stepByStep(
      from1To2: (m, schema) async {
        await m.createTable(schema.budgets);
        await m.createIndex(schema.idxBudgetsActivePeriod);
      },
      from2To3: (m, schema) async {
        await m.createTable(schema.appSettings);
      },
      from3To4: (m, schema) async {
        await m.addColumn(schema.appSettings, schema.appSettings.language);
        await m.addColumn(
          schema.appSettings,
          schema.appSettings.onboardingCompleted,
        );
      },
    ),
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );
}
