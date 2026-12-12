import 'package:material_ui/material_ui.dart';

import '../constants/strings.dart';

/// Logo lengkap dari `assets/logo_bg.png` (putih gading, latar transparan),
/// untuk di atas latar brand navy (splash & intro).
///
/// Gambar aslinya 2000×2000 dengan banyak ruang kosong; yang ditampilkan
/// hanya bagian logonya (±42% × 34% di tengah), jadi [width] = lebar logo
/// yang terlihat.
class BrandLogo extends StatelessWidget {
  const BrandLogo({super.key, this.width = 220});

  static const asset = 'assets/logo_bg.png';

  // Kotak isi logo di dalam gambar, dalam pecahan ukuran gambar.
  static const _widthFactor = 0.42;
  static const _heightFactor = 0.34;
  static const _alignment = Alignment(0, 0.11);

  final double width;

  @override
  Widget build(BuildContext context) {
    final imageSize = width / _widthFactor;
    return Semantics(
      image: true,
      label: AppStrings.appName,
      child: ClipRect(
        child: Align(
          alignment: _alignment,
          widthFactor: _widthFactor,
          heightFactor: _heightFactor,
          child: Image.asset(
            asset,
            width: imageSize,
            height: imageSize,
            excludeFromSemantics: true,
            filterQuality: FilterQuality.medium,
          ),
        ),
      ),
    );
  }
}
