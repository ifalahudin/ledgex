import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/app_l10n.dart';
import '../../../core/l10n/common_l10n.dart';
import '../../../core/providers/selected_month_provider.dart';
import '../../../core/widgets/app_icons.dart';
import '../../../core/widgets/blur_app_bar.dart';
import '../../../core/widgets/confirm_delete_dialog.dart';
import '../../../core/widgets/undo_snack_bar.dart';
import '../data/budget_repository_provider.dart';
import '../domain/budget.dart';
import '../domain/budget_exceptions.dart';
import 'budget_l10n.dart';
import 'budget_providers.dart';
import 'widgets/budget_form.dart';

/// Halaman tambah budget ([budgetId] null) atau edit budget.
///
/// Budget baru dibuat untuk bulan yang sedang dipilih
/// (`selectedMonthProvider`).
class BudgetFormScreen extends ConsumerWidget {
  const BudgetFormScreen({super.key, this.budgetId, this.preferTotal = false});

  final String? budgetId;

  /// Saat menambah: pilih jenis "Total" lebih dulu.
  final bool preferTotal;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final id = budgetId;
    final l10n = context.l10n;
    if (id != null) {
      final budget = ref.watch(budgetProvider(id));
      return switch (budget) {
        AsyncValue(hasError: true) => _Message(l10n.budgetLoadError),
        AsyncValue(hasValue: true, value: null) => _Message(
          l10n.budgetNotFound,
        ),
        AsyncValue(value: final Budget b) => _BudgetFormView(
          initial: b,
          form: (onSubmit, saving) => BudgetForm(
            month: b.month,
            initial: b,
            onSubmit: onSubmit,
            isSaving: saving,
          ),
        ),
        _ => const _Message(null),
      };
    }

    final month = ref.watch(selectedMonthProvider);
    final monthly = ref.watch(monthlyBudgetProvider);
    final categories = ref.watch(budgetCategoryOptionsProvider);
    if (monthly.hasError || categories.hasError) {
      return _Message(l10n.loadError);
    }
    if ((monthly.value, categories.value) case (final m?, final c?)) {
      final budgeted = m.budgetedCategoryIds;
      return _BudgetFormView(
        initial: null,
        form: (onSubmit, saving) => BudgetForm(
          month: month,
          totalAvailable: m.total == null,
          preferTotal: preferTotal,
          categoryOptions: [
            for (final cat in c)
              if (!budgeted.contains(cat.id))
                (id: cat.id, name: cat.name, icon: cat.icon),
          ],
          onSubmit: onSubmit,
          isSaving: saving,
        ),
      );
    }
    return const _Message(null);
  }
}

class _BudgetFormView extends ConsumerWidget {
  const _BudgetFormView({required this.initial, required this.form});

  final Budget? initial;
  final Widget Function(ValueChanged<BudgetFormResult> onSubmit, bool saving)
  form;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final editor = ref.watch(budgetEditorProvider);
    final budget = initial;
    final l10n = context.l10n;

    ref.listen(budgetEditorProvider, (_, next) {
      if (next case AsyncError(:final error)) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text(l10n.budgetError(error))));
      }
    });

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: BlurAppBar(
        title: Text(
          budget == null ? l10n.addBudgetTitle : l10n.editBudgetTitle,
        ),
        actions: [
          if (budget != null)
            IconButton(
              tooltip: l10n.deleteBudgetTooltip,
              icon: const Icon(AppIcons.delete),
              onPressed: editor.isLoading
                  ? null
                  : () => _delete(context, ref, budget),
            ),
        ],
      ),
      body: form((result) => _save(context, ref, result), editor.isLoading),
    );
  }

  Future<void> _save(
    BuildContext context,
    WidgetRef ref,
    BudgetFormResult result,
  ) async {
    final editor = ref.read(budgetEditorProvider.notifier);
    final saved = switch (initial) {
      final b? => await editor.updateAmount(b.id, result.amount),
      null => await editor.create(
        BudgetDraft(
          month: ref.read(selectedMonthProvider),
          categoryId: result.categoryId,
          amount: result.amount,
        ),
      ),
    };
    if (saved && context.mounted) context.pop();
  }

  Future<void> _delete(BuildContext context, WidgetRef ref, Budget b) async {
    final editor = ref.read(budgetEditorProvider.notifier);
    // Disimpan sekarang karena halaman ini sudah ditutup saat undo ditekan.
    final repository = ref.read(budgetRepositoryProvider);
    final messenger = ScaffoldMessenger.of(context);
    final l10n = context.l10n;

    final confirmed = await ConfirmDeleteDialog.show(
      context,
      itemName: b.isTotal
          ? l10n.totalBudgetName
          : l10n.categoryBudgetName(b.categoryName ?? ''),
      message: l10n.budgetDeleteMessage,
    );
    if (!confirmed) return;

    final deleted = await editor.delete(b.id);
    if (!deleted || !context.mounted) return;
    context.pop();
    showUndoSnackBar(
      messenger,
      message: l10n.budgetDeleted,
      label: l10n.undo,
      onUndo: () async {
        try {
          await repository.restoreBudget(b.id);
        } on BudgetException catch (e) {
          messenger.showSnackBar(SnackBar(content: Text(l10n.budgetError(e))));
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
