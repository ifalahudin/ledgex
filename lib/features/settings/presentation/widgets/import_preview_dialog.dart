import 'package:material_ui/material_ui.dart';

import '../../../../core/utils/finance_labels.dart';
import '../../domain/csv_import.dart';

/// Ringkasan import sebelum disetujui. Mengembalikan `true` jika user
/// menekan "Import".
class ImportPreviewDialog extends StatelessWidget {
  const ImportPreviewDialog({super.key, required this.preview});

  final ImportPreview preview;

  static Future<bool> show(BuildContext context, ImportPreview preview) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => ImportPreviewDialog(preview: preview),
    );
    return confirmed ?? false;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final muted = theme.textTheme.bodyMedium?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    final accounts = preview.newAccounts;
    final categories = [
      for (final c in preview.newCategories) '${c.name} (${c.type.label})',
    ];

    return AlertDialog(
      title: const Text('Import transaksi?'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${preview.newCount} transaksi baru akan ditambahkan.',
              style: theme.textTheme.bodyLarge,
            ),
            if (preview.duplicateCount > 0) ...[
              const SizedBox(height: 8),
              Text(
                '${preview.duplicateCount} transaksi dilewati karena sudah '
                'ada.',
                style: muted,
              ),
            ],
            if (accounts.isNotEmpty) ...[
              const SizedBox(height: 16),
              Text('Akun baru (saldo awal Rp0):', style: muted),
              const SizedBox(height: 4),
              Text(accounts.join(', ')),
            ],
            if (categories.isNotEmpty) ...[
              const SizedBox(height: 16),
              Text('Kategori baru:', style: muted),
              const SizedBox(height: 4),
              Text(categories.join(', ')),
            ],
            const SizedBox(height: 16),
            Text('Transaksi yang sudah ada tidak diubah.', style: muted),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: const Text('Batal'),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(true),
          child: const Text('Import'),
        ),
      ],
    );
  }
}
