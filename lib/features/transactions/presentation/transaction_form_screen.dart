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
import '../data/transaction_repository_provider.dart';
import '../domain/transaction.dart';
import '../domain/transaction_exceptions.dart';
import 'transaction_providers.dart';
import 'transactions_l10n.dart';
import 'widgets/transaction_form.dart';

/// Halaman tambah transaksi ([transactionId] null) atau edit transaksi.
class TransactionFormScreen extends ConsumerWidget {
  const TransactionFormScreen({super.key, this.transactionId});

  final String? transactionId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final accounts = ref.watch(transactionAccountOptionsProvider);
    final expense = ref.watch(
      transactionCategoryOptionsProvider(CategoryType.expense),
    );
    final income = ref.watch(
      transactionCategoryOptionsProvider(CategoryType.income),
    );
    final id = transactionId;
    final existing = id == null ? null : ref.watch(transactionProvider(id));

    final loaded = [accounts, expense, income, ?existing];
    final l10n = context.l10n;
    if (loaded.any((a) => a.hasError)) {
      return _Message(l10n.loadError);
    }
    if (loaded.any((a) => !a.hasValue)) return const _Message(null);

    final details = existing?.value;
    if (id != null && details == null) {
      return _Message(l10n.transactionNotFound);
    }

    return _TransactionFormView(
      initial: details,
      form: (onSubmit, isSaving) => TransactionForm(
        initial: details,
        accounts: accounts.value ?? const [],
        expenseCategories: expense.value ?? const [],
        incomeCategories: income.value ?? const [],
        onSubmit: onSubmit,
        isSaving: isSaving,
      ),
    );
  }
}

class _TransactionFormView extends ConsumerWidget {
  const _TransactionFormView({required this.initial, required this.form});

  final TransactionDetails? initial;
  final Widget Function(ValueChanged<TransactionDraft> onSubmit, bool saving)
  form;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final editor = ref.watch(transactionEditorProvider);
    final transaction = initial;
    final l10n = context.l10n;

    ref.listen(transactionEditorProvider, (_, next) {
      if (next case AsyncError(:final error)) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text(l10n.transactionError(error))));
      }
    });

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: BlurAppBar(
        title: Text(
          transaction == null
              ? l10n.addTransactionTitle
              : l10n.editTransactionTitle,
        ),
        actions: [
          if (transaction != null)
            IconButton(
              tooltip: l10n.deleteTransactionTooltip,
              icon: const Icon(AppIcons.delete),
              onPressed: editor.isLoading
                  ? null
                  : () => _delete(context, ref, transaction),
            ),
        ],
      ),
      body: form((draft) => _save(context, ref, draft), editor.isLoading),
    );
  }

  Future<void> _save(
    BuildContext context,
    WidgetRef ref,
    TransactionDraft draft,
  ) async {
    final saved = await ref
        .read(transactionEditorProvider.notifier)
        .save(id: initial?.id, draft: draft);
    if (saved && context.mounted) context.pop();
  }

  Future<void> _delete(
    BuildContext context,
    WidgetRef ref,
    TransactionDetails transaction,
  ) async {
    final editor = ref.read(transactionEditorProvider.notifier);
    // Disimpan sekarang karena halaman ini sudah ditutup saat undo ditekan.
    final repository = ref.read(transactionRepositoryProvider);
    final messenger = ScaffoldMessenger.of(context);
    final l10n = context.l10n;
    final name = transaction.type == TransactionType.transfer
        ? 'Transfer'
        : (transaction.categoryName ?? l10n.transactionFallbackName);

    final confirmed = await ConfirmDeleteDialog.show(
      context,
      itemName: name,
      message: l10n.transactionDeleteMessage,
    );
    if (!confirmed) return;

    final deleted = await editor.delete(transaction.id);
    if (!deleted || !context.mounted) return;
    context.pop();
    showUndoSnackBar(
      messenger,
      message: l10n.transactionDeleted,
      label: l10n.undo,
      onUndo: () async {
        try {
          await repository.restoreTransaction(transaction.id);
        } on TransactionException catch (e) {
          messenger.showSnackBar(
            SnackBar(content: Text(l10n.transactionError(e))),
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
