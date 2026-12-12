import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:ledgex/core/widgets/category_icon.dart';

void main() {
  test('UI code uses AppIcons, not Material Icons directly', () {
    final materialIcon = RegExp(r'(?<![A-Za-z_])Icons\.[a-z]');
    final offenders = [
      for (final file in Directory('lib').listSync(recursive: true))
        if (file is File && file.path.endsWith('.dart'))
          for (final (i, line) in file.readAsLinesSync().indexed)
            if (materialIcon.hasMatch(line)) '${file.path}:${i + 1}: $line',
    ];
    expect(offenders, isEmpty);
  });

  test('every category icon key maps to its own icon', () {
    final icons = CategoryIcons.all.values.toList();
    expect(icons.toSet(), hasLength(icons.length));
    expect(CategoryIcons.all.keys, contains(CategoryIcons.fallbackKey));
  });
}
