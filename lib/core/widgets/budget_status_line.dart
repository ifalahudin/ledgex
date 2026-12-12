import 'package:material_ui/material_ui.dart';

import '../../app/theme/app_theme.dart';
import '../domain/budget_progress.dart';
import '../l10n/app_l10n.dart';
import '../l10n/common_l10n.dart';
import '../utils/currency_formatter.dart';

/// Warna seri untuk bar/cincin budget: biru (primary) selama belum
/// terlampaui, merah saat terlampaui. Status tidak pernah ditandai warna
/// saja; selalu dipasangkan dengan [BudgetStatusLine].
extension BudgetProgressColor on BudgetProgress {
  Color seriesColor(BuildContext context) => level == BudgetLevel.exceeded
      ? context.financeColors.expense
      : Theme.of(context).colorScheme.primary;
}

/// Ikon + teks status budget:
/// - aman: "Terpakai 46% · sisa Rp540.000"
/// - ≥ 80%: "Hampir habis: terpakai 85% · sisa Rp150.000" + ikon peringatan
/// - terlampaui: "Melebihi budget Rp200.000" + ikon error merah
class BudgetStatusLine extends StatelessWidget {
  const BudgetStatusLine({super.key, required this.progress, this.style});

  final BudgetProgress progress;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    // Dibulatkan ke bawah agar "80%" tidak muncul sebelum benar-benar 80%.
    final percent = '${(progress.ratio * 100).floor()}%';
    final remaining = CurrencyFormatter.rupiah(progress.remaining);
    final l10n = context.l10n;

    final (icon, color, text) = switch (progress.level) {
      BudgetLevel.safe => (
        Icons.check_circle_outline,
        scheme.onSurfaceVariant,
        l10n.budgetSafe(percent, remaining),
      ),
      BudgetLevel.warning => (
        Icons.warning_amber_rounded,
        context.financeColors.warning,
        l10n.budgetWarning(percent, remaining),
      ),
      BudgetLevel.exceeded => (
        Icons.error_outline,
        context.financeColors.expense,
        l10n.budgetExceeded(CurrencyFormatter.rupiah(progress.overspent)),
      ),
    };

    return Row(
      children: [
        Icon(icon, size: 16, color: color),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            text,
            style: (style ?? theme.textTheme.bodySmall)?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
        ),
      ],
    );
  }
}
