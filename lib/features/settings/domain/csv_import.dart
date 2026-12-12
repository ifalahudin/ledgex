import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/domain/finance_enums.dart';
import 'transaction_csv.dart';

part 'csv_import.freezed.dart';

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

    /// Nama akun yang belum ada dan akan dibuat (saldo awal Rp0).
    @Default(<String>[]) List<String> newAccounts,

    /// Kategori yang belum ada dan akan dibuat (ikon "Lainnya").
    @Default(<NewCategory>[]) List<NewCategory> newCategories,
  }) = _ImportPreview;

  bool get hasChanges => newCount > 0;
}

/// Hasil langkah persiapan import (pilih & baca file, lalu pratinjau).
sealed class ImportPreparation {
  const ImportPreparation();
}

/// User membatalkan pemilihan file.
final class ImportCancelled extends ImportPreparation {
  const ImportCancelled();
}

/// File tidak bisa dibaca sebagai CSV backup Ledgex.
final class ImportUnreadable extends ImportPreparation {
  const ImportUnreadable(this.message);

  final String message;
}

/// File valid; menunggu persetujuan user.
final class ImportReady extends ImportPreparation {
  const ImportReady(this.rows, this.preview);

  final List<TransactionCsvRow> rows;
  final ImportPreview preview;
}
