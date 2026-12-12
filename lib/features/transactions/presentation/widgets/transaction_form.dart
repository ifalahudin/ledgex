import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_theme.dart';
import '../../../../core/domain/finance_enums.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/l10n/common_l10n.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/utils/rupiah_input_formatter.dart';
import '../../../../core/widgets/app_icons.dart';
import '../../../../core/widgets/category_picker.dart';
import '../../../accounts/domain/account.dart';
import '../../../categories/domain/category.dart';
import '../../domain/transaction.dart';
import '../transactions_l10n.dart';
import 'account_dropdown.dart';
import 'date_field.dart';
import 'transaction_type_selector.dart';

/// Form isian transaksi. Tidak menyimpan sendiri; hasilnya dikirim ke
/// [onSubmit].
class TransactionForm extends StatefulWidget {
  const TransactionForm({
    super.key,
    this.initial,
    required this.accounts,
    required this.expenseCategories,
    required this.incomeCategories,
    required this.onSubmit,
    this.isSaving = false,
  });

  final TransactionDetails? initial;
  final List<Account> accounts;
  final List<Category> expenseCategories;
  final List<Category> incomeCategories;
  final ValueChanged<TransactionDraft> onSubmit;
  final bool isSaving;

  @override
  State<TransactionForm> createState() => _TransactionFormState();
}

class _TransactionFormState extends State<TransactionForm> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _amount;
  late final TextEditingController _note;
  late TransactionType _type;
  late DateTime _date;
  String? _categoryId;
  String? _accountId;
  String? _toAccountId;
  bool _submitted = false;

  bool get _isTransfer => _type == TransactionType.transfer;

  @override
  void initState() {
    super.initState();
    final initial = widget.initial;
    _type = initial?.type ?? TransactionType.expense;
    _amount = TextEditingController(
      text: initial == null ? '' : CurrencyFormatter.thousands(initial.amount),
    );
    _note = TextEditingController(text: initial?.note ?? '');
    _date = initial?.date ?? DateTime.now();
    _categoryId = initial?.categoryId;
    _accountId = initial?.accountId ?? widget.accounts.firstOrNull?.id;
    _toAccountId = initial?.toAccountId;
  }

  @override
  void dispose() {
    _amount.dispose();
    _note.dispose();
    super.dispose();
  }

  /// Kategori untuk jenis saat ini. Kategori lama yang sudah dihapus tetap
  /// ditampilkan saat mengedit, agar transaksi lama tidak "kehilangan"
  /// kategorinya.
  List<Category> _categories(AppL10n l10n) {
    final list = _type == TransactionType.income
        ? widget.incomeCategories
        : widget.expenseCategories;
    final initial = widget.initial;
    if (initial == null ||
        initial.type != _type ||
        initial.categoryId == null ||
        list.any((c) => c.id == initial.categoryId)) {
      return list;
    }
    return [
      ...list,
      Category(
        id: initial.categoryId ?? '',
        name: '${initial.categoryName ?? '-'} ${l10n.deletedSuffix}',
        type: _type == TransactionType.income
            ? CategoryType.income
            : CategoryType.expense,
        icon: initial.categoryIcon ?? 'more_horiz',
        sortOrder: 1 << 30,
        isDefault: false,
      ),
    ];
  }

  List<Account> get _destinations =>
      widget.accounts.where((a) => a.id != _accountId).toList();

  void _setType(TransactionType type) {
    setState(() {
      _type = type;
      if (!_categories(context.l10n).any((c) => c.id == _categoryId)) {
        _categoryId = null;
      }
      if (_isTransfer && (_toAccountId == null || _toAccountId == _accountId)) {
        _toAccountId = _destinations.firstOrNull?.id;
      }
    });
  }

  void _setAccount(String id) {
    setState(() {
      _accountId = id;
      if (_toAccountId == id) _toAccountId = _destinations.firstOrNull?.id;
    });
  }

  void _submit() {
    setState(() => _submitted = true);
    final formValid = _formKey.currentState?.validate() ?? false;
    final accountId = _accountId;
    final amount = RupiahInputFormatter.parse(_amount.text);
    if (!formValid || accountId == null || amount == null) return;
    if (!_isTransfer && _categoryId == null) return;
    if (_isTransfer && _toAccountId == null) return;

    widget.onSubmit(
      TransactionDraft(
        type: _type,
        amount: amount,
        date: _date,
        accountId: accountId,
        toAccountId: _isTransfer ? _toAccountId : null,
        categoryId: _isTransfer ? null : _categoryId,
        note: _note.text,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final labelStyle = theme.textTheme.titleSmall;
    final canTransfer = widget.accounts.length >= 2;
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
          TransactionTypeSelector(value: _type, onChanged: _setType),
          const SizedBox(height: 20),
          TextFormField(
            controller: _amount,
            autofocus: widget.initial == null,
            keyboardType: TextInputType.number,
            inputFormatters: const [RupiahInputFormatter()],
            style: theme.textTheme.headlineSmall?.withWeight(FontWeight.w600),
            decoration: InputDecoration(
              labelText: l10n.amountLabel,
              prefixText: 'Rp ',
              hintText: '0',
            ),
            validator: (value) {
              final amount = RupiahInputFormatter.parse(value ?? '');
              return (amount == null || amount <= 0)
                  ? l10n.amountRequired
                  : null;
            },
          ),
          const SizedBox(height: 20),
          if (!_isTransfer) ...[
            Text(l10n.categoryLabel, style: labelStyle),
            const SizedBox(height: 8),
            CategoryPicker(
              options: [
                for (final c in _categories(l10n))
                  (id: c.id, name: c.name, icon: c.icon),
              ],
              selectedId: _categoryId,
              onChanged: (id) => setState(() => _categoryId = id),
              errorText: _submitted && _categoryId == null
                  ? l10n.pickCategoryFirst
                  : null,
            ),
            const SizedBox(height: 20),
          ],
          AccountDropdown(
            label: _isTransfer ? l10n.fromAccountLabel : l10n.accountLabel,
            accounts: widget.accounts,
            value: _accountId,
            onChanged: _setAccount,
            validator: (id) => id == null ? l10n.pickAccount : null,
          ),
          if (_isTransfer) ...[
            const SizedBox(height: 16),
            if (canTransfer)
              AccountDropdown(
                label: l10n.toAccountLabel,
                accounts: _destinations,
                value: _toAccountId,
                onChanged: (id) => setState(() => _toAccountId = id),
                validator: (id) => id == null ? l10n.pickDestination : null,
              )
            else
              Text(
                l10n.transferNeedsTwoAccounts,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.error,
                ),
              ),
          ],
          const SizedBox(height: 16),
          DateField(
            value: _date,
            onChanged: (date) => setState(() => _date = date),
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _note,
            maxLength: 100,
            textCapitalization: TextCapitalization.sentences,
            decoration: InputDecoration(
              labelText: l10n.noteLabel,
              prefixIcon: const Icon(AppIcons.note),
            ),
          ),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: widget.isSaving || (_isTransfer && !canTransfer)
                ? null
                : _submit,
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
