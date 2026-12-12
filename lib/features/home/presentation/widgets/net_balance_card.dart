import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_theme.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/widgets/app_icons.dart';
import '../../../../core/widgets/ring_meter.dart';
import '../../../transactions/domain/monthly_summary.dart';
import '../home_l10n.dart';

/// Grafik selisih: cincin menunjukkan porsi pemasukan yang sudah terpakai
/// untuk pengeluaran; selisih (pemasukan − pengeluaran) di tengahnya.
class NetBalanceCard extends StatelessWidget {
  const NetBalanceCard({super.key, required this.summary});

  final MonthlySummary summary;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final finance = context.financeColors;
    final ratio = summary.spentRatio;

    // Biru (primary) saat masih dalam batas; merah (+ ikon & teks) saat defisit.
    final deficit = summary.net < 0;
    final ringColor = deficit ? finance.expense : scheme.primary;
    final ringValue = switch (ratio) {
      null => summary.expense > 0 ? 1.0 : 0.0,
      final r => r,
    };

    final l10n = context.l10n;
    final (IconData icon, String caption) = switch (ratio) {
      _ when summary.isEmpty => (AppIcons.info, l10n.nothingThisMonth),
      null => (AppIcons.warning, l10n.noIncomeAllDeficit),
      final r when r > 1 => (
        AppIcons.warning,
        l10n.expensesExceedIncome(_percent(r - 1)),
      ),
      final r => (AppIcons.breakdown, l10n.incomeUsed(_percent(r))),
    };

    return Card(
      color: scheme.surfaceContainerLow,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.netThisMonth,
              style: theme.textTheme.titleMedium?.withWeight(FontWeight.w600),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                RingMeter(
                  value: ringValue,
                  color: ringColor,
                  semanticLabel: caption,
                  child: FittedBox(
                    child: Column(
                      children: [
                        Text(l10n.netLabel, style: theme.textTheme.labelMedium),
                        Text(
                          CurrencyFormatter.signed(summary.net),
                          style: theme.textTheme.titleMedium?.withWeight(
                            FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _LegendRow(
                        color: finance.income,
                        icon: AppIcons.income,
                        label: l10n.incomeLabel,
                        amount: summary.income,
                      ),
                      const SizedBox(height: 16),
                      _LegendRow(
                        color: finance.expense,
                        icon: AppIcons.expense,
                        label: l10n.expenseLabel,
                        amount: summary.expense,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Icon(
                  icon,
                  size: 18,
                  color: deficit ? finance.expense : scheme.onSurfaceVariant,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    caption,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  static String _percent(double value) => '${(value * 100).round()}%';
}

/// Penanda warna + ikon arah + label + nominal. Teks memakai warna teks
/// biasa; warna seri hanya di penanda.
class _LegendRow extends StatelessWidget {
  const _LegendRow({
    required this.color,
    required this.icon,
    required this.label,
    required this.amount,
  });

  final Color color;
  final IconData icon;
  final String label;
  final int amount;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircleAvatar(
          radius: 12,
          backgroundColor: color,
          child: Icon(icon, size: 14, color: Colors.white),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: theme.textTheme.labelMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: Text(
                  CurrencyFormatter.rupiah(amount),
                  style: theme.textTheme.titleMedium?.withWeight(
                    FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
