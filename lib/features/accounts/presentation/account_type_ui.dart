import 'package:material_ui/material_ui.dart';

import '../../../core/domain/finance_enums.dart';

extension AccountTypeUi on AccountType {
  IconData get icon => switch (this) {
    AccountType.cash => Icons.payments_outlined,
    AccountType.bank => Icons.account_balance_outlined,
    AccountType.ewallet => Icons.account_balance_wallet_outlined,
    AccountType.other => Icons.savings_outlined,
  };
}
