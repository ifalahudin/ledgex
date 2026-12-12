import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_theme.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/widgets/budget_status_line.dart';
import '../../../../core/widgets/ring_meter.dart';
import '../../domain/budget.dart';

/// Budget total bulanan: cincin pemakaian dengan sisa di tengahnya.
class BudgetTotalCard extends StatelessWidget {
  const BudgetTotalCard({super.key, required this.budget, this.onTap});

  final Budget budget;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final progress = budget.progress;
    final exceeded = progress.remaining < 0;

    return Card(
      color: theme.colorScheme.surfaceContainerLow,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Budget Total',
                      style: theme.textTheme.titleMedium?.withWeight(
                        FontWeight.w600,
                      ),
                    ),
                  ),
                  Icon(
                    Icons.edit_outlined,
                    size: 18,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  RingMeter(
                    value: progress.ratio,
                    color: progress.seriesColor(context),
                    semanticLabel:
                        'Budget terpakai ${(progress.ratio * 100).floor()}%',
                    child: FittedBox(
                      child: Column(
                        children: [
                          Text(
                            exceeded ? 'Lebih' : 'Sisa',
                            style: theme.textTheme.labelMedium,
                          ),
                          Text(
                            CurrencyFormatter.rupiah(
                              exceeded
                                  ? progress.overspent
                                  : progress.remaining,
                            ),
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
                        _Figure(label: 'Budget', amount: budget.limit),
                        const SizedBox(height: 16),
                        _Figure(label: 'Terpakai', amount: budget.spent),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              BudgetStatusLine(progress: progress),
            ],
          ),
        ),
      ),
    );
  }
}

class _Figure extends StatelessWidget {
  const _Figure({required this.label, required this.amount});

  final String label;
  final int amount;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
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
            style: theme.textTheme.titleMedium?.withWeight(FontWeight.w600),
          ),
        ),
      ],
    );
  }
}
