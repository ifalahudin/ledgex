import 'package:material_ui/material_ui.dart';

/// Daftar ikon yang bisa dipilih untuk kategori (Phosphor, gaya padat).
/// Kunci disimpan di database (kolom `categories.icon`), jadi **jangan
/// mengganti kunci yang sudah ada**; cukup tambahkan yang baru. Kuncinya
/// masih memakai nama Material Icons lama, gambarnya yang diganti.
abstract final class CategoryIcons {
  /// Font Phosphor gaya padat (lihat `AppIcons`).
  static const _font = 'PhosphorFill';

  static const Map<String, IconData> all = {
    'restaurant': IconData(0xe262, fontFamily: _font), // forkKnife
    'local_cafe': IconData(0xe1c2, fontFamily: _font), // coffee
    'directions_car': IconData(0xe112, fontFamily: _font), // car
    'two_wheeler': IconData(0xe80a, fontFamily: _font), // motorcycle
    'local_gas_station': IconData(0xe768, fontFamily: _font), // gasPump
    'shopping_bag': IconData(0xe416, fontFamily: _font), // shoppingBag
    'shopping_cart': IconData(0xe41e, fontFamily: _font), // shoppingCart
    'receipt_long': IconData(0xe3ec, fontFamily: _font), // receipt
    'bolt': IconData(0xe2de, fontFamily: _font), // lightning
    'water_drop': IconData(0xe210, fontFamily: _font), // drop
    'wifi': IconData(0xe4ea, fontFamily: _font), // wifiHigh
    'phone_android': IconData(0xe1e0, fontFamily: _font), // deviceMobile
    'home': IconData(0xe2c2, fontFamily: _font), // house
    'movie': IconData(0xe8c2, fontFamily: _font), // filmSlate
    'sports_esports': IconData(0xe26e, fontFamily: _font), // gameController
    'flight': IconData(0xe002, fontFamily: _font), // airplane
    'medical_services': IconData(0xe570, fontFamily: _font), // firstAidKit
    'fitness_center': IconData(0xe0b6, fontFamily: _font), // barbell
    'school': IconData(0xe62c, fontFamily: _font), // graduationCap
    'child_care': IconData(0xe774, fontFamily: _font), // baby
    'pets': IconData(0xe648, fontFamily: _font), // pawPrint
    'checkroom': IconData(0xe670, fontFamily: _font), // tShirt
    'spa': IconData(0xe6cc, fontFamily: _font), // flowerLotus
    'volunteer_activism': IconData(0xe810, fontFamily: _font), // handHeart
    'payments': IconData(0xe588, fontFamily: _font), // money
    'work': IconData(0xe0ee, fontFamily: _font), // briefcase
    'card_giftcard': IconData(0xe276, fontFamily: _font), // gift
    'trending_up': IconData(0xe4ae, fontFamily: _font), // trendUp
    'redeem': IconData(0xe490, fontFamily: _font), // ticket
    'savings': IconData(0xea04, fontFamily: _font), // piggyBank
    'more_horiz': IconData(0xe1fe, fontFamily: _font), // dotsThree
  };

  static const fallbackKey = 'more_horiz';

  static IconData of(String key) =>
      all[key] ?? const IconData(0xe464, fontFamily: _font);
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
