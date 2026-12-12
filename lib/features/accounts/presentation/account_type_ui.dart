import 'package:material_ui/material_ui.dart';

import '../../../core/domain/finance_enums.dart';
import '../../../core/widgets/app_icons.dart';

extension AccountTypeUi on AccountType {
  IconData get icon => switch (this) {
    AccountType.cash => AppIcons.cash,
    AccountType.bank => AppIcons.bank,
    AccountType.ewallet => AppIcons.eWallet,
    AccountType.other => AppIcons.savings,
  };
}
