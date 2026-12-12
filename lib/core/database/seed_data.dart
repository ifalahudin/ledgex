import 'package:drift/drift.dart';

import '../domain/finance_enums.dart';
import 'app_database.dart';

/// Data bawaan yang dimasukkan saat database pertama kali dibuat.
abstract final class SeedData {
  static const _expense = [
    ('Makan & Minum', 'restaurant'),
    ('Transportasi', 'directions_car'),
    ('Belanja', 'shopping_bag'),
    ('Tagihan', 'receipt_long'),
    ('Hiburan', 'movie'),
    ('Kesehatan', 'medical_services'),
    ('Pendidikan', 'school'),
    ('Lainnya', 'more_horiz'),
  ];

  static const _income = [
    ('Gaji', 'payments'),
    ('Bonus', 'card_giftcard'),
    ('Investasi', 'trending_up'),
    ('Hadiah', 'redeem'),
    ('Lainnya', 'more_horiz'),
  ];

  static List<CategoriesCompanion> get categories => [
    for (final (i, (name, icon)) in _expense.indexed)
      _category(name, icon, CategoryType.expense, i),
    for (final (i, (name, icon)) in _income.indexed)
      _category(name, icon, CategoryType.income, i),
  ];

  static AccountsCompanion get cashAccount =>
      AccountsCompanion.insert(name: 'Tunai', type: AccountType.cash);

  static CategoriesCompanion _category(
    String name,
    String icon,
    CategoryType type,
    int sortOrder,
  ) {
    return CategoriesCompanion.insert(
      name: name,
      type: type,
      icon: icon,
      sortOrder: Value(sortOrder),
      isDefault: const Value(true),
    );
  }
}
