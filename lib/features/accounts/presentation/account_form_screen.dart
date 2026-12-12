import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/app_l10n.dart';
import '../../../core/l10n/common_l10n.dart';
import '../../../core/widgets/app_icons.dart';
import '../../../core/widgets/blur_app_bar.dart';
import '../../../core/widgets/confirm_delete_dialog.dart';
import '../../../core/widgets/undo_snack_bar.dart';
import '../data/account_repository_provider.dart';
import '../domain/account.dart';
import '../domain/account_exceptions.dart';
import 'account_providers.dart';
import 'accounts_l10n.dart';
import 'widgets/account_form.dart';

/// Halaman tambah akun ([accountId] null) atau edit akun.
class AccountFormScreen extends ConsumerWidget {
  const AccountFormScreen({super.key, this.accountId});

  final String? accountId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final id = accountId;
    if (id == null) return const _AccountFormView();

    // Pakai nilai terakhir walau sedang refresh, agar isian form tidak hilang.
    final async = ref.watch(accountProvider(id));
    final l10n = context.l10n;
    if (async.hasValue) {
      final account = async.value;
      return account == null
          ? _Message(l10n.accountNotFound)
          : _AccountFormView(initial: account);
    }
    return _Message(async.hasError ? l10n.accountLoadError : null);
  }
}

class _AccountFormView extends ConsumerWidget {
  const _AccountFormView({this.initial});

  final Account? initial;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final editor = ref.watch(accountEditorProvider);
    final account = initial;
    final l10n = context.l10n;

    ref.listen(accountEditorProvider, (_, next) {
      if (next case AsyncError(:final error)
          when error is! AccountNameTakenException) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text(l10n.accountError(error))));
      }
    });

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: BlurAppBar(
        title: Text(
          account == null ? l10n.addAccountTitle : l10n.editAccountTitle,
        ),
        actions: [
          if (account != null)
            IconButton(
              tooltip: l10n.deleteAccountTooltip,
              icon: const Icon(AppIcons.delete),
              onPressed: editor.isLoading
                  ? null
                  : () => _delete(context, ref, account),
            ),
        ],
      ),
      body: AccountForm(
        initial: account,
        isSaving: editor.isLoading,
        nameError: switch (editor) {
          AsyncError(error: final AccountNameTakenException e) =>
            l10n.accountError(e),
          _ => null,
        },
        onNameChanged: ref.read(accountEditorProvider.notifier).clearError,
        onSubmit: (draft) => _save(context, ref, draft),
      ),
    );
  }

  Future<void> _save(
    BuildContext context,
    WidgetRef ref,
    AccountDraft draft,
  ) async {
    final saved = await ref
        .read(accountEditorProvider.notifier)
        .save(id: initial?.id, draft: draft);
    if (saved && context.mounted) context.pop();
  }

  Future<void> _delete(
    BuildContext context,
    WidgetRef ref,
    Account account,
  ) async {
    final editor = ref.read(accountEditorProvider.notifier);
    // Disimpan sekarang karena halaman ini sudah ditutup saat undo ditekan.
    final repository = ref.read(accountRepositoryProvider);
    final messenger = ScaffoldMessenger.of(context);
    final l10n = context.l10n;

    final count = await editor.countTransactions(account.id);
    if (!context.mounted) return;
    final confirmed = await ConfirmDeleteDialog.show(
      context,
      itemName: account.name,
      message: count == 0
          ? l10n.accountHasNoTransactions
          : l10n.accountDeleteCascade(count),
    );
    if (!confirmed) return;

    final token = await editor.delete(account.id);
    if (token == null || !context.mounted) return;
    context.pop();
    showUndoSnackBar(
      messenger,
      message: l10n.accountDeleted(account.name),
      label: l10n.undo,
      onUndo: () => repository.restoreAccount(account.id, token),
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
