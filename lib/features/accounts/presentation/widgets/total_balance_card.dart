import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_theme.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/widgets/amount_text.dart';
import '../accounts_l10n.dart';

class TotalBalanceCard extends StatelessWidget {
  const TotalBalanceCard({
    super.key,
    required this.total,
    required this.accountCount,
  });

  final int total;
  final int accountCount;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final onCard = scheme.onSecondary;
    final l10n = context.l10n;

    return Card(
      color: scheme.secondary,
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.totalBalance,
              style: text.labelLarge?.copyWith(color: onCard),
            ),
            const SizedBox(height: 8),
            AmountText(
              total,
              // Merah kurang terbaca di atas slate; tanda minus sudah cukup.
              highlightNegative: false,
              style: text.headlineMedium
                  ?.withWeight(FontWeight.w700)
                  .copyWith(color: onCard),
            ),
            const SizedBox(height: 4),
            Text(
              l10n.accountCount(accountCount),
              style: text.bodySmall?.copyWith(color: onCard),
            ),
          ],
        ),
      ),
    );
  }
}
