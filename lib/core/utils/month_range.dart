/// Rentang satu bulan kalender **waktu lokal**: `[start, end)`. Immutable.
///
/// Pakai untuk query bulanan: `date >= start AND date < end`.
class MonthRange {
  MonthRange._(this.start) : end = DateTime(start.year, start.month + 1);

  /// Bulan yang memuat [date].
  factory MonthRange.of(DateTime date) =>
      MonthRange._(DateTime(date.year, date.month));

  factory MonthRange.current() => MonthRange.of(DateTime.now());

  /// Awal bulan (tanggal 1 pukul 00:00 lokal).
  final DateTime start;

  /// Awal bulan berikutnya (eksklusif).
  final DateTime end;

  MonthRange get previous =>
      MonthRange.of(DateTime(start.year, start.month - 1));
  MonthRange get next => MonthRange.of(end);

  bool contains(DateTime date) => !date.isBefore(start) && date.isBefore(end);

  bool isAfter(MonthRange other) => start.isAfter(other.start);

  @override
  bool operator ==(Object other) => other is MonthRange && other.start == start;

  @override
  int get hashCode => start.hashCode;

  @override
  String toString() => 'MonthRange(${start.year}-${start.month})';
}
