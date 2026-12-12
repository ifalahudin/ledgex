import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/router.dart';
import '../../../app/theme/app_theme.dart';
import '../../../core/providers/selected_month_provider.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../core/utils/month_range.dart';
import '../../../core/widgets/month_navigator.dart';
import '../domain/budget.dart';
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

    final Widget content;
    if (budget.hasError || previousCount.hasError) {
      content = const Center(child: Text('Gagal memuat budget'));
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
      appBar: AppBar(title: const Text('Budget')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: MonthNavigator(
              month: month,
              onPrevious: monthNotifier.previous,
              onNext: month == MonthRange.current() ? null : monthNotifier.next,
            ),
          ),
          Expanded(child: content),
        ],
      ),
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
    final muted = theme.textTheme.bodyMedium?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );

    return ListView(
      // Ruang bawah untuk FAB & floating nav bar (lihat AppShell).
      padding: EdgeInsets.fromLTRB(
        16,
        4,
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
              title: const Text('Belum ada budget total'),
              subtitle: const Text('Batas semua pengeluaran bulan ini.'),
              trailing: TextButton(
                onPressed: () => context.push(AppRoutes.newTotalBudget),
                child: const Text('Atur'),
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
                    'Per Kategori',
                    style: theme.textTheme.titleMedium?.withWeight(
                      FontWeight.w600,
                    ),
                  ),
                ),
                if (total != null)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(4, 4, 4, 0),
                    child: Text(
                      'Dialokasikan ${CurrencyFormatter.rupiah(budget.allocated)} '
                      'dari ${CurrencyFormatter.rupiah(total.limit)}',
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
                          Icons.info_outline,
                          size: 16,
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            'Jumlah budget kategori melebihi budget total.',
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
                    child: Text(
                      'Belum ada budget per kategori. Tekan "Tambah Budget" '
                      'untuk membatasi kategori tertentu.',
                      style: muted,
                    ),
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
