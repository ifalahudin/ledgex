import 'package:material_ui/material_ui.dart';

/// Progress bar tipis (8px, ujung membulat 4px) untuk satu porsi 0..1,
/// dengan track satu tingkat dari permukaan. Dipakai untuk daftar meter
/// (rincian per kategori, pemakaian budget).
class MeterBar extends StatelessWidget {
  const MeterBar({
    super.key,
    required this.fraction,
    required this.color,
    this.height = 8,
  });

  /// 0..1; nilai di luar rentang dipotong.
  final double fraction;
  final Color color;
  final double height;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(height / 2);
    return ClipRRect(
      borderRadius: radius,
      child: SizedBox(
        height: height,
        child: ColoredBox(
          color: Theme.of(context).colorScheme.surfaceContainerHigh,
          child: TweenAnimationBuilder<double>(
            tween: Tween(end: fraction.clamp(0, 1).toDouble()),
            duration: const Duration(milliseconds: 600),
            curve: Curves.easeOutCubic,
            builder: (context, value, _) => FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: value,
              child: DecoratedBox(
                decoration: BoxDecoration(color: color, borderRadius: radius),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
