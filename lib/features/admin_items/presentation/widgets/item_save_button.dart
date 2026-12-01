import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/widgets/primary_button.dart';
import 'package:first_clean/features/admin_items/presentation/admin_item_strings.dart';
import 'package:first_clean/features/admin_items/presentation/cubits/item_action_cubit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ItemSaveButton extends StatelessWidget {
  const ItemSaveButton({required this.onPressed, super.key});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: AppDimens.s20),
      child: PrimaryButton(
        label: AdminItemStrings.save,
        isLoading: context.select(
          (ItemActionCubit cubit) => cubit.state.isBusy,
        ),
        onPressed: onPressed,
      ),
    );
  }
}
