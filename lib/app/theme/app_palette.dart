import 'package:material_ui/material_ui.dart';

/// Palet brand Ledgex: biru muda yang lembut di atas latar gading.
abstract final class AppPalette {
  /// Biru muda lembut: isian aksen (tombol, FAB, indikator nav aktif,
  /// pilihan terpilih). Dipakai sebagai `primaryContainer`.
  static const skyBlue = Color(0xFFAED4F2);

  /// Navy: ikon & teks di atas [skyBlue]. Bukan hitam supaya tidak kaku,
  /// kontrasnya tetap ±8:1.
  static const navy = Color(0xFF17324D);

  /// Biru tua: teks/garis aksen di atas latar terang (tombol teks, judul
  /// bagian, bar & cincin). Dipakai sebagai `primary` mode terang;
  /// kontras ±5:1 terhadap [ivory].
  static const deepBlue = Color(0xFF2F6A99);

  /// Biru terang: `primary` mode gelap (teks/garis aksen di atas latar gelap).
  static const lightBlue = Color(0xFF9ECBF0);

  /// Navy brand (warna `assets/logo.png`): latar splash & intro, tempat
  /// logo putih gading (`assets/logo_bg.png`) ditampilkan.
  static const brandNavy = Color(0xFF0F3473);

  /// Putih gading: latar belakang mode terang.
  static const ivory = Color(0xFFEFEEEA);

  /// Biru slate gelap: warna sekunder (kartu saldo, permukaan mode gelap).
  static const slate = Color(0xFF273F4F);

  /// Hitam: teks utama mode terang.
  static const black = Color(0xFF000000);
}
