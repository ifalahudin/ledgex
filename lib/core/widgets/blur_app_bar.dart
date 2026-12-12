import 'dart:ui' show ImageFilter;

import 'package:material_ui/material_ui.dart';

import '../../app/theme/app_theme.dart';

/// AppBar semi-transparan dengan blur pada konten di belakangnya, sama
/// seperti nav bar melayang (efek kaca buram).
///
/// Pakai bersama `Scaffold(extendBodyBehindAppBar: true)` supaya konten
/// bisa di-scroll ke belakang header. Tinggi header (termasuk [bottom]) lalu
/// masuk ke `MediaQuery.padding.top` body, jadi list wajib menambahkan
/// `MediaQuery.paddingOf(context).top` pada padding atasnya.
class BlurAppBar extends StatelessWidget implements PreferredSizeWidget {
  const BlurAppBar({
    super.key,
    this.title,
    this.actions,
    this.centerTitle,
    this.bottom,
  });

  final Widget? title;
  final List<Widget>? actions;
  final bool? centerTitle;

  /// Isi tambahan di bawah judul yang ikut menempel & ter-blur, misal
  /// navigator bulan.
  final PreferredSizeWidget? bottom;

  @override
  Size get preferredSize =>
      Size.fromHeight(kToolbarHeight + (bottom?.preferredSize.height ?? 0));

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    // Blur & warna membungkus AppBar, bukan lewat `flexibleSpace`: Scaffold
    // memberi AppBar tinggi longgar, sehingga flexibleSpace tanpa isi
    // menyusut jadi 0 dan tidak tergambar.
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: AppTheme.glassBlurSigma,
          sigmaY: AppTheme.glassBlurSigma,
        ),
        child: ColoredBox(
          color: scheme.surface.withValues(alpha: AppTheme.glassOpacity),
          child: AppBar(
            title: title,
            actions: actions,
            centerTitle: centerTitle,
            bottom: bottom,
            backgroundColor: Colors.transparent,
            surfaceTintColor: Colors.transparent,
            elevation: 0,
            scrolledUnderElevation: 0,
          ),
        ),
      ),
    );
  }
}
