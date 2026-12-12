import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../utils/month_range.dart';

part 'selected_month_provider.g.dart';

/// Bulan yang sedang dilihat. Dipakai bersama oleh Beranda dan Transaksi,
/// jadi mengganti bulan di satu tab ikut mengganti tab lainnya.
@Riverpod(keepAlive: true)
class SelectedMonth extends _$SelectedMonth {
  @override
  MonthRange build() => MonthRange.current();

  void previous() => state = state.previous;

  /// Tidak bisa maju melewati bulan berjalan.
  void next() {
    final next = state.next;
    if (!next.isAfter(MonthRange.current())) state = next;
  }

  void select(MonthRange month) => state = month;
}
