import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/widgets/primary_button.dart';
import 'package:first_clean/features/admin_items/presentation/admin_item_strings.dart';
import 'package:first_clean/features/admin_items/presentation/cubits/item_action_cubit.dart';
import 'package:first_clean/features/admin_items/presentation/widgets/item_action_error.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ItemPickerBar extends StatelessWidget {
  const ItemPickerBar({
    required this.selected,
    required this.onSubmit,
    super.key,
  });

  final String? selected;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    final selected = this.selected;
    return DecoratedBox(
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppDimens.screenPadding),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const ItemActionError(),
            PrimaryButton(
              label: selected == null
                  ? AdminItemStrings.pickAction
                  : AdminItemStrings.addItem(selected),
              isLoading: context.select(
                (ItemActionCubit cubit) => cubit.state.isBusy,
              ),
              onPressed: selected == null ? null : onSubmit,
            ),
          ],
        ),
      ),
    );
  }
}
