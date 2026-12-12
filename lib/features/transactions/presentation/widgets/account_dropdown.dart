import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/app_icons.dart';
import '../../../accounts/domain/account.dart';

/// Dropdown pemilihan akun.
class AccountDropdown extends StatelessWidget {
  const AccountDropdown({
    super.key,
    required this.label,
    required this.accounts,
    required this.value,
    required this.onChanged,
    this.validator,
  });

  final String label;
  final List<Account> accounts;
  final String? value;
  final ValueChanged<String> onChanged;
  final FormFieldValidator<String>? validator;

  @override
  Widget build(BuildContext context) {
    // Nilai yang tidak ada di daftar (akun dihapus) dianggap belum dipilih.
    final current = accounts.any((a) => a.id == value) ? value : null;

    return DropdownButtonFormField<String>(
      // Key berubah saat pilihan berubah dari luar (misal ganti jenis),
      // agar field ikut diperbarui.
      key: ValueKey('$label-$current'),
      initialValue: current,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: const Icon(AppIcons.accounts),
      ),
      borderRadius: BorderRadius.circular(16),
      icon: const Icon(AppIcons.dropdown, size: 20),
      items: [
        for (final a in accounts)
          DropdownMenuItem(value: a.id, child: Text(a.name)),
      ],
      onChanged: (id) {
        if (id != null) onChanged(id);
      },
      validator: validator,
    );
  }
}
