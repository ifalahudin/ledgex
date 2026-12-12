import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../core/domain/finance_enums.dart';
import '../features/accounts/presentation/account_form_screen.dart';
import '../features/accounts/presentation/accounts_screen.dart';
import '../features/budget/presentation/budget_form_screen.dart';
import '../features/budget/presentation/budget_screen.dart';
import '../features/categories/presentation/categories_screen.dart';
import '../features/categories/presentation/category_form_screen.dart';
import '../features/home/presentation/home_screen.dart';
import '../features/recap/presentation/recap_screen.dart';
import '../features/settings/presentation/intro_screen.dart';
import '../features/settings/presentation/settings_providers.dart';
import '../features/settings/presentation/settings_screen.dart';
import '../features/transactions/presentation/transaction_form_screen.dart';
import '../features/transactions/presentation/transactions_screen.dart';
import 'app_shell.dart';

part 'router.g.dart';

abstract final class AppRoutes {
  static const home = '/';

  /// Intro saat aplikasi pertama kali dibuka.
  static const intro = '/intro';

  static const transactions = '/transactions';
  // Form transaksi berada di luar shell (route top-level), karena dibuka
  // dari dua tab berbeda (Beranda & Transaksi).
  static const newTransaction = '/transaction/new';
  static String editTransaction(String id) => '/transaction/$id/edit';

  // Halaman top-level (menutupi nav bar).
  static const recap = '/recap';
  static const settings = '/settings';

  static const budget = '/budget';
  static const newBudget = '/budget/new';
  static const newTotalBudget = '/budget/new?kind=total';
  static String editBudget(String id) => '/budget/$id/edit';

  static const accounts = '/accounts';
  static const newAccount = '/accounts/new';
  static String editAccount(String id) => '/accounts/$id/edit';

  static const categories = '/categories';
  static String newCategory(CategoryType type) =>
      '/categories/new?type=${type.name}';
  static String editCategory(String id) => '/categories/$id/edit';
}

@Riverpod(keepAlive: true)
GoRouter router(Ref ref) {
  final rootKey = GlobalKey<NavigatorState>();

  return GoRouter(
    navigatorKey: rootKey,
    // Dibaca sekali (bukan watch) agar router tidak dibuat ulang saat
    // intro selesai; intro sendiri yang berpindah ke Beranda.
    initialLocation: ref.read(initialPreferencesProvider).onboardingCompleted
        ? AppRoutes.home
        : AppRoutes.intro,
    routes: [
      GoRoute(
        path: AppRoutes.intro,
        parentNavigatorKey: rootKey,
        builder: (context, state) => const IntroScreen(),
      ),
      GoRoute(
        path: AppRoutes.newTransaction,
        parentNavigatorKey: rootKey,
        builder: (context, state) => const TransactionFormScreen(),
      ),
      GoRoute(
        path: '/transaction/:id/edit',
        parentNavigatorKey: rootKey,
        builder: (context, state) =>
            TransactionFormScreen(transactionId: state.pathParameters['id']),
      ),
      GoRoute(
        path: AppRoutes.recap,
        parentNavigatorKey: rootKey,
        builder: (context, state) => const RecapScreen(),
      ),
      GoRoute(
        path: AppRoutes.settings,
        parentNavigatorKey: rootKey,
        builder: (context, state) => const SettingsScreen(),
      ),
      // Urutan branch = urutan tab di AppShell.
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) => AppShell(shell: shell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.home,
                builder: (context, state) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.transactions,
                builder: (context, state) => const TransactionsScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.budget,
                builder: (context, state) => const BudgetScreen(),
                routes: [
                  GoRoute(
                    path: 'new',
                    parentNavigatorKey: rootKey,
                    builder: (context, state) => BudgetFormScreen(
                      preferTotal: state.uri.queryParameters['kind'] == 'total',
                    ),
                  ),
                  GoRoute(
                    path: ':id/edit',
                    parentNavigatorKey: rootKey,
                    builder: (context, state) =>
                        BudgetFormScreen(budgetId: state.pathParameters['id']),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.accounts,
                builder: (context, state) => const AccountsScreen(),
                routes: [
                  // Form dibuka di root navigator agar menutupi bottom nav.
                  GoRoute(
                    path: 'new',
                    parentNavigatorKey: rootKey,
                    builder: (context, state) => const AccountFormScreen(),
                  ),
                  GoRoute(
                    path: ':id/edit',
                    parentNavigatorKey: rootKey,
                    builder: (context, state) => AccountFormScreen(
                      accountId: state.pathParameters['id'],
                    ),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.categories,
                builder: (context, state) => const CategoriesScreen(),
                routes: [
                  GoRoute(
                    path: 'new',
                    parentNavigatorKey: rootKey,
                    builder: (context, state) => CategoryFormScreen(
                      initialType:
                          CategoryType.values
                              .asNameMap()[state.uri.queryParameters['type']] ??
                          CategoryType.expense,
                    ),
                  ),
                  GoRoute(
                    path: ':id/edit',
                    parentNavigatorKey: rootKey,
                    builder: (context, state) => CategoryFormScreen(
                      categoryId: state.pathParameters['id'],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    ],
  );
}
