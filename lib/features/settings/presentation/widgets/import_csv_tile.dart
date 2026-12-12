import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/l10n/common_l10n.dart';
import '../../../../core/widgets/app_icons.dart';
import '../../domain/csv_import.dart';
import '../backup_providers.dart';
import '../settings_l10n.dart';
import 'import_preview_dialog.dart';

/// Import/restore akun & transaksi dari file CSV backup Ledgex.
class ImportCsvTile extends ConsumerWidget {
  const ImportCsvTile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final busy = ref.watch(csvImporterProvider).isLoading;
    final l10n = context.l10n;

    return ListTile(
      leading: const Icon(AppIcons.importFile),
      title: Text(l10n.importTitle),
      subtitle: Text(l10n.importSubtitle),
      trailing: busy
          ? const SizedBox.square(
              dimension: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : const Icon(AppIcons.next),
      enabled: !busy,
      onTap: () => _import(context, ref),
    );
  }

  Future<void> _import(BuildContext context, WidgetRef ref) async {
    final messenger = ScaffoldMessenger.of(context);
    final l10n = context.l10n;
    void say(String message) => messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));

    final importer = ref.read(csvImporterProvider.notifier);
    final prepared = await importer.prepare(dialogTitle: l10n.pickBackupFile);
    if (!context.mounted) return;

    switch (prepared) {
      case ImportCancelled():
        return;
      case ImportUnreadable():
        await _showProblem(context, l10n.fileCannotBeOpened);
      case ImportInvalid(:final error):
        await _showProblem(context, l10n.csvError(error));
      case ImportReady(:final preview) when preview.isEmpty:
        say(l10n.fileHasNoTransactions);
      case ImportReady(:final preview) when !preview.hasChanges:
        say(l10n.allTransactionsExist);
      case ImportReady(:final backup, :final preview):
        if (!await ImportPreviewDialog.show(context, preview)) return;
        final done = await importer.apply(backup);
        say(done == null ? l10n.importFailed : l10n.imported(done.newCount));
    }
  }

  Future<void> _showProblem(BuildContext context, String message) {
    final l10n = context.l10n;
    return showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.importUnreadableTitle),
        content: Text(message),
        actions: [
          FilledButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(l10n.ok),
          ),
        ],
      ),
    );
  }
}
