import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/domain/finance_enums.dart';
import '../domain/csv_import.dart';
import '../domain/transaction_csv.dart';

/// Memasukkan baris CSV backup ke database (import/restore).
///
/// Aturan:
/// - Transaksi yang `id`-nya sudah ada (termasuk yang pernah dihapus) atau
///   muncul dua kali di file **dilewati**, jadi import file yang sama
///   berkali-kali aman.
/// - Akun dicocokkan lewat nama (tidak peka huruf besar/kecil) dengan akun
///   aktif. Jika tidak ada, dibuat akun baru jenis "Lainnya" dengan saldo
///   awal Rp0 (saldo awal tidak ada di CSV).
/// - Kategori dicocokkan lewat nama + jenis dengan kategori aktif. Jika
///   tidak ada, dibuat kategori baru di urutan paling bawah.
/// - Semua penulisan dalam **satu database transaction**: gagal satu,
///   batal semua.
class CsvImportService {
  CsvImportService(this._db);

  final AppDatabase _db;

  /// Ikon untuk kategori yang dibuat saat import.
  static const newCategoryIcon = 'more_horiz';

  /// Menghitung apa yang akan terjadi tanpa menulis apa pun.
  Future<ImportPreview> preview(List<TransactionCsvRow> rows) async =>
      (await _plan(rows)).preview;

  /// Menjalankan import. Mengembalikan ringkasan yang benar-benar terjadi.
  Future<ImportPreview> apply(List<TransactionCsvRow> rows) {
    return _db.transaction(() async {
      final plan = await _plan(rows);
      final accounts = {...plan.accounts};
      final categories = {...plan.categories};

      for (final name in plan.preview.newAccounts) {
        final row = await _db
            .into(_db.accounts)
            .insertReturning(
              AccountsCompanion.insert(name: name, type: AccountType.other),
            );
        accounts[_key(name)] = row.id;
      }

      for (final category in plan.preview.newCategories) {
        final row = await _db
            .into(_db.categories)
            .insertReturning(
              CategoriesCompanion.insert(
                name: category.name,
                type: category.type,
                icon: newCategoryIcon,
                sortOrder: Value(await _nextSortOrder(category.type)),
              ),
            );
        categories[(category.type, _key(category.name))] = row.id;
      }

      // Urutan file (terlama dulu) dipertahankan, jadi rowid ikut urut.
      for (final r in plan.toInsert) {
        final toAccount = r.toAccountName;
        final category = r.categoryName;
        await _db
            .into(_db.transactions)
            .insert(
              TransactionsCompanion.insert(
                id: Value(r.id),
                type: r.type,
                amount: r.amount,
                date: r.date,
                accountId: accounts[_key(r.accountName)]!,
                toAccountId: Value(
                  toAccount == null ? null : accounts[_key(toAccount)],
                ),
                categoryId: Value(
                  category == null
                      ? null
                      : categories[(_categoryType(r.type), _key(category))],
                ),
                note: Value(r.note),
              ),
            );
      }
      return plan.preview;
    });
  }

  Future<_ImportPlan> _plan(List<TransactionCsvRow> rows) async {
    final existingIds =
        await (_db.selectOnly(_db.transactions)
              ..addColumns([_db.transactions.id]))
            .map((r) => r.read(_db.transactions.id)!)
            .get();
    final known = existingIds.toSet();

    final accounts = {
      for (final a in await (_db.select(
        _db.accounts,
      )..where((a) => a.deletedAt.isNull())).get())
        _key(a.name): a.id,
    };
    final categories = {
      for (final c in await (_db.select(
        _db.categories,
      )..where((c) => c.deletedAt.isNull())).get())
        (c.type, _key(c.name)): c.id,
    };

    final toInsert = <TransactionCsvRow>[];
    final newAccounts = <String, String>{}; // key -> nama tampil
    final newCategories = <(CategoryType, String), NewCategory>{};
    var duplicates = 0;

    void needAccount(String raw) {
      final name = _clean(raw);
      final key = _key(name);
      if (!accounts.containsKey(key)) newAccounts.putIfAbsent(key, () => name);
    }

    for (final r in rows) {
      if (!known.add(r.id)) {
        duplicates++;
        continue;
      }
      toInsert.add(r);
      needAccount(r.accountName);
      if (r.toAccountName case final to?) needAccount(to);
      if (r.categoryName case final raw?) {
        final name = _clean(raw);
        final id = (_categoryType(r.type), _key(name));
        if (!categories.containsKey(id)) {
          newCategories.putIfAbsent(id, () => (name: name, type: id.$1));
        }
      }
    }

    return _ImportPlan(
      preview: ImportPreview(
        total: rows.length,
        newCount: toInsert.length,
        duplicateCount: duplicates,
        newAccounts: newAccounts.values.toList(),
        newCategories: newCategories.values.toList(),
      ),
      toInsert: toInsert,
      accounts: accounts,
      categories: categories,
    );
  }

  Future<int> _nextSortOrder(CategoryType type) async {
    final maxOrder = _db.categories.sortOrder.max();
    final last =
        await (_db.selectOnly(_db.categories)
              ..addColumns([maxOrder])
              ..where(
                _db.categories.deletedAt.isNull() &
                    _db.categories.type.equalsValue(type),
              ))
            .map((row) => row.read(maxOrder))
            .getSingle();
    return (last ?? -1) + 1;
  }

  static CategoryType _categoryType(TransactionType type) => switch (type) {
    TransactionType.income => CategoryType.income,
    // Transfer tidak punya kategori; tidak pernah sampai sini.
    TransactionType.expense || TransactionType.transfer => CategoryType.expense,
  };

  /// Sama dengan normalisasi nama di repository akun & kategori.
  static String _clean(String raw) =>
      raw.trim().replaceAll(RegExp(r'\s+'), ' ');

  static String _key(String raw) => _clean(raw).toLowerCase();
}

class _ImportPlan {
  const _ImportPlan({
    required this.preview,
    required this.toInsert,
    required this.accounts,
    required this.categories,
  });

  final ImportPreview preview;
  final List<TransactionCsvRow> toInsert;

  /// Nama akun (key) -> id, hanya akun aktif yang sudah ada.
  final Map<String, String> accounts;

  /// (jenis, nama key) -> id, hanya kategori aktif yang sudah ada.
  final Map<(CategoryType, String), String> categories;
}
