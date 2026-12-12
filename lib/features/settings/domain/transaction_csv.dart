import 'package:csv/csv.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:intl/intl.dart';

import '../../../core/domain/finance_enums.dart';
import '../../../core/utils/date_formatter.dart';
import '../../transactions/domain/transaction.dart';

part 'transaction_csv.freezed.dart';

/// Satu baris CSV backup yang sudah dibaca (untuk import/restore nanti).
/// Akun & kategori dirujuk lewat **nama**, karena itu yang bisa dipetakan
/// ulang ke database lain.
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

/// Baris CSV tidak sesuai format. [line] dihitung dari 1 (header = 1).
class TransactionCsvFormatException implements Exception {
  const TransactionCsvFormatException(this.line, this.message);

  final int line;
  final String message;

  @override
  String toString() => 'Baris $line: $message';
}

/// Format CSV backup transaksi (versi 1).
///
/// - UTF-8 dengan BOM (agar Excel membaca huruf non-ASCII dengan benar),
///   pemisah koma, baris diakhiri `\r\n` (RFC 4180).
/// - Kolom tetap, urutan sesuai [header]:
///   - `id`: UUID transaksi (untuk mencegah duplikat saat restore).
///   - `tanggal`: `dd-MM-yyyy`, misal `31-12-2026`.
///   - `jam`: `HH:mm` (24 jam, waktu lokal).
///   - `jenis`: `income` / `expense` / `transfer` (nama enum, stabil).
///   - `nominal`: bilangan bulat Rupiah > 0 tanpa `Rp` / titik ribuan.
///   - `akun`, `akun_tujuan` (hanya transfer), `kategori` (bukan transfer),
///     `catatan`: teks; kosong = tidak ada.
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

  static const maxNameLength = 50;
  static const maxNoteLength = 255;

  static final _encoder = Csv(addBom: true);
  static final _decoder = Csv(autoDetect: false);
  static final _time = DateFormat('HH:mm');

  /// Mengubah [transactions] menjadi isi file CSV (dengan header).
  static String encode(Iterable<TransactionDetails> transactions) {
    return _encoder.encode([
      header,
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

  /// Membaca isi file CSV backup. Throws [TransactionCsvFormatException]
  /// jika header atau salah satu baris tidak sesuai format.
  static List<TransactionCsvRow> decode(String content) {
    final text = content.startsWith('﻿') ? content.substring(1) : content;
    final rows = _decoder.decode(text);
    if (rows.isEmpty) {
      throw const TransactionCsvFormatException(1, 'File kosong');
    }
    final head = rows.first.map((c) => '$c'.trim()).toList();
    if (!_sameColumns(head)) {
      throw TransactionCsvFormatException(
        1,
        'Header harus: ${header.join(',')}',
      );
    }
    return [for (final (i, row) in rows.skip(1).indexed) _parseRow(row, i + 2)];
  }

  static bool _sameColumns(List<String> head) {
    if (head.length != header.length) return false;
    for (var i = 0; i < header.length; i++) {
      if (head[i] != header[i]) return false;
    }
    return true;
  }

  static TransactionCsvRow _parseRow(List<dynamic> raw, int line) {
    if (raw.length != header.length) {
      throw TransactionCsvFormatException(
        line,
        'Jumlah kolom ${raw.length}, seharusnya ${header.length}',
      );
    }
    final cells = [for (final c in raw) '$c'.trim()];
    String? optional(int i) => cells[i].isEmpty ? null : cells[i];
    Never fail(String message) =>
        throw TransactionCsvFormatException(line, message);

    final id = optional(0) ?? fail('id kosong');

    final day =
        DateFormatter.tryParseNumeric(cells[1]) ??
        fail('tanggal "${cells[1]}" harus berformat dd-MM-yyyy');
    final DateTime time;
    try {
      if (!RegExp(r'^\d{2}:\d{2}$').hasMatch(cells[2])) {
        throw const FormatException();
      }
      time = _time.parseStrict(cells[2]);
    } on FormatException {
      fail('jam "${cells[2]}" harus berformat HH:mm');
    }

    final type =
        TransactionType.values.asNameMap()[cells[3]] ??
        fail('jenis "${cells[3]}" tidak dikenal');

    // Hanya digit: menolak "Rp", titik ribuan, desimal, atau tanda minus.
    final amount = RegExp(r'^\d+$').hasMatch(cells[4])
        ? int.parse(cells[4])
        : fail('nominal "${cells[4]}" harus bilangan bulat tanpa titik');
    if (amount <= 0) fail('nominal harus lebih dari 0');

    final account = optional(5) ?? fail('akun kosong');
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
        fail('$column lebih dari $maxNameLength karakter');
      }
    }
    if (note != null && note.length > maxNoteLength) {
      fail('catatan lebih dari $maxNoteLength karakter');
    }
    if (type == TransactionType.transfer) {
      if (toAccount == null) fail('transfer wajib punya akun_tujuan');
      if (category != null) fail('transfer tidak boleh punya kategori');
      if (toAccount.toLowerCase() == account.toLowerCase()) {
        fail('akun_tujuan tidak boleh sama dengan akun');
      }
    } else {
      if (category == null) fail('${cells[3]} wajib punya kategori');
      if (toAccount != null) fail('akun_tujuan hanya untuk transfer');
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
