import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_theme.dart';

/// Satu halaman intro: ikon besar, judul, penjelasan, dan isi tambahan
/// opsional (misal pemilih bahasa), semuanya di tengah layar.
class IntroPage extends StatelessWidget {
  const IntroPage({
    super.key,
    required this.icon,
    required this.title,
    required this.body,
    this.extra,
  });

  /// Ruang atas & bawah yang sama besar, cukup untuk kontrol yang melayang
  /// di bawah (titik halaman + tombol), supaya konten tepat di tengah dan
  /// tidak tertutup.
  static const verticalInset = 132.0;

  final IconData icon;
  final String title;
  final String body;
  final Widget? extra;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final extra = this.extra;

    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        padding: const EdgeInsets.symmetric(
          horizontal: 32,
          vertical: verticalInset,
        ),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minHeight: (constraints.maxHeight - verticalInset * 2).clamp(
              0,
              double.infinity,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              DecoratedBox(
                decoration: BoxDecoration(
                  color: scheme.primaryContainer,
                  shape: BoxShape.circle,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(28),
                  child: Icon(icon, size: 56, color: scheme.onPrimaryContainer),
                ),
              ),
              const SizedBox(height: 32),
              Text(
                title,
                textAlign: TextAlign.center,
                style: theme.textTheme.headlineSmall?.withWeight(
                  FontWeight.w700,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                body,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
              if (extra != null) ...[const SizedBox(height: 32), extra],
            ],
          ),
        ),
      ),
    );
  }
}
