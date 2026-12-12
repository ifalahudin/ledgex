import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/l10n/common_l10n.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/utils/date_formatter.dart';
import '../../../../core/utils/month_range.dart';
import '../../../../core/utils/rupiah_input_formatter.dart';
import '../../../../core/widgets/app_icons.dart';
import '../../../../core/widgets/category_icon.dart';
import '../../../../core/widgets/category_picker.dart';
import '../../domain/budget.dart';
import '../budget_l10n.dart';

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
          InputDecorator(
            decoration: InputDecoration(
              labelText: l10n.monthLabel,
              prefixIcon: const Icon(AppIcons.month),
            ),
            child: Text(DateFormatter.monthYear(widget.month.start)),
          ),
          const SizedBox(height: 16),
          if (_isNew) ..._kindChooser(theme, l10n) else _fixedKind(l10n),
          const SizedBox(height: 16),
          TextFormField(
            controller: _amount,
            enabled: !_nothingToAdd,
            keyboardType: TextInputType.number,
            inputFormatters: [const RupiahInputFormatter()],
            style: theme.textTheme.headlineSmall,
            decoration: InputDecoration(
              labelText: l10n.spendingLimit,
              prefixText: 'Rp ',
            ),
            validator: (value) {
              final amount = RupiahInputFormatter.parse(value ?? '');
              if (amount == null || amount <= 0) {
                return l10n.spendingLimitRequired;
              }
              return null;
            },
          ),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: widget.isSaving || _nothingToAdd ? null : _submit,
            child: Text(l10n.save),
          ),
        ],
      ),
    );
  }

  List<Widget> _kindChooser(ThemeData theme, AppL10n l10n) {
    if (_nothingToAdd) {
      return [
        Text(
          l10n.nothingToAdd,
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
            label: Text(l10n.kindTotal),
            enabled: widget.totalAvailable,
          ),
          ButtonSegment(
            value: false,
            label: Text(l10n.kindPerCategory),
            enabled: widget.categoryOptions.isNotEmpty,
          ),
        ],
        selected: {_isTotal},
        showSelectedIcon: false,
        onSelectionChanged: (s) => setState(() => _isTotal = s.first),
      ),
      const SizedBox(height: 8),
      Text(
        _isTotal ? l10n.kindTotalHint : l10n.kindCategoryHint,
        style: theme.textTheme.bodySmall?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
      if (!_isTotal) ...[
        const SizedBox(height: 16),
        Text(l10n.budgetCategoryLabel, style: theme.textTheme.titleSmall),
        const SizedBox(height: 8),
        CategoryPicker(
          options: widget.categoryOptions,
          selectedId: _categoryId,
          onChanged: (id) => setState(() => _categoryId = id),
          errorText: _submitted && _categoryId == null
              ? l10n.pickCategory
              : null,
        ),
      ],
    ];
  }

  Widget _fixedKind(AppL10n l10n) {
    final initial = widget.initial;
    final isTotal = initial == null || initial.isTotal;
    return InputDecorator(
      decoration: InputDecoration(
        labelText: l10n.budgetFor,
        prefixIcon: isTotal
            ? const Icon(AppIcons.savings)
            : Padding(
                padding: const EdgeInsets.all(8),
                child: CategoryIcon(
                  initial.categoryIcon ?? CategoryIcons.fallbackKey,
                  size: 28,
                ),
              ),
        suffixIcon: const Icon(AppIcons.locked),
      ),
      child: Text(
        isTotal ? l10n.allExpensesTotal : (initial.categoryName ?? '-'),
      ),
    );
  }
}
