import 'package:material_ui/material_ui.dart';

import '../../../../core/domain/finance_enums.dart';
import '../account_type_ui.dart';

class AccountTypeSelector extends StatelessWidget {
  const AccountTypeSelector({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final AccountType value;
  final ValueChanged<AccountType> onChanged;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final type in AccountType.values)
          ChoiceChip(
            avatar: Icon(type.icon),
            label: Text(type.label),
            selected: type == value,
            showCheckmark: false,
            onSelected: (_) => onChanged(type),
          ),
      ],
    );
  }
}
