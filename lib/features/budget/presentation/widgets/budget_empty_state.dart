import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_theme.dart';
import '../../../../core/utils/date_formatter.dart';
import '../../../../core/utils/month_range.dart';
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

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(32, 16, 32, 120),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.savings_outlined,
              size: 56,
              color: theme.colorScheme.onSurfaceVariant,
            ),
            const SizedBox(height: 16),
            Text(
              'Belum ada budget di ${DateFormatter.monthYear(month.start)}',
              textAlign: TextAlign.center,
              style: theme.textTheme.titleMedium?.withWeight(FontWeight.w600),
            ),
            const SizedBox(height: 8),
            Text(
              'Tetapkan batas pengeluaran bulan ini, total atau per kategori. '
              'Sisa budget dihitung otomatis dari pengeluaranmu.',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            if (previousMonthCount > 0) ...[
              const SizedBox(height: 24),
              FilledButton.icon(
                onPressed: saving ? null : () => _copy(context, ref),
                icon: const Icon(Icons.content_copy),
                label: Text('Salin dari $previous'),
              ),
              const SizedBox(height: 8),
              Text(
                '$previousMonthCount budget di $previous',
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
    final copied = await ref
        .read(budgetEditorProvider.notifier)
        .copyFromPreviousMonth(month);
    final message = switch (copied) {
      null => 'Gagal menyalin budget',
      0 => 'Tidak ada budget yang bisa disalin',
      final n => '$n budget disalin',
    };
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }
}
