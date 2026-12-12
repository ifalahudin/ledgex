import 'package:material_ui/material_ui.dart';

import '../constants/strings.dart';

/// Tulisan "Ledgex" dari `assets/logo.png` (navy, latar transparan), untuk
/// judul AppBar Beranda. Di mode gelap diwarnai ulang dengan warna teks
/// supaya tetap terbaca.
class AppWordmark extends StatelessWidget {
  const AppWordmark({super.key, this.height = 44});

  static const asset = 'assets/logo.png';

  final double height;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    return Image.asset(
      asset,
      height: height,
      semanticLabel: AppStrings.appName,
      color: isDark ? theme.colorScheme.onSurface : null,
      colorBlendMode: isDark ? BlendMode.srcIn : null,
      filterQuality: FilterQuality.medium,
    );
  }
}
