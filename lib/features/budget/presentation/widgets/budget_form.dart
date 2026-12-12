import 'package:material_ui/material_ui.dart';

import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/utils/date_formatter.dart';
import '../../../../core/utils/month_range.dart';
import '../../../../core/utils/rupiah_input_formatter.dart';
import '../../../../core/widgets/category_icon.dart';
import '../../../../core/widgets/category_picker.dart';
import '../../domain/budget.dart';

/// Hasil isian [BudgetForm]. [categoryId] null = budget total.
typedef BudgetFormResult = ({String? categoryId, int amount});

/// Form budget. Saat menambah, user memilih budget total atau per kategori;
/// saat mengedit, hanya nominal yang bisa diubah.
class BudgetForm extends StatefulWidget {
  const BudgetForm({
    super.key,
    required this.month,
    required this.onSubmit,
    this.initial,
    this.totalAvailable = false,
    this.categoryOptions = const [],
    this.preferTotal = false,
    this.isSaving = false,
  });

  final MonthRange month;

  /// Budget yang diedit; null saat menambah.
  final Budget? initial;

  /// Boleh membuat budget total (bulan ini belum punya).
  final bool totalAvailable;

  /// Kategori pengeluaran yang belum punya budget bulan ini.
  final List<CategoryOption> categoryOptions;

  /// Pilih "Total" sebagai jenis awal jika tersedia.
  final bool preferTotal;
  final bool isSaving;
  final ValueChanged<BudgetFormResult> onSubmit;

  @override
  State<BudgetForm> createState() => _BudgetFormState();
}

class _BudgetFormState extends State<BudgetForm> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _amount;
  late bool _isTotal;
  String? _categoryId;
  bool _submitted = false;

  @override
  void initState() {
    super.initState();
    final initial = widget.initial;
    _amount = TextEditingController(
      text: initial == null ? '' : CurrencyFormatter.thousands(initial.limit),
    );
    _isTotal = switch (initial) {
      final b? => b.isTotal,
      null =>
        widget.totalAvailable &&
            (widget.preferTotal || widget.categoryOptions.isEmpty),
    };
  }

  @override
  void dispose() {
    _amount.dispose();
    super.dispose();
  }

  bool get _isNew => widget.initial == null;

  /// Tidak ada yang bisa ditambahkan lagi bulan ini.
  bool get _nothingToAdd =>
      _isNew && !widget.totalAvailable && widget.categoryOptions.isEmpty;

  void _submit() {
    setState(() => _submitted = true);
    final formValid = _formKey.currentState?.validate() ?? false;
    final categoryId = _isTotal
        ? null
        : (widget.initial?.categoryId ?? _categoryId);
    if (!formValid || (!_isTotal && categoryId == null)) return;
    final amount = RupiahInputFormatter.parse(_amount.text);
    if (amount == null) return;
    widget.onSubmit((categoryId: categoryId, amount: amount));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Form(
      key: _formKey,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          InputDecorator(
            decoration: const InputDecoration(
              labelText: 'Bulan',
              prefixIcon: Icon(Icons.calendar_month_outlined),
            ),
            child: Text(DateFormatter.monthYear(widget.month.start)),
          ),
          const SizedBox(height: 16),
          if (_isNew) ..._kindChooser(theme) else _fixedKind(),
          const SizedBox(height: 16),
          TextFormField(
            controller: _amount,
            enabled: !_nothingToAdd,
            keyboardType: TextInputType.number,
            inputFormatters: [const RupiahInputFormatter()],
            style: theme.textTheme.headlineSmall,
            decoration: const InputDecoration(
              labelText: 'Batas pengeluaran',
              prefixText: 'Rp ',
            ),
            validator: (value) {
              final amount = RupiahInputFormatter.parse(value ?? '');
              if (amount == null || amount <= 0) {
                return 'Batas pengeluaran wajib diisi';
              }
              return null;
            },
          ),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: widget.isSaving || _nothingToAdd ? null : _submit,
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }

  List<Widget> _kindChooser(ThemeData theme) {
    if (_nothingToAdd) {
      return [
        Text(
          'Bulan ini sudah punya budget total dan semua kategori pengeluaran '
          'sudah punya budget. Ubah budget yang ada dari halaman Budget.',
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ];
    }
    return [
      SegmentedButton<bool>(
        segments: [
          ButtonSegment(
            value: true,
            label: const Text('Total'),
            enabled: widget.totalAvailable,
          ),
          ButtonSegment(
            value: false,
            label: const Text('Per kategori'),
            enabled: widget.categoryOptions.isNotEmpty,
          ),
        ],
        selected: {_isTotal},
        showSelectedIcon: false,
        onSelectionChanged: (s) => setState(() => _isTotal = s.first),
      ),
      const SizedBox(height: 8),
      Text(
        _isTotal
            ? 'Batas untuk semua pengeluaran bulan ini.'
            : 'Batas untuk satu kategori pengeluaran.',
        style: theme.textTheme.bodySmall?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
      if (!_isTotal) ...[
        const SizedBox(height: 16),
        Text('Kategori', style: theme.textTheme.titleSmall),
        const SizedBox(height: 8),
        CategoryPicker(
          options: widget.categoryOptions,
          selectedId: _categoryId,
          onChanged: (id) => setState(() => _categoryId = id),
          errorText: _submitted && _categoryId == null
              ? 'Pilih kategori dulu'
              : null,
        ),
      ],
    ];
  }

  Widget _fixedKind() {
    final initial = widget.initial;
    final isTotal = initial == null || initial.isTotal;
    return InputDecorator(
      decoration: InputDecoration(
        labelText: 'Budget untuk',
        prefixIcon: isTotal
            ? const Icon(Icons.savings_outlined)
            : Padding(
                padding: const EdgeInsets.all(8),
                child: CategoryIcon(
                  initial.categoryIcon ?? CategoryIcons.fallbackKey,
                  size: 28,
                ),
              ),
        suffixIcon: const Icon(Icons.lock_outline),
      ),
      child: Text(
        isTotal ? 'Semua pengeluaran (total)' : (initial.categoryName ?? '-'),
      ),
    );
  }
}
