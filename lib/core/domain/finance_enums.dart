/// Enum keuangan yang dipakai lintas fitur. Dart murni (tanpa Flutter/drift).
///
/// Disimpan di database sebagai `name` (teks). **Jangan mengganti nama nilai
/// enum** tanpa migration, karena data lama akan gagal dibaca.
library;

enum AccountType { cash, bank, ewallet, other }

enum CategoryType { income, expense }

enum TransactionType { income, expense, transfer }
