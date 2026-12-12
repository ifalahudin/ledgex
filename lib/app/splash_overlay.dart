import 'package:material_ui/material_ui.dart';

import '../core/widgets/brand_logo.dart';
import 'theme/app_theme.dart';

/// Splash pembuka (5 detik), tampil setiap kali aplikasi dibuka, di atas
/// [child] (seluruh aplikasi), dengan latar navy brand:
/// 1. Logo terbuka dari tengah lewat lingkaran yang membesar sambil memudar
///    masuk, lalu diam sejenak.
/// 2. Lubang lingkaran membesar dari tengah, membuka aplikasi di
///    belakangnya, sambil splash memudar keluar.
///
/// Selama tampil, sentuhan ke aplikasi ditahan. Setelah selesai, splash
/// dilepas dari tree. Jika "kurangi animasi" aktif di sistem, lingkaran
/// tidak bergerak; logo dan splash hanya memudar.
class SplashOverlay extends StatefulWidget {
  const SplashOverlay({super.key, required this.child});

  static const duration = Duration(seconds: 5);

  final Widget child;

  @override
  State<SplashOverlay> createState() => _SplashOverlayState();
}

class _SplashOverlayState extends State<SplashOverlay>
    with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(
    vsync: this,
    duration: SplashOverlay.duration,
    // "Kurangi animasi" ditangani sendiri (tanpa gerakan), jadi jangan
    // dipercepat otomatis oleh Flutter.
    animationBehavior: AnimationBehavior.preserve,
  );
  bool _started = false;
  bool _reduced = false;
  bool _done = false;

  @override
  void initState() {
    super.initState();
    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed && mounted) {
        setState(() => _done = true);
      }
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    _reduced = MediaQuery.disableAnimationsOf(context);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_done) return widget.child;
    return Stack(
      children: [
        widget.child,
        Positioned.fill(
          child: AbsorbPointer(
            child: Theme(
              data: AppTheme.brand,
              child: AnimatedBuilder(
                animation: _controller,
                builder: (context, _) => _frame(context, _controller.value),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _frame(BuildContext context, double t) {
    /// Progres 0..1 di dalam rentang waktu [start, end] dari animasi.
    double phase(double start, double end, [Curve curve = Curves.easeOut]) =>
        curve.transform(((t - start) / (end - start)).clamp(0.0, 1.0));

    // Garis waktu (5 detik): logo masuk 0–1,25 dtk, diam sampai 3,5 dtk,
    // lalu membuka aplikasi sampai selesai.
    final logoIn = phase(0, 0.25, Curves.easeOutCubic);
    final logoOut = phase(0.7, 0.85);
    final reveal = phase(0.7, 1, Curves.easeInOutCubic);
    final fadeOut = phase(0.8, 1);

    final screen = MediaQuery.sizeOf(context);
    final logoWidth = (screen.shortestSide * 0.6).clamp(160.0, 320.0);
    // Cukup besar untuk menutupi seluruh logo / seluruh layar.
    final logoRadius = logoWidth * 0.75;
    // Setengah diagonal: lingkaran pas menutupi layar tepat di akhir.
    final screenRadius = screen.center(Offset.zero).distance;

    return Opacity(
      opacity: 1 - fadeOut,
      child: ClipPath(
        clipper: _CircleClipper(
          radius: _reduced ? 0 : screenRadius * reveal,
          hole: true,
        ),
        child: ColoredBox(
          color: Theme.of(context).colorScheme.surface,
          child: Center(
            child: Opacity(
              opacity: logoIn * (1 - logoOut),
              child: ClipPath(
                clipper: _CircleClipper(
                  radius: _reduced ? logoRadius : logoRadius * logoIn,
                ),
                child: BrandLogo(width: logoWidth),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Lingkaran berjari-jari [radius] di tengah area. Dengan [hole], yang
/// dipakai justru seluruh area di luar lingkaran itu.
class _CircleClipper extends CustomClipper<Path> {
  const _CircleClipper({required this.radius, this.hole = false});

  final double radius;
  final bool hole;

  @override
  Path getClip(Size size) {
    final circle = Rect.fromCircle(
      center: size.center(Offset.zero),
      radius: radius,
    );
    if (!hole) return Path()..addOval(circle);
    return Path()
      ..fillType = PathFillType.evenOdd
      ..addRect(Offset.zero & size)
      ..addOval(circle);
  }

  @override
  bool shouldReclip(_CircleClipper oldClipper) =>
      oldClipper.radius != radius || oldClipper.hole != hole;
}
