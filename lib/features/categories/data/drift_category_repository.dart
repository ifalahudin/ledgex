import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/domain/finance_enums.dart';
import '../domain/category.dart';
import '../domain/category_exceptions.dart';
import '../domain/category_repository.dart';

class DriftCategoryRepository implements CategoryRepository {
  DriftCategoryRepository(this._db);

  final AppDatabase _db;

  @override
  Stream<List<Category>> watchCategories(CategoryType type) {
    final query = _db.select(_db.categories)
      ..where((c) => c.deletedAt.isNull() & c.type.equalsValue(type))
      ..orderBy([
        (c) => OrderingTerm(expression: c.sortOrder),
        (c) => OrderingTerm(expression: c.name),
      ]);
    return query.watch().map((rows) => rows.map(_toCategory).toList());
  }

  @override
  Future<String> createCategory(CategoryDraft draft) {
    final name = _normalizeName(draft.name);
    return _db.transaction(() async {
      await _ensureNameAvailable(name, draft.type);

      final maxOrder = _db.categories.sortOrder.max();
      final last =
          await (_db.selectOnly(_db.categories)
                ..addColumns([maxOrder])
                ..where(
                  _db.categories.deletedAt.isNull() &
                      _db.categories.type.equalsValue(draft.type),
                ))
              .map((row) => row.read(maxOrder))
              .getSingle();

      final row = await _db
          .into(_db.categories)
          .insertReturning(
            CategoriesCompanion.insert(
              name: name,
              type: draft.type,
              icon: draft.icon,
              sortOrder: Value((last ?? -1) + 1),
            ),
          );
      return row.id;
    });
  }

  @override
  Future<void> updateCategory(String id, CategoryDraft draft) {
    final name = _normalizeName(draft.name);
    return _db.transaction(() async {
      final current = await _findActive(id);
      await _ensureNameAvailable(name, current.type, exceptId: id);
      await (_db.update(_db.categories)..where((c) => c.id.equals(id))).write(
        CategoriesCompanion(
          name: Value(name),
          icon: Value(draft.icon),
          updatedAt: Value(DateTime.now()),
        ),
      );
    });
  }

  @override
  Future<int> countTransactions(String categoryId) async {
    final t = _db.transactions;
    final count = t.id.count();
    final query = _db.selectOnly(t)
      ..addColumns([count])
      ..where(t.deletedAt.isNull() & t.categoryId.equals(categoryId));
    final row = await query.getSingle();
    return row.read(count) ?? 0;
  }

  @override
  Future<void> deleteCategory(String id) {
    return _db.transaction(() async {
      final current = await _findActive(id);
      final sameType =
          await (_db.select(_db.categories)..where(
                (c) => c.deletedAt.isNull() & c.type.equalsValue(current.type),
              ))
              .get();
      if (sameType.length <= 1) throw const LastCategoryException();

      final now = DateTime.now();
      await (_db.update(_db.categories)..where((c) => c.id.equals(id))).write(
        CategoriesCompanion(deletedAt: Value(now), updatedAt: Value(now)),
      );
    });
  }

  @override
  Future<void> restoreCategory(String id) {
    return _db.transaction(() async {
      final row = await (_db.select(
        _db.categories,
      )..where((c) => c.id.equals(id))).getSingleOrNull();
      if (row == null) throw CategoryNotFoundException(id);
      if (row.deletedAt == null) return;

      await _ensureNameAvailable(row.name, row.type);
      await (_db.update(_db.categories)..where((c) => c.id.equals(id))).write(
        CategoriesCompanion(
          deletedAt: const Value(null),
          updatedAt: Value(DateTime.now()),
        ),
      );
    });
  }

  Future<CategoryRow> _findActive(String id) async {
    final row = await (_db.select(
      _db.categories,
    )..where((c) => c.id.equals(id) & c.deletedAt.isNull())).getSingleOrNull();
    if (row == null) throw CategoryNotFoundException(id);
    return row;
  }

  Future<void> _ensureNameAvailable(
    String name,
    CategoryType type, {
    String? exceptId,
  }) async {
    final query = _db.select(_db.categories)
      ..where(
        (c) =>
            c.deletedAt.isNull() &
            c.type.equalsValue(type) &
            c.name.lower().equals(name.toLowerCase()),
      );
    if (exceptId != null) query.where((c) => c.id.equals(exceptId).not());
    if ((await query.get()).isNotEmpty) {
      throw CategoryNameTakenException(name);
    }
  }

  static String _normalizeName(String raw) {
    final name = raw.trim().replaceAll(RegExp(r'\s+'), ' ');
    if (name.isEmpty) {
      throw ArgumentError.value(
        raw,
        'name',
        'Nama kategori tidak boleh kosong',
      );
    }
    return name;
  }

  static Category _toCategory(CategoryRow row) {
    return Category(
      id: row.id,
      name: row.name,
      type: row.type,
      icon: row.icon,
      sortOrder: row.sortOrder,
      isDefault: row.isDefault,
    );
  }
}
