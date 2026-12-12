import 'dart:convert';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/database/database_provider.dart';
import '../../accounts/data/account_repository_provider.dart';
import '../../transactions/data/transaction_repository_provider.dart';
import '../data/csv_backup_service.dart';
import '../data/csv_import_service.dart';
import '../domain/csv_import.dart';
import '../domain/transaction_csv.dart';

part 'backup_providers.g.dart';

typedef DirectoryResolver = Future<Directory> Function();

/// Membuka share sheet untuk [file] dengan judul [subject].
typedef BackupSharer = Future<void> Function(
  CsvBackupFile file, {
  required String subject,
});

/// Membuka pemilih file berjudul [dialogTitle] dan mengembalikan isinya
/// (byte), atau `null` jika user batal.
typedef BackupPicker = Future<List<int>?> Function({
  required String dialogTitle,
});

/// Folder tempat file export ditulis sebelum dibagikan. Di-override di test.
@Riverpod(keepAlive: true)
DirectoryResolver backupDirectory(Ref ref) => getTemporaryDirectory;

/// Membuka share sheet untuk file export. Di-override di test.
@Riverpod(keepAlive: true)
BackupSharer shareBackupFile(Ref ref) {
  return (file, {required subject}) async {
    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path, mimeType: 'text/csv')],
        fileNameOverrides: [file.fileName],
        subject: subject,
      ),
    );
  };
}

@riverpod
CsvBackupService csvBackupService(Ref ref) => CsvBackupService(
  ref.watch(accountRepositoryProvider),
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
  Future<int?> export({required String subject}) async {
    state = const AsyncLoading();
    var count = 0;
    final result = await AsyncValue.guard<void>(() async {
      final file = await ref
          .read(csvBackupServiceProvider)
          .exportTransactions();
      if (file == null) return;
      count = file.count;
      await ref.read(shareBackupFileProvider)(file, subject: subject);
    });
    if (ref.mounted) state = result;
    return result.hasError ? null : count;
  }
}

/// Pemilih file CSV untuk import. Di-override di test.
@Riverpod(keepAlive: true)
BackupPicker pickBackupFile(Ref ref) {
  return ({required dialogTitle}) async {
    final file = await FilePicker.pickFile(
      dialogTitle: dialogTitle,
      type: FileType.custom,
      allowedExtensions: const ['csv'],
    );
    return file?.readAsBytes();
  };
}

@riverpod
CsvImportService csvImportService(Ref ref) =>
    CsvImportService(ref.watch(appDatabaseProvider));

/// Alur import: pilih file -> pratinjau -> (user setuju) -> tulis.
@riverpod
class CsvImporter extends _$CsvImporter {
  @override
  FutureOr<void> build() {}

  /// Memilih & membaca file, lalu menghitung pratinjau. Tidak menulis apa pun.
  Future<ImportPreparation> prepare({required String dialogTitle}) async {
    state = const AsyncLoading();
    try {
      final bytes = await ref.read(pickBackupFileProvider)(
        dialogTitle: dialogTitle,
      );
      if (bytes == null) return const ImportCancelled();

      final CsvBackup backup;
      try {
        backup = TransactionCsv.decode(_decodeText(bytes));
      } on TransactionCsvFormatException catch (e) {
        return ImportInvalid(e);
      }
      final preview = await ref.read(csvImportServiceProvider).preview(backup);
      return ImportReady(backup, preview);
    } on Exception {
      return const ImportUnreadable();
    } finally {
      if (ref.mounted) state = const AsyncData(null);
    }
  }

  /// Menjalankan import. `null` jika gagal (tidak ada yang tersimpan).
  Future<ImportPreview?> apply(CsvBackup backup) async {
    state = const AsyncLoading();
    ImportPreview? done;
    final result = await AsyncValue.guard<void>(() async {
      done = await ref.read(csvImportServiceProvider).apply(backup);
    });
    if (ref.mounted) state = result;
    return result.hasError ? null : done;
  }

  /// File dari Ledgex selalu UTF-8. File yang disimpan ulang di Excel bisa
  /// berupa ANSI (Windows-1252); latin1 cukup dekat untuk teks Indonesia.
  static String _decodeText(List<int> bytes) {
    try {
      return utf8.decode(bytes);
    } on FormatException {
      return latin1.decode(bytes);
    }
  }
}
