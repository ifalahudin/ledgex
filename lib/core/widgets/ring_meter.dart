import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// Meter berbentuk cincin untuk **satu rasio** terhadap batasnya
/// (misal: porsi pemasukan yang terpakai, pemakaian budget).
///
/// [value] 0..1 mengisi cincin; nilai > 1 tetap digambar penuh, jadi
/// beri tahu kondisi "melebihi" lewat warna + teks di luar widget ini.
/// Jangan pakai untuk membandingkan beberapa bagian (pakai bar).
class RingMeter extends StatelessWidget {
  const RingMeter({
    super.key,
    required this.value,
    required this.color,
    this.size = 140,
    this.strokeWidth = 14,
    this.child,
    this.semanticLabel,
  });

  final double value;
  final Color color;
  final double size;
  final double strokeWidth;

  /// Konten di tengah cincin.
  final Widget? child;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final track = Theme.of(context).colorScheme.surfaceContainerHigh;

    return Semantics(
      label: semanticLabel,
      child: SizedBox.square(
        dimension: size,
        child: TweenAnimationBuilder<double>(
          tween: Tween(end: value.clamp(0, 1).toDouble()),
          duration: const Duration(milliseconds: 600),
          curve: Curves.easeOutCubic,
          builder: (context, animated, child) => CustomPaint(
            painter: _RingPainter(
              value: animated,
              color: color,
              trackColor: track,
              strokeWidth: strokeWidth,
            ),
            child: child,
          ),
          child: Center(
            child: Padding(
              padding: EdgeInsets.all(strokeWidth + 4),
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  _RingPainter({
    required this.value,
    required this.color,
    required this.trackColor,
    required this.strokeWidth,
  });

  final double value;
  final Color color;
  final Color trackColor;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Rect.fromLTWH(
      strokeWidth / 2,
      strokeWidth / 2,
      size.width - strokeWidth,
      size.height - strokeWidth,
    );
    final stroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(rect, 0, 2 * math.pi, false, stroke..color = trackColor);
    if (value > 0) {
      canvas.drawArc(
        rect,
        -math.pi / 2,
        2 * math.pi * value,
        false,
        stroke..color = color,
      );
    }
  }

  @override
  bool shouldRepaint(_RingPainter old) =>
      old.value != value ||
      old.color != color ||
      old.trackColor != trackColor ||
      old.strokeWidth != strokeWidth;
}
