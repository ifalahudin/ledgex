import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/router.dart';
import '../../../core/domain/finance_enums.dart';
import '../../../core/l10n/app_l10n.dart';
import '../../../core/widgets/blur_app_bar.dart';
import '../domain/category.dart';
import 'categories_l10n.dart';
import 'category_providers.dart';
import 'widgets/category_tile.dart';
import 'widgets/category_type_selector.dart';

/// Daftar kategori. Tombol "Tambah Kategori" ada di `AppShell`.
class CategoriesScreen extends ConsumerWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final type = ref.watch(selectedCategoryTypeProvider);

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: BlurAppBar(
        title: Text(context.l10n.categoriesTitle),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(56),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
            child: CategoryTypeSelector(
              value: type,
              onChanged: ref.read(selectedCategoryTypeProvider.notifier).select,
            ),
          ),
        ),
      ),
      body: _CategoryList(type: type),
    );
  }
}

class _CategoryList extends ConsumerWidget {
  const _CategoryList({required this.type});

  final CategoryType type;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categories = ref.watch(categoriesProvider(type));
    final l10n = context.l10n;

    return switch (categories.value) {
      final List<Category> list => ListView(
        // Ruang bawah untuk FAB & floating nav bar (lihat AppShell).
        padding: EdgeInsets.fromLTRB(
          16,
          MediaQuery.paddingOf(context).top + 8,
          16,
          MediaQuery.paddingOf(context).bottom + 88,
        ),
        children: [
          if (list.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 32),
              child: Center(child: Text(l10n.noCategories)),
            ),
          for (final category in list)
            CategoryTile(
              category: category,
              onTap: () => context.push(AppRoutes.editCategory(category.id)),
            ),
        ],
      ),
      null when categories.hasError => Center(
        child: Text(l10n.categoriesLoadError),
      ),
      null => const Center(child: CircularProgressIndicator()),
    };
  }
}
