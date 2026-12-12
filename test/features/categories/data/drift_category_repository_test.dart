import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ledgex/core/database/app_database.dart';
import 'package:ledgex/core/database/seed_data.dart';
import 'package:ledgex/core/domain/finance_enums.dart';
import 'package:ledgex/core/widgets/category_icon.dart';
import 'package:ledgex/features/categories/data/drift_category_repository.dart';
import 'package:ledgex/features/categories/domain/category.dart';
import 'package:ledgex/features/categories/domain/category_exceptions.dart';

void main() {
  late AppDatabase db;
  late DriftCategoryRepository repo;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    repo = DriftCategoryRepository(db);
  });
  tearDown(() => db.close());

  Future<List<Category>> list(CategoryType type) =>
      repo.watchCategories(type).first;
  Future<Category> named(CategoryType type, String name) async =>
      (await list(type)).singleWhere((c) => c.name == name);

  test('every seeded icon key exists in CategoryIcons', () {
    for (final c in SeedData.categories) {
      expect(CategoryIcons.all.keys, contains(c.icon.value));
    }
  });

  group('watchCategories', () {
    test('returns seeded categories per type in sort order', () async {
      final expense = await list(CategoryType.expense);
      expect(expense.first.name, 'Makan & Minum');
      expect(expense.last.name, 'Lainnya');
      expect(expense, hasLength(8));
      expect(expense.every((c) => c.isDefault), isTrue);

      final income = await list(CategoryType.income);
      expect(income.map((c) => c.name), [
        'Gaji',
        'Bonus',
        'Investasi',
        'Hadiah',
        'Lainnya',
      ]);
    });
  });

  group('create / update', () {
    test('appends new category at the end of its type', () async {
      await repo.createCategory(
        const CategoryDraft(
          name: '  Kopi ',
          type: CategoryType.expense,
          icon: 'local_cafe',
        ),
      );
      final expense = await list(CategoryType.expense);
      expect(expense.last.name, 'Kopi');
      expect(expense.last.icon, 'local_cafe');
      expect(expense.last.isDefault, isFalse);
      expect(expense.last.sortOrder, 8);
    });

    test('same name is allowed across different types', () async {
      // "Lainnya" sudah ada di kedua jenis; "Gaji" hanya di pemasukan.
      await repo.createCategory(
        const CategoryDraft(
          name: 'gaji',
          type: CategoryType.expense,
          icon: 'payments',
        ),
      );
      expect(
        (await list(CategoryType.expense)).map((c) => c.name),
        contains('gaji'),
      );
    });

    test('rejects duplicate name within the same type', () async {
      await expectLater(
        repo.createCategory(
          const CategoryDraft(
            name: 'BELANJA',
            type: CategoryType.expense,
            icon: 'shopping_bag',
          ),
        ),
        throwsA(isA<CategoryNameTakenException>()),
      );
    });

    test('rejects empty name', () {
      expect(
        () => repo.createCategory(
          const CategoryDraft(
            name: ' ',
            type: CategoryType.expense,
            icon: 'bolt',
          ),
        ),
        throwsArgumentError,
      );
    });

    test('update changes name and icon but never the type', () async {
      final belanja = await named(CategoryType.expense, 'Belanja');
      await repo.updateCategory(
        belanja.id,
        const CategoryDraft(
          name: 'Belanja Bulanan',
          type: CategoryType.income,
          icon: 'shopping_cart',
        ),
      );

      final updated = await named(CategoryType.expense, 'Belanja Bulanan');
      expect(updated.icon, 'shopping_cart');
      expect(updated.type, CategoryType.expense);
    });

    test('update rejects name of another category of the same type', () async {
      final belanja = await named(CategoryType.expense, 'Belanja');
      await expectLater(
        repo.updateCategory(
          belanja.id,
          const CategoryDraft(
            name: 'Tagihan',
            type: CategoryType.expense,
            icon: 'bolt',
          ),
        ),
        throwsA(isA<CategoryNameTakenException>()),
      );
    });
  });

  group('delete / restore', () {
    test('soft deletes without touching transactions, then restores', () async {
      final makan = await named(CategoryType.expense, 'Makan & Minum');
      final account = await db.select(db.accounts).getSingle();
      await db
          .into(db.transactions)
          .insert(
            TransactionsCompanion.insert(
              type: TransactionType.expense,
              amount: 15000,
              date: DateTime(2026, 12, 1),
              accountId: account.id,
              categoryId: Value(makan.id),
            ),
          );
      expect(await repo.countTransactions(makan.id), 1);

      await repo.deleteCategory(makan.id);
      expect(
        (await list(CategoryType.expense)).map((c) => c.id),
        isNot(contains(makan.id)),
      );
      final tx = await db.select(db.transactions).getSingle();
      expect(tx.deletedAt, isNull);
      expect(tx.categoryId, makan.id);

      await repo.restoreCategory(makan.id);
      expect(
        (await list(CategoryType.expense)).map((c) => c.id),
        contains(makan.id),
      );
    });

    test('restore fails if the name was reused meanwhile', () async {
      final kopi = await repo.createCategory(
        const CategoryDraft(
          name: 'Kopi',
          type: CategoryType.expense,
          icon: 'local_cafe',
        ),
      );
      await repo.deleteCategory(kopi);
      await repo.createCategory(
        const CategoryDraft(
          name: 'kopi',
          type: CategoryType.expense,
          icon: 'local_cafe',
        ),
      );
      await expectLater(
        repo.restoreCategory(kopi),
        throwsA(isA<CategoryNameTakenException>()),
      );
    });

    test('refuses to delete the last category of a type', () async {
      final income = await list(CategoryType.income);
      for (final c in income.skip(1)) {
        await repo.deleteCategory(c.id);
      }
      await expectLater(
        repo.deleteCategory(income.first.id),
        throwsA(isA<LastCategoryException>()),
      );
      // Jenis lain tidak terpengaruh.
      expect(await list(CategoryType.expense), hasLength(8));
    });
  });
}
