import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../domain/finance_enums.dart';
import '../domain/settings_enums.dart';

const _uuid = Uuid();

/// Membuat UUID v4 baru untuk primary key.
/// Harus publik karena dipanggil dari kode hasil generate drift.
String generateId() => _uuid.v4();

/// Kolom wajib untuk setiap tabel: UUID, timestamp, dan soft delete.
///
/// `DateTime` disimpan drift sebagai unix timestamp (detik), jadi selalu
/// absolut/UTC; saat dibaca kembali menjadi waktu lokal.
/// `updatedAt` wajib di-set manual oleh repository setiap kali update.
mixin BaseColumns on Table {
  TextColumn get id => text().clientDefault(generateId)();
  DateTimeColumn get createdAt => dateTime().clientDefault(DateTime.now)();
  DateTimeColumn get updatedAt => dateTime().clientDefault(DateTime.now)();
  DateTimeColumn get deletedAt => dateTime().nullable()();
}

/// Akun / dompet: tunai, rekening bank, e-wallet.
///
/// Saldo **tidak disimpan**; saldo = `initialBalance` + Σ transaksi.
@DataClassName('AccountRow')
class Accounts extends Table with BaseColumns {
  TextColumn get name => text().withLength(min: 1, max: 50)();
  TextColumn get type => textEnum<AccountType>()();

  /// Saldo awal dalam Rupiah. Boleh negatif (misal kartu kredit / utang).
  IntColumn get initialBalance => integer().withDefault(const Constant(0))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Kategori pemasukan / pengeluaran.
@DataClassName('CategoryRow')
class Categories extends Table with BaseColumns {
  TextColumn get name => text().withLength(min: 1, max: 50)();
  TextColumn get type => textEnum<CategoryType>()();

  /// Kunci ikon (dipetakan ke `IconData` di layer presentation).
  TextColumn get icon => text()();

  /// Urutan tampil; kecil di atas.
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();

  /// `true` untuk kategori bawaan aplikasi.
  BoolColumn get isDefault => boolean().withDefault(const Constant(false))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Transaksi. Nominal selalu positif; arah ditentukan oleh [type].
///
/// - `income` / `expense`: wajib `categoryId`, `toAccountId` harus null.
/// - `transfer`: wajib `toAccountId` (≠ `accountId`), `categoryId` harus null.
///
/// Aturan di atas dijaga oleh CHECK constraint di level database.
/// Kecocokan jenis kategori dengan jenis transaksi dijaga di repository.
@DataClassName('TransactionRow')
@TableIndex(name: 'idx_transactions_date', columns: {#date})
@TableIndex(name: 'idx_transactions_account', columns: {#accountId})
@TableIndex(name: 'idx_transactions_to_account', columns: {#toAccountId})
@TableIndex(name: 'idx_transactions_category', columns: {#categoryId})
class Transactions extends Table with BaseColumns {
  TextColumn get type => textEnum<TransactionType>()();
  // Pola resmi drift untuk CHECK constraint yang merujuk kolomnya sendiri.
  // ignore: recursive_getters
  IntColumn get amount => integer().check(amount.isBiggerThanValue(0))();

  /// Tanggal & jam transaksi terjadi (bukan waktu input).
  DateTimeColumn get date => dateTime()();

  /// Akun sumber (untuk transfer: akun asal).
  @ReferenceName('outgoingTransactions')
  TextColumn get accountId => text().references(Accounts, #id)();

  /// Akun tujuan, hanya untuk transfer.
  @ReferenceName('incomingTransfers')
  TextColumn get toAccountId => text().nullable().references(Accounts, #id)();

  TextColumn get categoryId => text().nullable().references(Categories, #id)();

  TextColumn get note => text().nullable().withLength(max: 255)();

  @override
  Set<Column<Object>> get primaryKey => {id};

  @override
  List<String> get customConstraints => [
    "CHECK ((type = 'transfer' AND to_account_id IS NOT NULL "
        'AND to_account_id <> account_id AND category_id IS NULL) '
        "OR (type <> 'transfer' AND to_account_id IS NULL "
        'AND category_id IS NOT NULL))',
  ];
}

/// Pengaturan aplikasi (sejak skema v3). Hanya satu baris aktif; jika
/// belum ada, repository memakai nilai default.
@DataClassName('AppSettingsRow')
class AppSettings extends Table with BaseColumns {
  TextColumn get themePreference => textEnum<ThemePreference>().withDefault(
    Constant(ThemePreference.system.name),
  )();

  /// Bahasa UI (sejak skema v4).
  TextColumn get language =>
      textEnum<AppLanguage>().withDefault(Constant(AppLanguage.id.name))();

  /// Intro sudah dilihat (sejak skema v4).
  BoolColumn get onboardingCompleted =>
      boolean().withDefault(const Constant(false))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Budget bulanan (sejak skema v2).
///
/// - `categoryId` null = budget **total** bulan itu.
/// - `categoryId` terisi = budget untuk satu kategori pengeluaran.
///
/// Sisa budget **tidak disimpan**; dihitung dari Σ pengeluaran bulan itu.
/// Satu budget aktif per (tahun, bulan, kategori), dijaga unique index
/// parsial (hanya baris yang belum dihapus).
@DataClassName('BudgetRow')
@TableIndex.sql(
  'CREATE UNIQUE INDEX idx_budgets_active_period ON budgets '
  "(year, month, IFNULL(category_id, '')) WHERE deleted_at IS NULL",
)
class Budgets extends Table with BaseColumns {
  IntColumn get year => integer()();
  // ignore: recursive_getters
  IntColumn get month => integer().check(month.isBetweenValues(1, 12))();

  TextColumn get categoryId => text().nullable().references(Categories, #id)();

  // ignore: recursive_getters
  IntColumn get amount => integer().check(amount.isBiggerThanValue(0))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
