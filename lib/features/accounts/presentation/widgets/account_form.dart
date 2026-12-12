import 'package:material_ui/material_ui.dart';

import '../../../../core/domain/finance_enums.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/l10n/common_l10n.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/utils/rupiah_input_formatter.dart';
import '../../domain/account.dart';
import '../accounts_l10n.dart';
import 'account_type_selector.dart';

/// Form isian akun. Tidak menyimpan sendiri; hasilnya dikirim ke [onSubmit].
class AccountForm extends StatefulWidget {
  const AccountForm({
    super.key,
    this.initial,
    required this.onSubmit,
    this.onNameChanged,
    this.isSaving = false,
    this.nameError,
  });

  final Account? initial;
  final ValueChanged<AccountDraft> onSubmit;
  final VoidCallback? onNameChanged;
  final bool isSaving;

  /// Error dari server/repository (misal nama sudah dipakai).
  final String? nameError;

  @override
  State<AccountForm> createState() => _AccountFormState();
}

class _AccountFormState extends State<AccountForm> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _name;
  late final TextEditingController _balance;
  late AccountType _type;

  @override
  void initState() {
    super.initState();
    final initial = widget.initial;
    _name = TextEditingController(text: initial?.name ?? '');
    _balance = TextEditingController(text: _formatBalance(initial));
    _type = initial?.type ?? AccountType.cash;
  }

  static String _formatBalance(Account? account) {
    final value = account?.initialBalance ?? 0;
    if (value == 0) return '';
    return '${value < 0 ? '-' : ''}${CurrencyFormatter.thousands(value.abs())}';
  }

  @override
  void dispose() {
    _name.dispose();
    _balance.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    widget.onSubmit(
      AccountDraft(
        name: _name.text,
        type: _type,
        initialBalance: RupiahInputFormatter.parse(_balance.text) ?? 0,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final labelStyle = Theme.of(context).textTheme.titleSmall;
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
          TextFormField(
            controller: _name,
            autofocus: widget.initial == null,
            maxLength: 50,
            textCapitalization: TextCapitalization.words,
            textInputAction: TextInputAction.next,
            decoration: InputDecoration(
              labelText: l10n.accountNameLabel,
              hintText: l10n.accountNameHint,
            ),
            forceErrorText: widget.nameError,
            onChanged: (_) => widget.onNameChanged?.call(),
            validator: (value) => (value == null || value.trim().isEmpty)
                ? l10n.accountNameRequired
                : null,
          ),
          const SizedBox(height: 16),
          Text(l10n.accountTypeLabel, style: labelStyle),
          const SizedBox(height: 8),
          AccountTypeSelector(
            value: _type,
            onChanged: (type) => setState(() => _type = type),
          ),
          const SizedBox(height: 24),
          TextFormField(
            controller: _balance,
            keyboardType: const TextInputType.numberWithOptions(signed: true),
            inputFormatters: const [RupiahInputFormatter(allowNegative: true)],
            decoration: InputDecoration(
              labelText: l10n.initialBalanceLabel,
              prefixText: 'Rp ',
              hintText: '0',
              helperText: l10n.initialBalanceHelper,
            ),
            onFieldSubmitted: (_) => _submit(),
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
