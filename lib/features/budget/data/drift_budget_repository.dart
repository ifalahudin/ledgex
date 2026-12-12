import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/domain/finance_enums.dart';
import '../../../core/utils/month_range.dart';
import '../domain/budget.dart';
import '../domain/budget_exceptions.dart';
import '../domain/budget_repository.dart';

class DriftBudgetRepository implements BudgetRepository {
  DriftBudgetRepository(this._db);

  final AppDatabase _db;

  static final _expense = TransactionType.expense.name;

  /// Pemakaian dihitung saat query (tidak disimpan): Σ pengeluaran aktif di
  /// rentang bulan; budget total menghitung semua kategori. Transfer dan
  /// pemasukan tidak dihitung.
  ///
  /// Variabel: awal bulan, awal bulan berikutnya, tahun, bulan.
  static final _selectMonth =
      '''
SELECT b.id, b.year, b.month, b.category_id, b.amount,
  c.name AS category_name, c.icon AS category_icon,
  c.deleted_at IS NOT NULL AS category_deleted,
  COALESCE((
    SELECT SUM(t.amount) FROM transactions t
    WHERE t.deleted_at IS NULL AND t.type = '$_expense'
      AND t.date >= ? AND t.date < ?
      AND (b.category_id IS NULL OR t.category_id = b.category_id)
  ), 0) AS spent
FROM budgets b
LEFT JOIN categories c ON c.id = b.category_id
WHERE b.deleted_at IS NULL AND b.year = ? AND b.month = ?
ORDER BY b.category_id IS NOT NULL, c.sort_order, c.name
''';

  @override
  Stream<MonthlyBudget> watchMonthlyBudget(MonthRange month) {
    return _db
        .customSelect(
          _selectMonth,
          variables: [
            Variable.withDateTime(month.start),
            Variable.withDateTime(month.end),
            Variable.withInt(month.start.year),
            Variable.withInt(month.start.month),
          ],
          readsFrom: {_db.budgets, _db.transactions, _db.categories},
        )
        .watch()
        .map((rows) => _toMonthly(month, rows));
  }

  @override
  Stream<Budget?> watchBudget(String id) async* {
    // Periode budget tidak pernah berubah, jadi cukup dibaca sekali.
    final row = await (_db.select(
      _db.budgets,
    )..where((b) => b.id.equals(id) & b.deletedAt.isNull())).getSingleOrNull();
    if (row == null) {
      yield null;
      return;
    }
    yield* watchMonthlyBudget(_monthOf(row)).map((m) {
      for (final b in [?m.total, ...m.categories]) {
        if (b.id == id) return b;
      }
      return null;
    });
  }

  @override
  Stream<int> watchBudgetCount(MonthRange month) {
    final count = _db.budgets.id.count();
    final query = _db.selectOnly(_db.budgets)
      ..addColumns([count])
      ..where(_activeIn(month));
    return query.watchSingle().map((r) => r.read(count) ?? 0);
  }

  @override
  Future<String> createBudget(BudgetDraft draft) {
    return _db.transaction(() async {
      if (draft.validate() case final reason?) {
        throw InvalidBudgetException(reason);
      }
      if (draft.categoryId case final categoryId?) {
        await _requireExpenseCategory(categoryId);
      }
      if (await _findActiveFor(draft.month, draft.categoryId) != null) {
        throw const BudgetAlreadySetException();
      }
      final row = await _db
          .into(_db.budgets)
          .insertReturning(
            BudgetsCompanion.insert(
              year: draft.month.start.year,
              month: draft.month.start.month,
              categoryId: Value(draft.categoryId),
              amount: draft.amount,
            ),
          );
      return row.id;
    });
  }

  @override
  Future<void> updateBudget(String id, int amount) {
    return _db.transaction(() async {
      if (amount <= 0) {
        throw const InvalidBudgetException(
          BudgetInvalidReason.nonPositiveAmount,
        );
      }
      await _findActive(id);
      await (_db.update(_db.budgets)..where((b) => b.id.equals(id))).write(
        BudgetsCompanion(
          amount: Value(amount),
          updatedAt: Value(DateTime.now()),
        ),
      );
    });
  }

  @override
  Future<void> deleteBudget(String id) {
    return _db.transaction(() async {
      await _findActive(id);
      final now = DateTime.now();
      await (_db.update(_db.budgets)..where((b) => b.id.equals(id))).write(
        BudgetsCompanion(deletedAt: Value(now), updatedAt: Value(now)),
      );
    });
  }

  @override
  Future<void> restoreBudget(String id) {
    return _db.transaction(() async {
      final row = await (_db.select(
        _db.budgets,
      )..where((b) => b.id.equals(id))).getSingleOrNull();
      if (row == null) throw BudgetNotFoundException(id);
      if (row.deletedAt == null) return;
      if (row.categoryId case final categoryId?) {
        await _requireExpenseCategory(categoryId);
      }
      if (await _findActiveFor(_monthOf(row), row.categoryId) != null) {
        throw const BudgetAlreadySetException();
      }
      await (_db.update(_db.budgets)..where((b) => b.id.equals(id))).write(
        BudgetsCompanion(
          deletedAt: const Value(null),
          updatedAt: Value(DateTime.now()),
        ),
      );
    });
  }

  @override
  Future<int> copyFromPreviousMonth(MonthRange month) {
    return _db.transaction(() async {
      final source = await (_db.select(
        _db.budgets,
      )..where((b) => _activeIn(month.previous))).get();

      var copied = 0;
      for (final b in source) {
        if (b.categoryId case final categoryId?) {
          if (!await _isActiveExpenseCategory(categoryId)) continue;
        }
        if (await _findActiveFor(month, b.categoryId) != null) continue;
        await _db
            .into(_db.budgets)
            .insert(
              BudgetsCompanion.insert(
                year: month.start.year,
                month: month.start.month,
                categoryId: Value(b.categoryId),
                amount: b.amount,
              ),
            );
        copied++;
      }
      return copied;
    });
  }

  Expression<bool> _activeIn(MonthRange month) =>
      _db.budgets.deletedAt.isNull() &
      _db.budgets.year.equals(month.start.year) &
      _db.budgets.month.equals(month.start.month);

  Future<BudgetRow?> _findActiveFor(MonthRange month, String? categoryId) {
    final query = _db.select(_db.budgets)
      ..where(
        (b) =>
            _activeIn(month) &
            (categoryId == null
                ? b.categoryId.isNull()
                : b.categoryId.equals(categoryId)),
      );
    return query.getSingleOrNull();
  }

  Future<BudgetRow> _findActive(String id) async {
    final row = await (_db.select(
      _db.budgets,
    )..where((b) => b.id.equals(id) & b.deletedAt.isNull())).getSingleOrNull();
    if (row == null) throw BudgetNotFoundException(id);
    return row;
  }

  Future<bool> _isActiveExpenseCategory(String id) async {
    final row =
        await (_db.select(_db.categories)..where(
              (c) =>
                  c.id.equals(id) &
                  c.deletedAt.isNull() &
                  c.type.equalsValue(CategoryType.expense),
            ))
            .getSingleOrNull();
    return row != null;
  }

  Future<void> _requireExpenseCategory(String id) async {
    if (!await _isActiveExpenseCategory(id)) {
      throw const InvalidBudgetException(
        BudgetInvalidReason.categoryUnavailable,
      );
    }
  }

  static MonthRange _monthOf(BudgetRow row) =>
      MonthRange.of(DateTime(row.year, row.month));

  static MonthlyBudget _toMonthly(MonthRange month, List<QueryRow> rows) {
    Budget? total;
    final categories = <Budget>[];
    for (final row in rows) {
      final budget = Budget(
        id: row.read<String>('id'),
        month: month,
        categoryId: row.readNullable<String>('category_id'),
        categoryName: row.readNullable<String>('category_name'),
        categoryIcon: row.readNullable<String>('category_icon'),
        categoryDeleted: row.read<bool>('category_deleted'),
        limit: row.read<int>('amount'),
        spent: row.read<int>('spent'),
      );
      if (budget.isTotal) {
        total = budget;
      } else {
        categories.add(budget);
      }
    }
    return MonthlyBudget(total: total, categories: categories);
  }
}
