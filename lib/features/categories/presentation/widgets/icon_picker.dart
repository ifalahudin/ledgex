import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/category_icon.dart';

/// Grid pilihan ikon kategori.
class IconPicker extends StatelessWidget {
  const IconPicker({super.key, required this.value, required this.onChanged});

  final String value;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: [
        for (final MapEntry(:key, value: icon) in CategoryIcons.all.entries)
          Semantics(
            label: key,
            selected: key == value,
            button: true,
            child: Material(
              key: ValueKey('icon-$key'),
              shape: const CircleBorder(),
              color: key == value
                  ? scheme.primaryContainer
                  : scheme.surfaceContainerHigh,
              child: InkWell(
                customBorder: const CircleBorder(),
                onTap: () => onChanged(key),
                child: SizedBox.square(
                  dimension: 48,
                  child: Icon(
                    icon,
                    color: key == value
                        ? scheme.onPrimaryContainer
                        : scheme.onSurfaceVariant,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
