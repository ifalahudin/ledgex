import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/widgets/app_icons.dart';
import '../backup_providers.dart';
import '../settings_l10n.dart';

/// Tombol export semua akun & transaksi ke CSV, lalu buka share sheet.
class ExportCsvTile extends ConsumerWidget {
  const ExportCsvTile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final exporting = ref.watch(csvExporterProvider).isLoading;
    final l10n = context.l10n;

    return ListTile(
      leading: const Icon(AppIcons.exportFile),
      title: Text(l10n.exportTitle),
      subtitle: Text(l10n.exportSubtitle),
      trailing: exporting
          ? const SizedBox.square(
              dimension: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : const Icon(AppIcons.next),
      enabled: !exporting,
      onTap: () => _export(context, ref),
    );
  }

  Future<void> _export(BuildContext context, WidgetRef ref) async {
    final messenger = ScaffoldMessenger.of(context);
    final l10n = context.l10n;
    final count = await ref
        .read(csvExporterProvider.notifier)
        .export(subject: l10n.shareSubject);
    final message = switch (count) {
      null => l10n.exportFailed,
      0 => l10n.nothingToExport,
      final n => l10n.exported(n),
    };
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }
}
