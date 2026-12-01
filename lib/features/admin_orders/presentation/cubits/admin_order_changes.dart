import 'package:first_clean/features/admin_orders/presentation/cubits/admin_order_state.dart';

extension AdminOrderChanges on AdminOrderLoaded {
  AdminOrderLoaded withStatus(String statusName) => copyWith(
    sheet: sheet.copyWith(
      details: sheet.details.copyWith(statusName: statusName),
    ),
    actionFailure: null,
  );

  AdminOrderLoaded withItemStatus(int itemId, String statusName) => copyWith(
    sheet: sheet.copyWith(
      details: sheet.details.withItemStatus(itemId, statusName),
    ),
    actionFailure: null,
  );
}
