import 'package:material_ui/material_ui.dart';

import '../../app/theme/app_theme.dart';
import '../domain/amount_change.dart';
import '../utils/currency_formatter.dart';
import '../utils/percent_formatter.dart';

/// Ikon panah + teks perubahan pengeluaran, misal
/// "Naik Rp588.000 (+21%)" atau "Turun Rp120.000 (-12%)".
///
/// Kenaikan pengeluaran ditandai merah (pengeluaran); penurunan memakai
/// warna netral. Arah selalu juga tertulis (Naik/Turun) dan ada ikonnya,
/// jadi tidak bergantung pada warna. Jika bulan lalu 0, persen = "—".
class AmountChangeLine extends StatelessWidget {
  const AmountChangeLine({super.key, required this.change, this.style});

  final AmountChange change;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final muted = theme.colorScheme.onSurfaceVariant;
    final amount = CurrencyFormatter.rupiah(change.difference.abs());
    final percent = PercentFormatter.change(change.ratio);

    final (icon, color, text) = switch (change.direction) {
      ChangeDirection.up => (
        Icons.arrow_upward,
        context.financeColors.expense,
        'Naik $amount ($percent)',
      ),
      ChangeDirection.down => (
        Icons.arrow_downward,
        muted,
        'Turun $amount ($percent)',
      ),
      ChangeDirection.same => (
        Icons.remove,
        muted,
        change.isEmpty ? 'Tidak ada pengeluaran' : 'Sama ($percent)',
      ),
    };

    return Row(
      children: [
        Icon(icon, size: 16, color: color),
        const SizedBox(width: 4),
        Expanded(
          child: Text(
            text,
            style: (style ?? theme.textTheme.bodySmall)?.copyWith(color: muted),
          ),
        ),
      ],
    );
  }
}
