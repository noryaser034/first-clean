import 'package:first_clean/core/config/app_assets.dart';
import 'package:first_clean/core/widgets/svg_icon.dart';
import 'package:first_clean/features/admin_orders/presentation/admin_order_dimens.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/offline_order_cubit.dart';
import 'package:first_clean/features/admin_orders/presentation/offline_order_strings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RemoveLineButton extends StatelessWidget {
  const RemoveLineButton({required this.itemServiceID, super.key});

  final int itemServiceID;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: OfflineOrderStrings.remove,
      child: InkResponse(
        onTap: () => context.read<OfflineOrderCubit>().remove(itemServiceID),
        child: const SizedBox.square(
          dimension: AdminOrderDimens.removeButton,
          child: Center(child: SvgIcon(AppAssets.delete)),
        ),
      ),
    );
  }
}
