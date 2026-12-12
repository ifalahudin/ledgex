import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_theme.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/utils/date_formatter.dart';
import '../../../../core/utils/month_range.dart';
import '../../../../core/widgets/app_icons.dart';
import '../budget_l10n.dart';
import '../budget_providers.dart';

/// Tampilan saat bulan terpilih belum punya budget. Menawarkan salin
/// budget bulan sebelumnya jika ada.
class BudgetEmptyState extends ConsumerWidget {
  const BudgetEmptyState({
    super.key,
    required this.month,
    required this.previousMonthCount,
  });

  final MonthRange month;
  final int previousMonthCount;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final saving = ref.watch(budgetEditorProvider).isLoading;
    final previous = DateFormatter.monthYear(month.previous.start);
    final l10n = context.l10n;

    return Center(
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          32,
          MediaQuery.paddingOf(context).top + 16,
          32,
          MediaQuery.paddingOf(context).bottom + 32,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              AppIcons.savings,
              size: 56,
              color: theme.colorScheme.onSurfaceVariant,
            ),
            const SizedBox(height: 16),
            Text(
              l10n.noBudgetIn(DateFormatter.monthYear(month.start)),
              textAlign: TextAlign.center,
              style: theme.textTheme.titleMedium?.withWeight(FontWeight.w600),
            ),
            const SizedBox(height: 8),
            Text(
              l10n.emptyBudgetBody,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            if (previousMonthCount > 0) ...[
              const SizedBox(height: 24),
              FilledButton.icon(
                onPressed: saving ? null : () => _copy(context, ref),
                icon: const Icon(AppIcons.copy),
                label: Text(l10n.copyFrom(previous)),
              ),
              const SizedBox(height: 8),
              Text(
                l10n.budgetsIn(previousMonthCount, previous),
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Future<void> _copy(BuildContext context, WidgetRef ref) async {
    final messenger = ScaffoldMessenger.of(context);
    final l10n = context.l10n;
    final copied = await ref
        .read(budgetEditorProvider.notifier)
        .copyFromPreviousMonth(month);
    final message = switch (copied) {
      null => l10n.copyFailed,
      0 => l10n.nothingToCopy,
      final n => l10n.budgetsCopied(n),
    };
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }
}
