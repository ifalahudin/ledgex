import 'package:material_ui/material_ui.dart';

import '../../app/theme/app_theme.dart';
import '../utils/currency_formatter.dart';

/// Menampilkan nominal Rupiah. Nominal negatif otomatis berwarna merah.
class AmountText extends StatelessWidget {
  const AmountText(
    this.amount, {
    super.key,
    this.style,
    this.highlightNegative = true,
  });

  final int amount;
  final TextStyle? style;

  /// Jika `false`, nominal negatif memakai warna dari [style] (misal di atas
  /// latar gelap yang membuat merah sulit terbaca).
  final bool highlightNegative;

  @override
  Widget build(BuildContext context) {
    final base = style ?? const TextStyle();
    final negative = highlightNegative && amount < 0;
    return Text(
      CurrencyFormatter.rupiah(amount),
      style: base.copyWith(
        color: negative ? context.financeColors.expense : base.color,
        fontFeatures: const [FontFeature.tabularFigures()],
      ),
    );
  }
}
