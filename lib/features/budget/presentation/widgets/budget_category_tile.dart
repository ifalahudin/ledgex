import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_theme.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/l10n/common_l10n.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/widgets/budget_status_line.dart';
import '../../../../core/widgets/category_icon.dart';
import '../../../../core/widgets/meter_bar.dart';
import '../../domain/budget.dart';
import '../budget_l10n.dart';

/// Satu budget kategori: nama, terpakai/batas, progress bar, dan status.
class BudgetCategoryTile extends StatelessWidget {
  const BudgetCategoryTile({super.key, required this.budget, this.onTap});

  final Budget budget;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final progress = budget.progress;
    final name = budget.categoryName ?? '-';
    final l10n = context.l10n;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CategoryIcon(
              budget.categoryIcon ?? CategoryIcons.fallbackKey,
              size: 36,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  LayoutBuilder(
                    builder: (context, constraints) => Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                budget.categoryDeleted
                                    ? '$name ${l10n.deletedSuffix}'
                                    : name,
                                style: theme.textTheme.bodyLarge,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              Text(
                                l10n.budgetLimit(
                                  CurrencyFormatter.rupiah(budget.limit),
                                ),
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: theme.colorScheme.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        // Nominal terpakai maksimal 60% lebar; mengecil
                        // (bukan overflow) jika angkanya sangat panjang.
                        ConstrainedBox(
                          constraints: BoxConstraints(
                            maxWidth: constraints.maxWidth * 0.6,
                          ),
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            alignment: Alignment.centerRight,
                            child: Text(
                              CurrencyFormatter.rupiah(budget.spent),
                              style: theme.textTheme.titleSmall
                                  ?.withWeight(FontWeight.w600)
                                  .copyWith(
                                    fontFeatures: const [
                                      FontFeature.tabularFigures(),
                                    ],
                                  ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  MeterBar(
                    fraction: progress.ratio,
                    color: progress.seriesColor(context),
                  ),
                  const SizedBox(height: 6),
                  BudgetStatusLine(progress: progress),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
