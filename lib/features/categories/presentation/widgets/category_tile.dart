import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/widgets/app_icons.dart';
import '../../../../core/widgets/category_icon.dart';
import '../../domain/category.dart';
import '../categories_l10n.dart';

class CategoryTile extends StatelessWidget {
  const CategoryTile({super.key, required this.category, this.onTap});

  final Category category;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Theme.of(context).colorScheme.surfaceContainerLow,
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        onTap: onTap,
        leading: CategoryIcon(category.icon),
        title: Text(
          category.name,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: category.isDefault
            ? Text(context.l10n.defaultCategory)
            : null,
        trailing: const Icon(AppIcons.next),
      ),
    );
  }
}
