import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/widgets/app_text_field.dart';
import 'package:first_clean/core/widgets/outline_button.dart';
import 'package:first_clean/features/admin_orders/presentation/admin_order_validators.dart';
import 'package:first_clean/features/admin_orders/presentation/admin_tag_strings.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/item_tag_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NewTagForm extends StatefulWidget {
  const NewTagForm({required this.isBusy, required this.isAdding, super.key});

  final bool isBusy;
  final bool isAdding;

  @override
  State<NewTagForm> createState() => _NewTagFormState();
}

class _NewTagFormState extends State<NewTagForm> {
  final _formKey = GlobalKey<FormState>();
  final _code = TextEditingController();

  @override
  void dispose() {
    _code.dispose();
    super.dispose();
  }

  Future<void> _add() async {
    if (!_formKey.currentState!.validate()) return;
    final cubit = context.read<ItemTagCubit>();
    final created = await cubit.create(_code.text);
    if (created && mounted) _code.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppDimens.s12,
        children: [
          AppTextField(
            label: AdminTagStrings.newCodeLabel,
            hint: AdminTagStrings.newCodeHint,
            controller: _code,
            isLatin: true,
            textInputAction: TextInputAction.done,
            validator: AdminOrderValidators.tagCode,
          ),
          OutlineButton(
            label: AdminTagStrings.add,
            isDense: true,
            isLoading: widget.isAdding,
            onPressed: widget.isBusy ? null : _add,
          ),
        ],
      ),
    );
  }
}
