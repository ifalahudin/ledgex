import 'package:material_ui/material_ui.dart';

import '../../app/theme/app_theme.dart';
import '../domain/finance_enums.dart';
import '../utils/currency_formatter.dart';
import 'app_icons.dart';
import 'category_icon.dart';

/// Satu baris transaksi. Menerima data mentah (bukan entity fitur) agar bisa
/// dipakai di Beranda maupun daftar Transaksi.
///
/// - Judul: nama kategori, atau "Transfer".
/// - Subjudul: nama akun (+ catatan), atau "Asal → Tujuan" untuk transfer.
/// - Nominal: `+Rp` biru untuk pemasukan, `-Rp` merah untuk pengeluaran,
///   tanpa tanda untuk transfer.
class TransactionTile extends StatelessWidget {
  const TransactionTile({
    super.key,
    required this.type,
    required this.amount,
    required this.accountName,
    this.toAccountName,
    this.categoryName,
    this.categoryIcon,
    this.note,
    this.onTap,
    this.framed = true,
  });

  final TransactionType type;
  final int amount;
  final String accountName;
  final String? toAccountName;
  final String? categoryName;
  final String? categoryIcon;
  final String? note;
  final VoidCallback? onTap;

  /// `true`: dibungkus Card sendiri. `false`: untuk dipakai di dalam Card lain.
  final bool framed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final finance = context.financeColors;
    final isTransfer = type == TransactionType.transfer;

    final (amountText, amountColor) = switch (type) {
      TransactionType.income => (
        CurrencyFormatter.signed(amount),
        finance.income,
      ),
      TransactionType.expense => (
        CurrencyFormatter.signed(-amount),
        finance.expense,
      ),
      TransactionType.transfer => (
        CurrencyFormatter.rupiah(amount),
        theme.colorScheme.onSurfaceVariant,
      ),
    };

    // Google Sans Flex tidak punya glyph panah (→), jadi pakai ikon.
    final subtitle = isTransfer
        ? TextSpan(
            children: [
              TextSpan(text: accountName),
              const WidgetSpan(
                alignment: PlaceholderAlignment.middle,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4),
                  child: Icon(AppIcons.transferTo, size: 14),
                ),
              ),
              TextSpan(text: toAccountName ?? '-'),
            ],
          )
        : TextSpan(text: [accountName, ?note].join(' · '));

    final tile = ListTile(
      onTap: onTap,
      contentPadding: framed ? null : EdgeInsets.zero,
      leading: isTransfer
          ? CircleAvatar(
              backgroundColor: theme.colorScheme.surfaceContainerHighest,
              foregroundColor: theme.colorScheme.onSurface,
              child: const Icon(AppIcons.transfer),
            )
          : CategoryIcon(categoryIcon ?? CategoryIcons.fallbackKey),
      title: Text(
        isTransfer ? 'Transfer' : (categoryName ?? '-'),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: Text.rich(
        subtitle,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: Text(
        amountText,
        style: theme.textTheme.titleSmall
            ?.withWeight(FontWeight.w600)
            .copyWith(
              color: amountColor,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
      ),
    );

    if (!framed) return tile;
    return Card(
      color: theme.colorScheme.surfaceContainerLow,
      clipBehavior: Clip.antiAlias,
      child: tile,
    );
  }
}
