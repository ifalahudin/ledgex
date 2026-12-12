import 'package:material_ui/material_ui.dart';

import '../../../../core/domain/finance_enums.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/l10n/common_l10n.dart';

/// Pilihan Pengeluaran / Pemasukan / Transfer selebar layar.
class TransactionTypeSelector extends StatelessWidget {
  const TransactionTypeSelector({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final TransactionType value;
  final ValueChanged<TransactionType> onChanged;

  static const _order = [
    TransactionType.expense,
    TransactionType.income,
    TransactionType.transfer,
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: SegmentedButton<TransactionType>(
        showSelectedIcon: false,
        segments: [
          for (final type in _order)
            ButtonSegment(
              value: type,
              label: Text(context.l10n.transactionType(type)),
            ),
        ],
        selected: {value},
        onSelectionChanged: (selection) => onChanged(selection.first),
      ),
    );
  }
}
