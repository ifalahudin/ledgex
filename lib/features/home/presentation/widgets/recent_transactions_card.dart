import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/router.dart';
import '../../../../app/theme/app_theme.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/l10n/common_l10n.dart';
import '../../../../core/widgets/transaction_tile.dart';
import '../../../transactions/domain/transaction.dart';
import '../home_l10n.dart';

/// Resume beberapa transaksi terakhir + tautan ke tab Transaksi.
class RecentTransactionsCard extends StatelessWidget {
  const RecentTransactionsCard({super.key, required this.transactions});

  final List<TransactionDetails> transactions;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      color: theme.colorScheme.surfaceContainerLow,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 12, 12, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    context.l10n.recentTransactions,
                    style: theme.textTheme.titleMedium?.withWeight(
                      FontWeight.w600,
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () => context.go(AppRoutes.transactions),
                  child: Text(context.l10n.seeAll),
                ),
              ],
            ),
            if (transactions.isEmpty)
              Padding(
                padding: const EdgeInsets.fromLTRB(0, 8, 8, 12),
                child: Text(
                  context.l10n.noTransactionsYet,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            for (final t in transactions)
              TransactionTile(
                framed: false,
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
        ),
      ),
    );
  }
}
