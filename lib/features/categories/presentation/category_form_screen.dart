import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/domain/finance_enums.dart';
import '../../../core/l10n/app_l10n.dart';
import '../../../core/l10n/common_l10n.dart';
import '../../../core/widgets/app_icons.dart';
import '../../../core/widgets/blur_app_bar.dart';
import '../../../core/widgets/confirm_delete_dialog.dart';
import '../../../core/widgets/undo_snack_bar.dart';
import '../data/category_repository_provider.dart';
import '../domain/category.dart';
import '../domain/category_exceptions.dart';
import 'categories_l10n.dart';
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
    final l10n = context.l10n;
    if (async.hasValue) {
      final category = async.value;
      return category == null
          ? _Message(l10n.categoryNotFound)
          : _CategoryFormView(initial: category, initialType: category.type);
    }
    return _Message(async.hasError ? l10n.categoryLoadError : null);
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
    final l10n = context.l10n;

    ref.listen(categoryEditorProvider, (_, next) {
      if (next case AsyncError(:final error)
          when error is! CategoryNameTakenException) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text(l10n.categoryError(error))));
      }
    });

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: BlurAppBar(
        title: Text(
          category == null ? l10n.addCategoryTitle : l10n.editCategoryTitle,
        ),
        actions: [
          if (category != null)
            IconButton(
              tooltip: l10n.deleteCategoryTooltip,
              icon: const Icon(AppIcons.delete),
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
            l10n.categoryError(e),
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
    final l10n = context.l10n;

    final count = await editor.countTransactions(category.id);
    if (!context.mounted) return;
    final confirmed = await ConfirmDeleteDialog.show(
      context,
      itemName: category.name,
      message: count == 0 ? l10n.categoryUnused : l10n.categoryInUse(count),
    );
    if (!confirmed) return;

    final deleted = await editor.delete(category.id);
    if (!deleted || !context.mounted) return;
    context.pop();
    showUndoSnackBar(
      messenger,
      message: l10n.categoryDeleted(category.name),
      label: l10n.undo,
      onUndo: () async {
        try {
          await repository.restoreCategory(category.id);
        } on CategoryException catch (e) {
          messenger.showSnackBar(
            SnackBar(content: Text(l10n.categoryError(e))),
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
      extendBodyBehindAppBar: true,
      appBar: const BlurAppBar(),
      body: Center(
        child: text == null ? const CircularProgressIndicator() : Text(text),
      ),
    );
  }
}
