import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_theme.dart';
import '../../../../core/domain/amount_change.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/widgets/amount_change_line.dart';
import '../../../../core/widgets/meter_bar.dart';
import '../recap_l10n.dart';

/// Total pengeluaran bulan ini vs bulan lalu: angka utama, perubahan,
/// dan dua bar berskala sama.
class RecapTotalCard extends StatelessWidget {
  const RecapTotalCard({
    super.key,
    required this.change,
    required this.currentLabel,
    required this.previousLabel,
  });

  final AmountChange change;
  final String currentLabel;
  final String previousLabel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final max = change.current > change.previous
        ? change.current
        : change.previous;
    double fraction(int v) => max == 0 ? 0 : v / max;

    return Card(
      color: theme.colorScheme.surfaceContainerLow,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.l10n.expensesIn(currentLabel),
              style: theme.textTheme.titleMedium?.withWeight(FontWeight.w600),
            ),
            const SizedBox(height: 4),
            Text(
              CurrencyFormatter.rupiah(change.current),
              style: theme.textTheme.headlineMedium?.withWeight(
                FontWeight.w700,
              ),
            ),
            const SizedBox(height: 4),
            AmountChangeLine(change: change, style: theme.textTheme.bodyMedium),
            const SizedBox(height: 20),
            _BarRow(
              label: currentLabel,
              amount: change.current,
              fraction: fraction(change.current),
              color: context.financeColors.expense,
            ),
            const SizedBox(height: 12),
            _BarRow(
              label: previousLabel,
              amount: change.previous,
              fraction: fraction(change.previous),
              color: theme.colorScheme.outline,
            ),
          ],
        ),
      ),
    );
  }
}

class _BarRow extends StatelessWidget {
  const _BarRow({
    required this.label,
    required this.amount,
    required this.fraction,
    required this.color,
  });

  final String label;
  final int amount;
  final double fraction;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
            Text(
              CurrencyFormatter.rupiah(amount),
              style: theme.textTheme.bodyMedium?.withWeight(FontWeight.w600),
            ),
          ],
        ),
        const SizedBox(height: 6),
        MeterBar(fraction: fraction, color: color),
      ],
    );
  }
}
