import 'package:material_ui/material_ui.dart';

/// Semua ikon antarmuka Ledgex, dari Phosphor Icons (garis membulat,
/// lisensi MIT). Fontnya dibundel di `assets/fonts/phosphor/`; paket
/// `phosphor_flutter` tidak dipakai karena tidak bisa di-compile di Flutter
/// ini (meng-extend `IconData` yang sudah `final`). Nama ikon Phosphor ada
/// di komentar setiap code point. **Jangan memakai `Icons.*` (Material) langsung di widget**;
/// tambahkan ikonnya di sini supaya gaya ikon tetap seragam dan mudah
/// diganti di satu tempat.
///
/// Gaya: garis (regular) untuk umumnya, padat (fill) untuk keadaan terpilih
/// (tab aktif). Ikon kategori ada di `CategoryIcons`.
abstract final class AppIcons {
  static const _regular = 'PhosphorRegular';
  static const _fill = 'PhosphorFill';

  // Tab navigasi: garis saat tidak aktif, padat saat aktif.
  static const IconData home = IconData(
    0xe2c2, // house
    fontFamily: _regular,
  );
  static const IconData homeActive = IconData(
    0xe2c2, // house
    fontFamily: _fill,
  );
  static const IconData transactions = IconData(
    0xe3ec, // receipt
    fontFamily: _regular,
  );
  static const IconData transactionsActive = IconData(
    0xe3ec, // receipt
    fontFamily: _fill,
  );
  static const IconData budget = IconData(
    0xea04, // piggyBank
    fontFamily: _regular,
  );
  static const IconData budgetActive = IconData(
    0xea04, // piggyBank
    fontFamily: _fill,
  );
  static const IconData accounts = IconData(
    0xe68a, // wallet
    fontFamily: _regular,
  );
  static const IconData accountsActive = IconData(
    0xe68a, // wallet
    fontFamily: _fill,
  );
  static const IconData categories = IconData(
    0xe464, // squaresFour
    fontFamily: _regular,
  );
  static const IconData categoriesActive = IconData(
    0xe464, // squaresFour
    fontFamily: _fill,
  );

  // Aksi umum.
  static const IconData add = IconData(
    0xe3d4, // plus
    fontFamily: _regular,
  );
  static const IconData back = IconData(
    0xe058, // arrowLeft
    fontFamily: _regular,
  );
  static const IconData delete = IconData(
    0xe4a6, // trash
    fontFamily: _regular,
  );
  static const IconData edit = IconData(
    0xe3b4, // pencilSimple
    fontFamily: _regular,
  );
  static const IconData copy = IconData(
    0xe1ca, // copy
    fontFamily: _regular,
  );
  static const IconData settings = IconData(
    0xe272, // gearSix
    fontFamily: _regular,
  );
  static const IconData previous = IconData(
    0xe138, // caretLeft
    fontFamily: _regular,
  );
  static const IconData next = IconData(
    0xe13a, // caretRight
    fontFamily: _regular,
  );
  static const IconData dropdown = IconData(
    0xe136, // caretDown
    fontFamily: _regular,
  );
  static const IconData exportFile = IconData(
    0xe20c, // downloadSimple
    fontFamily: _regular,
  );
  static const IconData importFile = IconData(
    0xe4c0, // uploadSimple
    fontFamily: _regular,
  );

  // Form.
  static const IconData calendar = IconData(
    0xe10a, // calendarBlank
    fontFamily: _regular,
  );
  static const IconData month = IconData(
    0xe7b4, // calendarDots
    fontFamily: _regular,
  );
  static const IconData note = IconData(
    0xe484, // textAlignLeft
    fontFamily: _regular,
  );
  static const IconData locked = IconData(
    0xe308, // lockSimple
    fontFamily: _regular,
  );

  // Pengaturan.
  static const IconData darkMode = IconData(
    0xe330, // moon
    fontFamily: _regular,
  );
  static const IconData lightMode = IconData(
    0xe472, // sun
    fontFamily: _regular,
  );
  static const IconData language = IconData(
    0xe4a2, // translate
    fontFamily: _regular,
  );

  // Keuangan.
  static const IconData income = IconData(
    0xe040, // arrowDownLeft
    fontFamily: _regular,
  );
  static const IconData expense = IconData(
    0xe092, // arrowUpRight
    fontFamily: _regular,
  );
  static const IconData transfer = IconData(
    0xe0a0, // arrowsLeftRight
    fontFamily: _regular,
  );
  static const IconData transferTo = IconData(
    0xe06c, // arrowRight
    fontFamily: _regular,
  );
  static const IconData increase = IconData(
    0xe08e, // arrowUp
    fontFamily: _regular,
  );
  static const IconData decrease = IconData(
    0xe03e, // arrowDown
    fontFamily: _regular,
  );
  static const IconData unchanged = IconData(
    0xe32a, // minus
    fontFamily: _regular,
  );
  static const IconData breakdown = IconData(
    0xe15a, // chartPieSlice
    fontFamily: _regular,
  );
  static const IconData savings = IconData(
    0xea04, // piggyBank
    fontFamily: _regular,
  );
  static const IconData privacy = IconData(
    0xe308, // lockSimple
    fontFamily: _regular,
  );

  // Jenis akun.
  static const IconData cash = IconData(
    0xe588, // money
    fontFamily: _regular,
  );
  static const IconData bank = IconData(
    0xe0b4, // bank
    fontFamily: _regular,
  );
  static const IconData eWallet = IconData(
    0xe68a, // wallet
    fontFamily: _regular,
  );

  // Status.
  static const IconData info = IconData(
    0xe2ce, // info
    fontFamily: _regular,
  );
  static const IconData ok = IconData(
    0xe184, // checkCircle
    fontFamily: _regular,
  );
  static const IconData warning = IconData(
    0xe4e0, // warning
    fontFamily: _regular,
  );
  static const IconData error = IconData(
    0xe4e2, // warningCircle
    fontFamily: _regular,
  );
}
