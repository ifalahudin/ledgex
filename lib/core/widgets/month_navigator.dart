import 'package:material_ui/material_ui.dart';

import '../../app/theme/app_theme.dart';
import '../l10n/app_l10n.dart';
import '../l10n/common_l10n.dart';
import '../utils/date_formatter.dart';
import '../utils/month_range.dart';
import 'app_icons.dart';

/// Pemilih bulan: `‹  Desember 2026  ›`.
class MonthNavigator extends StatelessWidget {
  const MonthNavigator({
    super.key,
    required this.month,
    required this.onPrevious,
    this.onNext,
  });

  final MonthRange month;
  final VoidCallback onPrevious;

  /// `null` jika tidak bisa maju (sudah di bulan berjalan).
  final VoidCallback? onNext;

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.titleMedium
        ?.withWeight(FontWeight.w600);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        IconButton(
          tooltip: context.l10n.previousMonth,
          onPressed: onPrevious,
          icon: const Icon(AppIcons.previous),
        ),
        Text(DateFormatter.monthYear(month.start), style: style),
        IconButton(
          tooltip: context.l10n.nextMonth,
          onPressed: onNext,
          icon: const Icon(AppIcons.next),
        ),
      ],
    );
  }
}
