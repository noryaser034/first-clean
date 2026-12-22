import 'package:first_clean/core/widgets/primary_button.dart';
import 'package:first_clean/features/admin_orders/presentation/admin_tag_strings.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/item_tag_cubit.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/item_tag_state.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ConfirmTagButton extends StatelessWidget {
  const ConfirmTagButton({required this.state, super.key});

  final ItemTagReady state;

  @override
  Widget build(BuildContext context) {
    final canConfirm = state.selectedId != null && !state.isAdding;
    return PrimaryButton(
      label: AdminTagStrings.confirm,
      isLoading: state.isAssigning,
      onPressed: canConfirm ? context.read<ItemTagCubit>().assign : null,
    );
  }
}
