import 'package:material_ui/material_ui.dart';

import '../l10n/app_l10n.dart';
import '../l10n/common_l10n.dart';
import 'app_icons.dart';

/// Dialog konfirmasi hapus: judul `Hapus "<itemName>"?` dengan tombol
/// Batal / Hapus (merah).
class ConfirmDeleteDialog extends StatelessWidget {
  const ConfirmDeleteDialog({
    super.key,
    required this.itemName,
    required this.message,
  });

  final String itemName;
  final String message;

  /// Mengembalikan `true` jika user menekan Hapus.
  static Future<bool> show(
    BuildContext context, {
    required String itemName,
    required String message,
  }) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (_) => ConfirmDeleteDialog(itemName: itemName, message: message),
    );
    return result ?? false;
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final l10n = context.l10n;

    return AlertDialog(
      icon: const Icon(AppIcons.delete),
      title: Text(l10n.deleteTitle(itemName)),
      content: Text(message),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: scheme.error,
            foregroundColor: scheme.onError,
          ),
          onPressed: () => Navigator.of(context).pop(true),
          child: Text(l10n.delete),
        ),
      ],
    );
  }
}
