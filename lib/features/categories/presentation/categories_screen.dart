import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/router.dart';
import '../../../core/domain/finance_enums.dart';
import '../domain/category.dart';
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
      appBar: AppBar(title: const Text('Kategori')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: CategoryTypeSelector(
              value: type,
              onChanged: ref.read(selectedCategoryTypeProvider.notifier).select,
            ),
          ),
          Expanded(child: _CategoryList(type: type)),
        ],
      ),
    );
  }
}

class _CategoryList extends ConsumerWidget {
  const _CategoryList({required this.type});

  final CategoryType type;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categories = ref.watch(categoriesProvider(type));

    return switch (categories.value) {
      final List<Category> list => ListView(
        // Ruang bawah untuk FAB & floating nav bar (lihat AppShell).
        padding: EdgeInsets.fromLTRB(
          16,
          8,
          16,
          MediaQuery.paddingOf(context).bottom + 88,
        ),
        children: [
          if (list.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 32),
              child: Center(child: Text('Belum ada kategori')),
            ),
          for (final category in list)
            CategoryTile(
              category: category,
              onTap: () => context.push(AppRoutes.editCategory(category.id)),
            ),
        ],
      ),
      null when categories.hasError => const Center(
        child: Text('Gagal memuat kategori'),
      ),
      null => const Center(child: CircularProgressIndicator()),
    };
  }
}
