import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/l10n/common_l10n.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../domain/csv_import.dart';
import '../settings_l10n.dart';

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
    final l10n = context.l10n;
    final muted = theme.textTheme.bodyMedium?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    final accounts = [
      for (final a in preview.newAccounts)
        '${a.name} (${l10n.initialBalanceOf(CurrencyFormatter.rupiah(a.initialBalance))})',
    ];
    final categories = [
      for (final c in preview.newCategories)
        '${c.name} (${l10n.categoryType(c.type)})',
    ];

    return AlertDialog(
      title: Text(l10n.importPreviewTitle),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.newTransactions(preview.newCount),
              style: theme.textTheme.bodyLarge,
            ),
            if (preview.duplicateCount > 0) ...[
              const SizedBox(height: 8),
              Text(
                l10n.duplicatesSkipped(preview.duplicateCount),
                style: muted,
              ),
            ],
            if (accounts.isNotEmpty) ...[
              const SizedBox(height: 16),
              Text(l10n.newAccountsLabel, style: muted),
              const SizedBox(height: 4),
              Text(accounts.join('\n')),
            ],
            if (categories.isNotEmpty) ...[
              const SizedBox(height: 16),
              Text(l10n.newCategoriesLabel, style: muted),
              const SizedBox(height: 4),
              Text(categories.join(', ')),
            ],
            const SizedBox(height: 16),
            Text(l10n.existingUnchanged, style: muted),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(true),
          child: Text(l10n.importAction),
        ),
      ],
    );
  }
}
