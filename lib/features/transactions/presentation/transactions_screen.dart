import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/router.dart';
import '../../../app/theme/app_theme.dart';
import '../../../core/l10n/app_l10n.dart';
import '../../../core/providers/selected_month_provider.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../core/utils/date_formatter.dart';
import '../../../core/utils/month_range.dart';
import '../../../core/widgets/blur_app_bar.dart';
import '../../../core/widgets/month_navigator.dart';
import '../../../core/widgets/transaction_tile.dart';
import '../domain/transaction.dart';
import 'transaction_providers.dart';
import 'transactions_l10n.dart';

/// Daftar transaksi per bulan, dikelompokkan per hari.
/// Tombol "Tambah Transaksi" ada di `AppShell`.
class TransactionsScreen extends ConsumerWidget {
  const TransactionsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final month = ref.watch(selectedMonthProvider);
    final monthNotifier = ref.read(selectedMonthProvider.notifier);
    final transactions = ref.watch(monthTransactionsProvider);
    final l10n = context.l10n;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: BlurAppBar(
        title: Text(l10n.transactionsTitle),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(48),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: MonthNavigator(
              month: month,
              onPrevious: monthNotifier.previous,
              onNext: month == MonthRange.current() ? null : monthNotifier.next,
            ),
          ),
        ),
      ),
      body: switch (transactions.value) {
        final List<TransactionDetails> list when list.isEmpty => Center(
          child: Text(l10n.noTransactionsThisMonth),
        ),
        final List<TransactionDetails> list => _DayList(days: groupByDay(list)),
        null when transactions.hasError => Center(
          child: Text(l10n.transactionsLoadError),
        ),
        null => const Center(child: CircularProgressIndicator()),
      },
    );
  }
}

class _DayList extends StatelessWidget {
  const _DayList({required this.days});

  final List<TransactionDay> days;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final headerStyle = theme.textTheme.labelLarge?.withWeight(FontWeight.w600);
    final netStyle = theme.textTheme.labelMedium?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );

    return ListView(
      // Ruang bawah untuk FAB & floating nav bar (lihat AppShell).
      padding: EdgeInsets.fromLTRB(
        16,
        MediaQuery.paddingOf(context).top,
        16,
        MediaQuery.paddingOf(context).bottom + 88,
      ),
      children: [
        for (final day in days) ...[
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 16, 4, 8),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    DateFormatter.dayHeader(day.date),
                    style: headerStyle,
                  ),
                ),
                Text(CurrencyFormatter.signed(day.net), style: netStyle),
              ],
            ),
          ),
          for (final t in day.items)
            TransactionTile(
              type: t.type,
              amount: t.amount,
              accountName: t.accountName,
              toAccountName: t.toAccountName,
              categoryName: t.categoryName,
              categoryIcon: t.categoryIcon,
              note: t.note,
              onTap: () => context.push(AppRoutes.editTransaction(t.id)),
            ),
        ],
      ],
    );
  }
}
