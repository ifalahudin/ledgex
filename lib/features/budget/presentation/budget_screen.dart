import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/router.dart';
import '../../../app/theme/app_theme.dart';
import '../../../core/l10n/app_l10n.dart';
import '../../../core/providers/selected_month_provider.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../core/utils/month_range.dart';
import '../../../core/widgets/app_icons.dart';
import '../../../core/widgets/blur_app_bar.dart';
import '../../../core/widgets/month_navigator.dart';
import '../domain/budget.dart';
import 'budget_l10n.dart';
import 'budget_providers.dart';
import 'widgets/budget_category_tile.dart';
import 'widgets/budget_empty_state.dart';
import 'widgets/budget_total_card.dart';

/// Tab Budget: budget total & per kategori untuk bulan terpilih.
class BudgetScreen extends ConsumerWidget {
  const BudgetScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final month = ref.watch(selectedMonthProvider);
    final monthNotifier = ref.read(selectedMonthProvider.notifier);
    final budget = ref.watch(monthlyBudgetProvider);
    final previousCount = ref.watch(previousMonthBudgetCountProvider);
    final l10n = context.l10n;

    final Widget content;
    if (budget.hasError || previousCount.hasError) {
      content = Center(child: Text(l10n.budgetLoadError));
    } else if ((budget.value, previousCount.value) case (
      final b?,
      final prev?,
    )) {
      content = b.isEmpty
          ? BudgetEmptyState(month: month, previousMonthCount: prev)
          : _BudgetList(budget: b);
    } else {
      content = const Center(child: CircularProgressIndicator());
    }

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: BlurAppBar(
        title: Text(l10n.budgetTitle),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(48),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: MonthNavigator(
              month: month,
              onPrevious: monthNotifier.previous,
              onNext: month == MonthRange.current() ? null : monthNotifier.next,
            ),
          ),
        ),
      ),
      body: content,
    );
  }
}

class _BudgetList extends StatelessWidget {
  const _BudgetList({required this.budget});

  final MonthlyBudget budget;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final total = budget.total;
    final l10n = context.l10n;
    final muted = theme.textTheme.bodyMedium?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );

    return ListView(
      // Ruang bawah untuk FAB & floating nav bar (lihat AppShell).
      padding: EdgeInsets.fromLTRB(
        16,
        MediaQuery.paddingOf(context).top + 4,
        16,
        MediaQuery.paddingOf(context).bottom + 88,
      ),
      children: [
        if (total != null)
          BudgetTotalCard(
            budget: total,
            onTap: () => context.push(AppRoutes.editBudget(total.id)),
          )
        else
          Card(
            color: theme.colorScheme.surfaceContainerLow,
            child: ListTile(
              contentPadding: const EdgeInsets.fromLTRB(20, 8, 12, 8),
              title: Text(l10n.noTotalBudget),
              subtitle: Text(l10n.totalBudgetHint),
              trailing: TextButton(
                onPressed: () => context.push(AppRoutes.newTotalBudget),
                child: Text(l10n.setUp),
              ),
            ),
          ),
        const SizedBox(height: 12),
        Card(
          color: theme.colorScheme.surfaceContainerLow,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: Text(
                    l10n.perCategory,
                    style: theme.textTheme.titleMedium?.withWeight(
                      FontWeight.w600,
                    ),
                  ),
                ),
                if (total != null)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(4, 4, 4, 0),
                    child: Text(
                      l10n.allocated(
                        CurrencyFormatter.rupiah(budget.allocated),
                        CurrencyFormatter.rupiah(total.limit),
                      ),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                if (budget.overAllocated)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(4, 8, 4, 0),
                    child: Row(
                      children: [
                        Icon(
                          AppIcons.info,
                          size: 16,
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            l10n.overAllocated,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                const SizedBox(height: 8),
                if (budget.categories.isEmpty)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(4, 0, 4, 12),
                    child: Text(l10n.noCategoryBudgets, style: muted),
                  ),
                for (final b in budget.categories)
                  BudgetCategoryTile(
                    budget: b,
                    onTap: () => context.push(AppRoutes.editBudget(b.id)),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
