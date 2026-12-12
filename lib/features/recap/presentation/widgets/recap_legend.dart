import 'package:material_ui/material_ui.dart';

/// Legenda dua seri bar: bulan ini & bulan lalu.
class RecapLegend extends StatelessWidget {
  const RecapLegend({
    super.key,
    required this.currentLabel,
    required this.currentColor,
    required this.previousLabel,
    required this.previousColor,
  });

  final String currentLabel;
  final Color currentColor;
  final String previousLabel;
  final Color previousColor;

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.bodySmall
        ?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant);
    Widget item(String label, Color color) => Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 12,
          height: 8,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        const SizedBox(width: 6),
        Text(label, style: style),
      ],
    );

    return Wrap(
      spacing: 16,
      runSpacing: 4,
      children: [
        item(currentLabel, currentColor),
        item(previousLabel, previousColor),
      ],
    );
  }
}
