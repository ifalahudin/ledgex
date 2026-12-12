import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/domain/finance_enums.dart';
import '../../../core/utils/month_range.dart';
import '../domain/monthly_summary.dart';
import '../domain/transaction.dart';
import '../domain/transaction_exceptions.dart';
import '../domain/transaction_repository.dart';

class DriftTransactionRepository implements TransactionRepository {
  DriftTransactionRepository(this._db);

  final AppDatabase _db;

  static final _income = TransactionType.income.name;
  static final _expense = TransactionType.expense.name;

  /// Kategori yang sudah dihapus tetap ikut di-join agar transaksi lama
  /// tetap menampilkan namanya.
  static const _selectDetails = '''
SELECT t.id, t.type, t.amount, t.date, t.note,
  t.account_id, a.name AS account_name,
  t.to_account_id, ta.name AS to_account_name,
  t.category_id, c.name AS category_name, c.icon AS category_icon
FROM transactions t
INNER JOIN accounts a ON a.id = t.account_id
LEFT JOIN accounts ta ON ta.id = t.to_account_id
LEFT JOIN categories c ON c.id = t.category_id
WHERE t.deleted_at IS NULL
''';

  /// `created_at` hanya presisi detik; `rowid` (urutan insert) menjadi
  /// penentu terakhir agar urutan stabil di semua query.
  static const _newestFirst =
      'ORDER BY t.date DESC, t.created_at DESC, t.rowid DESC';

  Set<ResultSetImplementation<dynamic, dynamic>> get _detailTables => {
    _db.transactions,
    _db.accounts,
    _db.categories,
  };

  @override
  Stream<List<TransactionDetails>> watchTransactions(MonthRange month) {
    return _db
        .customSelect(
          '$_selectDetails AND t.date >= ? AND t.date < ? $_newestFirst',
          variables: [
            Variable.withDateTime(month.start),
            Variable.withDateTime(month.end),
          ],
          readsFrom: _detailTables,
        )
        .watch()
        .map((rows) => rows.map(_toDetails).toList());
  }

  @override
  Stream<List<TransactionDetails>> watchRecent(int limit) {
    return _db
        .customSelect(
          '$_selectDetails $_newestFirst LIMIT ?',
          variables: [Variable.withInt(limit)],
          readsFrom: _detailTables,
        )
        .watch()
        .map((rows) => rows.map(_toDetails).toList());
  }

  @override
  Future<List<TransactionDetails>> allTransactions() async {
    final rows = await _db
        .customSelect(
          '$_selectDetails '
          'ORDER BY t.date ASC, t.created_at ASC, t.rowid ASC',
          readsFrom: _detailTables,
        )
        .get();
    return rows.map(_toDetails).toList();
  }

  @override
  Stream<TransactionDetails?> watchTransaction(String id) {
    return _db
        .customSelect(
          '$_selectDetails AND t.id = ?',
          variables: [Variable.withString(id)],
          readsFrom: _detailTables,
        )
        .watch()
        .map((rows) => rows.isEmpty ? null : _toDetails(rows.first));
  }

  @override
  Stream<MonthlySummary> watchSummary(MonthRange month) {
    return _db
        .customSelect(
          '''
SELECT t.type, t.category_id, c.name AS category_name,
  c.icon AS category_icon, SUM(t.amount) AS total
FROM transactions t
LEFT JOIN categories c ON c.id = t.category_id
WHERE t.deleted_at IS NULL
  AND t.type IN ('$_income', '$_expense')
  AND t.date >= ? AND t.date < ?
GROUP BY t.type, t.category_id
ORDER BY total DESC, category_name
''',
          variables: [
            Variable.withDateTime(month.start),
            Variable.withDateTime(month.end),
          ],
          readsFrom: {_db.transactions, _db.categories},
        )
        .watch()
        .map(_toSummary);
  }

  @override
  Future<String> createTransaction(TransactionDraft draft) {
    final d = draft.normalized();
    return _db.transaction(() async {
      await _validate(d);
      final row = await _db
          .into(_db.transactions)
          .insertReturning(
            TransactionsCompanion.insert(
              type: d.type,
              amount: d.amount,
              date: d.date,
              accountId: d.accountId,
              toAccountId: Value(d.toAccountId),
              categoryId: Value(d.categoryId),
              note: Value(d.note),
            ),
          );
      return row.id;
    });
  }

  @override
  Future<void> updateTransaction(String id, TransactionDraft draft) {
    final d = draft.normalized();
    return _db.transaction(() async {
      final current = await _findActive(id);
      await _validate(d, currentCategoryId: current.categoryId);
      await (_db.update(_db.transactions)..where((t) => t.id.equals(id))).write(
        TransactionsCompanion(
          type: Value(d.type),
          amount: Value(d.amount),
          date: Value(d.date),
          accountId: Value(d.accountId),
          toAccountId: Value(d.toAccountId),
          categoryId: Value(d.categoryId),
          note: Value(d.note),
          updatedAt: Value(DateTime.now()),
        ),
      );
    });
  }

  @override
  Future<void> deleteTransaction(String id) {
    return _db.transaction(() async {
      await _findActive(id);
      final now = DateTime.now();
      await (_db.update(_db.transactions)..where((t) => t.id.equals(id))).write(
        TransactionsCompanion(deletedAt: Value(now), updatedAt: Value(now)),
      );
    });
  }

  @override
  Future<void> restoreTransaction(String id) {
    return _db.transaction(() async {
      final row = await (_db.select(
        _db.transactions,
      )..where((t) => t.id.equals(id))).getSingleOrNull();
      if (row == null) throw TransactionNotFoundException(id);
      if (row.deletedAt == null) return;
      // Jangan pulihkan transaksi milik akun yang sudah dihapus.
      await _requireActiveAccount(row.accountId);
      if (row.toAccountId case final to?) await _requireActiveAccount(to);

      await (_db.update(_db.transactions)..where((t) => t.id.equals(id))).write(
        TransactionsCompanion(
          deletedAt: const Value(null),
          updatedAt: Value(DateTime.now()),
        ),
      );
    });
  }

  Future<TransactionRow> _findActive(String id) async {
    final row = await (_db.select(
      _db.transactions,
    )..where((t) => t.id.equals(id) & t.deletedAt.isNull())).getSingleOrNull();
    if (row == null) throw TransactionNotFoundException(id);
    return row;
  }

  Future<void> _validate(
    TransactionDraft d, {
    String? currentCategoryId,
  }) async {
    if (d.validate() case final reason?) {
      throw InvalidTransactionException(reason);
    }
    await _requireActiveAccount(d.accountId);
    if (d.toAccountId case final to?) await _requireActiveAccount(to);

    if (d.categoryId case final categoryId?) {
      final category = await (_db.select(
        _db.categories,
      )..where((c) => c.id.equals(categoryId))).getSingleOrNull();
      final expectedType = d.type == TransactionType.income
          ? CategoryType.income
          : CategoryType.expense;
      final usable =
          category != null &&
          category.type == expectedType &&
          (category.deletedAt == null || categoryId == currentCategoryId);
      if (!usable) {
        throw const InvalidTransactionException(
          TransactionInvalidReason.categoryUnavailable,
        );
      }
    }
  }

  Future<void> _requireActiveAccount(String id) async {
    final row = await (_db.select(
      _db.accounts,
    )..where((a) => a.id.equals(id) & a.deletedAt.isNull())).getSingleOrNull();
    if (row == null) {
      throw const InvalidTransactionException(
        TransactionInvalidReason.accountUnavailable,
      );
    }
  }

  static TransactionDetails _toDetails(QueryRow row) {
    return TransactionDetails(
      id: row.read<String>('id'),
      type: TransactionType.values.byName(row.read<String>('type')),
      amount: row.read<int>('amount'),
      date: row.read<DateTime>('date'),
      note: row.readNullable<String>('note'),
      accountId: row.read<String>('account_id'),
      accountName: row.read<String>('account_name'),
      toAccountId: row.readNullable<String>('to_account_id'),
      toAccountName: row.readNullable<String>('to_account_name'),
      categoryId: row.readNullable<String>('category_id'),
      categoryName: row.readNullable<String>('category_name'),
      categoryIcon: row.readNullable<String>('category_icon'),
    );
  }

  static MonthlySummary _toSummary(List<QueryRow> rows) {
    final income = <CategoryTotal>[];
    final expense = <CategoryTotal>[];
    for (final row in rows) {
      final total = CategoryTotal(
        categoryId: row.readNullable<String>('category_id'),
        name: row.readNullable<String>('category_name') ?? '-',
        icon: row.readNullable<String>('category_icon') ?? 'more_horiz',
        amount: row.read<int>('total'),
      );
      (row.read<String>('type') == _income ? income : expense).add(total);
    }
    int sum(List<CategoryTotal> list) =>
        list.fold(0, (acc, t) => acc + t.amount);

    return MonthlySummary(
      income: sum(income),
      expense: sum(expense),
      incomeByCategory: income,
      expenseByCategory: expense,
    );
  }
}
