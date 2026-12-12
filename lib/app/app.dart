import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../core/constants/strings.dart';
import '../core/domain/settings_enums.dart';
import '../core/l10n/app_l10n.dart';
import '../features/settings/presentation/settings_providers.dart';
import 'router.dart';
import 'splash_overlay.dart';
import 'theme/app_theme.dart';

class LedgexApp extends ConsumerWidget {
  const LedgexApp({super.key, this.showSplash = false});

  /// Tampilkan splash pembuka ([SplashOverlay]). Aktif di `main.dart`;
  /// mati secara default supaya widget test tidak perlu menunggunya.
  final bool showSplash;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final preferences = ref.watch(currentPreferencesProvider);

    return MaterialApp.router(
      title: AppStrings.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: switch (preferences.theme) {
        ThemePreference.system => ThemeMode.system,
        ThemePreference.light => ThemeMode.light,
        ThemePreference.dark => ThemeMode.dark,
      },
      // Teks aplikasi (AppL10n) dan teks bawaan Material (date picker,
      // tooltip tombol kembali, dll.) mengikuti bahasa pilihan user.
      locale: AppL10n.localeOf(preferences.language),
      supportedLocales: AppL10n.supportedLocales,
      localizationsDelegates: const [
        AppL10n.delegate,
        ...GlobalMaterialLocalizations.delegates,
      ],
      routerConfig: ref.watch(routerProvider),
      builder: showSplash
          ? (context, child) =>
                SplashOverlay(child: child ?? const SizedBox.shrink())
          : null,
    );
  }
}
