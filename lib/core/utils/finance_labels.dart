import '../domain/finance_enums.dart';

/// Label bahasa Indonesia untuk enum keuangan.
extension TransactionTypeLabel on TransactionType {
  String get label => switch (this) {
    TransactionType.expense => 'Pengeluaran',
    TransactionType.income => 'Pemasukan',
    TransactionType.transfer => 'Transfer',
  };
}

extension CategoryTypeLabel on CategoryType {
  String get label => switch (this) {
    CategoryType.expense => 'Pengeluaran',
    CategoryType.income => 'Pemasukan',
  };
}
