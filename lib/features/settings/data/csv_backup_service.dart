import 'dart:io';

import '../../../core/utils/date_formatter.dart';
import '../../transactions/domain/transaction_repository.dart';
import '../domain/transaction_csv.dart';

/// Hasil export: file CSV yang siap dibagikan.
typedef CsvBackupFile = ({String path, String fileName, int count});

/// Menulis semua transaksi aktif ke file CSV (format [TransactionCsv]).
class CsvBackupService {
  CsvBackupService(this._transactions, this._directory);

  final TransactionRepository _transactions;

  /// Folder tujuan (folder sementara aplikasi; file lalu dibagikan lewat
  /// share sheet).
  final Future<Directory> Function() _directory;

  /// Mengembalikan `null` jika belum ada transaksi.
  Future<CsvBackupFile?> exportTransactions({DateTime? now}) async {
    final transactions = await _transactions.allTransactions();
    if (transactions.isEmpty) return null;

    final fileName =
        'ledgex-backup-${DateFormatter.numeric(now ?? DateTime.now())}.csv';
    final dir = await _directory();
    final file = File('${dir.path}${Platform.pathSeparator}$fileName');
    // writeAsStringSync menulis byte UTF-8 apa adanya (tanpa konversi
    // baris baru), dan BOM sudah ada di awal teks.
    file.writeAsStringSync(TransactionCsv.encode(transactions));
    return (path: file.path, fileName: fileName, count: transactions.length);
  }
}
