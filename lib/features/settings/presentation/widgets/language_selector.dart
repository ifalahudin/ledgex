import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/domain/settings_enums.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../settings_l10n.dart';
import '../settings_providers.dart';

/// Pilihan bahasa UI selebar parent. Nama bahasa selalu ditulis dalam
/// bahasanya sendiri, supaya mudah dikenali apa pun bahasa yang aktif.
class LanguageSelector extends ConsumerWidget {
  const LanguageSelector({super.key});

  static String nameOf(AppLanguage language) => switch (language) {
    AppLanguage.id => 'Indonesia',
    AppLanguage.en => 'English',
  };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final current = ref.watch(currentPreferencesProvider).language;

    return SizedBox(
      width: double.infinity,
      child: SegmentedButton<AppLanguage>(
        showSelectedIcon: false,
        segments: [
          for (final language in AppLanguage.values)
            ButtonSegment(value: language, label: Text(nameOf(language))),
        ],
        selected: {current},
        onSelectionChanged: (selection) =>
            _select(context, ref, selection.first),
      ),
    );
  }

  Future<void> _select(
    BuildContext context,
    WidgetRef ref,
    AppLanguage language,
  ) async {
    final messenger = ScaffoldMessenger.of(context);
    final failedText = context.l10n.settingsSaveFailed;
    final saved = await ref
        .read(settingsControllerProvider.notifier)
        .setLanguage(language);
    if (!saved) {
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(failedText)));
    }
  }
}
