import 'package:material_ui/material_ui.dart';

import '../../../../core/utils/date_formatter.dart';

/// Field tanggal; ketuk untuk membuka date picker. Jam pada [value]
/// dipertahankan saat tanggal diganti, agar urutan dalam satu hari stabil.
class DateField extends StatelessWidget {
  const DateField({super.key, required this.value, required this.onChanged});

  final DateTime value;
  final ValueChanged<DateTime> onChanged;

  Future<void> _pick(BuildContext context) async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: value,
      firstDate: DateTime(2000),
      lastDate: DateTime(now.year, now.month, now.day),
    );
    if (picked == null) return;
    onChanged(
      DateTime(
        picked.year,
        picked.month,
        picked.day,
        value.hour,
        value.minute,
        value.second,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () => _pick(context),
      child: InputDecorator(
        decoration: const InputDecoration(
          labelText: 'Tanggal',
          prefixIcon: Icon(Icons.calendar_today_outlined),
        ),
        child: Text(DateFormatter.dayHeader(value)),
      ),
    );
  }
}
