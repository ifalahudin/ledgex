import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/domain/finance_enums.dart';
import '../domain/account.dart';
import '../domain/account_exceptions.dart';
import '../domain/account_repository.dart';

class DriftAccountRepository implements AccountRepository {
  DriftAccountRepository(this._db);

  final AppDatabase _db;

  static final _income = TransactionType.income.name;
  static final _expense = TransactionType.expense.name;
  static final _transfer = TransactionType.transfer.name;

  /// Saldo = saldo awal + pemasukan − pengeluaran − transfer keluar
  /// + transfer masuk. Transaksi yang di-soft-delete diabaikan.
  static final _selectWithBalance =
      '''
SELECT a.id, a.name, a.type, a.initial_balance,
  a.initial_balance + COALESCE((
    SELECT SUM(CASE
      WHEN t.type = '$_income' AND t.account_id = a.id THEN t.amount
      WHEN t.type IN ('$_expense', '$_transfer') AND t.account_id = a.id
        THEN -t.amount
      WHEN t.type = '$_transfer' AND t.to_account_id = a.id THEN t.amount
      ELSE 0
    END)
    FROM transactions t
    WHERE t.deleted_at IS NULL
      AND (t.account_id = a.id OR t.to_account_id = a.id)
  ), 0) AS balance
FROM accounts a
WHERE a.deleted_at IS NULL
''';

  @override
  Stream<List<Account>> watchAccounts() {
    return _db
        .customSelect(
          '$_selectWithBalance ORDER BY a.created_at, a.name',
          readsFrom: {_db.accounts, _db.transactions},
        )
        .watch()
        .map((rows) => rows.map(_toAccount).toList());
  }

  @override
  Future<String> createAccount(AccountDraft draft) {
    final name = _normalizeName(draft.name);
    return _db.transaction(() async {
      await _ensureNameAvailable(name);
      final row = await _db
          .into(_db.accounts)
          .insertReturning(
            AccountsCompanion.insert(
              name: name,
              type: draft.type,
              initialBalance: Value(draft.initialBalance),
            ),
          );
      return row.id;
    });
  }

  @override
  Future<void> updateAccount(String id, AccountDraft draft) {
    final name = _normalizeName(draft.name);
    return _db.transaction(() async {
      await _ensureNameAvailable(name, exceptId: id);
      final updated =
          await (_db.update(
            _db.accounts,
          )..where((a) => a.id.equals(id) & a.deletedAt.isNull())).write(
            AccountsCompanion(
              name: Value(name),
              type: Value(draft.type),
              initialBalance: Value(draft.initialBalance),
              updatedAt: Value(DateTime.now()),
            ),
          );
      if (updated == 0) throw AccountNotFoundException(id);
    });
  }

  @override
  Future<int> countTransactions(String accountId) async {
    final t = _db.transactions;
    final count = t.id.count();
    final query = _db.selectOnly(t)
      ..addColumns([count])
      ..where(
        t.deletedAt.isNull() &
            (t.accountId.equals(accountId) | t.toAccountId.equals(accountId)),
      );
    final row = await query.getSingle();
    return row.read(count) ?? 0;
  }

  @override
  Future<DateTime> deleteAccount(String id) {
    return _db.transaction(() async {
      final active = await (_db.select(
        _db.accounts,
      )..where((a) => a.deletedAt.isNull())).get();
      if (!active.any((a) => a.id == id)) throw AccountNotFoundException(id);
      if (active.length <= 1) throw const LastAccountException();

      final now = _nowToSecond();
      await (_db.update(_db.accounts)..where((a) => a.id.equals(id))).write(
        AccountsCompanion(deletedAt: Value(now), updatedAt: Value(now)),
      );
      await (_db.update(_db.transactions)..where(
            (t) =>
                t.deletedAt.isNull() &
                (t.accountId.equals(id) | t.toAccountId.equals(id)),
          ))
          .write(
            TransactionsCompanion(deletedAt: Value(now), updatedAt: Value(now)),
          );
      return now;
    });
  }

  @override
  Future<void> restoreAccount(String id, DateTime deletedAt) {
    final now = DateTime.now();
    return _db.transaction(() async {
      await (_db.update(
        _db.accounts,
      )..where((a) => a.id.equals(id) & a.deletedAt.equals(deletedAt))).write(
        AccountsCompanion(deletedAt: const Value(null), updatedAt: Value(now)),
      );
      await (_db.update(_db.transactions)..where(
            (t) =>
                t.deletedAt.equals(deletedAt) &
                (t.accountId.equals(id) | t.toAccountId.equals(id)),
          ))
          .write(
            TransactionsCompanion(
              deletedAt: const Value(null),
              updatedAt: Value(now),
            ),
          );
    });
  }

  Future<void> _ensureNameAvailable(String name, {String? exceptId}) async {
    final query = _db.select(_db.accounts)
      ..where(
        (a) => a.deletedAt.isNull() & a.name.lower().equals(name.toLowerCase()),
      );
    if (exceptId != null) query.where((a) => a.id.equals(exceptId).not());
    final existing = await query.get();
    if (existing.isNotEmpty) throw AccountNameTakenException(name);
  }

  static String _normalizeName(String raw) {
    final name = raw.trim().replaceAll(RegExp(r'\s+'), ' ');
    if (name.isEmpty) {
      throw ArgumentError.value(raw, 'name', 'Nama akun tidak boleh kosong');
    }
    return name;
  }

  /// Drift menyimpan DateTime dalam detik; dibulatkan agar token undo
  /// sama persis dengan nilai yang tersimpan.
  static DateTime _nowToSecond() {
    final ms = DateTime.now().millisecondsSinceEpoch;
    return DateTime.fromMillisecondsSinceEpoch(ms - ms % 1000);
  }

  static Account _toAccount(QueryRow row) {
    return Account(
      id: row.read<String>('id'),
      name: row.read<String>('name'),
      type: AccountType.values.byName(row.read<String>('type')),
      initialBalance: row.read<int>('initial_balance'),
      balance: row.read<int>('balance'),
    );
  }
}
