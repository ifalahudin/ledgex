import 'package:material_ui/material_ui.dart';

import '../../core/widgets/app_icons.dart';
import 'app_palette.dart';

/// Warna semantik keuangan, diakses lewat `context.financeColors`.
///
/// Pemasukan **biru**, bukan hijau: pasangan hijau–merah gagal diuji untuk
/// buta warna deutan (ΔE 3,7). Pasangan biru–merah di bawah lolos validator
/// palet dataviz (CVD ΔE ≥ 19, kontras ≥ 3:1) di mode terang & gelap.
/// Tetap sertakan penanda kedua (tanda +/−, label) selain warna.
@immutable
class FinanceColors extends ThemeExtension<FinanceColors> {
  const FinanceColors({
    required this.income,
    required this.expense,
    required this.transfer,
    required this.warning,
  });

  final Color income;
  final Color expense;
  final Color transfer;

  /// Status "hampir habis" (budget ≥ 80%). Selalu disertai ikon & teks.
  final Color warning;

  static const light = FinanceColors(
    income: Color(0xFF0277BD),
    expense: Color(0xFFC62828),
    transfer: Color(0xFF546E7A),
    warning: Color(0xFFB45309),
  );

  static const dark = FinanceColors(
    income: Color(0xFF3A8FD6),
    expense: Color(0xFFEF5350),
    transfer: Color(0xFF90A4AE),
    warning: Color(0xFFF59E0B),
  );

  @override
  FinanceColors copyWith({
    Color? income,
    Color? expense,
    Color? transfer,
    Color? warning,
  }) {
    return FinanceColors(
      income: income ?? this.income,
      expense: expense ?? this.expense,
      transfer: transfer ?? this.transfer,
      warning: warning ?? this.warning,
    );
  }

  @override
  FinanceColors lerp(FinanceColors? other, double t) {
    if (other == null) return this;
    return FinanceColors(
      income: Color.lerp(income, other.income, t)!,
      expense: Color.lerp(expense, other.expense, t)!,
      transfer: Color.lerp(transfer, other.transfer, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
    );
  }
}

extension FinanceColorsContext on BuildContext {
  FinanceColors get financeColors {
    final theme = Theme.of(this);
    return theme.extension<FinanceColors>() ??
        (theme.brightness == Brightness.dark
            ? FinanceColors.dark
            : FinanceColors.light);
  }
}

extension VariableFontWeight on TextStyle {
  /// Mengatur ketebalan font. Google Sans Flex adalah variable font, jadi
  /// selain [fontWeight] juga perlu axis `wght`.
  /// **Selalu pakai ini**, bukan `copyWith(fontWeight: ...)`.
  TextStyle withWeight(FontWeight weight) => copyWith(
    fontWeight: weight,
    fontVariations: [FontVariation.weight(weight.value.toDouble())],
  );
}

abstract final class AppTheme {
  static const fontFamily = 'GoogleSansFlex';

  /// Efek kaca buram untuk nav bar melayang & header ([BlurAppBar]):
  /// kekuatan blur (≈ 5 px) dan opasitas warna latarnya.
  static const glassBlurSigma = 5.0;
  static const glassOpacity = 0.72;

  static ThemeData get light => _build(
    ColorScheme.fromSeed(seedColor: AppPalette.skyBlue).copyWith(
      primary: AppPalette.deepBlue,
      onPrimary: Colors.white,
      primaryContainer: AppPalette.skyBlue,
      onPrimaryContainer: AppPalette.navy,
      secondary: AppPalette.slate,
      onSecondary: AppPalette.ivory,
      surface: AppPalette.ivory,
      onSurface: AppPalette.black,
      surfaceContainerLowest: const Color(0xFFFFFFFF),
      surfaceContainerLow: const Color(0xFFF8F7F4),
      surfaceContainer: const Color(0xFFE8E7E2),
      surfaceContainerHigh: const Color(0xFFE2E1DB),
      surfaceContainerHighest: const Color(0xFFDCDBD5),
    ),
    FinanceColors.light,
  );

  static ThemeData get dark => _build(
    ColorScheme.fromSeed(
      seedColor: AppPalette.skyBlue,
      brightness: Brightness.dark,
    ).copyWith(
      primary: AppPalette.lightBlue,
      onPrimary: AppPalette.navy,
      primaryContainer: AppPalette.skyBlue,
      onPrimaryContainer: AppPalette.navy,
      secondary: AppPalette.slate,
      onSecondary: AppPalette.ivory,
      surface: const Color(0xFF101A20),
      onSurface: AppPalette.ivory,
      surfaceContainerLowest: const Color(0xFF0B1216),
      surfaceContainerLow: const Color(0xFF17242D),
      surfaceContainer: const Color(0xFF1C2B35),
      surfaceContainerHigh: const Color(0xFF22333F),
      surfaceContainerHighest: const Color(0xFF293C49),
    ),
    FinanceColors.dark,
  );

  /// Tema untuk layar berlatar navy brand (splash & intro), sama di mode
  /// terang maupun gelap: teks gading, aksen biru muda.
  static ThemeData get brand => _build(
    ColorScheme.fromSeed(
      seedColor: AppPalette.skyBlue,
      brightness: Brightness.dark,
    ).copyWith(
      primary: AppPalette.lightBlue,
      onPrimary: AppPalette.navy,
      primaryContainer: AppPalette.skyBlue,
      onPrimaryContainer: AppPalette.navy,
      surface: AppPalette.brandNavy,
      onSurface: AppPalette.ivory,
      onSurfaceVariant: const Color(0xFFC9D3E3),
      outlineVariant: const Color(0xFF4A669A),
      surfaceContainerHigh: const Color(0xFF2C4C84),
    ),
    FinanceColors.dark,
  );

  static ThemeData _build(ColorScheme scheme, FinanceColors finance) {
    final base = ThemeData(colorScheme: scheme, fontFamily: fontFamily);
    // base.textTheme hanya berisi warna & font family; ukuran (geometry)
    // baru ditambahkan Flutter saat Theme.of(). Gabungkan sekarang agar
    // style turunan (judul AppBar, teks tombol) punya ukuran yang benar.
    final textTheme = _variableWeights(
      Typography.englishLike2021.merge(base.textTheme),
    );
    const pill = StadiumBorder();
    final buttonText = textTheme.labelLarge?.withWeight(FontWeight.w600);

    return base.copyWith(
      textTheme: textTheme,
      primaryTextTheme: _variableWeights(
        Typography.englishLike2021.merge(base.primaryTextTheme),
      ),
      scaffoldBackgroundColor: scheme.surface,
      // Ikon bawaan widget (tombol kembali, panah dropdown) ikut gaya
      // Phosphor seperti ikon lain (lihat AppIcons).
      actionIconTheme: ActionIconThemeData(
        backButtonIconBuilder: (context) => const Icon(AppIcons.back),
      ),
      extensions: [finance],
      appBarTheme: AppBarTheme(
        backgroundColor: scheme.surface,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: textTheme.titleLarge?.withWeight(FontWeight.w700),
      ),
      // Semua tombol berbentuk pil.
      // Isian aksen memakai biru muda (primaryContainer) dengan ikon/teks
      // navy; primary (biru tua) untuk teks & garis di atas latar.
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          shape: pill,
          textStyle: buttonText,
          backgroundColor: scheme.primaryContainer,
          foregroundColor: scheme.onPrimaryContainer,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(shape: pill, textStyle: buttonText),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(shape: pill, textStyle: buttonText),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(shape: pill, textStyle: buttonText),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        shape: pill,
        backgroundColor: scheme.primaryContainer,
        foregroundColor: scheme.onPrimaryContainer,
        extendedTextStyle: buttonText,
      ),
      chipTheme: const ChipThemeData(shape: pill),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: SegmentedButton.styleFrom(
          shape: pill,
          foregroundColor: scheme.onSurface,
          selectedBackgroundColor: scheme.primaryContainer,
          selectedForegroundColor: scheme.onPrimaryContainer,
        ),
      ),
      snackBarTheme: const SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: pill,
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: Colors.transparent,
        elevation: 0,
        indicatorColor: scheme.primaryContainer,
        // Indikator tab aktif berbentuk lingkaran; label disembunyikan
        // (nama tab tetap muncul sebagai tooltip & untuk pembaca layar).
        indicatorShape: const CircleBorder(),
        labelBehavior: NavigationDestinationLabelBehavior.alwaysHide,
        iconTheme: WidgetStateProperty.resolveWith(
          (states) => IconThemeData(
            size: 20,
            color: states.contains(WidgetState.selected)
                ? scheme.onPrimaryContainer
                : scheme.onSurfaceVariant,
          ),
        ),
        labelTextStyle: WidgetStateProperty.resolveWith(
          (states) => textTheme.labelMedium?.withWeight(
            states.contains(WidgetState.selected)
                ? FontWeight.w700
                : FontWeight.w500,
          ),
        ),
      ),
    );
  }

  /// Menambahkan axis `wght` ke setiap style sesuai fontWeight-nya.
  static TextTheme _variableWeights(TextTheme theme) {
    TextStyle? apply(TextStyle? style) =>
        style?.withWeight(style.fontWeight ?? FontWeight.w400);

    return theme.copyWith(
      displayLarge: apply(theme.displayLarge),
      displayMedium: apply(theme.displayMedium),
      displaySmall: apply(theme.displaySmall),
      headlineLarge: apply(theme.headlineLarge),
      headlineMedium: apply(theme.headlineMedium),
      headlineSmall: apply(theme.headlineSmall),
      titleLarge: apply(theme.titleLarge),
      titleMedium: apply(theme.titleMedium),
      titleSmall: apply(theme.titleSmall),
      bodyLarge: apply(theme.bodyLarge),
      bodyMedium: apply(theme.bodyMedium),
      bodySmall: apply(theme.bodySmall),
      labelLarge: apply(theme.labelLarge),
      labelMedium: apply(theme.labelMedium),
      labelSmall: apply(theme.labelSmall),
    );
  }
}
