import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../backup_providers.dart';

/// Tombol export semua transaksi ke CSV, lalu buka share sheet.
class ExportCsvTile extends ConsumerWidget {
  const ExportCsvTile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final exporting = ref.watch(csvExporterProvider).isLoading;

    return ListTile(
      leading: const Icon(Icons.file_download_outlined),
      title: const Text('Export CSV (backup)'),
      subtitle: const Text(
        'Semua transaksi, bisa dibuka di Excel / Google Sheets',
      ),
      trailing: exporting
          ? const SizedBox.square(
              dimension: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : const Icon(Icons.chevron_right),
      enabled: !exporting,
      onTap: () => _export(context, ref),
    );
  }

  Future<void> _export(BuildContext context, WidgetRef ref) async {
    final messenger = ScaffoldMessenger.of(context);
    final count = await ref.read(csvExporterProvider.notifier).export();
    final message = switch (count) {
      null => 'Export gagal, silakan coba lagi',
      0 => 'Belum ada transaksi untuk diexport',
      final n => '$n transaksi diexport',
    };
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }
}
