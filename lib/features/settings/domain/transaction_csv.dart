import 'package:csv/csv.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:intl/intl.dart';

import '../../../core/domain/finance_enums.dart';
import '../../../core/utils/date_formatter.dart';
import '../../accounts/domain/account.dart';
import '../../transactions/domain/transaction.dart';

part 'transaction_csv.freezed.dart';

/// Satu transaksi dari CSV backup. Akun & kategori dirujuk lewat **nama**,
/// karena itu yang bisa dipetakan ulang ke database lain.
@freezed
abstract class TransactionCsvRow with _$TransactionCsvRow {
  const factory TransactionCsvRow({
    required String id,

    /// Waktu lokal (presisi menit).
    required DateTime date,
    required TransactionType type,
    required int amount,
    required String accountName,
    String? toAccountName,
    String? categoryName,
    String? note,
  }) = _TransactionCsvRow;
}

/// Saldo awal satu akun dari CSV backup (baris `saldo_awal`, sejak v2).
@freezed
abstract class AccountCsvRow with _$AccountCsvRow {
  const factory AccountCsvRow({
    required String id,
    required String name,
    required AccountType type,

    /// Rupiah; boleh 0 atau negatif (utang).
    required int initialBalance,
  }) = _AccountCsvRow;
}

/// Isi satu file CSV backup.
@freezed
abstract class CsvBackup with _$CsvBackup {
  const factory CsvBackup({
    /// Kosong untuk file versi 1.
    @Default(<AccountCsvRow>[]) List<AccountCsvRow> accounts,
    @Default(<TransactionCsvRow>[]) List<TransactionCsvRow> transactions,
  }) = _CsvBackup;
}

/// Jenis kesalahan format; teksnya disusun di layer presentation agar bisa
/// diterjemahkan.
enum CsvError {
  emptyFile,
  header,

  /// [TransactionCsvFormatException.value] = jumlah kolom yang ada.
  columnCount,
  emptyId,
  date,
  time,
  type,
  amountFormat,
  amountNotPositive,
  emptyAccount,

  /// [TransactionCsvFormatException.value] = nama kolom.
  nameTooLong,
  noteTooLong,
  transferNeedsTarget,
  transferHasCategory,
  sameAccount,

  /// [TransactionCsvFormatException.value] = jenis transaksi.
  categoryRequired,
  targetOnlyForTransfer,
  accountType,

  /// [TransactionCsvFormatException.value] = nama akun.
  duplicateAccount,
}

/// Baris CSV tidak sesuai format. [line] dihitung dari 1 (header = 1).
/// [value] berisi isi sel yang salah (jika relevan).
class TransactionCsvFormatException implements Exception {
  const TransactionCsvFormatException(this.line, this.kind, [this.value]);

  final int line;
  final CsvError kind;
  final String? value;

  @override
  String toString() =>
      'TransactionCsvFormatException(line $line, ${kind.name}'
      '${value == null ? '' : ', "$value"'})';
}

/// Format CSV backup Ledgex (versi 2).
///
/// - UTF-8 dengan BOM (agar Excel membaca huruf non-ASCII dengan benar),
///   pemisah koma, baris diakhiri `\r\n` (RFC 4180).
/// - Kolom tetap, urutan sesuai [header]. Baris transaksi:
///   - `id`: UUID transaksi (untuk mencegah duplikat saat restore).
///   - `tanggal`: `dd-MM-yyyy`, misal `31-12-2026`.
///   - `jam`: `HH:mm` (24 jam, waktu lokal).
///   - `jenis`: `income` / `expense` / `transfer` (nama enum, stabil).
///   - `nominal`: bilangan bulat Rupiah > 0 tanpa `Rp` / titik ribuan.
///   - `akun`, `akun_tujuan` (hanya transfer), `kategori` (bukan transfer),
///     `catatan`: teks; kosong = tidak ada.
/// - **v2**: baris `jenis` = [accountRowType] (`saldo_awal`), satu per akun,
///   ditulis sebelum transaksi:
///   - `id`: UUID akun; `tanggal`, `jam`, `akun_tujuan`, `catatan` kosong.
///   - `nominal`: saldo awal; bilangan bulat, boleh 0 atau negatif.
///   - `akun`: nama akun; `kategori`: jenis akun (`cash` / `bank` /
///     `ewallet` / `other`).
/// - File v1 (tanpa baris `saldo_awal`) tetap valid sebagai v2.
///
/// **Jangan** mengubah urutan/nama kolom tanpa menaikkan versi format.
abstract final class TransactionCsv {
  static const header = [
    'id',
    'tanggal',
    'jam',
    'jenis',
    'nominal',
    'akun',
    'akun_tujuan',
    'kategori',
    'catatan',
  ];

  /// Nilai kolom `jenis` untuk baris saldo awal akun.
  static const accountRowType = 'saldo_awal';

  static const maxNameLength = 50;
  static const maxNoteLength = 255;

  static final _encoder = Csv(addBom: true);
  static final _decoder = Csv(autoDetect: false);
  static final _time = DateFormat('HH:mm');
  static final _timeShape = RegExp(r'^\d{2}:\d{2}$');

  /// Mengubah akun & transaksi menjadi isi file CSV (dengan header).
  static String encode({
    Iterable<Account> accounts = const [],
    required Iterable<TransactionDetails> transactions,
  }) {
    return _encoder.encode([
      header,
      for (final a in accounts)
        [
          a.id,
          '',
          '',
          accountRowType,
          a.initialBalance,
          a.name,
          '',
          a.type.name,
          '',
        ],
      for (final t in transactions)
        [
          t.id,
          DateFormatter.numeric(t.date),
          _time.format(t.date.toLocal()),
          t.type.name,
          t.amount,
          t.accountName,
          t.type == TransactionType.transfer ? (t.toAccountName ?? '') : '',
          t.type == TransactionType.transfer ? '' : (t.categoryName ?? ''),
          t.note ?? '',
        ],
    ]);
  }

  /// Membaca isi file CSV backup (v1 atau v2). Throws
  /// [TransactionCsvFormatException] jika header atau salah satu baris tidak
  /// sesuai format.
  static CsvBackup decode(String content) {
    final text = content.startsWith('﻿') ? content.substring(1) : content;
    final rows = _decoder.decode(text);
    if (rows.isEmpty) {
      throw const TransactionCsvFormatException(1, CsvError.emptyFile);
    }
    final head = rows.first.map((c) => '$c'.trim()).toList();
    if (!_sameColumns(head)) {
      throw const TransactionCsvFormatException(1, CsvError.header);
    }

    final accounts = <AccountCsvRow>[];
    final accountNames = <String>{};
    final transactions = <TransactionCsvRow>[];
    for (final (i, raw) in rows.skip(1).indexed) {
      final line = i + 2;
      final cells = _cells(raw, line);
      if (cells[3] == accountRowType) {
        final account = _parseAccount(cells, line);
        if (!accountNames.add(account.name.toLowerCase())) {
          throw TransactionCsvFormatException(
            line,
            CsvError.duplicateAccount,
            account.name,
          );
        }
        accounts.add(account);
      } else {
        transactions.add(_parseTransaction(cells, line));
      }
    }
    return CsvBackup(accounts: accounts, transactions: transactions);
  }

  static bool _sameColumns(List<String> head) {
    if (head.length != header.length) return false;
    for (var i = 0; i < header.length; i++) {
      if (head[i] != header[i]) return false;
    }
    return true;
  }

  static List<String> _cells(List<dynamic> raw, int line) {
    if (raw.length != header.length) {
      throw TransactionCsvFormatException(
        line,
        CsvError.columnCount,
        '${raw.length}',
      );
    }
    return [for (final c in raw) '$c'.trim()];
  }

  static AccountCsvRow _parseAccount(List<String> cells, int line) {
    Never fail(CsvError kind, [String? value]) =>
        throw TransactionCsvFormatException(line, kind, value);

    final id = cells[0].isEmpty ? fail(CsvError.emptyId) : cells[0];
    // Saldo awal boleh 0 atau negatif, tapi tetap tanpa titik/desimal.
    final balance = RegExp(r'^-?\d+$').hasMatch(cells[4])
        ? int.parse(cells[4])
        : fail(CsvError.amountFormat, cells[4]);
    final name = cells[5].isEmpty ? fail(CsvError.emptyAccount) : cells[5];
    if (name.length > maxNameLength) fail(CsvError.nameTooLong, 'akun');
    final type =
        AccountType.values.asNameMap()[cells[7]] ??
        fail(CsvError.accountType, cells[7]);

    return AccountCsvRow(
      id: id,
      name: name,
      type: type,
      initialBalance: balance,
    );
  }

  static TransactionCsvRow _parseTransaction(List<String> cells, int line) {
    String? optional(int i) => cells[i].isEmpty ? null : cells[i];
    Never fail(CsvError kind, [String? value]) =>
        throw TransactionCsvFormatException(line, kind, value);

    final id = optional(0) ?? fail(CsvError.emptyId);

    final day =
        DateFormatter.tryParseNumeric(cells[1]) ??
        fail(CsvError.date, cells[1]);
    final DateTime time;
    try {
      if (!_timeShape.hasMatch(cells[2])) throw const FormatException();
      time = _time.parseStrict(cells[2]);
    } on FormatException {
      fail(CsvError.time, cells[2]);
    }

    final type =
        TransactionType.values.asNameMap()[cells[3]] ??
        fail(CsvError.type, cells[3]);

    // Hanya digit: menolak "Rp", titik ribuan, desimal, atau tanda minus.
    final amount = RegExp(r'^\d+$').hasMatch(cells[4])
        ? int.parse(cells[4])
        : fail(CsvError.amountFormat, cells[4]);
    if (amount <= 0) fail(CsvError.amountNotPositive);

    final account = optional(5) ?? fail(CsvError.emptyAccount);
    final toAccount = optional(6);
    final category = optional(7);
    final note = optional(8);
    // Batas panjang mengikuti kolom tabel (nama 1–50, catatan ≤ 255).
    for (final (column, value) in [
      ('akun', account),
      ('akun_tujuan', toAccount),
      ('kategori', category),
    ]) {
      if (value != null && value.length > maxNameLength) {
        fail(CsvError.nameTooLong, column);
      }
    }
    if (note != null && note.length > maxNoteLength) {
      fail(CsvError.noteTooLong);
    }
    if (type == TransactionType.transfer) {
      if (toAccount == null) fail(CsvError.transferNeedsTarget);
      if (category != null) fail(CsvError.transferHasCategory);
      if (toAccount.toLowerCase() == account.toLowerCase()) {
        fail(CsvError.sameAccount);
      }
    } else {
      if (category == null) fail(CsvError.categoryRequired, cells[3]);
      if (toAccount != null) fail(CsvError.targetOnlyForTransfer);
    }

    return TransactionCsvRow(
      id: id,
      date: DateTime(day.year, day.month, day.day, time.hour, time.minute),
      type: type,
      amount: amount,
      accountName: account,
      toAccountName: toAccount,
      categoryName: category,
      note: note,
    );
  }
}
