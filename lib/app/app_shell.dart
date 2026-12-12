import 'dart:ui' show ImageFilter;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../features/categories/presentation/category_providers.dart';
import 'router.dart';

/// Kerangka utama dengan navigation bar melayang (floating) berbentuk pil.
/// Setiap tab punya stack navigasinya sendiri.
///
/// - `extendBody: true` membuat konten terlihat di belakang nav bar. Tinggi
///   nav bar masuk ke `MediaQuery.padding.bottom`, jadi list di setiap tab
///   wajib menambahkan `MediaQuery.paddingOf(context).bottom` pada padding
///   bawahnya (+ ruang untuk FAB).
/// - Nav bar semi-transparan dengan blur ([_blurSigma]) pada konten di
///   belakangnya (efek kaca buram).
/// - Nav bar hanya menampilkan ikon; nama tab menjadi tooltip & label
///   pembaca layar.
/// - **FAB setiap tab didefinisikan di sini** (lihat [_fabFor]), bukan di
///   Scaffold halaman. Dengan begitu Flutter otomatis menaruh FAB di atas
///   nav bar dan menggesernya saat SnackBar muncul.
class AppShell extends ConsumerWidget {
  const AppShell({super.key, required this.shell});

  final StatefulNavigationShell shell;

  /// Kekuatan blur di belakang nav bar (≈ 5 px).
  static const _blurSigma = 5.0;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scheme = Theme.of(context).colorScheme;
    final barColor =
        (scheme.brightness == Brightness.light
                ? scheme.surfaceContainerLowest
                : scheme.surfaceContainerHigh)
            .withValues(alpha: 0.72);

    return Scaffold(
      extendBody: true,
      body: shell,
      floatingActionButton: _fabFor(context, ref, shell.currentIndex),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.fromLTRB(48, 0, 48, 16),
        child: DecoratedBox(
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
              filter: ImageFilter.blur(sigmaX: _blurSigma, sigmaY: _blurSigma),
              child: Material(
                color: barColor,
                child: NavigationBar(
                  height: 60,
                  selectedIndex: shell.currentIndex,
                  onDestinationSelected: (index) => shell.goBranch(
                    index,
                    initialLocation: index == shell.currentIndex,
                  ),
                  destinations: const [
                    NavigationDestination(
                      icon: Icon(Icons.home_outlined),
                      selectedIcon: Icon(Icons.home),
                      label: 'Beranda',
                    ),
                    NavigationDestination(
                      icon: Icon(Icons.receipt_long_outlined),
                      selectedIcon: Icon(Icons.receipt_long),
                      label: 'Transaksi',
                    ),
                    NavigationDestination(
                      icon: Icon(Icons.savings_outlined),
                      selectedIcon: Icon(Icons.savings),
                      label: 'Budget',
                    ),
                    NavigationDestination(
                      icon: Icon(Icons.account_balance_wallet_outlined),
                      selectedIcon: Icon(Icons.account_balance_wallet),
                      label: 'Akun',
                    ),
                    NavigationDestination(
                      icon: Icon(Icons.category_outlined),
                      selectedIcon: Icon(Icons.category),
                      label: 'Kategori',
                    ),
                  ],
                ),
              ),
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
    FloatingActionButton fab(String key, String tooltip, VoidCallback onTap) =>
        FloatingActionButton(
          key: ValueKey(key),
          tooltip: tooltip,
          onPressed: onTap,
          child: const Icon(Icons.add),
        );

    // Beranda (0) sengaja tanpa FAB; transaksi ditambah dari tab Transaksi.
    return switch (index) {
      1 => fab(
        'fab-transactions',
        'Tambah Transaksi',
        () => context.push(AppRoutes.newTransaction),
      ),
      2 => fab(
        'fab-budget',
        'Tambah Budget',
        () => context.push(AppRoutes.newBudget),
      ),
      3 => fab(
        'fab-accounts',
        'Tambah Akun',
        () => context.push(AppRoutes.newAccount),
      ),
      4 => fab(
        'fab-categories',
        'Tambah Kategori',
        () => context.push(
          AppRoutes.newCategory(ref.read(selectedCategoryTypeProvider)),
        ),
      ),
      _ => null,
    };
  }
}
