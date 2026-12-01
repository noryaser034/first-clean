import 'package:first_clean/core/widgets/primary_button.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/offline_order_cubit.dart';
import 'package:first_clean/features/admin_orders/presentation/offline_order_strings.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CreateOfflineButton extends StatelessWidget {
  const CreateOfflineButton({required this.onPressed, super.key});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return PrimaryButton(
      label: OfflineOrderStrings.create,
      isLoading: context.select(
        (OfflineOrderCubit cubit) => cubit.state.isBusy,
      ),
      onPressed: onPressed,
    );
  }
}
