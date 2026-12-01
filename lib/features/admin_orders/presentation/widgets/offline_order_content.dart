import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/widgets/section_header.dart';
import 'package:first_clean/features/admin_orders/presentation/admin_order_dimens.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/offline_order_cubit.dart';
import 'package:first_clean/features/admin_orders/presentation/offline_order_controllers.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/offline_customer_fields.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/offline_lines.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/offline_total.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/service_picker.dart';
import 'package:first_clean/features/catalog/domain/entities/item.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OfflineOrderContent extends StatelessWidget {
  const OfflineOrderContent({
    required this.controllers,
    required this.items,
    super.key,
  });

  final OfflineOrderControllers controllers;
  final List<Item> items;

  @override
  Widget build(BuildContext context) {
    final isBusy = context.select(
      (OfflineOrderCubit cubit) => cubit.state.isBusy,
    );
    return AbsorbPointer(
      absorbing: isBusy,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: AdminOrderDimens.formTop),
          OfflineCustomerFields(controllers: controllers),
          const SizedBox(height: AppDimens.s24),
          const SectionHeader(title: AppStrings.items),
          const SizedBox(height: AdminOrderDimens.sectionGap),
          ServicePicker(items: items),
          const SizedBox(height: AppDimens.s12),
          const OfflineLines(),
          const OfflineTotal(),
        ],
      ),
    );
  }
}
