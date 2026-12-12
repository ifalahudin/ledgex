import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/domain/finance_enums.dart';

part 'category.freezed.dart';

/// Kategori aktif.
@freezed
abstract class Category with _$Category {
  const factory Category({
    required String id,
    required String name,
    required CategoryType type,

    /// Kunci ikon; dipetakan ke `IconData` di layer presentation.
    required String icon,
    required int sortOrder,
    required bool isDefault,
  }) = _Category;
}

/// Data yang diisi user saat membuat / mengubah kategori.
@freezed
abstract class CategoryDraft with _$CategoryDraft {
  const factory CategoryDraft({
    required String name,
    required CategoryType type,
    required String icon,
  }) = _CategoryDraft;
}
