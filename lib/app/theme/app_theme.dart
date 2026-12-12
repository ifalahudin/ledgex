import 'package:material_ui/material_ui.dart';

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
  });

  final Color income;
  final Color expense;
  final Color transfer;

  static const light = FinanceColors(
    income: Color(0xFF0277BD),
    expense: Color(0xFFC62828),
    transfer: Color(0xFF546E7A),
  );

  static const dark = FinanceColors(
    income: Color(0xFF3A8FD6),
    expense: Color(0xFFEF5350),
    transfer: Color(0xFF90A4AE),
  );

  @override
  FinanceColors copyWith({Color? income, Color? expense, Color? transfer}) {
    return FinanceColors(
      income: income ?? this.income,
      expense: expense ?? this.expense,
      transfer: transfer ?? this.transfer,
    );
  }

  @override
  FinanceColors lerp(FinanceColors? other, double t) {
    if (other == null) return this;
    return FinanceColors(
      income: Color.lerp(income, other.income, t)!,
      expense: Color.lerp(expense, other.expense, t)!,
      transfer: Color.lerp(transfer, other.transfer, t)!,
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

  static ThemeData get light => _build(
    ColorScheme.fromSeed(seedColor: AppPalette.orange).copyWith(
      primary: AppPalette.orange,
      onPrimary: AppPalette.black,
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
      seedColor: AppPalette.orange,
      brightness: Brightness.dark,
    ).copyWith(
      primary: AppPalette.orange,
      onPrimary: AppPalette.black,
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
      extensions: [finance],
      appBarTheme: AppBarTheme(
        backgroundColor: scheme.surface,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: textTheme.titleLarge?.withWeight(FontWeight.w700),
      ),
      // Semua tombol berbentuk pil.
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(shape: pill, textStyle: buttonText),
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
        backgroundColor: scheme.primary,
        foregroundColor: scheme.onPrimary,
        extendedTextStyle: buttonText,
      ),
      chipTheme: const ChipThemeData(shape: pill),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: SegmentedButton.styleFrom(
          shape: pill,
          foregroundColor: scheme.onSurface,
          selectedBackgroundColor: scheme.primary,
          selectedForegroundColor: scheme.onPrimary,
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
        indicatorColor: scheme.primary,
        // Indikator tab aktif berbentuk lingkaran; label disembunyikan
        // (nama tab tetap muncul sebagai tooltip & untuk pembaca layar).
        indicatorShape: const CircleBorder(),
        labelBehavior: NavigationDestinationLabelBehavior.alwaysHide,
        iconTheme: WidgetStateProperty.resolveWith(
          (states) => IconThemeData(
            size: 20,
            color: states.contains(WidgetState.selected)
                ? scheme.onPrimary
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
