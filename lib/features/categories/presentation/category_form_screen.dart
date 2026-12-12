import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/domain/finance_enums.dart';
import '../../../core/widgets/confirm_delete_dialog.dart';
import '../../../core/widgets/undo_snack_bar.dart';
import '../data/category_repository_provider.dart';
import '../domain/category.dart';
import '../domain/category_exceptions.dart';
import 'category_providers.dart';
import 'widgets/category_form.dart';

/// Halaman tambah kategori ([categoryId] null) atau edit kategori.
class CategoryFormScreen extends ConsumerWidget {
  const CategoryFormScreen({
    super.key,
    this.categoryId,
    this.initialType = CategoryType.expense,
  });

  final String? categoryId;

  /// Jenis awal untuk kategori baru.
  final CategoryType initialType;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final id = categoryId;
    if (id == null) return _CategoryFormView(initialType: initialType);

    // Pakai nilai terakhir walau sedang refresh, agar isian form tidak hilang.
    final async = ref.watch(categoryProvider(id));
    if (async.hasValue) {
      final category = async.value;
      return category == null
          ? const _Message('Kategori tidak ditemukan')
          : _CategoryFormView(initial: category, initialType: category.type);
    }
    return _Message(async.hasError ? 'Gagal memuat kategori' : null);
  }
}

class _CategoryFormView extends ConsumerWidget {
  const _CategoryFormView({this.initial, required this.initialType});

  final Category? initial;
  final CategoryType initialType;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final editor = ref.watch(categoryEditorProvider);
    final category = initial;

    ref.listen(categoryEditorProvider, (_, next) {
      if (next case AsyncError(:final error)
          when error is! CategoryNameTakenException) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text(categoryErrorMessage(error))));
      }
    });

    return Scaffold(
      appBar: AppBar(
        title: Text(category == null ? 'Tambah Kategori' : 'Edit Kategori'),
        actions: [
          if (category != null)
            IconButton(
              tooltip: 'Hapus kategori',
              icon: const Icon(Icons.delete_outline),
              onPressed: editor.isLoading
                  ? null
                  : () => _delete(context, ref, category),
            ),
        ],
      ),
      body: CategoryForm(
        initial: category,
        initialType: initialType,
        isSaving: editor.isLoading,
        nameError: switch (editor) {
          AsyncError(error: final CategoryNameTakenException e) =>
            categoryErrorMessage(e),
          _ => null,
        },
        onNameChanged: ref.read(categoryEditorProvider.notifier).clearError,
        onSubmit: (draft) => _save(context, ref, draft),
      ),
    );
  }

  Future<void> _save(
    BuildContext context,
    WidgetRef ref,
    CategoryDraft draft,
  ) async {
    final saved = await ref
        .read(categoryEditorProvider.notifier)
        .save(id: initial?.id, draft: draft);
    if (saved && context.mounted) context.pop();
  }

  Future<void> _delete(
    BuildContext context,
    WidgetRef ref,
    Category category,
  ) async {
    final editor = ref.read(categoryEditorProvider.notifier);
    // Disimpan sekarang karena halaman ini sudah ditutup saat undo ditekan.
    final repository = ref.read(categoryRepositoryProvider);
    final messenger = ScaffoldMessenger.of(context);

    final count = await editor.countTransactions(category.id);
    if (!context.mounted) return;
    final confirmed = await ConfirmDeleteDialog.show(
      context,
      itemName: category.name,
      message: count == 0
          ? 'Kategori ini belum dipakai di transaksi mana pun.'
          : '$count transaksi memakai kategori ini. Transaksi tersebut '
                'tidak ikut dihapus dan tetap tercatat dengan kategori ini.',
    );
    if (!confirmed) return;

    final deleted = await editor.delete(category.id);
    if (!deleted || !context.mounted) return;
    context.pop();
    showUndoSnackBar(
      messenger,
      message: 'Kategori "${category.name}" dihapus',
      onUndo: () async {
        try {
          await repository.restoreCategory(category.id);
        } on CategoryException catch (e) {
          messenger.showSnackBar(
            SnackBar(content: Text(categoryErrorMessage(e))),
          );
        }
      },
    );
  }
}

class _Message extends StatelessWidget {
  const _Message(this.text);

  /// `null` berarti masih memuat.
  final String? text;

  @override
  Widget build(BuildContext context) {
    final text = this.text;
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: text == null ? const CircularProgressIndicator() : Text(text),
      ),
    );
  }
}
