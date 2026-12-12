import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/domain/finance_enums.dart';
import 'transaction_csv.dart';

part 'csv_import.freezed.dart';

/// Akun yang akan dibuat saat import.
typedef NewAccount = ({String name, AccountType type, int initialBalance});

/// Kategori yang akan dibuat saat import.
typedef NewCategory = ({String name, CategoryType type});

/// Ringkasan rencana import, ditampilkan sebelum user menyetujui.
@freezed
abstract class ImportPreview with _$ImportPreview {
  const ImportPreview._();

  const factory ImportPreview({
    /// Jumlah baris transaksi di file.
    required int total,

    /// Transaksi yang akan ditambahkan.
    required int newCount,

    /// Transaksi yang dilewati karena `id`-nya sudah ada di database
    /// (termasuk yang pernah dihapus) atau muncul dua kali di file.
    required int duplicateCount,

    /// Jumlah baris saldo awal akun di file (0 untuk file v1).
    @Default(0) int accountRows,

    /// Akun yang belum ada dan akan dibuat. Saldo awal & jenisnya diambil
    /// dari baris `saldo_awal`; jika tidak ada, jenis "Lainnya" dan Rp0.
    @Default(<NewAccount>[]) List<NewAccount> newAccounts,

    /// Kategori yang belum ada dan akan dibuat (ikon "Lainnya").
    @Default(<NewCategory>[]) List<NewCategory> newCategories,
  }) = _ImportPreview;

  /// File tidak berisi transaksi maupun akun.
  bool get isEmpty => total == 0 && accountRows == 0;

  bool get hasChanges => newCount > 0 || newAccounts.isNotEmpty;
}

/// Hasil langkah persiapan import (pilih & baca file, lalu pratinjau).
sealed class ImportPreparation {
  const ImportPreparation();
}

/// User membatalkan pemilihan file.
final class ImportCancelled extends ImportPreparation {
  const ImportCancelled();
}

/// File tidak bisa dibuka sama sekali (bukan masalah format baris).
final class ImportUnreadable extends ImportPreparation {
  const ImportUnreadable();
}

/// Isi file tidak sesuai format CSV backup Ledgex.
final class ImportInvalid extends ImportPreparation {
  const ImportInvalid(this.error);

  final TransactionCsvFormatException error;
}

/// File valid; menunggu persetujuan user.
final class ImportReady extends ImportPreparation {
  const ImportReady(this.backup, this.preview);

  final CsvBackup backup;
  final ImportPreview preview;
}
