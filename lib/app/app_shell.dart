import 'dart:ui' show ImageFilter;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../core/l10n/app_l10n.dart';
import '../core/widgets/app_icons.dart';
import '../features/categories/presentation/category_providers.dart';
import 'router.dart';
import 'theme/app_theme.dart';

/// Kerangka utama dengan navigation bar melayang (floating) berbentuk pil.
/// Setiap tab punya stack navigasinya sendiri.
///
/// - `extendBody: true` membuat konten terlihat di belakang nav bar. Tinggi
///   nav bar masuk ke `MediaQuery.padding.bottom`, jadi list di setiap tab
///   wajib menambahkan `MediaQuery.paddingOf(context).bottom` pada padding
///   bawahnya (+ ruang untuk FAB).
/// - Lebar nav bar **tetap** ([barWidth]): tidak ikut melebar saat window
///   diperlebar, tapi menyusut di layar yang lebih sempit.
/// - Nav bar semi-transparan dengan blur (`AppTheme.glassBlurSigma`) pada
///   konten di belakangnya (efek kaca buram), sama seperti `BlurAppBar`.
/// - Nav bar hanya menampilkan ikon; nama tab menjadi tooltip & label
///   pembaca layar.
/// - **FAB setiap tab didefinisikan di sini** (lihat [_fabFor]), bukan di
///   Scaffold halaman. Dengan begitu Flutter otomatis menaruh FAB di atas
///   nav bar dan menggesernya saat SnackBar muncul.
class AppShell extends ConsumerWidget {
  const AppShell({super.key, required this.shell});

  final StatefulNavigationShell shell;

  /// Lebar nav bar: lebar ponsel 412 dp dikurangi margin 48 di kiri-kanan.
  static const barWidth = 316.0;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      extendBody: true,
      body: shell,
      floatingActionButton: _fabFor(context, ref, shell.currentIndex),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.fromLTRB(48, 0, 48, 16),
        child: Align(
          heightFactor: 1,
          child: SizedBox(width: barWidth, child: _bar(context)),
        ),
      ),
    );
  }

  Widget _bar(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final l10n = context.l10n;
    final barColor =
        (scheme.brightness == Brightness.light
                ? scheme.surfaceContainerLowest
                : scheme.surfaceContainerHigh)
            .withValues(alpha: AppTheme.glassOpacity);

    return DecoratedBox(
      decoration: ShapeDecoration(
        shape: const StadiumBorder(),
        shadows: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.18),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipPath(
        clipper: const ShapeBorderClipper(shape: StadiumBorder()),
        child: BackdropFilter(
          filter: ImageFilter.blur(
            sigmaX: AppTheme.glassBlurSigma,
            sigmaY: AppTheme.glassBlurSigma,
          ),
          child: Material(
            color: barColor,
            child: NavigationBar(
              height: 60,
              selectedIndex: shell.currentIndex,
              onDestinationSelected: (index) => shell.goBranch(
                index,
                initialLocation: index == shell.currentIndex,
              ),
              destinations: [
                NavigationDestination(
                  icon: const Icon(AppIcons.home),
                  selectedIcon: const Icon(AppIcons.homeActive),
                  label: l10n.tabHome,
                ),
                NavigationDestination(
                  icon: const Icon(AppIcons.transactions),
                  selectedIcon: const Icon(AppIcons.transactionsActive),
                  label: l10n.tabTransactions,
                ),
                NavigationDestination(
                  icon: const Icon(AppIcons.budget),
                  selectedIcon: const Icon(AppIcons.budgetActive),
                  label: l10n.tabBudget,
                ),
                NavigationDestination(
                  icon: const Icon(AppIcons.accounts),
                  selectedIcon: const Icon(AppIcons.accountsActive),
                  label: l10n.tabAccounts,
                ),
                NavigationDestination(
                  icon: const Icon(AppIcons.categories),
                  selectedIcon: const Icon(AppIcons.categoriesActive),
                  label: l10n.tabCategories,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// FAB (ikon "+" saja; aksinya ada di tooltip) untuk tab [index];
  /// `null` jika tab itu tidak punya FAB.
  /// Urutan indeks mengikuti urutan branch di `router.dart`.
  Widget? _fabFor(BuildContext context, WidgetRef ref, int index) {
    final l10n = context.l10n;
    FloatingActionButton fab(String key, String tooltip, VoidCallback onTap) =>
        FloatingActionButton(
          key: ValueKey(key),
          tooltip: tooltip,
          onPressed: onTap,
          child: const Icon(AppIcons.add),
        );

    // Beranda (0) sengaja tanpa FAB; transaksi ditambah dari tab Transaksi.
    return switch (index) {
      1 => fab(
        'fab-transactions',
        l10n.addTransaction,
        () => context.push(AppRoutes.newTransaction),
      ),
      2 => fab(
        'fab-budget',
        l10n.addBudget,
        () => context.push(AppRoutes.newBudget),
      ),
      3 => fab(
        'fab-accounts',
        l10n.addAccount,
        () => context.push(AppRoutes.newAccount),
      ),
      4 => fab(
        'fab-categories',
        l10n.addCategory,
        () => context.push(
          AppRoutes.newCategory(ref.read(selectedCategoryTypeProvider)),
        ),
      ),
      _ => null,
    };
  }
}

extension _ShellL10n on AppL10n {
  String get tabHome => tr('Beranda', 'Home');
  String get tabTransactions => tr('Transaksi', 'Transactions');
  String get tabBudget => 'Budget';
  String get tabAccounts => tr('Akun', 'Accounts');
  String get tabCategories => tr('Kategori', 'Categories');
  String get addTransaction => tr('Tambah Transaksi', 'Add Transaction');
  String get addBudget => tr('Tambah Budget', 'Add Budget');
  String get addAccount => tr('Tambah Akun', 'Add Account');
  String get addCategory => tr('Tambah Kategori', 'Add Category');
}
