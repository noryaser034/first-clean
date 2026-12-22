import 'package:first_clean/core/widgets/app_select.dart';
import 'package:first_clean/core/widgets/half_width_row.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/offline_order_cubit.dart';
import 'package:first_clean/features/admin_orders/presentation/offline_order_strings.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/order_item_field.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/picker_field.dart';
import 'package:first_clean/features/catalog/domain/entities/item.dart';
import 'package:first_clean/features/catalog/domain/entities/item_service.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ServicePickerFields extends StatelessWidget {
  const ServicePickerFields({
    required this.items,
    required this.item,
    required this.service,
    super.key,
  });

  final List<Item> items;
  final Item item;
  final ItemService service;

  @override
  Widget build(BuildContext context) {
    final order = context.read<OfflineOrderCubit>();
    return HalfWidthRow(
      start: PickerField(
        label: OfflineOrderStrings.item,
        child: OrderItemField(
          items: items,
          item: item,
          onSelected: order.selectItem,
        ),
      ),
      end: PickerField(
        label: OfflineOrderStrings.service,
        child: AppSelect<ItemService>(
          value: service,
          options: item.services,
          labelOf: (option) => option.serviceName,
          onSelected: order.selectService,
        ),
      ),
    );
  }
}
