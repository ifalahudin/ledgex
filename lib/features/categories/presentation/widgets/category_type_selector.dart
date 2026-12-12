import 'package:material_ui/material_ui.dart';

import '../../../../core/domain/finance_enums.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/l10n/common_l10n.dart';

/// Pilihan Pengeluaran / Pemasukan selebar layar.
class CategoryTypeSelector extends StatelessWidget {
  const CategoryTypeSelector({super.key, required this.value, this.onChanged});

  final CategoryType value;

  /// `null` berarti tidak bisa diubah (tampil nonaktif).
  final ValueChanged<CategoryType>? onChanged;

  @override
  Widget build(BuildContext context) {
    final onChanged = this.onChanged;
    return SizedBox(
      width: double.infinity,
      child: SegmentedButton<CategoryType>(
        showSelectedIcon: false,
        segments: [
          for (final type in [CategoryType.expense, CategoryType.income])
            ButtonSegment(
              value: type,
              label: Text(context.l10n.categoryType(type)),
              enabled: onChanged != null || type == value,
            ),
        ],
        selected: {value},
        onSelectionChanged: onChanged == null
            ? null
            : (selection) => onChanged(selection.first),
      ),
    );
  }
}
