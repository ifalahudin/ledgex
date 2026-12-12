import '../../../core/l10n/app_l10n.dart';
import '../domain/transaction_csv.dart';

/// Teks fitur Pengaturan (termasuk intro dan export/import CSV).
extension SettingsL10n on AppL10n {
  String get settingsTitle => tr('Pengaturan', 'Settings');
  String get appearanceSection => tr('Tampilan', 'Appearance');
  String get darkMode => tr('Mode gelap', 'Dark mode');
  String get followsSystem => tr(
    'Saat ini mengikuti pengaturan sistem',
    'Currently follows the system setting',
  );
  String get languageLabel => tr('Bahasa', 'Language');
  String get dataSection => 'Data';
  String get settingsSaveFailed => tr(
    'Pengaturan gagal disimpan, silakan coba lagi',
    'Could not save the setting, please try again',
  );

  // Export.
  String get exportTitle => tr('Export CSV (backup)', 'Export CSV (backup)');
  String get exportSubtitle => tr(
    'Semua transaksi & akun, bisa dibuka di Excel / Google Sheets',
    'All transactions & accounts, opens in Excel / Google Sheets',
  );
  String get exportFailed =>
      tr('Export gagal, silakan coba lagi', 'Export failed, please try again');
  String get nothingToExport => tr(
    'Belum ada transaksi untuk diexport',
    'There are no transactions to export yet',
  );
  String exported(int n) => tr(
    '$n transaksi diexport',
    '${count(n, '', 'transaction', 'transactions')} exported',
  );
  String get shareSubject =>
      tr('Backup transaksi Ledgex', 'Ledgex transactions backup');

  // Import.
  String get importTitle => tr('Import CSV (restore)', 'Import CSV (restore)');
  String get importSubtitle => tr(
    'Dari file hasil Export CSV. Transaksi yang sudah ada dilewati',
    'From an exported CSV file. Existing transactions are skipped',
  );
  String get pickBackupFile =>
      tr('Pilih file backup CSV', 'Choose a CSV backup file');
  String get importUnreadableTitle =>
      tr('File tidak bisa diimport', 'This file cannot be imported');
  String get fileCannotBeOpened =>
      tr('File tidak bisa dibuka.', 'The file could not be opened.');
  String get fileHasNoTransactions =>
      tr('File tidak berisi transaksi', 'The file contains no transactions');
  String get allTransactionsExist => tr(
    'Semua transaksi di file sudah ada',
    'Every transaction in the file already exists',
  );
  String get importFailed => tr(
    'Import gagal, tidak ada data yang diubah',
    'Import failed, nothing was changed',
  );
  String imported(int n) => tr(
    '$n transaksi diimport',
    '${count(n, '', 'transaction', 'transactions')} imported',
  );

  // Pratinjau import.
  String get importPreviewTitle =>
      tr('Import transaksi?', 'Import transactions?');
  String newTransactions(int n) => tr(
    '$n transaksi baru akan ditambahkan.',
    '${count(n, '', 'new transaction', 'new transactions')} will be added.',
  );
  String duplicatesSkipped(int n) => tr(
    '$n transaksi dilewati karena sudah ada.',
    '${count(n, '', 'transaction is', 'transactions are')} skipped because '
        '${n == 1 ? 'it already exists' : 'they already exist'}.',
  );
  String get newAccountsLabel => tr('Akun baru:', 'New accounts:');
  String get newCategoriesLabel => tr('Kategori baru:', 'New categories:');
  String initialBalanceOf(String amount) =>
      tr('saldo awal $amount', 'initial balance $amount');
  String get existingUnchanged => tr(
    'Transaksi & akun yang sudah ada tidak diubah.',
    'Existing transactions & accounts are not changed.',
  );
  String get importAction => 'Import';

  /// Baris CSV yang tidak sesuai format, misal
  /// `Baris 3: tanggal "2026-12-02" harus berformat dd-MM-yyyy`.
  String csvError(TransactionCsvFormatException e) {
    final v = e.value ?? '';
    final message = switch (e.kind) {
      CsvError.emptyFile => tr('File kosong', 'The file is empty'),
      CsvError.header => tr(
        'Header harus: ${TransactionCsv.header.join(',')}',
        'The header must be: ${TransactionCsv.header.join(',')}',
      ),
      CsvError.columnCount => tr(
        'Jumlah kolom $v, seharusnya ${TransactionCsv.header.length}',
        '$v columns, expected ${TransactionCsv.header.length}',
      ),
      CsvError.emptyId => tr('id kosong', 'id is empty'),
      CsvError.date => tr(
        'tanggal "$v" harus berformat dd-MM-yyyy',
        'date "$v" must use the dd-MM-yyyy format',
      ),
      CsvError.time => tr(
        'jam "$v" harus berformat HH:mm',
        'time "$v" must use the HH:mm format',
      ),
      CsvError.type => tr('jenis "$v" tidak dikenal', 'unknown type "$v"'),
      CsvError.amountFormat => tr(
        'nominal "$v" harus bilangan bulat tanpa titik',
        'amount "$v" must be a whole number without dots',
      ),
      CsvError.amountNotPositive => tr(
        'nominal harus lebih dari 0',
        'amount must be more than 0',
      ),
      CsvError.emptyAccount => tr('akun kosong', 'account is empty'),
      CsvError.nameTooLong => tr(
        '$v lebih dari ${TransactionCsv.maxNameLength} karakter',
        '$v is longer than ${TransactionCsv.maxNameLength} characters',
      ),
      CsvError.noteTooLong => tr(
        'catatan lebih dari ${TransactionCsv.maxNoteLength} karakter',
        'note is longer than ${TransactionCsv.maxNoteLength} characters',
      ),
      CsvError.transferNeedsTarget => tr(
        'transfer wajib punya akun_tujuan',
        'a transfer needs akun_tujuan',
      ),
      CsvError.transferHasCategory => tr(
        'transfer tidak boleh punya kategori',
        'a transfer cannot have a kategori',
      ),
      CsvError.sameAccount => tr(
        'akun_tujuan tidak boleh sama dengan akun',
        'akun_tujuan must differ from akun',
      ),
      CsvError.categoryRequired => tr(
        '$v wajib punya kategori',
        '$v needs a kategori',
      ),
      CsvError.targetOnlyForTransfer => tr(
        'akun_tujuan hanya untuk transfer',
        'akun_tujuan is only for transfers',
      ),
      CsvError.accountType => tr(
        'jenis akun "$v" tidak dikenal',
        'unknown account type "$v"',
      ),
      CsvError.duplicateAccount => tr(
        'saldo awal akun "$v" muncul lebih dari sekali',
        'initial balance for account "$v" appears more than once',
      ),
    };
    return tr('Baris ${e.line}: $message', 'Line ${e.line}: $message');
  }

  // Intro.
  String get skip => tr('Lewati', 'Skip');
  String get next => tr('Lanjut', 'Next');
  String get getStarted => tr('Mulai', 'Get started');
  String get introWelcomeTitle =>
      tr('Selamat datang di Ledgex', 'Welcome to Ledgex');
  String get introWelcomeBody => tr(
    'Catatan keuangan pribadi yang sederhana. Pilih bahasa yang kamu suka.',
    'A simple personal finance ledger. Choose the language you prefer.',
  );
  String get introRecordTitle =>
      tr('Catat setiap transaksi', 'Record every transaction');
  String get introRecordBody => tr(
    'Pemasukan, pengeluaran, dan transfer antar akun. Saldo setiap akun '
        'dihitung otomatis.',
    'Income, expenses, and transfers between accounts. Every balance is '
        'calculated for you.',
  );
  String get introBudgetTitle =>
      tr('Atur budget & lihat rekap', 'Set budgets & see recaps');
  String get introBudgetBody => tr(
    'Tetapkan batas pengeluaran bulanan, dapat peringatan saat hampir habis, '
        'dan bandingkan dengan bulan lalu.',
    'Set monthly spending limits, get a warning when you are close, and '
        'compare with last month.',
  );
  String get introPrivacyTitle =>
      tr('Datamu tetap di perangkat', 'Your data stays on your device');
  String get introPrivacyBody => tr(
    'Tanpa akun dan tanpa internet. Backup kapan saja lewat Export CSV di '
        'Pengaturan.',
    'No sign-up and no internet needed. Back up any time with Export CSV '
        'in Settings.',
  );
  String introPage(int page, int total) =>
      tr('Halaman $page dari $total', 'Page $page of $total');
}
