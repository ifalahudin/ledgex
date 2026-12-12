import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/router.dart';
import '../../../app/theme/app_theme.dart';
import '../../../core/domain/amount_change.dart';
import '../../../core/l10n/app_l10n.dart';
import '../../../core/l10n/common_l10n.dart';
import '../../../core/providers/selected_month_provider.dart';
import '../../../core/utils/date_formatter.dart';
import '../../../core/utils/month_range.dart';
import '../../../core/widgets/app_icons.dart';
import '../../../core/widgets/app_wordmark.dart';
import '../../../core/widgets/blur_app_bar.dart';
import '../../../core/widgets/month_navigator.dart';
import 'home_l10n.dart';
import 'home_providers.dart';
import 'widgets/budget_snapshot_card.dart';
import 'widgets/category_breakdown_card.dart';
import 'widgets/net_balance_card.dart';
import 'widgets/recap_snapshot_card.dart';
import 'widgets/recent_transactions_card.dart';

/// Beranda: grafik selisih, rincian pengeluaran & pemasukan per kategori
/// untuk bulan terpilih, dan transaksi terakhir.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final month = ref.watch(selectedMonthProvider);
    final monthNotifier = ref.read(selectedMonthProvider.notifier);
    final summary = ref.watch(monthlySummaryProvider);
    final recent = ref.watch(recentTransactionsProvider);
    final budget = ref.watch(homeBudgetProvider);
    final previous = ref.watch(previousMonthSummaryProvider);
    final finance = context.financeColors;
    final l10n = context.l10n;

    if (summary.hasError || recent.hasError) {
      return _Shell(child: Center(child: Text(l10n.loadError)));
    }
    final s = summary.value;
    final r = recent.value;
    if (s == null || r == null) {
      return const _Shell(child: Center(child: CircularProgressIndicator()));
    }

    return _Shell(
      // Builder: padding atas harus dibaca dari dalam Scaffold supaya tinggi
      // header (BlurAppBar) ikut terhitung.
      child: Builder(
        builder: (context) => ListView(
          // Ruang bawah untuk FAB & floating nav bar (lihat AppShell).
          padding: EdgeInsets.fromLTRB(
            16,
            MediaQuery.paddingOf(context).top,
            16,
            MediaQuery.paddingOf(context).bottom + 88,
          ),
          children: [
            MonthNavigator(
              month: month,
              onPrevious: monthNotifier.previous,
              onNext: month == MonthRange.current() ? null : monthNotifier.next,
            ),
            const SizedBox(height: 4),
            NetBalanceCard(summary: s),
            const SizedBox(height: 12),
            // Kartu budget hanya muncul jika bulan ini punya budget; error /
            // loading-nya tidak menghalangi isi Beranda yang lain.
            if (budget.value case final b? when !b.isEmpty) ...[
              BudgetSnapshotCard(budget: b),
              const SizedBox(height: 12),
            ],
            if (previous.value case final p?)
              if (AmountChange(current: s.expense, previous: p.expense)
                  case final change when !change.isEmpty) ...[
                RecapSnapshotCard(
                  change: change,
                  previousLabel: DateFormatter.monthYear(month.previous.start),
                ),
                const SizedBox(height: 12),
              ],
            CategoryBreakdownCard(
              title: l10n.expenseLabel,
              totals: s.expenseByCategory,
              total: s.expense,
              color: finance.expense,
              emptyText: l10n.noExpensesThisMonth,
            ),
            const SizedBox(height: 12),
            CategoryBreakdownCard(
              title: l10n.incomeLabel,
              totals: s.incomeByCategory,
              total: s.income,
              color: finance.income,
              emptyText: l10n.noIncomeThisMonth,
            ),
            const SizedBox(height: 12),
            RecentTransactionsCard(transactions: r),
          ],
        ),
      ),
    );
  }
}

class _Shell extends StatelessWidget {
  const _Shell({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: BlurAppBar(
        title: const AppWordmark(),
        centerTitle: true,
        actions: [
          IconButton(
            tooltip: context.l10n.settingsTooltip,
            icon: const Icon(AppIcons.settings),
            onPressed: () => context.push(AppRoutes.settings),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: child,
    );
  }
}
