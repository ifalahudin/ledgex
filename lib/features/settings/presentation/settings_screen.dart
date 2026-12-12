import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/theme/app_theme.dart';
import '../../../core/domain/settings_enums.dart';
import '../../../core/l10n/app_l10n.dart';
import '../../../core/widgets/app_icons.dart';
import '../../../core/widgets/blur_app_bar.dart';
import 'settings_l10n.dart';
import 'settings_providers.dart';
import 'widgets/export_csv_tile.dart';
import 'widgets/import_csv_tile.dart';
import 'widgets/language_selector.dart';

/// Halaman Pengaturan: tampilan (mode gelap, bahasa) dan data
/// (export & import CSV).
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final l10n = context.l10n;
    final preference = ref.watch(currentPreferencesProvider).theme;
    // Saat masih mengikuti sistem, posisi toggle = tema yang tampil.
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: BlurAppBar(title: Text(l10n.settingsTitle)),
      // Builder: padding atas dibaca dari dalam Scaffold (tinggi header).
      body: Builder(
        builder: (context) => ListView(
          padding: EdgeInsets.only(
            top: MediaQuery.paddingOf(context).top + 8,
            bottom: MediaQuery.paddingOf(context).bottom + 8,
          ),
          children: [
            _SectionHeader(l10n.appearanceSection),
            SwitchListTile(
              secondary: Icon(isDark ? AppIcons.darkMode : AppIcons.lightMode),
              title: Text(l10n.darkMode),
              subtitle: preference == ThemePreference.system
                  ? Text(l10n.followsSystem)
                  : null,
              value: isDark,
              onChanged: (dark) => _setTheme(context, ref, dark),
            ),
            ListTile(
              leading: const Icon(AppIcons.language),
              title: Text(l10n.languageLabel),
              trailing: const LanguageSelector(),
            ),
            const SizedBox(height: 8),
            _SectionHeader(l10n.dataSection),
            const ExportCsvTile(),
            const ImportCsvTile(),
          ],
        ),
      ),
    );
  }

  /// Penyimpanan yang gagal diberi tahu ke user, bukan diam-diam diabaikan.
  Future<void> _setTheme(BuildContext context, WidgetRef ref, bool dark) async {
    final messenger = ScaffoldMessenger.of(context);
    final failedText = context.l10n.settingsSaveFailed;
    final saved = await ref
        .read(settingsControllerProvider.notifier)
        .setTheme(dark ? ThemePreference.dark : ThemePreference.light);
    if (!saved) {
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(failedText)));
    }
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader(this.title);

  final String title;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: Text(
        title,
        style: theme.textTheme.titleSmall
            ?.withWeight(FontWeight.w600)
            .copyWith(color: theme.colorScheme.primary),
      ),
    );
  }
}
