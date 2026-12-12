import 'package:material_ui/material_ui.dart';

import '../../app/theme/app_theme.dart';
import '../utils/date_formatter.dart';
import '../utils/month_range.dart';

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
          tooltip: 'Bulan sebelumnya',
          onPressed: onPrevious,
          icon: const Icon(Icons.chevron_left),
        ),
        Text(DateFormatter.monthYear(month.start), style: style),
        IconButton(
          tooltip: 'Bulan berikutnya',
          onPressed: onNext,
          icon: const Icon(Icons.chevron_right),
        ),
      ],
    );
  }
}
