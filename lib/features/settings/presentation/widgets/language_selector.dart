import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_theme.dart';
import '../../../../core/domain/settings_enums.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../settings_l10n.dart';
import '../settings_providers.dart';

/// Toggle bahasa berbentuk pil: dua pilihan dengan "jempol" yang bergeser ke
/// bahasa aktif. Ukurannya tetap (tidak selebar parent), jadi pas dipakai
/// di trailing ListTile maupun di tengah halaman intro.
///
/// Nama bahasa selalu ditulis dalam bahasanya sendiri, supaya mudah
/// dikenali apa pun bahasa yang aktif.
class LanguageSelector extends ConsumerWidget {
  const LanguageSelector({super.key});

  static const _segmentWidth = 92.0;
  static const _height = 36.0;
  static const _inset = 3.0;

  static String nameOf(AppLanguage language) => switch (language) {
    AppLanguage.id => 'Indonesia',
    AppLanguage.en => 'English',
  };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scheme = Theme.of(context).colorScheme;
    final current = ref.watch(currentPreferencesProvider).language;
    const duration = Duration(milliseconds: 220);

    return Semantics(
      container: true,
      label: context.l10n.languageLabel,
      child: Container(
        width: _segmentWidth * AppLanguage.values.length + _inset * 2,
        height: _height + _inset * 2,
        padding: const EdgeInsets.all(_inset),
        decoration: ShapeDecoration(
          shape: const StadiumBorder(),
          color: scheme.surfaceContainerHigh,
        ),
        child: Stack(
          children: [
            AnimatedAlign(
              duration: duration,
              curve: Curves.easeOutCubic,
              alignment: current == AppLanguage.values.first
                  ? Alignment.centerLeft
                  : Alignment.centerRight,
              child: Container(
                width: _segmentWidth,
                height: _height,
                decoration: ShapeDecoration(
                  shape: const StadiumBorder(),
                  color: scheme.primaryContainer,
                ),
              ),
            ),
            Material(
              type: MaterialType.transparency,
              child: Row(
                children: [
                  for (final language in AppLanguage.values)
                    _Segment(
                      label: nameOf(language),
                      selected: language == current,
                      width: _segmentWidth,
                      height: _height,
                      duration: duration,
                      onTap: language == current
                          ? null
                          : () => _select(context, ref, language),
                    ),
                ],
              ),
            ),
          ],
        ),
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

class _Segment extends StatelessWidget {
  const _Segment({
    required this.label,
    required this.selected,
    required this.width,
    required this.height,
    required this.duration,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final double width;
  final double height;
  final Duration duration;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Semantics(
      button: true,
      selected: selected,
      inMutuallyExclusiveGroup: true,
      child: InkWell(
        customBorder: const StadiumBorder(),
        onTap: onTap,
        child: SizedBox(
          width: width,
          height: height,
          child: Center(
            child: AnimatedDefaultTextStyle(
              duration: duration,
              style: (theme.textTheme.labelLarge ?? const TextStyle())
                  .withWeight(FontWeight.w600)
                  .copyWith(
                    color: selected
                        ? scheme.onPrimaryContainer
                        : scheme.onSurfaceVariant,
                  ),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(label, maxLines: 1),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
