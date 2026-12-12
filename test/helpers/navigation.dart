import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// Tab di nav bar berdasarkan namanya. Label tab disembunyikan (hanya ikon),
/// dan tooltip-nya dikecualikan dari semantics, jadi `find.text` /
/// `find.byTooltip` tidak bisa dipakai.
Finder navTab(String label) => find.byWidgetPredicate(
  (w) => w is NavigationDestination && w.label == label,
  description: 'nav tab "$label"',
);
