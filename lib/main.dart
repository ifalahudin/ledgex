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
  // Semua locale: nama bulan/hari untuk bahasa Indonesia & Inggris.
  await initializeDateFormatting();

  // Pengaturan dibaca sebelum frame pertama: tema & bahasa tidak berkedip,
  // dan rute awal (intro atau Beranda) sudah pasti.
  final db = AppDatabase();
  final preferences = await DriftSettingsRepository(db).readPreferences();

  runApp(
    ProviderScope(
      overrides: [
        appDatabaseProvider.overrideWithValue(db),
        initialPreferencesProvider.overrideWithValue(preferences),
      ],
      child: const LedgexApp(showSplash: true),
    ),
  );
}
