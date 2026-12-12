import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_theme.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/widgets/category_icon.dart';
import '../../../../core/widgets/meter_bar.dart';
import '../../../transactions/domain/monthly_summary.dart';
import '../home_l10n.dart';

/// Grafik rincian per kategori: daftar meter (nama, bar, nominal per baris),
/// urut dari terbesar, satu warna. Maksimal 5 baris; sisanya digabung.
class CategoryBreakdownCard extends StatelessWidget {
  const CategoryBreakdownCard({
    super.key,
    required this.title,
    required this.totals,
    required this.total,
    required this.color,
    required this.emptyText,
  });

  final String title;

  /// Urut dari nominal terbesar.
  final List<CategoryTotal> totals;
  final int total;

  /// Warna seri (biru pemasukan / merah pengeluaran).
  final Color color;
  final String emptyText;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final rows = foldCategoryTotals(totals);

    return Card(
      color: theme.colorScheme.surfaceContainerLow,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: theme.textTheme.titleMedium?.withWeight(
                      FontWeight.w600,
                    ),
                  ),
                ),
                Text(
                  CurrencyFormatter.rupiah(total),
                  style: theme.textTheme.titleMedium?.withWeight(
                    FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            if (rows.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Text(
                  emptyText,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            for (final (i, row) in rows.indexed) ...[
              if (i > 0) const SizedBox(height: 14),
              _MeterRow(total: row, sum: total, color: color),
            ],
          ],
        ),
      ),
    );
  }
}

class _MeterRow extends StatelessWidget {
  const _MeterRow({
    required this.total,
    required this.sum,
    required this.color,
  });

  final CategoryTotal total;
  final int sum;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final fraction = sum == 0 ? 0.0 : total.amount / sum;
    final name = total.isOther
        ? context.l10n.otherCategories(total.otherCount)
        : total.name;

    return Row(
      children: [
        CategoryIcon(total.icon, size: 32),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text.rich(
                      TextSpan(
                        text: name,
                        children: [
                          TextSpan(
                            text: '  ${(fraction * 100).round()}%',
                            style: TextStyle(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                      style: theme.textTheme.bodyMedium,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    CurrencyFormatter.rupiah(total.amount),
                    style: theme.textTheme.bodyMedium
                        ?.withWeight(FontWeight.w600)
                        .copyWith(
                          fontFeatures: const [FontFeature.tabularFigures()],
                        ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              MeterBar(fraction: fraction, color: color),
            ],
          ),
        ),
      ],
    );
  }
}
