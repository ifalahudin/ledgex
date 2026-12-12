import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/app_l10n.dart';
import '../../../core/providers/selected_month_provider.dart';
import '../../../core/utils/date_formatter.dart';
import '../../../core/utils/month_range.dart';
import '../../../core/widgets/blur_app_bar.dart';
import '../../../core/widgets/month_navigator.dart';
import 'recap_l10n.dart';
import 'recap_providers.dart';
import 'widgets/recap_category_card.dart';
import 'widgets/recap_total_card.dart';

/// Rekap bulanan: pengeluaran bulan terpilih dibanding bulan sebelumnya,
/// total dan per kategori.
class RecapScreen extends ConsumerWidget {
  const RecapScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final month = ref.watch(selectedMonthProvider);
    final monthNotifier = ref.read(selectedMonthProvider.notifier);
    final recap = ref.watch(expenseRecapProvider);
    final currentLabel = DateFormatter.monthYear(month.start);
    final previousLabel = DateFormatter.monthYear(month.previous.start);

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: BlurAppBar(title: Text(context.l10n.recapTitle)),
      body: switch (recap) {
        AsyncValue(hasError: true) => Center(
          child: Text(context.l10n.recapLoadError),
        ),
        // Builder: padding atas dibaca dari dalam Scaffold (tinggi header).
        AsyncValue(:final value?) => Builder(
          builder: (context) => ListView(
            padding: EdgeInsets.fromLTRB(
              16,
              MediaQuery.paddingOf(context).top,
              16,
              MediaQuery.paddingOf(context).bottom + 24,
            ),
            children: [
              MonthNavigator(
                month: month,
                onPrevious: monthNotifier.previous,
                onNext: month == MonthRange.current()
                    ? null
                    : monthNotifier.next,
              ),
              const SizedBox(height: 4),
              RecapTotalCard(
                change: value.total,
                currentLabel: currentLabel,
                previousLabel: previousLabel,
              ),
              const SizedBox(height: 12),
              RecapCategoryCard(
                recap: value,
                currentLabel: currentLabel,
                previousLabel: previousLabel,
              ),
            ],
          ),
        ),
        _ => const Center(child: CircularProgressIndicator()),
      },
    );
  }
}
