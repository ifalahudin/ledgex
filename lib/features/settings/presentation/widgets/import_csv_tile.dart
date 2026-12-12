import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/csv_import.dart';
import '../backup_providers.dart';
import 'import_preview_dialog.dart';

/// Import/restore transaksi dari file CSV backup Ledgex.
class ImportCsvTile extends ConsumerWidget {
  const ImportCsvTile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final busy = ref.watch(csvImporterProvider).isLoading;

    return ListTile(
      leading: const Icon(Icons.file_upload_outlined),
      title: const Text('Import CSV (restore)'),
      subtitle: const Text(
        'Dari file hasil Export CSV. Transaksi yang sudah ada dilewati',
      ),
      trailing: busy
          ? const SizedBox.square(
              dimension: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : const Icon(Icons.chevron_right),
      enabled: !busy,
      onTap: () => _import(context, ref),
    );
  }

  Future<void> _import(BuildContext context, WidgetRef ref) async {
    final messenger = ScaffoldMessenger.of(context);
    void say(String message) => messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));

    final importer = ref.read(csvImporterProvider.notifier);
    final prepared = await importer.prepare();
    if (!context.mounted) return;

    switch (prepared) {
      case ImportCancelled():
        return;
      case ImportUnreadable(:final message):
        await showDialog<void>(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('File tidak bisa diimport'),
            content: Text(message),
            actions: [
              FilledButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('OK'),
              ),
            ],
          ),
        );
      case ImportReady(:final preview) when preview.total == 0:
        say('File tidak berisi transaksi');
      case ImportReady(:final preview) when !preview.hasChanges:
        say('Semua transaksi di file sudah ada');
      case ImportReady(:final rows, :final preview):
        if (!await ImportPreviewDialog.show(context, preview)) return;
        final done = await importer.apply(rows);
        say(
          done == null
              ? 'Import gagal, tidak ada data yang diubah'
              : '${done.newCount} transaksi diimport',
        );
    }
  }
}
