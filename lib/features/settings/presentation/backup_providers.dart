import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:share_plus/share_plus.dart';

import '../../transactions/data/transaction_repository_provider.dart';
import '../data/csv_backup_service.dart';

part 'backup_providers.g.dart';

typedef DirectoryResolver = Future<Directory> Function();
typedef BackupSharer = Future<void> Function(CsvBackupFile file);

/// Folder tempat file export ditulis sebelum dibagikan. Di-override di test.
@Riverpod(keepAlive: true)
DirectoryResolver backupDirectory(Ref ref) => getTemporaryDirectory;

/// Membuka share sheet untuk file export. Di-override di test.
@Riverpod(keepAlive: true)
BackupSharer shareBackupFile(Ref ref) {
  return (file) async {
    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path, mimeType: 'text/csv')],
        fileNameOverrides: [file.fileName],
        subject: 'Backup transaksi Ledgex',
      ),
    );
  };
}

@riverpod
CsvBackupService csvBackupService(Ref ref) => CsvBackupService(
  ref.watch(transactionRepositoryProvider),
  ref.watch(backupDirectoryProvider),
);

/// Status aksi export (loading / error) untuk UI.
@riverpod
class CsvExporter extends _$CsvExporter {
  @override
  FutureOr<void> build() {}

  /// Mengembalikan jumlah transaksi yang diexport; 0 jika belum ada
  /// transaksi; `null` jika gagal.
  Future<int?> export() async {
    state = const AsyncLoading();
    var count = 0;
    final result = await AsyncValue.guard<void>(() async {
      final file = await ref
          .read(csvBackupServiceProvider)
          .exportTransactions();
      if (file == null) return;
      count = file.count;
      await ref.read(shareBackupFileProvider)(file);
    });
    if (ref.mounted) state = result;
    return result.hasError ? null : count;
  }
}
