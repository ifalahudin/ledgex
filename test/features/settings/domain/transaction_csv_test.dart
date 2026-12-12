import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:ledgex/core/domain/finance_enums.dart';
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

  group('encode', () {
    test('UTF-8 BOM, header, CRLF, dd-MM-yyyy, plain int amounts', () {
      final csv = TransactionCsv.encode([expense, transfer]);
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

    test('header only when there are no transactions', () {
      expect(TransactionCsv.encode([]).substring(1).trim(), header);
    });
  });

  group('decode', () {
    test('round-trips what encode produced', () {
      final rows = TransactionCsv.decode(
        TransactionCsv.encode([expense, transfer]),
      );
      expect(rows, [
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

    test('accepts files without BOM (e.g. re-saved)', () {
      final rows = TransactionCsv.decode(
        '$header\na1,01-12-2026,09:30,income,5000,BCA,,Gaji,\n',
      );
      expect(rows.single.type, TransactionType.income);
      expect(rows.single.note, isNull);
    });

    Matcher failsAt(int line, String contains) => throwsA(
      isA<TransactionCsvFormatException>()
          .having((e) => e.line, 'line', line)
          .having((e) => e.message, 'message', contains),
    );

    String file(String row) => '$header\r\n$row\r\n';

    test('rejects a wrong header', () {
      expect(
        () => TransactionCsv.decode('id,date,amount\r\nx,y,z\r\n'),
        failsAt(1, 'Header harus: $header'),
      );
    });

    test('dates must be dd-MM-yyyy exactly', () {
      for (final bad in ['2026-12-31', '31/12/2026', '32-12-2026', '1-12-26']) {
        expect(
          () => TransactionCsv.decode(
            file('a,$bad,09:00,expense,1000,Tunai,,Makan,'),
          ),
          failsAt(2, 'tanggal "$bad" harus berformat dd-MM-yyyy'),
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
          failsAt(2, 'jam "$bad" harus berformat HH:mm'),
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
          failsAt(2, 'nominal "$bad" harus bilangan bulat tanpa titik'),
          reason: bad,
        );
      }
      expect(
        () => TransactionCsv.decode(
          file('a,01-12-2026,09:00,expense,0,Tunai,,Makan,'),
        ),
        failsAt(2, 'nominal harus lebih dari 0'),
      );
    });

    test('enforces transfer vs income/expense columns', () {
      expect(
        () => TransactionCsv.decode(
          file('a,01-12-2026,09:00,expense,1000,Tunai,,,'),
        ),
        failsAt(2, 'expense wajib punya kategori'),
      );
      expect(
        () => TransactionCsv.decode(
          file('a,01-12-2026,09:00,transfer,1000,Tunai,,Makan,'),
        ),
        failsAt(2, 'transfer wajib punya akun_tujuan'),
      );
      expect(
        () => TransactionCsv.decode(
          file('a,01-12-2026,09:00,transfer,1000,Tunai,BCA,Makan,'),
        ),
        failsAt(2, 'transfer tidak boleh punya kategori'),
      );
      expect(
        () => TransactionCsv.decode(
          file('a,01-12-2026,09:00,belanja,1000,Tunai,,Makan,'),
        ),
        failsAt(2, 'jenis "belanja" tidak dikenal'),
      );
    });

    test('reports the line of a row with missing columns', () {
      expect(
        () => TransactionCsv.decode(
          '$header\r\n'
          'a,01-12-2026,09:00,income,1000,BCA,,Gaji,\r\n'
          'b,01-12-2026,09:00\r\n',
        ),
        failsAt(3, 'Jumlah kolom 3, seharusnya 9'),
      );
    });
  });
}
