import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:ledgex/core/domain/finance_enums.dart';
import 'package:ledgex/features/accounts/domain/account.dart';
import 'package:ledgex/features/settings/domain/transaction_csv.dart';
import 'package:ledgex/features/transactions/domain/transaction.dart';

const header = 'id,tanggal,jam,jenis,nominal,akun,akun_tujuan,kategori,catatan';

void main() {
  setUpAll(() => initializeDateFormatting('id_ID'));

  final expense = TransactionDetails(
    id: 'a1',
    type: TransactionType.expense,
    amount: 1250000,
    date: DateTime(2026, 12, 31, 20, 5, 59),
    accountId: 'acc',
    accountName: 'Tunai',
    categoryId: 'cat',
    categoryName: 'Makan & Minum',
    categoryIcon: 'restaurant',
    note: 'Makan "enak", berdua\nbaris 2',
  );
  final transfer = TransactionDetails(
    id: 'a2',
    type: TransactionType.transfer,
    amount: 500000,
    date: DateTime(2027, 1, 2, 7),
    accountId: 'bca',
    accountName: 'BCA',
    toAccountId: 'acc',
    toAccountName: 'Tunai',
  );
  const cash = Account(
    id: 'acc',
    name: 'Tunai',
    type: AccountType.cash,
    initialBalance: 0,
    balance: 0,
  );
  const card = Account(
    id: 'cc',
    name: 'Kartu Kredit',
    type: AccountType.bank,
    initialBalance: -2500000,
    balance: 0,
  );

  group('encode', () {
    test('UTF-8 BOM, header, CRLF, dd-MM-yyyy, plain int amounts', () {
      final csv = TransactionCsv.encode(transactions: [expense, transfer]);
      expect(csv.startsWith('﻿'), isTrue);
      expect(
        csv.substring(1),
        '$header\r\n'
        'a1,31-12-2026,20:05,expense,1250000,Tunai,,Makan & Minum,'
        '"Makan ""enak"", berdua\nbaris 2"\r\n'
        'a2,02-01-2027,07:00,transfer,500000,BCA,Tunai,,'
        // Akhir baris terakhir boleh dengan/tanpa CRLF.
        '${csv.endsWith('\r\n') ? '\r\n' : ''}',
      );
    });

    test('v2: initial balances come first, one row per account', () {
      final csv = TransactionCsv.encode(
        accounts: [cash, card],
        transactions: [expense],
      );
      final lines = csv.substring(1).split('\r\n');
      expect(lines[1], 'acc,,,saldo_awal,0,Tunai,,cash,');
      expect(lines[2], 'cc,,,saldo_awal,-2500000,Kartu Kredit,,bank,');
      expect(lines[3], startsWith('a1,31-12-2026,'));
    });

    test('header only when there is nothing', () {
      expect(
        TransactionCsv.encode(transactions: []).substring(1).trim(),
        header,
      );
    });
  });

  group('decode', () {
    test('round-trips what encode produced', () {
      final backup = TransactionCsv.decode(
        TransactionCsv.encode(
          accounts: [cash, card],
          transactions: [expense, transfer],
        ),
      );
      expect(backup.accounts, [
        const AccountCsvRow(
          id: 'acc',
          name: 'Tunai',
          type: AccountType.cash,
          initialBalance: 0,
        ),
        const AccountCsvRow(
          id: 'cc',
          name: 'Kartu Kredit',
          type: AccountType.bank,
          initialBalance: -2500000,
        ),
      ]);
      expect(backup.transactions, [
        TransactionCsvRow(
          id: 'a1',
          date: DateTime(2026, 12, 31, 20, 5),
          type: TransactionType.expense,
          amount: 1250000,
          accountName: 'Tunai',
          categoryName: 'Makan & Minum',
          note: 'Makan "enak", berdua\nbaris 2',
        ),
        TransactionCsvRow(
          id: 'a2',
          date: DateTime(2027, 1, 2, 7),
          type: TransactionType.transfer,
          amount: 500000,
          accountName: 'BCA',
          toAccountName: 'Tunai',
        ),
      ]);
    });

    test('reads v1 files (no initial balances, no BOM)', () {
      final backup = TransactionCsv.decode(
        '$header\na1,01-12-2026,09:30,income,5000,BCA,,Gaji,\n',
      );
      expect(backup.accounts, isEmpty);
      expect(backup.transactions.single.type, TransactionType.income);
      expect(backup.transactions.single.note, isNull);
    });

    Matcher failsAt(int line, CsvError kind, [String? value]) => throwsA(
      isA<TransactionCsvFormatException>()
          .having((e) => e.line, 'line', line)
          .having((e) => e.kind, 'kind', kind)
          .having((e) => e.value, 'value', value),
    );

    String file(String row) => '$header\r\n$row\r\n';

    test('rejects a wrong header', () {
      expect(
        () => TransactionCsv.decode('id,date,amount\r\nx,y,z\r\n'),
        failsAt(1, CsvError.header),
      );
    });

    test('dates must be dd-MM-yyyy exactly', () {
      for (final bad in ['2026-12-31', '31/12/2026', '32-12-2026', '1-12-26']) {
        expect(
          () => TransactionCsv.decode(
            file('a,$bad,09:00,expense,1000,Tunai,,Makan,'),
          ),
          failsAt(2, CsvError.date, bad),
          reason: bad,
        );
      }
    });

    test('time must be HH:mm exactly', () {
      for (final bad in ['9:00', '09.00', '25:00', '09:00:00']) {
        expect(
          () => TransactionCsv.decode(
            file('a,01-12-2026,$bad,expense,1000,Tunai,,Makan,'),
          ),
          failsAt(2, CsvError.time, bad),
          reason: bad,
        );
      }
    });

    test('amount must be a plain positive integer', () {
      for (final bad in ['Rp1000', '1.000', '1000.5', '-1000', '']) {
        expect(
          () => TransactionCsv.decode(
            file('a,01-12-2026,09:00,expense,$bad,Tunai,,Makan,'),
          ),
          failsAt(2, CsvError.amountFormat, bad),
          reason: bad,
        );
      }
      expect(
        () => TransactionCsv.decode(
          file('a,01-12-2026,09:00,expense,0,Tunai,,Makan,'),
        ),
        failsAt(2, CsvError.amountNotPositive),
      );
    });

    test('enforces transfer vs income/expense columns', () {
      final cases = {
        'a,01-12-2026,09:00,expense,1000,Tunai,,,': (
          CsvError.categoryRequired,
          'expense',
        ),
        'a,01-12-2026,09:00,transfer,1000,Tunai,,Makan,': (
          CsvError.transferNeedsTarget,
          null,
        ),
        'a,01-12-2026,09:00,transfer,1000,Tunai,BCA,Makan,': (
          CsvError.transferHasCategory,
          null,
        ),
        'a,01-12-2026,09:00,transfer,1000,Tunai,tunai,,': (
          CsvError.sameAccount,
          null,
        ),
        'a,01-12-2026,09:00,belanja,1000,Tunai,,Makan,': (
          CsvError.type,
          'belanja',
        ),
      };
      for (final MapEntry(key: row, value: (kind, value)) in cases.entries) {
        expect(
          () => TransactionCsv.decode(file(row)),
          failsAt(2, kind, value),
          reason: row,
        );
      }
    });

    test('initial balance rows: may be 0 or negative, need a valid type', () {
      final backup = TransactionCsv.decode(
        file('x,,,saldo_awal,-500,Utang,,other,'),
      );
      expect(backup.accounts.single.initialBalance, -500);

      expect(
        () => TransactionCsv.decode(file('x,,,saldo_awal,1.000,BCA,,bank,')),
        failsAt(2, CsvError.amountFormat, '1.000'),
      );
      expect(
        () => TransactionCsv.decode(file('x,,,saldo_awal,0,BCA,,dompet,')),
        failsAt(2, CsvError.accountType, 'dompet'),
      );
      expect(
        () => TransactionCsv.decode(
          '$header\r\n'
          'x,,,saldo_awal,0,BCA,,bank,\r\n'
          'y,,,saldo_awal,5,bca,,bank,\r\n',
        ),
        failsAt(3, CsvError.duplicateAccount, 'bca'),
      );
    });

    test('reports the line of a row with missing columns', () {
      expect(
        () => TransactionCsv.decode(
          '$header\r\n'
          'a,01-12-2026,09:00,income,1000,BCA,,Gaji,\r\n'
          'b,01-12-2026,09:00\r\n',
        ),
        failsAt(3, CsvError.columnCount, '3'),
      );
    });
  });
}
