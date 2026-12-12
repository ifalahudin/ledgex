import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_theme.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/widgets/amount_change_line.dart';
import '../../../../core/widgets/category_icon.dart';
import '../../../../core/widgets/meter_bar.dart';
import '../../domain/expense_recap.dart';
import '../recap_l10n.dart';
import 'recap_legend.dart';

/// Perbandingan per kategori: dua bar (bulan ini & bulan lalu) per baris,
/// semua baris memakai skala yang sama.
class RecapCategoryCard extends StatelessWidget {
  const RecapCategoryCard({
    super.key,
    required this.recap,
    required this.currentLabel,
    required this.previousLabel,
  });

  final ExpenseRecap recap;
  final String currentLabel;
  final String previousLabel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final currentColor = context.financeColors.expense;
    final previousColor = theme.colorScheme.outline;
    final max = recap.maxCategoryAmount;
    double fraction(int v) => max == 0 ? 0 : v / max;

    return Card(
      color: theme.colorScheme.surfaceContainerLow,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.l10n.recapPerCategory,
              style: theme.textTheme.titleMedium?.withWeight(FontWeight.w600),
            ),
            const SizedBox(height: 8),
            RecapLegend(
              currentLabel: currentLabel,
              currentColor: currentColor,
              previousLabel: previousLabel,
              previousColor: previousColor,
            ),
            const SizedBox(height: 8),
            if (recap.categories.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Text(
                  context.l10n.noExpensesBothMonths,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            for (final c in recap.categories)
              Padding(
                padding: const EdgeInsets.only(top: 14),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CategoryIcon(c.icon, size: 32),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  c.name,
                                  style: theme.textTheme.bodyMedium,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                CurrencyFormatter.rupiah(c.change.current),
                                style: theme.textTheme.bodyMedium?.withWeight(
                                  FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          MeterBar(
                            fraction: fraction(c.change.current),
                            color: currentColor,
                            height: 6,
                          ),
                          const SizedBox(height: 3),
                          MeterBar(
                            fraction: fraction(c.change.previous),
                            color: previousColor,
                            height: 6,
                          ),
                          const SizedBox(height: 6),
                          AmountChangeLine(change: c.change),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
