import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/router.dart';
import '../../../../app/theme/app_theme.dart';
import '../../../../core/domain/amount_change.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/widgets/amount_change_line.dart';

/// Ringkasan rekap di Beranda: pengeluaran bulan ini vs bulan lalu.
class RecapSnapshotCard extends StatelessWidget {
  const RecapSnapshotCard({
    super.key,
    required this.change,
    required this.previousLabel,
  });

  final AmountChange change;
  final String previousLabel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      color: theme.colorScheme.surfaceContainerLow,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 12, 12, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Rekap Bulanan',
                    style: theme.textTheme.titleMedium?.withWeight(
                      FontWeight.w600,
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () => context.push(AppRoutes.recap),
                  child: const Text('Lihat rincian'),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text.rich(
                    TextSpan(
                      text: 'Pengeluaran ',
                      children: [
                        TextSpan(
                          text: CurrencyFormatter.rupiah(change.current),
                          style: theme.textTheme.bodyMedium?.withWeight(
                            FontWeight.w600,
                          ),
                        ),
                        TextSpan(
                          text:
                              ' vs ${CurrencyFormatter.rupiah(change.previous)}'
                              ' di $previousLabel',
                        ),
                      ],
                    ),
                    style: theme.textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 6),
                  AmountChangeLine(change: change),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
