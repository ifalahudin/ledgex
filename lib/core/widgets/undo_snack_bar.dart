import 'package:material_ui/material_ui.dart';

/// Lama SnackBar undo tampil sebelum hilang sendiri.
const undoSnackBarDuration = Duration(seconds: 5);

/// Menampilkan SnackBar dengan tombol "Urungkan" yang hilang otomatis
/// setelah [undoSnackBarDuration].
///
/// [messenger] diambil sebelum halaman ditutup, agar SnackBar tetap bisa
/// tampil setelah `pop`.
void showUndoSnackBar(
  ScaffoldMessengerState messenger, {
  required String message,
  required VoidCallback onUndo,

  /// Teks tombol, misal `context.l10n.undo`.
  required String label,
}) {
  messenger
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(message),
        duration: undoSnackBarDuration,
        // SnackBar ber-aksi defaultnya menetap sampai ditutup; kita ingin
        // tetap hilang sendiri.
        persist: false,
        action: SnackBarAction(label: label, onPressed: onUndo),
      ),
    );
}
