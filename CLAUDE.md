# Ledgex: Project Rules (DRAFT)

Aplikasi pencatatan keuangan pribadi (ledger digital) berbasis Flutter.
Fokus: sederhana, offline-first, data tersimpan lokal di perangkat.

> Status: **draft**. Keputusan awal sudah ditetapkan; boleh direvisi seiring jalan.

**Keputusan proyek:**
- Data **hanya disimpan lokal** di perangkat (offline). Belum ada cloud/sync/login.
- Mata uang **hanya Rupiah (IDR)**.
- UI dua bahasa: **Indonesia** (default) dan **Inggris**, lewat `AppL10n` buatan sendiri (bukan gen-l10n).
- File hasil generate **ikut di-commit**.

---

## 1. Tech Stack

| Kebutuhan          | Pilihan                         | Catatan |
|--------------------|---------------------------------|---------|
| Framework          | Flutter (stable), Dart 3        | SDK di `C:\src\flutter` |
| State management   | `flutter_riverpod` + `riverpod_annotation` | Pakai code generation (`@riverpod`) |
| Database lokal     | `drift` (SQLite)                | Relasional, cocok untuk query laporan |
| Routing            | `go_router`                     | |
| Model immutable    | `freezed` + `json_serializable` | |
| Format angka/tanggal | `intl`                        | Locale `id_ID` |
| ID                 | `uuid`                          | UUID v4 untuk semua primary key |
| Export/Import CSV  | `csv`, `path_provider`, `share_plus`, `file_picker` | `file_picker` untuk memilih file saat import/restore |
| Testing            | `flutter_test`, `mocktail`      | |
| Ikon               | Phosphor Icons (font dibundel di `assets/fonts/phosphor/`, MIT) | Lewat `AppIcons`. Paket `phosphor_flutter` **tidak** dipakai: tidak bisa di-compile di Flutter ini |
| Lint               | `flutter_lints` (+ aturan tambahan di `analysis_options.yaml`) | |

- Tambah package hanya lewat `flutter pub add <nama>`. Jangan menulis versi manual.
- Package baru di luar daftar ini perlu alasan yang jelas, dan harus dicatat di sini.

## 2. Struktur Folder (feature-first)

```
lib/
├── main.dart                 # entry point, hanya bootstrap + ProviderScope
├── app/                      # MaterialApp, router, theme
│   ├── app.dart
│   ├── router.dart
│   └── theme/
├── core/                     # dipakai lintas fitur
│   ├── database/             # drift: AppDatabase, tables, migrations
│   ├── utils/                # formatter Rupiah, tanggal, dll
│   ├── widgets/              # widget reusable generik
│   └── constants/
└── features/
    └── <nama_fitur>/         # contoh: transactions, accounts, categories, reports, budget
        ├── data/             # repository impl, DAO, mapper
        ├── domain/           # entity (freezed), interface repository, logic bisnis murni
        └── presentation/     # screens, widgets, providers (controller)
```

- Fitur **tidak boleh** meng-import isi `presentation/` milik fitur lain. Gunakan `domain/` atau `core/`.
- `domain/` adalah Dart murni: tanpa import Flutter dan tanpa import drift.
- Struktur `test/` mengikuti struktur `lib/`.

## 3. Aturan Domain Keuangan (WAJIB)

1. **Uang disimpan sebagai `int`** dalam satuan terkecil (Rupiah, jadi 1 = Rp1). **Jangan pernah pakai `double`** untuk nominal.
2. Nominal transaksi selalu **positif**. Arah uang ditentukan oleh `type`: `income`, `expense`, atau `transfer`.
3. **Saldo akun tidak disimpan**, tetapi dihitung dari `saldo_awal + Σ transaksi`. Jika nanti butuh cache demi performa, cache harus bisa dihitung ulang.
4. Transfer antar akun dicatat sebagai **satu transaksi** dengan `accountId` (asal) dan `toAccountId` (tujuan), bukan dua transaksi terpisah.
5. Setiap tabel punya `id` (UUID string), `createdAt`, dan `updatedAt`. Timestamp disimpan dalam **UTC** dan ditampilkan dalam waktu lokal.
6. Hapus data memakai **soft delete** (`deletedAt`), supaya riwayat tidak hilang dan bisa di-undo.
7. Semua penulisan yang menyentuh lebih dari satu baris (misal transfer, hapus akun beserta transaksinya) wajib dibungkus **database transaction**.
8. Format tampilan Rupiah hanya lewat satu helper di `core/utils/` (contoh: `Rp1.250.000`). Jangan memformat manual di widget.
9. Mata uang **hanya IDR**. Tidak perlu kolom `currency` dan tidak perlu konversi kurs.
10. Tidak ada network call, backend, atau autentikasi. Semua data ada di database drift lokal.

### Database (drift)

- Tabel ada di `lib/core/database/tables.dart`, database di `app_database.dart`, data bawaan di `seed_data.dart`.
- Data class hasil generate memakai akhiran `Row` (`AccountRow`, `CategoryRow`, `TransactionRow`). Nama tanpa akhiran (`Account`, `Transaction`, dst.) dicadangkan untuk entity di `domain/`.
- Enum (`AccountType`, `CategoryType`, `TransactionType`) ada di `lib/core/domain/finance_enums.dart` dan disimpan sebagai teks nama enum. **Jangan rename nilai enum** tanpa migration.
- Aturan jenis transaksi dijaga oleh CHECK constraint di tabel `transactions`:
  - `income`/`expense` wajib punya `categoryId` dan tidak boleh punya `toAccountId`.
  - `transfer` wajib punya `toAccountId` yang berbeda dari `accountId`, dan tidak boleh punya `categoryId`.
- Kecocokan jenis kategori dengan jenis transaksi (kategori pemasukan hanya untuk transaksi pemasukan) dijaga di repository.
- Foreign key aktif (`PRAGMA foreign_keys = ON`). Data dihapus lewat soft delete, jadi jangan pakai hard delete.
- Menghapus akun ikut men-soft-delete semua transaksinya (termasuk transfer masuk) dengan `deletedAt` yang sama. Undo memulihkan keduanya berdasarkan nilai `deletedAt` itu. Minimal harus ada **satu akun aktif**.
- Nama akun unik di antara akun aktif (tidak peka huruf besar/kecil).
- Transaksi:
  - Validasi ada dua lapis:
    - `TransactionDraft.validate()` (struktural, tanpa database).
    - Repository, yang mengecek akun masih aktif dan jenis kategori cocok. Kategori yang sudah dihapus hanya boleh dipakai lagi oleh transaksi yang memang sudah memakainya.
  - Urutan daftar: `date DESC, created_at DESC, rowid DESC`. `rowid` diperlukan karena `created_at` hanya presisi detik.
  - Bulan yang dilihat disimpan di `selectedMonthProvider` (`core/providers`) dan dipakai bersama oleh Beranda & Transaksi.
  - Transfer tidak dihitung dalam ringkasan pemasukan/pengeluaran.
- Kategori:
  - Nama unik **per jenis** di antara kategori aktif. Nama yang sama boleh dipakai di jenis yang berbeda.
  - Jenis kategori **tidak bisa diubah** setelah dibuat.
  - Menghapus kategori **tidak** menghapus transaksinya; transaksi lama tetap menampilkan kategori itu.
  - Minimal harus ada satu kategori aktif per jenis.
  - Kategori baru ditaruh di urutan paling bawah (`sortOrder` terbesar + 1).
- Query rentang bulan: hitung awal bulan lokal dan awal bulan berikutnya, lalu filter `date >= awal AND date < berikutnya`.
- Pengaturan (tabel `app_settings`, sejak skema v3):
  - Satu baris saja, dibuat saat pertama kali ada pengaturan yang diubah. Jika belum ada baris, pakai default.
  - Isi sekarang (dibaca sebagai `AppPreferences`): `language` (`AppLanguage`: `id`/`en`, default `id`, sejak v4), `onboardingCompleted` (intro sudah dilihat, sejak v4), dan `themePreference` (`ThemePreference` di `core/domain/settings_enums.dart`: `system`/`light`/`dark`). Default **`light`** (`defaultThemePreference`), apa pun tema sistemnya. DEFAULT kolom di skema masih `'system'`, tapi tidak dipakai karena repository selalu menulis nilai eksplisit.
  - Pengaturan dibaca di `main.dart` sebelum `runApp` (`initialPreferencesProvider`) supaya tema/bahasa tidak berkedip dan router tahu apakah intro perlu ditampilkan. Default provider ini (dipakai test) menganggap intro sudah dilihat.
  - Ubah pengaturan lewat `SettingsController` (mengembalikan `bool`); jika gagal, tampilkan SnackBar, jangan diam.
  - **Hot reload tidak menjalankan migration** (`main()` tidak dijalankan ulang). Setelah `schemaVersion` naik, lakukan hot restart (`R`) atau jalankan ulang aplikasi.
- Rekap bulanan:
  - Dihitung dari dua `MonthlySummary` (bulan terpilih & bulan sebelumnya) lewat `ExpenseRecap.fromSummaries`. Tidak ada query atau tabel khusus.
  - Logika perbandingan ada di `AmountChange` (`core/domain`). `ratio` bernilai `null` jika bulan lalu 0, lalu ditampilkan "—" lewat `PercentFormatter.change`. **Jangan** membagi tanpa lewat `AmountChange`.
- Budget (tabel `budgets`, sejak skema v2):
  - Disimpan per `(year, month)`. `categoryId` null = budget **total**; terisi = budget satu kategori **pengeluaran**.
  - Maksimal satu budget aktif per `(year, month, kategori/total)`, dijaga unique index parsial (`WHERE deleted_at IS NULL`) dan dicek di repository (`BudgetAlreadySetException`).
  - Pemakaian (`spent`) dihitung di query: Σ pengeluaran aktif di bulan itu. Budget total menghitung semua kategori. Transfer & pemasukan tidak dihitung. Sisa **tidak disimpan**.
  - Logika sisa & level ada di `BudgetProgress` (`core/domain`): `safe` < 80% ≤ `warning` ≤ 100% < `exceeded` (sisa negatif). Batas 80% dibandingkan sebagai integer (`spent * 5 >= limit * 4`).
  - Salin dari bulan lalu melewati budget yang periodenya sudah terisi atau kategorinya sudah dihapus.
  - Budget yang kategorinya dihapus tetap tampil dengan label "(dihapus)".

## 4. Konvensi Kode

- File & folder: `snake_case`. Class/enum: `PascalCase`. Variabel/fungsi: `camelCase`.
- Identifier & komentar kode dalam **bahasa Inggris**. Teks UI tersedia dalam **bahasa Indonesia & Inggris**.
- **Teks UI tidak boleh ditulis langsung di widget.** Tulis sebagai getter/method di extension `AppL10n` milik fiturnya (`<fitur>_l10n.dart` di `presentation/`; teks lintas fitur di `core/l10n/common_l10n.dart`), memakai `tr('Indonesia', 'English')`. Jumlah memakai `count(n, id, enSatu, enBanyak)`. Di widget, ambil lewat `context.l10n`.
  - Pesan error ke user dipetakan di l10n (`accountError`, `transactionError`, `csvError`, dst.), bukan di provider.
  - Nama bulan/hari mengikuti bahasa lewat `DateFormatter` (`DateFormatter.locale` diatur oleh delegate `AppL10n`). Format `dd-MM-yyyy` CSV tidak ikut berubah.
  - Data bawaan (akun "Tunai", kategori default) tetap bahasa Indonesia karena itu data milik user, bukan teks UI.
- Gunakan `const` constructor sebisa mungkin.
- Satu widget publik per file. Widget di atas ±150 baris dipecah.
- Tidak ada logika bisnis di dalam `build()`; letakkan di provider/controller atau `domain/`.
- Hindari `!` (null assertion) kecuali benar-benar terjamin; utamakan pattern matching.
- Error dari data layer dikembalikan secara eksplisit (`AsyncValue` / sealed `Result`), bukan dibiarkan ter-throw sampai UI.

## 5. UI / UX

- Material 3, mendukung **light & dark mode**. Theme ada di `lib/app/theme/`.
- **Palet** (`AppPalette`): aksen biru muda yang lembut.
  - Biru muda `#AED4F2` = `primaryContainer`: **isian** aksen (FilledButton, FAB, indikator nav aktif, pilihan terpilih, ikon intro). Ikon/teks di atasnya **navy** `#17324D` (`onPrimaryContainer`), **bukan hitam**.
  - Biru tua `#2F6A99` (gelap: `#9ECBF0`) = `primary`: **teks & garis** aksen di atas latar (TextButton, judul bagian, cincin/bar). Biru muda terlalu pucat untuk teks di atas gading.
  - Status "hampir habis" (budget ≥ 80%) memakai `financeColors.warning` (kuning tua), bukan `primary`.
  - Ivory `#EFEEEA` = latar mode terang.
  - Slate `#273F4F` = `secondary` (kartu saldo, ikon kategori).
  - Hitam `#000000` = teks.
  - Di widget, ambil warna dari `Theme.of(context).colorScheme`. **Jangan hardcode** warna.
- Warna keuangan diambil lewat `context.financeColors`, **jangan hardcode**:
  - Pemasukan **biru**, pengeluaran **merah**, transfer netral.
  - Pemasukan sengaja **bukan hijau**: pasangan hijau–merah gagal uji buta warna (deutan). Pasangan biru–merah yang dipakai sudah lolos validator palet dataviz di mode terang & gelap.
  - Warna tidak boleh jadi satu-satunya penanda; selalu sertakan tanda `+`/`-`, label, atau ikon.
- **Grafik** (Beranda, dan nanti Budget/Rekap):
  - `RingMeter` (lingkaran) **hanya** untuk satu rasio terhadap batasnya (porsi pemasukan terpakai, pemakaian budget).
  - Rincian per kategori memakai daftar meter (`MeterBar`): nama + bar + nominal per baris, urut dari terbesar, satu warna, maksimal 5 baris (`foldCategoryTotals` menggabungkan sisanya jadi "Kategori lain").
  - Jangan pakai pie/donut untuk membandingkan bagian.
  - Teks nilai memakai warna teks biasa; warna seri hanya di penanda/bar.
  - Kondisi melebihi batas: warna merah **plus** ikon peringatan dan teks.
- **Navigasi**: tab Beranda, Transaksi, Budget, Akun, Kategori (urutan = urutan branch di `router.dart`; 5 tab = batas maksimal nav bar, jangan ditambah lagi). Form transaksi adalah route top-level (`/transaction/...`) karena dibuka dari dua tab.
- Font Google Sans Flex tidak punya glyph panah (`→`). Pakai ikon (`Icons.arrow_forward`) lewat `WidgetSpan`.
- **Font**: Google Sans Flex (variable font), dibundel di `assets/fonts/` (lisensi OFL). Untuk mengubah ketebalan, **pakai `style.withWeight(FontWeight.wXXX)`**, bukan `copyWith(fontWeight:)`, supaya axis `wght` ikut di-set.
- **Semua tombol, chip, segmented button, FAB, dan SnackBar berbentuk pil** (`StadiumBorder`), diatur di theme. Jangan override `shape` per widget.
- **Navigation bar melayang** (pil, tidak menempel ke bawah layar) di `AppShell`:
  - FAB setiap tab didefinisikan di `AppShell._fabFor`, **bukan** di Scaffold halaman. Dengan begitu FAB otomatis berada di atas nav bar dan bergeser saat SnackBar muncul.
  - FAB hanya berisi ikon "+" (bulat). Nama aksinya wajib ada di `tooltip`, misal "Tambah Transaksi".
  - Beranda **tidak punya FAB**. Transaksi ditambahkan dari tab Transaksi; tab lain tetap punya FAB.
  - Lebar nav bar **tetap** `AppShell.barWidth` (316) di layar lebar, dan menyempit di layar sempit (margin 48 kiri-kanan). Jangan dibuat mengikuti lebar window.
  - Nav bar semi-transparan dengan blur (`BackdropFilter`, sigma 5) pada konten di belakangnya.
  - Nav bar hanya menampilkan ikon (20px, label disembunyikan). Indikator tab aktif berbentuk **lingkaran** (`CircleBorder`), diatur di `navigationBarTheme`.
- Judul Beranda (logo `AppWordmark`) berada di tengah. Tombol Pengaturan ada di kanan AppBar Beranda.
- **Splash pembuka** (`SplashOverlay`, `lib/app/`) tampil **setiap kali** aplikasi dibuka (**5 detik**), di atas seluruh aplikasi lewat `MaterialApp.builder`, berlatar navy brand: logo (`BrandLogo`) terbuka dari tengah lewat lingkaran yang membesar sambil memudar, diam sejenak, lalu lubang lingkaran membesar dari tengah membuka aplikasi sambil memudar. Hanya aktif lewat `LedgexApp(showSplash: true)` di `main.dart`; widget test lain tidak menampilkannya. Dengan "kurangi animasi" hanya memudar.
- **Logo** (`assets/`, latar transparan): `logo.png` = tulisan navy, dipakai sebagai judul AppBar Beranda (`AppWordmark`; diwarnai ulang di mode gelap). `logo_bg.png` = logo gading untuk latar navy (`BrandLogo`, dipotong ke bagian logonya), dipakai di splash & halaman pertama intro.
- Splash & intro memakai `AppTheme.brand`: latar `AppPalette.brandNavy` `#0F3473` (warna `logo.png`), sama di mode terang & gelap.
- Rekap (`/recap`), Pengaturan (`/settings`), dan Intro (`/intro`) adalah route top-level. Intro (`IntroScreen`, fitur settings) tampil sekali saat pertama kali dibuka; halaman pertamanya berisi pemilih bahasa. "Lewati"/"Mulai" menyimpan `onboardingCompleted` lalu ke Beranda. Rekap dibuka dari kartu "Rekap Bulanan" di Beranda.
- Perbandingan antarbulan (`AmountChangeLine`):
  - Kenaikan pengeluaran: merah + ikon ↑ + kata "Naik".
  - Penurunan: warna netral + ikon ↓ + kata "Turun".
  - Bar bulan lalu memakai warna `outline`. Dua bar dalam satu perbandingan memakai skala yang sama.
  - List di dalam tab wajib memberi padding bawah `MediaQuery.paddingOf(context).bottom + 88`.
- **Header (AppBar) juga kaca buram**, sama seperti nav bar: semua layar memakai `BlurAppBar` (`core/widgets/`) dengan `Scaffold(extendBodyBehindAppBar: true)`, jangan `AppBar` biasa. Blur & opasitasnya diambil dari `AppTheme.glassBlurSigma` / `glassOpacity` (dipakai bersama nav bar).
  - Konten yang menempel di atas (navigator bulan di Transaksi/Budget, pemilih jenis di Kategori) dimasukkan ke `bottom:` header supaya ikut ter-blur.
  - List wajib memberi padding atas `MediaQuery.paddingOf(context).top + ...` (tinggi header). `context`-nya harus berada **di dalam** Scaffold; jika list dibuat langsung di `build()` layar, bungkus dengan `Builder`.
  - Jangan menggambar blur lewat `flexibleSpace`: tingginya bisa jadi 0. `BlurAppBar` membungkus AppBar dengan `BackdropFilter`.
- Input nominal memakai keyboard angka dan langsung terformat ribuan saat diketik (`RupiahInputFormatter`).
- Aksi hapus wajib konfirmasi lewat `ConfirmDeleteDialog`, lalu menampilkan undo lewat `showUndoSnackBar` (`core/widgets/`, parameter `label` wajib diisi `l10n.undo`). SnackBar undo **hilang sendiri setelah 5 detik**.
- **Ikon** memakai Phosphor Icons (garis membulat) lewat `AppIcons` (`core/widgets/app_icons.dart`). **Jangan** memakai `Icons.*` Material langsung; tambahkan ikonnya di `AppIcons` (ada test yang menjaga ini). Gaya garis (`PhosphorRegular`) untuk umumnya, padat (`PhosphorFill`) untuk tab aktif & ikon kategori. Code point diambil dari daftar ikon Phosphor; nama ikonnya ditulis di komentar.
- Ikon kategori dipilih dari `CategoryIcons.all` (`core/widgets/category_icon.dart`). Kuncinya tersimpan di database, jadi **jangan mengganti kunci yang sudah ada**; cukup tambah yang baru. Kuncinya masih nama Material Icons lama, hanya gambarnya yang diganti ke Phosphor.

## 6. Testing

- Wajib ada unit test untuk: perhitungan saldo, formatter Rupiah, logika transfer, agregasi laporan, sisa budget, perbandingan bulan ini vs bulan lalu (termasuk kasus bulan lalu = 0), dan format export CSV.
- Repository diuji dengan drift in-memory database (`NativeDatabase.memory()`).
- Widget test untuk form tambah/edit transaksi.
- Widget test yang memakai database: override `appDatabaseProvider` dengan `AppDatabase(NativeDatabase.memory())`. Di akhir test, bongkar widget (`pumpWidget(SizedBox.shrink())`) lalu tutup database di `tearDown`. **Jangan** memanggil `db.close()` di dalam body `testWidgets`, karena test akan menggantung.
- Di widget test, pindah tab memakai `navTab('Akun')` (`test/helpers/navigation.dart`). Label nav bar tersembunyi dan tooltip-nya tidak masuk semantics. FAB dicari dengan `find.byTooltip('Tambah ...')`.

## 7. Workflow & Perintah

```powershell
flutter pub get
dart run build_runner build                                 # setelah ubah model/provider/tabel
flutter analyze                                             # harus 0 issue
flutter test                                                # harus lulus semua
dart format .
```

- Sebelum commit: `dart format .`, `flutter analyze` 0 issue, dan `flutter test` hijau.
- File generated (`*.g.dart`, `*.freezed.dart`) **ikut di-commit**. Selalu jalankan ulang `build_runner` sebelum commit, supaya file generated sinkron dengan sumbernya.
- Pesan commit memakai Conventional Commits: `feat:`, `fix:`, `refactor:`, `test:`, `chore:`, `docs:`.
- Perubahan skema database wajib menaikkan `schemaVersion` dan menambah migration. **Jangan** pernah mengubah tabel tanpa migration. Alurnya:
  1. Ubah tabel dan naikkan `schemaVersion`.
  2. Jalankan `dart run build_runner build` lalu `dart run drift_dev make-migrations`. Perintah ini menyimpan snapshot skema ke `drift_schemas/` serta membuat `app_database.steps.dart` dan test di `test/drift/`. Konfigurasinya ada di `build.yaml`.
  3. Isi langkah `fromXToY` di `stepByStep(...)` pada `app_database.dart`.
  4. Tambahkan test data di `test/drift/ledgex/migration_test.dart`.
  - Snapshot di `drift_schemas/` **ikut di-commit** dan tidak boleh diedit manual.

## 8. Fitur MVP (urutan pengerjaan)

1. Akun/dompet (tunai, bank, e-wallet) beserta saldo awal
2. Kategori (default + custom), dipisah untuk pemasukan dan pengeluaran
3. Transaksi: tambah, edit, hapus, list per tanggal
4. Dashboard: total saldo, pemasukan dan pengeluaran bulan ini
5. Laporan per kategori per bulan (chart)

### Setelah MVP (urutan pengerjaan)

7. **Budget bulanan**
   - User menetapkan budget per bulan: total, dan opsional per kategori pengeluaran.
   - Sisa budget = `budget − Σ pengeluaran bulan itu`, dihitung otomatis dan tidak disimpan.
   - Tampilkan progress bar. Beri peringatan saat pemakaian ≥ 80% dan saat budget terlampaui (sisa negatif).
   - Budget disimpan per `(tahun, bulan)`. Bulan baru boleh menyalin budget bulan sebelumnya.
8. **Rekap bulanan**
   - Total pengeluaran bulan ini dibanding bulan sebelumnya: selisih Rupiah dan persentase naik/turun.
   - Rincian perbandingan per kategori.
   - Jika bulan sebelumnya pengeluarannya 0, persentase ditampilkan "—", jangan sampai terjadi pembagian dengan nol.
9. **Export CSV (backup)**
   - Export semua transaksi (beserta nama akun dan kategori) ke file CSV, lalu dibagikan atau disimpan lewat share sheet.
   - Format: UTF-8, header kolom, tanggal `dd-MM-yyyy` (contoh `31-12-2026`; parsing saat import wajib memakai format yang sama persis), nominal berupa angka `int` polos tanpa `Rp` atau titik ribuan, sehingga bisa dibaca ulang.
   - Rancang format CSV agar nanti bisa dipakai untuk **import/restore**.
   - **Sudah dibuat** (format v2, `features/settings/domain/transaction_csv.dart`):
     - Kolom: `id,tanggal,jam,jenis,nominal,akun,akun_tujuan,kategori,catatan`.
     - `jam` memakai `HH:mm`. `jenis` memakai nama enum (`income`/`expense`/`transfer`).
     - Akun dan kategori dirujuk lewat **nama**. `akun_tujuan` hanya diisi untuk transfer, `kategori` hanya untuk pemasukan/pengeluaran.
     - Encoding UTF-8 dengan BOM, pemisah koma, akhir baris CRLF. Diurutkan dari transaksi terlama. Transaksi yang dihapus tidak ikut.
     - `TransactionCsv.decode` sudah ada dan teruji (round-trip, validasi per baris dengan nomor baris). Decode juga membatasi panjang nama (50) & catatan (255), dan menolak transfer ke akun yang sama.
     - **v2:** saldo awal akun ikut disimpan sebagai baris `jenis = saldo_awal` di awal file: `id` akun, `tanggal`/`jam` kosong, `nominal` = saldo awal (boleh 0 atau negatif), `akun` = nama, `kategori` = jenis akun (nama enum `AccountType`). File v1 (tanpa baris ini) tetap bisa dibaca.
     - `decode` mengembalikan `CsvBackup(accounts, transactions)`. Error memakai `CsvError` + nomor baris (teksnya di l10n), bukan string.
     - **Jangan** mengubah urutan/nama kolom tanpa menaikkan versi format.
   - Export ada di Pengaturan > Data. File ditulis ke folder sementara (`backupDirectoryProvider`), lalu dibuka lewat share sheet (`shareBackupFileProvider`). Kedua provider ini di-override di test.
   - **Import/restore** ada di Pengaturan > Data (`CsvImportService`, `features/settings/data/`):
     - Alurnya: pilih file (`pickBackupFileProvider`, di-override di test), decode, pratinjau (`ImportPreviewDialog`), lalu user setuju dan data ditulis. Pratinjau tidak menulis apa pun.
     - Transaksi yang `id`-nya sudah ada (termasuk yang sudah dihapus) atau muncul dua kali di file **dilewati**, jadi import ulang file yang sama aman. Transaksi yang sudah ada tidak pernah diubah.
     - Akun dicocokkan lewat nama dengan akun aktif (tidak peka huruf besar/kecil). Akun yang belum ada dibuat dengan jenis & saldo awal dari baris `saldo_awal`; jika tidak ada baris itu (file v1), dibuat jenis `other` dengan saldo awal 0. Akun yang sudah ada tidak diubah.
     - Kategori dicocokkan lewat nama + jenis dengan kategori aktif. Jika belum ada (atau hanya ada versi yang sudah dihapus), dibuat kategori baru dengan ikon `more_horiz` di urutan paling bawah.
     - Seluruh import berjalan dalam **satu database transaction**: jika gagal, tidak ada yang tersimpan.
     - File non-UTF-8 (misal disimpan ulang dari Excel) dibaca sebagai latin1.
   - `DateFormatter.tryParseNumeric` menolak tanggal yang digitnya kurang (misal `1-12-26`), karena `parseStrict` intl masih menerimanya.
