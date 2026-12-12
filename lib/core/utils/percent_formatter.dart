/// Format persentase untuk tampilan.
abstract final class PercentFormatter {
  /// Placeholder saat persentase tidak terdefinisi (pembagi 0).
  static const undefined = '—';

  /// Perubahan bertanda: `0.123` → `+12%`, `-0.05` → `-5%`, `0` → `0%`,
  /// `null` → `—`. Dibulatkan ke persen terdekat.
  static String change(double? ratio) {
    if (ratio == null) return undefined;
    final percent = (ratio * 100).round();
    return switch (percent) {
      > 0 => '+$percent%',
      < 0 => '$percent%',
      _ => '0%',
    };
  }
}
