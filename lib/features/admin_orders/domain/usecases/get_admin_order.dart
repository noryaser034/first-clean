import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/features/admin_orders/domain/entities/admin_order_details.dart';
import 'package:first_clean/features/admin_orders/domain/entities/admin_order_sheet.dart';
import 'package:first_clean/features/admin_orders/domain/repositories/admin_orders_repository.dart';
import 'package:first_clean/features/catalog/domain/entities/item.dart';
import 'package:first_clean/features/catalog/domain/repositories/catalog_repository.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetAdminOrder {
  const GetAdminOrder(this._repository, this._catalog);

  final AdminOrdersRepository _repository;
  final CatalogRepository _catalog;

  Future<Either<Failure, AdminOrderSheet>> call(int orderId) async {
    final (details, itemStatuses, catalog) = await (
      _repository.getDetails(orderId),
      _repository.getItemStatuses(),
      _catalog.getItems(),
    ).wait;
    return details.map(
      (order) => AdminOrderSheet(
        details: order,
        itemStatuses: itemStatuses.getOrElse((_) => const []),
        dynamicItemIds: _dynamicItemIds(
          order,
          catalog.getOrElse((_) => const []),
        ),
      ),
    );
  }

  Set<int> _dynamicItemIds(AdminOrderDetails order, List<Item> catalog) {
    final dynamicLines = {
      for (final item in catalog)
        for (final service in item.services)
          if (service.isDynamicPrice) (item.itemName, service.serviceName),
    };
    return {
      for (final line in order.items)
        if (dynamicLines.contains((line.item.itemName, line.item.serviceName)))
          line.orderItemID,
    };
  }
}
