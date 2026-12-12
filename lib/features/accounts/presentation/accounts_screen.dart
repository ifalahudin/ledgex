import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/router.dart';
import '../../../core/l10n/app_l10n.dart';
import '../../../core/widgets/blur_app_bar.dart';
import '../domain/account.dart';
import 'account_providers.dart';
import 'accounts_l10n.dart';
import 'widgets/account_tile.dart';
import 'widgets/total_balance_card.dart';

/// Daftar akun. Tombol "Tambah Akun" ada di `AppShell`.
class AccountsScreen extends ConsumerWidget {
  const AccountsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final accounts = ref.watch(accountsProvider);
    final l10n = context.l10n;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: BlurAppBar(title: Text(l10n.accountsTitle)),
      body: switch (accounts.value) {
        final List<Account> value => _AccountList(accounts: value),
        null when accounts.hasError => Center(
          child: Text(l10n.accountsLoadError),
        ),
        null => const Center(child: CircularProgressIndicator()),
      },
    );
  }
}

class _AccountList extends StatelessWidget {
  const _AccountList({required this.accounts});

  final List<Account> accounts;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ListView(
      // Ruang ekstra di bawah agar item terakhir tidak tertutup FAB dan
      // floating nav bar (tingginya sudah masuk ke padding.bottom).
      padding: EdgeInsets.fromLTRB(
        16,
        MediaQuery.paddingOf(context).top + 8,
        16,
        MediaQuery.paddingOf(context).bottom + 88,
      ),
      children: [
        TotalBalanceCard(
          total: accounts.totalBalance,
          accountCount: accounts.length,
        ),
        const SizedBox(height: 24),
        Text(
          l10n.accountListHeader,
          style: Theme.of(context).textTheme.titleSmall,
        ),
        const SizedBox(height: 8),
        if (accounts.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 32),
            child: Center(child: Text(l10n.noAccounts)),
          ),
        for (final account in accounts)
          AccountTile(
            account: account,
            onTap: () => context.push(AppRoutes.editAccount(account.id)),
          ),
      ],
    );
  }
}
