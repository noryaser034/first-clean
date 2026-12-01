import 'package:first_clean/core/widgets/app_text_field.dart';
import 'package:first_clean/core/widgets/sheet_frame.dart';
import 'package:first_clean/features/admin_items/presentation/admin_item_strings.dart';
import 'package:first_clean/features/admin_items/presentation/admin_item_validators.dart';
import 'package:first_clean/features/admin_items/presentation/cubits/item_action_cubit.dart';
import 'package:first_clean/features/admin_items/presentation/widgets/item_action_error.dart';
import 'package:first_clean/features/admin_items/presentation/widgets/item_save_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NewItemSheet extends StatefulWidget {
  const NewItemSheet({super.key});

  @override
  State<NewItemSheet> createState() => _NewItemSheetState();
}

class _NewItemSheetState extends State<NewItemSheet> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    context.read<ItemActionCubit>().createItem(_name.text.trim());
  }

  @override
  Widget build(BuildContext context) {
    return SheetFrame(
      title: AdminItemStrings.newItem,
      child: Form(
        autovalidateMode: AutovalidateMode.onUserInteractionIfError,
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AppTextField(
              label: AdminItemStrings.itemName,
              controller: _name,
              textInputAction: TextInputAction.done,
              validator: AdminItemValidators.name,
            ),
            const ItemActionError(),
            ItemSaveButton(onPressed: _submit),
          ],
        ),
      ),
    );
  }
}
