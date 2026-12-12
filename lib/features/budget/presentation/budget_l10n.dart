import '../../../core/l10n/app_l10n.dart';
import '../domain/budget_exceptions.dart';

/// Teks fitur Budget.
extension BudgetL10n on AppL10n {
  String get budgetTitle => 'Budget';
  String get budgetLoadError =>
      tr('Gagal memuat budget', 'Failed to load the budget');
  String get budgetNotFound => tr('Budget tidak ditemukan', 'Budget not found');

  // Daftar.
  String get noTotalBudget =>
      tr('Belum ada budget total', 'No total budget yet');
  String get totalBudgetHint => tr(
    'Batas semua pengeluaran bulan ini.',
    'A limit for all expenses this month.',
  );
  String get setUp => tr('Atur', 'Set up');
  String get perCategory => tr('Per Kategori', 'By Category');
  String allocated(String allocated, String total) => tr(
    'Dialokasikan $allocated dari $total',
    '$allocated allocated of $total',
  );
  String get overAllocated => tr(
    'Jumlah budget kategori melebihi budget total.',
    'Category budgets add up to more than the total budget.',
  );
  String get noCategoryBudgets => tr(
    'Belum ada budget per kategori. Tekan "Tambah Budget" untuk membatasi '
        'kategori tertentu.',
    'No category budgets yet. Tap "Add Budget" to limit a specific '
        'category.',
  );
  String budgetLimit(String amount) => 'Budget $amount';

  // Kartu total.
  String get totalBudgetTitle => tr('Budget Total', 'Total Budget');
  String get overLabel => tr('Lebih', 'Over');
  String get leftLabel => tr('Sisa', 'Left');
  String get usedLabel => tr('Terpakai', 'Spent');
  String budgetUsedSemantics(int percent) =>
      tr('Budget terpakai $percent%', 'Budget $percent% used');

  // Kosong & salin.
  String noBudgetIn(String month) =>
      tr('Belum ada budget di $month', 'No budget for $month yet');
  String get emptyBudgetBody => tr(
    'Tetapkan batas pengeluaran bulan ini, total atau per kategori. Sisa '
        'budget dihitung otomatis dari pengeluaranmu.',
    'Set a spending limit for this month, in total or per category. What '
        'is left is calculated from your expenses automatically.',
  );
  String copyFrom(String month) => tr('Salin dari $month', 'Copy from $month');
  String budgetsIn(int n, String month) =>
      '${count(n, 'budget', 'budget', 'budgets')} ${tr('di', 'in')} $month';
  String get copyFailed =>
      tr('Gagal menyalin budget', 'Failed to copy budgets');
  String get nothingToCopy =>
      tr('Tidak ada budget yang bisa disalin', 'No budgets could be copied');
  String budgetsCopied(int n) =>
      '${count(n, 'budget', 'budget', 'budgets')} ${tr('disalin', 'copied')}';

  // Form.
  String get addBudgetTitle => tr('Tambah Budget', 'Add Budget');
  String get editBudgetTitle => tr('Edit Budget', 'Edit Budget');
  String get deleteBudgetTooltip => tr('Hapus budget', 'Delete budget');
  String get totalBudgetName => tr('Budget total', 'Total budget');
  String categoryBudgetName(String category) =>
      tr('Budget $category', '$category budget');
  String get budgetDeleteMessage => tr(
    'Budget ini akan dihapus. Transaksi tidak terpengaruh.',
    'This budget will be deleted. Transactions are not affected.',
  );
  String get budgetDeleted => tr('Budget dihapus', 'Budget deleted');
  String get monthLabel => tr('Bulan', 'Month');
  String get spendingLimit => tr('Batas pengeluaran', 'Spending limit');
  String get spendingLimitRequired =>
      tr('Batas pengeluaran wajib diisi', 'Spending limit is required');
  String get nothingToAdd => tr(
    'Bulan ini sudah punya budget total dan semua kategori pengeluaran '
        'sudah punya budget. Ubah budget yang ada dari halaman Budget.',
    'This month already has a total budget and every expense category has '
        'a budget. Edit an existing one from the Budget tab.',
  );
  String get kindTotal => 'Total';
  String get kindPerCategory => tr('Per kategori', 'Per category');
  String get kindTotalHint => tr(
    'Batas untuk semua pengeluaran bulan ini.',
    'A limit for all expenses this month.',
  );
  String get kindCategoryHint => tr(
    'Batas untuk satu kategori pengeluaran.',
    'A limit for one expense category.',
  );
  String get budgetCategoryLabel => tr('Kategori', 'Category');
  String get pickCategory =>
      tr('Pilih kategori dulu', 'Choose a category first');
  String get budgetFor => tr('Budget untuk', 'Budget for');
  String get allExpensesTotal =>
      tr('Semua pengeluaran (total)', 'All expenses (total)');

  /// Pesan error untuk ditampilkan ke user.
  String budgetError(Object error) => switch (error) {
    InvalidBudgetException(:final reason) => switch (reason) {
      BudgetInvalidReason.nonPositiveAmount => tr(
        'Nominal harus lebih dari Rp0',
        'Amount must be more than Rp0',
      ),
      BudgetInvalidReason.categoryUnavailable => tr(
        'Kategori sudah dihapus atau bukan kategori pengeluaran',
        'The category was deleted or is not an expense category',
      ),
    },
    BudgetAlreadySetException() => tr(
      'Budget untuk periode ini sudah ada',
      'A budget for this period already exists',
    ),
    BudgetNotFoundException() => budgetNotFound,
    _ => tr(
      'Terjadi kesalahan, silakan coba lagi',
      'Something went wrong, please try again',
    ),
  };
}
