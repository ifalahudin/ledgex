import 'package:freezed_annotation/freezed_annotation.dart';

part 'amount_change.freezed.dart';

enum ChangeDirection { up, down, same }

/// Perbandingan nominal periode ini dengan periode sebelumnya
/// (misal pengeluaran bulan ini vs bulan lalu).
@freezed
abstract class AmountChange with _$AmountChange {
  const AmountChange._();

  const factory AmountChange({required int current, required int previous}) =
      _AmountChange;

  /// `current − previous`; positif = naik.
  int get difference => current - previous;

  /// Perubahan relatif terhadap [previous] (0.12 = naik 12%).
  /// `null` jika [previous] = 0: persentase tidak terdefinisi, tampilkan "—".
  double? get ratio => previous == 0 ? null : difference / previous;

  ChangeDirection get direction => switch (difference) {
    > 0 => ChangeDirection.up,
    < 0 => ChangeDirection.down,
    _ => ChangeDirection.same,
  };

  bool get isEmpty => current == 0 && previous == 0;
}
