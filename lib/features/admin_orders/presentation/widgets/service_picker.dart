import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_radius.dart';
import 'package:first_clean/features/admin_orders/presentation/admin_order_dimens.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/offline_order_cubit.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/service_picker_fields.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/service_picker_footer.dart';
import 'package:first_clean/features/catalog/domain/entities/item.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ServicePicker extends StatelessWidget {
  const ServicePicker({required this.items, super.key});

  final List<Item> items;

  @override
  Widget build(BuildContext context) {
    final state = context.watch<OfflineOrderCubit>().state;
    final item = _current(state.item);
    final service = item.services.contains(state.service)
        ? state.service!
        : item.services.first;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppRadius.card,
        border: Border.all(
          color: AppColors.primary,
          width: AppDimens.fieldBorderWidth,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppDimens.cardPadding,
          AdminOrderDimens.pickerTop,
          AppDimens.cardPadding,
          0,
        ),
        child: Column(
          children: [
            ServicePickerFields(items: items, item: item, service: service),
            ServicePickerFooter(item: item, service: service),
          ],
        ),
      ),
    );
  }

  Item _current(Item? selected) => items.firstWhere(
    (item) => item.itemID == selected?.itemID,
    orElse: () => items.first,
  );
}
