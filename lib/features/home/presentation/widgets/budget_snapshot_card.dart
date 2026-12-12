import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/router.dart';
import '../../../../app/theme/app_theme.dart';
import '../../../../core/domain/budget_progress.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/widgets/budget_status_line.dart';
import '../../../../core/widgets/category_icon.dart';
import '../../../../core/widgets/meter_bar.dart';
import '../../../budget/domain/budget.dart';
import '../home_l10n.dart';

/// Ringkasan budget di Beranda: budget total + kategori yang hampir habis
/// atau terlampaui. Hanya tampil jika bulan itu punya budget.
class BudgetSnapshotCard extends StatelessWidget {
  const BudgetSnapshotCard({super.key, required this.budget});

  /// Maksimal kategori bermasalah yang ditampilkan.
  static const maxAlerts = 3;

  final MonthlyBudget budget;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final total = budget.total;
    final alerts = [
      for (final b in budget.categories)
        if (b.progress.level != BudgetLevel.safe) b,
    ]..sort((a, b) => b.progress.ratio.compareTo(a.progress.ratio));
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );

    return Card(
      color: theme.colorScheme.surfaceContainerLow,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 12, 12, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Budget',
                    style: theme.textTheme.titleMedium?.withWeight(
                      FontWeight.w600,
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () => context.go(AppRoutes.budget),
                  child: Text(context.l10n.view),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (total != null) ...[
                    Text.rich(
                      TextSpan(
                        text: context.l10n.spentPrefix,
                        children: [
                          TextSpan(
                            text: CurrencyFormatter.rupiah(total.spent),
                            style: theme.textTheme.bodyMedium?.withWeight(
                              FontWeight.w600,
                            ),
                          ),
                          TextSpan(
                            text: context.l10n.ofAmount(
                              CurrencyFormatter.rupiah(total.limit),
                            ),
                          ),
                        ],
                      ),
                      style: theme.textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 8),
                    MeterBar(
                      fraction: total.progress.ratio,
                      color: total.progress.seriesColor(context),
                    ),
                    const SizedBox(height: 6),
                    BudgetStatusLine(progress: total.progress),
                  ],
                  if (alerts.isNotEmpty) ...[
                    if (total != null) const SizedBox(height: 12),
                    for (final b in alerts.take(maxAlerts))
                      Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: Row(
                          children: [
                            CategoryIcon(
                              b.categoryIcon ?? CategoryIcons.fallbackKey,
                              size: 28,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    b.categoryName ?? '-',
                                    style: theme.textTheme.bodyMedium,
                                  ),
                                  BudgetStatusLine(progress: b.progress),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    if (alerts.length > maxAlerts)
                      Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: Text(
                          context.l10n.moreCategoriesNeedAttention(
                            alerts.length - maxAlerts,
                          ),
                          style: muted,
                        ),
                      ),
                  ] else if (budget.categories.isNotEmpty)
                    Padding(
                      padding: EdgeInsets.only(top: total == null ? 0 : 10),
                      child: Text(
                        context.l10n.allCategoryBudgetsSafe,
                        style: muted,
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
