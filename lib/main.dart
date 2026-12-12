import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';

import 'app/app.dart';
import 'core/database/app_database.dart';
import 'core/database/database_provider.dart';
import 'features/settings/data/drift_settings_repository.dart';
import 'features/settings/presentation/settings_providers.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('id_ID');

  // Tema dibaca sebelum frame pertama agar tidak berkedip terang → gelap.
  final db = AppDatabase();
  final theme = await DriftSettingsRepository(db).readThemePreference();

  runApp(
    ProviderScope(
      overrides: [
        appDatabaseProvider.overrideWithValue(db),
        initialThemePreferenceProvider.overrideWithValue(theme),
      ],
      child: const LedgexApp(),
    ),
  );
}
