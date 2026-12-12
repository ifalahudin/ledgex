import 'package:material_ui/material_ui.dart';

/// Daftar ikon yang bisa dipilih untuk kategori. Kunci disimpan di database
/// (kolom `categories.icon`), jadi **jangan mengganti kunci yang sudah ada**;
/// cukup tambahkan yang baru.
abstract final class CategoryIcons {
  static const Map<String, IconData> all = {
    'restaurant': Icons.restaurant,
    'local_cafe': Icons.local_cafe,
    'directions_car': Icons.directions_car,
    'two_wheeler': Icons.two_wheeler,
    'local_gas_station': Icons.local_gas_station,
    'shopping_bag': Icons.shopping_bag,
    'shopping_cart': Icons.shopping_cart,
    'receipt_long': Icons.receipt_long,
    'bolt': Icons.bolt,
    'water_drop': Icons.water_drop,
    'wifi': Icons.wifi,
    'phone_android': Icons.phone_android,
    'home': Icons.home,
    'movie': Icons.movie,
    'sports_esports': Icons.sports_esports,
    'flight': Icons.flight,
    'medical_services': Icons.medical_services,
    'fitness_center': Icons.fitness_center,
    'school': Icons.school,
    'child_care': Icons.child_care,
    'pets': Icons.pets,
    'checkroom': Icons.checkroom,
    'spa': Icons.spa,
    'volunteer_activism': Icons.volunteer_activism,
    'payments': Icons.payments,
    'work': Icons.work,
    'card_giftcard': Icons.card_giftcard,
    'trending_up': Icons.trending_up,
    'redeem': Icons.redeem,
    'savings': Icons.savings,
    'more_horiz': Icons.more_horiz,
  };

  static const fallbackKey = 'more_horiz';

  static IconData of(String key) => all[key] ?? Icons.category_outlined;
}

/// Ikon kategori dalam lingkaran.
class CategoryIcon extends StatelessWidget {
  const CategoryIcon(this.iconKey, {super.key, this.size = 40});

  final String iconKey;
  final double size;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return CircleAvatar(
      radius: size / 2,
      backgroundColor: scheme.secondary,
      foregroundColor: scheme.onSecondary,
      child: Icon(CategoryIcons.of(iconKey), size: size * 0.5),
    );
  }
}
