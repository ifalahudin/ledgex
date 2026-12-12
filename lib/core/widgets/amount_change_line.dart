import 'package:material_ui/material_ui.dart';

import '../../app/theme/app_theme.dart';
import '../domain/amount_change.dart';
import '../l10n/app_l10n.dart';
import '../l10n/common_l10n.dart';
import '../utils/currency_formatter.dart';
import '../utils/percent_formatter.dart';
import 'app_icons.dart';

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
    final l10n = context.l10n;

    final (icon, color, text) = switch (change.direction) {
      ChangeDirection.up => (
        AppIcons.increase,
        context.financeColors.expense,
        l10n.changeUp(amount, percent),
      ),
      ChangeDirection.down => (
        AppIcons.decrease,
        muted,
        l10n.changeDown(amount, percent),
      ),
      ChangeDirection.same => (
        AppIcons.unchanged,
        muted,
        change.isEmpty ? l10n.noExpenses : l10n.changeSame(percent),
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
