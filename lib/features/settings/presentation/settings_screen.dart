import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/theme/app_theme.dart';
import '../../../core/domain/settings_enums.dart';
import '../data/settings_repository_provider.dart';
import 'settings_providers.dart';
import 'widgets/export_csv_tile.dart';
import 'widgets/import_csv_tile.dart';

/// Halaman Pengaturan: tampilan (mode gelap) dan data (export & import CSV).
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final preference = ref.watch(currentThemePreferenceProvider);
    // Saat masih mengikuti sistem, posisi toggle = tema yang tampil.
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(title: const Text('Pengaturan')),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 8),
        children: [
          const _SectionHeader('Tampilan'),
          SwitchListTile(
            secondary: Icon(
              isDark ? Icons.dark_mode_outlined : Icons.light_mode_outlined,
            ),
            title: const Text('Mode gelap'),
            subtitle: preference == ThemePreference.system
                ? const Text('Saat ini mengikuti pengaturan sistem')
                : null,
            value: isDark,
            onChanged: (dark) => ref
                .read(settingsRepositoryProvider)
                .setThemePreference(
                  dark ? ThemePreference.dark : ThemePreference.light,
                ),
          ),
          const SizedBox(height: 8),
          const _SectionHeader('Data'),
          const ExportCsvTile(),
          const ImportCsvTile(),
        ],
      ),
    );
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
