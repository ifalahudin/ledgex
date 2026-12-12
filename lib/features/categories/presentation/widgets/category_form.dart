import 'package:material_ui/material_ui.dart';

import '../../../../core/domain/finance_enums.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/l10n/common_l10n.dart';
import '../../../../core/widgets/app_icons.dart';
import '../../../../core/widgets/category_icon.dart';
import '../../domain/category.dart';
import '../categories_l10n.dart';
import 'category_type_selector.dart';
import 'icon_picker.dart';

/// Form isian kategori. Tidak menyimpan sendiri; hasilnya dikirim ke
/// [onSubmit].
class CategoryForm extends StatefulWidget {
  const CategoryForm({
    super.key,
    this.initial,
    this.initialType = CategoryType.expense,
    required this.onSubmit,
    this.onNameChanged,
    this.isSaving = false,
    this.nameError,
  });

  final Category? initial;

  /// Jenis awal saat membuat kategori baru.
  final CategoryType initialType;
  final ValueChanged<CategoryDraft> onSubmit;
  final VoidCallback? onNameChanged;
  final bool isSaving;
  final String? nameError;

  @override
  State<CategoryForm> createState() => _CategoryFormState();
}

class _CategoryFormState extends State<CategoryForm> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _name;
  late CategoryType _type;
  late String _icon;

  bool get _isEditing => widget.initial != null;

  @override
  void initState() {
    super.initState();
    final initial = widget.initial;
    _name = TextEditingController(text: initial?.name ?? '');
    _type = initial?.type ?? widget.initialType;
    _icon = initial?.icon ?? CategoryIcons.fallbackKey;
  }

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    widget.onSubmit(CategoryDraft(name: _name.text, type: _type, icon: _icon));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final labelStyle = theme.textTheme.titleSmall;
    final l10n = context.l10n;

    return Form(
      key: _formKey,
      child: ListView(
        padding: EdgeInsets.fromLTRB(
          16,
          MediaQuery.paddingOf(context).top + 16,
          16,
          MediaQuery.paddingOf(context).bottom + 16,
        ),
        children: [
          Center(child: CategoryIcon(_icon, size: 72)),
          const SizedBox(height: 24),
          TextFormField(
            controller: _name,
            autofocus: !_isEditing,
            maxLength: 50,
            textCapitalization: TextCapitalization.words,
            decoration: InputDecoration(
              labelText: l10n.categoryNameLabel,
              hintText: l10n.categoryNameHint,
            ),
            forceErrorText: widget.nameError,
            onChanged: (_) => widget.onNameChanged?.call(),
            onFieldSubmitted: (_) => _submit(),
            validator: (value) => (value == null || value.trim().isEmpty)
                ? l10n.categoryNameRequired
                : null,
          ),
          const SizedBox(height: 16),
          if (_isEditing)
            // Jenis tidak bisa diubah: tampilkan sebagai teks read-only.
            InputDecorator(
              decoration: InputDecoration(
                labelText: l10n.categoryTypeLabel,
                helperText: l10n.categoryTypeLocked,
                prefixIcon: const Icon(AppIcons.locked),
              ),
              child: Text(l10n.categoryType(_type)),
            )
          else ...[
            Text(l10n.categoryTypeLabel, style: labelStyle),
            const SizedBox(height: 8),
            CategoryTypeSelector(
              value: _type,
              onChanged: (type) => setState(() => _type = type),
            ),
          ],
          const SizedBox(height: 24),
          Text(l10n.categoryIconLabel, style: labelStyle),
          const SizedBox(height: 12),
          IconPicker(
            value: _icon,
            onChanged: (icon) => setState(() => _icon = icon),
          ),
          const SizedBox(height: 32),
          FilledButton(
            onPressed: widget.isSaving ? null : _submit,
            style: FilledButton.styleFrom(
              minimumSize: const Size.fromHeight(52),
            ),
            child: widget.isSaving
                ? const SizedBox.square(
                    dimension: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(l10n.save),
          ),
        ],
      ),
    );
  }
}
