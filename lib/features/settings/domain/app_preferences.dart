import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/domain/settings_enums.dart';

part 'app_preferences.freezed.dart';

/// Semua pengaturan aplikasi dalam satu nilai.
@freezed
abstract class AppPreferences with _$AppPreferences {
  const factory AppPreferences({
    @Default(defaultThemePreference) ThemePreference theme,
    @Default(defaultLanguage) AppLanguage language,

    /// `true` setelah user menyelesaikan atau melewati intro.
    @Default(false) bool onboardingCompleted,
  }) = _AppPreferences;
}
