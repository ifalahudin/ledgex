import 'package:material_ui/material_ui.dart';

import 'category_icon.dart';

/// Satu pilihan di [CategoryPicker]. Berupa record agar `core/` tidak
/// bergantung pada entity fitur kategori.
typedef CategoryOption = ({String id, String name, String icon});

/// Pilihan kategori berupa chip berikon.
class CategoryPicker extends StatelessWidget {
  const CategoryPicker({
    super.key,
    required this.options,
    required this.selectedId,
    required this.onChanged,
    this.errorText,
  });

  final List<CategoryOption> options;
  final String? selectedId;
  final ValueChanged<String> onChanged;
  final String? errorText;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final errorText = this.errorText;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final c in options)
              ChoiceChip(
                avatar: Icon(CategoryIcons.of(c.icon)),
                label: Text(c.name),
                selected: c.id == selectedId,
                showCheckmark: false,
                onSelected: (_) => onChanged(c.id),
              ),
          ],
        ),
        if (errorText != null)
          Padding(
            padding: const EdgeInsets.only(top: 8, left: 12),
            child: Text(
              errorText,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.error,
              ),
            ),
          ),
      ],
    );
  }
}
